extends SceneTree

const LAUNCHER := preload("res://scenes/menus/launcher.tscn")
const FINAL := &"C2-10"

var _path := "user://developer-endgame-test-%d.json" % OS.get_process_id()
var _app: Control
var _checks := 0
var _failures := 0
var _capture_dir := ""

func _initialize() -> void:
	_run.call_deferred()

func _run() -> void:
	root.size = Vector2i(960, 540)
	var args := OS.get_cmdline_user_args()
	var fresh := CampaignSave.fresh()
	fresh.leader_name = "Rimba"
	_check(ProfileFile.replace(_path, fresh, false), "Seed an isolated, ordinary version 2 profile")
	_app = LAUNCHER.instantiate()
	_app.campaign_save_path = _path
	_app.save_path = _path + ".legacy"
	root.add_child(_app)
	_app.set_process(false)
	_app.presentation.values.text = 130
	_app._restyle()
	if "--exit" in args:
		await _exit_game()
		return
	if args.size() == 1 and DisplayServer.get_name() != "headless":
		_capture_dir = args[0]
		DirAccess.make_dir_recursive_absolute(_capture_dir)
	await _exercise_menu()
	_app.free()
	_exercise_returning_profile()
	_exercise_write_failure()
	for path in [_path, _path + ".returning", _path + ".blocked"]:
		for suffix in ["", ".bak", ".tmp", ".bak.tmp"]:
			if FileAccess.file_exists(path + suffix):
				DirAccess.remove_absolute(path + suffix)
	await process_frame
	print("Developer endgame: %d checks, %d failures" % [_checks, _failures])
	quit(0 if _failures == 0 else 1)

func _exercise_menu() -> void:
	var progress: CampaignProgress = _app._campaign_progress
	var final: StoryOperation = _app._campaign.operation(FINAL)
	_check(not progress.developer_endgame_enabled() and not progress.access_error(final).is_empty(), "A normal save retains Story gates")
	var exit_button := _app._screen.get_node("%ExitGame") as Button
	await _layout()
	_check(exit_button.is_visible_in_tree() and exit_button.size.y >= 64, "The Exit Game action is visible in the Main Menu footer")
	await _capture("main-menu")
	await _tap(_app._screen.get_node("%OpenSettings"))
	var page := _app._screen as ProfileSettingsPage
	var unlock := page.find_child("DeveloperUnlockEndgame", true, false) as Button
	var funds := page.find_child("DeveloperAddFunds", true, false) as Button
	_check(is_instance_valid(funds) and is_instance_valid(unlock) and not unlock.disabled, "Developer endgame is a separate action beside Funds controls")
	var scroll := page.find_children("*", "ScrollContainer", true, false).front() as ScrollContainer
	await _layout()
	scroll.ensure_control_visible(unlock)
	await _capture("developer-settings")
	var before := progress.snapshot()
	var prior_file := FileAccess.get_file_as_string(_path)
	await _tap(unlock)
	_check(progress.developer_endgame_enabled() and unlock.disabled and unlock.text == "Endgame profile active", "One tap saves the active endgame profile")
	_check(_unchanged_progress(before, progress.snapshot()), "Applying endgame leaves Funds and all earned records intact")
	_check(progress.chaos_personal_best() == 0 and progress.snapshot().chaos.earned_thresholds.is_empty(), "A fresh endgame profile has no Chaos trophies")
	var reloaded := CampaignProgress.new(_path)
	_assert_maxed(reloaded)
	_check(reloaded.unlock_developer_endgame() and FileAccess.get_file_as_string(_path + ".bak") == prior_file,
		"Reapplying after reload does not overwrite the prior save backup")
	_check(reloaded.records_enhancements().size() == 4 and reloaded.snapshot().encyclopaedia.perfect_chapters.is_empty(), "All four enhancements are usable while quiz achievements are earned separately")
	page.request_back()
	await _tap(_app._screen.get_node("%OpenCampaign"))
	var story := _app._screen as CampaignStoryPage
	var nodes := story.find_children("Operation_*", "Button", true, false)
	_check(nodes.size() == 15 and nodes.all(func(button: Button) -> bool:
		return not button.disabled and button.get_meta("medallion") == "node_available"), "All Story map nodes are playable and display as uncleared")
	var finale := story.find_child("Operation_C2_10", true, false) as Button
	(story._body as ScrollContainer).ensure_control_visible(finale)
	await _tap(finale)
	var plan: OperationPlan = _app._draft
	_check(_app._route == &"plan" and plan.operation.stage.stage_id == FINAL, "Open Final Interception directly from the Story map")
	_check(plan.choices.size() == 25 and plan.choices.all(func(spec: DeploymentSpec) -> bool:
		return plan.effective_spec(spec).level == DeployableLevels.MAX_LEVEL), "All owned units and Facilities have level 100 stats in the final mission plan")
	var chaos := ChaosConfiguration.new()
	chaos.select_route(&"T01")
	chaos.set_quantity(0, &"E01", 1)
	var chaos_plan: OperationPlan = _app._new_chaos_plan(chaos.build_stage(), "Endgame loadout")
	_check(chaos_plan.choices.size() == 25 and ChaosScore.tier_facilities().all(func(spec: DeploymentSpec) -> bool:
		return spec in chaos_plan.choices and chaos_plan.effective_spec(spec).level == DeployableLevels.MAX_LEVEL),
		"All 25 deployables are selectable in Chaos, including its maxed milestone Facilities")
	await _tap(_app._screen.find_child("StartOperation", true, false))
	var battle := _app._screen as CampaignBattle
	_check(battle != null and battle.stage.stage_id == FINAL and reloaded.record_for(FINAL).is_empty(), "An uncleared final mission starts through the production launcher")

func _exercise_returning_profile() -> void:
	var profile := CampaignSave.fresh()
	profile.leader_name = "Returned"
	profile.funds = 27123
	profile.finance = 32.5
	profile.records["C1-01"] = {"cleared": true, "perfect": true}
	profile.pending_attempt = "C1-02"
	profile.chaos.personal_best = 1425
	profile.chaos.earned_thresholds.append(ChaosScore.tier_id(1000))
	var existing: FacilitySpec = ChaosScore.tier_facilities()[0]
	profile.owned.append(String(existing.id))
	profile.deployable_levels[String(existing.id)] = 20
	var path := _path + ".returning"
	_check(ProfileFile.replace(path, profile, false), "Seed returning progress with a trophy, Funds, a perfect clear and a pending operation")
	var progress := CampaignProgress.new(path)
	var before := progress.snapshot()
	_check(progress.unlock_developer_endgame(), "The returning save accepts the same upgrade")
	var saved := CampaignProgress.new(path)
	_assert_maxed(saved)
	_check(_unchanged_progress(before, saved.snapshot()) and saved.chaos_personal_best() == 1425,
		"Reload preserves the returning save, including the existing trophy and pending operation")

func _exercise_write_failure() -> void:
	var path := _path + ".blocked"
	var progress := CampaignProgress.new(path)
	_check(progress.set_leader_name("Write test") and DirAccess.make_dir_absolute(path + ".tmp") == OK, "Use a blocked temporary save target")
	var before := progress.snapshot()
	var prior_file := FileAccess.get_file_as_string(path)
	_check(not progress.unlock_developer_endgame() and progress.snapshot() == before and FileAccess.get_file_as_string(path) == prior_file,
		"A failed write applies no partial mission, room or roster changes")
	DirAccess.remove_absolute(path + ".tmp")

func _assert_maxed(progress: CampaignProgress) -> void:
	_check(progress.developer_endgame_enabled() and progress.room_level(HeadquartersCatalog.CONTROL) == HeadquartersCatalog.MAX_LEVEL, "Endgame Story access survives reload")
	_check(CampaignProgress.HEADQUARTERS.rooms.all(func(room: HeadquartersRoom) -> bool:
		return progress.room_level(room.id) == HeadquartersCatalog.MAX_LEVEL), "All eleven rooms are level 5")
	_check(progress.unlocked_buffs().size() == 15, "All fifteen research buffs are available")
	_check((DeployableLevels.catalog(true) + DeployableLevels.catalog(false)).all(func(spec: DeploymentSpec) -> bool:
		return progress.owns(spec.id) and progress.deployable_level(spec.id) == DeployableLevels.MAX_LEVEL),
		"All twelve Rangers and thirteen Facilities are owned and level 100")

func _unchanged_progress(before: Dictionary, after: Dictionary) -> bool:
	for key in before:
		if key not in ["rooms", "owned", "deployable_levels"] and before[key] != after[key]:
			return false
	return true

func _exit_game() -> void:
	var progress: CampaignProgress = _app._campaign_progress
	progress.advance_finance(3.5)
	var button := _app._screen.get_node("%ExitGame") as Button
	button.pressed.connect(func() -> void: print("PASS Exit Game was tapped on the Main Menu"))
	await _tap(button)
	# The SceneTree must close before this timeout can return.
	printerr("FAIL Exit Game did not terminate the running application")
	quit(1)

func _tap(button: Button) -> void:
	await _layout()
	var pos := root.get_final_transform() * button.get_global_rect().get_center()
	for down: bool in [true, false]:
		var touch := InputEventScreenTouch.new()
		touch.position = pos
		touch.pressed = down
		Input.parse_input_event(touch)
		Input.flush_buffered_events()
	await _layout()

func _layout() -> void:
	await process_frame
	await process_frame

func _capture(name: String) -> void:
	if _capture_dir.is_empty():
		return
	await _layout()
	await RenderingServer.frame_post_draw
	_check(root.get_texture().get_image().save_png(_capture_dir.path_join(name + ".png")) == OK, "Rendered capture " + name)

func _check(ok: bool, message: String) -> void:
	_checks += 1
	if not ok:
		_failures += 1
		printerr("FAIL ", message)
