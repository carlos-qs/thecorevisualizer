exports.commandCards = commandCards =
	global:
		PTT:
			hotkeyCode: "PTT"
			displayText: "Push to Talk"
		FPS:
			hotkeyCode: "FPS"
			displayText: "Toggle FPS"
		Music:
			hotkeyCode: "Music"
			displayText: "Toggle Music"
		Sound:
			hotkeyCode: "Sound"
			displayText: "Toggle Sound"
		ChatDefault:
			hotkeyCode: "ChatDefault"
			displayText: "Chat"
		MenuGame:
			hotkeyCode: "MenuGame"
			displayText: "Game Menu"
		ArmySelect:
			hotkeyCode: "ArmySelect"
			displayText: "Select Army"
		WarpIn:
			hotkeyCode: "WarpIn"
			displayText: "Select Warp Gates"
		CameraCenter:
			hotkeyCode: "CameraCenter"
			displayText: "Camera Center"
		CameraFollow:
			hotkeyCode: "CameraFollow"
			displayText: "Camera Follow"
		CameraTurnLeft:
			hotkeyCode: "CameraTurnLeft"
			displayText: "Camera Turn Left"
		CameraTurnRight:
			hotkeyCode: "CameraTurnRight"
			displayText: "Camera Turn Right"
		GameTooltipsOn:
			hotkeyCode: "GameTooltipsOn"
			displayText: "Game Tooltips"
		IdleWorker:
			hotkeyCode: "IdleWorker"
			displayText: "Idle Worker"
		MinimapColors:
			hotkeyCode: "MinimapColors"
			displayText: "Minimap Colors"
		MinimapPing:
			hotkeyCode: "MinimapPing"
			displayText: "Minimap Ping"
		MinimapTerrain:
			hotkeyCode: "MinimapTerrain"
			displayText: "Minimap Terrain"
		QuickPing:
			hotkeyCode: "QuickPing"
			displayText: "Quick Ping"
		QuickSave:
			hotkeyCode: "QuickSave"
			displayText: "Quick Save"
		StatusAll:
			hotkeyCode: "StatusAll"
			displayText: "Status All"
		StatusOwner:
			hotkeyCode: "StatusOwner"
			displayText: "Status Owner"
		StatusAlly:
			hotkeyCode: "StatusAlly"
			displayText: "Status Ally"
		StatusEnemy:
			hotkeyCode: "StatusEnemy"
			displayText: "Status Enemy"
		SubgroupNext:
			hotkeyCode: "SubgroupNext"
			displayText: "Subgroup Next"
		SubgroupPrev:
			hotkeyCode: "SubgroupPrev"
			displayText: "Subgroup Prev"
		TownCamera:
			hotkeyCode: "TownCamera"
			displayText: "Base Camera"
		TargetChoose:
			hotkeyCode: "TargetChoose"
			displayText: "Choose Target"
		CommanderAbility0:
			hotkeyCode: "CommanderAbility0"
			displayText: "Top Bar 1"
		CommanderAbility1:
			hotkeyCode: "CommanderAbility1"
			displayText: "Top Bar 2"
		CommanderAbility2:
			hotkeyCode: "CommanderAbility2"
			displayText: "Top Bar 3"
		CommanderAbility3:
			hotkeyCode: "CommanderAbility3"
			displayText: "Top Bar 4"

	unit:
		movement:
			Move:
				displayText: 'Move'
				icon: 'Move.png'
				if: -> not (@buildCard or @hallucinateCard or @burrowed or @sieged or @unrooted is no)
			HoldPosition:
				hotkeyCode: 'MoveHoldPosition'
				displayText: 'Hold Position'
				icon: 'HoldPosition.png'
				if: -> not (@buildCard or @hallucinateCard or @burrowed or @sieged or @unrooted is no)
			Patrol:
				hotkeyCode: 'MovePatrol'
				displayText: 'Patrol'
				icon: 'Patrol.png'
				if: -> not (@buildCard or @hallucinateCard or @burrowed or @sieged or @unrooted is no)
			Stop:
				displayText: 'Stop'
				icon: 'Stop.png'
				if: -> not (@buildCard or @hallucinateCard or @burrowed or @sieged or @unrooted is no)
		combat:
			Attack:
				displayText: 'Attack'
				icon: 'Attack.png'
				if: -> not (@buildCard or @hallucinateCard or @unrooted or @burrowed)
			Stop:
				displayText: 'Stop'
				icon: 'Stop.png'
				if: -> not (@buildCard or @hallucinateCard or @unrooted or @burrowed)
		cancel:
			Cancel:
				displayText: 'Cancel'
				icon: 'Cancel.png'
				if: -> not @lifted
		cancelCocoon:
			CancelCocoon:
				hotkeyCode: 'CancelCocoon'
				displayText: 'Cancel Cocoon'
				icon: 'Cancel.png'
		cancelMutate:
			CancelMutateMorph:
				hotkeyCode: 'CancelMutateMorph'
				displayText: 'Cancel Morph'
				icon: 'Cancel.png'
		cancelUpgrade:
			CancelUpgradeMorph:
				hotkeyCode: 'CancelUpgradeMorph'
				displayText: 'Cancel Upgrade'
				icon: 'Cancel.png'
		burrow:
			Burrow:
				icon: 'Burrow.gif'
				hotkeyCode: 'BurrowDown'
				displayText: 'Burrow'
				if: -> not (@buildCard or @burrowed)
				on: -> @burrowed = yes
			Unburrow:
				icon: 'Unburrow.gif'
				hotkeyCode: 'BurrowUp'
				displayText: 'Unburrow'
				if: -> @burrowed
				on: -> @burrowed = no
		load:
			BunkerLoad:
				icon: 'Load.png'
				hotkeyCode: 'BunkerLoad'
				displayText: 'Load'
			BunkerUnloadAll:
				icon: 'UnloadAll.jpg'
				hotkeyCode: 'BunkerUnloadAll'
				displayText: 'Unload All'
		underconstruction:
			Halt:
				icon: 'Stop.png'
				hotkeyCode: 'Halt'
				displayText: 'Halt'
			SelectBuilder:
				icon: 'Selectbuilder.png'
				hotkeyCode: 'SelectBuilder'
				displayText: 'Select Builder'
		flying:
			Liftoff:
				icon: 'Lift.png'
				hotkeyCode: 'Lift'
				displayText: 'Lift Off'
				if: -> @upgrade isnt 'PlanetaryFortress' and not @lifted
				on: -> @lifted = yes
			Land:
				icon: 'Land.jpg'
				hotkeyCode: 'Land'
				displayText: 'Land'
				if: -> @lifted
				on: -> @lifted = no
			Move:
				icon: 'Move.png'
				hotkeyCode: 'Move'
				displayText: 'Move'
				if: -> @lifted
			Patrol:
				icon: 'Patrol.png'
				hotkeyCode: 'MovePatrol'
				displayText: 'Patrol'
				if: -> @lifted
			Stop:
				icon: 'Stop.png'
				hotkeyCode: 'Stop'
				displayText: 'Stop'
				if: -> @lifted
		worker:
			ReturnCargo:
				icon: 'ReturnCargo.png'
				hotkeyCode: 'ReturnCargo'
				displayText: 'Return Cargo'
				if: -> not @buildCard
			Gather:
				icon: "Gather.png"
				hotkeyCode: "GatherProt"
				displayText: "Gather"
				if: -> not @buildCard
		rally:
			Rally:
				icon: 'Rally.jpg'
				hotkeyCode: 'Rally'
				displayText: 'Rally'
				if: -> not @buildCard
		archonWarp:
			AWrp:
				icon: "AWrp.png"
				hotkeyCode: "AWrp"
				displayText: "Archon Warp"
		stim:
			Stim:
				icon: 'Stim.png'
				hotkeyCode: 'Stim'
				displayText: 'Stimpack'
		cloak:
			CloakOff:
				icon: 'Decloack.jpg'
				hotkeyCode: 'CloakOff'
				displayText: 'Decloak'
				if: -> @cloaked
				on: -> @cloaked = no
			CloakOn:
				icon: 'Cloak.png'
				hotkeyCode: 'CloakOnBanshee'
				displayText: 'Cloak'
				if: -> not @cloaked
				on: -> @cloaked = yes
		stukovRoot:
			SIUproot:
				icon: 'Uproot.png'
				hotkeyCode: 'SIUproot/SIBarracks'
				displayText: 'Uproot'
				if: -> not @uprooted
				on: -> @uprooted = yes
			SIRoot:
				icon: 'Root.png'
				hotkeyCode: 'SIRoot/SIBarracksFlying'
				displayText: 'Root'
				if: -> @uprooted
				on: -> @uprooted = no

for n in [0..9]
	commandCards.global["ControlGroupRecall#{n}"] =
		hotkeyCode: "ControlGroupRecall#{n}"
		keyCap: "#{n}"
		displayText: "Select Group #{n}"
		on: (->@select @controlGroup[N]).toString().replace(/N/, n.toString())

for n in [0..9]
	commandCards.global["ControlGroupAppend#{n}"] =
		hotkeyCode: "ControlGroupAppend#{n}"
		keyCap: "#{n}"
		displayText: "Add to Group #{n}"
		on: (->@controlGroup[N] = @currentUnit).toString().replace(/N/, n.toString())

for n in [0..9]
	commandCards.global["ControlGroupAssign#{n}"] =
		hotkeyCode: "ControlGroupAssign#{n}"
		keyCap: "#{n}"
		displayText: "Set Group #{n}"
		on: (->@controlGroup[N] = @currentUnit).toString().replace(/N/, n.toString())

for n in [0..9]
	commandCards.global["ControlGroupAppendAndSteal#{n}"] =
		hotkeyCode: "ControlGroupAppendAndSteal#{n}"
		keyCap: "#{n}"
		displayText: "Add & Steal Group #{n}"
		on: (->@controlGroup[N] = @currentUnit).toString().replace(/N/, n.toString())

for n in [0..9]
	commandCards.global["ControlGroupAssignAndSteal#{n}"] =
		hotkeyCode: "ControlGroupAssignAndSteal#{n}"
		keyCap: "#{n}"
		displayText: "Set & Steal Group #{n}"
		on: (->@controlGroup[N] = @currentUnit).toString().replace(/N/, n.toString())

for n in [0..7]
	commandCards.global["CameraSave#{n}"] =
		hotkeyCode: "CameraSave#{n}"
		keyCap: "#{n}"
		displayText: "Save Camera #{n}"

for n in [0..7]
	commandCards.global["CameraView#{n}"] =
		hotkeyCode: "CameraView#{n}"
		keyCap: "#{n}"
		displayText: "Camera #{n}"

exports.groupMeta = groupMeta =
	versus_units: { mode: 'versus', label: 'Versus Units' }
	versus_buildings: { mode: 'versus', label: 'Versus Buildings' }
	campaign_units: { mode: 'campaign', label: 'Campaign Units & Heroes' }
	campaign_buildings: { mode: 'campaign', label: 'Campaign Buildings' }
	coop_artanis: { mode: 'coop', label: 'Co-op: Artanis', portrait: 'coop_portrait_artanis.png' }
	coop_vorazun: { mode: 'coop', label: 'Co-op: Vorazun', portrait: 'coop_portrait_vorazun.png' }
	coop_karax: { mode: 'coop', label: 'Co-op: Karax', portrait: 'coop_portrait_karax.png' }
	coop_alarak: { mode: 'coop', label: 'Co-op: Alarak', portrait: 'coop_portrait_alarak.png' }
	coop_fenix: { mode: 'coop', label: 'Co-op: Fenix', portrait: 'coop_portrait_fenix.png' }
	coop_zeratul: { mode: 'coop', label: 'Co-op: Zeratul', portrait: 'coop_portrait_zeratul.png' }
	coop_raynor: { mode: 'coop', label: 'Co-op: Raynor', portrait: 'coop_portrait_raynor.png' }
	coop_swann: { mode: 'coop', label: 'Co-op: Swann', portrait: 'coop_portrait_swann.png' }
	coop_nova: { mode: 'coop', label: 'Co-op: Nova', portrait: 'coop_portrait_nova.png' }
	coop_horner: { mode: 'coop', label: 'Co-op: Han & Horner', portrait: 'coop_portrait_horner.png' }
	coop_tychus: { mode: 'coop', label: 'Co-op: Tychus', portrait: 'coop_portrait_tychus.png' }
	coop_kerrigan: { mode: 'coop', label: 'Co-op: Kerrigan', portrait: 'coop_portrait_kerrigan.png' }
	coop_zagara: { mode: 'coop', label: 'Co-op: Zagara', portrait: 'coop_portrait_zagara.png' }
	coop_abathur: { mode: 'coop', label: 'Co-op: Abathur', portrait: 'coop_portrait_abathur.png' }
	coop_stukov: { mode: 'coop', label: 'Co-op: Stukov', portrait: 'coop_portrait_stukov.png' }
	coop_dehaka: { mode: 'coop', label: 'Co-op: Dehaka', portrait: 'coop_portrait_dehaka.png' }
	coop_stetmann: { mode: 'coop', label: 'Co-op: Stetmann', portrait: 'coop_portrait_stetmann.png' }

exports.raceCards = raceCards =
	Protoss:
		versus_units:
			Probe:
				icon: "probe.jpg"
				displayText: "Probe"
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.worker']
					Cancel:
						displayText: 'Cancel'
						icon: 'Cancel.png'
						on: -> @buildCard = null
						if: -> @buildCard
					BuildBasic:
						displayText: 'Build Basic'
						hotkeyCode: 'ProtossBuild/Probe'
						icon: 'Build.png'
						on: -> @buildCard = 'basic'
						if: -> not @buildCard
					BuildNexus:
						icon: "nexus.jpg"
						hotkeyCode: "Nexus/Probe"
						displayText: "Nexus"
						if: -> @buildCard is 'basic'
					BuildPylon:
						icon: "pylon.jpg"
						hotkeyCode: "Pylon/Probe"
						displayText: "Pylon"
						if: -> @buildCard is 'basic'
					BuildAssimilator:
						icon: "assimilator.jpg"
						hotkeyCode: "Assimilator/Probe"
						displayText: "Assimilator"
						if: -> @buildCard is 'basic'
					BuildGateway:
						icon: "gateway.jpg"
						hotkeyCode: "Gateway/Probe"
						displayText: "Gateway"
						if: -> @buildCard is 'basic'
					BuildForge:
						icon: "forge.jpg"
						hotkeyCode: "Forge/Probe"
						displayText: "Forge"
						if: -> @buildCard is 'basic'
					BuildCyberneticsCore:
						icon: "cyberneticscore.jpg"
						hotkeyCode: "CyberneticsCore/Probe"
						displayText: "Cybernetics Core"
						if: -> @buildCard is 'basic'
					BuildPhotonCannon:
						icon: "photoncannon.jpg"
						hotkeyCode: "PhotonCannon/Probe"
						displayText: "Photon Cannon"
						if: -> @buildCard is 'basic'
					BuildShieldBattery:
						icon: "shieldbattery.jpg"
						hotkeyCode: "ShieldBattery/Probe"
						displayText: "Shield Battery"
						if: -> @buildCard is 'basic'
					BuildAdvanced:
						displayText: 'Build Advanced'
						hotkeyCode: 'ProtossBuildAdvanced/Probe'
						icon: 'BuildAdvanced.png'
						on: -> @buildCard = 'advanced'
						if: -> not @buildCard
					BuildTwilightCouncil:
						icon: "twilightcouncil.jpg"
						hotkeyCode: "TwilightCouncil/Probe"
						displayText: "Twilight Council"
						if: -> @buildCard is 'advanced'
					BuildTemplarArchive:
						icon: "templararchive.jpg"
						hotkeyCode: "TemplarArchive/Probe"
						displayText: "Templar Archives"
						if: -> @buildCard is 'advanced'
					BuildDarkShrine:
						icon: "darkshrine.jpg"
						hotkeyCode: "DarkShrine/Probe"
						displayText: "Dark Shrine"
						if: -> @buildCard is 'advanced'
					BuildRoboticsFacility:
						icon: "roboticsfacility.jpg"
						hotkeyCode: "RoboticsFacility/Probe"
						displayText: "Robotics Facility"
						if: -> @buildCard is 'advanced'
					BuildRoboticsBay:
						icon: "roboticsbay.jpg"
						hotkeyCode: "RoboticsBay/Probe"
						displayText: "Robotics Bay"
						if: -> @buildCard is 'advanced'
					BuildStargate:
						icon: "stargate.jpg"
						hotkeyCode: "Stargate/Probe"
						displayText: "Stargate"
						if: -> @buildCard is 'advanced'
					BuildFleetBeacon:
						icon: "fleetbeacon.jpg"
						hotkeyCode: "FleetBeacon/Probe"
						displayText: "Fleet Beacon"
						if: -> @buildCard is 'advanced'
			Zealot:
				icon: "zealot.jpg"
				displayText: "Zealot"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Charge:
						icon: "Charge.png"
						hotkeyCode: "Charge/Zealot"
						displayText: "Charge"
			Stalker:
				icon: "stalker.jpg"
				displayText: "Stalker"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Blink:
						icon: "Blink.png"
						hotkeyCode: "Blink/Stalker"
						displayText: "Blink"
			Sentry:
				icon: "sentry.jpg"
				displayText: "Sentry"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Cancel:
						icon: "Cancel.png"
						hotkeyCode: "Cancel"
						displayText: "Cancel"
						if: -> @hallucinateCard
						on: -> @hallucinateCard = no
					ForceField:
						icon: "ForceField.png"
						hotkeyCode: "ForceField/Sentry"
						displayText: "Force Field"
						if: -> not @hallucinateCard
					GuardianShield:
						icon: "GuardianShield.gif"
						hotkeyCode: "GuardianShield/Sentry"
						displayText: "Guardian Shield"
						if: -> not @hallucinateCard
					Hallucination:
						icon: "Hallucination.png"
						hotkeyCode: "Hallucination/Sentry"
						displayText: "Hallucination"
						on: -> @hallucinateCard = yes
						if: -> not @hallucinateCard
					ProbeHallucination:
						icon: "probe.jpg"
						hotkeyCode: "ProbeHallucination/Sentry"
						displayText: "Hallucinate Probe"
						if: -> @hallucinateCard
					ZealotHallucination:
						icon: "zealot.jpg"
						hotkeyCode: "ZealotHallucination/Sentry"
						displayText: "Hallucinate Zealot"
						if: -> @hallucinateCard
					StalkerHallucination:
						icon: "stalker.jpg"
						hotkeyCode: "StalkerHallucination/Sentry"
						displayText: "Hallucinate Stalker"
						if: -> @hallucinateCard
					AdeptHallucination:
						icon: "adept.jpg"
						hotkeyCode: "AdeptHallucination/Sentry"
						displayText: "Hallucinate Adept"
						if: -> @hallucinateCard
					HighTemplarHallucination:
						icon: "hightemplar.jpg"
						hotkeyCode: "HighTemplarHallucination/Sentry"
						displayText: "Hallucinate High Templar"
						if: -> @hallucinateCard
					ArchonHallucination:
						icon: "archon.jpg"
						hotkeyCode: "ArchonHallucination/Sentry"
						displayText: "Hallucinate Archon"
						if: -> @hallucinateCard
					ImmortalHallucination:
						icon: "immortal.jpg"
						hotkeyCode: "ImmortalHallucination/Sentry"
						displayText: "Hallucinate Immortal"
						if: -> @hallucinateCard
					ColossusHallucination:
						icon: "colossus.jpg"
						hotkeyCode: "ColossusHallucination/Sentry"
						displayText: "Hallucinate Colossus"
						if: -> @hallucinateCard
					DisruptorHallucination:
						icon: "disruptor.jpg"
						hotkeyCode: "DisruptorHallucination/Sentry"
						displayText: "Hallucinate Disruptor"
						if: -> @hallucinateCard
					WarpPrismHallucination:
						icon: "warpprism.jpg"
						hotkeyCode: "WarpPrismHallucination/Sentry"
						displayText: "Hallucinate Warp Prism"
						if: -> @hallucinateCard
					PhoenixHallucination:
						icon: "phoenix.jpg"
						hotkeyCode: "PhoenixHallucination/Sentry"
						displayText: "Hallucinate Phoenix"
						if: -> @hallucinateCard
					OracleHallucination:
						icon: "oracle.jpg"
						hotkeyCode: "OracleHallucination/Sentry"
						displayText: "Hallucinate Oracle"
						if: -> @hallucinateCard
					VoidRayHallucination:
						icon: "voidray.jpg"
						hotkeyCode: "VoidRayHallucination/Sentry"
						displayText: "Hallucinate Void Ray"
						if: -> @hallucinateCard
			Adept:
				icon: "adept.jpg"
				displayText: "Adept"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					AdeptPhaseShift:
						icon: "PsionicTransfer.png"
						hotkeyCode: "AdeptPhaseShift/Adept"
						displayText: "Psionic Transfer"
			HighTemplar:
				icon: "hightemplar.jpg"
				displayText: "High Templar"
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.archonWarp']
					Feedback:
						icon: "Feedback.png"
						hotkeyCode: "Feedback/HighTemplar"
						displayText: "Feedback"
					PsiStorm:
						icon: "PsiStorm.png"
						hotkeyCode: "PsiStorm/HighTemplar"
						displayText: "Psionic Storm"
			DarkTemplar:
				icon: "darktemplar.jpg"
				displayText: "Dark Templar"
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.archonWarp']
					DarkTemplarBlink:
						icon: "ShadowStride.png"
						hotkeyCode: "DarkTemplarBlink/DarkTemplar"
						displayText: "Shadow Stride"
			Archon:
				icon: "archon.jpg"
				displayText: "Archon"
				commands:
					inherit: ['unit.movement', 'unit.combat']
			Observer:
				icon: "observer.jpg"
				displayText: "Observer"
				commands:
					inherit: ['unit.movement']
					SurveillanceMode:
						icon: "SurveillanceMode.png"
						hotkeyCode: "MorphtoObserverSiege/Observer"
						displayText: "Surveillance Mode"
						if: -> not @surveillance
						on: -> @surveillance = yes
					ObserverMode:
						icon: "ObserverMode.png"
						hotkeyCode: "MorphtoObserver/Observer"
						displayText: "Observer Mode"
						if: -> @surveillance
						on: -> @surveillance = no
			WarpPrism:
				icon: "warpprism.jpg"
				displayText: "Warp Prism"
				commands:
					inherit: ['unit.movement', 'unit.load']
					PhasingMode:
						icon: "PhasingMode.png"
						hotkeyCode: "PhasingMode/WarpPrism"
						displayText: "Phasing Mode"
						if: -> not @phasing
						on: -> @phasing = yes
					TransportMode:
						icon: "TransportMode.png"
						hotkeyCode: "TransportMode/WarpPrism"
						displayText: "Transport Mode"
						if: -> @phasing
						on: -> @phasing = no
			Immortal:
				icon: "immortal.jpg"
				displayText: "Immortal"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					ImmortalOverload:
						icon: "ImmortalBarrier.png"
						hotkeyCode: "ImmortalOverload/Immortal"
						displayText: "Barrier"
			Colossus:
				icon: "colossus.jpg"
				displayText: "Colossus"
				commands:
					inherit: ['unit.movement', 'unit.combat']
			Disruptor:
				icon: "disruptor.jpg"
				displayText: "Disruptor"
				commands:
					inherit: ['unit.movement', 'unit.cancel']
					PurificationNovaTargeted:
						icon: "PurificationNova.png"
						hotkeyCode: "PurificationNovaTargeted/Disruptor"
						displayText: "Purification Nova"
			Phoenix:
				icon: "phoenix.jpg"
				displayText: "Phoenix"
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.cancel']
					GravitonBeam:
						icon: "GravitonBeam.png"
						hotkeyCode: "GravitonBeam/Phoenix"
						displayText: "Graviton Beam"
			VoidRay:
				icon: "voidray.jpg"
				displayText: "Void Ray"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					VoidRaySwarmDamageBoost:
						icon: "prismatic_beams.png"
						hotkeyCode: "VoidRaySwarmDamageBoost/VoidRay"
						displayText: "Prismatic Alignment"
			Oracle:
				icon: "oracle.jpg"
				displayText: "Oracle"
				commands:
					inherit: ['unit.movement', 'unit.cancel']
					OracleAttack:
						icon: "Attack.png"
						hotkeyCode: "OracleAttack"
						displayText: "Attack"
					OracleWeaponOn:
						icon: "PulsarBeam.png"
						hotkeyCode: "OracleWeaponOn/Oracle"
						displayText: "Activate Pulsar Beam"
						on: -> @weapon = yes
						if: -> not @weapon
					OracleWeaponOff:
						icon: "PulsarBeamOff.jpg"
						hotkeyCode: "OracleWeaponOff/Oracle"
						displayText: "Deactivate Pulsar Beam"
						on: -> @weapon = no
						if: -> @weapon
					OracleRevelation:
						icon: "OracleRevelation.png"
						hotkeyCode: "OracleRevelation/Oracle"
						displayText: "Revelation"
					OracleBuildStasisTrap:
						icon: "StasisWard.jpg"
						hotkeyCode: "OracleBuildStasisTrap/Oracle"
						displayText: "Stasis Ward"
			Tempest:
				icon: "Tempest.png"
				displayText: "Tempest"
				commands:
					inherit: ['unit.movement', 'unit.combat']
			Carrier:
				icon: "carrier.jpg"
				displayText: "Carrier"
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.cancel']
					Interceptor:
						icon: "TrainInterceptors.gif"
						hotkeyCode: "Interceptor/Carrier"
						displayText: "Build Interceptor"
			Mothership:
				icon: "mothership.jpg"
				displayText: "Mothership"
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.cancel']
					MothershipMassRecall:
						icon: "MassRecall.png"
						hotkeyCode: "MothershipMassRecall/Mothership"
						displayText: "Mass Recall"
					TemporalField:
						icon: "TemporalField.png"
						hotkeyCode: "TemporalField/Mothership"
						displayText: "Time Warp"
		versus_buildings:
			Nexus:
				icon: "nexus.jpg"
				displayText: "Nexus"
				commands:
					inherit: ['unit.cancel', 'unit.rally']
					Probe:
						icon: "probe.jpg"
						hotkeyCode: "Probe/Nexus"
						displayText: "Probe"
					ChronoBoost:
						icon: "ChronoBoost.png"
						hotkeyCode: "ChronoBoostEnergyCost/Nexus"
						displayText: "Chrono Boost"
					NexusMassRecall:
						icon: "MassRecall.png"
						hotkeyCode: "NexusMassRecall/Nexus"
						displayText: "Mass Recall"
					EnergyRecharge:
						icon: "coop_stetmann_energyconfig.png"
						hotkeyCode: "EnergyRecharge/Nexus"
						displayText: "Energy Recharge"
					Mothership:
						icon: "mothership.jpg"
						hotkeyCode: "Mothership/Nexus"
						displayText: "Mothership"
			Pylon:
				icon: "pylon.jpg"
				displayText: "Pylon"
				commands:
					inherit: ['unit.cancel']
			Assimilator:
				icon: "assimilator.jpg"
				displayText: "Assimilator"
				commands:
					inherit: ['unit.cancel']
			Gateway:
				icon: "gateway.jpg"
				displayText: "Gateway"
				commands:
					inherit: ['unit.cancel', 'unit.rally']
					Zealot:
						icon: "zealot.jpg"
						hotkeyCode: "Zealot"
						displayText: "Zealot"
					Stalker:
						icon: "stalker.jpg"
						hotkeyCode: "Stalker"
						displayText: "Stalker"
					Sentry:
						icon: "sentry.jpg"
						hotkeyCode: "Sentry"
						displayText: "Sentry"
					WarpInAdept:
						icon: "adept.jpg"
						hotkeyCode: "WarpInAdept/Gateway"
						displayText: "Adept"
					HighTemplar:
						icon: "hightemplar.jpg"
						hotkeyCode: "HighTemplar"
						displayText: "High Templar"
					DarkTemplar:
						icon: "darktemplar.jpg"
						hotkeyCode: "DarkTemplar"
						displayText: "Dark Templar"
					UpgradeToWarpGate:
						icon: "warpgate.jpg"
						hotkeyCode: "UpgradeToWarpGate/Gateway"
						displayText: "Transform to Warp Gate"
			WarpGate:
				icon: "warpgate.jpg"
				displayText: "Warp Gate"
				commands:
					inherit: ['unit.cancel']
					Zealot:
						icon: "zealot.jpg"
						hotkeyCode: "Zealot"
						displayText: "Warp In Zealot"
					Stalker:
						icon: "stalker.jpg"
						hotkeyCode: "Stalker"
						displayText: "Warp In Stalker"
					Sentry:
						icon: "sentry.jpg"
						hotkeyCode: "Sentry"
						displayText: "Warp In Sentry"
					WarpInAdept:
						icon: "adept.jpg"
						hotkeyCode: "WarpInAdept/WarpGate"
						displayText: "Warp In Adept"
					HighTemplar:
						icon: "hightemplar.jpg"
						hotkeyCode: "HighTemplar"
						displayText: "Warp In High Templar"
					DarkTemplar:
						icon: "darktemplar.jpg"
						hotkeyCode: "DarkTemplar"
						displayText: "Warp In Dark Templar"
					MorphBackToGateway:
						icon: "gateway.jpg"
						hotkeyCode: "MorphBackToGateway/WarpGate"
						displayText: "Transform to Gateway"
			Forge:
				icon: "forge.jpg"
				displayText: "Forge"
				commands:
					inherit: ['unit.cancel']
					ProtossGroundWeaponsLevel1:
						icon: "ProtossGroundWeaponsLevel1.gif"
						hotkeyCode: "ProtossGroundWeaponsLevel1/Forge"
						displayText: "Ground Weapons"
					ProtossGroundArmorLevel1:
						icon: "ProtossGroundArmorLevel1.gif"
						hotkeyCode: "ProtossGroundArmorLevel1/Forge"
						displayText: "Ground Armor"
					ProtossShieldsLevel1:
						icon: "ProtossShieldsLevel1.gif"
						hotkeyCode: "ProtossShieldsLevel1/Forge"
						displayText: "Plasma Shields"
			PhotonCannon:
				icon: "photoncannon.jpg"
				displayText: "Photon Cannon"
				commands:
					inherit: ['unit.combat', 'unit.cancel']
			ShieldBattery:
				icon: "shieldbattery.jpg"
				displayText: "Shield Battery"
				commands:
					inherit: ['unit.cancel']
					ShieldBatteryRecharge:
						icon: "shieldbattery.jpg"
						hotkeyCode: "ShieldBatteryRecharge/ShieldBattery"
						displayText: "Restore"
					ShieldBatteryStructureBarrier:
						icon: "ImmortalBarrier.png"
						hotkeyCode: "ShieldBatteryStructureBarrier/ShieldBattery"
						displayText: "Battery Overcharge"
			CyberneticsCore:
				icon: "cyberneticscore.jpg"
				displayText: "Cybernetics Core"
				commands:
					inherit: ['unit.cancel']
					ProtossAirWeaponsLevel1:
						icon: "ProtossAirWeaponsLevel1.gif"
						hotkeyCode: "ProtossAirWeaponsLevel1/CyberneticsCore"
						displayText: "Air Weapons"
					ProtossAirArmorLevel1:
						icon: "ProtossAirArmorLevel1.gif"
						hotkeyCode: "ProtossAirArmorLevel1/CyberneticsCore"
						displayText: "Air Armor"
					ResearchWarpGate:
						icon: "ResearchWarpgate.gif"
						hotkeyCode: "ResearchWarpGate/CyberneticsCore"
						displayText: "Research Warp Gate"
			RoboticsFacility:
				icon: "roboticsfacility.jpg"
				displayText: "Robotics Facility"
				commands:
					inherit: ['unit.cancel', 'unit.rally']
					Observer:
						icon: "observer.jpg"
						hotkeyCode: "Observer/RoboticsFacility"
						displayText: "Observer"
					WarpPrism:
						icon: "warpprism.jpg"
						hotkeyCode: "WarpPrism/RoboticsFacility"
						displayText: "Warp Prism"
					Immortal:
						icon: "immortal.jpg"
						hotkeyCode: "Immortal/RoboticsFacility"
						displayText: "Immortal"
					Colossus:
						icon: "colossus.jpg"
						hotkeyCode: "Colossus/RoboticsFacility"
						displayText: "Colossus"
					WarpinDisruptor:
						icon: "disruptor.jpg"
						hotkeyCode: "WarpinDisruptor/RoboticsFacility"
						displayText: "Disruptor"
			RoboticsBay:
				icon: "roboticsbay.jpg"
				displayText: "Robotics Bay"
				commands:
					inherit: ['unit.cancel']
					ResearchGraviticBooster:
						icon: "ObserverSpeed.gif"
						hotkeyCode: "ResearchGraviticBooster/RoboticsBay"
						displayText: "Gravitic Boosters"
					ResearchGraviticDrive:
						icon: "WarpPrismSpeed.gif"
						hotkeyCode: "ResearchGraviticDrive/RoboticsBay"
						displayText: "Gravitic Drive"
					ResearchExtendedThermalLance:
						icon: "ColossusRange.gif"
						hotkeyCode: "ResearchExtendedThermalLance/RoboticsBay"
						displayText: "Extended Thermal Lance"
			Stargate:
				icon: "stargate.jpg"
				displayText: "Stargate"
				commands:
					inherit: ['unit.cancel', 'unit.rally']
					Phoenix:
						icon: "phoenix.jpg"
						hotkeyCode: "Phoenix/Stargate"
						displayText: "Phoenix"
					Oracle:
						icon: "oracle.jpg"
						hotkeyCode: "Oracle/Stargate"
						displayText: "Oracle"
					VoidRay:
						icon: "voidray.jpg"
						hotkeyCode: "VoidRay/Stargate"
						displayText: "Void Ray"
					Tempest:
						icon: "Tempest.png"
						hotkeyCode: "Tempest/Stargate"
						displayText: "Tempest"
					Carrier:
						icon: "carrier.jpg"
						hotkeyCode: "Carrier/Stargate"
						displayText: "Carrier"
			TwilightCouncil:
				icon: "twilightcouncil.jpg"
				displayText: "Twilight Council"
				commands:
					inherit: ['unit.cancel']
					ResearchCharge:
						icon: "Charge.png"
						hotkeyCode: "ResearchCharge/TwilightCouncil"
						displayText: "Charge"
					ResearchStalkerTeleport:
						icon: "Blink.png"
						hotkeyCode: "ResearchStalkerTeleport/TwilightCouncil"
						displayText: "Blink"
					AdeptResearchPiercingUpgrade:
						icon: "ResonatingGlaives.jpg"
						hotkeyCode: "AdeptResearchPiercingUpgrade/TwilightCouncil"
						displayText: "Resonating Glaives"
			TemplarArchive:
				icon: "templararchive.jpg"
				displayText: "Templar Archives"
				commands:
					inherit: ['unit.cancel']
					ResearchPsiStorm:
						icon: "PsiStorm.png"
						hotkeyCode: "ResearchPsiStorm/TemplarArchive"
						displayText: "Psionic Storm"
			DarkShrine:
				icon: "darkshrine.jpg"
				displayText: "Dark Shrine"
				commands:
					inherit: ['unit.cancel']
					ResearchDarkTemplarBlink:
						icon: "ShadowStride.png"
						hotkeyCode: "ResearchDarkTemplarBlink/DarkShrine"
						displayText: "Shadow Stride"
			FleetBeacon:
				icon: "fleetbeacon.jpg"
				displayText: "Fleet Beacon"
				commands:
					inherit: ['unit.cancel']
					AnionPulseCrystals:
						icon: "AnionPulseCrystals.png"
						hotkeyCode: "AnionPulseCrystals/FleetBeacon"
						displayText: "Anion Pulse-Crystals"
					ResearchTempestDisintegration:
						icon: "TectonicDestabilizers.png"
						hotkeyCode: "ResearchTempestDisintegration/FleetBeacon"
						displayText: "Tectonic Destabilizers"
					ResearchInterceptorLaunchSpeedUpgrade:
						icon: "GravitonCatapult.gif"
						hotkeyCode: "ResearchInterceptorLaunchSpeedUpgrade/FleetBeacon"
						displayText: "Graviton Catapult"
		campaign_units:
			ZealotAiurCamp:
				icon: "zealot_aiur.jpg"
				displayText: "Aiur Zealot"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Charge:
						icon: "Charge.png"
						hotkeyCode: "Charge/ZealotAiur"
						displayText: "Charge"
					VoidZealotWhirlwind:
						icon: "coop_fenix_whirlwind.png"
						hotkeyCode: "VoidZealotWhirlwind/ZealotAiur"
						displayText: "Whirlwind"
			CenturionCamp:
				icon: "centurion.jpg"
				displayText: "Centurion"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					VoidZealotShadowCharge:
						icon: "ShadowCharge.png"
						hotkeyCode: "VoidZealotShadowCharge/ZealotShakuras"
						displayText: "Shadow Charge"
					Darkcoil:
						icon: "Darkcoil.png"
						hotkeyCode: "VoidZealotShadowChargeStun/ZealotShakuras"
						displayText: "Dark Coil"
			SentinelCamp:
				icon: "sentinel.jpg"
				displayText: "Sentinel"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Charge:
						icon: "Charge.png"
						hotkeyCode: "Charge/ZealotPurifier"
						displayText: "Charge"
			DragoonCamp:
				icon: "dragoon.png"
				displayText: "Dragoon"
				commands:
					inherit: ['unit.movement', 'unit.combat']
			StalkerShakurasCamp:
				icon: "stalker.jpg"
				displayText: "Instigator (Stalker)"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Blink:
						icon: "Blink.png"
						hotkeyCode: "Blink/Stalker"
						displayText: "Blink"
			SlayerCamp:
				icon: "slayer.jpg"
				displayText: "Slayer"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Blink:
						icon: "Blink.png"
						hotkeyCode: "Blink/Stalker"
						displayText: "Blink"
			AdeptCamp:
				icon: "coop_fenix_adept.jpg"
				displayText: "Adept"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					PsionicTransfer:
						icon: "PsionicTransfer.png"
						hotkeyCode: "AdeptPhaseShift/Adept"
						displayText: "Psionic Transfer"
			SentryAiurCamp:
				icon: "sentry.jpg"
				displayText: "Aiur Sentry"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					GuardianShield:
						icon: "GuardianShield.gif"
						hotkeyCode: "GuardianShield/SentryAiur"
						displayText: "Guardian Shield"
					ShieldRepair:
						icon: "shieldbattery.jpg"
						hotkeyCode: "VoidSentryShieldRepairDouble/SentryAiur"
						displayText: "Shield Repair"
			EnergizerCamp:
				icon: "energizer.jpg"
				displayText: "Energizer"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					VoidSentryChronoBeam:
						icon: "ChronoBoost.png"
						hotkeyCode: "VoidSentryChronoBeam/SentryPurifier"
						displayText: "Chrono Beam"
					EnergizerReclamation:
						icon: "coop_zeratul_mindcontrol.png"
						hotkeyCode: "EnergizerReclamation/SentryPurifier"
						displayText: "Reclamation"
					PhasingMode:
						icon: "PhasingMode.png"
						hotkeyCode: "VoidSentryPhasingMode/SentryPurifier"
						displayText: "Phasing Mode"
						if: -> not @phasing
						on: -> @phasing = yes
					MobileMode:
						icon: "TransportMode.png"
						hotkeyCode: "VoidSentryMobileMode/SentryPurifier"
						displayText: "Mobile Mode"
						if: -> @phasing
						on: -> @phasing = no
			HavocCamp:
				icon: "havoc.jpg"
				displayText: "Havoc"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					ForceField:
						icon: "ForceField.png"
						hotkeyCode: "SentryTaldarimForceField/Monitor"
						displayText: "Force Field"
					TargetLock:
						icon: "LockOn.jpg"
						hotkeyCode: "TargetLock/Monitor"
						displayText: "Target Lock"
			DarkTemplarShakurasCamp:
				icon: "darktemplar.jpg"
				displayText: "Nerazim Dark Templar"
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.archonWarp']
					ShadowDash:
						icon: "coop_vorazun_dtblink.png"
						hotkeyCode: "DarkTemplarShadowDash/DarkTemplarShakuras"
						displayText: "Shadow Dash"
					ShadowFury:
						icon: "coop_vorazun_shadowfury.png"
						hotkeyCode: "VoidDarkTemplarShadowFury/DarkTemplarShakuras"
						displayText: "Shadow Fury"
					VoidStasis:
						icon: "coop_vorazun_voidstasis.png"
						hotkeyCode: "VoidStasis/DarkTemplarShakuras"
						displayText: "Void Stasis"
			AvengerCamp:
				icon: "darktemplar.jpg"
				displayText: "Avenger"
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.archonWarp']
			BloodHunterCamp:
				icon: "coop_vorazun_shadowguard.jpg"
				displayText: "Blood Hunter"
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.archonWarp']
					VoidStasis:
						icon: "coop_vorazun_voidstasis.png"
						hotkeyCode: "VoidStasis/DarkTemplarTaldarim"
						displayText: "Void Stasis"
			AscendantCamp:
				icon: "ascendant.jpg"
				displayText: "Ascendant"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					PsiOrb:
						icon: "PsiStorm.png"
						hotkeyCode: "VoidHighTemplarPsiOrb/HighTemplarTaldarim"
						displayText: "Psionic Orb"
					MindBlast:
						icon: "MindBlast.jpg"
						hotkeyCode: "VoidHighTemplarMindBlast/HighTemplarTaldarim"
						displayText: "Mind Blast"
					Sacrifice:
						icon: "Feedback.png"
						hotkeyCode: "AscendantSacrifice/HighTemplarTaldarim"
						displayText: "Sacrifice"
			DarkArchonCamp:
				icon: "darkarchon.jpg"
				displayText: "Dark Archon"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Confusion:
						icon: "coop_zeratul_maelstrom.png"
						hotkeyCode: "DarkArchonConfusion/DarkArchon"
						displayText: "Confusion"
					MindControl:
						icon: "coop_zeratul_mindcontrol.png"
						hotkeyCode: "DarkArchonMindControl/DarkArchon"
						displayText: "Mind Control"
			ImmortalCamp:
				icon: "immortal.jpg"
				displayText: "Immortal (Aiur)"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					ImmortalOverload:
						icon: "ImmortalBarrier.png"
						hotkeyCode: "ImmortalOverload/Immortal"
						displayText: "Barrier"
			AnnihilatorCamp:
				icon: "coop_karax_immortal.jpg"
				displayText: "Annihilator"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					ShadowCannon:
						icon: "ShadowCannon.png"
						hotkeyCode: "ImmortalShakurasShadowCannon/ImmortalShakuras"
						displayText: "Shadow Cannon"
			VanguardCamp:
				icon: "vanguard.jpg"
				displayText: "Vanguard"
				commands:
					inherit: ['unit.movement', 'unit.combat']
			ReaverCamp:
				icon: "reaver.png"
				displayText: "Reaver"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					ReaverScarabs:
						icon: "reaver.png"
						hotkeyCode: "ReaverScarabs/Reaver"
						displayText: "Build Scarab"
			WrathwalkerCamp:
				icon: "wrathwalker.jpg"
				displayText: "Wrathwalker"
				commands:
					inherit: ['unit.movement', 'unit.combat']
			ScoutCamp:
				icon: "coop_fenix_scout.jpg"
				displayText: "Scout"
				commands:
					inherit: ['unit.movement', 'unit.combat']
			CorsairCamp:
				icon: "corsair.jpg"
				displayText: "Corsair"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					DisruptionWeb:
						icon: "BlindingCloud.png"
						hotkeyCode: "CorsairMPDisruptionWeb/CorsairMP"
						displayText: "Disruption Web"
			MirageCamp:
				icon: "mirage.jpg"
				displayText: "Mirage"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					GravitonBeam:
						icon: "GravitonBeam.png"
						hotkeyCode: "GravitonBeam/PhoenixPurifier"
						displayText: "Graviton Beam"
			ArbiterCamp:
				icon: "coop_fenix_cybrosarbiter.jpg"
				displayText: "Arbiter"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					ArbiterRecall:
						icon: "MassRecall.png"
						hotkeyCode: "ArbiterMPRecall/ArbiterMP"
						displayText: "Recall"
					StasisField:
						icon: "StasisWard.jpg"
						hotkeyCode: "ArbiterMPStasisField/ArbiterMP"
						displayText: "Stasis Field"
			PurifierTempestCamp:
				icon: "Tempest.png"
				displayText: "Purifier Tempest"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					LightningBomb:
						icon: "TectonicDestabilizers.png"
						hotkeyCode: "LightningBomb/Tempest"
						displayText: "Disintegration"
			VoidRayCamp:
				icon: "voidray.jpg"
				displayText: "Void Ray (Nerazim)"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					PrismaticAlignment:
						icon: "PrismaticAlignment.png"
						hotkeyCode: "VoidRaySwarmDamageBoost/VoidRay"
						displayText: "Prismatic Alignment"
			DestroyerCamp:
				icon: "coop_alarak_destroyer.jpg"
				displayText: "Destroyer"
				commands:
					inherit: ['unit.movement', 'unit.combat']
			MothershipCamp:
				icon: "mothership.jpg"
				displayText: "Mothership (Aiur)"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					PlanetCracker:
						icon: "coop_karax_purifierbeam.png"
						hotkeyCode: "PlanetCracker/MothershipAiur06"
						displayText: "Planet Cracker"
						if: -> not @cracking
						on: -> @cracking = yes
					PlanetCrackerOff:
						icon: "Stop.png"
						hotkeyCode: "PlanetCrackerOff/MothershipAiur06"
						displayText: "Cancel Planet Cracker"
						if: -> @cracking
						on: -> @cracking = no
					MassRecall:
						icon: "MassRecall.png"
						hotkeyCode: "MassRecall/Mothership"
						displayText: "Mass Recall"
					TemporalField:
						icon: "TemporalField.png"
						hotkeyCode: "TemporalField/Mothership"
						displayText: "Time Warp"
			ZeratulCamp:
				icon: "zeratul_sc2_portrait1.jpg"
				displayText: "Zeratul"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Blink:
						icon: "BlinkZeratul.png"
						hotkeyCode: "ZeratulBlink/Zeratul"
						displayText: "Blink"
					VoidPrison:
						icon: "VoidPrison.png"
						hotkeyCode: "VoidPrison/Zeratul"
						displayText: "Void Prison (WoL / LotV)"
					ShadowStrike:
						icon: "coop_zeratul_psionicgale.png"
						hotkeyCode: "ZeratulShadowStrike/ZeratulVoid"
						displayText: "Shadow Strike (LotV)"
					VoidArmor:
						icon: "coop_zeratul_shadebarrier.png"
						hotkeyCode: "ZeratulVoidArmor/ZeratulVoid"
						displayText: "Void Armor (LotV)"
			AlarakCamp:
				icon: "coop_portrait_alarak.png"
				displayText: "Alarak (Campaign)"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					DestructionWave:
						icon: "DestructionWave.jpg"
						hotkeyCode: "AlarakKnockback/AlarakChampion"
						displayText: "Destruction Wave"
					DeadlyCharge:
						icon: "DeadlyCharge.jpg"
						hotkeyCode: "AlarakDeadlyCharge/AlarakChampion"
						displayText: "Deadly Charge"
			VorazunCamp:
				icon: "coop_portrait_vorazun.png"
				displayText: "Vorazun (Campaign)"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					ShadowDash:
						icon: "coop_vorazun_dtblink.png"
						hotkeyCode: "VorazunBlink/VorazunChampion"
						displayText: "Shadow Dash"
					ShadowFury:
						icon: "coop_vorazun_shadowfury.png"
						hotkeyCode: "MohandarOmnislash/VorazunChampion"
						displayText: "Shadow Strike"
			KaraxCamp:
				icon: "coop_portrait_karax.png"
				displayText: "Karax (Campaign)"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Reclamation:
						icon: "Reclamation.jpg"
						hotkeyCode: "Reclamation/KaraxChampion"
						displayText: "Reclamation"
					PhaseCannon:
						icon: "PhaseCannon.jpg"
						hotkeyCode: "PhaseCannon/KaraxChampion"
						displayText: "Phase Cannon"
			SelendisCamp:
				icon: "carrier.jpg"
				displayText: "Selendis"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Interceptor:
						icon: "TrainInterceptors.gif"
						hotkeyCode: "Interceptor/Selendis"
						displayText: "Build Interceptor"
		campaign_buildings:
			KhaydarinMonolithCamp:
				icon: "khaydarinmonolith.jpg"
				displayText: "Khaydarin Monolith"
				commands:
					inherit: ['unit.combat', 'unit.cancel']
			DarkPylonCamp:
				icon: "coop_vorazun_darkpylon.jpg"
				displayText: "Dark Pylon"
				commands:
					inherit: ['unit.cancel']
					DarkPylonRecall:
						icon: "coop_vorazun_recall.png"
						hotkeyCode: "DarkPylonRecall/DarkPylon"
						displayText: "Recall"
			RoboticsFacilityWarpCamp:
				icon: "roboticsfacility.jpg"
				displayText: "Warp Robotics Facility"
				commands:
					inherit: ['unit.cancel']
					Observer:
						icon: "observer.jpg"
						hotkeyCode: "Observer/RoboticsFacilityWarp"
						displayText: "Warp In Observer"
					Immortal:
						icon: "immortal.jpg"
						hotkeyCode: "Immortal/RoboticsFacilityWarp"
						displayText: "Warp In Immortal"
					Colossus:
						icon: "colossus.jpg"
						hotkeyCode: "Colossus/RoboticsFacilityWarp"
						displayText: "Warp In Colossus"
			StargateWarpCamp:
				icon: "stargate.jpg"
				displayText: "Warp Stargate"
				commands:
					inherit: ['unit.cancel']
					Phoenix:
						icon: "phoenix.jpg"
						hotkeyCode: "Phoenix/StargateWarp"
						displayText: "Warp In Phoenix"
					Oracle:
						icon: "oracle.jpg"
						hotkeyCode: "Oracle/StargateWarp"
						displayText: "Warp In Oracle"
					VoidRay:
						icon: "voidray.jpg"
						hotkeyCode: "VoidRay/StargateWarp"
						displayText: "Warp In Void Ray"
					Arbiter:
						icon: "coop_fenix_cybrosarbiter.jpg"
						hotkeyCode: "Arbiter/StargateWarp"
						displayText: "Warp In Arbiter"
					Carrier:
						icon: "carrier.jpg"
						hotkeyCode: "Carrier/StargateWarp"
						displayText: "Warp In Carrier"
		coop_artanis:
			ZealotArtanis:
				icon: "coop_artanis_zealot.jpg"
				displayText: "Zealot (Artanis)"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Charge:
						icon: "Charge.png"
						hotkeyCode: "Charge/ZealotAiur"
						displayText: "Charge"
					Whirlwind:
						icon: "coop_fenix_whirlwind.png"
						hotkeyCode: "VoidZealotWhirlwind/ZealotAiur"
						displayText: "Whirlwind"
			DragoonArtanis:
				icon: "coop_artanis_dragoon.jpg"
				displayText: "Dragoon"
				commands:
					inherit: ['unit.movement', 'unit.combat']
			HighTemplarArtanis:
				icon: "coop_artanis_hightemplar.jpg"
				displayText: "High Templar"
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.archonWarp']
					Feedback:
						icon: "Feedback.png"
						hotkeyCode: "Feedback/HighTemplar"
						displayText: "Feedback"
					PsiStorm:
						icon: "PsiStorm.png"
						hotkeyCode: "PsiStorm/HighTemplar"
						displayText: "Psionic Storm"
			ArchonArtanis:
				icon: "coop_artanis_archon.jpg"
				displayText: "High Archon"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Feedback:
						icon: "Feedback.png"
						hotkeyCode: "Feedback/Archon"
						displayText: "Feedback"
					PsiStorm:
						icon: "PsiStorm.png"
						hotkeyCode: "PsiStorm/Archon"
						displayText: "Psionic Storm"
			ImmortalArtanis:
				icon: "coop_artanis_immortal.jpg"
				displayText: "Immortal"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					ImmortalOverload:
						icon: "ImmortalBarrier.png"
						hotkeyCode: "ImmortalOverload/Immortal"
						displayText: "Barrier"
			ReaverArtanis:
				icon: "coop_artanis_reaver.jpg"
				displayText: "Reaver"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					ReaverScarabs:
						icon: "coop_artanis_reaver.jpg"
						hotkeyCode: "ReaverScarabs/Reaver"
						displayText: "Build Scarab"
			PhoenixArtanis:
				icon: "coop_artanis_phoenix.jpg"
				displayText: "Phoenix"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					GravitonBeam:
						icon: "GravitonBeam.png"
						hotkeyCode: "GravitonBeam/Phoenix"
						displayText: "Graviton Beam"
			TempestArtanis:
				icon: "coop_artanis_tempest.jpg"
				displayText: "Tempest"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					LightningBomb:
						icon: "TectonicDestabilizers.png"
						hotkeyCode: "LightningBomb/Tempest"
						displayText: "Disintegration"
			TwilightCouncilArtanis:
				icon: "twilightcouncil.jpg"
				displayText: "Twilight Council (Artanis)"
				commands:
					inherit: ['unit.cancel']
					ResearchCharge:
						icon: "Charge.png"
						hotkeyCode: "ResearchCharge/TwilightCouncil"
						displayText: "Charge"
					ResearchWhirlwind:
						icon: "coop_fenix_whirlwind.png"
						hotkeyCode: "ResearchWhirlwind/TwilightCouncil"
						displayText: "Whirlwind"
					ResearchDragoonRange:
						icon: "coop_artanis_dragoon.jpg"
						hotkeyCode: "ResearchDragoonRange/TwilightCouncil"
						displayText: "Singularity Charge"
					ResearchDragoonChassis:
						icon: "coop_artanis_dragoon.jpg"
						hotkeyCode: "ResearchDragoonChassis/TwilightCouncil"
						displayText: "Trillic Compression"
			RoboticsFacilityArtanis:
				icon: "roboticsfacility.jpg"
				displayText: "Robotics Facility (Artanis)"
				commands:
					inherit: ['unit.cancel', 'unit.rally']
					Immortal:
						icon: "coop_artanis_immortal.jpg"
						hotkeyCode: "Immortal/RoboticsFacilityWarp"
						displayText: "Warp In Immortal"
					Observer:
						icon: "observer.jpg"
						hotkeyCode: "Observer/RoboticsFacilityWarp"
						displayText: "Warp In Observer"
					Reaver:
						icon: "coop_artanis_reaver.jpg"
						hotkeyCode: "Immortal/RoboticsFacility"
						displayText: "Warp In Reaver"
			RoboticsBayArtanis:
				icon: "roboticsbay.jpg"
				displayText: "Robotics Bay (Artanis)"
				commands:
					inherit: ['unit.cancel']
					ScarabCount:
						icon: "coop_artanis_reaver.jpg"
						hotkeyCode: "ResearchReaverIncreasedScarabCount/RoboticsBay"
						displayText: "Scarab Capacity"
					ScarabSplash:
						icon: "coop_artanis_reaver.jpg"
						hotkeyCode: "ResearchReaverIncreasedScarabSplashRadius/RoboticsBay"
						displayText: "Solarite Payload"
					ObserverSpeed:
						icon: "ObserverSpeed.gif"
						hotkeyCode: "ResearchGraviticBooster/RoboticsBay"
						displayText: "Gravitic Boosters"
			TemplarArchiveArtanis:
				icon: "templararchive.jpg"
				displayText: "Templar Archives (Artanis)"
				commands:
					inherit: ['unit.cancel']
					ResearchPsiStorm:
						icon: "PsiStorm.png"
						hotkeyCode: "ResearchPsiStorm/TemplarArchive"
						displayText: "Psionic Storm"
					ResearchHighTemplarEnergy:
						icon: "Feedback.png"
						hotkeyCode: "ResearchHighTemplarEnergyUpgrade/TemplarArchive"
						displayText: "Khaydarin Amulet"
					ResearchHealingStorm:
						icon: "coop_artanis_shieldovercharge.png"
						hotkeyCode: "ResearchHealingPsionicStorm/TemplarArchive"
						displayText: "Plasma Surge"
			FleetBeaconArtanis:
				icon: "fleetbeacon.jpg"
				displayText: "Fleet Beacon (Artanis)"
				commands:
					inherit: ['unit.cancel']
					DoubleGravitonBeam:
						icon: "GravitonBeam.png"
						hotkeyCode: "ResearchDoubleGravitonBeam/FleetBeacon"
						displayText: "Double Graviton Beam"
					AnionPulseCrystals:
						icon: "AnionPulseCrystals.png"
						hotkeyCode: "AnionPulseCrystals/FleetBeacon"
						displayText: "Anion Pulse-Crystals"
					TempestDisintegration:
						icon: "TectonicDestabilizers.png"
						hotkeyCode: "ResearchTempestDisintegration/FleetBeacon"
						displayText: "Disintegration"
		coop_vorazun:
			CenturionVorazun:
				icon: "coop_vorazun_centurion.jpg"
				displayText: "Centurion"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					ShadowCharge:
						icon: "ShadowCharge.png"
						hotkeyCode: "VoidZealotShadowCharge/ZealotShakuras"
						displayText: "Shadow Charge"
					Darkcoil:
						icon: "Darkcoil.png"
						hotkeyCode: "VoidZealotShadowChargeStun/ZealotShakuras"
						displayText: "Dark Coil"
			StalkerVorazun:
				icon: "coop_vorazun_stalker.jpg"
				displayText: "Stalker (Vorazun)"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Blink:
						icon: "Blink.png"
						hotkeyCode: "Blink/Stalker"
						displayText: "Blink"
			DarkTemplarVorazun:
				icon: "coop_vorazun_darktemplar.jpg"
				displayText: "Dark Templar (Vorazun)"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					ShadowDash:
						icon: "coop_vorazun_dtblink.png"
						hotkeyCode: "DarkTemplarShadowDash/DarkTemplarShakuras"
						displayText: "Shadow Dash"
					ShadowFury:
						icon: "coop_vorazun_shadowfury.png"
						hotkeyCode: "VoidDarkTemplarShadowFury/DarkTemplarShakuras"
						displayText: "Shadow Fury"
					VoidStasis:
						icon: "coop_vorazun_voidstasis.png"
						hotkeyCode: "VoidStasis/DarkTemplarShakuras"
						displayText: "Void Stasis"
			ShadowGuardVorazun:
				icon: "coop_vorazun_shadowguard.jpg"
				displayText: "Shadow Guard"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Blink:
						icon: "coop_vorazun_dtblink.png"
						hotkeyCode: "ShadowGuardBlink/VorazunShadowGuard"
						displayText: "Blink"
					ShadowFury:
						icon: "coop_vorazun_shadowfury.png"
						hotkeyCode: "VoidShadowGuardShadowFury/VorazunShadowGuard"
						displayText: "Shadow Fury"
					VoidStasis:
						icon: "coop_vorazun_voidstasis.png"
						hotkeyCode: "VoidStasis/VorazunShadowGuard"
						displayText: "Void Stasis"
			DarkArchonVorazun:
				icon: "coop_vorazun_darkarchon.jpg"
				displayText: "Dark Archon"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Confusion:
						icon: "coop_zeratul_maelstrom.png"
						hotkeyCode: "DarkArchonConfusion/DarkArchon"
						displayText: "Confusion"
					MindControl:
						icon: "coop_zeratul_mindcontrol.png"
						hotkeyCode: "DarkArchonMindControl/DarkArchon"
						displayText: "Mind Control"
			CorsairVorazun:
				icon: "coop_vorazun_corsair.jpg"
				displayText: "Corsair"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					DisruptionWeb:
						icon: "BlindingCloud.png"
						hotkeyCode: "CorsairMPDisruptionWeb/CorsairMP"
						displayText: "Disruption Web"
			OracleVorazun:
				icon: "coop_vorazun_oracle.jpg"
				displayText: "Oracle (Vorazun)"
				commands:
					inherit: ['unit.movement', 'unit.cancel']
					OracleWeaponOn:
						icon: "PulsarBeam.png"
						hotkeyCode: "OracleWeaponOn/Oracle"
						displayText: "Pulsar Beam"
					OracleRevelation:
						icon: "OracleRevelation.png"
						hotkeyCode: "OracleRevelation/Oracle"
						displayText: "Revelation"
					StasisWard:
						icon: "StasisWard.jpg"
						hotkeyCode: "OracleBuildStasisTrap/Oracle"
						displayText: "Stasis Ward"
			VoidRayVorazun:
				icon: "coop_vorazun_voidray.jpg"
				displayText: "Void Ray (Vorazun)"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					PrismaticAlignment:
						icon: "prismatic_beams.png"
						hotkeyCode: "VoidRaySwarmDamageBoost/VoidRay"
						displayText: "Prismatic Alignment"
			DarkPylonVorazun:
				icon: "coop_vorazun_darkpylon.jpg"
				displayText: "Dark Pylon"
				commands:
					inherit: ['unit.cancel']
					DarkPylonRecall:
						icon: "coop_vorazun_recall.png"
						hotkeyCode: "DarkPylonRecall/DarkPylon"
						displayText: "Recall"
			DarkShrineVorazun:
				icon: "darkshrine.jpg"
				displayText: "Dark Shrine (Vorazun)"
				commands:
					inherit: ['unit.cancel']
					ShadowDash:
						icon: "coop_vorazun_dtblink.png"
						hotkeyCode: "ResearchShadowDash/DarkShrine"
						displayText: "Shadow Dash"
					ShadowFury:
						icon: "coop_vorazun_shadowfury.png"
						hotkeyCode: "ResearchShadowFury/DarkShrine"
						displayText: "Shadow Fury"
					VoidStasis:
						icon: "coop_vorazun_voidstasis.png"
						hotkeyCode: "ResearchVoidStasis/DarkShrine"
						displayText: "Void Stasis"
					DarkArchonMindControl:
						icon: "coop_zeratul_mindcontrol.png"
						hotkeyCode: "ResearchDarkArchonMindControl/DarkShrine"
						displayText: "Mind Control"
					DarkArchonEnergy:
						icon: "coop_vorazun_darkarchon.jpg"
						hotkeyCode: "ResearchDarkArchonFullStartingEnergy/DarkShrine"
						displayText: "Argus Crystal"
			GatewayVorazun:
				icon: "gateway.jpg"
				displayText: "Gateway / Warp Gate (Vorazun)"
				commands:
					inherit: ['unit.cancel', 'unit.rally']
					Centurion:
						icon: "coop_vorazun_centurion.jpg"
						hotkeyCode: "Zealot"
						displayText: "Centurion"
					Stalker:
						icon: "coop_vorazun_stalker.jpg"
						hotkeyCode: "Stalker"
						displayText: "Stalker"
					DarkTemplar:
						icon: "coop_vorazun_darktemplar.jpg"
						hotkeyCode: "DarkTemplar"
						displayText: "Dark Templar"
					DarkArchon:
						icon: "coop_vorazun_darkarchon.jpg"
						hotkeyCode: "DarkArchon/WarpGate"
						displayText: "Dark Archon"
		coop_karax:
			SentinelKarax:
				icon: "coop_karax_sentinel.jpg"
				displayText: "Sentinel"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Charge:
						icon: "Charge.png"
						hotkeyCode: "Charge/ZealotPurifier"
						displayText: "Charge"
			EnergizerKarax:
				icon: "coop_karax_energizer.jpg"
				displayText: "Energizer"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					ChronoBeam:
						icon: "ChronoBoost.png"
						hotkeyCode: "VoidSentryChronoBeam/SentryPurifier"
						displayText: "Chrono Beam"
					Reclamation:
						icon: "coop_zeratul_mindcontrol.png"
						hotkeyCode: "EnergizerReclamation/SentryPurifier"
						displayText: "Reclamation"
					PhasingMode:
						icon: "PhasingMode.png"
						hotkeyCode: "VoidSentryPhasingMode/SentryPurifier"
						displayText: "Phasing Mode"
						if: -> not @phasing
						on: -> @phasing = yes
					MobileMode:
						icon: "TransportMode.png"
						hotkeyCode: "VoidSentryMobileMode/SentryPurifier"
						displayText: "Mobile Mode"
						if: -> @phasing
						on: -> @phasing = no
			ImmortalKarax:
				icon: "coop_karax_immortal.jpg"
				displayText: "Immortal (Karax)"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					ShadowCannon:
						icon: "ShadowCannon.png"
						hotkeyCode: "ImmortalShakurasShadowCannon/Immortal"
						displayText: "Shadow Cannon"
			ColossusKarax:
				icon: "coop_karax_colossus.jpg"
				displayText: "Colossus (Karax)"
				commands:
					inherit: ['unit.movement', 'unit.combat']
			MirageKarax:
				icon: "coop_karax_mirage.jpg"
				displayText: "Mirage"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					GravitonBeam:
						icon: "GravitonBeam.png"
						hotkeyCode: "GravitonBeam/PhoenixPurifier"
						displayText: "Graviton Beam"
			CarrierKarax:
				icon: "coop_karax_carrier.jpg"
				displayText: "Carrier (Karax)"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Interceptor:
						icon: "TrainInterceptors.gif"
						hotkeyCode: "Interceptor/Carrier"
						displayText: "Build Interceptor"
					RepairDrones:
						icon: "RepairDrone.png"
						hotkeyCode: "RepairDrones/Carrier"
						displayText: "Repair Drones"
			ForgeKarax:
				icon: "forge.jpg"
				displayText: "Forge (Karax)"
				commands:
					inherit: ['unit.cancel']
					GroundWeapons:
						icon: "ProtossGroundWeaponsLevel1.gif"
						hotkeyCode: "ProtossGroundWeaponsLevel1/Forge"
						displayText: "Ground Weapons"
					GroundArmor:
						icon: "ProtossGroundArmorLevel1.gif"
						hotkeyCode: "ProtossGroundArmorLevel1/Forge"
						displayText: "Ground Armor"
					Shields:
						icon: "ProtossShieldsLevel1.gif"
						hotkeyCode: "ProtossShieldsLevel1/Forge"
						displayText: "Plasma Shields"
					TurretRange:
						icon: "photoncannon.jpg"
						hotkeyCode: "ResearchKaraxTurretRange/Forge"
						displayText: "Enhanced Targeting"
					TurretSpeed:
						icon: "photoncannon.jpg"
						hotkeyCode: "ResearchKaraxTurretAttackSpeed/Forge"
						displayText: "Optimized Ordnance"
					StructureBarrier:
						icon: "ImmortalBarrier.png"
						hotkeyCode: "ResearchStructureBarrier/Forge"
						displayText: "Fortification Barrier"
			SolarForgeKarax:
				icon: "solarforge.jpg"
				displayText: "Solar Forge (Karax)"
				commands:
					inherit: ['unit.cancel']
					SolarEfficiency:
						icon: "ChronoBoost.png"
						hotkeyCode: "ResearchSolarEfficiencyLevel1/SolarForge"
						displayText: "Solar Efficiency"
					OrbitalStrikeUpgrade:
						icon: "coop_artanis_orbitalstrike.png"
						hotkeyCode: "ResearchSOAOrbitalStrikeUpgrade/SolarForge"
						displayText: "Orbital Strike Upgrade"
					SolarLanceUpgrade:
						icon: "coop_karax_solarlance.png"
						hotkeyCode: "ResearchSOASolarLanceUpgrade/SolarForge"
						displayText: "Solar Lance Upgrade"
					RepairBeamTarget:
						icon: "Repair.png"
						hotkeyCode: "ResearchSOARepairBeamExtraTarget/SolarForge"
						displayText: "Reconstruction Beam"
					RepairSolarForge:
						icon: "solarforge.jpg"
						hotkeyCode: "BrokenSolarForge/SolarForge"
						displayText: "Repair Solar Forge"
			KhaydarinMonolithKarax:
				icon: "khaydarinmonolith.jpg"
				displayText: "Khaydarin Monolith"
				commands:
					inherit: ['unit.combat', 'unit.cancel']
			ProbeKarax:
				icon: "probe.jpg"
				displayText: "Probe (Karax)"
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.worker']
					Build:
						icon: "Build.png"
						hotkeyCode: "ProtossBuild/Probe"
						displayText: "Build Structure"
						if: -> not @buildCard
						on: -> @buildCard = 'basic'
					BuildAdvanced:
						icon: "BuildAdvanced.png"
						hotkeyCode: "ProtossBuildAdvanced/Probe"
						displayText: "Build Advanced Structure"
						if: -> not @buildCard
						on: -> @buildCard = 'advanced'
					Cancel:
						icon: "Cancel.png"
						hotkeyCode: "Cancel"
						displayText: "Cancel"
						if: -> @buildCard
						on: -> @buildCard = null
					Nexus:
						icon: "nexus.jpg"
						hotkeyCode: "Nexus/Probe"
						displayText: "Nexus"
						if: -> @buildCard is 'basic'
					Pylon:
						icon: "pylon.jpg"
						hotkeyCode: "Pylon/Probe"
						displayText: "Pylon"
						if: -> @buildCard is 'basic'
					Assimilator:
						icon: "assimilator.jpg"
						hotkeyCode: "Assimilator/Probe"
						displayText: "Assimilator"
						if: -> @buildCard is 'basic'
					Gateway:
						icon: "gateway.jpg"
						hotkeyCode: "Gateway/Probe"
						displayText: "Gateway"
						if: -> @buildCard is 'basic'
					Forge:
						icon: "forge.jpg"
						hotkeyCode: "Forge/Probe"
						displayText: "Forge"
						if: -> @buildCard is 'basic'
					CyberneticsCore:
						icon: "cyberneticscore.jpg"
						hotkeyCode: "CyberneticsCore/Probe"
						displayText: "Cybernetics Core"
						if: -> @buildCard is 'basic'
					PhotonCannon:
						icon: "photoncannon.jpg"
						hotkeyCode: "PhotonCannon/Probe"
						displayText: "Photon Cannon"
						if: -> @buildCard is 'basic'
					ShieldBattery:
						icon: "shieldbattery.jpg"
						hotkeyCode: "ShieldBattery/Probe"
						displayText: "Shield Battery"
						if: -> @buildCard is 'basic'
					KhaydarinMonolith:
						icon: "khaydarinmonolith.jpg"
						hotkeyCode: "KhaydarinMonolith/Probe"
						displayText: "Khaydarin Monolith"
						if: -> @buildCard is 'basic'
					TwilightCouncil:
						icon: "twilightcouncil.jpg"
						hotkeyCode: "TwilightCouncil/Probe"
						displayText: "Twilight Council"
						if: -> @buildCard is 'advanced'
					RoboticsFacility:
						icon: "roboticsfacility.jpg"
						hotkeyCode: "RoboticsFacility/Probe"
						displayText: "Robotics Facility"
						if: -> @buildCard is 'advanced'
					RoboticsBay:
						icon: "roboticsbay.jpg"
						hotkeyCode: "RoboticsBay/Probe"
						displayText: "Robotics Bay"
						if: -> @buildCard is 'advanced'
					Stargate:
						icon: "stargate.jpg"
						hotkeyCode: "Stargate/Probe"
						displayText: "Stargate"
						if: -> @buildCard is 'advanced'
					FleetBeacon:
						icon: "fleetbeacon.jpg"
						hotkeyCode: "FleetBeacon/Probe"
						displayText: "Fleet Beacon"
						if: -> @buildCard is 'advanced'
		coop_alarak:
			AlarakHero:
				icon: "alarak.jpg"
				displayText: "Alarak"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					DeadlyCharge:
						icon: "Charge.png"
						hotkeyCode: "AlarakDeadlyCharge/AlarakCoop"
						displayText: "Deadly Charge"
					DestructionWave:
						icon: "ForceField.png"
						hotkeyCode: "AlarakKnockback/AlarakCoop"
						displayText: "Destruction Wave"
					EmpowerMe:
						icon: "coop_alarak_structureovercharge.png"
						hotkeyCode: "AlarakEmpower/AlarakCoop"
						displayText: "Empower Me"
			Supplicant:
				icon: "coop_alarak_supplicant.jpg"
				displayText: "Supplicant"
				commands:
					inherit: ['unit.movement', 'unit.combat']
			Slayer:
				icon: "coop_alarak_slayer.jpg"
				displayText: "Slayer"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Blink:
						icon: "Blink.png"
						hotkeyCode: "Blink/Stalker"
						displayText: "Phase Blink"
			Havoc:
				icon: "coop_alarak_havoc.jpg"
				displayText: "Havoc"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					ForceField:
						icon: "ForceField.png"
						hotkeyCode: "SentryTaldarimForceField/Monitor"
						displayText: "Force Field"
					TargetLock:
						icon: "LockOn.jpg"
						hotkeyCode: "TargetLock/Monitor"
						displayText: "Target Lock"
			Vanguard:
				icon: "coop_alarak_vanguard.jpg"
				displayText: "Vanguard"
				commands:
					inherit: ['unit.movement', 'unit.combat']
			WrathwalkerAlarak:
				icon: "coop_alarak_wrathwalker.jpg"
				displayText: "Wrathwalker"
				commands:
					inherit: ['unit.movement', 'unit.combat']
			Ascendant:
				icon: "coop_alarak_ascendant.jpg"
				displayText: "Ascendant"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					PsiOrb:
						icon: "PsiStorm.png"
						hotkeyCode: "VoidHighTemplarPsiOrb/HighTemplarTaldarim"
						displayText: "Psionic Orb"
					MindBlast:
						icon: "MindBlast.jpg"
						hotkeyCode: "VoidHighTemplarMindBlast/HighTemplarTaldarim"
						displayText: "Mind Blast"
					Sacrifice:
						icon: "Feedback.png"
						hotkeyCode: "AscendantSacrifice/HighTemplarTaldarim"
						displayText: "Sacrifice"
			DarkTemplarTaldarim:
				icon: "darktemplar.jpg"
				displayText: "Blood Hunter"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					VoidStasis:
						icon: "coop_vorazun_voidstasis.png"
						hotkeyCode: "VoidStasis/DarkTemplarTaldarim"
						displayText: "Void Stasis"
			WarpPrismTaldarim:
				icon: "coop_alarak_warprism.jpg"
				displayText: "War Prism"
				commands:
					inherit: ['unit.movement', 'unit.load']
					PhasingMode:
						icon: "PhasingMode.png"
						hotkeyCode: "ACAlarakPhasingMode/WarpPrismTaldarim"
						displayText: "Phasing Mode"
						if: -> not @phasing
						on: -> @phasing = yes
					TransportMode:
						icon: "TransportMode.png"
						hotkeyCode: "ACAlarakTransportMode/WarpPrismTaldarim"
						displayText: "Transport Mode"
						if: -> @phasing
						on: -> @phasing = no
			MothershipAlarak:
				icon: "coop_alarak_mothership.jpg"
				displayText: "Death Fleet Mothership"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					MassTeleport:
						icon: "coop_alarak_massteleport.png"
						hotkeyCode: "AlarakMothershipMassTeleport/SOAMothershipv4"
						displayText: "Mass Teleport"
					ThermalLance:
						icon: "coop_alarak_thermallance.png"
						hotkeyCode: "SOAMothershipLineAttack/SOAMothershipv4"
						displayText: "Thermal Lance"
		coop_fenix:
			FenixHero:
				icon: "coop_fenix_praetorarmor.jpg"
				displayText: "Fenix (Armor Suits)"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					ThunderousCharge:
						icon: "coop_fenix_thunderouscharge.png"
						hotkeyCode: "FenixThunderousChargeCoop/FenixCoop"
						displayText: "Thunderous Charge / Solar Cannon"
					Whirlwind:
						icon: "coop_fenix_whirlwind.png"
						hotkeyCode: "FenixWhirlwind/FenixCoop"
						displayText: "Whirlwind / Solarite Flare"
					ShieldCapacitor:
						icon: "coop_fenix_shieldcapacitor.png"
						hotkeyCode: "VoidShieldCapacitor/FenixCoop"
						displayText: "Shield Capacitor / Recall"
			Kaldalis:
				icon: "coop_fenix_kaldalis.jpg"
				displayText: "Kaldalis (Legionnaire)"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Charge:
						icon: "Charge.png"
						hotkeyCode: "FenixKaldalisZealotCharge/FenixKaldalisZealot"
						displayText: "Empowered Charge"
			Talis:
				icon: "coop_fenix_talis.jpg"
				displayText: "Talis (Adept)"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					RicochetGlaive:
						icon: "ResonatingGlaives.jpg"
						hotkeyCode: "FenixTalisAdeptBounceShot/FenixTalisAdept"
						displayText: "Ricochet Glaive"
			Taldarin:
				icon: "coop_fenix_taldarin.jpg"
				displayText: "Taldarin (Immortal)"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Barrier:
						icon: "ImmortalBarrier.png"
						hotkeyCode: "ImmortalOverload/FenixTaldarinImmortal"
						displayText: "Barrier"
			Mojo:
				icon: "coop_fenix_mojo.jpg"
				displayText: "Mojo (Scout)"
				commands:
					inherit: ['unit.movement', 'unit.combat']
			Warbringer:
				icon: "coop_fenix_warbringer.jpg"
				displayText: "Warbringer (Colossus)"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					PurificationBlast:
						icon: "ColossusRange.gif"
						hotkeyCode: "FenixWarbringerColossusPowerShot/FenixWarbringerColossus"
						displayText: "Purification Blast"
			Clolarion:
				icon: "coop_fenix_clolarion.jpg"
				displayText: "Clolarion (Carrier)"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Interceptor:
						icon: "TrainInterceptors.gif"
						hotkeyCode: "FenixClolarionInterceptor/FenixClolarionCarrier"
						displayText: "Interceptors"
					Interdictors:
						icon: "coop_fenix_clolarion.jpg"
						hotkeyCode: "FenixClolarionBomberDummy/FenixClolarionCarrier"
						displayText: "Interdictors"
			FenixArbiter:
				icon: "coop_fenix_cybrosarbiter.jpg"
				displayText: "Cybros Arbiter"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Recall:
						icon: "coop_fenix_recall.png"
						hotkeyCode: "ArbiterMPRecall/FenixArbiter"
						displayText: "Recall"
					StasisField:
						icon: "coop_fenix_stasisfield.png"
						hotkeyCode: "FenixArbiterStasisField/FenixArbiter"
						displayText: "Stasis Field"
					CloakingField:
						icon: "coop_fenix_cloakingfield.png"
						hotkeyCode: "FenixArbiterCloakField/FenixArbiter"
						displayText: "Cloaking Field"
			Conservator:
				icon: "coop_fenix_conservator.jpg"
				displayText: "Conservator"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					ProtectiveField:
						icon: "GuardianShield.gif"
						hotkeyCode: "FenixSentryGuardianZone/SentryFenix"
						displayText: "Protective Field"
					PhasingMode:
						icon: "PhasingMode.png"
						hotkeyCode: "VoidSentryPhasingMode/SentryFenix"
						displayText: "Phasing Mode"
						if: -> not @phasing
						on: -> @phasing = yes
					MobileMode:
						icon: "TransportMode.png"
						hotkeyCode: "VoidSentryMobileMode/SentryFenix"
						displayText: "Mobile Mode"
						if: -> @phasing
						on: -> @phasing = no
			DisruptorFenix:
				icon: "coop_fenix_disruptor.jpg"
				displayText: "Disruptor (Fenix)"
				commands:
					inherit: ['unit.movement']
					PurificationNova:
						icon: "PurificationNova.png"
						hotkeyCode: "FenixPurificationNova/Disruptor"
						displayText: "Purification Nova"
			FenixDragoonSuit:
				icon: "coop_fenix_solaritedragoon.jpg"
				displayText: "Solarite Dragoon Suit"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					SolarCannon:
						icon: "coop_fenix_solarcannon.png"
						hotkeyCode: "FenixDragoonChargedBuster/FenixDragoon"
						displayText: "Solar Cannon"
					SolariteFlare:
						icon: "coop_fenix_solariteflare.png"
						hotkeyCode: "FenixDragoonAirBomb/FenixDragoon"
						displayText: "Solarite Flare"
					ArsenalOvercharge:
						icon: "coop_fenix_arsenalovercharge.png"
						hotkeyCode: "FenixDragoonArsenalOvercharge/FenixDragoon"
						displayText: "Arsenal Overcharge"
		coop_zeratul:
			ZeratulHero:
				icon: "zeratul.jpg"
				displayText: "Zeratul"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					ShadowCleave:
						icon: "coop_zeratul_psionicgale.png"
						hotkeyCode: "ZeratulShadowCleave/ZeratulCoop"
						displayText: "Shadow Cleave"
					Blink:
						icon: "coop_zeratul_voidblink.png"
						hotkeyCode: "ZeratulBlink/ZeratulCoop"
						displayText: "Blink"
					PropheticVision:
						icon: "OracleRevelation.png"
						hotkeyCode: "ProphecyVision/ZeratulCoop"
						displayText: "Prophetic Vision"
					SummonVoidSeeker:
						icon: "coop_zeratul_xelnagavoidarray.jpg"
						hotkeyCode: "ZeratulSummonVoidSeeker/ZeratulCoop"
						displayText: "Summon Void Seeker"
			XelNagaAmbusher:
				icon: "coop_zeratul_xelnagaambusher.jpg"
				displayText: "Xel'Naga Ambusher"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Blink:
						icon: "coop_zeratul_voidblink.png"
						hotkeyCode: "Blink/ZeratulStalker"
						displayText: "Blink"
			VoidTemplar:
				icon: "coop_zeratul_voidtemplar.jpg"
				displayText: "Void Templar"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Blink:
						icon: "coop_zeratul_voidblink.png"
						hotkeyCode: "Blink/ZeratulDarkTemplar"
						displayText: "Blink"
			XelNagaShieldguard:
				icon: "coop_zeratul_xelnagashieldguard.jpg"
				displayText: "Xel'Naga Shieldguard"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					ReflectionShield:
						icon: "GuardianShield.gif"
						hotkeyCode: "ZeratulReflectionShield/ZeratulSentry"
						displayText: "Reflection Shield"
					ShieldRecharge:
						icon: "shieldbattery.jpg"
						hotkeyCode: "VoidSentryShieldRepair/ZeratulSentry"
						displayText: "Shield Recharge"
			XelNagaEnforcer:
				icon: "coop_zeratul_xelnagaenforcer.jpg"
				displayText: "Xel'Naga Enforcer"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Barrier:
						icon: "ImmortalBarrier.png"
						hotkeyCode: "ImmortalOverload/ZeratulImmortal"
						displayText: "Barrier"
			XelNagaAbrogator:
				icon: "coop_zeratul_xelnagaabrogator.jpg"
				displayText: "Xel'Naga Abrogator"
				commands:
					inherit: ['unit.movement']
					PurificationNova:
						icon: "PurificationNova.png"
						hotkeyCode: "ZeratulPurificationNovaTargeted/ZeratulDisruptor"
						displayText: "Purification Nova"
			XelNagaVoidArray:
				icon: "coop_zeratul_xelnagavoidarray.jpg"
				displayText: "Xel'Naga Void Array"
				commands:
					inherit: ['unit.movement', 'unit.load']
					PhasingMode:
						icon: "PhasingMode.png"
						hotkeyCode: "PhasingMode/ZeratulWarpPrism"
						displayText: "Phasing Mode"
						if: -> not @phasing
						on: -> @phasing = yes
					TransportMode:
						icon: "TransportMode.png"
						hotkeyCode: "TransportMode/ZeratulWarpPrismPhasing"
						displayText: "Transport Mode"
						if: -> @phasing
						on: -> @phasing = no
					Unload:
						icon: "UnloadAll.jpg"
						hotkeyCode: "ZeratulWarpPrismUnload/ZeratulWarpPrismPhasing"
						displayText: "Unload"
			XelNagaWatcher:
				icon: "observer.jpg"
				displayText: "Xel'Naga Watcher"
				commands:
					inherit: ['unit.movement']
					SurveillanceMode:
						icon: "SurveillanceMode.png"
						hotkeyCode: "MorphtoObserverSiege/ZeratulObserver"
						displayText: "Surveillance Mode"
					ObserverMode:
						icon: "ObserverMode.png"
						hotkeyCode: "MorphtoObserver/ZeratulObserver"
						displayText: "Observer Mode"
			XelNagaConstruct:
				icon: "coop_zeratul_avatarofform.jpg"
				displayText: "Avatar of Form / Essence"
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Devolve:
						icon: "coop_zeratul_devolutionwave.png"
						hotkeyCode: "ZeratulXelNagaConstructDevolve/ZeratulXelNagaConstruct"
						displayText: "Devolution Wave"
					PsiStorm:
						icon: "coop_zeratul_psionicstorm.png"
						hotkeyCode: "ZeratulXelNagaConstructPsiStorm/ZeratulXelNagaConstructCyan"
						displayText: "Psionic Storm"
					PsiBlast:
						icon: "coop_zeratul_psionicblast.png"
						hotkeyCode: "ZeratulXelNagaConstructPsiBlast/ZeratulXelNagaConstructCyan"
						displayText: "Psionic Blast"
					EntropicBlast:
						icon: "coop_zeratul_psionicgale.png"
						hotkeyCode: "EntropicBlast/ZeratulXelNagaConstructCyan"
						displayText: "Entropic Blast"
			ZeratulGateway:
				icon: "gateway.jpg"
				displayText: "Ancient Gateway"
				commands:
					inherit: ['unit.cancel']
					Ambusher:
						icon: "coop_zeratul_xelnagaambusher.jpg"
						hotkeyCode: "StalkerZeratul/ZeratulGateway"
						displayText: "Ambusher"
					Shieldguard:
						icon: "coop_zeratul_xelnagashieldguard.jpg"
						hotkeyCode: "SentryZeratul/ZeratulGateway"
						displayText: "Shieldguard"
					VoidTemplar:
						icon: "coop_zeratul_voidtemplar.jpg"
						hotkeyCode: "DarkTemplarZeratul/ZeratulGateway"
						displayText: "Void Templar"
			ZeratulRoboticsFacility:
				icon: "roboticsfacility.jpg"
				displayText: "Ancient Robotics Facility"
				commands:
					inherit: ['unit.cancel']
					Watcher:
						icon: "observer.jpg"
						hotkeyCode: "ZeratulObserver/ZeratulRoboticsFacility"
						displayText: "Watcher"
					VoidArray:
						icon: "coop_zeratul_xelnagavoidarray.jpg"
						hotkeyCode: "WarpInZeratulWarpPrism/ZeratulRoboticsFacility"
						displayText: "Void Array"
					Enforcer:
						icon: "coop_zeratul_xelnagaenforcer.jpg"
						hotkeyCode: "ImmortalZeratul/ZeratulRoboticsFacility"
						displayText: "Enforcer"
					Abrogator:
						icon: "coop_zeratul_xelnagaabrogator.jpg"
						hotkeyCode: "ZeratulWarpinDisruptor/ZeratulRoboticsFacility"
						displayText: "Abrogator"
			ZeratulPhotonCannon:
				icon: "photoncannon.jpg"
				displayText: "Tesseract Cannon"
				commands:
					inherit: ['unit.combat', 'unit.cancel']
					ShadeProjection:
						icon: "coop_zeratul_shadeprojection.png"
						hotkeyCode: "ZeratulPhaseCannonProjectionPassive/ZeratulPhotonCannon"
						displayText: "Shade Projection"
					Barrier:
						icon: "coop_zeratul_shadebarrier.png"
						hotkeyCode: "ZeratulStructureBarrier/ZeratulPhotonCannon"
						displayText: "Shade Barrier"
			ZeratulKhaydarinMonolith:
				icon: "coop_zeratul_tesseractmonolith.jpg"
				displayText: "Tesseract Monolith"
				commands:
					inherit: ['unit.combat', 'unit.cancel']
					ShadeProjection:
						icon: "coop_zeratul_shadeprojection.png"
						hotkeyCode: "ZeratulKhaydarinMonolithWarp/ZeratulKhaydarinMonolith"
						displayText: "Shade Projection"
					Barrier:
						icon: "coop_zeratul_shadebarrier.png"
						hotkeyCode: "ZeratulStructureBarrier/ZeratulKhaydarinMonolith"
						displayText: "Shade Barrier"

	Terran:
		versus_units:
			SCV:
				icon: 'scv.jpg'
				displayText: 'SCV'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.worker']
					Repair:
						icon: 'Repair.png'
						hotkeyCode: 'Repair'
						displayText: 'Repair'
						if: -> not @buildCard
					Build:
						icon: 'Build.png'
						hotkeyCode: 'TerranBuild/SCV'
						displayText: 'Build Basic'
						if: -> not @buildCard
						on: -> @buildCard = 'basic'
					BuildAdvanced:
						icon: 'BuildAdvanced.png'
						hotkeyCode: 'TerranBuildAdvanced/SCV'
						displayText: 'Build Advanced'
						if: -> not @buildCard
						on: -> @buildCard = 'advanced'
					Cancel:
						icon: 'Cancel.png'
						hotkeyCode: 'Cancel'
						displayText: 'Cancel'
						if: -> @buildCard
						on: -> @buildCard = null
					BuildCommandCenter:
						icon: 'commandcenter.jpg'
						hotkeyCode: 'CommandCenter/SCV'
						displayText: 'Command Center'
						if: -> @buildCard is 'basic'
					BuildSupplyDepot:
						icon: 'supplydepot.jpg'
						hotkeyCode: 'SupplyDepot/SCV'
						displayText: 'Supply Depot'
						if: -> @buildCard is 'basic'
					Refinery:
						icon: 'Refinary.png'
						hotkeyCode: 'Refinery/SCV'
						displayText: 'Refinery'
						if: -> @buildCard is 'basic'
					BuildBarracks:
						icon: 'barracks.jpg'
						hotkeyCode: 'Barracks/SCV'
						displayText: 'Barracks'
						if: -> @buildCard is 'basic'
					BuildEngineeringBay:
						icon: 'engineeringbay.jpg'
						hotkeyCode: 'EngineeringBay/SCV'
						displayText: 'Engineering Bay'
						if: -> @buildCard is 'basic'
					BuildBunker:
						icon: 'bunker.jpg'
						hotkeyCode: 'Bunker/SCV'
						displayText: 'Bunker'
						if: -> @buildCard is 'basic'
					BuildMissileTurret:
						icon: 'missileturret.jpg'
						hotkeyCode: 'MissileTurret/SCV'
						displayText: 'Missile Turret'
						if: -> @buildCard is 'basic'
					BuildSensorTower:
						icon: 'sensortower.jpg'
						hotkeyCode: 'SensorTower/SCV'
						displayText: 'Sensor Tower'
						if: -> @buildCard is 'basic'
					BuildFactory:
						icon: 'factory.jpg'
						hotkeyCode: 'Factory/SCV'
						displayText: 'Factory'
						if: -> @buildCard is 'advanced'
					BuildArmory:
						icon: 'armory.jpg'
						hotkeyCode: 'Armory/SCV'
						displayText: 'Armory'
						if: -> @buildCard is 'advanced'
					BuildGhostAcademy:
						icon: 'ghostacademy.jpg'
						hotkeyCode: 'GhostAcademy/SCV'
						displayText: 'Ghost Academy'
						if: -> @buildCard is 'advanced'
					BuildStarport:
						icon: 'starport.jpg'
						hotkeyCode: 'Starport/SCV'
						displayText: 'Starport'
						if: -> @buildCard is 'advanced'
					BuildFusionCore:
						icon: 'fusioncore.jpg'
						hotkeyCode: 'FusionCore/SCV'
						displayText: 'Fusion Core'
						if: -> @buildCard is 'advanced'
			Mule:
				icon: 'mule.jpg'
				displayText: 'MULE'
				commands:
					inherit: ['unit.movement', 'unit.worker']
					Repair:
						icon: 'Repair.png'
						hotkeyCode: 'Repair'
						displayText: 'Repair'
			Marine:
				icon: 'marine.jpg'
				displayText: 'Marine'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.stim']
			Marauder:
				icon: 'marauder.jpg'
				displayText: 'Marauder'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.stim']
			Reaper:
				icon: 'reaper.jpg'
				displayText: 'Reaper'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					KD8Charge:
						icon: 'KD8Charge.jpg'
						hotkeyCode: 'KD8Charge/Reaper'
						displayText: 'KD8 Charge'
			Ghost:
				icon: 'ghost.jpg'
				displayText: 'Ghost'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.cancel', 'unit.cloak']
					EMP:
						icon: 'EMP.png'
						hotkeyCode: 'EMP/Ghost'
						displayText: 'EMP Round'
					ChannelSnipe:
						icon: 'Snipe.png'
						hotkeyCode: 'ChannelSnipe/Ghost'
						displayText: 'Steady Targeting'
					NukeCalldown:
						icon: 'NukeCalldown.png'
						hotkeyCode: 'NukeCalldown/Ghost'
						displayText: 'Tac Nuke Strike'
					GhostHoldFire:
						icon: 'btn-ability-terran-holdfire.jpg'
						hotkeyCode: 'GhostHoldFire/Ghost'
						displayText: 'Hold Fire'
					WeaponsFree:
						icon: 'WeaponsFree.png'
						hotkeyCode: 'WeaponsFree/Ghost'
						displayText: 'Weapons Free'
			Hellion:
				icon: 'hellion.jpg'
				displayText: 'Hellion'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					MorphToHellbat:
						icon: 'hellbat.jpg'
						hotkeyCode: 'MorphToHellionTank/Hellion'
						displayText: 'Transform to Hellbat'
						if: -> not @hellbat
						on: -> @hellbat = yes
					MorphToHellion:
						icon: 'hellion.jpg'
						hotkeyCode: 'MorphToHellion/Hellion'
						displayText: 'Transform to Hellion'
						if: -> @hellbat
						on: -> @hellbat = no
			Hellbat:
				icon: 'hellbat.jpg'
				displayText: 'Hellbat'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					MorphToHellion:
						icon: 'hellion.jpg'
						hotkeyCode: 'MorphToHellion/Hellion'
						displayText: 'Transform to Hellion'
			WidowMine:
				icon: 'widowmine.jpg'
				displayText: 'Widow Mine'
				commands:
					inherit: ['unit.movement']
					WidowMineBurrow:
						icon: 'WidowMineBurrow.png'
						hotkeyCode: 'WidowMineBurrow/WidowMine'
						displayText: 'Activate Mine'
						if: -> not @burrowed
						on: -> @burrowed = yes
					WidowMineUnburrow:
						icon: 'WidowMineUnburrow.jpg'
						hotkeyCode: 'WidowMineUnburrow/WidowMine'
						displayText: 'Deactivate Mine'
						if: -> @burrowed
						on: -> @burrowed = no
			Cyclone:
				icon: 'cyclone.jpg'
				displayText: 'Cyclone'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					LockOn:
						icon: 'LockOn.jpg'
						hotkeyCode: 'LockOn/Cyclone'
						displayText: 'Lock-On'
			SiegeTank:
				icon: 'siegetank.jpg'
				displayText: 'Siege Tank'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					SiegeMode:
						icon: 'SiegeMode.png'
						hotkeyCode: 'SiegeMode'
						displayText: 'Siege Mode'
						if: -> not @sieged
						on: -> @sieged = yes
					Unsiege:
						icon: 'Unsiege.png'
						hotkeyCode: 'Unsiege'
						displayText: 'Tank Mode'
						if: -> @sieged
						on: -> @sieged = no
			Thor:
				icon: 'thor.jpg'
				displayText: 'Thor'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.cancel']
					ArmorpiercingMode:
						icon: 'HighImpactPayload.png'
						hotkeyCode: 'ArmorpiercingMode'
						displayText: 'High Impact Payload'
						if: -> not @highimpact
						on: -> @highimpact = yes
					ExplosivePayload:
						icon: 'ExplosivePayload.png'
						hotkeyCode: 'ExplosiveMode'
						displayText: 'Explosive Payload'
						if: -> @highimpact
						on: -> @highimpact = no
			Viking:
				icon: 'viking.jpg'
				displayText: 'Viking'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					AssaultMode:
						icon: 'AssaultMode.png'
						hotkeyCode: 'AssaultMode'
						displayText: 'Assault Mode'
						if: -> not @assault
						on: -> @assault = yes
					FighterMode:
						icon: 'FighterMode.png'
						hotkeyCode: 'FighterMode'
						displayText: 'Fighter Mode'
						if: -> @assault
						on: -> @assault = no
			Medivac:
				icon: 'medivac.jpg'
				displayText: 'Medivac'
				commands:
					inherit: ['unit.movement', 'unit.load']
					Heal:
						icon: 'Heal.png'
						hotkeyCode: 'Heal/Medivac'
						displayText: 'Heal'
					MedivacSpeedBoost:
						icon: 'MedivacSpeedBoost.png'
						hotkeyCode: 'MedivacSpeedBoost/Medivac'
						displayText: 'Ignite Afterburners'
			Liberator:
				icon: 'liberator.jpg'
				displayText: 'Liberator'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					LiberatorAGMode:
						icon: 'DefenderMode.png'
						hotkeyCode: 'LiberatorAGMode/Liberator'
						displayText: 'Defender Mode'
						if: -> not @defender
						on: -> @defender = yes
					LiberatorAAMode:
						icon: 'FighterModeLiberator.png'
						hotkeyCode: 'LiberatorAAMode/Liberator'
						displayText: 'Fighter Mode'
						if: -> @defender
						on: -> @defender = no
			Raven:
				icon: 'raven.jpg'
				displayText: 'Raven'
				commands:
					inherit: ['unit.movement']
					AutoTurret:
						icon: 'BuildAutoTurret.png'
						hotkeyCode: 'AutoTurret/Raven'
						displayText: 'Auto-Turret'
					RavenScramblerMissile:
						icon: 'InterferenceMatrix.png'
						hotkeyCode: 'RavenScramblerMissile/Raven'
						displayText: 'Interference Matrix'
					RavenShredderMissile:
						icon: 'AntiArmorMissile.png'
						hotkeyCode: 'RavenShredderMissile/Raven'
						displayText: 'Anti-Armor Missile'
					RavenRepairDrone:
						icon: 'RepairDrone.png'
						hotkeyCode: 'RavenRepairDrone/Raven'
						displayText: 'Repair Drone'
			Banshee:
				icon: 'banshee.jpg'
				displayText: 'Banshee'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.cloak']
			Battlecruiser:
				icon: 'battlecruiser.jpg'
				displayText: 'Battlecruiser'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					YamatoGun:
						icon: 'YamatoGun.png'
						hotkeyCode: 'YamatoGun'
						displayText: 'Yamato Cannon'
					Hyperjump:
						icon: 'Hyperjump.png'
						hotkeyCode: 'Hyperjump/Battlecruiser'
						displayText: 'Tactical Jump'
		versus_buildings:
			CommandCenter:
				icon: 'commandcenter.jpg'
				displayText: 'Command Center'
				commands:
					inherit: ['unit.flying', 'unit.cancel', 'unit.rally']
					CommandCenterLoad:
						icon: 'Load.gif'
						hotkeyCode: 'CommandCenterLoad'
						displayText: 'Load'
						if: -> not @lifted
					CommandCenterUnloadAll:
						icon: 'UnloadAll.jpg'
						hotkeyCode: 'CommandCenterUnloadAll'
						displayText: 'Unload All'
						if: -> not @lifted
					BuildSCV:
						icon: 'scv.jpg'
						hotkeyCode: 'SCV'
						displayText: 'SCV'
						if: -> not @lifted
					BuildOrbitalCommand:
						icon: 'orbitalcommand.jpg'
						hotkeyCode: 'OrbitalCommand/CommandCenter'
						displayText: 'Orbital Command'
						if: -> not @lifted
					UpgradeToPlanetaryFortress:
						icon: 'planetaryfortress.jpg'
						hotkeyCode: 'UpgradeToPlanetaryFortress/CommandCenter'
						displayText: 'Planetary Fortress'
						if: -> not @lifted
			OrbitalCommand:
				icon: 'orbitalcommand.jpg'
				displayText: 'Orbital Command'
				commands:
					inherit: ['unit.flying', 'unit.cancel', 'unit.rally']
					BuildSCV:
						icon: 'scv.jpg'
						hotkeyCode: 'SCV'
						displayText: 'SCV'
						if: -> not @lifted
					CalldownMULE:
						icon: 'CalldownMULE.png'
						hotkeyCode: 'CalldownMULE/OrbitalCommand'
						displayText: 'Calldown MULE'
						if: -> not @lifted
					Scan:
						icon: 'Scan.png'
						hotkeyCode: 'Scan/OrbitalCommand'
						displayText: 'Scanner Sweep'
						if: -> not @lifted
					SupplyDrop:
						icon: 'SupplyDrop.png'
						hotkeyCode: 'SupplyDrop/OrbitalCommand'
						displayText: 'Calldown Extra Supplies'
						if: -> not @lifted
			PlanetaryFortress:
				icon: 'planetaryfortress.jpg'
				displayText: 'Planetary Fortress'
				commands:
					inherit: ['unit.cancel', 'unit.rally']
					BuildSCV:
						icon: 'scv.jpg'
						hotkeyCode: 'SCV'
						displayText: 'SCV'
					CommandCenterLoad:
						icon: 'Load.gif'
						hotkeyCode: 'CommandCenterLoad'
						displayText: 'Load'
					CommandCenterUnloadAll:
						icon: 'UnloadAll.jpg'
						hotkeyCode: 'CommandCenterUnloadAll'
						displayText: 'Unload All'
					Attack:
						icon: 'Attack.png'
						hotkeyCode: 'Attack'
						displayText: 'Attack'
					Stop:
						icon: 'Stop.png'
						hotkeyCode: 'StopPlanetaryFortress/PlanetaryFortress'
						displayText: 'Stop'
			SupplyDepot:
				icon: 'supplydepot.jpg'
				displayText: 'Supply Depot'
				commands:
					inherit: ['unit.cancel', 'unit.underconstruction']
					Lower:
						icon: 'Lower.gif'
						hotkeyCode: 'Lower/SupplyDepot'
						displayText: 'Lower'
						if: -> not @lowered
						on: -> @lowered = yes
					Raise:
						icon: 'supplydepot.jpg'
						hotkeyCode: 'Raise/SupplyDepotLowered'
						displayText: 'Raise'
						if: -> @lowered
						on: -> @lowered = no
			Refinery:
				icon: 'refinery.jpg'
				displayText: 'Refinery'
				commands:
					inherit: ['unit.cancel', 'unit.underconstruction']
			Barracks:
				icon: 'barracks.jpg'
				displayText: 'Barracks'
				commands:
					inherit: ['unit.flying', 'unit.cancel', 'unit.rally']
					BuildMarine:
						icon: 'marine.jpg'
						hotkeyCode: 'Marine/Barracks'
						displayText: 'Marine'
						if: -> not @lifted
					BuildMarauder:
						icon: 'marauder.jpg'
						hotkeyCode: 'Marauder/Barracks'
						displayText: 'Marauder'
						if: -> not @lifted
					BuildReaper:
						icon: 'reaper.jpg'
						hotkeyCode: 'Reaper/Barracks'
						displayText: 'Reaper'
						if: -> not @lifted
					BuildGhost:
						icon: 'ghost.jpg'
						hotkeyCode: 'Ghost/Barracks'
						displayText: 'Ghost'
						if: -> not @lifted
					BuildTechLab:
						icon: 'techlab.jpg'
						hotkeyCode: 'TechLabBarracks/Barracks'
						displayText: 'Tech Lab'
					BuildReactor:
						icon: 'reactor.jpg'
						hotkeyCode: 'Reactor/Barracks'
						displayText: 'Reactor'
			BarracksTechLab:
				icon: 'barrackstechlab.jpg'
				displayText: 'Barracks Tech Lab'
				commands:
					inherit: ['unit.cancel']
					ResearchStimpack:
						icon: 'Stim.png'
						hotkeyCode: 'Stimpack/BarracksTechLab'
						displayText: 'Stimpack'
					ResearchShieldWall:
						icon: 'CombatShield.png'
						hotkeyCode: 'ResearchShieldWall/BarracksTechLab'
						displayText: 'Combat Shield'
					ResearchPunisherGrenades:
						icon: 'ConcussiveShells.png'
						hotkeyCode: 'ResearchPunisherGrenades/BarracksTechLab'
						displayText: 'Concussive Shells'
			Bunker:
				icon: 'bunker.jpg'
				displayText: 'Bunker'
				commands:
					inherit: ['unit.cancel', 'unit.load', 'unit.combat']
					Salvage:
						icon: 'Salvage.gif'
						hotkeyCode: 'Salvage/Bunker'
						displayText: 'Salvage'
					Rally:
						icon: 'Rally.jpg'
						hotkeyCode: 'SetBunkerRallyPoint/Bunker'
						displayText: 'Set Bunker Rally'
			MissileTurret:
				icon: 'missileturret.jpg'
				displayText: 'Missile Turret'
				commands:
					inherit: ['unit.combat', 'unit.cancel']
			EngineeringBay:
				icon: 'engineeringbay.jpg'
				displayText: 'Engineering Bay'
				commands:
					inherit: ['unit.cancel']
					TerranInfantryWeaponsLevel1:
						icon: 'InfantryWeapons1.gif'
						hotkeyCode: 'TerranInfantryWeaponsLevel1/EngineeringBay'
						displayText: 'Infantry Weapons'
					TerranInfantryArmorLevel1:
						icon: 'InfantryArmor1.gif'
						hotkeyCode: 'TerranInfantryArmorLevel1/EngineeringBay'
						displayText: 'Infantry Armor'
					ResearchHiSecAutoTracking:
						icon: 'HisecAutoTracking.gif'
						hotkeyCode: 'ResearchHiSecAutoTracking/EngineeringBay'
						displayText: 'Hi-Sec Auto Tracking'
					ResearchNeosteelFrame:
						icon: 'NeosteelFrames.gif'
						hotkeyCode: 'ResearchNeosteelFrame/EngineeringBay'
						displayText: 'Neosteel Armor'
					UpgradeBuildingArmorLevel1:
						icon: 'BuildingArmor.gif'
						hotkeyCode: 'UpgradeBuildingArmorLevel1/EngineeringBay'
						displayText: 'Building Armor'
			SensorTower:
				icon: 'sensortower.jpg'
				displayText: 'Sensor Tower'
				commands:
					inherit: ['unit.cancel']
			Factory:
				icon: 'factory.jpg'
				displayText: 'Factory'
				commands:
					inherit: ['unit.flying', 'unit.cancel', 'unit.rally']
					BuildHellion:
						icon: 'hellion.jpg'
						hotkeyCode: 'Hellion/Factory'
						displayText: 'Hellion'
						if: -> not @lifted
					HellionTank:
						icon: 'hellbat.jpg'
						hotkeyCode: 'HellionTank/Factory'
						displayText: 'Hellbat'
						if: -> not @lifted
					BuildWidowMine:
						icon: 'widowmine.jpg'
						hotkeyCode: 'WidowMine/Factory'
						displayText: 'Widow Mine'
						if: -> not @lifted
					BuildCyclone:
						icon: 'cyclone.jpg'
						hotkeyCode: 'BuildCyclone/Factory'
						displayText: 'Cyclone'
						if: -> not @lifted
					BuildSiegeTank:
						icon: 'siegetank.jpg'
						hotkeyCode: 'SiegeTank/Factory'
						displayText: 'Siege Tank'
						if: -> not @lifted
					BuildThor:
						icon: 'thor.jpg'
						hotkeyCode: 'Thor/Factory'
						displayText: 'Thor'
						if: -> not @lifted
					BuildTechLab:
						icon: 'techlab.jpg'
						hotkeyCode: 'TechLabFactory/Factory'
						displayText: 'Tech Lab'
					BuildReactor:
						icon: 'reactor.jpg'
						hotkeyCode: 'Reactor/Factory'
						displayText: 'Reactor'
			FactoryTechLab:
				icon: 'factorytechlab.jpg'
				displayText: 'Factory Tech Lab'
				commands:
					inherit: ['unit.cancel']
					ResearchHighCapacityBarrels:
						icon: 'InfernalPreigniter.png'
						hotkeyCode: 'ResearchHighCapacityBarrels/FactoryTechLab'
						displayText: 'Infernal Pre-Igniter'
					ResearchDrillClaws:
						icon: 'DrillingClaws.png'
						hotkeyCode: 'ResearchDrillClaws/FactoryTechLab'
						displayText: 'Drilling Claws'
					ResearchSmartServos:
						icon: 'SmartServos.jpg'
						hotkeyCode: 'ResearchSmartServos/FactoryTechLab'
						displayText: 'Smart Servos'
					ResearchCycloneLockOnDamage:
						icon: 'MagFieldAccelerator.jpg'
						hotkeyCode: 'ResearchCycloneLockOnDamageUpgrade/FactoryTechLab'
						displayText: 'Mag-Field Accelerator'
					ResearchHurricaneThrusters:
						icon: 'HurricaneEngines.png'
						hotkeyCode: 'ResearchCycloneRapidFireLaunchers/FactoryTechLab'
						displayText: 'Hurricane Thrusters'
			Armory:
				icon: 'armory.jpg'
				displayText: 'Armory'
				commands:
					inherit: ['unit.cancel']
					TerranVehicleAndShipWeaponsLevel1:
						icon: 'VehicleWeapons1.gif'
						hotkeyCode: 'TerranVehicleAndShipWeaponsLevel1/Armory'
						displayText: 'Vehicle & Ship Weapons'
					TerranVehicleAndShipPlatingLevel1:
						icon: 'VehiclePlating1.gif'
						hotkeyCode: 'TerranVehicleAndShipPlatingLevel1/Armory'
						displayText: 'Vehicle & Ship Plating'
			GhostAcademy:
				icon: 'ghostacademy.jpg'
				displayText: 'Ghost Academy'
				commands:
					inherit: ['unit.cancel']
					ResearchPersonalCloaking:
						icon: 'Cloak.png'
						hotkeyCode: 'ResearchPersonalCloaking/GhostAcademy'
						displayText: 'Personal Cloaking'
					NukeArm:
						icon: 'NukeCalldown.png'
						hotkeyCode: 'NukeArm/GhostAcademy'
						displayText: 'Arm Silo with Nuke'
			Starport:
				icon: 'starport.jpg'
				displayText: 'Starport'
				commands:
					inherit: ['unit.flying', 'unit.cancel', 'unit.rally']
					VikingFighter:
						icon: 'viking.jpg'
						hotkeyCode: 'VikingFighter/Starport'
						displayText: 'Viking'
						if: -> not @lifted
					BuildMedivac:
						icon: 'medivac.jpg'
						hotkeyCode: 'Medivac/Starport'
						displayText: 'Medivac'
						if: -> not @lifted
					BuildLiberator:
						icon: 'liberator.jpg'
						hotkeyCode: 'Liberator/Starport'
						displayText: 'Liberator'
						if: -> not @lifted
					BuildRaven:
						icon: 'raven.jpg'
						hotkeyCode: 'Raven/Starport'
						displayText: 'Raven'
						if: -> not @lifted
					Banshee:
						icon: 'banshee.jpg'
						hotkeyCode: 'Banshee/Starport'
						displayText: 'Banshee'
						if: -> not @lifted
					BuildBattlecruiser:
						icon: 'battlecruiser.jpg'
						hotkeyCode: 'Battlecruiser/Starport'
						displayText: 'Battlecruiser'
						if: -> not @lifted
					BuildTechLab:
						icon: 'techlab.jpg'
						hotkeyCode: 'TechLabStarport/Starport'
						displayText: 'Tech Lab'
					BuildReactor:
						icon: 'reactor.jpg'
						hotkeyCode: 'Reactor/Starport'
						displayText: 'Reactor'
			StarportTechLab:
				icon: 'starporttechlab.jpg'
				displayText: 'Starport Tech Lab'
				commands:
					inherit: ['unit.cancel']
					ResearchBansheeCloak:
						icon: 'Cloak.png'
						hotkeyCode: 'ResearchBansheeCloak/StarportTechLab'
						displayText: 'Cloaking Field'
					BansheeSpeed:
						icon: 'HyperflightRotors.jpg'
						hotkeyCode: 'BansheeSpeed/StarportTechLab'
						displayText: 'Hyperflight Rotors'
					ResearchHighCapacityFuelTanks:
						icon: 'HighCapacityFuelTanks.jpg'
						hotkeyCode: 'ResearchHighCapacityFuelTanks/StarportTechLab'
						displayText: 'High Capacity Fuel Tanks'
					ResearchRapidReignitionSystem:
						icon: 'MedivacSpeedBoost.png'
						hotkeyCode: 'ResearchRapidReignitionSystem/StarportTechLab'
						displayText: 'Rapid Reignition System'
					ResearchRavenEnergyUpgrade:
						icon: 'CorvidReactor.gif'
						hotkeyCode: 'ResearchRavenEnergyUpgrade/StarportTechLab'
						displayText: 'Corvid Reactor'
			FusionCore:
				icon: 'fusioncore.jpg'
				displayText: 'Fusion Core'
				commands:
					inherit: ['unit.cancel']
					ResearchBattlecruiserSpecializations:
						icon: 'YamatoCannon.png'
						hotkeyCode: 'ResearchBattlecruiserSpecializations/FusionCore'
						displayText: 'Weapon Refit'
					ResearchBallisticRange:
						icon: 'AdvancedBallistics.jpg'
						hotkeyCode: 'ResearchBallisticRange/FusionCore'
						displayText: 'Advanced Ballistics'
		campaign_units:
			MedicCamp:
				icon: 'medic.jpg'
				displayText: 'Medic'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					MedicHeal:
						icon: 'Heal.png'
						hotkeyCode: 'MedicHeal/Medic'
						displayText: 'Heal'
			FirebatCamp:
				icon: 'firebat.jpg'
				displayText: 'Firebat'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					StimFirebat:
						icon: 'Stim.png'
						hotkeyCode: 'StimFirebat/Firebat'
						displayText: 'Stimpack'
			SpectreCamp:
				icon: 'spectre.jpg'
				displayText: 'Spectre'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					MindBlast:
						icon: 'MindBlast.jpg'
						hotkeyCode: 'MindBlast/Spectre'
						displayText: 'Psionic Lash'
					NukeCalldown:
						icon: 'NukeCalldown.png'
						hotkeyCode: 'SpectreNukeCalldown/Spectre'
						displayText: 'Tac Nuke Strike'
					RogueGhostCloak:
						icon: 'Cloak.png'
						hotkeyCode: 'RogueGhostCloak/Spectre'
						displayText: 'Cloak'
					SpectreHoldFire:
						icon: 'btn-ability-terran-holdfire.jpg'
						hotkeyCode: 'SpectreHoldFire/Spectre'
						displayText: 'Hold Fire'
					SpectreWeaponsFree:
						icon: 'WeaponsFree.png'
						hotkeyCode: 'SpectreWeaponsFree/Spectre'
						displayText: 'Weapons Free'
					SpectreDomination:
						icon: 'coop_tychus_dominate.png'
						hotkeyCode: 'SpectreDomination/Spectre'
						displayText: 'Domination'
			NovaWoLCamp:
				icon: 'nova_sc2_portrait1.jpg'
				displayText: 'Nova (WoL)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					HeroNuke:
						icon: 'NukeCalldown.png'
						hotkeyCode: 'HeroNukeCalldown/Nova'
						displayText: 'Nuclear Strike'
					Snipe:
						icon: 'Snipe.png'
						hotkeyCode: 'Snipe/Ghost'
						displayText: 'Snipe'
					Domination:
						icon: 'Domination.png'
						hotkeyCode: 'Domination/Nova'
						displayText: 'Domination'
					ReleaseMinion:
						icon: 'Cancel.png'
						hotkeyCode: 'ReleaseMinion/Nova'
						displayText: 'Release Minion'
			NovaCovertCamp:
				icon: 'nova_wol_portrait.jpg'
				displayText: 'Nova (Covert Ops)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					HeroNuke:
						icon: 'NukeCalldown.png'
						hotkeyCode: 'HeroNukeCalldown/Nova'
						displayText: 'Nuclear Strike'
					Snipe:
						icon: 'Snipe.png'
						hotkeyCode: 'NovaWeaponImprovedCanisterRifleSnipe'
						displayText: 'Snipe (Rifle)'
					PenetratingBlast:
						icon: 'NovaPenetratingBlast.jpg'
						hotkeyCode: 'NovaWeaponImprovedCanisterRifleSnipe'
						displayText: 'Penetrating Blast (Shotgun)'
					PlasmaShot:
						icon: 'NovaPlasmaShot.jpg'
						hotkeyCode: 'NovaWeaponImprovedCanisterRifleSnipe'
						displayText: 'Plasma Shot (Plasma Rifle)'
					DashAttack:
						icon: 'NovaDashAttack.jpg'
						hotkeyCode: 'NovaWeaponImprovedCanisterRifleSnipe'
						displayText: 'Dash Attack (Blade)'
					FuryOfOne:
						icon: 'NovaFuryOfOne.jpg'
						hotkeyCode: 'NovaWeaponImprovedCanisterRifleSnipe'
						displayText: 'Fury of One (Gunblade)'
					Blink:
						icon: 'NovaBlink.jpg'
						hotkeyCode: 'NovaGadgetBoombots'
						displayText: 'Blink (Phase Suit)'
					PulseGrenades:
						icon: 'NovaPulseGrenade.jpg'
						hotkeyCode: 'NovaGadgetBoombots'
						displayText: 'Pulse Grenades'
					FlashbangGrenades:
						icon: 'NovaFlashbangGrenades.jpg'
						hotkeyCode: 'NovaGadgetBoombots'
						displayText: 'Flashbang Grenades'
					HoloDecoy:
						icon: 'NovaHoloDecoy.jpg'
						hotkeyCode: 'NovaGadgetBoombots'
						displayText: 'Holo Decoy'
					IonicForceField:
						icon: 'NovaIonicForceField.jpg'
						hotkeyCode: 'NovaGadgetBoombots'
						displayText: 'Ionic Force Field'
					StimInfusion:
						icon: 'NovaStimInfusion.jpg'
						hotkeyCode: 'Stim'
						displayText: 'Stim Infusion'
					SwitchSuit:
						icon: 'NovaAssaultMode.png'
						hotkeyCode: 'NovaSwitchAssaultMode'
						displayText: 'Suit Mode / Cloak'
					Domination:
						icon: 'Domination.png'
						hotkeyCode: 'Domination/Nova'
						displayText: 'Domination'
					ReleaseMinion:
						icon: 'Cancel.png'
						hotkeyCode: 'ReleaseMinion/Nova'
						displayText: 'Release Minion'
					HoldFire:
						icon: 'btn-ability-terran-holdfire.jpg'
						hotkeyCode: 'GhostHoldFire/Ghost_BlackOps'
						displayText: 'Hold Fire'
					WeaponsFree:
						icon: 'WeaponsFree.png'
						hotkeyCode: 'WeaponsFree/Ghost_BlackOps'
						displayText: 'Weapons Free'
			ToshCamp:
				icon: 'tosh_sc2_portrait1.jpg'
				displayText: 'Gabriel Tosh'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					HeroNuke:
						icon: 'NukeCalldown.png'
						hotkeyCode: 'HeroNukeCalldown/Tosh'
						displayText: 'Nuclear Strike'
					MindBlast:
						icon: 'ToshMindBlast.png'
						hotkeyCode: 'MindBlast/Spectre'
						displayText: 'Mind Blast'
					VoodooShield:
						icon: 'ImmortalBarrier.png'
						hotkeyCode: 'VoodooShield/Tosh'
						displayText: 'Voodoo Shield'
					RogueGhostCloak:
						icon: 'Cloak.png'
						hotkeyCode: 'RogueGhostCloak/Spectre'
						displayText: 'Cloak'
					SpectreHoldFire:
						icon: 'btn-ability-terran-holdfire.jpg'
						hotkeyCode: 'SpectreHoldFire/Spectre'
						displayText: 'Hold Fire'
					SpectreWeaponsFree:
						icon: 'WeaponsFree.png'
						hotkeyCode: 'SpectreWeaponsFree/Spectre'
						displayText: 'Weapons Free'
			VultureCamp:
				icon: 'vulture.jpg'
				displayText: 'Vulture'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					SpiderMine:
						icon: 'WidowMineBurrow.png'
						hotkeyCode: 'SpiderMine/Vulture'
						displayText: 'Spider Mine'
					SpiderMineReplenish:
						icon: 'WidowMineAttack.png'
						hotkeyCode: 'SpiderMineReplenish/Vulture'
						displayText: 'Replenish Mines'
			DiamondbackCamp:
				icon: 'diamondback.jpg'
				displayText: 'Diamondback'
				commands:
					inherit: ['unit.movement', 'unit.combat']
			GoliathCamp:
				icon: 'goliath.jpg'
				displayText: 'Goliath'
				commands:
					inherit: ['unit.movement', 'unit.combat']
			PredatorCamp:
				icon: 'predator.png'
				displayText: 'Predator'
				commands:
					inherit: ['unit.movement', 'unit.combat']
			WraithCamp:
				icon: 'wraith.jpg'
				displayText: 'Wraith'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					CloakOn:
						icon: 'Cloak.png'
						hotkeyCode: 'WraithCloakOn/Wraith'
						displayText: 'Cloak'
					CloakOff:
						icon: 'Decloack.jpg'
						hotkeyCode: 'WraithCloakOff/Wraith'
						displayText: 'Decloak'
			HerculesCamp:
				icon: 'hercules.jpg'
				displayText: 'Hercules'
				commands:
					inherit: ['unit.movement']
					HerculesLoad:
						icon: 'Load.png'
						hotkeyCode: 'HerculesLoad/Hercules'
						displayText: 'Load'
					HerculesUnloadAll:
						icon: 'UnloadAll.jpg'
						hotkeyCode: 'HerculesUnloadAll/Hercules'
						displayText: 'Unload All'
					HyperjumpHercules:
						icon: 'TacticalJump.jpg'
						hotkeyCode: 'HyperjumpHercules/Hercules'
						displayText: 'Tactical Jump'
			ScienceVesselCamp:
				icon: 'sciencevessel.jpg'
				displayText: 'Science Vessel'
				commands:
					inherit: ['unit.movement']
					DefensiveMatrix:
						icon: 'DefensiveMatrix.jpg'
						hotkeyCode: 'DefensiveMatrixTarget/ScienceVessel'
						displayText: 'Defensive Matrix'
					Irradiate:
						icon: 'Irradiate.jpg'
						hotkeyCode: 'Irradiate/ScienceVessel'
						displayText: 'Irradiate'
					NanoRepair:
						icon: 'Repair.png'
						hotkeyCode: 'NanoRepair/ScienceVessel'
						displayText: 'Nano-Repair'
			OdinCamp:
				icon: 'odin.jpg'
				displayText: 'Odin'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					OdinNukeCalldown:
						icon: 'NukeCalldown.png'
						hotkeyCode: 'OdinNukeCalldown/Odin'
						displayText: 'Nuclear Strike'
					OdinBarrage:
						icon: 'coop_tychus_barrage.png'
						hotkeyCode: 'OdinBarrage/Odin'
						displayText: 'Barrage'
			HyperionCamp:
				icon: 'hyperion.jpg'
				displayText: 'Hyperion'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Yamato:
						icon: 'YamatoGun.png'
						hotkeyCode: 'HyperionKorhalYamato/HyperionKorhal'
						displayText: 'Yamato Cannon'
			MarineBlackOpsCamp:
				icon: 'coop_nova_elitemarine.jpg'
				displayText: 'Elite Marine (Covert Ops)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					SuperStim:
						icon: 'Stim.png'
						hotkeyCode: 'MarineSuperStimpack/Marine_BlackOps'
						displayText: 'Super Stimpack'
			MarauderBlackOpsCamp:
				icon: 'coop_nova_maraudercommando.jpg'
				displayText: 'Marauder Commando (Covert Ops)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					MagrailMunitions:
						icon: 'ConcussiveShells.png'
						hotkeyCode: 'MagrailMunitions/Marauder_BlackOps'
						displayText: 'Magrail Munitions'
			SpecOpsGhostCamp:
				icon: 'ghost_blackops.jpg'
				displayText: 'Spec Ops Ghost (Covert Ops)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Snipe:
						icon: 'Snipe.png'
						hotkeyCode: 'Snipe_BlackOps/Ghost_BlackOps'
						displayText: 'Steady Targeting'
					EMP:
						icon: 'EMP.png'
						hotkeyCode: 'EMP/Ghost_BlackOps'
						displayText: 'EMP Round'
					HoldFire:
						icon: 'btn-ability-terran-holdfire.jpg'
						hotkeyCode: 'GhostHoldFire/Ghost_BlackOps'
						displayText: 'Hold Fire'
					WeaponsFree:
						icon: 'WeaponsFree.png'
						hotkeyCode: 'WeaponsFree/Ghost_BlackOps'
						displayText: 'Weapons Free'
			HellionBlackOpsCamp:
				icon: 'coop_nova_hellionranger.jpg'
				displayText: 'Hellion Ranger (Covert Ops)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					MorphToHellbat:
						icon: 'hellbat_blackops.jpg'
						hotkeyCode: 'MorphToHellbatBlackOps/HellionBlackOps'
						displayText: 'Transform to Hellbat'
			HellbatCamp:
				icon: 'hellbat_blackops.jpg'
				displayText: 'Hellbat (Covert Ops)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					JumpJetAssault:
						icon: 'HurricaneEngines.png'
						hotkeyCode: 'HellbatJumpJetAssault/HellionBlackOps'
						displayText: 'Jump Jet Assault'
					MorphToHellion:
						icon: 'coop_nova_hellionranger.jpg'
						hotkeyCode: 'MorphToHellion/HellionBlackOps'
						displayText: 'Transform to Hellion'
			SiegeTankBlackOpsCamp:
				icon: 'coop_nova_heavysiegetank.jpg'
				displayText: 'Heavy Siege Tank (Covert Ops)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					SiegeMode:
						icon: 'SiegeMode.png'
						hotkeyCode: 'SiegeTank_BlackOpsSiege'
						displayText: 'Siege Mode'
					Unsiege:
						icon: 'Unsiege.png'
						hotkeyCode: 'SiegeTank_BlackOpsUnsiege'
						displayText: 'Tank Mode'
					DeploySpiderMines:
						icon: 'WidowMineBurrow.png'
						hotkeyCode: 'DeploySpiderMines/SiegeTank_BlackOps'
						displayText: 'Deploy Spider Mines'
			MedivacBlackOpsCamp:
				icon: 'medivac.jpg'
				displayText: 'Medivac (Covert Ops)'
				commands:
					inherit: ['unit.movement', 'unit.load']
					MedicHeal:
						icon: 'Heal.png'
						hotkeyCode: 'MedicHeal/Medivac_BlackOps'
						displayText: 'Heal'
					SpeedBoost:
						icon: 'MedivacSpeedBoost.png'
						hotkeyCode: 'MedivacSpeedBoost/Medivac_BlackOps'
						displayText: 'Ignite Afterburners'
			RavenCamp:
				icon: 'raven_blackops.jpg'
				displayText: 'Raven (Campaign / Covert Ops)'
				commands:
					inherit: ['unit.movement']
					AutoTurret:
						icon: 'BuildAutoTurret.png'
						hotkeyCode: 'AutoTurret/Raven_BlackOps'
						displayText: 'Deploy Auto-Turret'
					PointDefenseDrone:
						icon: 'BuildPointDefenseDrone.png'
						hotkeyCode: 'PointDefenseDrone/Raven_BlackOps'
						displayText: 'Point Defense Drone'
					HunterSeekerMissile:
						icon: 'HunterSeekerMissile.png'
						hotkeyCode: 'InstantHunterSeekerMissile/Raven_BlackOps'
						displayText: 'Seeker / Predator Missile'
					RepairDrone:
						icon: 'RepairDrone.png'
						hotkeyCode: 'BuildHealingDrone/Raven'
						displayText: 'Bio-Mechanical Repair Drone'
					DeploySpiderMines:
						icon: 'WidowMineBurrow.png'
						hotkeyCode: 'DeploySpiderMinesRaven/Raven'
						displayText: 'Deploy Spider Mines'
			BansheeBlackOpsCamp:
				icon: 'banshee_blackops.jpg'
				displayText: 'Covert Banshee (Covert Ops)'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.cloak']
					Airstrike:
						icon: 'AntiArmorMissile.png'
						hotkeyCode: 'Banshee_BlackOpsAirstrike/Banshee_BlackOps'
						displayText: 'Rocket Barrage'
			LiberatorCamp:
				icon: 'coop_nova_raidliberator.jpg'
				displayText: 'Raid Liberator (Covert Ops)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					AGMode:
						icon: 'DefenderMode.png'
						hotkeyCode: 'Liberator_BlackOpsMorphtoAG/Liberator_BlackOps'
						displayText: 'Defender Mode'
					AAMode:
						icon: 'FighterModeLiberator.png'
						hotkeyCode: 'Liberator_BlackOpsMorphtoAA/Liberator_BlackOps'
						displayText: 'Fighter Mode'
		campaign_buildings:
			SCVCamp:
				icon: 'scv.jpg'
				displayText: 'SCV (Campaign)'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.worker']
					Repair:
						icon: 'Repair.png'
						hotkeyCode: 'Repair'
						displayText: 'Repair'
						if: -> not @buildCard
					Build:
						icon: 'Build.png'
						hotkeyCode: 'TerranBuild/SCV'
						displayText: 'Build Basic'
						if: -> not @buildCard
						on: -> @buildCard = 'basic'
					BuildAdvanced:
						icon: 'BuildAdvanced.png'
						hotkeyCode: 'TerranBuildAdvanced/SCV'
						displayText: 'Build Advanced'
						if: -> not @buildCard
						on: -> @buildCard = 'advanced'
					Cancel:
						icon: 'Cancel.png'
						hotkeyCode: 'Cancel'
						displayText: 'Cancel'
						if: -> @buildCard
						on: -> @buildCard = null
					BuildCommandCenter:
						icon: 'commandcenter.jpg'
						hotkeyCode: 'CommandCenter/SCV'
						displayText: 'Command Center'
						if: -> @buildCard is 'basic'
					BuildSupplyDepot:
						icon: 'supplydepot.jpg'
						hotkeyCode: 'SupplyDepot/SCV'
						displayText: 'Supply Depot'
						if: -> @buildCard is 'basic'
					Refinery:
						icon: 'Refinary.png'
						hotkeyCode: 'Refinery/SCV'
						displayText: 'Refinery'
						if: -> @buildCard is 'basic'
					AutomatedRefinery:
						icon: 'refinery.jpg'
						hotkeyCode: 'AutomatedRefinery/SCV'
						displayText: 'Automated Refinery'
						if: -> @buildCard is 'basic'
					BuildBarracks:
						icon: 'barracks.jpg'
						hotkeyCode: 'Barracks/SCV'
						displayText: 'Barracks'
						if: -> @buildCard is 'basic'
					BuildEngineeringBay:
						icon: 'engineeringbay.jpg'
						hotkeyCode: 'EngineeringBay/SCV'
						displayText: 'Engineering Bay'
						if: -> @buildCard is 'basic'
					BuildBunker:
						icon: 'bunker.jpg'
						hotkeyCode: 'Bunker/SCV'
						displayText: 'Bunker'
						if: -> @buildCard is 'basic'
					BuildMissileTurret:
						icon: 'missileturret.jpg'
						hotkeyCode: 'MissileTurret/SCV'
						displayText: 'Missile Turret'
						if: -> @buildCard is 'basic'
					PerditionTurret:
						icon: 'perditionturret.png'
						hotkeyCode: 'PerditionTurret/SCV'
						displayText: 'Perdition Turret'
						if: -> @buildCard is 'basic'
					BuildSensorTower:
						icon: 'sensortower.jpg'
						hotkeyCode: 'SensorTower/SCV'
						displayText: 'Sensor Tower'
						if: -> @buildCard is 'basic'
					BuildFactory:
						icon: 'factory.jpg'
						hotkeyCode: 'Factory/SCV'
						displayText: 'Factory'
						if: -> @buildCard is 'advanced'
					BuildArmory:
						icon: 'armory.jpg'
						hotkeyCode: 'Armory/SCV'
						displayText: 'Armory'
						if: -> @buildCard is 'advanced'
					BuildGhostAcademy:
						icon: 'ghostacademy.jpg'
						hotkeyCode: 'GhostAcademy/SCV'
						displayText: 'Ghost Academy'
						if: -> @buildCard is 'advanced'
					BuildStarport:
						icon: 'starport.jpg'
						hotkeyCode: 'Starport/SCV'
						displayText: 'Starport'
						if: -> @buildCard is 'advanced'
					BuildFusionCore:
						icon: 'fusioncore.jpg'
						hotkeyCode: 'FusionCore/SCV'
						displayText: 'Fusion Core'
						if: -> @buildCard is 'advanced'
					MercCompound:
						icon: 'merccompound.jpg'
						hotkeyCode: 'MercCompound/SCV'
						displayText: 'Merc Compound'
						if: -> @buildCard is 'advanced'
					HiveMindEmulator:
						icon: 'hivemindemulator.png'
						hotkeyCode: 'HiveMindEmulator/SCV'
						displayText: 'Hive Mind Emulator'
						if: -> @buildCard is 'advanced'
			BarracksCamp:
				icon: 'barracks.jpg'
				displayText: 'Barracks (Campaign)'
				commands:
					inherit: ['unit.flying', 'unit.cancel', 'unit.rally']
					Marine:
						icon: 'marine.jpg'
						hotkeyCode: 'Marine/Barracks'
						displayText: 'Marine'
					Medic:
						icon: 'medic.jpg'
						hotkeyCode: 'Medic/Barracks'
						displayText: 'Medic'
					Firebat:
						icon: 'firebat.jpg'
						hotkeyCode: 'Firebat/Barracks'
						displayText: 'Firebat'
					Marauder:
						icon: 'marauder.jpg'
						hotkeyCode: 'Marauder/Barracks'
						displayText: 'Marauder'
					Reaper:
						icon: 'reaper.jpg'
						hotkeyCode: 'Reaper/Barracks'
						displayText: 'Reaper'
					Ghost:
						icon: 'ghost.jpg'
						hotkeyCode: 'Ghost/Barracks'
						displayText: 'Ghost'
					Spectre:
						icon: 'spectre.jpg'
						hotkeyCode: 'Spectre/Barracks'
						displayText: 'Spectre'
					TechLab:
						icon: 'barrackstechlab.jpg'
						hotkeyCode: 'TechLabBarracks/Barracks'
						displayText: 'Tech Lab'
					Reactor:
						icon: 'reactor.jpg'
						hotkeyCode: 'Reactor/Barracks'
						displayText: 'Reactor'
					TechReactor:
						icon: 'techreactor.png'
						hotkeyCode: 'TechReactorAI/Barracks'
						displayText: 'Tech Reactor'
			FactoryCamp:
				icon: 'factory.jpg'
				displayText: 'Factory (Campaign)'
				commands:
					inherit: ['unit.flying', 'unit.cancel', 'unit.rally']
					Hellion:
						icon: 'hellion.jpg'
						hotkeyCode: 'Hellion/Factory'
						displayText: 'Hellion'
					Vulture:
						icon: 'vulture.jpg'
						hotkeyCode: 'Vulture/Factory'
						displayText: 'Vulture'
					Goliath:
						icon: 'goliath.jpg'
						hotkeyCode: 'Goliath/Factory'
						displayText: 'Goliath'
					SiegeTank:
						icon: 'siegetank.jpg'
						hotkeyCode: 'SiegeTank/Factory'
						displayText: 'Siege Tank'
					Diamondback:
						icon: 'diamondback.jpg'
						hotkeyCode: 'Diamondback/Factory'
						displayText: 'Diamondback'
					Hellbat:
						icon: 'hellbat.jpg'
						hotkeyCode: 'HellionTank/Factory'
						displayText: 'Hellbat'
					Predator:
						icon: 'predator.png'
						hotkeyCode: 'Predator/Factory'
						displayText: 'Predator'
					Thor:
						icon: 'thor.jpg'
						hotkeyCode: 'Thor/Factory'
						displayText: 'Thor'
					TechLab:
						icon: 'factorytechlab.jpg'
						hotkeyCode: 'TechLabFactory/Factory'
						displayText: 'Tech Lab'
					Reactor:
						icon: 'reactor.jpg'
						hotkeyCode: 'Reactor/Factory'
						displayText: 'Reactor'
					TechReactor:
						icon: 'techreactor.png'
						hotkeyCode: 'TechReactorAI/Factory'
						displayText: 'Tech Reactor'
			StarportCamp:
				icon: 'starport.jpg'
				displayText: 'Starport (Campaign)'
				commands:
					inherit: ['unit.flying', 'unit.cancel', 'unit.rally']
					Viking:
						icon: 'viking.jpg'
						hotkeyCode: 'VikingFighter/Starport'
						displayText: 'Viking'
					Medivac:
						icon: 'medivac.jpg'
						hotkeyCode: 'Medivac/Starport'
						displayText: 'Medivac'
					Wraith:
						icon: 'wraith.jpg'
						hotkeyCode: 'Wraith/Starport'
						displayText: 'Wraith'
					Raven:
						icon: 'raven.jpg'
						hotkeyCode: 'Raven/Starport'
						displayText: 'Raven'
					Banshee:
						icon: 'banshee.jpg'
						hotkeyCode: 'Banshee/Starport'
						displayText: 'Banshee'
					Liberator:
						icon: 'liberator.jpg'
						hotkeyCode: 'Liberator/Starport'
						displayText: 'Liberator'
					Hercules:
						icon: 'hercules.jpg'
						hotkeyCode: 'BuildHercules/Starport'
						displayText: 'Hercules'
					ScienceVessel:
						icon: 'sciencevessel.jpg'
						hotkeyCode: 'BuildScienceVessel/Starport'
						displayText: 'Science Vessel'
					Battlecruiser:
						icon: 'battlecruiser.jpg'
						hotkeyCode: 'Battlecruiser/Starport'
						displayText: 'Battlecruiser'
					TechLab:
						icon: 'starporttechlab.jpg'
						hotkeyCode: 'TechLabStarport/Starport'
						displayText: 'Tech Lab'
					Reactor:
						icon: 'reactor.jpg'
						hotkeyCode: 'Reactor/Starport'
						displayText: 'Reactor'
					TechReactor:
						icon: 'techreactor.png'
						hotkeyCode: 'TechReactorAI/Starport'
						displayText: 'Tech Reactor'
			MercCompoundCamp:
				icon: 'merccompound.jpg'
				displayText: 'Merc Compound'
				commands:
					inherit: ['unit.cancel']
					HireWarPigs:
						icon: 'marine.jpg'
						hotkeyCode: 'HireKelmorianMiners/Barracks'
						displayText: 'War Pigs'
					HireDevilDogs:
						icon: 'firebat.jpg'
						hotkeyCode: 'HireDevilDogs/Barracks'
						displayText: 'Devil Dogs'
					HireHammerSecurities:
						icon: 'marauder.jpg'
						hotkeyCode: 'HireHammerSecurities/Barracks'
						displayText: 'Hammer Securities'
					HireSpartanCompany:
						icon: 'goliath.jpg'
						hotkeyCode: 'HireSpartanCompany/Factory'
						displayText: 'Spartan Company'
					HireSiegeBreakers:
						icon: 'siegetank.jpg'
						hotkeyCode: 'HireSiegeBreakers/Factory'
						displayText: 'Siege Breakers'
					HireHelsAngels:
						icon: 'viking.jpg'
						hotkeyCode: 'HireHelsAngels/Starport'
						displayText: "Hel's Angels"
					HireDuskWings:
						icon: 'banshee.jpg'
						hotkeyCode: 'HireDuskWing/MercCompound'
						displayText: 'Dusk Wings'
					HireJacksonsRevenge:
						icon: 'battlecruiser.jpg'
						hotkeyCode: 'HireDukesRevenge/MercCompound'
						displayText: "Jackson's Revenge"
					MercHellion:
						icon: 'hellion.jpg'
						hotkeyCode: 'MercHellion/Factory'
						displayText: 'Hellion (Merc)'
					MercReaper:
						icon: 'reaper.jpg'
						hotkeyCode: 'MercReaper/Barracks'
						displayText: 'Reaper (Merc)'
			PerditionTurretCamp:
				icon: 'perditionturret.png'
				displayText: 'Perdition Turret'
				commands:
					inherit: ['unit.combat', 'unit.cancel']
					Salvage:
						icon: 'Salvage.gif'
						hotkeyCode: 'Salvage/PerditionTurret'
						displayText: 'Salvage'
			ArmoryCamp:
				icon: 'armory.jpg'
				displayText: 'Armory (Campaign)'
				commands:
					inherit: ['unit.cancel']
					TerranVehicleWeaponsLevel1:
						icon: 'VehicleWeapons1.gif'
						hotkeyCode: 'TerranVehicleWeaponsLevel1/Armory'
						displayText: 'Vehicle Weapons'
					TerranVehiclePlatingLevel1:
						icon: 'VehiclePlating1.gif'
						hotkeyCode: 'TerranVehiclePlatingLevel1/Armory'
						displayText: 'Vehicle Plating'
					TerranShipWeaponsLevel1:
						icon: 'ShipWeapons1.gif'
						hotkeyCode: 'TerranShipWeaponsLevel1/Armory'
						displayText: 'Ship Weapons'
					TerranShipPlatingLevel1:
						icon: 'ShipPlating1.gif'
						hotkeyCode: 'TerranShipPlatingLevel1/Armory'
						displayText: 'Ship Plating'
		coop_raynor:
			MarineRaynor:
				icon: 'coop_raynor_marine.jpg'
				displayText: 'Marine (Raynor)'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.stim']
			MarauderRaynor:
				icon: 'coop_raynor_marauder.jpg'
				displayText: 'Marauder (Raynor)'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.stim']
			FirebatRaynor:
				icon: 'coop_raynor_firebat.jpg'
				displayText: 'Firebat (Raynor)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					StimFirebat:
						icon: 'Stim.png'
						hotkeyCode: 'StimFirebat/Firebat'
						displayText: 'Stimpack'
			MedicRaynor:
				icon: 'coop_raynor_medic.jpg'
				displayText: 'Medic (Raynor)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					MedicHeal:
						icon: 'Heal.png'
						hotkeyCode: 'MedicHeal/Medic'
						displayText: 'Heal'
			VultureRaynor:
				icon: 'coop_raynor_vulture.jpg'
				displayText: 'Vulture (Raynor)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					SpiderMine:
						icon: 'WidowMineBurrow.png'
						hotkeyCode: 'SpiderMine/Vulture'
						displayText: 'Spider Mine'
					SpiderMineReplenish:
						icon: 'WidowMineAttack.png'
						hotkeyCode: 'SpiderMineReplenish/Vulture'
						displayText: 'Replenish Mines'
			SiegeTankRaynor:
				icon: 'coop_raynor_siegetank.jpg'
				displayText: 'Siege Tank (Raynor)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					SiegeMode:
						icon: 'SiegeMode.png'
						hotkeyCode: 'SiegeMode'
						displayText: 'Siege Mode'
					Unsiege:
						icon: 'Unsiege.png'
						hotkeyCode: 'Unsiege'
						displayText: 'Tank Mode'
			VikingRaynor:
				icon: 'coop_raynor_viking.jpg'
				displayText: 'Viking (Raynor)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					AssaultMode:
						icon: 'AssaultMode.png'
						hotkeyCode: 'AssaultMode'
						displayText: 'Assault Mode'
					FighterMode:
						icon: 'FighterMode.png'
						hotkeyCode: 'FighterMode'
						displayText: 'Fighter Mode'
			BansheeRaynor:
				icon: 'coop_raynor_banshee.jpg'
				displayText: 'Banshee (Raynor)'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.cloak']
			BattlecruiserRaynor:
				icon: 'coop_raynor_battlecruiser.jpg'
				displayText: 'Battlecruiser (Raynor)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					YamatoGun:
						icon: 'coop_raynor_yamatocannon.png'
						hotkeyCode: 'YamatoGun'
						displayText: 'Yamato Cannon'
					Hyperjump:
						icon: 'coop_raynor_hyperjump.png'
						hotkeyCode: 'Hyperjump/Battlecruiser'
						displayText: 'Tactical Jump'
			HyperionRaynor:
				icon: 'coop_raynor_hyperion.jpg'
				displayText: 'Hyperion (Raynor)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Yamato:
						icon: 'coop_raynor_yamatocannon.png'
						hotkeyCode: 'HyperionVoidCoopYamatoCannon/HyperionVoidCoop'
						displayText: 'Yamato Cannon'
					TacticalJump:
						icon: 'coop_raynor_hyperjump.png'
						hotkeyCode: 'HyperionVoidCoopHyperjump/HyperionVoidCoop'
						displayText: 'Tactical Jump'
					PDD:
						icon: 'coop_raynor_pointdefensedrone.png'
						hotkeyCode: 'HyperionAdvancedPDD/HyperionVoidCoop'
						displayText: 'Point Defense Drone'
			BarracksRaynor:
				icon: 'barracks.jpg'
				displayText: 'Barracks (Raynor)'
				commands:
					inherit: ['unit.flying', 'unit.cancel', 'unit.rally']
					Marine:
						icon: 'coop_raynor_marine.jpg'
						hotkeyCode: 'Marine/Barracks'
						displayText: 'Marine'
					Marauder:
						icon: 'coop_raynor_marauder.jpg'
						hotkeyCode: 'Marauder/Barracks'
						displayText: 'Marauder'
					Firebat:
						icon: 'coop_raynor_firebat.jpg'
						hotkeyCode: 'Firebat/Barracks'
						displayText: 'Firebat'
					Medic:
						icon: 'coop_raynor_medic.jpg'
						hotkeyCode: 'Medic/Barracks'
						displayText: 'Medic'
		coop_swann:
			HellionSwann:
				icon: 'coop_swann_hellion.jpg'
				displayText: 'Hellion (Swann)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					MorphToHellbat:
						icon: 'coop_swann_hellbat.jpg'
						hotkeyCode: 'MorphToHellionTank/Hellion'
						displayText: 'Hellbat Mode'
			HellbatSwann:
				icon: 'coop_swann_hellbat.jpg'
				displayText: 'Hellbat (Swann)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					MorphToHellion:
						icon: 'coop_swann_hellion.jpg'
						hotkeyCode: 'MorphToHellion/Hellion'
						displayText: 'Hellion Mode'
			GoliathSwann:
				icon: 'coop_swann_goliath.jpg'
				displayText: 'Goliath'
				commands:
					inherit: ['unit.movement', 'unit.combat']
			CycloneSwann:
				icon: 'coop_swann_cyclone.jpg'
				displayText: 'Cyclone (Swann)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					LockOn:
						icon: 'LockOn.jpg'
						hotkeyCode: 'LockOn/Cyclone'
						displayText: 'Lock-On'
			SiegeTankSwann:
				icon: 'coop_swann_siegetank.jpg'
				displayText: 'Siege Tank (Swann)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					SiegeMode:
						icon: 'SiegeMode.png'
						hotkeyCode: 'SiegeMode'
						displayText: 'Siege Mode'
					Unsiege:
						icon: 'Unsiege.png'
						hotkeyCode: 'Unsiege'
						displayText: 'Tank Mode'
			ThorSwann:
				icon: 'coop_swann_thor.jpg'
				displayText: 'Thor (Swann)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					BarrageCannons:
						icon: 'HighImpactPayload.png'
						hotkeyCode: '250mmStrikeCannons/ThorWreckageSwann'
						displayText: '330mm Barrage Cannons'
					SelfRepair:
						icon: 'Repair.png'
						hotkeyCode: 'SelfRepair/ThorWreckageSwann'
						displayText: 'Immortality Protocol'
			WraithSwann:
				icon: 'coop_swann_wraith.jpg'
				displayText: 'Wraith'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					CloakOn:
						icon: 'Cloak.png'
						hotkeyCode: 'WraithCloakOn/Wraith'
						displayText: 'Cloak'
					CloakOff:
						icon: 'Decloack.jpg'
						hotkeyCode: 'WraithCloakOff/Wraith'
						displayText: 'Decloak'
			HerculesSwann:
				icon: 'coop_swann_hercules.jpg'
				displayText: 'Hercules (Swann)'
				commands:
					inherit: ['unit.movement']
					Load:
						icon: 'Load.png'
						hotkeyCode: 'HerculesLoad/Hercules'
						displayText: 'Load'
					UnloadAll:
						icon: 'UnloadAll.jpg'
						hotkeyCode: 'HerculesUnloadAll/Hercules'
						displayText: 'Unload All'
					TacticalJump:
						icon: 'TacticalJump.jpg'
						hotkeyCode: 'HyperjumpHercules/Hercules'
						displayText: 'Tactical Jump'
			ScienceVesselSwann:
				icon: 'coop_swann_sciencevessel.jpg'
				displayText: 'Science Vessel (Swann)'
				commands:
					inherit: ['unit.movement']
					DefensiveMatrix:
						icon: 'DefensiveMatrix.jpg'
						hotkeyCode: 'DefensiveMatrixTarget/ScienceVessel'
						displayText: 'Defensive Matrix'
					Irradiate:
						icon: 'Irradiate.jpg'
						hotkeyCode: 'Irradiate/ScienceVessel'
						displayText: 'Irradiate'
					NanoRepair:
						icon: 'Repair.png'
						hotkeyCode: 'NanoRepair/ScienceVessel'
						displayText: 'Nano-Repair'
			DrakkenLaserDrill:
				icon: 'drakkenlaserdrill.jpg'
				displayText: 'Drakken Laser Drill'
				commands:
					inherit: ['unit.combat', 'unit.cancel']
					UpgradeLaserDrill:
						icon: 'coop_swann_drakkenlaserdrillattack.png'
						hotkeyCode: 'ResearchDrakkenLaserDrillBFG/DrakkenLaserDrillCoop'
						displayText: 'Upgrade Laser Drill'
			FactorySwann:
				icon: 'factory.jpg'
				displayText: 'Factory (Swann)'
				commands:
					inherit: ['unit.flying', 'unit.cancel', 'unit.rally']
					Hellion:
						icon: 'coop_swann_hellion.jpg'
						hotkeyCode: 'Hellion/Factory'
						displayText: 'Hellion'
					Hellbat:
						icon: 'coop_swann_hellbat.jpg'
						hotkeyCode: 'HellionTank/Factory'
						displayText: 'Hellbat'
					Goliath:
						icon: 'coop_swann_goliath.jpg'
						hotkeyCode: 'Goliath/Factory'
						displayText: 'Goliath'
					Cyclone:
						icon: 'coop_swann_cyclone.jpg'
						hotkeyCode: 'BuildCyclone/Factory'
						displayText: 'Cyclone'
					SiegeTank:
						icon: 'coop_swann_siegetank.jpg'
						hotkeyCode: 'SiegeTank/Factory'
						displayText: 'Siege Tank'
					Thor:
						icon: 'coop_swann_thor.jpg'
						hotkeyCode: 'Thor/Factory'
						displayText: 'Thor'
		coop_nova:
			NovaCoop:
				icon: 'nova_coop_portrait.jpg'
				displayText: 'Nova'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Snipe:
						icon: 'Snipe.png'
						hotkeyCode: 'NovaWeaponImprovedCanisterRifleSnipe/NovaCoop'
						displayText: 'Snipe (Stealth)'
					PenetratingBlast:
						icon: 'NovaPenetratingBlast.jpg'
						hotkeyCode: 'NovaWeaponImprovedCanisterRifleSnipe/NovaCoop'
						displayText: 'Penetrating Blast (Assault)'
					Boombots:
						icon: 'NovaSabotageDrone.jpg'
						hotkeyCode: 'NovaGadgetBoombots/NovaCoop'
						displayText: 'Sabotage Drone (Stealth)'
					Blink:
						icon: 'NovaBlink.jpg'
						hotkeyCode: 'NovaGadgetBoombots/NovaCoop'
						displayText: 'Blink (Assault)'
					Nuke:
						icon: 'NukeCalldown.png'
						hotkeyCode: 'NovaUnitNuke/NovaCoop'
						displayText: 'Nuclear Strike (Stealth)'
					HoloDecoy:
						icon: 'NovaHoloDecoy.jpg'
						hotkeyCode: 'NovaUnitNuke/NovaCoop'
						displayText: 'Holo Decoy (Assault)'
					SwitchMode:
						icon: 'NovaAssaultMode.png'
						hotkeyCode: 'NovaSwitchAssaultMode/NovaCoop'
						displayText: 'Assault / Stealth Suit'
					HoldFire:
						icon: 'btn-ability-terran-holdfire.jpg'
						hotkeyCode: 'GhostHoldFire/NovaCoop'
						displayText: 'Hold Fire'
					WeaponsFree:
						icon: 'WeaponsFree.png'
						hotkeyCode: 'WeaponsFree/NovaCoop'
						displayText: 'Weapons Free'
			EliteMarine:
				icon: 'coop_nova_elitemarine.jpg'
				displayText: 'Elite Marine'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					SuperStim:
						icon: 'Stim.png'
						hotkeyCode: 'MarineSuperStimpack/Marine_BlackOps'
						displayText: 'Super Stimpack'
			MarauderCommando:
				icon: 'coop_nova_maraudercommando.jpg'
				displayText: 'Marauder Commando'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					MagrailMunitions:
						icon: 'ConcussiveShells.png'
						hotkeyCode: 'MagrailMunitions/Marauder_BlackOps'
						displayText: 'Magrail Munitions'
			SpecOpsGhost:
				icon: 'coop_nova_specopsghost.jpg'
				displayText: 'Spec Ops Ghost'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Snipe:
						icon: 'Snipe.png'
						hotkeyCode: 'Snipe_BlackOps/Ghost_BlackOps'
						displayText: 'Triple Tap'
					EMP:
						icon: 'EMP.png'
						hotkeyCode: 'EMP/Ghost_BlackOps'
						displayText: 'EMP Round'
					HoldFire:
						icon: 'btn-ability-terran-holdfire.jpg'
						hotkeyCode: 'GhostHoldFire/Ghost_BlackOps'
						displayText: 'Hold Fire'
					WeaponsFree:
						icon: 'WeaponsFree.png'
						hotkeyCode: 'WeaponsFree/Ghost_BlackOps'
						displayText: 'Weapons Free'
			HellbatRanger:
				icon: 'coop_nova_hellbatranger.jpg'
				displayText: 'Hellbat Ranger'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					JumpJet:
						icon: 'HurricaneEngines.png'
						hotkeyCode: 'HellbatJumpJetAssault/HellionBlackOps'
						displayText: 'Jump Jet Assault'
					HellionMode:
						icon: 'coop_nova_hellionranger.jpg'
						hotkeyCode: 'MorphToHellion/HellionBlackOps'
						displayText: 'Hellion Mode'
					HellbatMode:
						icon: 'coop_nova_hellbatranger.jpg'
						hotkeyCode: 'MorphToHellbatBlackOps/HellionBlackOps'
						displayText: 'Hellbat Mode'
			StrikeGoliath:
				icon: 'coop_nova_strikegoliath.jpg'
				displayText: 'Strike Goliath'
				commands:
					inherit: ['unit.movement', 'unit.combat']
			HeavySiegeTank:
				icon: 'coop_nova_heavysiegetank.jpg'
				displayText: 'Heavy Siege Tank'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					SiegeMode:
						icon: 'SiegeMode.png'
						hotkeyCode: 'SiegeTank_BlackOpsSiege'
						displayText: 'Siege Mode'
					Unsiege:
						icon: 'Unsiege.png'
						hotkeyCode: 'SiegeTank_BlackOpsUnsiege'
						displayText: 'Tank Mode'
					SpiderMines:
						icon: 'WidowMineBurrow.png'
						hotkeyCode: 'DeploySpiderMines/SiegeTank_BlackOps'
						displayText: 'Spider Mines'
			CovertBanshee:
				icon: 'coop_nova_covertbanshee.jpg'
				displayText: 'Covert Banshee'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.cloak']
					RocketBarrage:
						icon: 'coop_nova_griffinairstrike.png'
						hotkeyCode: 'Banshee_BlackOpsAirstrike/Banshee_BlackOps'
						displayText: 'Rocket Barrage'
			RaidLiberator:
				icon: 'coop_nova_raidliberator.jpg'
				displayText: 'Raid Liberator'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					DefenderMode:
						icon: 'DefenderMode.png'
						hotkeyCode: 'Liberator_BlackOpsMorphtoAG/Liberator_BlackOps'
						displayText: 'Defender Mode'
					FighterMode:
						icon: 'FighterModeLiberator.png'
						hotkeyCode: 'Liberator_BlackOpsMorphtoAA/Liberator_BlackOps'
						displayText: 'Fighter Mode'
			RavenTypeII:
				icon: 'coop_nova_raventypeii.jpg'
				displayText: 'Raven Type-II'
				commands:
					inherit: ['unit.movement']
					RailgunTurret:
						icon: 'BuildAutoTurret.png'
						hotkeyCode: 'AutoTurret/Raven_BlackOps'
						displayText: 'Railgun Turret'
					PredatorMissile:
						icon: 'HunterSeekerMissile.png'
						hotkeyCode: 'InstantHunterSeekerMissile/Raven_BlackOps'
						displayText: 'Predator Missile'
					BioMechanicalDrone:
						icon: 'RepairDrone.png'
						hotkeyCode: 'PointDefenseDrone/Raven_BlackOps'
						displayText: 'Bio-Mechanical Repair Drone'
			GhostAcademyNova:
				icon: 'ghostacademy.jpg'
				displayText: 'Ghost Academy (Nova)'
				commands:
					inherit: ['unit.cancel']
					SnipeRefund:
						icon: 'Snipe.png'
						hotkeyCode: 'ResearchNovaSnipeRefund/GhostAcademyNova'
						displayText: 'Energy Suit / Snipe Refund'
					Detector:
						icon: 'Scan.png'
						hotkeyCode: 'ResearchNovaDetector/GhostAcademyNova'
						displayText: 'Visor Detector'
					LifeRegen:
						icon: 'coop_nova_instantregeneration.png'
						hotkeyCode: 'ResearchNovaLifeRegen/GhostAcademyNova'
						displayText: 'Caduceus Reactor'
					ShotgunRange:
						icon: 'AssaultMode.png'
						hotkeyCode: 'ResearchNovaShotgunBlastRange/GhostAcademyNova'
						displayText: 'Hellfire Shotgun Upgrade'
		coop_horner:
			HHSCV:
				icon: 'scv.jpg'
				displayText: 'SCV (Han & Horner)'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.worker']
					Repair:
						icon: 'Repair.png'
						hotkeyCode: 'Repair'
						displayText: 'Repair'
						if: -> not @buildCard
					Build:
						icon: 'Build.png'
						hotkeyCode: 'TerranBuild/HHSCV'
						displayText: 'Build Basic'
						if: -> not @buildCard
						on: -> @buildCard = 'basic'
					BuildAdvanced:
						icon: 'BuildAdvanced.png'
						hotkeyCode: 'TerranBuildAdvanced/HHSCV'
						displayText: 'Build Advanced'
						if: -> not @buildCard
						on: -> @buildCard = 'advanced'
					Cancel:
						icon: 'Cancel.png'
						hotkeyCode: 'Cancel'
						displayText: 'Cancel'
						if: -> @buildCard
						on: -> @buildCard = null
					BuildCommandCenter:
						icon: 'commandcenter.jpg'
						hotkeyCode: 'CommandCenter/HHSCV'
						displayText: 'Command Center'
						if: -> @buildCard is 'basic'
					BuildSupplyDepot:
						icon: 'supplydepot.jpg'
						hotkeyCode: 'SupplyDepot/HHSCV'
						displayText: 'Supply Depot'
						if: -> @buildCard is 'basic'
					Refinery:
						icon: 'Refinary.png'
						hotkeyCode: 'Refinery/HHSCV'
						displayText: 'Automated Refinery'
						if: -> @buildCard is 'basic'
					AssaultGalleon:
						icon: 'coop_horner_assaultgalleon.jpg'
						hotkeyCode: 'BuildHHMercStarport/HHSCV'
						displayText: 'Assault Galleon'
						if: -> @buildCard is 'basic'
					BuildEngineeringBay:
						icon: 'engineeringbay.jpg'
						hotkeyCode: 'EngineeringBay/SCV'
						displayText: 'Engineering Bay'
						if: -> @buildCard is 'basic'
					BuildMissileTurret:
						icon: 'missileturret.jpg'
						hotkeyCode: 'MissileTurret/HHSCV'
						displayText: 'Missile Turret'
						if: -> @buildCard is 'basic'
					BuildArmory:
						icon: 'armory.jpg'
						hotkeyCode: 'HHArmory/HHSCV'
						displayText: 'Armory'
						if: -> @buildCard is 'advanced'
					Starport:
						icon: 'starport.jpg'
						hotkeyCode: 'Starport/SCV'
						displayText: 'Starport'
						if: -> @buildCard is 'advanced'
					BomberPlatform:
						icon: 'hh_bomberplatform.jpg'
						hotkeyCode: 'BuildHHBomberPlatform/HHSCV'
						displayText: 'Strike Fighter Platform'
						if: -> @buildCard is 'advanced'
					BuildFusionCore:
						icon: 'fusioncore.jpg'
						hotkeyCode: 'FusionCore/HHSCV'
						displayText: 'Fusion Core'
						if: -> @buildCard is 'advanced'
					MercCompound:
						icon: 'merccompound.jpg'
						hotkeyCode: 'HHMercCompound/HHSCV'
						displayText: 'Merc Compound'
						if: -> @buildCard is 'advanced'
			AssaultGalleon:
				icon: 'coop_horner_assaultgalleon.jpg'
				displayText: 'Assault Galleon'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.rally']
					Reaper:
						icon: 'coop_horner_reaper.jpg'
						hotkeyCode: 'HHReaper/HHMercStarportUpgraded'
						displayText: 'Reaper'
					Hellion:
						icon: 'coop_horner_hellion.jpg'
						hotkeyCode: 'HHHellion/HHMercStarportUpgraded'
						displayText: 'Hellion'
					Hellbat:
						icon: 'coop_horner_hellbat.jpg'
						hotkeyCode: 'HHHellionTank/HHMercStarportUpgraded'
						displayText: 'Hellbat'
					WidowMine:
						icon: 'coop_horner_widowmine.jpg'
						hotkeyCode: 'HHWidowMine/HHMercStarportUpgraded'
						displayText: 'Widow Mine'
					HangarBay:
						icon: 'TrainInterceptors.gif'
						hotkeyCode: 'ResearchHHMercStarportHangarBay/HHMercStarportUpgraded'
						displayText: 'Hangar Bay'
			HHReaper:
				icon: 'coop_horner_reaper.jpg'
				displayText: 'Reaper (H&H)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					KD8Charge:
						icon: 'KD8Charge.jpg'
						hotkeyCode: 'HHKD8Charge/HHReaper'
						displayText: 'KD8 Charge'
					JetPackFly:
						icon: 'FighterMode.png'
						hotkeyCode: 'HHReaperFly/HHReaper'
						displayText: 'Jet Pack Overdrive'
			HHHellion:
				icon: 'coop_horner_hellion.jpg'
				displayText: 'Hellion (H&H)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					MorphToHellbat:
						icon: 'coop_horner_hellbat.jpg'
						hotkeyCode: 'MorphToHellionTank/HHHellion'
						displayText: 'Hellbat Mode'
					HellionBomb:
						icon: 'Explode.png'
						hotkeyCode: 'HHHellionBomb/HHHellion'
						displayText: 'Stim-Fusion'
			HHWidowMine:
				icon: 'coop_horner_widowmine.jpg'
				displayText: 'Widow Mine (H&H)'
				commands:
					inherit: ['unit.movement']
					Burrow:
						icon: 'WidowMineBurrow.png'
						hotkeyCode: 'WidowMineBurrow/HHWidowMine'
						displayText: 'Burrow'
					Unburrow:
						icon: 'WidowMineUnburrow.jpg'
						hotkeyCode: 'WidowMineUnburrow/HHWidowMine'
						displayText: 'Unburrow'
			AsteriaWraith:
				icon: 'coop_horner_asteriawraith.jpg'
				displayText: 'Asteria Wraith'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					CloakOn:
						icon: 'Cloak.png'
						hotkeyCode: 'WraithCloakOn/HHWraith'
						displayText: 'Cloak'
					CloakOff:
						icon: 'Decloack.jpg'
						hotkeyCode: 'WraithCloakOff/HHWraith'
						displayText: 'Decloak'
					FleetwideJump:
						icon: 'Hyperjump.png'
						hotkeyCode: 'FleetwideJump/HHWraith'
						displayText: 'Tactical Jump'
			DeimosViking:
				icon: 'coop_horner_deimosviking.jpg'
				displayText: 'Deimos Viking'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					AssaultMode:
						icon: 'AssaultMode.png'
						hotkeyCode: 'AssaultMode'
						displayText: 'Assault Mode'
					FighterMode:
						icon: 'FighterMode.png'
						hotkeyCode: 'FighterMode'
						displayText: 'Fighter Mode'
					Rockets:
						icon: 'AntiArmorMissile.png'
						hotkeyCode: 'HHVikingRockets/HHVikingFighter'
						displayText: 'W.I.L.D. Missiles'
					FleetwideJump:
						icon: 'Hyperjump.png'
						hotkeyCode: 'FleetwideJump/HHVikingFighter'
						displayText: 'Tactical Jump'
			TheiaRaven:
				icon: 'coop_horner_theiaraven.jpg'
				displayText: 'Theia Raven'
				commands:
					inherit: ['unit.movement']
					TargetLock:
						icon: 'LockOn.jpg'
						hotkeyCode: 'HHNomadTargetLock/HHRaven'
						displayText: 'Analyze Weakness'
					SiegeMode:
						icon: 'SurveillanceMode.png'
						hotkeyCode: 'MorphtoHHRavenSiege/HHRaven'
						displayText: 'Reconnaissance Mode'
					NormalMode:
						icon: 'ObserverMode.png'
						hotkeyCode: 'MorphtoHHRaven/HHRaven'
						displayText: 'Mobile Mode'
					FleetwideJump:
						icon: 'Hyperjump.png'
						hotkeyCode: 'FleetwideJump/HHRaven'
						displayText: 'Tactical Jump'
			SovereignBattlecruiser:
				icon: 'coop_horner_sovereignbattlecruiser.jpg'
				displayText: 'Sovereign Battlecruiser'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Yamato:
						icon: 'YamatoGun.png'
						hotkeyCode: 'HHYamatoShots/HHBattlecruiser'
						displayText: 'Mini-Yamato Cannon'
					ATXSwitch:
						icon: 'HighImpactPayload.png'
						hotkeyCode: 'HHBattlecruiserShots/HHBattlecruiser'
						displayText: 'Laser Battery Mode'
					Hyperjump:
						icon: 'Hyperjump.png'
						hotkeyCode: 'Hyperjump/HHBattlecruiser'
						displayText: 'Tactical Jump'
			BomberPlatform:
				icon: 'hh_bomberplatform.jpg'
				displayText: 'Strike Fighter Platform'
				commands:
					inherit: ['unit.cancel']
					TrainBomber:
						icon: 'hh_bomberplatform.jpg'
						hotkeyCode: 'TrainHHBomber/HHBomberPlatform'
						displayText: 'Build Strike Fighter'
					PrecisionStrike:
						icon: 'coop_horner_precisionstrike.png'
						hotkeyCode: 'HHBomberAreaBomb/HHBomberPlatform'
						displayText: 'Precision Strike'
			HHStarport:
				icon: 'starport.jpg'
				displayText: 'Starport (Horner)'
				commands:
					inherit: ['unit.flying', 'unit.cancel', 'unit.rally']
					Viking:
						icon: 'coop_horner_deimosviking.jpg'
						hotkeyCode: 'VikingFighter/HHStarport'
						displayText: 'Deimos Viking'
					Wraith:
						icon: 'coop_horner_asteriawraith.jpg'
						hotkeyCode: 'Wraith/HHStarport'
						displayText: 'Asteria Wraith'
					Raven:
						icon: 'coop_horner_theiaraven.jpg'
						hotkeyCode: 'HHRaven/HHStarport'
						displayText: 'Theia Raven'
					Battlecruiser:
						icon: 'coop_horner_sovereignbattlecruiser.jpg'
						hotkeyCode: 'Battlecruiser/HHStarport'
						displayText: 'Sovereign Battlecruiser'
		coop_tychus:
			TychusHero:
				icon: 'coop_tychus_tychus.jpg'
				displayText: 'Tychus'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					ShredderGrenade:
						icon: 'coop_tychus_shreddergrenade.png'
						hotkeyCode: 'TychusHeroCommonAbil1'
						displayText: 'Shredder Grenade'
					OdinCalldown:
						icon: 'coop_tychus_calldownodin.png'
						hotkeyCode: 'TychusHeroCommonAbil2'
						displayText: 'Commence Odin'
			BlazeTychus:
				icon: 'coop_tychus_blaze.jpg'
				displayText: 'Blaze'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					OilSpill:
						icon: 'coop_tychus_oilspill.png'
						hotkeyCode: 'TychusHeroCommonAbil1'
						displayText: 'Oil Spill'
			CannonballTychus:
				icon: 'coop_tychus_cannonball.jpg'
				displayText: 'Cannonball'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					HeavyImpact:
						icon: 'coop_tychus_heavyimpact.png'
						hotkeyCode: 'TychusHeroCommonAbil1'
						displayText: 'Heavy Impact'
			RattlesnakeTychus:
				icon: 'coop_tychus_rattlesnake.jpg'
				displayText: 'Rattlesnake'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Revitalizer:
						icon: 'coop_tychus_deployrevitalizer.png'
						hotkeyCode: 'TychusHeroCommonAbil1'
						displayText: 'Deploy Revitalizer'
					SuperStim:
						icon: 'Stim.png'
						hotkeyCode: 'TychusMarauderSuperStim/TychusMarauder'
						displayText: 'Stimpack'
			NikaraTychus:
				icon: 'coop_tychus_nikara.jpg'
				displayText: 'Lt. Nikara'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					ReinvigoratingBurst:
						icon: 'coop_tychus_reinvigoratingburst.png'
						hotkeyCode: 'TychusHeroCommonAbil1'
						displayText: 'Reinvigorating Burst'
					Heal:
						icon: 'Heal.png'
						hotkeyCode: 'TychusMedicHeal/TychusMedic'
						displayText: 'Heal'
					DefensiveMatrix:
						icon: 'DefensiveMatrix.jpg'
						hotkeyCode: 'TychusMedicDefensiveMatrix/TychusMedic'
						displayText: 'Defensive Matrix'
			CrookedSamTychus:
				icon: 'coop_tychus_crookedsam.jpg'
				displayText: 'Crooked Sam'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					DemolitionCharge:
						icon: 'coop_tychus_demolitioncharge.png'
						hotkeyCode: 'TychusHeroCommonAbil1'
						displayText: 'Demolition Charge'
			VegaTychus:
				icon: 'coop_tychus_vega.jpg'
				displayText: 'Vega'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Dominate:
						icon: 'coop_tychus_dominate.png'
						hotkeyCode: 'TychusHeroCommonAbil1'
						displayText: 'Dominate'
					PsychicSnare:
						icon: 'EMP.png'
						hotkeyCode: 'TychusGhostPsychicSnare/TychusGhost'
						displayText: 'Psychic Snare'
			NuxTychus:
				icon: 'coop_tychus_nux.jpg'
				displayText: 'Nux'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					UltrasonicPulse:
						icon: 'coop_tychus_ultrasonicpulse.png'
						hotkeyCode: 'TychusHeroCommonAbil1'
						displayText: 'Ultrasonic Pulse'
			SiriusTychus:
				icon: 'coop_tychus_sirius.jpg'
				displayText: 'Sirius'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					WarhoundTurret:
						icon: 'coop_tychus_deploywarhoundturret-framed.png'
						hotkeyCode: 'TychusHeroCommonAbil1'
						displayText: 'Deploy Warhound Turret'
					HaywireMissiles:
						icon: 'HunterSeekerMissile.png'
						hotkeyCode: 'TychusWarhoundHaywireMissiles/TychusWarhound'
						displayText: 'Haywire Missiles'
			OdinTychus:
				icon: 'coop_tychus_odin.jpg'
				displayText: 'Odin (Tychus)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Barrage:
						icon: 'coop_tychus_barrage.png'
						hotkeyCode: 'TychusHeroCommonAbil1'
						displayText: 'Barrage'
					BigRedButton:
						icon: 'coop_tychus_bigredbutton.png'
						hotkeyCode: 'TychusOdinRedButton/TychusOdin'
						displayText: 'Big Red Button'
			JoeyraysBar:
				icon: 'merccompound.jpg'
				displayText: "Joeyray's Bar"
				commands:
					inherit: ['unit.cancel']
					Tychus:
						icon: 'coop_tychus_tychus.jpg'
						hotkeyCode: 'TychusACHero/TychusResearchCenter'
						displayText: 'Recruit Tychus'
					Blaze:
						icon: 'coop_tychus_blaze.jpg'
						hotkeyCode: 'TychusFirebat/TychusResearchCenter'
						displayText: 'Recruit Blaze'
					Cannonball:
						icon: 'coop_tychus_cannonball.jpg'
						hotkeyCode: 'TychusHERC/TychusResearchCenter'
						displayText: 'Recruit Cannonball'
					Rattlesnake:
						icon: 'coop_tychus_rattlesnake.jpg'
						hotkeyCode: 'TychusMarauder/TychusResearchCenter'
						displayText: 'Recruit Rattlesnake'
					Nikara:
						icon: 'coop_tychus_nikara.jpg'
						hotkeyCode: 'TychusMedic/TychusResearchCenter'
						displayText: 'Recruit Nikara'
					CrookedSam:
						icon: 'coop_tychus_crookedsam.jpg'
						hotkeyCode: 'TychusReaper/TychusResearchCenter'
						displayText: 'Recruit Crooked Sam'
					Vega:
						icon: 'coop_tychus_vega.jpg'
						hotkeyCode: 'TychusGhost/TychusResearchCenter'
						displayText: 'Recruit Vega'
					Nux:
						icon: 'coop_tychus_nux.jpg'
						hotkeyCode: 'TychusSpectre/TychusResearchCenter'
						displayText: 'Recruit Nux'
					Sirius:
						icon: 'coop_tychus_sirius.jpg'
						hotkeyCode: 'TychusWarhound/TychusResearchCenter'
						displayText: 'Recruit Sirius'
			MedivacPlatformTychus:
				icon: 'starport.jpg'
				displayText: 'Medivac Pickup Platform'
				commands:
					inherit: ['unit.cancel']
					MedivacPickup:
						icon: 'coop_tychus_medivacpickup.png'
						hotkeyCode: 'TychusMedicTransportUnits/TychusMedivacPlatform'
						displayText: 'Medivac Pickup'

	Zerg:
		versus_units:
			Larva:
				icon: 'larva.jpg'
				displayText: 'Larva'
				commands:
					inherit: ['unit.cancelCocoon']
					MorphToDrone:
						icon: 'drone.jpg'
						hotkeyCode: 'Drone/Larva'
						displayText: 'Drone'
					MorphToOverlord:
						icon: 'overlord.jpg'
						hotkeyCode: 'Overlord/Larva'
						displayText: 'Overlord'
					MorphToZergling:
						icon: 'zergling.jpg'
						hotkeyCode: 'Zergling/Larva'
						displayText: 'Zergling'
					MorphToRoach:
						icon: 'roach.jpg'
						hotkeyCode: 'Roach/Larva'
						displayText: 'Roach'
					MorphToHydralisk:
						icon: 'hydralisk.jpg'
						hotkeyCode: 'Hydralisk/Larva'
						displayText: 'Hydralisk'
					MorphToMutalisk:
						icon: 'mutalisk.jpg'
						hotkeyCode: 'Mutalisk/Larva'
						displayText: 'Mutalisk'
					MorphToCorruptor:
						icon: 'corruptor.jpg'
						hotkeyCode: 'Corruptor/Larva'
						displayText: 'Corruptor'
					MorphToInfestor:
						icon: 'infestor.jpg'
						hotkeyCode: 'Infestor/Larva'
						displayText: 'Infestor'
					MorphToSwarmHost:
						icon: 'swarmhost.jpg'
						hotkeyCode: 'SwarmHostMP/Larva'
						displayText: 'Swarm Host'
					MorphToViper:
						icon: 'viper.jpg'
						hotkeyCode: 'Viper/Larva'
						displayText: 'Viper'
					MorphToUltralisk:
						icon: 'ultralisk.jpg'
						hotkeyCode: 'Ultralisk/Larva'
						displayText: 'Ultralisk'
			Egg:
				icon: 'egg.jpg'
				displayText: 'Egg'
				commands:
					inherit: ['unit.cancelCocoon']
					Rally:
						icon: 'Rally.jpg'
						hotkeyCode: 'RallyEgg'
						displayText: 'Rally Egg'
			Drone:
				icon: 'drone.jpg'
				displayText: 'Drone'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.burrow', 'unit.worker']
					BuildBasic:
						icon: 'Build.png'
						hotkeyCode: 'ZergBuild/Drone'
						displayText: 'Mutate Basic'
						if: -> not (@buildCard or @burrowed)
						on: -> @buildCard = 'basic'
					BuildAdvanced:
						icon: 'BuildAdvanced.png'
						hotkeyCode: 'ZergBuildAdvanced/Drone'
						displayText: 'Mutate Advanced'
						if: -> not (@buildCard or @burrowed)
						on: -> @buildCard = 'advanced'
					Cancel:
						icon: 'Cancel.png'
						hotkeyCode: 'Cancel'
						displayText: 'Cancel'
						if: -> @buildCard
						on: -> @buildCard = null
					BuildHatchery:
						icon: 'hatchery.jpg'
						hotkeyCode: 'Hatchery/Drone'
						displayText: 'Hatchery'
						if: -> @buildCard is 'basic'
					BuildExtractor:
						icon: 'Extractor.png'
						hotkeyCode: 'Extractor/Drone'
						displayText: 'Extractor'
						if: -> @buildCard is 'basic'
					BuildSpawningPool:
						icon: 'spawningpool.jpg'
						hotkeyCode: 'SpawningPool/Drone'
						displayText: 'Spawning Pool'
						if: -> @buildCard is 'basic'
					BuildEvolutionChamber:
						icon: 'evolutionchamber.jpg'
						hotkeyCode: 'EvolutionChamber/Drone'
						displayText: 'Evolution Chamber'
						if: -> @buildCard is 'basic'
					BuildRoachWarren:
						icon: 'roachwarren.jpg'
						hotkeyCode: 'RoachWarren/Drone'
						displayText: 'Roach Warren'
						if: -> @buildCard is 'basic'
					BuildBanelingNest:
						icon: 'banelingnest.jpg'
						hotkeyCode: 'BanelingNest/Drone'
						displayText: 'Baneling Nest'
						if: -> @buildCard is 'basic'
					BuildSpineCrawler:
						icon: 'spinecrawler.jpg'
						hotkeyCode: 'SpineCrawler/Drone'
						displayText: 'Spine Crawler'
						if: -> @buildCard is 'basic'
					BuildSporeCrawler:
						icon: 'sporecrawler.jpg'
						hotkeyCode: 'SporeCrawler/Drone'
						displayText: 'Spore Crawler'
						if: -> @buildCard is 'basic'
					BuildHydraliskDen:
						icon: 'hydraliskden.jpg'
						hotkeyCode: 'HydraliskDen/Drone'
						displayText: 'Hydralisk Den'
						if: -> @buildCard is 'advanced'
					BuildLurkerDen:
						icon: 'lurkerden.jpg'
						hotkeyCode: 'MutateintoLurkerDen/Drone'
						displayText: 'Lurker Den'
						if: -> @buildCard is 'advanced'
					BuildInfestationPit:
						icon: 'infestationpit.jpg'
						hotkeyCode: 'InfestationPit/Drone'
						displayText: 'Infestation Pit'
						if: -> @buildCard is 'advanced'
					BuildSpire:
						icon: 'spire.jpg'
						hotkeyCode: 'Spire/Drone'
						displayText: 'Spire'
						if: -> @buildCard is 'advanced'
					BuildNydusNetwork:
						icon: 'nydusnetwork.jpg'
						hotkeyCode: 'NydusNetwork/Drone'
						displayText: 'Nydus Network'
						if: -> @buildCard is 'advanced'
					BuildUltraliskCavern:
						icon: 'ultraliskcavern.jpg'
						hotkeyCode: 'UltraliskCavern/Drone'
						displayText: 'Ultralisk Cavern'
						if: -> @buildCard is 'advanced'
			Overlord:
				icon: 'overlord.jpg'
				displayText: 'Overlord'
				commands:
					inherit: ['unit.movement', 'unit.load']
					GenerateCreep:
						icon: 'GenerateCreep.png'
						hotkeyCode: 'GenerateCreep/Overlord'
						displayText: 'Generate Creep'
						if: -> not @gencreep
						on: -> @gencreep = yes
					StopGenerateCreep:
						icon: 'StopGenerateCreep.png'
						hotkeyCode: 'StopGenerateCreep/Overlord'
						displayText: 'Stop Creep'
						if: -> @gencreep
						on: -> @gencreep = no
					MorphtoOverlordTransport:
						icon: 'MutateVentralSacs.png'
						hotkeyCode: 'MorphtoOverlordTransport/Overlord'
						displayText: 'Mutate Ventral Sacs'
					MorphToOverseer:
						icon: 'MorphToOverseer.png'
						hotkeyCode: 'MorphToOverseer/Overlord'
						displayText: 'Morph to Overseer'
			Overseer:
				icon: 'overseer.jpg'
				displayText: 'Overseer'
				commands:
					inherit: ['unit.movement']
					Contaminate:
						icon: 'Contaminate.png'
						hotkeyCode: 'Contaminate/Overseer'
						displayText: 'Contaminate'
					SpawnChangeling:
						icon: 'SpawnChangeling.gif'
						hotkeyCode: 'SpawnChangeling/Overseer'
						displayText: 'Spawn Changeling'
					Oversight:
						icon: 'Oversight.png'
						hotkeyCode: 'MorphtoOverseerSiege/Overseer'
						displayText: 'Oversight'
						if: -> not @oversight
						on: -> @oversight = yes
					CancelOversight:
						icon: 'CancelOversight.png'
						hotkeyCode: 'MorphtoOverseerNormal/Overseer'
						displayText: 'Cancel Oversight'
						if: -> @oversight
						on: -> @oversight = no
			Queen:
				icon: 'queen.jpg'
				displayText: 'Queen'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.burrow']
					InjectLarva:
						icon: 'larva.jpg'
						hotkeyCode: 'MorphMorphalisk/Queen'
						displayText: 'Spawn Larva'
						if: -> not @burrowed
					BuildCreepTumor:
						icon: 'BuildCreepTumor.png'
						hotkeyCode: 'BuildCreepTumor/Queen'
						displayText: 'Spawn Creep Tumor'
						if: -> not @burrowed
					Transfusion:
						icon: 'Transfusion.png'
						hotkeyCode: 'Transfusion/Queen'
						displayText: 'Transfusion'
						if: -> not @burrowed
			Zergling:
				icon: 'zergling.jpg'
				displayText: 'Zergling'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.burrow']
					MorphToBaneling:
						icon: 'baneling.jpg'
						hotkeyCode: 'Baneling/Zergling'
						displayText: 'Morph to Baneling'
						if: -> not @burrowed
			Baneling:
				icon: 'baneling.jpg'
				displayText: 'Baneling'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.burrow']
					Explode:
						icon: 'Explode.png'
						hotkeyCode: 'Explode/Baneling'
						displayText: 'Explode'
					EnableBuildingAttack:
						icon: 'EnableBuildingAttack.png'
						hotkeyCode: 'EnableBuildingAttack/Baneling'
						displayText: 'Enable Building Attack'
						if: -> not @buildingAttack and not @burrowed
						on: -> @buildingAttack = yes
					DisableBuildingAttack:
						icon: 'DisableBuildingAttack.png'
						hotkeyCode: 'DisableBuildingAttack/Baneling'
						displayText: 'Disable Building Attack'
						if: -> @buildingAttack and not @burrowed
						on: -> @buildingAttack = no
			Roach:
				icon: 'roach.jpg'
				displayText: 'Roach'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.burrow']
					Ravager:
						icon: 'ravager.jpg'
						hotkeyCode: 'Ravager/Roach'
						displayText: 'Morph to Ravager'
						if: -> not @burrowed
			Ravager:
				icon: 'ravager.jpg'
				displayText: 'Ravager'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.burrow']
					CorrosiveBile:
						icon: 'CorrosiveBile.jpg'
						hotkeyCode: 'RavagerCorrosiveBile/Ravager'
						displayText: 'Corrosive Bile'
						if: -> not @burrowed
			Hydralisk:
				icon: 'hydralisk.jpg'
				displayText: 'Hydralisk'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.burrow']
					LurkerMP:
						icon: 'lurker.jpg'
						hotkeyCode: 'LurkerMP/Hydralisk'
						displayText: 'Morph to Lurker'
						if: -> not @burrowed
			Lurker:
				icon: 'lurker.jpg'
				displayText: 'Lurker'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					LurkerBurrowDown:
						icon: 'Burrow.gif'
						hotkeyCode: 'LurkerBurrowDown'
						displayText: 'Burrow'
						if: -> not @burrowed
						on: -> @burrowed = yes
					LurkerBurrowUp:
						icon: 'Unburrow.gif'
						hotkeyCode: 'LurkerBurrowUp'
						displayText: 'Unburrow'
						if: -> @burrowed
						on: -> @burrowed = no
					LurkerHoldFire:
						icon: 'btn-ability-terran-holdfire.jpg'
						hotkeyCode: 'LurkerHoldFire/LurkerMPBurrowed'
						displayText: 'Hold Fire'
						if: -> @burrowed and not @holdFire
						on: -> @holdFire = yes
					LurkerCancelHoldFire:
						icon: 'WeaponsFree.png'
						hotkeyCode: 'LurkerCancelHoldFire/LurkerMPBurrowed'
						displayText: 'Cancel Hold Fire'
						if: -> @burrowed and @holdFire
						on: -> @holdFire = no
			Mutalisk:
				icon: 'mutalisk.jpg'
				displayText: 'Mutalisk'
				commands:
					inherit: ['unit.movement', 'unit.combat']
			Corruptor:
				icon: 'corruptor.jpg'
				displayText: 'Corruptor'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					CausticSpray:
						icon: 'CorruptionAbility.png'
						hotkeyCode: 'CausticSpray/Corruptor'
						displayText: 'Caustic Spray'
					BroodLord:
						icon: 'broodlord.jpg'
						hotkeyCode: 'BroodLord/Corruptor'
						displayText: 'Morph to Brood Lord'
			Infestor:
				icon: 'infestor.jpg'
				displayText: 'Infestor'
				commands:
					inherit: ['unit.movement', 'unit.burrow']
					FungalGrowth:
						icon: 'FungalGrowth.png'
						hotkeyCode: 'FungalGrowth/Infestor'
						displayText: 'Fungal Growth'
						if: -> not @burrowed
					NeuralParasite:
						icon: 'NeuralParasite.png'
						hotkeyCode: 'NeuralParasite/Infestor'
						displayText: 'Neural Parasite'
					MicrobialShroud:
						icon: 'MicrobialShroud.png'
						hotkeyCode: 'AmorphousArmorcloud/Infestor'
						displayText: 'Microbial Shroud'
						if: -> not @burrowed
			SwarmHost:
				icon: 'swarmhost.jpg'
				displayText: 'Swarm Host'
				commands:
					inherit: ['unit.movement', 'unit.burrow']
					SpawnLocusts:
						icon: 'SpawnLocusts.png'
						hotkeyCode: 'VoidSwarmHostSpawnLocust/SwarmHostMP'
						displayText: 'Spawn Locusts'
						if: -> not @burrowed
					SpawnLocustsBurrowed:
						icon: 'SpawnLocusts.png'
						hotkeyCode: 'VoidSwarmHostSpawnLocust/SwarmHostBurrowedMP'
						displayText: 'Spawn Locusts'
						if: -> @burrowed
			Locust:
				icon: 'locust.jpg'
				displayText: 'Locust'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					LocustSwoop:
						icon: 'locust.jpg'
						hotkeyCode: 'LocustMPFlyingSwoop/LocustMPFlying'
						displayText: 'Swoop'
			Viper:
				icon: 'viper.jpg'
				displayText: 'Viper'
				commands:
					inherit: ['unit.movement']
					ViperConsume:
						icon: 'ViperConsume.png'
						hotkeyCode: 'ViperConsume/Viper'
						displayText: 'Consume'
					FaceEmbrace:
						icon: 'ViperAbduct.png'
						hotkeyCode: 'FaceEmbrace/Viper'
						displayText: 'Abduct'
					BlindingCloud:
						icon: 'BlindingCloud.png'
						hotkeyCode: 'BlindingCloud/Viper'
						displayText: 'Blinding Cloud'
					ParasiticBomb:
						icon: 'ParasiticBomb.png'
						hotkeyCode: 'ParasiticBomb/Viper'
						displayText: 'Parasitic Bomb'
			Ultralisk:
				icon: 'ultralisk.jpg'
				displayText: 'Ultralisk'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.burrow']
			BroodLord:
				icon: 'broodlord.jpg'
				displayText: 'Brood Lord'
				commands:
					inherit: ['unit.movement', 'unit.combat']
			Changeling:
				icon: 'changeling.jpg'
				displayText: 'Changeling'
				commands:
					inherit: ['unit.movement']
		versus_buildings:
			Hatchery:
				icon: 'hatchery.jpg'
				displayText: 'Hatchery / Lair / Hive'
				commands:
					inherit: ['unit.cancel', 'unit.rally']
					SelectLarva:
						icon: 'larva.jpg'
						hotkeyCode: 'Larva'
						displayText: 'Select Larva'
						on: -> @globalState.selectNew 'Zerg', 'versus_units', 'Larva'
					Queen:
						icon: 'queen.jpg'
						hotkeyCode: 'Queen'
						displayText: 'Queen'
					ResearchBurrow:
						icon: 'Burrow.gif'
						hotkeyCode: 'ResearchBurrow'
						displayText: 'Evolve Burrow'
					overlordspeed:
						icon: 'PneumatizedCarapace.gif'
						hotkeyCode: 'overlordspeed'
						displayText: 'Pneumatized Carapace'
					BuildLair:
						icon: 'lair.jpg'
						hotkeyCode: 'Lair/Hatchery'
						displayText: 'Morph to Lair'
						if: -> not @upgrade
						on: -> @upgrade = 'Lair'
					BuildHive:
						icon: 'hive.jpg'
						hotkeyCode: 'Hive/Lair'
						displayText: 'Morph to Hive'
						if: -> @upgrade is 'Lair'
						on: -> @upgrade = 'Hive'
			Extractor:
				icon: 'extractor.jpg'
				displayText: 'Extractor'
				commands:
					inherit: ['unit.cancel']
			SpawningPool:
				icon: 'spawningpool.jpg'
				displayText: 'Spawning Pool'
				commands:
					inherit: ['unit.cancel']
					zerglingmovementspeed:
						icon: 'MetabolicBoost.gif'
						hotkeyCode: 'zerglingmovementspeed/SpawningPool'
						displayText: 'Metabolic Boost'
					zerglingattackspeed:
						icon: 'AdrenalGlands.gif'
						hotkeyCode: 'zerglingattackspeed/SpawningPool'
						displayText: 'Adrenal Glands'
			EvolutionChamber:
				icon: 'evolutionchamber.jpg'
				displayText: 'Evolution Chamber'
				commands:
					inherit: ['unit.cancel']
					zergmeleeweapons1:
						icon: 'ZergMeleeAttacks1.gif'
						hotkeyCode: 'zergmeleeweapons1/EvolutionChamber'
						displayText: 'Melee Attacks'
					zergmissileweapons1:
						icon: 'ZergMissileAttacks1.gif'
						hotkeyCode: 'zergmissileweapons1/EvolutionChamber'
						displayText: 'Missile Attacks'
					zerggroundarmor1:
						icon: 'ZergGroundCarapace1.gif'
						hotkeyCode: 'zerggroundarmor1/EvolutionChamber'
						displayText: 'Ground Carapace'
			RoachWarren:
				icon: 'roachwarren.jpg'
				displayText: 'Roach Warren'
				commands:
					inherit: ['unit.cancel']
					EvolveGlialRegeneration:
						icon: 'EvolveGlialRegeneration.gif'
						hotkeyCode: 'EvolveGlialRegeneration/RoachWarren'
						displayText: 'Glial Reconstitution'
					EvolveTunnelingClaws:
						icon: 'EvolveTunnelingClaws.gif'
						hotkeyCode: 'EvolveTunnelingClaws/RoachWarren'
						displayText: 'Tunneling Claws'
			BanelingNest:
				icon: 'banelingnest.jpg'
				displayText: 'Baneling Nest'
				commands:
					inherit: ['unit.cancel']
					EvolveCentrificalHooks:
						icon: 'CentrifugalHooks.gif'
						hotkeyCode: 'EvolveCentrificalHooks/BanelingNest'
						displayText: 'Centrifugal Hooks'
			SpineCrawler:
				icon: 'spinecrawler.jpg'
				displayText: 'Spine Crawler'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.cancel']
					Uproot:
						icon: 'Uproot.png'
						hotkeyCode: 'SpineCrawlerUproot/SpineCrawler'
						displayText: 'Uproot'
						on: -> @unrooted = yes
						if: -> not @unrooted
					Root:
						icon: 'Root.png'
						hotkeyCode: 'SpineCrawlerRoot/SpineCrawlerUprooted'
						displayText: 'Root'
						on: -> @unrooted = no
						if: -> @unrooted
			SporeCrawler:
				icon: 'sporecrawler.jpg'
				displayText: 'Spore Crawler'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.cancel']
					Uproot:
						icon: 'Uproot.png'
						hotkeyCode: 'SporeCrawlerUproot/SporeCrawler'
						displayText: 'Uproot'
						on: -> @unrooted = yes
						if: -> not @unrooted
					Root:
						icon: 'Root.png'
						hotkeyCode: 'SporeCrawlerRoot/SporeCrawlerUprooted'
						displayText: 'Root'
						on: -> @unrooted = no
						if: -> @unrooted
			HydraliskDen:
				icon: 'hydraliskden.jpg'
				displayText: 'Hydralisk Den'
				commands:
					inherit: ['unit.cancel']
					hydraliskspeed:
						icon: 'GroovedSpines.gif'
						hotkeyCode: 'hydraliskspeed/HydraliskDen'
						displayText: 'Muscular Augments / Grooved Spines'
					EvolveGroovedSpines:
						icon: 'GroovedSpines.gif'
						hotkeyCode: 'EvolveGroovedSpines/HydraliskDen'
						displayText: 'Grooved Spines'
					EvolveMuscularAugments:
						icon: 'MuscularAugments.png'
						hotkeyCode: 'EvolveMuscularAugments/HydraliskDen'
						displayText: 'Muscular Augments'
					LurkerDen:
						icon: 'lurkerden.jpg'
						hotkeyCode: 'LurkerDen/HydraliskDen'
						displayText: 'Morph to Lurker Den'
			LurkerDen:
				icon: 'lurkerden.jpg'
				displayText: 'Lurker Den'
				commands:
					inherit: ['unit.cancel']
					EvolveDiggingClaws:
						icon: 'AdaptiveTalons.png'
						hotkeyCode: 'EvolveDiggingClaws/LurkerDenMP'
						displayText: 'Adaptive Talons'
					ResearchLurkerRange:
						icon: 'SeismicSpines.jpg'
						hotkeyCode: 'ResearchLurkerRange/LurkerDen'
						displayText: 'Seismic Spines'
			InfestationPit:
				icon: 'infestationpit.jpg'
				displayText: 'Infestation Pit'
				commands:
					inherit: ['unit.cancel']
					EvolveInfestorEnergyUpgrade:
						icon: 'PathogenGlands.gif'
						hotkeyCode: 'EvolveInfestorEnergyUpgrade/InfestationPit'
						displayText: 'Pathogen Glands'
					ResearchNeuralParasite:
						icon: 'NeuralParasite.png'
						hotkeyCode: 'ResearchNeuralParasite/InfestationPit'
						displayText: 'Neural Parasite'
			Spire:
				icon: 'spire.jpg'
				displayText: 'Spire / Greater Spire'
				commands:
					inherit: ['unit.cancel']
					zergflyerattack1:
						icon: 'FlyerAttack1.gif'
						hotkeyCode: 'zergflyerattack1'
						displayText: 'Flyer Attacks'
					zergflyerarmor1:
						icon: 'FlyerCarapace1.gif'
						hotkeyCode: 'zergflyerarmor1'
						displayText: 'Flyer Carapace'
					BuildGreaterSpire:
						icon: 'greaterspire.jpg'
						hotkeyCode: 'GreaterSpire/Spire'
						displayText: 'Morph to Greater Spire'
			UltraliskCavern:
				icon: 'ultraliskcavern.jpg'
				displayText: 'Ultralisk Cavern'
				commands:
					inherit: ['unit.cancel']
					EvolveChitinousPlating:
						icon: 'ChitinousPlating.gif'
						hotkeyCode: 'EvolveChitinousPlating/UltraliskCavern'
						displayText: 'Chitinous Plating'
					EvolveAnabolicSynthesis:
						icon: 'AnabolicSynthesis.gif'
						hotkeyCode: 'EvolveAnabolicSynthesis2/UltraliskCavern'
						displayText: 'Anabolic Synthesis'
			NydusNetwork:
				icon: 'nydusnetwork.jpg'
				displayText: 'Nydus Network'
				commands:
					inherit: ['unit.load', 'unit.cancel']
					SummonNydusWorm:
						icon: 'NydusWorm.jpeg'
						hotkeyCode: 'SummonNydusWorm/NydusNetwork'
						displayText: 'Summon Nydus Worm'
			CreepTumor:
				icon: 'creeptumor.jpg'
				displayText: 'Creep Tumor'
				commands:
					inherit: ['unit.cancel']
					BuildCreepTumorPropagate:
						icon: 'SpawnCreepTumor.gif'
						hotkeyCode: 'BuildCreepTumorPropagate/CreepTumorBurrowed'
						displayText: 'Spawn Creep Tumor'
		campaign_units:
			KerriganCamp:
				icon: 'kerrigan.jpg'
				displayText: 'Kerrigan (HotS)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					MindBolt:
						icon: 'KineticBlast.png'
						hotkeyCode: 'MindBolt/K5Kerrigan'
						displayText: 'Kinetic Blast (Slot 1)'
					LeapingStrike:
						icon: 'LeapingStrike.png'
						hotkeyCode: 'MindBolt/K5Kerrigan'
						displayText: 'Leaping Strike (Slot 1)'
					PsionicLift:
						icon: 'CrushingGrip.png'
						hotkeyCode: 'PsionicLift/K5Kerrigan'
						displayText: 'Crushing Grip (Slot 2)'
					PsionicShift:
						icon: 'PsionicShift.png'
						hotkeyCode: 'PsionicLift/K5Kerrigan'
						displayText: 'Psionic Shift (Slot 2)'
					WildMutation:
						icon: 'KerriganWildMutation.png'
						hotkeyCode: 'KerriganVoidCoopCrushingGripWave/K5Kerrigan'
						displayText: 'Wild Mutation (Slot 3)'
					Mend:
						icon: 'KerriganMend.png'
						hotkeyCode: 'KerriganVoidCoopCrushingGripWave/K5Kerrigan'
						displayText: 'Mend (Slot 3)'
					SpawnBanelings:
						icon: 'KerriganSpawnBanelings.png'
						hotkeyCode: 'KerriganVoidCoopCrushingGripWave/K5Kerrigan'
						displayText: 'Spawn Banelings (Slot 3)'
					Apocalypse:
						icon: 'KerriganApocalypse.png'
						hotkeyCode: 'KerriganVoidCoopEconDrop/K5Kerrigan'
						displayText: 'Apocalypse (Ultimate)'
					DropPods:
						icon: 'KerriganDropPods.png'
						hotkeyCode: 'KerriganVoidCoopEconDrop/K5Kerrigan'
						displayText: 'Drop-Pods (Ultimate)'
					SpawnLeviathan:
						icon: 'KerriganSpawnLeviathan.png'
						hotkeyCode: 'KerriganVoidCoopEconDrop/K5Kerrigan'
						displayText: 'Spawn Leviathan (Ultimate)'
			KerriganEpilogueCamp:
				icon: 'kerrigan.jpg'
				displayText: 'Kerrigan (LotV Epilogue)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					QuantumRay:
						icon: 'QuantumRay.jpg'
						hotkeyCode: 'KerriganEpilogue03QuantumRay/KerriganEpilogue03'
						displayText: 'Quantum Ray'
					CelestialRadiance:
						icon: 'Transfusion.png'
						hotkeyCode: 'KerriganEpilogue03Heal/KerriganEpilogue03'
						displayText: 'Celestial Radiance'
					CreepTeleport:
						icon: 'CreepTeleport.jpg'
						hotkeyCode: 'KerriganEpilogue03CreepTeleport/KerriganEpilogue03'
						displayText: 'Creep Teleport'
					Extinction:
						icon: 'Extinction.jpg'
						hotkeyCode: 'KerriganEpilogue03Extinction/KerriganEpilogue03'
						displayText: 'Extinction'
			SwarmlingCamp:
				icon: 'zergling.jpg'
				displayText: 'Swarmling / Raptor'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.burrow']
					MorphToBaneling:
						icon: 'baneling.jpg'
						hotkeyCode: 'Baneling/HotSRaptor'
						displayText: 'Morph to Baneling'
			SplitterlingCamp:
				icon: 'BanelingSplitter.png'
				displayText: 'Splitterling'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.burrow']
					Explode:
						icon: 'Explode.png'
						hotkeyCode: 'Explode/HotSSplitterlingBig'
						displayText: 'Explode'
					EnableBuildingAttack:
						icon: 'EnableBuildingAttack.png'
						hotkeyCode: 'EnableBuildingAttack/HotSSplitterlingBig'
						displayText: 'Enable Building Attack'
					DisableBuildingAttack:
						icon: 'DisableBuildingAttack.png'
						hotkeyCode: 'DisableBuildingAttack/HotSSplitterlingBig'
						displayText: 'Disable Building Attack'
			HunterCamp:
				icon: 'BanelingHunter.png'
				displayText: 'Hunter'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.burrow']
					Explode:
						icon: 'Explode.png'
						hotkeyCode: 'Explode/HotSHunter'
						displayText: 'Explode'
					EnableBuildingAttack:
						icon: 'EnableBuildingAttack.png'
						hotkeyCode: 'EnableBuildingAttack/HotSHunter'
						displayText: 'Enable Building Attack'
					DisableBuildingAttack:
						icon: 'DisableBuildingAttack.png'
						hotkeyCode: 'DisableBuildingAttack/HotSSplitterlingBig'
						displayText: 'Disable Building Attack'
			AberrationCamp:
				icon: 'aberration.jpg'
				displayText: 'Aberration'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.burrow']
			ImpalerCamp:
				icon: 'coop_dehaka_impaler.jpg'
				displayText: 'Impaler'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					ImpalerBurrowDown:
						icon: 'Burrow.gif'
						hotkeyCode: 'ImpalerBurrowDown'
						displayText: 'Burrow'
						if: -> not @burrowed
						on: -> @burrowed = yes
					ImpalerBurrowUp:
						icon: 'Unburrow.gif'
						hotkeyCode: 'ImpalerBurrowUp'
						displayText: 'Unburrow'
						if: -> @burrowed
						on: -> @burrowed = no
			HydraliskImpalerCamp:
				icon: 'hydralisk.jpg'
				displayText: 'Hydralisk (Campaign)'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.burrow']
					HydraliskFrenzy:
						icon: 'Stim.png'
						hotkeyCode: 'HydraliskFrenzy/Hydralisk'
						displayText: 'Frenzy'
					Impaler:
						icon: 'coop_dehaka_impaler.jpg'
						hotkeyCode: 'Impaler/HydraliskImpaler'
						displayText: 'Morph to Impaler'
					Lurker:
						icon: 'lurker.jpg'
						hotkeyCode: 'Lurker/HydraliskLurker'
						displayText: 'Morph to Lurker'
			ScourgeCamp:
				icon: 'scourge.jpg'
				displayText: 'Scourge'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Detonate:
						icon: 'Explode.png'
						hotkeyCode: 'DetonateScourge/Scourge'
						displayText: 'Detonate'
					EnableBuildingAttack:
						icon: 'EnableBuildingAttack.png'
						hotkeyCode: 'EnableBuildingAttackScourge/Scourge'
						displayText: 'Enable Building Attack'
					DisableBuildingAttack:
						icon: 'Explode.png'
						hotkeyCode: 'DisableBuildingAttackScourge/Scourge'
						displayText: 'Disable Building Attack'
			GuardianCamp:
				icon: 'guardian.jpg'
				displayText: 'Guardian'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					EvolveToLeviathan:
						icon: 'leviathan.jpg'
						hotkeyCode: 'EvolveToLeviathan/GuardianMP'
						displayText: 'Evolve to Leviathan'
			DevourerCamp:
				icon: 'devourer.jpg'
				displayText: 'Devourer'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					CorrosiveAcid:
						icon: 'CorrosiveBile.jpg'
						hotkeyCode: 'CorrosiveAcidDevourer/Devourer'
						displayText: 'Corrosive Acid'
					EvolveToLeviathan:
						icon: 'leviathan.jpg'
						hotkeyCode: 'EvolveToLeviathan/Devourer'
						displayText: 'Evolve to Leviathan'
			SwarmQueenCamp:
				icon: 'swarmqueen.jpg'
				displayText: 'Swarm Queen (Campaign)'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.burrow']
					BuildCreepTumor:
						icon: 'BuildCreepTumor.png'
						hotkeyCode: 'BuildCreepTumor/Queen'
						displayText: 'Spawn Creep Tumor'
						if: -> not @burrowed
					RapidTransfusion:
						icon: 'Transfusion.png'
						hotkeyCode: 'Transfusion/Queen'
						displayText: 'Rapid Transfusion'
						if: -> not @burrowed
			NiadraCamp:
				icon: 'swarmqueen.jpg'
				displayText: 'Niadra'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.burrow']
					SpawnZergling:
						icon: 'zergling.jpg'
						hotkeyCode: 'SwarmQueenZergling/HugeSwarmQueen'
						displayText: 'Spawn Zergling'
					SpawnRoach:
						icon: 'roach.jpg'
						hotkeyCode: 'SwarmQueenRoach/HugeSwarmQueen'
						displayText: 'Spawn Roach'
					SpawnHydralisk:
						icon: 'hydralisk.jpg'
						hotkeyCode: 'SwarmQueenHydralisk/HugeSwarmQueen'
						displayText: 'Spawn Hydralisk'
					ParasiticInvasion:
						icon: 'SpawnChangeling.gif'
						hotkeyCode: 'SwarmQueenParasiticInvasion/HugeSwarmQueen'
						displayText: 'Parasitic Invasion'
			InfestorCamp:
				icon: 'infestor.jpg'
				displayText: 'Infestor (Campaign)'
				commands:
					inherit: ['unit.movement', 'unit.burrow']
					FungalGrowth:
						icon: 'FungalGrowth.png'
						hotkeyCode: 'FungalGrowth/Infestor'
						displayText: 'Fungal Growth'
						if: -> not @burrowed
					ParasiticDomination:
						icon: 'NeuralParasite.png'
						hotkeyCode: 'NPSwarm/Infestor'
						displayText: 'Parasitic Domination'
						if: -> not @burrowed
					Consumption:
						icon: 'Consumption.png'
						hotkeyCode: 'InfestorConsumption/Infestor'
						displayText: 'Consumption'
						if: -> not @burrowed
			SwarmHostCamp:
				icon: 'swarmhost.jpg'
				displayText: 'Swarm Host (Campaign)'
				commands:
					inherit: ['unit.movement']
					Burrow:
						icon: 'Burrow.gif'
						hotkeyCode: 'SwarmHostBurrowDown'
						displayText: 'Burrow / Root'
						if: -> not @burrowed
						on: -> @burrowed = yes
					Unburrow:
						icon: 'Unburrow.gif'
						hotkeyCode: 'SwarmHostBurrowUp'
						displayText: 'Unburrow / Uproot'
						if: -> @burrowed
						on: -> @burrowed = no
					SpawnLocustsCarrion:
						icon: 'SpawnLocusts.png'
						hotkeyCode: 'LocustFlyingLaunch/SwarmHostSplitABurrowed'
						displayText: 'Spawn Locusts (Carrion)'
						if: -> @burrowed
					SpawnLocustsCreeper:
						icon: 'SpawnLocusts.png'
						hotkeyCode: 'LocustLaunchCreeper/SwarmHostSplitBBurrowed'
						displayText: 'Spawn Locusts (Creeper)'
						if: -> @burrowed
					DeepTunnel:
						icon: 'coop_dehaka_deeptunnel.png'
						hotkeyCode: 'AbathurDeepTunnel/SwarmHostSplitB'
						displayText: 'Deep Tunnel (Creeper)'
			MutaliskCamp:
				icon: 'mutalisk.jpg'
				displayText: 'Mutalisk (Campaign)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					MorphToBroodLord:
						icon: 'broodlord.jpg'
						hotkeyCode: 'BroodLord/MutaliskBroodlord'
						displayText: 'Morph to Brood Lord'
					MorphToViper:
						icon: 'viper.jpg'
						hotkeyCode: 'Viper/MutaliskViper'
						displayText: 'Morph to Viper'
			ViperCamp:
				icon: 'viper.jpg'
				displayText: 'Viper (Campaign)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Consumption:
						icon: 'Consumption.png'
						hotkeyCode: 'ViperConsumption/Viper'
						displayText: 'Consumption'
					Abduct:
						icon: 'ViperAbduct.png'
						hotkeyCode: 'FaceEmbrace/Viper'
						displayText: 'Abduct'
					DisablingCloud:
						icon: 'BlindingCloud.png'
						hotkeyCode: 'DisablingCloud/Viper'
						displayText: 'Disabling Cloud'
			TorrasqueCamp:
				icon: 'ultralisk.jpg'
				displayText: 'Torrasque / Noxious Ultralisk'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.burrow']
					BurrowCharge:
						icon: 'coop_stukov_burrowcharge.png'
						hotkeyCode: 'BurrowChargeCampaign/HotSTorrasque'
						displayText: 'Burrow Charge'
					PoisonNova:
						icon: 'BlindingCloud.png'
						hotkeyCode: 'PoisonNova/HotSNoxious'
						displayText: 'Toxic Nova'
			LeviathanCamp:
				icon: 'leviathan.jpg'
				displayText: 'Leviathan (HotS)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					BioPlasmidDischarge:
						icon: 'CorrosiveBile.jpg'
						hotkeyCode: 'HotSBioPlasmidDischarge/HotSLeviathan'
						displayText: 'Bio-Plasmid Discharge'
					BioStasis:
						icon: 'FungalGrowth.png'
						hotkeyCode: 'HotSBioStasis/HotSLeviathan'
						displayText: 'Bio-Stasis'
			PrimalTownHallCamp:
				icon: 'hatchery.jpg'
				displayText: 'Primal Hive (HotS)'
				commands:
					inherit: ['unit.cancel']
					PrimalZergling:
						icon: 'zergling.jpg'
						hotkeyCode: 'PrimalZergling/PrimalTownHall'
						displayText: 'Primal Zergling'
					PrimalRoach:
						icon: 'roach.jpg'
						hotkeyCode: 'PrimalRoach/PrimalTownHall'
						displayText: 'Primal Roach'
					PrimalHydralisk:
						icon: 'hydralisk.jpg'
						hotkeyCode: 'PrimalHydralisk/PrimalTownHall'
						displayText: 'Primal Hydralisk'
					PrimalMutalisk:
						icon: 'mutalisk.jpg'
						hotkeyCode: 'PrimalMutalisk/PrimalTownHall'
						displayText: 'Primal Mutalisk'
					PrimalUltralisk:
						icon: 'ultralisk.jpg'
						hotkeyCode: 'PrimalUltralisk/PrimalTownHall'
						displayText: 'Primal Ultralisk'
		campaign_buildings:
			LarvaCamp:
				icon: 'larva.jpg'
				displayText: 'Larva (Campaign)'
				commands:
					inherit: ['unit.cancelCocoon']
					MorphToDrone:
						icon: 'drone.jpg'
						hotkeyCode: 'Drone/Larva'
						displayText: 'Drone'
					MorphToOverlord:
						icon: 'overlord.jpg'
						hotkeyCode: 'Overlord/Larva'
						displayText: 'Overlord'
					MorphToZergling:
						icon: 'zergling.jpg'
						hotkeyCode: 'Zergling/Larva'
						displayText: 'Zergling'
					MorphToRoach:
						icon: 'roach.jpg'
						hotkeyCode: 'Roach/Larva'
						displayText: 'Roach'
					MorphToHydralisk:
						icon: 'hydralisk.jpg'
						hotkeyCode: 'Hydralisk/Larva'
						displayText: 'Hydralisk'
					MorphToMutalisk:
						icon: 'mutalisk.jpg'
						hotkeyCode: 'Mutalisk/Larva'
						displayText: 'Mutalisk'
					Aberration:
						icon: 'aberration.jpg'
						hotkeyCode: 'Aberration/Larva'
						displayText: 'Aberration'
					MorphToInfestor:
						icon: 'infestor.jpg'
						hotkeyCode: 'Infestor/Larva'
						displayText: 'Infestor'
					MorphToSwarmHost:
						icon: 'swarmhost.jpg'
						hotkeyCode: 'SwarmHostMP/Larva'
						displayText: 'Swarm Host'
					MorphToUltralisk:
						icon: 'ultralisk.jpg'
						hotkeyCode: 'Ultralisk/Larva'
						displayText: 'Ultralisk'
					Scourge:
						icon: 'scourge.jpg'
						hotkeyCode: 'Scourge/Larva'
						displayText: 'Scourge'
					Brutalisk:
						icon: 'brutalisk.jpg'
						hotkeyCode: 'Brutalisk/Larva'
						displayText: 'Brutalisk'
			RoachWarrenCamp:
				icon: 'roachwarren.jpg'
				displayText: 'Roach Warren (Campaign)'
				commands:
					inherit: ['unit.cancel']
					AdaptivePlating:
						icon: 'AdaptivePlating.jpg'
						hotkeyCode: 'EvolveAdaptivePlating/RoachWarren'
						displayText: 'Adaptive Plating'
					HydriodicBile:
						icon: 'CorrosiveBile.jpg'
						hotkeyCode: 'EvolveHydriodicBile/RoachWarren'
						displayText: 'Hydriodic Bile'
					CorrosiveBileDamage:
						icon: 'CorrosiveBile.jpg'
						hotkeyCode: 'EvolveCorrosiveBileDamageIncrease/RoachWarren'
						displayText: 'Corrosive Bile Damage'
			HydraliskDenCamp:
				icon: 'hydraliskden.jpg'
				displayText: 'Hydralisk Den (Campaign)'
				commands:
					inherit: ['unit.cancel']
					AncillaryCarapace:
						icon: 'ZergGroundCarapace1.gif'
						hotkeyCode: 'EvolveAncillaryCarapace/HydraliskDen'
						displayText: 'Ancillary Carapace'
					Frenzy:
						icon: 'Stim.png'
						hotkeyCode: 'EvolveFrenzy/HydraliskDen'
						displayText: 'Frenzy'
					GroovedSpines:
						icon: 'GroovedSpines.gif'
						hotkeyCode: 'EvolveGroovedSpines/HydraliskDen'
						displayText: 'Grooved Spines'
		coop_kerrigan:
			KerriganCoop:
				icon: 'kerrigan.jpg'
				displayText: 'Kerrigan'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.burrow']
					KineticBlast:
						icon: 'KineticBlast.png'
						hotkeyCode: 'MindBolt/K5Kerrigan'
						displayText: 'Kinetic Blast'
					LeapingStrike:
						icon: 'LeapingStrike.png'
						hotkeyCode: 'MindBolt/K5Kerrigan'
						displayText: 'Leaping Strike'
					ImmobilizationWave:
						icon: 'ImmobilizationWave.png'
						hotkeyCode: 'KerriganVoidCoopCrushingGripWave/K5Kerrigan'
						displayText: 'Immobilization Wave'
					PsionicShift:
						icon: 'PsionicShift.png'
						hotkeyCode: 'PsionicLift/K5Kerrigan'
						displayText: 'Psionic Shift'
					AssimilationAura:
						icon: 'AssimilationAura.png'
						hotkeyCode: 'KerriganVoidCoopEconDrop/K5Kerrigan'
						displayText: 'Assimilation Aura'
			RaptorKerrigan:
				icon: 'coop_kerrigan_zergling.jpg'
				displayText: 'Raptor (Kerrigan)'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.burrow']
			HydraliskKerrigan:
				icon: 'coop_kerrigan_hydralisk.jpg'
				displayText: 'Hydralisk (Kerrigan)'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.burrow']
					Frenzy:
						icon: 'Stim.png'
						hotkeyCode: 'HydraliskFrenzy/Hydralisk'
						displayText: 'Frenzy'
					MorphToLurker:
						icon: 'coop_kerrigan_lurker.jpg'
						hotkeyCode: 'LurkerMP/Hydralisk'
						displayText: 'Morph to Lurker'
			LurkerKerrigan:
				icon: 'coop_kerrigan_lurker.jpg'
				displayText: 'Lurker (Kerrigan)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Burrow:
						icon: 'Burrow.gif'
						hotkeyCode: 'LurkerBurrowDown'
						displayText: 'Burrow'
					Unburrow:
						icon: 'Unburrow.gif'
						hotkeyCode: 'LurkerBurrowUp'
						displayText: 'Unburrow'
			MutaliskKerrigan:
				icon: 'coop_kerrigan_mutalisk.jpg'
				displayText: 'Mutalisk (Kerrigan)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
			BroodLordKerrigan:
				icon: 'coop_kerrigan_broodlord.jpg'
				displayText: 'Brood Lord (Kerrigan)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
			TorrasqueKerrigan:
				icon: 'coop_kerrigan_ultralisk.jpg'
				displayText: 'Ultralisk / Torrasque'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.burrow']
					BurrowCharge:
						icon: 'coop_stukov_burrowcharge.png'
						hotkeyCode: 'BurrowChargeCampaign/Ultralisk'
						displayText: 'Burrow Charge'
			OmegaNetwork:
				icon: 'OmegaNetwork.png'
				displayText: 'Omega Network'
				commands:
					inherit: ['unit.load', 'unit.cancel']
					SummonOmegaWorm:
						icon: 'NydusWorm.jpeg'
						hotkeyCode: 'SummonNydusWorm/NydusNetwork'
						displayText: 'Summon Omega Worm'
			EvolutionChamberKerrigan:
				icon: 'evolutionchamber.jpg'
				displayText: 'Evolution Chamber (Kerrigan)'
				commands:
					inherit: ['unit.cancel']
					MeleeAttacks:
						icon: 'ZergMeleeAttacks1.gif'
						hotkeyCode: 'zergmeleeweapons1/EvolutionChamber'
						displayText: 'Melee Attacks'
					MissileAttacks:
						icon: 'ZergMissileAttacks1.gif'
						hotkeyCode: 'zergmissileweapons1/EvolutionChamber'
						displayText: 'Missile Attacks'
					GroundCarapace:
						icon: 'ZergGroundCarapace1.gif'
						hotkeyCode: 'zerggroundarmor1/EvolutionChamber'
						displayText: 'Ground Carapace'
					HeroicFortitude:
						icon: 'ZergGroundCarapace1.gif'
						hotkeyCode: 'EvolveKerriganHeroicFortitude/EvolutionChamber'
						displayText: 'Heroic Fortitude'
					ChainReaction:
						icon: 'PsiStorm.png'
						hotkeyCode: 'EvolveK5ChainLightning/EvolutionChamber'
						displayText: 'Chain Reaction'
					AbilityEfficiency:
						icon: 'ChronoBoost.png'
						hotkeyCode: 'EvolveK5Cooldowns/EvolutionChamber'
						displayText: 'Ability Efficiency'
		coop_zagara:
			ZagaraCoop:
				icon: 'zagara.jpg'
				displayText: 'Zagara'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.burrow']
					BanelingBarrage:
						icon: 'ZagaraBanelingBarrage.png'
						hotkeyCode: 'ZagaraVoidCoopBanelingBarrage/ZagaraVoidCoop'
						displayText: 'Baneling Barrage'
					SpawnHunterKillers:
						icon: 'coop_zagara_zergling.jpg'
						hotkeyCode: 'ZagaraVoidCoopSpawnHunterKillers/ZagaraVoidCoop'
						displayText: 'Spawn Hunter Killers'
					MassFrenzy:
						icon: 'MassFrenzy.png'
						hotkeyCode: 'ZagaraVoidCoopMassFrenzy/ZagaraVoidCoop'
						displayText: 'Mass Frenzy'
					RoachDrop:
						icon: 'roach.jpg'
						hotkeyCode: 'MassRoachDrop/ZagaraVoidCoop'
						displayText: 'Roach Drop'
			SwarmlingZagara:
				icon: 'coop_zagara_zergling.jpg'
				displayText: 'Swarmling (Zagara)'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.burrow']
					Baneling:
						icon: 'coop_zagara_baneling.jpg'
						hotkeyCode: 'Baneling/Zergling'
						displayText: 'Morph to Baneling'
			BanelingZagara:
				icon: 'coop_zagara_baneling.jpg'
				displayText: 'Baneling / Splitterling'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.burrow']
					Explode:
						icon: 'Explode.png'
						hotkeyCode: 'Explode/Baneling'
						displayText: 'Explode'
					EnableBuildingAttack:
						icon: 'EnableBuildingAttack.png'
						hotkeyCode: 'EnableBuildingAttack/Baneling'
						displayText: 'Enable Building Attack'
					DisableBuildingAttack:
						icon: 'DisableBuildingAttack.png'
						hotkeyCode: 'DisableBuildingAttack/Baneling'
						displayText: 'Disable Building Attack'
			AberrationZagara:
				icon: 'coop_zagara_aberration.jpg'
				displayText: 'Aberration (Zagara)'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.burrow']
			ScourgeZagara:
				icon: 'coop_zagara_scourge.jpg'
				displayText: 'Scourge (Zagara)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Detonate:
						icon: 'Explode.png'
						hotkeyCode: 'DetonateScourge/Scourge'
						displayText: 'Detonate'
			CorruptorZagara:
				icon: 'coop_zagara_corruptor.jpg'
				displayText: 'Corruptor (Zagara)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Corruption:
						icon: 'CorruptionAbility.png'
						hotkeyCode: 'CorruptionAbility/ZagaraCorruptor'
						displayText: 'Corruption'
			BileLauncher:
				icon: 'bilelauncher.jpg'
				displayText: 'Bile Launcher'
				commands:
					inherit: ['unit.cancel']
					Bombardment:
						icon: 'CorrosiveBile.jpg'
						hotkeyCode: 'BileLauncherBombardment/BileLauncherZagara'
						displayText: 'Artillery Bombardment'
			ScourgeNest:
				icon: 'scourge.jpg'
				displayText: 'Scourge Nest'
				commands:
					inherit: ['unit.cancel']
					GasCostReduction:
						icon: 'coop_zagara_scourge.jpg'
						hotkeyCode: 'EvolveScourgeGasCostReduction/ScourgeNest'
						displayText: 'Reduced Gas Cost'
					SplashDamage:
						icon: 'Explode.png'
						hotkeyCode: 'EvolveScourgeSplashDamage/ScourgeNest'
						displayText: 'Virulent Spores'
		coop_abathur:
			RoachAbathur:
				icon: 'coop_abathur_roach.jpg'
				displayText: 'Roach (Abathur)'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.burrow']
					Ravager:
						icon: 'coop_abathur_ravager.jpg'
						hotkeyCode: 'Ravager/Roach'
						displayText: 'Morph to Ravager'
					EvolveToBrutalisk:
						icon: 'coop_abathur_brutalisk.jpg'
						hotkeyCode: 'EvolveToBrutalisk/Roach'
						displayText: 'Evolve to Brutalisk'
			RavagerAbathur:
				icon: 'coop_abathur_ravager.jpg'
				displayText: 'Ravager (Abathur)'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.burrow']
					CorrosiveBile:
						icon: 'CorrosiveBile.jpg'
						hotkeyCode: 'RavagerAbathurCorrosiveBile/RavagerAbathur'
						displayText: 'Corrosive Bile'
					EvolveToBrutalisk:
						icon: 'coop_abathur_brutalisk.jpg'
						hotkeyCode: 'EvolveToBrutalisk/RavagerAbathur'
						displayText: 'Evolve to Brutalisk'
			SwarmHostAbathur:
				icon: 'coop_abathur_swarmhost.jpg'
				displayText: 'Swarm Host (Abathur)'
				commands:
					inherit: ['unit.movement', 'unit.burrow']
					SpawnLocusts:
						icon: 'SpawnLocusts.png'
						hotkeyCode: 'LocustLaunch/SwarmHost'
						displayText: 'Spawn Locusts'
					DeepTunnel:
						icon: 'coop_dehaka_deeptunnel.png'
						hotkeyCode: 'AbathurDeepTunnel/SwarmHost'
						displayText: 'Deep Tunnel'
					EvolveToBrutalisk:
						icon: 'coop_abathur_brutalisk.jpg'
						hotkeyCode: 'EvolveToBrutalisk/SwarmHost'
						displayText: 'Evolve to Brutalisk'
			SwarmQueenAbathur:
				icon: 'coop_abathur_swarmqueen.jpg'
				displayText: 'Swarm Queen (Abathur)'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.burrow']
					BuildCreepTumor:
						icon: 'BuildCreepTumor.png'
						hotkeyCode: 'BuildCreepTumor/QueenCoop'
						displayText: 'Creep Tumor'
					Transfusion:
						icon: 'Transfusion.png'
						hotkeyCode: 'Transfusion/QueenCoop'
						displayText: 'Transfusion'
			MutaliskAbathur:
				icon: 'coop_abathur_mutalisk.jpg'
				displayText: 'Mutalisk (Abathur)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					MorphToGuardian:
						icon: 'coop_abathur_guardian.jpg'
						hotkeyCode: 'MorphToGuardian/Mutalisk'
						displayText: 'Morph to Guardian'
					MorphtoDevourer:
						icon: 'coop_abathur_devourer.jpg'
						hotkeyCode: 'MorphtoDevourer/Mutalisk'
						displayText: 'Morph to Devourer'
					EvolveToLeviathan:
						icon: 'coop_abathur_leviathan.jpg'
						hotkeyCode: 'EvolveToLeviathan/Mutalisk'
						displayText: 'Evolve to Leviathan'
			GuardianAbathur:
				icon: 'coop_abathur_guardian.jpg'
				displayText: 'Guardian (Abathur)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					EvolveToLeviathan:
						icon: 'coop_abathur_leviathan.jpg'
						hotkeyCode: 'EvolveToLeviathan/GuardianMP'
						displayText: 'Evolve to Leviathan'
			DevourerAbathur:
				icon: 'coop_abathur_devourer.jpg'
				displayText: 'Devourer (Abathur)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					CorrosiveAcid:
						icon: 'CorrosiveBile.jpg'
						hotkeyCode: 'CorrosiveAcidDevourer/Devourer'
						displayText: 'Corrosive Acid'
					EvolveToLeviathan:
						icon: 'coop_abathur_leviathan.jpg'
						hotkeyCode: 'EvolveToLeviathan/Devourer'
						displayText: 'Evolve to Leviathan'
			ViperAbathur:
				icon: 'coop_abathur_viper.jpg'
				displayText: 'Viper (Abathur)'
				commands:
					inherit: ['unit.movement']
					Abduct:
						icon: 'ViperAbduct.png'
						hotkeyCode: 'FaceEmbrace/Viper'
						displayText: 'Abduct'
					BlindingCloud:
						icon: 'BlindingCloud.png'
						hotkeyCode: 'BlindingCloud/Viper'
						displayText: 'Disabling Cloud'
					ParasiticBomb:
						icon: 'ParasiticBomb.png'
						hotkeyCode: 'ParasiticBomb/Viper'
						displayText: 'Parasitic Bomb'
					Consume:
						icon: 'ViperConsume.png'
						hotkeyCode: 'ViperConsume/Viper'
						displayText: 'Consume'
			BrutaliskAbathur:
				icon: 'coop_abathur_brutalisk.jpg'
				displayText: 'Brutalisk'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					DeepTunnel:
						icon: 'coop_dehaka_deeptunnel.png'
						hotkeyCode: 'BrutaliskDeepTunnel/Brutalisk'
						displayText: 'Deep Tunnel'
					SymbioteCarapace:
						icon: 'coop_abathur_symbiote.jpg'
						hotkeyCode: 'SymbioteCarapace/Brutalisk'
						displayText: 'Symbiote Carapace'
			LeviathanAbathur:
				icon: 'coop_abathur_leviathan.jpg'
				displayText: 'Leviathan (Abathur)'
				commands:
					inherit: ['unit.movement', 'unit.combat']
			ToxicNest:
				icon: 'ToxicNest.png'
				displayText: 'Toxic Nest'
				commands:
					inherit: ['unit.cancel']
					Explode:
						icon: 'ToxicNest.png'
						hotkeyCode: 'ToxicNestExplode/ToxicNest'
						displayText: 'Detonate'
		coop_stukov:
			SISCV:
				icon: 'scv.jpg'
				displayText: 'Infested SCV'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.worker']
					BuildBasic:
						icon: 'Build.png'
						hotkeyCode: 'TerranBuild/SISCV'
						displayText: 'Build Basic'
						if: -> not @buildCard
						on: -> @buildCard = 'basic'
					BuildAdvanced:
						icon: 'BuildAdvanced.png'
						hotkeyCode: 'TerranBuildAdvanced/SISCV'
						displayText: 'Build Advanced'
						if: -> not @buildCard
						on: -> @buildCard = 'advanced'
					Cancel:
						icon: 'Cancel.png'
						hotkeyCode: 'Cancel'
						displayText: 'Cancel'
						if: -> @buildCard
						on: -> @buildCard = null
					SICommandCenter:
						icon: 'commandcenter.jpg'
						hotkeyCode: 'SICommandCenter/SISCV'
						displayText: 'Infested Command Center'
						if: -> @buildCard is 'basic'
					SIRefinery:
						icon: 'Refinary.png'
						hotkeyCode: 'SIRefinery/SISCV'
						displayText: 'Infested Refinery'
						if: -> @buildCard is 'basic'
					SICivilianStructure:
						icon: 'bunker.jpg'
						hotkeyCode: 'SICivilianStructure/SISCV'
						displayText: 'Infested Colonist Compound'
						if: -> @buildCard is 'basic'
					SIBarracks:
						icon: 'barracks.jpg'
						hotkeyCode: 'SIBarracks/SISCV'
						displayText: 'Infested Barracks'
						if: -> @buildCard is 'basic'
					SIEngineeringBay:
						icon: 'engineeringbay.jpg'
						hotkeyCode: 'SIEngineeringBay/SISCV'
						displayText: 'Infested Engineering Bay'
						if: -> @buildCard is 'basic'
					SIInfestedBunker:
						icon: 'coop_stukov_infestedbunker.jpg'
						hotkeyCode: 'SIInfestedBunker/SISCV'
						displayText: 'Infested Bunker'
						if: -> @buildCard is 'basic'
					SIMissileTurret:
						icon: 'missileturret.jpg'
						hotkeyCode: 'SIMissileTurret/SISCV'
						displayText: 'Infested Missile Turret'
						if: -> @buildCard is 'basic'
					SIFactory:
						icon: 'factory.jpg'
						hotkeyCode: 'SIFactory/SISCV'
						displayText: 'Infested Factory'
						if: -> @buildCard is 'advanced'
					SIArmory:
						icon: 'armory.jpg'
						hotkeyCode: 'SIArmory/SISCV'
						displayText: 'Infested Armory'
						if: -> @buildCard is 'advanced'
					SIStarport:
						icon: 'starport.jpg'
						hotkeyCode: 'SIStarport/SISCV'
						displayText: 'Infested Starport'
						if: -> @buildCard is 'advanced'
			InfestedMarine:
				icon: 'coop_stukov_infestedmarine.jpg'
				displayText: 'Infested Marine'
				commands:
					inherit: ['unit.movement', 'unit.combat']
			InfestedCivilian:
				icon: 'coop_stukov_infestedcivilian.jpg'
				displayText: 'Infested Civilian'
				commands:
					inherit: ['unit.movement', 'unit.combat']
			VolatileInfested:
				icon: 'coop_stukov_volatileinfested.jpg'
				displayText: 'Volatile Infested'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Explode:
						icon: 'Explode.png'
						hotkeyCode: 'ExplodeVolatileInfested/SIVolatileInfested'
						displayText: 'Explode'
			InfestedDiamondback:
				icon: 'coop_stukov_infesteddiamondback.jpg'
				displayText: 'Infested Diamondback'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					FungalSnare:
						icon: 'FungalGrowth.png'
						hotkeyCode: 'StukovInfestedDiamondbackSnare/StukovInfestedDiamondBack'
						displayText: 'Fungal Snare'
			InfestedSiegeTank:
				icon: 'coop_stukov_infestedsiegetank.jpg'
				displayText: 'Infested Siege Tank'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					SiegeMode:
						icon: 'SiegeMode.png'
						hotkeyCode: 'StukovInfestedSiegeTankRoot/StukovInfestedSiegeTank'
						displayText: 'Root / Siege'
					TankMode:
						icon: 'Unsiege.png'
						hotkeyCode: 'StukovInfestedSiegeTankUproot/StukovInfestedSiegeTank'
						displayText: 'Uproot'
					DeepTunnel:
						icon: 'coop_dehaka_deeptunnel.png'
						hotkeyCode: 'StukovInfestedSiegeTankDeepTunnel/StukovInfestedSiegeTank'
						displayText: 'Deep Tunnel'
			InfestedLiberator:
				icon: 'coop_stukov_infestedliberator.jpg'
				displayText: 'Infested Liberator'
				commands:
					inherit: ['unit.movement', 'unit.combat']
			InfestedBanshee:
				icon: 'coop_stukov_infestedbanshee.jpg'
				displayText: 'Infested Banshee'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.cloak', 'unit.burrow']
			BroodQueenStukov:
				icon: 'coop_stukov_broodqueen.jpg'
				displayText: 'Brood Queen (Stukov)'
				commands:
					inherit: ['unit.movement']
					FungalGrowth:
						icon: 'FungalGrowth.png'
						hotkeyCode: 'SIQueenFungalGrowth/SIQueen'
						displayText: 'Fungal Growth'
					SpawnBroodlings:
						icon: 'ParasiticBomb.png'
						hotkeyCode: 'QueenMPSpawnBroodlings/SIQueen'
						displayText: 'Spawn Broodlings'
					OcularSymbiote:
						icon: 'Scan.png'
						hotkeyCode: 'QueenClassicParasite/SIQueen'
						displayText: 'Ocular Symbiote'
			Apocalisk:
				icon: 'coop_stukov_apocalisk.jpg'
				displayText: 'Apocalisk'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					BurrowCharge:
						icon: 'coop_stukov_burrowcharge.png'
						hotkeyCode: 'ApocaliskBurrowCharge/StukovApocalisk'
						displayText: 'Burrow Charge'
					ClusterRockets:
						icon: 'coop_stukov_clusterrockets.png'
						hotkeyCode: 'SIClusterRockets/StukovApocalisk'
						displayText: 'Cluster Rockets'
			SICommandCenter:
				icon: 'commandcenter.jpg'
				displayText: 'Infested Command Center'
				commands:
					inherit: ['unit.cancel', 'unit.stukovRoot']
					SISCV:
						icon: 'scv.jpg'
						hotkeyCode: 'SISCV'
						displayText: 'Infested SCV'
					SIOverlord:
						icon: 'overlord.jpg'
						hotkeyCode: 'SIOverlord/SICommandCenter'
						displayText: 'Infested Overlord'
			SICivilianStructure:
				icon: 'bunker.jpg'
				displayText: 'Infested Colonist Compound'
				commands:
					inherit: ['unit.cancel', 'unit.stukovRoot']
					TrainCivilians:
						icon: 'coop_stukov_infestedcivilian.jpg'
						hotkeyCode: 'SIInfestedCivilian/SICivilianStructure'
						displayText: 'Upgrade Compound'
					BroodlingsOnDeath:
						icon: 'zergling.jpg'
						hotkeyCode: 'EvolveStukovInfestedCivilianSpawnBroodlingsOnDeath/SICivilianStructure'
						displayText: 'Broodling Gestation'
					InfestedLeap:
						icon: 'Charge.png'
						hotkeyCode: 'EvolveStukovInfestedInfestedCivilianLeap/SICivilianStructure'
						displayText: 'Infested Leap'
			SIBarracks:
				icon: 'barracks.jpg'
				displayText: 'Infested Barracks'
				commands:
					inherit: ['unit.cancel', 'unit.stukovRoot']
					SIInfestedMarine:
						icon: 'coop_stukov_infestedmarine.jpg'
						hotkeyCode: 'SIInfestedMarine/SIBarracks'
						displayText: 'Infested Marine'
					PlaceHordeRally:
						icon: 'Rally.jpg'
						hotkeyCode: 'SIStukovPlaceHordeRally/SIBarracks'
						displayText: 'Place Psi Emitter'
					TechLab:
						icon: 'techlab.jpg'
						hotkeyCode: 'SITechLabBarracks/SIBarracks'
						displayText: 'Tech Lab'
			SIInfestedBunker:
				icon: 'coop_stukov_infestedbunker.jpg'
				displayText: 'Infested Bunker'
				commands:
					inherit: ['unit.combat', 'unit.cancel', 'unit.load']
					Uproot:
						icon: 'Uproot.png'
						hotkeyCode: 'SIInfestedBunkerUproot/SIInfestedBunker'
						displayText: 'Uproot'
					Root:
						icon: 'Root.png'
						hotkeyCode: 'SIInfestedBunkerRoot/SIInfestedBunkerUprooted'
						displayText: 'Root'
			SIFactory:
				icon: 'factory.jpg'
				displayText: 'Infested Factory'
				commands:
					inherit: ['unit.cancel', 'unit.stukovRoot']
					SIDiamondBack:
						icon: 'coop_stukov_infesteddiamondback.jpg'
						hotkeyCode: 'SIDiamondBack/SIFactory'
						displayText: 'Infested Diamondback'
					SISiegeTank:
						icon: 'coop_stukov_infestedsiegetank.jpg'
						hotkeyCode: 'SISiegeTank/SIFactory'
						displayText: 'Infested Siege Tank'
					TechLab:
						icon: 'techlab.jpg'
						hotkeyCode: 'SITechLabFactory/SIFactory'
						displayText: 'Tech Lab'
			SIStarport:
				icon: 'starport.jpg'
				displayText: 'Infested Starport'
				commands:
					inherit: ['unit.cancel', 'unit.stukovRoot']
					SIBanshee:
						icon: 'coop_stukov_infestedbanshee.jpg'
						hotkeyCode: 'SIBanshee/SIStarport'
						displayText: 'Infested Banshee'
					SILiberator:
						icon: 'coop_stukov_infestedliberator.jpg'
						hotkeyCode: 'SILiberator/SIStarport'
						displayText: 'Infested Liberator'
					SIQueen:
						icon: 'coop_stukov_broodqueen.jpg'
						hotkeyCode: 'SIQueen'
						displayText: 'Brood Queen'
					TechLab:
						icon: 'techlab.jpg'
						hotkeyCode: 'SITechLabStarport/SIStarport'
						displayText: 'Tech Lab'
		coop_dehaka:
			DehakaHero:
				icon: 'dehaka.jpg'
				displayText: 'Dehaka'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					Leap:
						icon: 'coop_dehaka_brutalcharge.png'
						hotkeyCode: 'DehakaLeapStomp/DehakaCoop'
						displayText: 'Leap'
					Devour:
						icon: 'ViperConsume.png'
						hotkeyCode: 'DehakaConsume/DehakaCoop'
						displayText: 'Devour'
					IntimidatingRoar:
						icon: 'coop_dehaka_oppressivestench.png'
						hotkeyCode: 'DehakaIntimidatingRoar/DehakaCoop'
						displayText: 'Intimidating Roar'
					ScorchingBreath:
						icon: 'coop_dehaka_incendiaryacid.png'
						hotkeyCode: 'MammothBreath/DehakaCoop'
						displayText: 'Scorching Breath'
					DeepTunnel:
						icon: 'coop_dehaka_deeptunnel.png'
						hotkeyCode: 'DehakaDeepTunnel/DehakaCoop'
						displayText: 'Deep Tunnel'
					Drag:
						icon: 'ViperAbduct.png'
						hotkeyCode: 'Drag/DehakaMirrorImage'
						displayText: 'Drag'
			PrimalDrone:
				icon: 'drone.jpg'
				displayText: 'Primal Drone'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.worker']
					DehakaBuild:
						icon: 'Build.png'
						hotkeyCode: 'DehakaBuild/DehakaDrone'
						displayText: 'Primal Build'
						if: -> not @buildCard
						on: -> @buildCard = 'basic'
					Cancel:
						icon: 'Cancel.png'
						hotkeyCode: 'Cancel'
						displayText: 'Cancel'
						if: -> @buildCard
						on: -> @buildCard = null
					PrimalHive:
						icon: 'hatchery.jpg'
						hotkeyCode: 'DehakaHatchery/DehakaDrone'
						displayText: 'Primal Hive'
						if: -> @buildCard
					PrimalWarden:
						icon: 'barracks.jpg'
						hotkeyCode: 'DehakaBarracks/DehakaDrone'
						displayText: 'Primal Warden'
						if: -> @buildCard
					GlevigsDen:
						icon: 'coop_dehaka_glevig.jpg'
						hotkeyCode: 'DehakaGlevigStructure/DehakaDrone'
						displayText: "Glevig's Den"
						if: -> @buildCard
					MurvarsDen:
						icon: 'coop_dehaka_murvar.jpg'
						hotkeyCode: 'DehakaMurvarStructure/DehakaDrone'
						displayText: "Murvar's Den"
						if: -> @buildCard
					DakrunsDen:
						icon: 'coop_dehaka_dakrun.jpg'
						hotkeyCode: 'DehakaDakrunStructure/DehakaDrone'
						displayText: "Dakrun's Den"
						if: -> @buildCard
					PrimalWurm:
						icon: 'coop_dehaka_greaterprimalwurm.jpg'
						hotkeyCode: 'DehakaNydusDestroyer/DehakaDrone'
						displayText: 'Primal Wurm'
						if: -> @buildCard
			PrimalZergling:
				icon: 'coop_dehaka_primalzergling.jpg'
				displayText: 'Primal Zergling / Ravasaur'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					RavasaurMerge:
						icon: 'coop_dehaka_ravasaur.jpg'
						hotkeyCode: 'DehakaRavasaurMerge/DehakaZerglingLevel2'
						displayText: 'Morph to Ravasaur'
			PrimalRoach:
				icon: 'coop_dehaka_primalroach.jpg'
				displayText: 'Primal Roach / Igniter / Guardian'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					IgniterMerge:
						icon: 'coop_dehaka_primaligniter.jpg'
						hotkeyCode: 'DehakaRoachLevel2Merge/DehakaRoachLevel2'
						displayText: 'Morph to Primal Igniter'
					GuardianMerge:
						icon: 'coop_dehaka_primalguardian.jpg'
						hotkeyCode: 'DehakaRoachGuardianMerge/DehakaRoachLevel2'
						displayText: 'Morph to Primal Guardian'
					ExplosiveCharge:
						icon: 'Explode.png'
						hotkeyCode: 'DehakaGuardianMineCharge/DehakaGuardian'
						displayText: 'Volatile Burst'
			PrimalHydralisk:
				icon: 'coop_dehaka_primalhydralisk.jpg'
				displayText: 'Primal Hydralisk / Impaler / Mutalisk'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					MutaliskMerge:
						icon: 'coop_dehaka_primalmutalisk.jpg'
						hotkeyCode: 'DehakaHydraliskToMutalisk/DehakaHydraliskLevel2'
						displayText: 'Morph to Primal Mutalisk'
					ImpalerMerge:
						icon: 'coop_dehaka_impaler.jpg'
						hotkeyCode: 'DehakaHydraliskImpalerMerge/DehakaHydraliskLevel2'
						displayText: 'Morph to Impaler'
			PrimalSwarmHost:
				icon: 'coop_dehaka_primalhost.jpg'
				displayText: 'Primal Host / Creeper Host'
				commands:
					inherit: ['unit.movement', 'unit.burrow']
					SpawnLocusts:
						icon: 'SpawnLocusts.png'
						hotkeyCode: 'DehakaSpawnLocusts/DehakaSwarmHost'
						displayText: 'Spawn Locusts'
					SpawnCreepers:
						icon: 'coop_dehaka_creeperhost.jpg'
						hotkeyCode: 'DehakaSpawnLocustsBomb/DehakaPrimalSwarmHost'
						displayText: 'Spawn Creepers'
					CreeperHostMerge:
						icon: 'coop_dehaka_creeperhost.jpg'
						hotkeyCode: 'DehakaSwarmHostMerge/DehakaSwarmHost'
						displayText: 'Morph to Creeper Host'
			Tyrannozor:
				icon: 'coop_dehaka_tyrannozor.jpg'
				displayText: 'Primal Ultralisk / Tyrannozor'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					CrashingCharge:
						icon: 'coop_dehaka_brutalcharge.png'
						hotkeyCode: 'DehakaUltraliskCrashingCharge/DehakaUltraliskLevel2'
						displayText: 'Crashing Charge'
					TyrannozorMerge:
						icon: 'coop_dehaka_tyrannozor.jpg'
						hotkeyCode: 'DehakaUltraliskLevel2Merge/DehakaUltraliskLevel2'
						displayText: 'Morph to Tyrannozor'
					SpikeBurst:
						icon: 'Explode.png'
						hotkeyCode: 'DehakaTyrannozorFanOfKnives/DehakaUltraliskLevel3'
						displayText: 'Spike Burst'
			Glevig:
				icon: 'coop_dehaka_glevig.jpg'
				displayText: 'Glevig'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					FireBreath:
						icon: 'coop_dehaka_incendiaryacid.png'
						hotkeyCode: 'GlevigFirebreath/DehakaGlevig'
						displayText: 'Incendiary Breath'
					DeepTunnel:
						icon: 'coop_dehaka_deeptunnel.png'
						hotkeyCode: 'GlevigTunnel/DehakaGlevig'
						displayText: 'Deep Tunnel'
			Murvar:
				icon: 'coop_dehaka_murvar.jpg'
				displayText: 'Murvar'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					SpawnCreepers:
						icon: 'coop_dehaka_creeperhost.jpg'
						hotkeyCode: 'CoopMurvarSpawnCreepers/DehakaMurvar'
						displayText: 'Spawn Creepers'
					LocustSwarm:
						icon: 'coop_dehaka_spawnswarm.png'
						hotkeyCode: 'MurvarPukeCoop/DehakaMurvar'
						displayText: 'Acidic Bile'
			Dakrun:
				icon: 'coop_dehaka_dakrun.jpg'
				displayText: 'Dakrun'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					CrashingCharge:
						icon: 'coop_dehaka_brutalcharge.png'
						hotkeyCode: 'DakrunCrashingCharge/DehakaDakrun'
						displayText: 'Brutal Charge'
			PrimalHive:
				icon: 'hatchery.jpg'
				displayText: 'Primal Hive'
				commands:
					inherit: ['unit.cancel']
					Drone:
						icon: 'drone.jpg'
						hotkeyCode: 'DehakaDrone/DehakaHatchery'
						displayText: 'Primal Drone'
					Extractor:
						icon: 'Extractor.png'
						hotkeyCode: 'BuildDehakaExtractor/DehakaHatchery'
						displayText: 'Primal Extractor'
					Weapons:
						icon: 'ZergMeleeAttacks1.gif'
						hotkeyCode: 'DehakaLearnPrimalWeaponsLevel1/DehakaHatchery'
						displayText: 'Primal Attacks'
					Armor:
						icon: 'ZergGroundCarapace1.gif'
						hotkeyCode: 'DehakaLearnPrimalArmorLevel1/DehakaHatchery'
						displayText: 'Primal Carapace'
					Uproot:
						icon: 'Uproot.png'
						hotkeyCode: 'PrimalBuildingUproot/DehakaHatchery'
						displayText: 'Uproot'
					Root:
						icon: 'Root.png'
						hotkeyCode: 'PrimalBuildingRoot/DehakaHatcheryUprooted'
						displayText: 'Root'
			PrimalWarden:
				icon: 'barracks.jpg'
				displayText: 'Primal Warden'
				commands:
					inherit: ['unit.cancel', 'unit.rally']
					Zergling:
						icon: 'coop_dehaka_primalzergling.jpg'
						hotkeyCode: 'DehakaZergling/DehakaBarracks'
						displayText: 'Primal Zergling'
					Roach:
						icon: 'coop_dehaka_primalroach.jpg'
						hotkeyCode: 'DehakaRoach/DehakaBarracks'
						displayText: 'Primal Roach'
					Hydralisk:
						icon: 'coop_dehaka_primalhydralisk.jpg'
						hotkeyCode: 'DehakaHydralisk/DehakaBarracks'
						displayText: 'Primal Hydralisk'
					SwarmHost:
						icon: 'coop_dehaka_primalhost.jpg'
						hotkeyCode: 'DehakaSwarmHost/DehakaBarracks'
						displayText: 'Primal Host'
					Ultralisk:
						icon: 'coop_dehaka_primalultralisk.jpg'
						hotkeyCode: 'DehakaUltralisk/DehakaBarracks'
						displayText: 'Primal Ultralisk'
					Uproot:
						icon: 'Uproot.png'
						hotkeyCode: 'PrimalBuildingUproot/DehakaBarracks'
						displayText: 'Uproot'
					Root:
						icon: 'Root.png'
						hotkeyCode: 'PrimalBuildingRoot/DehakaBarracksUprooted'
						displayText: 'Root'
			PrimalWurm:
				icon: 'coop_dehaka_greaterprimalwurm.jpg'
				displayText: 'Primal Wurm'
				commands:
					inherit: ['unit.combat', 'unit.cancel']
					BileStream:
						icon: 'coop_dehaka_greaterbilestream.png'
						hotkeyCode: 'NydusDestroyerBeam/DehakaNydusDestroyer'
						displayText: 'Bile Stream'
					DeepTunnel:
						icon: 'coop_dehaka_greaterdeeptunnel.png'
						hotkeyCode: 'NydusDestroyerDeepTunnel/DehakaNydusDestroyer'
						displayText: 'Deep Tunnel'
		coop_stetmann:
			Gary:
				icon: 'gary_stetmann.jpg'
				displayText: 'Gary / Super Gary'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					EGorb:
						icon: 'PsiStorm.png'
						hotkeyCode: 'GaryStetmannOrb/SuperGaryStetmann'
						displayText: 'E-Gorb'
					Recall:
						icon: 'MassRecall.png'
						hotkeyCode: 'GaryStetmannRecall/SuperGaryStetmann'
						displayText: 'Stetellite Recall'
					Overcharge:
						icon: 'coop_stetmann_fastconfig.png'
						hotkeyCode: 'PowerTowerOverchargeStetmannSpeed/SuperGaryStetmann'
						displayText: 'The Best Oil / Overcharge'
					GaryZone:
						icon: 'coop_stetmann_deploystetellite.png'
						hotkeyCode: 'PowerFieldSuperGaryStetmannSpeed/SuperGaryStetmann'
						displayText: 'Gary Zone'
					SuperGary:
						icon: 'super_gary_stetmann.jpg'
						hotkeyCode: 'MorphToSuperGaryStetmann/GaryStetmann'
						displayText: 'Transform to Super Gary'
			Stetellite:
				icon: 'stetellite.jpg'
				displayText: 'Stetellite'
				commands:
					inherit: ['unit.cancel']
					Overload:
						icon: 'coop_stetmann_fastconfig.png'
						hotkeyCode: 'FASTOverloadStetmann/PowerTowerStetmann'
						displayText: 'Stetellite Overcharge'
			MechaLarva:
				icon: 'larva.jpg'
				displayText: 'Mecha Larva'
				commands:
					inherit: ['unit.cancelCocoon']
					Drone:
						icon: 'drone.jpg'
						hotkeyCode: 'DroneStetmann/LarvaStetmann'
						displayText: 'Mecha Drone'
					Overlord:
						icon: 'overlord.jpg'
						hotkeyCode: 'OverlordStetmann/LarvaStetmann'
						displayText: 'Mecha Overlord'
					Zergling:
						icon: 'coop_stetmann_mechazergling.jpg'
						hotkeyCode: 'ZerglingStetmann/LarvaStetmann'
						displayText: 'Mecha Zergling'
					Hydralisk:
						icon: 'coop_stetmann_mechahydralisk.jpg'
						hotkeyCode: 'Hydralisk/Larva'
						displayText: 'Mecha Hydralisk'
					Infestor:
						icon: 'coop_stetmann_mechainfestor.jpg'
						hotkeyCode: 'InfestorStetmann/LarvaStetmann'
						displayText: 'Mecha Infestor'
					Corruptor:
						icon: 'coop_stetmann_mechacorruptor.jpg'
						hotkeyCode: 'CorruptorStetmann/LarvaStetmann'
						displayText: 'Mecha Corruptor'
					Ultralisk:
						icon: 'coop_stetmann_mechaultralisk.jpg'
						hotkeyCode: 'UltraliskStetmann/LarvaStetmann'
						displayText: 'Mecha Ultralisk'
			MechaZergling:
				icon: 'coop_stetmann_mechazergling.jpg'
				displayText: 'Mecha Zergling'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.burrow']
					MorphToBaneling:
						icon: 'coop_stetmann_mechabaneling.jpg'
						hotkeyCode: 'BanelingStetmann/ZerglingStetmann'
						displayText: 'Morph to Mecha Baneling'
			MechaBaneling:
				icon: 'coop_stetmann_mechabaneling.jpg'
				displayText: 'Mecha Baneling'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.burrow']
					Explode:
						icon: 'Explode.png'
						hotkeyCode: 'ExplodeStetmann/BanelingStetmann'
						displayText: 'Explode'
			MechaHydralisk:
				icon: 'coop_stetmann_mechahydralisk.jpg'
				displayText: 'Mecha Hydralisk'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.burrow']
					MechaLurker:
						icon: 'coop_stetmann_mechalurker.jpg'
						hotkeyCode: 'LurkerStetmann/HydraliskStetmann'
						displayText: 'Morph to Mecha Lurker'
					MissileBarrage:
						icon: 'AntiArmorMissile.png'
						hotkeyCode: 'HydraliskStetmannMissilePowerOn'
						displayText: 'Egons-Missiles'
			MechaLurker:
				icon: 'coop_stetmann_mechalurker.jpg'
				displayText: 'Mecha Lurker'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					BurrowDown:
						icon: 'Burrow.gif'
						hotkeyCode: 'LurkerBurrowDown'
						displayText: 'Burrow'
					BurrowUp:
						icon: 'Unburrow.gif'
						hotkeyCode: 'LurkerStetmannBurrowUp'
						displayText: 'Unburrow'
					ChannelingSpines:
						icon: 'SeismicSpines.jpg'
						hotkeyCode: 'LurkerStetmannChannelingSpines/LurkerStetmannBurrowed'
						displayText: 'Focused Strike'
					TunnelingBurst:
						icon: 'coop_stukov_burrowcharge.png'
						hotkeyCode: 'LurkerStetmannTunnelingBurst/LurkerStetmannBurrowed'
						displayText: 'Tunneling Jaws'
			MechaInfestor:
				icon: 'coop_stetmann_mechainfestor.jpg'
				displayText: 'Mecha Infestor'
				commands:
					inherit: ['unit.movement', 'unit.burrow']
					RoachAway:
						icon: 'roach.jpg'
						hotkeyCode: 'InfestorStetmannEggLaunch/InfestorStetmann'
						displayText: 'Roach Away!'
					Recharge:
						icon: 'coop_stetmann_energyconfig.png'
						hotkeyCode: 'InfestorStetmannInfestBuilding/InfestorStetmann'
						displayText: 'UMP-47'
					HealingTentacle:
						icon: 'coop_stetmann_healthconfig.png'
						hotkeyCode: 'InfestorStetmannHealingTentacle/InfestorStetmann'
						displayText: 'Deconstructive Tentacles'
			MechaCorruptor:
				icon: 'coop_stetmann_mechacorruptor.jpg'
				displayText: 'Mecha Corruptor'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					MissilePods:
						icon: 'AntiArmorMissile.png'
						hotkeyCode: 'CorruptorStetmannMissilePods/CorruptorStetmann'
						displayText: 'Cluster Busters'
					CausticSpray:
						icon: 'CorruptionAbility.png'
						hotkeyCode: 'CausticSprayStetmann/CorruptorStetmann'
						displayText: 'Caustic Spray'
					MechaBattlecarrierLord:
						icon: 'coop_stetmann_mechabattlecarrierlord.jpg'
						hotkeyCode: 'BroodLordStetmann/CorruptorStetmann'
						displayText: 'Morph to Battlecarrier Lord'
			MechaBattlecarrierLord:
				icon: 'coop_stetmann_mechabattlecarrierlord.jpg'
				displayText: 'Mecha Battlecarrier Lord'
				commands:
					inherit: ['unit.movement', 'unit.combat']
					YamatoCannon:
						icon: 'YamatoGun.png'
						hotkeyCode: 'BroodLordStetmannYamatoCannon'
						displayText: 'Yamato Cannon'
					MechaBroodlings:
						icon: 'TrainInterceptors.gif'
						hotkeyCode: 'BroodLordStetmannBroodlings/BroodLordStetmann'
						displayText: 'Mecha Locusts / Broodlings'
					MechaBombers:
						icon: 'coop_stetmann_mechabaneling.jpg'
						hotkeyCode: 'BroodLordStetmannBombers/BroodLordStetmann'
						displayText: 'Launch Baneling Bombers'
			MechaUltralisk:
				icon: 'coop_stetmann_mechaultralisk.jpg'
				displayText: 'Mecha Ultralisk'
				commands:
					inherit: ['unit.movement', 'unit.combat', 'unit.burrow']
					BurrowCharge:
						icon: 'coop_stukov_burrowcharge.png'
						hotkeyCode: 'UltraliskStetmannBurrowCharge/UltraliskStetmann'
						displayText: 'Mecha Charge'
					LifeLeech:
						icon: 'coop_stetmann_healthconfig.png'
						hotkeyCode: 'UltraliskStetmannMechanicalLifeLeech/UltraliskStetmann'
						displayText: 'Mechanical Life Leech'
			MechaSpire:
				icon: 'spire.jpg'
				displayText: 'Mecha Spire / Greater Spire'
				commands:
					inherit: ['unit.cancel']
					FlyerAttack:
						icon: 'FlyerAttack1.gif'
						hotkeyCode: 'ZergFlyerAttackStetmann1'
						displayText: 'Flyer Attacks'
					FlyerCarapace:
						icon: 'FlyerCarapace1.gif'
						hotkeyCode: 'ZergFlyerArmorStetmann1'
						displayText: 'Flyer Carapace'
					GreaterSpire:
						icon: 'greaterspire.jpg'
						hotkeyCode: 'GreaterSpireStetmann/SpireStetmann'
						displayText: 'Morph to Greater Spire'
					YamatoUpgrade:
						icon: 'YamatoCannon.png'
						hotkeyCode: 'BroodLordStetmannYamato/SpireStetmann'
						displayText: 'Research Yamato Cannon'
					BombersUpgrade:
						icon: 'coop_stetmann_mechabaneling.jpg'
						hotkeyCode: 'BroodLordStetmannBombersLearn/SpireStetmann'
						displayText: 'Research Baneling Bombers'
					CorruptorRespawn:
						icon: 'coop_stetmann_mechacorruptor.jpg'
						hotkeyCode: 'CorruptorStetmannRespawn/SpireStetmann'
						displayText: 'Deconstructive Reconstruction'
