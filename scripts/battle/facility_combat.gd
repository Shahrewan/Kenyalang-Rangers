class_name FacilityCombat
extends RefCounted

signal hit(enemy_id: int, damage: int)
signal sonic_attack_presented(unit: DeploymentState.Placement)
signal action_presented(unit: DeploymentState.Placement, at: Vector2, cue: String)
signal repair_presented(unit: DeploymentState.Placement, target: Vector2i)

var _enemies: Dictionary[int, BattleEnemy]

func _init(enemies: Dictionary[int, BattleEnemy]) -> void:
	_enemies = enemies

func advance(deployment: DeploymentState, tick: int) -> void:
	for unit: DeploymentState.Placement in deployment.placed.values():
		if not deployment.clock.is_running():
			return
		if unit.facility != null and tick >= unit.build_deadline:
			if unit.facility.category == FacilitySpec.Category.SENTRY:
				_fire_turret(unit, deployment, tick)
			elif unit.facility.work_seconds > 0.0 and tick >= unit.next_utility_tick:
				_resource_pulse(unit, deployment, tick)
		elif unit.ranger != null and unit.ranger.repair_hp > 0 and tick >= unit.next_utility_tick and unit.can_act(tick):
			_repair(unit, deployment, tick)

func use_skill(unit: DeploymentState.Placement, target: Vector2i, deployment: DeploymentState) -> String:
	var output := _output_scale(unit, deployment, deployment.clock.tick)
	if unit.facility.role == FacilitySpec.Role.SPECIALIST_CALLTOWER:
		return "" if deployment.claim_specialist_discount(roundi(unit.facility.discount_tokens * output)) else "A Specialist discount is already ready."
	var target_id := deployment.interaction_id(target)
	if deployment.heal_ranger(target_id, roundi(unit.facility.heal_per_kit * output)) == 0:
		return "Choose an injured Ranger for the kit."
	return ""

func _resource_pulse(unit: DeploymentState.Placement, deployment: DeploymentState, tick: int) -> void:
	var spec := unit.facility
	unit.next_utility_tick = tick + maxi(1, CombatClock.ticks_for(spec.work_seconds))
	var reduction := CombatClock.ticks_for(spec.cooldown_reduction_seconds * _output_scale(unit, deployment, tick))
	match spec.role:
		FacilitySpec.Role.MEDIC_CABIN, FacilitySpec.Role.SPECIALIST_CALLTOWER:
			if deployment.effects.amount(&"disable_skills") == 0:
				var before := unit.stock
				unit.stock = mini(spec.stock_capacity, unit.stock + 1)
				if unit.stock > before:
					unit.skill_ready_since = tick
					action_presented.emit(unit, Vector2(unit.anchor), "heal" if spec.role == FacilitySpec.Role.MEDIC_CABIN else "wallet_credit")
					if before == 0:
						deployment.present_skill_readiness(unit)
		FacilitySpec.Role.SKILL_RELAY:
			for ally: DeploymentState.Placement in deployment.placed.values():
				if ally.skill_recharge_tick > tick and _in_reach(unit.anchor, spec.attack_range, ally):
					var was_empty := ally.skill_charges == 0
					ally.skill_recharge_tick = maxi(tick, ally.skill_recharge_tick - reduction)
					ally.recharge_skill(tick)
					if was_empty and ally.skill_charges > 0:
						deployment.present_skill_readiness(ally)
					action_presented.emit(unit, Vector2(ally.anchor), "wallet_credit")
		FacilitySpec.Role.DISPATCH_RELAY:
			deployment.reduce_deployment_cooldowns(reduction)
			action_presented.emit(unit, Vector2(unit.anchor), "wallet_credit")

func update_detection(deployment: DeploymentState, tick: int) -> void:
	for enemy: BattleEnemy in _enemies.values():
		if not enemy.definition.concealed:
			continue
		enemy.tower_detected = false
		var cell := enemy.grid_cell()
		for unit: DeploymentState.Placement in deployment.placed.values():
			if unit.facility == null or tick < unit.build_deadline or unit.facility.role != FacilitySpec.Role.SENTRY_TOWER:
				continue
			var delta := (cell - unit.anchor).abs()
			if maxi(delta.x, delta.y) <= roundi(unit.facility.detection_radius * _output_scale(unit, deployment, tick)):
				enemy.tower_detected = true
				break

func heat_multiplier(deployment: DeploymentState, tick: int) -> float:
	var strongest := 0.0
	for unit: DeploymentState.Placement in deployment.placed.values():
		if unit.facility != null and tick >= unit.build_deadline and unit.facility.role == FacilitySpec.Role.FIREBREAK:
			strongest = maxf(strongest, unit.facility.heat_slow_percent * _output_scale(unit, deployment, tick))
	return maxf(0.01, (100 - strongest) / 100.0)

func attack_interval(deployment: DeploymentState, unit: DeploymentState.Placement, tick: int) -> int:
	var base := CombatClock.ticks_for(unit.spec.attack_seconds)
	var rate := unit.attack_rate(tick)
	if unit.spec.is_ranger() and unit.spec.attack_damage > 0:
		rate *= deployment.effects.scale(&"ranger_attack_rate_percent")
	var tower: DeploymentState.Placement = deployment.placed.get(unit.mount_tower)
	if tower != null:
		rate *= tower.facility.mount_attack_rate_scale
	var hub := _zone(deployment, FacilitySpec.Role.COORDINATION_HUB, unit.spec.footprint(unit.anchor), tick)
	if hub != null:
		rate *= 1.0 + hub.facility.attack_rate_bonus_percent * _output_scale(hub, deployment, tick) / 100.0
	return maxi(1, ceili(base / rate))

func enemy_damage(deployment: DeploymentState, enemy: BattleEnemy, target: DeploymentState.Placement, tick: int) -> int:
	var disrupt := _zone(deployment, FacilitySpec.Role.DISRUPTION, [enemy.grid_cell()], tick)
	var cover := _zone(deployment, FacilitySpec.Role.REINFORCED_COVER, target.spec.footprint(target.anchor), tick)
	var factor := 1.0
	if target.spec.is_ranger() and target.blocking_count > 0:
		factor *= deployment.effects.scale(&"blocking_damage_percent")
	if disrupt != null:
		factor *= clampf(1.0 - disrupt.facility.outgoing_reduction_percent * _output_scale(disrupt, deployment, tick) / 100.0, 0.0, 1.0)
	if cover != null:
		factor *= clampf(1.0 - cover.facility.incoming_reduction_percent * _output_scale(cover, deployment, tick) / 100.0, 0.0, 1.0)
	return roundi(enemy.definition.attack_damage * factor)

func ability_delay(deployment: DeploymentState, cell: Vector2i, tick: int) -> int:
	var disrupt := _zone(deployment, FacilitySpec.Role.DISRUPTION, [cell], tick)
	return CombatClock.ticks_for(disrupt.facility.ability_delay_seconds * _output_scale(disrupt, deployment, tick)) if disrupt != null else 0

func has_disruption(deployment: DeploymentState, cell: Vector2i, tick: int) -> bool:
	var disrupt := _zone(deployment, FacilitySpec.Role.DISRUPTION, [cell], tick)
	return disrupt != null and disrupt.facility.outgoing_reduction_percent > 0

func _output_scale(unit: DeploymentState.Placement, deployment: DeploymentState, tick: int) -> float:
	return deployment.facility_output_percent(unit, tick) / 100.0

func _zone(deployment: DeploymentState, role: FacilitySpec.Role, cells: Array[Vector2i], tick: int) -> DeploymentState.Placement:
	for unit: DeploymentState.Placement in deployment.placed.values():
		var spec := unit.facility
		if spec == null or spec.role != role or tick < unit.build_deadline:
			continue
		for cell in cells:
			var delta := (cell - unit.anchor).abs()
			if maxi(delta.x, delta.y) <= spec.attack_range:
				return unit
	return null

func _repair(unit: DeploymentState.Placement, deployment: DeploymentState, tick: int) -> void:
	var target: StringName
	var most_missing := 0
	for id: StringName in deployment.placed:
		var ally := deployment.placed[id]
		var missing := ally.spec.max_hp - ally.hp
		if missing > most_missing and DeploymentState.accepts_repair(ally.spec) and _in_reach(unit.anchor, unit.ranger.repair_range, ally):
			most_missing = missing
			target = id
	if not target.is_empty():
		var target_cell := deployment.placed[target].anchor
		if deployment.repair(target, unit.ranger.repair_hp) > 0:
			repair_presented.emit(unit, target_cell)
		unit.next_utility_tick = tick + maxi(1, CombatClock.ticks_for(unit.ranger.repair_seconds))

func _fire_turret(unit: DeploymentState.Placement, deployment: DeploymentState, tick: int) -> void:
	if tick < unit.next_attack_tick:
		return
	var spec := unit.facility
	var targets := _turret_targets(unit, deployment, tick)
	var output := _output_scale(unit, deployment, tick)
	if spec.role == FacilitySpec.Role.ELECTRIC_TURRET:
		_electric_shot(unit, targets, tick, output)
		return
	if targets.is_empty():
		return
	unit.next_attack_tick = tick + maxi(1, CombatClock.ticks_for(spec.attack_seconds))
	if spec.role == FacilitySpec.Role.SONIC_TURRET:
		sonic_attack_presented.emit(unit)
		for id in targets:
			var enemy := _enemies[id]
			enemy.sonic_slow_until = tick + CombatClock.ticks_for(spec.slow_seconds * output)
			enemy.sonic_speed_scale = maxf(0.0, 1.0 - (1.0 - spec.slow_speed_scale) * output)
			hit.emit(id, roundi(spec.attack_damage * output))
	elif spec.role == FacilitySpec.Role.CANOPY_LAUNCHER:
		var center := _enemies[_leading_target(targets, true)].grid_cell()
		action_presented.emit(unit, Vector2(center), "enemy_shot")
		for id in targets:
			var enemy := _enemies[id]
			var delta := (enemy.grid_cell() - center).abs()
			if maxi(delta.x, delta.y) <= spec.splash_radius:
				var scale := 1.0 if enemy.definition.aerial else spec.ground_damage_scale
				hit.emit(id, roundi(spec.attack_damage * scale * output))

func _electric_shot(unit: DeploymentState.Placement, targets: Array[int], tick: int, output: float) -> void:
	var spec := unit.facility
	if unit.burst_remaining == 0:
		if targets.is_empty():
			return
		unit.burst_remaining = maxi(1, spec.burst_hits)
	if unit.burst_target not in targets:
		unit.burst_target = _leading_target(targets, false)
	if unit.burst_target >= 0:
		var enemy := _enemies[unit.burst_target]
		var bonus := spec.technological_bonus_percent if enemy.definition.technological else 0
		action_presented.emit(unit, enemy.grid_position(), "enemy_shot")
		hit.emit(unit.burst_target, roundi(spec.attack_damage * (100 + bonus) / 100.0 * output))
	unit.burst_remaining -= 1
	var interval := spec.burst_step_seconds
	if unit.burst_remaining == 0:
		unit.burst_target = -1
		interval = spec.attack_seconds
	unit.next_attack_tick = tick + maxi(1, CombatClock.ticks_for(interval))

func _turret_targets(unit: DeploymentState.Placement, deployment: DeploymentState, tick: int) -> Array[int]:
	var targets: Array[int] = []
	for id: int in _enemies:
		var enemy := _enemies[id]
		if enemy.is_targetable(tick) and deployment.can_attack(unit, enemy.grid_cell(), enemy.definition.aerial):
			targets.append(id)
	return targets

func _leading_target(targets: Array[int], prefer_aerial: bool) -> int:
	var chosen := -1
	var furthest := -1.0
	var chosen_aerial := false
	for id in targets:
		var enemy := _enemies[id]
		var priority := prefer_aerial and enemy.definition.aerial
		if (priority and not chosen_aerial) or (priority == chosen_aerial and enemy.distance > furthest):
			chosen = id
			furthest = enemy.distance
			chosen_aerial = priority
	return chosen

func _in_reach(center: Vector2i, radius: int, unit: DeploymentState.Placement) -> bool:
	for cell in unit.spec.footprint(unit.anchor):
		var delta := (cell - center).abs()
		if maxi(delta.x, delta.y) <= radius:
			return true
	return false
