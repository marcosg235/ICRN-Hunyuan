; HEADER_BLOCK_START
; BambuStudio 02.04.00.70
; model printing time: 9m 54s; total estimated time: 17m 50s
; total layer number: 50
; total filament length [mm] : 1530.43
; total filament volume [cm^3] : 3681.12
; total filament weight [g] : 4.64
; filament_density: 1.26
; filament_diameter: 1.75
; max_z_height: 10.00
; filament: 1
; HEADER_BLOCK_END

; CONFIG_BLOCK_START
; accel_to_decel_enable = 0
; accel_to_decel_factor = 50%
; activate_air_filtration = 0
; additional_cooling_fan_speed = 70
; apply_scarf_seam_on_circles = 1
; apply_top_surface_compensation = 0
; auto_disable_filter_on_overheat = 0
; auxiliary_fan = 1
; avoid_crossing_wall_includes_support = 0
; bed_custom_model = 
; bed_custom_texture = 
; bed_exclude_area = 
; bed_temperature_formula = by_first_filament
; before_layer_change_gcode = 
; best_object_pos = 0.5,0.5
; bottom_color_penetration_layers = 3
; bottom_shell_layers = 3
; bottom_shell_thickness = 0
; bottom_surface_pattern = monotonic
; bridge_angle = 0
; bridge_flow = 1
; bridge_no_support = 0
; bridge_speed = 50
; brim_object_gap = 0.1
; brim_type = auto_brim
; brim_width = 5
; chamber_temperatures = 0
; change_filament_gcode = ;======== P2S filament_change gcode ==========\n;===== 2025/11/10 =====\n\nM620 S[next_extruder]A\nM204 S9000\n{if toolchange_count > 1 && (z_hop_types[current_extruder] == 0 || z_hop_types[current_extruder] == 3)}\nG17\nG2 Z{z_after_toolchange + 0.4} I0.86 J0.86 P1 F10000 ; spiral lift a little from second lift\n{endif}\n\n;nozzle_change_gcode\n\nG1 Z{max_layer_z + 3.0} F1200\n\nM400\nM106 P1 S0\n\n{if toolchange_count == 2}\n; get travel path for change filament\n;M620.1 X[travel_point_1_x] Y[travel_point_1_y] F21000 P0\n;M620.1 X[travel_point_2_x] Y[travel_point_2_y] F21000 P1\n;M620.1 X[travel_point_3_x] Y[travel_point_3_y] F21000 P2\n{endif}\n\n{if ((filament_type[current_extruder] == "PLA") || (filament_type[current_extruder] == "PLA-CF") || (filament_type[current_extruder] == "PETG")) && (nozzle_diameter[current_extruder] == 0.2)}\nM620.10 A0 F74.8347 L[flush_length] H{nozzle_diameter[current_extruder]} T{flush_temperatures[current_extruder]} P[old_filament_temp] S1\n{else}\nM620.10 A0 F{flush_volumetric_speeds[current_extruder]/2.4053*60} L[flush_length] H{nozzle_diameter[current_extruder]} T{flush_temperatures[current_extruder]} P[old_filament_temp] S1\n{endif}\n\n{if ((filament_type[next_extruder] == "PLA") || (filament_type[next_extruder] == "PLA-CF") || (filament_type[next_extruder] == "PETG")) && (nozzle_diameter[next_extruder] == 0.2)}\nM620.10 A1 F74.8347 L[flush_length] H{nozzle_diameter[next_extruder]} T{flush_temperatures[next_extruder]} P[new_filament_temp] S1\n{else}\nM620.10 A1 F{flush_volumetric_speeds[next_extruder]/2.4053*60} L[flush_length] H{nozzle_diameter[next_extruder]} T{flush_temperatures[next_extruder]} P[new_filament_temp] S1\n{endif}\n\n{if long_retraction_when_cut}\nM620.11 P1 L0 I[current_extruder] E-{retraction_distance_when_cut} F{max((flush_volumetric_speeds[current_extruder]/2.4053*60), 200)}\n{else}\nM620.11 P0 L0 I[current_extruder] E0\n{endif}\n\nM620.11 K0 I[current_extruder] R0\n\n  \nT[next_extruder]\n\n;deretract\n{if filament_type[next_extruder] == "TPU"}\n{else}\n{if filament_type[next_extruder] == "PA"}\n;VG1 E1 F{max(new_filament_e_feedrate, 200)}\n;VG1 E1 F{max(new_filament_e_feedrate/2, 100)}\n{else}\n;VG1 E4 F{max(new_filament_e_feedrate, 200)}\n;VG1 E4 F{max(new_filament_e_feedrate/2, 100)}\n{endif}\n{endif}\n\n; VFLUSH_START\n{if flush_length>41.5}\n;VG1 E41.5 F{min(old_filament_e_feedrate,new_filament_e_feedrate)}\n;VG1 E{flush_length-41.5} F{new_filament_e_feedrate}\n{else}\n;VG1 E{flush_length} F{min(old_filament_e_feedrate,new_filament_e_feedrate)}\n{endif}\nSYNC T{ceil(flush_length / 80) * 5}\n; VFLUSH_END\n\nM1002 set_filament_type:{filament_type[next_extruder]}\n\nM400\nM83\n{if next_extruder < 255}\nM620.10 R{retract_length_toolchange[filament_map[next_extruder]-1]}\nM628 S0\n;VM109 S[new_filament_temp]\n\nM629\nM400\nM983.3 F{filament_max_volumetric_speed[next_extruder]/2.4} A0.4 R{retract_length_toolchange[filament_map[next_extruder]-1]}\nM400\n\nG1 Z{max_layer_z + 3.0} F3000\n{if layer_z <= (initial_layer_print_height + 0.001)}\nM204 S[initial_layer_acceleration]\n{else}\nM204 S[travel_acceleration]\n{endif}\n\n{else}\nG1 X[x_after_toolchange] Y[y_after_toolchange] Z[z_after_toolchange] F12000\n{endif}\n\nM621 S[next_extruder]A\n\n{if (filament_type[next_extruder] == "PLA") ||  (filament_type[next_extruder] == "PETG")\n ||  (filament_type[next_extruder] == "PLA-CF")  ||  (filament_type[next_extruder] == "PETG-CF")}\nM1015.4 S1 K1 H[nozzle_diameter] ;enable E air printing detect\n{else}\nM1015.4 S0 K0 H[nozzle_diameter] ;disable E air printing detect\n{endif}\n\nM620.6 I[next_extruder] W1 ;enable ams air printing detect\n\nG1 Y256 F18000\n\n{if (overall_chamber_temperature < 40)}\n{if (layer_num + 1 < close_fan_the_first_x_layers[next_extruder] + 1)}\n    {if (min_vitrification_temperature <= 50)}\n        M106 P2 S{first_x_layer_fan_speed[next_extruder]*255.0/100.0 };set first x_layer aux fan\n        M106 P10 S{first_x_layer_fan_speed[next_extruder]*255.0/100.0 };set first x_layer left aux fan \n    {endif}\n{else}\n    {if (min_vitrification_temperature <= 50)}\n        {if (nozzle_diameter == 0.2)}\n            M142 P1 R30 S40 U{max_additional_fan/100.0} V1.0 O45; set PLA/TPU ND0.2 chamber autocooling\n        {else}\n            M142 P1 R30 S40 U{max_additional_fan/100.0} V1.0 O45; set PLA/TPU ND0.4 chamber autocooling\n        {endif}\n    {endif}\n        M106 P10 S{additional_cooling_fan_speed[next_extruder]*255.0/100.0};set left aux fan \n{endif}\n{endif}\n;not set fan changing filament
; circle_compensation_manual_offset = 0
; circle_compensation_speed = 200
; close_fan_the_first_x_layers = 1
; complete_print_exhaust_fan_speed = 70
; cool_plate_temp = 35
; cool_plate_temp_initial_layer = 35
; cooling_filter_enabled = 0
; counter_coef_1 = 0
; counter_coef_2 = 0.008
; counter_coef_3 = -0.041
; counter_limit_max = 0.033
; counter_limit_min = -0.035
; curr_bed_type = Textured PEI Plate
; default_acceleration = 10000
; default_filament_colour = ""
; default_filament_profile = "Bambu PLA Basic @BBL P2S"
; default_jerk = 0
; default_nozzle_volume_type = Standard
; default_print_profile = 0.20mm Standard @BBL P2S
; deretraction_speed = 30
; detect_floating_vertical_shell = 1
; detect_narrow_internal_solid_infill = 1
; detect_overhang_wall = 1
; detect_thin_wall = 0
; diameter_limit = 50
; draft_shield = disabled
; during_print_exhaust_fan_speed = 70
; elefant_foot_compensation = 0.15
; embedding_wall_into_infill = 0
; enable_arc_fitting = 1
; enable_circle_compensation = 0
; enable_height_slowdown = 0
; enable_long_retraction_when_cut = 2
; enable_overhang_bridge_fan = 1
; enable_overhang_speed = 1
; enable_pre_heating = 0
; enable_pressure_advance = 0
; enable_prime_tower = 0
; enable_support = 0
; enable_wrapping_detection = 0
; enforce_support_layers = 0
; eng_plate_temp = 55
; eng_plate_temp_initial_layer = 55
; ensure_vertical_shell_thickness = enabled
; exclude_object = 1
; extruder_ams_count = 1#0|4#0;1#0|4#0
; extruder_clearance_dist_to_rod = 36.5
; extruder_clearance_height_to_lid = 141.5
; extruder_clearance_height_to_rod = 32.5
; extruder_clearance_max_radius = 72
; extruder_colour = #018001
; extruder_max_nozzle_count = 1
; extruder_nozzle_stats = Standard#1
; extruder_offset = 0x0
; extruder_printable_area = 
; extruder_type = Direct Drive
; extruder_variant_list = "Direct Drive Standard,Direct Drive High Flow"
; fan_cooling_layer_time = 100
; fan_direction = right
; fan_max_speed = 100
; fan_min_speed = 100
; filament_adaptive_volumetric_speed = 0
; filament_adhesiveness_category = 100
; filament_change_length = 5
; filament_change_length_nc = 10
; filament_colour = #00AE42
; filament_colour_type = 1
; filament_cooling_before_tower = 0
; filament_cost = 24.99
; filament_density = 1.26
; filament_diameter = 1.75
; filament_end_gcode = "; filament end gcode \n\n"
; filament_extruder_variant = "Direct Drive Standard"
; filament_flow_ratio = 0.98
; filament_flush_temp = 0
; filament_flush_volumetric_speed = 0
; filament_ids = GFA00
; filament_is_support = 0
; filament_map = 1
; filament_map_2 = 0
; filament_map_mode = Auto For Flush
; filament_max_volumetric_speed = 21
; filament_minimal_purge_on_wipe_tower = 15
; filament_multi_colour = #00AE42
; filament_notes = 
; filament_nozzle_map = 0
; filament_pre_cooling_temperature = 0
; filament_pre_cooling_temperature_nc = 0
; filament_prime_volume = 30
; filament_prime_volume_nc = 60
; filament_printable = 3
; filament_ramming_travel_time = 0
; filament_ramming_travel_time_nc = 0
; filament_ramming_volumetric_speed = -1
; filament_ramming_volumetric_speed_nc = -1
; filament_retract_length_nc = 14
; filament_retraction_distances_when_cut = 10
; filament_scarf_gap = 0%
; filament_scarf_height = 10%
; filament_scarf_length = 10
; filament_scarf_seam_type = none
; filament_self_index = 1,1
; filament_settings_id = "Bambu PLA Basic @BBL P2S"
; filament_shrink = 100%
; filament_soluble = 0
; filament_start_gcode = "; filament start gcode\n"
; filament_type = PLA
; filament_velocity_adaptation_factor = 1
; filament_vendor = "Bambu Lab"
; filament_volume_map = 0
; filename_format = {input_filename_base}_{filament_type[0]}_{print_time}.gcode
; fill_multiline = 1
; filter_out_gap_fill = 0
; first_layer_print_sequence = 0
; first_x_layer_fan_speed = 40
; flush_into_infill = 0
; flush_into_objects = 0
; flush_into_support = 1
; flush_multiplier = 1
; flush_volumes_matrix = 0
; flush_volumes_vector = 140,140
; full_fan_speed_layer = 0
; fuzzy_skin = none
; fuzzy_skin_point_distance = 0.8
; fuzzy_skin_thickness = 0.3
; gap_infill_speed = 250
; gcode_add_line_number = 0
; gcode_flavor = marlin
; grab_length = 0
; group_algo_with_time = 0
; has_scarf_joint_seam = 0
; head_wrap_detect_zone = 
; hole_coef_1 = 0
; hole_coef_2 = -0.008
; hole_coef_3 = 0.23415
; hole_limit_max = 0.22
; hole_limit_min = 0.088
; host_type = octoprint
; hot_plate_temp = 55
; hot_plate_temp_initial_layer = 55
; hotend_cooling_rate = 2
; hotend_heating_rate = 2
; impact_strength_z = 13.8
; independent_support_layer_height = 1
; infill_combination = 0
; infill_direction = 45
; infill_instead_top_bottom_surfaces = 0
; infill_jerk = 9
; infill_lock_depth = 1
; infill_rotate_step = 0
; infill_shift_step = 0.4
; infill_wall_overlap = 15%
; initial_layer_acceleration = 500
; initial_layer_flow_ratio = 1
; initial_layer_infill_speed = 105
; initial_layer_jerk = 9
; initial_layer_line_width = 0.5
; initial_layer_print_height = 0.2
; initial_layer_speed = 50
; initial_layer_travel_acceleration = 6000
; inner_wall_acceleration = 0
; inner_wall_jerk = 9
; inner_wall_line_width = 0.45
; inner_wall_speed = 300
; interface_shells = 0
; interlocking_beam = 0
; interlocking_beam_layer_count = 2
; interlocking_beam_width = 0.8
; interlocking_boundary_avoidance = 2
; interlocking_depth = 2
; interlocking_orientation = 22.5
; internal_bridge_support_thickness = 0.8
; internal_solid_infill_line_width = 0.42
; internal_solid_infill_pattern = zig-zag
; internal_solid_infill_speed = 250
; ironing_direction = 45
; ironing_flow = 10%
; ironing_inset = 0.21
; ironing_pattern = zig-zag
; ironing_spacing = 0.15
; ironing_speed = 30
; ironing_type = no ironing
; is_infill_first = 0
; layer_change_gcode = ;======== P2S layer_change gcode ==========\n;===== 2025/11/04 ====\n\n{if (layer_num + 1 == 1)}\n{if (overall_chamber_temperature >= 40)}\n    ;not reset filter fan in first layer\n    ;not reset fan\n{else}\n{if (min_vitrification_temperature > 50)}\n    ;not reset filter fan in first layer\n    ;not reset fan\n{endif}        \n{endif}\n{endif}\n\n{if (layer_num + 1 == close_fan_the_first_x_layers[current_extruder]+1)}\n{if (overall_chamber_temperature < 40)}\n    ;updata chamber autocooling in Xth layer\n    {if (min_vitrification_temperature <= 50)}\n        {if (nozzle_diameter == 0.2)}\n            M142 P1 R30 S40 U{max_additional_fan/100.0} V1.0 O45; set PLA/TPU ND0.2 chamber autocooling\n        {else}\n            M142 P1 R30 S40 U{max_additional_fan/100.0} V1.0 O45; set PLA/TPU ND0.4 chamber autocooling\n        {endif}\n    {else}\n            ;not reset filter fan in Xth layer\n    {endif}\n    M106 P10 S{additional_cooling_fan_speed[current_extruder]*255.0/100.0}; set left aux fan \n{else}\n        ;not reset filter fan in Xth layer\n{endif}\n;not reset fan\n{endif}\n\n\n; update layer progress\nM73 L{layer_num+1}\nM991 S0 P{layer_num} ;notify layer change\n\n
; layer_height = 0.2
; line_width = 0.42
; locked_skeleton_infill_pattern = zigzag
; locked_skin_infill_pattern = crosszag
; long_retractions_when_cut = 0
; long_retractions_when_ec = 0
; machine_end_gcode = ;======== P2S end gcode ==========\n;===== 2025/11/12 =====\nM400 ; wait for buffer to clear\nG92 E0 ; zero the extruder\nG1 E-0.8 F1800 ; retract\nG0 Z{max_layer_z + 0.8} F900\n\n; pull back filament to AMS\nM620 S65535\nT65535\nG150.2\nM621 S65535\n\nG150.3\n\nM400 ; wait all motion done\n\nM1002 judge_flag timelapse_record_flag\nM622 J1\n    M991 S0 P-1 ;end smooth timelapse at safe pos\n    M400 S5 ;wait for last picture to be taken\nM623  ;end of "timelapse_record_flag"\n\nM106 S0 ; turn off fan\nM106 P2 S0 ; turn off remote part cooling fan\nM106 P3 S0 ; turn off chamber cooling fan\nM106 P10 S0 ; turn off left aux fan\n\nM400 ; wait all motion done\nM17 S\nM17 Z0.4 ; lower z motor current to reduce impact if there is something in the bottom\n{if (80.0 - max_layer_z/2) > 0}\n    {if (max_layer_z + 80.0 - max_layer_z/2) < 256}\n        G1 Z{max_layer_z + 80.0 - max_layer_z/2} F600\n        G1 Z{max_layer_z + 78.0 - max_layer_z/2}\n    {else}\n        G1 Z256 F600\n        G1 Z256\n    {endif}\n{else}\n    {if (max_layer_z + 4.0) < 256}\n        G1 Z{max_layer_z + 4.0} F600\n        G1 Z{max_layer_z + 2.0}\n    {else}\n        G1 Z256 F600\n        G1 Z256\n    {endif}\n{endif}\nM400 P100\nM17 R ; restore z current\n\n\nM220 S100  ; Reset feedrate magnitude\nM201.2 K1.0 ; Reset acc magnitude\nM73.2 R1.0 ;Reset left time magnitude\nM1002 set_gcode_claim_speed_level : 0\n\nM1015.3 S0 ;disable clog detect\nM1015.4 S0 K0 ;disable air printing detect\n\n;=====printer finish air purification=========\nM622.1 S0\nM1002 judge_flag print_finish_air_filt_flag\n\nM622 J1\nM1002 gcode_claim_action : 66\nM145 P1\nM106 P2 S255\nM400 S180\nM106 P2 S0\nM623\n\nM622 J2\nM1002 gcode_claim_action : 66\nM145 P0\nM106 P3 S255\nM400 S180\nM106 P3 S0\nM623\n;=====printer finish air purification=========\n\n;=====printer finish  sound=========\nM17\nM400 S1\nM1006 S1\nM1006 A53 B10 L50 C53 D10 M50 E53 F10 N50 \nM1006 A57 B10 L50 C57 D10 M50 E57 F10 N50 \nM1006 A0 B15 L0 C0 D15 M0 E0 F15 N0 \nM1006 A53 B10 L50 C53 D10 M50 E53 F10 N50 \nM1006 A57 B10 L50 C57 D10 M50 E57 F10 N50 \nM1006 A0 B15 L0 C0 D15 M0 E0 F15 N0 \nM1006 A48 B10 L50 C48 D10 M50 E48 F10 N50 \nM1006 A0 B15 L0 C0 D15 M0 E0 F15 N0 \nM1006 A60 B10 L50 C60 D10 M50 E60 F10 N50 \nM1006 W\n;=====printer finish  sound=========\nM400\nM18\n\nM104 S0 ; turn off hotend\nM140 S0 ; turn off bed
; machine_hotend_change_time = 0
; machine_load_filament_time = 26
; machine_max_acceleration_e = 5000,5000
; machine_max_acceleration_extruding = 20000,20000
; machine_max_acceleration_retracting = 5000,5000
; machine_max_acceleration_travel = 10000,10000
; machine_max_acceleration_x = 20000,20000
; machine_max_acceleration_y = 20000,20000
; machine_max_acceleration_z = 500,200
; machine_max_jerk_e = 2.5,2.5
; machine_max_jerk_x = 9,9
; machine_max_jerk_y = 9,9
; machine_max_jerk_z = 3,3
; machine_max_speed_e = 30,30
; machine_max_speed_x = 600,600
; machine_max_speed_y = 600,600
; machine_max_speed_z = 20,20
; machine_min_extruding_rate = 0
; machine_min_travel_rate = 0
; machine_pause_gcode = M400 U1
; machine_prepare_compensation_time = 370
; machine_start_gcode = ;M1002 set_flag extrude_cali_flag=1\n;M1002 set_flag g29_before_print_flag=1\n;M1002 set_flag auto_cali_toolhead_offset_flag=1\n;M1002 set_flag build_plate_detect_flag=1\n\n;======== P2S start gcode==========\n;===== 2025/11/18 =====\n  \n  M140 S[bed_temperature_initial_layer_single] ; heat heatbed first\n  M993 A0 B0 C0 ; nozzle cam detection not allowed.\n  M400\n\n;=====printer start sound ===================\nM17\nM400 S1\nM1006 S1\nM1006 A53 B9 L50 C53 D9 M50 E53 F9 N50 \nM1006 A56 B9 L50 C56 D9 M50 E56 F9 N50 \nM1006 A61 B9 L50 C61 D9 M50 E61 F9 N50 \nM1006 A53 B9 L50 C53 D9 M50 E53 F9 N50 \nM1006 A56 B9 L50 C56 D9 M50 E56 F9 N50 \nM1006 A61 B18 L50 C61 D18 M50 E61 F18 N50 \nM1006 W\n;=====printer start sound ===================\n\n  M620 M ;enable remap\n  G389\n\n;===== avoid end stop =================\n  G91\n  G380 S2 Z22 F1200\n  G380 S2 Z-12 F1200\n  G90\n;===== avoid end stop =================\n\n;===== reset machine status =================\n  M204 S10000\n  M630 S0 P1\n  G90\n  M17 D ; reset motor current to default\n  M960 S5 P1 ; turn on logo lamp\n  G90\n  M220 S100 ;Reset Feedrate\n  M1002 set_gcode_claim_speed_level: 5\n  M221 S100 ;Reset Flowrate\n  M73.2   R1.0 ;Reset left time magnitude\n  G29.1 Z{+0.0} ; clear z-trim value first\n  M983.1 M1\n  M982.2 S1 ; turn on cog noise reduction\n  M983.4 S0\n;===== reset machine status =================\n\n;==== set airduct mode ==== \n;==== if Chamber Cooling is necessary ====\n{if (overall_chamber_temperature >= 40)}\nM145 P1 ; set airduct mode to heating mode for heating\nM106 P2 S255 ; turn on filter fan\n{else}\n{if (min_vitrification_temperature <= 50)}\nM145 P0 ; set airduct mode to cooling mode for cooling\nM106 P2 S255 ; turn on auxiliary fan for cooling\nM106 P3 S127 ; turn on chamber fan for cooling\nM1002 gcode_claim_action : 29\nM191 S0 ; wait for chamber temp\nM106 P2 S102 ; turn on chamber cooling fan\nM106 P10 S0 ; turn off left aux fan\nM142 P6 R30 S40 U0.3 V0.8 ; set PETG exhaust chamber autocooling\n{else}\nM145 P1 ; set airduct mode to heating mode for heating\nM106 P2 S127 ; turn on 50% filter fan\nM142 P6 R30 S40 U0.3 V0.8 ; set PLA/TPU exhaust chamber autocooling\n{endif}\n{endif}\n;==== set airduct mode ==== \n\n;===== start to heat heatbed & hotend==========\n  M1002 gcode_claim_action : 2\n  M1002 set_filament_type:{filament_type[initial_no_support_extruder]}\n  M104 S140 A        \n\n  G29.2 S0 ; avoid invalid abl data\n\n;===== first homing start =====\n  M1002 gcode_claim_action : 13\n  G28 X T300\n  G150.3\n  M972 S24 P0\n  M972 S26 P0 C0\n  M972 S42 P0 T5000\n  G150.1 F8000 ; wipe mouth to avoid filament stick to heatbed\n  G90\n  G1 X128 Y128 F30000\n  G28 Z P0 T400\n  M400\n;===== first homign end =====\n\n;===== detection start =====\n  M1002 gcode_claim_action : 11\n  M104 S{nozzle_temperature_initial_layer[initial_no_support_extruder]-80} A ; rise temp in advance\n  M972 S19 P0 T5000 ;plate type detection\n;===== detection end =====\n\n;===== prepare print temperature and material ==========\n  M400\n  M211 X0 Y0 Z0 ;turn off soft endstop\n  M975 S1 ; turn on input shaping\n  \n  G29.2 S0 ; avoid invalid abl data\n  G150.3\n{if ((filament_type[initial_no_support_extruder] == "PLA") || (filament_type[initial_no_support_extruder] == "PLA-CF") || (filament_type[initial_no_support_extruder] == "PETG")) && (nozzle_diameter[initial_no_support_extruder] == 0.2)}\nM620.10 A0 F74.8347 H{nozzle_diameter[initial_no_support_extruder]} T{flush_temperatures[initial_no_support_extruder]} P{nozzle_temperature_initial_layer[initial_no_support_extruder]} S1\nM620.10 A1 F74.8347 H{nozzle_diameter[initial_no_support_extruder]} T{flush_temperatures[initial_no_support_extruder]} P{nozzle_temperature_initial_layer[initial_no_support_extruder]} S1\n{else}\nM620.10 A0 F{flush_volumetric_speeds[initial_no_support_extruder]/2.4053*60} H{nozzle_diameter[initial_no_support_extruder]} T{flush_temperatures[initial_no_support_extruder]} P{nozzle_temperature_initial_layer[initial_no_support_extruder]} S1\nM620.10 A1 F{flush_volumetric_speeds[initial_no_support_extruder]/2.4053*60} H{nozzle_diameter[initial_no_support_extruder]} T{flush_temperatures[initial_no_support_extruder]} P{nozzle_temperature_initial_layer[initial_no_support_extruder]} S1\n{endif}\n  \n M620.11 P0 L0 I[initial_no_support_extruder] E0\n M620.11 K0 I[initial_no_support_extruder] R0\n  \n  M620 S[initial_no_support_extruder]A   ; switch material if AMS exist\n  M1002 gcode_claim_action : 4\n  M1002 set_filament_type:UNKNOWN\n  M400\n  T[initial_no_support_extruder]\n  M400\n  M628 S0\n  M629\n  M400\n  M1002 set_filament_type:{filament_type[initial_no_support_extruder]}\n  M621 S[initial_no_support_extruder]A\n  M104 S{nozzle_temperature_initial_layer[initial_no_support_extruder]}\n  M400\n  M106 P1 S0\n  M400\n  G29.2 S1\n;===== prepare print temperature and material ==========\n\n\n;===== auto extrude cali start =========================\n  M975 S1\n  M1002 judge_flag extrude_cali_flag\n  M622 J0\n    M983.3 F{filament_max_volumetric_speed[initial_no_support_extruder]/2.4} A0.4 ; cali dynamic extrusion compensation\n  M623\n\n  M622 J1\n    M1002 set_filament_type:{filament_type[initial_no_support_extruder]}\n    M1002 gcode_claim_action : 8\n    M109 S{nozzle_temperature[initial_no_support_extruder]}\n    G90\n    M83\n    M983.3 F{filament_max_volumetric_speed[initial_no_support_extruder]/2.4} A0.4 ; cali dynamic extrusion compensation\n    M400\n    M106 P1 S255\n    M400 S5\n    M106 P1 S0\n    G150.3\n  M623\n\n  M622 J2\n    M1002 set_filament_type:{filament_type[initial_no_support_extruder]}\n    M1002 gcode_claim_action : 8\n    M109 S{nozzle_temperature[initial_no_support_extruder]}\n    G90\n    M83\n    M983.3 F{filament_max_volumetric_speed[initial_no_support_extruder]/2.4} A0.4 ; cali dynamic extrusion compensation\n    M400\n    M106 P1 S255\n    M400 S5\n    M106 P1 S0\n    G150.3\n  M623\n;===== auto extrude cali end =========================\n\n  {if hold_chamber_temp_for_flat_print}\n    M1002 gcode_claim_action : 58\n    M104 S{first_layer_temperature[initial_no_support_extruder]}\n    {if bed_temperature_initial_layer_single > 89}\n        M1030 S1800      \n    {else}\n        M1030 S300\n    {endif}\n    M1030 C\n  {endif}\n  \n  {if filament_type[current_extruder] == "TPU" || filament_type[current_extruder] == "PVA"}\n  {else}\n    M83\n    G1 E-3 F1800\n    M400 P500\n  {endif}\n  G150.2\n  G150.1 F8000\n  G150.2\n  G150.1 F8000\n\n  G91\n  G1 Y-16 F12000 ; move away from the trash bin\n  G90\n  M400\n\n  M104 S{nozzle_temperature_initial_layer[initial_no_support_extruder]-80} A\n\n;===== wipe right nozzle start =====\n  M1002 gcode_claim_action : 14\n  G150 T{nozzle_temperature_initial_layer[initial_no_support_extruder]}\n  M400\n  \n{if filament_type[current_extruder] == "PC"}\n  M109 S170 A\n{else}\n  M109 S140 A\n{endif}\n  G91\n  G1 Z5 F1200\n  G90\n  M400\n  G150.1\n;===== wipe left nozzle end =====\n\n\n;===== mech mode sweep start =====\n  M1002 gcode_claim_action : 3\n  G90\n  G1 X128 Y128 F20000\n  G1 Z5 F1200\n  M400 P200\n  M970.3 Q1 A5 K0 O1\n  M970.2 Q1 K1 W74 Z0.01\n  M974 Q1 S2 P0\n  M970.3 Q0 A7 K0 O1\n  M970.2 Q0 K1 W74 Z0.01\n  M974 Q0 S2 P0\n  M975 S1\n  M400\n;===== mech mode sweep end =====\n\n;===== bed leveling ==================================\n  M1002 gcode_claim_action : 54\n  M190 S[bed_temperature_initial_layer_single]; ensure bed temp\n  M109 S140 A\n  M106 S0 ; turn off fan , too noisy\n  M1002 judge_flag g29_before_print_flag\n  M622 J1\n    M1002 gcode_claim_action : 1\n    {if hold_chamber_temp_for_flat_print}\n      G29 H\n    {else}\n      G29 A1 X{first_layer_print_min[0]} Y{first_layer_print_min[1]} I{first_layer_print_size[0]} J{first_layer_print_size[1]}\n    {endif}\n    M400\n    M500 ; save cali data\n  M623\n    \n  M622 J2\n    M1002 gcode_claim_action : 1\n    {if hold_chamber_temp_for_flat_print}\n      G29 H\n    {else}\n      G29 A2 X{first_layer_print_min[0]} Y{first_layer_print_min[1]} I{first_layer_print_size[0]} J{first_layer_print_size[1]}\n    {endif}\n    M400\n    M500 ; save cali data\n  M623\n\n  M622 J0\n    G28\n  M623\n  G29.2 S1\n  G28\n;===== bed leveling end ================================\n\n  M985.1 U0 E2\n  M985.1 U1 E2\n\n  M104 S[nozzle_temperature_initial_layer] A\n  G150.3 ; move to garbage can to wait for temp\n\n;===== wait temperature reaching the reference value =======\n  M190 S[bed_temperature_initial_layer_single] \n\n  ;========turn off light and fans =============\n  M960 S1 P0 ; turn off laser\n  M960 S2 P0 ; turn off laser\n  M106 S0 ; turn off cooling fan\n  \n;===== wait temperature reaching the reference value =======\n\n  M1002 gcode_claim_action : 255\n  M400\n  M975 S1 ; turn on mech mode supression\n\n;============switch again==================\n  M211 X0 Y0 Z0 ;turn off soft endstop\n  G91\n  G1 Z6 F1200\n  G90\n  M1002 set_filament_type:{filament_type[initial_no_support_extruder]}\n  M620 S[initial_no_support_extruder]A\n  M400\n  T[initial_no_support_extruder]\n  M400\n  M628 S0\n  M629\n  M400\n  M621 S[initial_no_support_extruder]A\n;============switch again==================\n\n;===== for Textured PEI Plate , lower the nozzle as the nozzle was touching topmost of the texture when homing ==\n  {if curr_bed_type=="Textured PEI Plate"}\n    G29.1 Z{0.01} ; for Textured PEI Plate\n  {else}\n    G29.1 Z{0.03}\n  {endif}\n\n;===== nozzle load line ===============================\nM1002 gcode_claim_action : 51\n  G29.2 S1 ; ensure z comp turn on\n  G90\n  M83\n  M109 S{nozzle_temperature_initial_layer[initial_no_support_extruder]}\n  G0 X100 Y0 F24000\n  M400\n  ;G130 O0 X100 Y-0.4 Z0.8 F{filament_max_volumetric_speed[initial_no_support_extruder]/2/2.4053} L40 E20 D5\n  G130 O0 X100 Y-0.2 Z0.6 F{filament_max_volumetric_speed[initial_no_support_extruder]/2/2.4053} L40 E12 D4\n  G90\n  M83\n  G1 Z0.5\n  M400\n;===== noozle load line end ===========================\nM1002 gcode_claim_action : 0\n  G29.99\n\n{if (filament_type[initial_no_support_extruder] == "TPU") || \n(filament_type[initial_no_support_extruder] == "PLA") ||  (filament_type[initial_no_support_extruder] == "PETG")}\nM1015.3 S1 H[nozzle_diameter];enable tpu, pla and petg clog detect\n{else}\nM1015.3 S0;disable clog detect\n{endif}\n\n{if (filament_type[initial_no_support_extruder] == "PLA") ||  (filament_type[initial_no_support_extruder] == "PETG")\n ||  (filament_type[initial_no_support_extruder] == "PLA-CF")  ||  (filament_type[initial_no_support_extruder] == "PETG-CF")}\nM1015.4 S1 K1 H[nozzle_diameter] ;enable E air printing detect\n{else}\nM1015.4 S0 K0 H[nozzle_diameter] ;disable E air printing detect\n{endif}\n\nM620.6 I[initial_no_support_extruder] W1 ;enable ams air printing detect\n\nM1010 Q0 B0.023 S0.01\nM1010 Q1 B0.005 S0.01\nM1010.1 S1\n\n
; machine_switch_extruder_time = 0
; machine_unload_filament_time = 31
; master_extruder_id = 1
; max_bridge_length = 0
; max_layer_height = 0.28
; max_travel_detour_distance = 0
; min_bead_width = 85%
; min_feature_size = 25%
; min_layer_height = 0.08
; minimum_sparse_infill_area = 15
; mmu_segmented_region_interlocking_depth = 0
; mmu_segmented_region_max_width = 0
; no_slow_down_for_cooling_on_outwalls = 0
; nozzle_diameter = 0.4
; nozzle_flush_dataset = 0
; nozzle_height = 4.2
; nozzle_temperature = 220
; nozzle_temperature_initial_layer = 220
; nozzle_temperature_range_high = 240
; nozzle_temperature_range_low = 190
; nozzle_type = hardened_steel
; nozzle_volume = 110
; nozzle_volume_type = Standard
; only_one_wall_first_layer = 0
; ooze_prevention = 0
; other_layers_print_sequence = 0
; other_layers_print_sequence_nums = 0
; outer_wall_acceleration = 6000
; outer_wall_jerk = 9
; outer_wall_line_width = 0.42
; outer_wall_speed = 200
; overhang_1_4_speed = 0
; overhang_2_4_speed = 50
; overhang_3_4_speed = 30
; overhang_4_4_speed = 10
; overhang_fan_speed = 100
; overhang_fan_threshold = 50%
; overhang_threshold_participating_cooling = 95%
; overhang_totally_speed = 10
; override_filament_scarf_seam_setting = 0
; physical_extruder_map = 0
; post_process = 
; pre_start_fan_time = 0
; precise_outer_wall = 0
; precise_z_height = 0
; pressure_advance = 0.02
; prime_tower_brim_width = 3
; prime_tower_enable_framework = 0
; prime_tower_extra_rib_length = 0
; prime_tower_fillet_wall = 1
; prime_tower_flat_ironing = 0
; prime_tower_infill_gap = 150%
; prime_tower_lift_height = -1
; prime_tower_lift_speed = 90
; prime_tower_max_speed = 90
; prime_tower_rib_wall = 1
; prime_tower_rib_width = 8
; prime_tower_skip_points = 1
; prime_tower_width = 35
; prime_volume_mode = Default
; print_compatible_printers = "Bambu Lab P2S 0.4 nozzle"
; print_extruder_id = 1
; print_extruder_variant = "Direct Drive Standard"
; print_flow_ratio = 1
; print_sequence = by layer
; print_settings_id = 0.20mm Standard @BBL P2S
; printable_area = 0x0,256x0,256x256,0x256
; printable_height = 256
; printer_extruder_id = 1
; printer_extruder_variant = "Direct Drive Standard"
; printer_model = Bambu Lab P2S
; printer_notes = 
; printer_settings_id = Bambu Lab P2S 0.4 nozzle
; printer_structure = corexy
; printer_technology = FFF
; printer_variant = 0.4
; printhost_authorization_type = key
; printhost_ssl_ignore_revoke = 0
; printing_by_object_gcode = 
; process_notes = 
; raft_contact_distance = 0.1
; raft_expansion = 1.5
; raft_first_layer_density = 90%
; raft_first_layer_expansion = -1
; raft_layers = 0
; reduce_crossing_wall = 0
; reduce_fan_stop_start_freq = 1
; reduce_infill_retraction = 1
; required_nozzle_HRC = 3
; resolution = 0.012
; retract_before_wipe = 0%
; retract_length_toolchange = 2
; retract_lift_above = 0
; retract_lift_below = 249
; retract_restart_extra = 0
; retract_restart_extra_toolchange = 0
; retract_when_changing_layer = 1
; retraction_distances_when_cut = 18
; retraction_distances_when_ec = 0
; retraction_length = 0.8
; retraction_minimum_travel = 1
; retraction_speed = 30
; role_base_wipe_speed = 1
; scan_first_layer = 0
; scarf_angle_threshold = 155
; seam_gap = 15%
; seam_placement_away_from_overhangs = 0
; seam_position = aligned
; seam_slope_conditional = 1
; seam_slope_entire_loop = 0
; seam_slope_gap = 0
; seam_slope_inner_walls = 1
; seam_slope_min_length = 10
; seam_slope_start_height = 10%
; seam_slope_steps = 10
; seam_slope_type = none
; silent_mode = 0
; single_extruder_multi_material = 1
; skeleton_infill_density = 15%
; skeleton_infill_line_width = 0.45
; skin_infill_density = 15%
; skin_infill_depth = 2
; skin_infill_line_width = 0.45
; skirt_distance = 2
; skirt_height = 1
; skirt_loops = 0
; slice_closing_radius = 0.049
; slicing_mode = regular
; slow_down_for_layer_cooling = 1
; slow_down_layer_time = 4
; slow_down_min_speed = 20
; slowdown_end_acc = 100000
; slowdown_end_height = 400
; slowdown_end_speed = 1000
; slowdown_start_acc = 100000
; slowdown_start_height = 0
; slowdown_start_speed = 1000
; small_perimeter_speed = 50%
; small_perimeter_threshold = 0
; smooth_coefficient = 4
; smooth_speed_discontinuity_area = 1
; solid_infill_filament = 0
; sparse_infill_acceleration = 100%
; sparse_infill_anchor = 400%
; sparse_infill_anchor_max = 20
; sparse_infill_density = 15%
; sparse_infill_filament = 0
; sparse_infill_line_width = 0.45
; sparse_infill_pattern = grid
; sparse_infill_speed = 270
; spiral_mode = 0
; spiral_mode_max_xy_smoothing = 200%
; spiral_mode_smooth = 0
; standby_temperature_delta = -5
; start_end_points = 30x-3,54x245
; supertack_plate_temp = 40
; supertack_plate_temp_initial_layer = 40
; support_air_filtration = 0
; support_angle = 0
; support_base_pattern = default
; support_base_pattern_spacing = 2.5
; support_bottom_interface_spacing = 0.5
; support_bottom_z_distance = 0.2
; support_chamber_temp_control = 0
; support_cooling_filter = 0
; support_critical_regions_only = 0
; support_expansion = 0
; support_filament = 0
; support_interface_bottom_layers = 2
; support_interface_filament = 0
; support_interface_loop_pattern = 0
; support_interface_not_for_body = 1
; support_interface_pattern = auto
; support_interface_spacing = 0.5
; support_interface_speed = 80
; support_interface_top_layers = 2
; support_line_width = 0.42
; support_object_first_layer_gap = 0.2
; support_object_skip_flush = 1
; support_object_xy_distance = 0.35
; support_on_build_plate_only = 0
; support_remove_small_overhang = 1
; support_speed = 150
; support_style = default
; support_threshold_angle = 30
; support_top_z_distance = 0.2
; support_type = tree(auto)
; symmetric_infill_y_axis = 0
; temperature_vitrification = 45
; template_custom_gcode = 
; textured_plate_temp = 55
; textured_plate_temp_initial_layer = 55
; thick_bridges = 0
; thumbnail_size = 50x50
; time_lapse_gcode = ;======== P2S timeslape gcode ==========\n;===== 2025/06/16 ====\n; SKIPPABLE_START\n; SKIPTYPE: timelapse\nM622.1 S1 ; for prev firware, default turned on\n\nM1002 judge_flag timelapse_record_flag\nM622 J1\n{if timelapse_type == 0} ; timelapse without wipe tower\n  M971 S11 C10 O0\n  M1004 S5 P1  ; external shutter\n{elsif timelapse_type == 1} ; timelapse with wipe tower\n  G150.3 ; move to garbage can\n  M400\n  M1004 S5 P1  ; external shutter\n  M400 P300\n  M971 S11 C10 O0\n  M400 P350\n  \n  G90\n  G1 Z{max_layer_z + 3.0} F1200\n  G0 Y210 F18000\n{endif}\nM623\n; SKIPPABLE_END\n
; timelapse_type = 0
; top_area_threshold = 200%
; top_color_penetration_layers = 5
; top_one_wall_type = all top
; top_shell_layers = 5
; top_shell_thickness = 1
; top_solid_infill_flow_ratio = 1
; top_surface_acceleration = 2000
; top_surface_jerk = 9
; top_surface_line_width = 0.42
; top_surface_pattern = monotonicline
; top_surface_speed = 200
; top_z_overrides_xy_distance = 0
; travel_acceleration = 10000
; travel_jerk = 9
; travel_speed = 600
; travel_speed_z = 0
; tree_support_branch_angle = 45
; tree_support_branch_diameter = 2
; tree_support_branch_diameter_angle = 5
; tree_support_branch_distance = 5
; tree_support_wall_count = -1
; upward_compatible_machine = "Bambu Lab A1 0.4 nozzle";"Bambu Lab H2S 0.4 nozzle";"Bambu Lab H2D 0.4 nozzle";"Bambu Lab H2D Pro 0.4 nozzle";"Bambu Lab H2C 0.4 nozzle"
; use_firmware_retraction = 0
; use_relative_e_distances = 1
; vertical_shell_speed = 80%
; volumetric_speed_coefficients = "0 0 0 0 0 0"
; wall_distribution_count = 1
; wall_filament = 0
; wall_generator = classic
; wall_loops = 2
; wall_sequence = inner wall/outer wall
; wall_transition_angle = 10
; wall_transition_filter_deviation = 25%
; wall_transition_length = 100%
; wipe = 1
; wipe_distance = 2
; wipe_speed = 80%
; wipe_tower_no_sparse_layers = 0
; wipe_tower_rotation_angle = 0
; wipe_tower_x = 165
; wipe_tower_y = 220.697
; wrapping_detection_gcode = ;======== P2S 20250822 clumping ========\n{if !spiral_mode}\n    M622.1 S0 ; for previous firmware, default turn off\n    M1002 set_flag g39_forced_detection_flag=1\n    M1002 judge_flag g39_forced_detection_flag\n    M622 J1\n        {if layer_num == 3 || layer_num == 10 || layer_num == 19}\n            M993 A2 B2 C2 ; nozzle cam detection allow status save.\n            M993 A0 B0 C0 ; nozzle cam detection not allowed.\n\n            M400 P100\n\n            G39\n\n            G90\n            G1 Y240 F30000\n            G1 Y210 F15000\n            \n            M993 A3 B3 C3 ; nozzle cam detection allow status restore.\n        {endif}\n    M623\n{endif}
; wrapping_detection_layers = 20
; wrapping_exclude_area = 153x256,216x256,216x235,153x235
; xy_contour_compensation = 0
; xy_hole_compensation = 0
; z_direction_outwall_speed_continuous = 0
; z_hop = 0.4
; z_hop_types = Auto Lift
; CONFIG_BLOCK_END

; EXECUTABLE_BLOCK_START
M73 P0 R17
M201 X20000 Y20000 Z500 E5000
M203 X600 Y600 Z20 E30
M204 P20000 R5000 T20000
M205 X9.00 Y9.00 Z3.00 E2.50
M106 S0
M106 P2 S0
; FEATURE: Custom
;M1002 set_flag extrude_cali_flag=1
;M1002 set_flag g29_before_print_flag=1
;M1002 set_flag auto_cali_toolhead_offset_flag=1
;M1002 set_flag build_plate_detect_flag=1

;======== P2S start gcode==========
;===== 2025/11/18 =====
  
  M140 S55 ; heat heatbed first
  M993 A0 B0 C0 ; nozzle cam detection not allowed.
  M400

;=====printer start sound ===================
M17
M400 S1
M1006 S1
M1006 A53 B9 L50 C53 D9 M50 E53 F9 N50 
M1006 A56 B9 L50 C56 D9 M50 E56 F9 N50 
M1006 A61 B9 L50 C61 D9 M50 E61 F9 N50 
M1006 A53 B9 L50 C53 D9 M50 E53 F9 N50 
M1006 A56 B9 L50 C56 D9 M50 E56 F9 N50 
M1006 A61 B18 L50 C61 D18 M50 E61 F18 N50 
M1006 W
;=====printer start sound ===================

  M620 M ;enable remap
  G389

;===== avoid end stop =================
  G91
  G380 S2 Z22 F1200
  G380 S2 Z-12 F1200
  G90
;===== avoid end stop =================

;===== reset machine status =================
  M204 S10000
  M630 S0 P1
  G90
  M17 D ; reset motor current to default
  M960 S5 P1 ; turn on logo lamp
  G90
  M220 S100 ;Reset Feedrate
  M1002 set_gcode_claim_speed_level: 5
  M221 S100 ;Reset Flowrate
  M73.2   R1.0 ;Reset left time magnitude
  G29.1 Z0 ; clear z-trim value first
  M983.1 M1
  M982.2 S1 ; turn on cog noise reduction
  M983.4 S0
;===== reset machine status =================

;==== set airduct mode ==== 
;==== if Chamber Cooling is necessary ====


M145 P0 ; set airduct mode to cooling mode for cooling
M106 P2 S255 ; turn on auxiliary fan for cooling
M106 P3 S127 ; turn on chamber fan for cooling
M1002 gcode_claim_action : 29
M191 S0 ; wait for chamber temp
M106 P2 S102 ; turn on chamber cooling fan
M106 P10 S0 ; turn off left aux fan
M142 P6 R30 S40 U0.3 V0.8 ; set PETG exhaust chamber autocooling


;==== set airduct mode ==== 

;===== start to heat heatbed & hotend==========
  M1002 gcode_claim_action : 2
  M1002 set_filament_type:PLA
  M104 S140 A        

  G29.2 S0 ; avoid invalid abl data

;===== first homing start =====
  M1002 gcode_claim_action : 13
  G28 X T300
  G150.3
  M972 S24 P0
  M972 S26 P0 C0
  M972 S42 P0 T5000
  G150.1 F8000 ; wipe mouth to avoid filament stick to heatbed
  G90
  G1 X128 Y128 F30000
  G28 Z P0 T400
  M400
;===== first homign end =====

;===== detection start =====
  M1002 gcode_claim_action : 11
  M104 S140 A ; rise temp in advance
  M972 S19 P0 T5000 ;plate type detection
;===== detection end =====

;===== prepare print temperature and material ==========
  M400
  M211 X0 Y0 Z0 ;turn off soft endstop
  M975 S1 ; turn on input shaping
  
  G29.2 S0 ; avoid invalid abl data
  G150.3

M620.10 A0 F523.843 H0.4 T240 P220 S1
M620.10 A1 F523.843 H0.4 T240 P220 S1

  
 M620.11 P0 L0 I0 E0
 M620.11 K0 I0 R0
  
  M620 S0A   ; switch material if AMS exist
  M1002 gcode_claim_action : 4
  M1002 set_filament_type:UNKNOWN
  M400
  T0
  M400
  M628 S0
  M629
  M400
  M1002 set_filament_type:PLA
  M621 S0A
  M104 S220
  M400
  M106 P1 S0
  M400
  G29.2 S1
;===== prepare print temperature and material ==========


;===== auto extrude cali start =========================
  M975 S1
  M1002 judge_flag extrude_cali_flag
  M622 J0
    M983.3 F8.75 A0.4 ; cali dynamic extrusion compensation
  M623

  M622 J1
    M1002 set_filament_type:PLA
    M1002 gcode_claim_action : 8
    M109 S220
    G90
    M83
    M983.3 F8.75 A0.4 ; cali dynamic extrusion compensation
    M400
    M106 P1 S255
    M400 S5
    M106 P1 S0
    G150.3
  M623

  M622 J2
    M1002 set_filament_type:PLA
    M1002 gcode_claim_action : 8
    M109 S220
    G90
    M83
    M983.3 F8.75 A0.4 ; cali dynamic extrusion compensation
    M400
    M106 P1 S255
    M400 S5
    M106 P1 S0
    G150.3
  M623
;===== auto extrude cali end =========================

  
  
  
    M83
    G1 E-3 F1800
    M400 P500
  
  G150.2
  G150.1 F8000
  G150.2
  G150.1 F8000

  G91
  G1 Y-16 F12000 ; move away from the trash bin
  G90
  M400

  M104 S140 A

;===== wipe right nozzle start =====
  M1002 gcode_claim_action : 14
  G150 T220
  M400
  

  M109 S140 A

  G91
M73 P7 R16
  G1 Z5 F1200
  G90
  M400
  G150.1
;===== wipe left nozzle end =====


;===== mech mode sweep start =====
  M1002 gcode_claim_action : 3
  G90
M73 P8 R16
  G1 X128 Y128 F20000
  G1 Z5 F1200
  M400 P200
  M970.3 Q1 A5 K0 O1
  M970.2 Q1 K1 W74 Z0.01
  M974 Q1 S2 P0
  M970.3 Q0 A7 K0 O1
  M970.2 Q0 K1 W74 Z0.01
  M974 Q0 S2 P0
  M975 S1
  M400
;===== mech mode sweep end =====

;===== bed leveling ==================================
  M1002 gcode_claim_action : 54
  M190 S55; ensure bed temp
  M109 S140 A
  M106 S0 ; turn off fan , too noisy
  M1002 judge_flag g29_before_print_flag
  M622 J1
    M1002 gcode_claim_action : 1
    
      G29 A1 X113 Y103 I30 J50
    
    M400
    M500 ; save cali data
  M623
    
  M622 J2
    M1002 gcode_claim_action : 1
    
      G29 A2 X113 Y103 I30 J50
    
    M400
    M500 ; save cali data
  M623

  M622 J0
    G28
  M623
  G29.2 S1
  G28
;===== bed leveling end ================================

  M985.1 U0 E2
  M985.1 U1 E2

  M104 S220 A
  G150.3 ; move to garbage can to wait for temp

;===== wait temperature reaching the reference value =======
  M190 S55 

  ;========turn off light and fans =============
  M960 S1 P0 ; turn off laser
  M960 S2 P0 ; turn off laser
  M106 S0 ; turn off cooling fan
  
;===== wait temperature reaching the reference value =======

  M1002 gcode_claim_action : 255
  M400
  M975 S1 ; turn on mech mode supression

;============switch again==================
  M211 X0 Y0 Z0 ;turn off soft endstop
  G91
  G1 Z6 F1200
  G90
  M1002 set_filament_type:PLA
  M620 S0A
  M400
  T0
  M400
  M628 S0
  M629
  M400
  M621 S0A
;============switch again==================

;===== for Textured PEI Plate , lower the nozzle as the nozzle was touching topmost of the texture when homing ==
  
    G29.1 Z0.01 ; for Textured PEI Plate
  

;===== nozzle load line ===============================
M1002 gcode_claim_action : 51
  G29.2 S1 ; ensure z comp turn on
  G90
  M83
  M109 S220
  G0 X100 Y0 F24000
  M400
  ;G130 O0 X100 Y-0.4 Z0.8 F4.36536 L40 E20 D5
  G130 O0 X100 Y-0.2 Z0.6 F4.36536 L40 E12 D4
  G90
  M83
  G1 Z0.5
  M400
;===== noozle load line end ===========================
M1002 gcode_claim_action : 0
  G29.99


M1015.3 S1 H0.4;enable tpu, pla and petg clog detect



M1015.4 S1 K1 H0.4 ;enable E air printing detect


M620.6 I0 W1 ;enable ams air printing detect

M1010 Q0 B0.023 S0.01
M1010 Q1 B0.005 S0.01
M1010.1 S1

; MACHINE_START_GCODE_END
; filament start gcode
;VT0
G90
G21
M83 ; use relative distances for extrusion
M981 S1 P20000 ;open spaghetti detector
; CHANGE_LAYER
; Z_HEIGHT: 0.2
; LAYER_HEIGHT: 0.2
G1 E-.8 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====



        






; update layer progress
M73 L1
M991 S0 P0 ;notify layer change


M106 S0
M106 P2 S102
M204 S6000
M73 P44 R9
G1 Z.4 F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X141.795 Y128.77
G1 Z.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.5
G1 F3000
M204 S500
G1 X141.79 Y128.792 E.00084
G3 X136.673 Y123.154 I-4.788 J-.796 E.80989
G1 X136.933 Y123.143 E.00969
G3 X141.848 Y128.265 I.069 J4.853 E.29655
G1 X141.801 Y128.711 E.01668
M204 S6000
G1 X141.38 Y128.367 F36000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X141.339 Y128.718 E.01313
G3 X136.704 Y123.61 I-4.337 J-.721 E.73365
G1 X136.94 Y123.6 E.00878
G3 X141.392 Y128.24 I.062 J4.396 E.26864
G1 X141.385 Y128.308 E.00252
; WIPE_START
G1 X141.339 Y128.718 E-.15675
G1 X141.237 Y129.187 E-.18268
G1 X141.082 Y129.642 E-.18254
G1 X140.879 Y130.078 E-.18269
G1 X140.806 Y130.204 E-.05535
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X141.174 Y122.58 Z.6 F36000
G1 X141.735 Y110.924 Z.6
G1 Z.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F3000
M204 S500
G1 X141.741 Y110.947 E.00088
G3 X136.673 Y107.154 I-4.739 J1.049 E.87906
G1 X136.933 Y107.143 E.00969
G3 X141.598 Y110.436 I.069 J4.853 E.22737
G1 X141.719 Y110.867 E.01665
M204 S6000
G1 X141.274 Y110.969 F36000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X141.295 Y111.046 E.00299
G3 X136.704 Y107.61 I-4.293 J.95 E.79631
G1 X136.94 Y107.6 E.00878
G3 X141.165 Y110.583 I.062 J4.396 E.20597
G1 X141.258 Y110.911 E.01268
; WIPE_START
G1 X141.295 Y111.046 E-.05328
G1 X141.341 Y111.282 E-.09135
G1 X141.394 Y111.76 E-.18263
G1 X141.394 Y112.24 E-.18261
G1 X141.341 Y112.718 E-.18257
G1 X141.303 Y112.891 E-.06756
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X133.881 Y111.108 Z.6 F36000
G1 X117.904 Y107.269 Z.6
G1 Z.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F3000
M204 S500
G1 X118.405 Y107.179 E.01895
G3 X118.673 Y107.154 I.597 J4.817 E.01005
G1 X118.933 Y107.143 E.00969
G3 X117.846 Y107.282 I.069 J4.853 E1.09496
M204 S6000
G1 X117.997 Y107.716 F36000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X118.461 Y107.633 E.01756
G3 X118.704 Y107.61 I.541 J4.363 E.00911
G1 X118.94 Y107.6 E.00878
G3 X117.938 Y107.73 I.062 J4.396 E.99127
; WIPE_START
G1 X118.461 Y107.633 E-.20193
G1 X118.704 Y107.61 E-.09296
G1 X118.94 Y107.6 E-.08957
G1 X119.42 Y107.62 E-.18264
G1 X119.895 Y107.692 E-.18261
G1 X119.921 Y107.699 E-.0103
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X118.316 Y115.16 Z.6 F36000
G1 X116.44 Y123.873 Z.6
G1 Z.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F3000
M204 S500
G1 X116.884 Y123.629 E.01887
G3 X118.673 Y123.154 I2.118 J4.367 E.06937
G1 X118.933 Y123.143 E.00969
G3 X116.39 Y123.905 I.069 J4.853 E1.03572
M204 S6000
G1 X116.55 Y124.347 F36000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X116.664 Y124.273 E.00506
G3 X118.704 Y123.61 I2.338 J3.723 E.08074
G1 X118.94 Y123.6 E.00878
G3 X116.463 Y124.407 I.062 J4.396 E.93049
G1 X116.5 Y124.381 E.00167
; WIPE_START
G1 X116.664 Y124.273 E-.07442
G1 X117.083 Y124.039 E-.18247
G1 X117.526 Y123.854 E-.18267
G1 X117.987 Y123.718 E-.18255
M73 P45 R9
G1 X118.344 Y123.654 E-.13789
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X118.449 Y131.286 Z.6 F36000
G1 X118.691 Y148.846 Z.6
G1 Z.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F3000
M204 S500
G1 X118.669 Y148.839 E.00087
G3 X118.673 Y139.154 I.334 J-4.842 E.54327
G1 X118.933 Y139.143 E.00969
G3 X119.199 Y148.846 I.069 J4.853 E.56318
G1 X118.751 Y148.846 E.01669
M204 S6000
G1 X118.442 Y148.358 F36000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X118.224 Y148.324 E.00821
G3 X118.704 Y139.61 I.778 J-4.327 E.47425
G1 X118.94 Y139.6 E.00878
G3 X118.7 Y148.383 I.062 J4.396 E.52806
G1 X118.502 Y148.364 E.00742
; WIPE_START
G1 X118.224 Y148.324 E-.10657
G1 X117.755 Y148.22 E-.18248
G1 X117.302 Y148.059 E-.18257
G1 X116.87 Y147.85 E-.18274
G1 X116.663 Y147.728 E-.09133
G1 X116.632 Y147.706 E-.01432
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X124.23 Y146.986 Z.6 F36000
G1 X141.67 Y145.332 Z.6
G1 Z.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F3000
M204 S500
G1 X141.504 Y145.811 E.01891
G3 X136.673 Y139.154 I-4.502 J-1.815 E.77038
G1 X136.933 Y139.143 E.00969
G3 X141.685 Y145.274 I.069 J4.853 E.33468
M204 S6000
G1 X141.193 Y145.316 F36000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X141.08 Y145.641 E.01281
G3 X136.704 Y139.61 I-4.078 J-1.644 E.69785
G1 X136.94 Y139.6 E.00878
G3 X141.235 Y145.187 I.062 J4.396 E.30444
G1 X141.211 Y145.259 E.00284
; WIPE_START
G1 X141.08 Y145.641 E-.15351
G1 X140.879 Y146.078 E-.18264
G1 X140.757 Y146.29 E-.09302
G1 X140.488 Y146.683 E-.18085
G1 X140.231 Y146.982 E-.14999
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X140.996 Y139.388 Z.6 F36000
G1 X142.143 Y128.001 Z.6
G1 Z.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F3000
M204 S500
G1 X142.143 Y147.99 E.74451
G3 X137.99 Y152.143 I-4.146 J.007 E.2431
G1 X118.01 Y152.143 E.74416
G3 X113.857 Y147.99 I-.007 J-4.146 E.2431
G1 X113.857 Y108.01 E1.48908
G3 X118.01 Y103.857 I4.146 J-.007 E.2431
G1 X118.488 Y103.857 E.01779
G1 X137.995 Y103.857 E.72654
G3 X142.143 Y108.01 I.002 J4.146 E.24292
G1 X142.143 Y127.941 E.74233
M204 S6000
G1 X142.6 Y128.001 F36000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X142.6 Y147.995 E.74471
G3 X137.995 Y152.6 I-4.603 J.002 E.26945
G1 X118.005 Y152.6 E.74455
G3 X113.4 Y147.995 I-.001 J-4.603 E.26945
G1 X113.4 Y108.005 E1.48948
G3 X118.005 Y103.4 I4.603 J-.001 E.26945
G1 X118.488 Y103.4 E.01799
G1 X138 Y103.4 E.72674
G3 X142.6 Y108.005 I-.003 J4.603 E.26927
G1 X142.6 Y127.941 E.74253
; WIPE_START
G1 X142.6 Y129.941 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X141.914 Y126.504 Z.6 F36000
G1 Z.2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.364751
G1 F3000
M204 S500
G1 X141.658 Y125.347 E.03108
M204 S6000
G1 X141.672 Y125.343 F36000
; LINE_WIDTH: 0.246107
G1 F3000
M204 S500
G1 X141.813 Y126.067 E.01221
; LINE_WIDTH: 0.220119
G1 X141.838 Y126.206 E.00204
; LINE_WIDTH: 0.170317
G1 X141.863 Y126.344 E.00146
; LINE_WIDTH: 0.12405
G1 X141.889 Y126.514 E.00113
; WIPE_START
G1 X141.863 Y126.344 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X141.889 Y129.486 Z.6 F36000
G1 Z.2
G1 E.8 F1800
; LINE_WIDTH: 0.124065
G1 F3000
M204 S500
G1 X141.863 Y129.656 E.00114
; LINE_WIDTH: 0.170324
G1 X141.838 Y129.794 E.00146
; LINE_WIDTH: 0.22013
G1 X141.813 Y129.933 E.00204
; LINE_WIDTH: 0.246116
G1 X141.674 Y130.657 E.01221
M204 S6000
G1 X141.658 Y130.653 F36000
; LINE_WIDTH: 0.364756
G1 F3000
M204 S500
G1 X141.914 Y129.497 E.03106
; WIPE_START
G1 X141.658 Y130.653 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X141.668 Y138.285 Z.6 F36000
G1 X141.672 Y141.343 Z.6
G1 Z.2
G1 E.8 F1800
; LINE_WIDTH: 0.246188
G1 F3000
M204 S500
G1 X141.813 Y142.067 E.01221
; LINE_WIDTH: 0.220164
G1 X141.838 Y142.206 E.00204
; LINE_WIDTH: 0.17029
M73 P46 R9
G1 X141.863 Y142.345 E.00147
; LINE_WIDTH: 0.124019
G1 X141.889 Y142.514 E.00113
M204 S6000
G1 X141.914 Y142.505 F36000
; LINE_WIDTH: 0.364644
G1 F3000
M204 S500
G1 X141.658 Y141.347 E.03109
; WIPE_START
G1 X141.914 Y142.505 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X141.889 Y145.486 Z.6 F36000
G1 Z.2
G1 E.8 F1800
; LINE_WIDTH: 0.124077
G1 F3000
M204 S500
G1 X141.863 Y145.656 E.00114
; LINE_WIDTH: 0.170332
G1 X141.838 Y145.794 E.00146
; LINE_WIDTH: 0.220116
G1 X141.813 Y145.933 E.00203
; LINE_WIDTH: 0.246073
G1 X141.672 Y146.657 E.01221
M204 S6000
G1 X141.658 Y146.653 F36000
; LINE_WIDTH: 0.364728
G1 F3000
M204 S500
G1 X141.914 Y145.496 E.03107
; WIPE_START
G1 X141.658 Y146.653 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X134.025 Y146.653 Z.6 F36000
G1 X114.347 Y146.652 Z.6
G1 Z.2
G1 E.8 F1800
; LINE_WIDTH: 0.430595
G1 F3000
M204 S500
G1 X114.086 Y145.544 E.03596
M204 S6000
G1 X114.111 Y145.492 F36000
; LINE_WIDTH: 0.125383
G1 F3000
M204 S500
G1 X114.136 Y145.642 E.00103
; LINE_WIDTH: 0.170301
G1 X114.161 Y145.793 E.00158
; LINE_WIDTH: 0.211348
G1 X114.179 Y145.889 E.00135
; LINE_WIDTH: 0.247955
G1 X114.197 Y145.982 E.00157
; LINE_WIDTH: 0.283772
G1 X114.215 Y146.074 E.00185
; LINE_WIDTH: 0.303169
G1 X114.336 Y146.656 E.01259
; WIPE_START
G1 X114.215 Y146.074 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X114.111 Y142.508 Z.6 F36000
G1 Z.2
G1 E.8 F1800
; LINE_WIDTH: 0.125353
G1 F3000
M204 S500
G1 X114.136 Y142.358 E.00102
; LINE_WIDTH: 0.170218
G1 X114.16 Y142.207 E.00158
; LINE_WIDTH: 0.211269
G1 X114.179 Y142.111 E.00135
; LINE_WIDTH: 0.247945
G1 X114.197 Y142.018 E.00158
; LINE_WIDTH: 0.283828
G1 X114.215 Y141.925 E.00185
; LINE_WIDTH: 0.30326
G1 X114.335 Y141.344 E.01259
M204 S6000
G1 X114.347 Y141.348 F36000
; LINE_WIDTH: 0.430547
G1 F3000
M204 S500
G1 X114.086 Y142.455 E.03593
; WIPE_START
G1 X114.347 Y141.348 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X114.339 Y133.715 Z.6 F36000
G1 X114.336 Y130.656 Z.6
G1 Z.2
G1 E.8 F1800
; LINE_WIDTH: 0.303169
G1 F3000
M204 S500
G1 X114.215 Y130.074 E.01259
; LINE_WIDTH: 0.283772
G1 X114.197 Y129.982 E.00185
; LINE_WIDTH: 0.247955
G1 X114.179 Y129.889 E.00157
; LINE_WIDTH: 0.211348
G1 X114.161 Y129.793 E.00135
; LINE_WIDTH: 0.170301
G1 X114.136 Y129.642 E.00158
; LINE_WIDTH: 0.125383
G1 X114.111 Y129.492 E.00103
M204 S6000
G1 X114.086 Y129.544 F36000
; LINE_WIDTH: 0.430595
G1 F3000
M204 S500
G1 X114.347 Y130.652 E.03596
; WIPE_START
G1 X114.086 Y129.544 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X114.111 Y126.508 Z.6 F36000
G1 Z.2
G1 E.8 F1800
; LINE_WIDTH: 0.125358
G1 F3000
M204 S500
G1 X114.136 Y126.358 E.00102
; LINE_WIDTH: 0.170232
G1 X114.16 Y126.207 E.00158
; LINE_WIDTH: 0.2113
G1 X114.179 Y126.111 E.00135
; LINE_WIDTH: 0.247961
G1 X114.197 Y126.018 E.00158
; LINE_WIDTH: 0.283828
G1 X114.215 Y125.925 E.00185
; LINE_WIDTH: 0.30326
G1 X114.335 Y125.344 E.01259
M204 S6000
G1 X114.347 Y125.348 F36000
; LINE_WIDTH: 0.430547
G1 F3000
M204 S500
G1 X114.086 Y126.455 E.03593
; WIPE_START
G1 X114.347 Y125.348 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X114.339 Y117.715 Z.6 F36000
G1 X114.336 Y114.656 Z.6
G1 Z.2
G1 E.8 F1800
; LINE_WIDTH: 0.303303
G1 F3000
M204 S500
G1 X114.215 Y114.075 E.01259
; LINE_WIDTH: 0.283885
G1 X114.197 Y113.982 E.00185
; LINE_WIDTH: 0.248015
G1 X114.179 Y113.889 E.00158
; LINE_WIDTH: 0.211354
G1 X114.16 Y113.793 E.00135
; LINE_WIDTH: 0.170286
G1 X114.136 Y113.642 E.00158
; LINE_WIDTH: 0.125379
G1 X114.111 Y113.492 E.00103
M204 S6000
G1 X114.086 Y113.544 F36000
; LINE_WIDTH: 0.428287
G1 F3000
M204 S500
G1 X114.347 Y114.652 E.03576
; WIPE_START
G1 X114.086 Y113.544 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X114.111 Y110.508 Z.6 F36000
G1 Z.2
G1 E.8 F1800
; LINE_WIDTH: 0.125353
G1 F3000
M204 S500
G1 X114.136 Y110.358 E.00102
; LINE_WIDTH: 0.170218
G1 X114.16 Y110.207 E.00158
; LINE_WIDTH: 0.211269
G1 X114.179 Y110.111 E.00135
; LINE_WIDTH: 0.247945
G1 X114.197 Y110.018 E.00158
; LINE_WIDTH: 0.283828
G1 X114.215 Y109.925 E.00185
; LINE_WIDTH: 0.30326
G1 X114.335 Y109.344 E.01259
M204 S6000
G1 X114.347 Y109.348 F36000
; LINE_WIDTH: 0.430547
G1 F3000
M204 S500
G1 X114.086 Y110.455 E.03593
; WIPE_START
G1 X114.347 Y109.348 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X121.98 Y109.348 Z.6 F36000
G1 X141.658 Y109.347 Z.6
G1 Z.2
G1 E.8 F1800
; LINE_WIDTH: 0.364751
G1 F3000
M204 S500
G1 X141.914 Y110.504 E.03108
M204 S6000
G1 X141.889 Y110.514 F36000
; LINE_WIDTH: 0.12405
G1 F3000
M204 S500
G1 X141.863 Y110.344 E.00113
; LINE_WIDTH: 0.170317
G1 X141.838 Y110.206 E.00146
; LINE_WIDTH: 0.220119
G1 X141.813 Y110.067 E.00204
; LINE_WIDTH: 0.246107
G1 X141.672 Y109.343 E.01221
; WIPE_START
G1 X141.813 Y110.067 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X141.889 Y113.486 Z.6 F36000
G1 Z.2
G1 E.8 F1800
; LINE_WIDTH: 0.124065
G1 F3000
M204 S500
G1 X141.863 Y113.656 E.00114
; LINE_WIDTH: 0.170324
G1 X141.838 Y113.794 E.00146
; LINE_WIDTH: 0.22013
G1 X141.813 Y113.933 E.00204
; LINE_WIDTH: 0.246116
G1 X141.674 Y114.657 E.01221
M204 S6000
G1 X141.658 Y114.653 F36000
; LINE_WIDTH: 0.364756
G1 F3000
M204 S500
G1 X141.914 Y113.497 E.03106
; WIPE_START
G1 X141.658 Y114.653 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X141.959 Y115.722 Z.6 F36000
G1 Z.2
G1 E.8 F1800
; FEATURE: Bottom surface
; LINE_WIDTH: 0.501
G1 F6300
M204 S500
G1 X141.271 Y115.034 E.03631
G3 X140.987 Y115.398 I-1.803 J-1.116 E.01726
G1 X141.753 Y116.164 E.04046
G1 X141.753 Y116.812 E.02418
G1 X140.676 Y115.735 E.05687
G3 X140.338 Y116.045 I-1.581 J-1.383 E.01715
G1 X141.753 Y117.46 E.07469
G1 X141.753 Y118.108 E.02418
G1 X139.968 Y116.322 E.09426
G3 X139.567 Y116.57 I-2.262 J-3.209 E.01758
G1 X141.753 Y118.755 E.11538
G1 X141.753 Y119.403 E.02418
G1 X139.139 Y116.789 E.13798
G1 X138.672 Y116.97 E.0187
G1 X141.753 Y120.051 E.16264
G1 X141.753 Y120.699 E.02418
G1 X138.163 Y117.109 E.1895
G3 X137.61 Y117.204 I-.71 J-2.47 E.02097
G1 X141.753 Y121.346 E.21867
G1 X141.753 Y121.994 E.02418
G1 X136.998 Y117.239 E.25102
G3 X136.309 Y117.199 I-.072 J-4.643 E.02576
G1 X141.753 Y122.642 E.28735
G1 X141.753 Y123.29 E.02418
G1 X135.149 Y116.686 E.34859
; WIPE_START
G1 X136.563 Y118.101 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X139.514 Y111.061 Z.6 F36000
G1 X141.538 Y106.232 Z.6
G1 Z.2
G1 E.8 F1800
G1 F6300
M204 S500
G1 X140.59 Y105.283 E.05008
G2 X139.07 Y104.412 I-2.518 J2.629 E.06603
G1 X141.601 Y106.943 E.1336
G3 X141.741 Y107.73 I-2.642 J.874 E.02996
G1 X138.27 Y104.259 E.18323
G2 X137.608 Y104.246 I-.473 J6.972 E.0247
G1 X141.754 Y108.392 E.21886
G1 X141.754 Y108.928 E.02002
G1 X141.663 Y108.948 E.00349
G1 X136.961 Y104.246 E.24824
G1 X136.313 Y104.246 E.02418
G1 X139.405 Y107.338 E.16323
G2 X138.35 Y106.93 I-2.382 J4.598 E.04231
G1 X135.665 Y104.246 E.14172
G1 X135.017 Y104.246 E.02418
G1 X137.563 Y106.791 E.13438
G2 X136.886 Y106.762 I-.471 J3.079 E.02534
G1 X134.369 Y104.246 E.13285
G1 X133.722 Y104.246 E.02418
G1 X136.282 Y106.806 E.13518
G1 X135.738 Y106.91 E.02067
G1 X133.074 Y104.246 E.14067
G1 X132.426 Y104.246 E.02418
G1 X135.239 Y107.058 E.14848
G1 X134.782 Y107.249 E.01848
G1 X131.778 Y104.246 E.15856
G1 X131.13 Y104.246 E.02418
G1 X134.359 Y107.474 E.17044
G2 X133.961 Y107.724 I2.374 J4.217 E.01754
G1 X130.482 Y104.246 E.18364
G1 X129.835 Y104.246 E.02418
G1 X133.599 Y108.01 E.19874
G2 X133.266 Y108.325 I1.267 J1.678 E.01714
G1 X129.187 Y104.246 E.21534
G1 X128.539 Y104.246 E.02418
G1 X132.959 Y108.666 E.23334
G2 X132.677 Y109.032 I2.081 J1.898 E.01726
G1 X127.891 Y104.246 E.25264
G1 X127.243 Y104.246 E.02418
G1 X132.432 Y109.435 E.27392
G2 X132.216 Y109.866 I1.857 J1.204 E.01805
G1 X126.595 Y104.246 E.29668
G1 X125.948 Y104.246 E.02418
G1 X132.033 Y110.331 E.32123
G2 X131.887 Y110.833 I3.013 J1.144 E.01955
G1 X125.3 Y104.246 E.34776
G1 X124.652 Y104.246 E.02418
M73 P47 R9
G1 X131.796 Y111.39 E.37713
G2 X131.759 Y112.001 I2.767 J.472 E.0229
G1 X124.004 Y104.246 E.40939
G1 X123.356 Y104.246 E.02418
G1 X131.8 Y112.69 E.44575
G2 X131.98 Y113.517 I5.706 J-.803 E.03161
G1 X122.708 Y104.246 E.48941
G1 X122.061 Y104.246 E.02418
G1 X141.752 Y123.937 E1.03952
G1 X141.752 Y124.585 E.02418
G1 X121.413 Y104.246 E1.07371
G1 X120.765 Y104.246 E.02418
G1 X141.503 Y124.984 E1.09475
G1 X141.313 Y125.026 E.00728
G2 X139.049 Y123.177 I-4.324 J2.985 E.11055
G1 X120.117 Y104.246 E.99939
G1 X119.469 Y104.246 E.02418
G1 X138.102 Y122.878 E.98362
G2 X137.346 Y122.771 I-.87 J3.389 E.02855
G1 X118.822 Y104.246 E.97792
G2 X118.18 Y104.252 I-.165 J14.866 E.02393
G1 X121.152 Y107.224 E.15686
G3 X123.784 Y109.856 I-2.171 J4.803 E.14203
G1 X136.693 Y122.765 E.68145
G2 X136.117 Y122.836 I.235 J4.264 E.0217
G1 X124.113 Y110.833 E.63364
G3 X124.225 Y111.593 I-5.102 J1.14 E.02869
G1 X135.587 Y122.955 E.59979
G2 X135.101 Y123.116 I.491 J2.298 E.01918
G1 X124.239 Y112.254 E.5734
G1 X124.178 Y112.841 E.02203
G1 X134.65 Y123.313 E.55282
G1 X134.233 Y123.544 E.01779
G1 X124.061 Y113.372 E.53695
G3 X123.901 Y113.86 I-2.304 J-.489 E.01919
G1 X133.852 Y123.811 E.52531
G2 X133.494 Y124.1 I1.142 J1.779 E.01723
G1 X123.703 Y114.31 E.51684
G3 X123.478 Y114.733 I-2.658 J-1.143 E.0179
G1 X133.168 Y124.422 E.5115
G2 X132.871 Y124.774 I1.456 J1.526 E.0172
G1 X123.215 Y115.117 E.50977
G3 X122.923 Y115.473 I-1.77 J-1.154 E.01722
G1 X132.597 Y125.148 E.51072
G2 X132.361 Y125.559 I2.367 J1.632 E.01773
G1 X122.604 Y115.802 E.51507
G3 X122.259 Y116.105 I-1.551 J-1.423 E.01717
G1 X132.156 Y126.002 E.52249
G2 X131.986 Y126.48 I2.101 J1.016 E.01897
G1 X121.886 Y116.38 E.53318
G3 X121.476 Y116.617 I-1.652 J-2.383 E.01772
G1 X131.852 Y126.993 E.54774
G2 X131.772 Y127.562 I3.367 J.76 E.02145
G1 X121.039 Y116.828 E.56661
G3 X120.568 Y117.005 I-1.31 J-2.777 E.0188
G1 X131.76 Y128.197 E.59082
G2 X131.837 Y128.922 I4.453 J-.108 E.02725
G1 X120.048 Y117.133 E.62235
G3 X119.484 Y117.216 I-.663 J-2.531 E.02134
M73 P48 R9
G1 X132.479 Y130.211 E.686
; WIPE_START
G1 X131.064 Y128.797 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X138.517 Y130.444 Z.6 F36000
G1 X141.044 Y131.003 Z.6
G1 Z.2
G1 E.8 F1800
G1 F6300
M204 S500
G1 X141.752 Y131.71 E.03736
G1 X141.751 Y132.358 E.02418
G1 X140.897 Y131.503 E.04512
G3 X140.575 Y131.829 I-1.648 J-1.304 E.01713
G1 X141.751 Y133.006 E.06211
G1 X141.751 Y133.654 E.02418
G1 X140.226 Y132.129 E.0805
G3 X139.852 Y132.402 I-1.847 J-2.142 E.01733
G1 X141.751 Y134.301 E.10028
G1 X141.751 Y134.949 E.02418
G1 X139.439 Y132.637 E.12208
G3 X138.998 Y132.844 I-1.166 J-1.904 E.01821
G1 X141.751 Y135.597 E.14532
G1 X141.751 Y136.245 E.02418
G1 X138.524 Y133.018 E.17033
G3 X138.001 Y133.143 I-1.02 J-3.118 E.0201
G1 X141.751 Y136.892 E.19795
G1 X141.751 Y137.54 E.02418
G1 X137.432 Y133.221 E.22799
G3 X136.799 Y133.236 I-.385 J-2.878 E.02367
G1 X141.751 Y138.188 E.26138
G1 X141.751 Y138.836 E.02418
G1 X136.073 Y133.164 E.29955
G3 X135.18 Y132.913 I.699 J-4.199 E.03469
G1 X141.751 Y139.483 E.34684
G1 X141.75 Y140.131 E.02418
G1 X118.857 Y117.237 E1.20855
G3 X118.14 Y117.168 I.002 J-3.774 E.02693
G1 X141.75 Y140.779 E1.24639
G1 X141.75 Y140.929 E.0056
G1 X141.343 Y141.019 E.01558
G1 X116.902 Y116.578 E1.29024
; WIPE_START
G1 X118.316 Y117.992 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X114.484 Y114.808 Z.6 F36000
G1 Z.2
G1 E.8 F1800
G1 F6300
M204 S500
G1 X138.73 Y139.054 E1.27993
G2 X137.855 Y138.827 I-1.471 J3.874 E.03379
G1 X114.246 Y115.217 E1.24635
G1 X114.246 Y115.865 E.02418
G1 X137.139 Y138.759 E1.20855
G2 X136.511 Y138.779 I-.192 J3.869 E.02348
G1 X123.916 Y126.183 E.66491
G1 X123.967 Y126.311 E.00513
G3 X124.163 Y127.078 I-4.579 J1.578 E.0296
G1 X135.951 Y138.866 E.62226
G2 X135.436 Y138.999 I.35 J2.409 E.01988
G1 X124.239 Y127.802 E.59112
G3 X124.223 Y128.433 I-2.89 J.242 E.02363
G1 X134.963 Y139.174 E.56697
G2 X134.524 Y139.383 I.735 J2.106 E.01818
G1 X124.144 Y129.002 E.54798
G3 X124.016 Y129.522 I-2.435 J-.324 E.02002
G1 X134.115 Y139.621 E.53311
G2 X133.743 Y139.897 I1.495 J2.402 E.0173
G1 X123.847 Y130.001 E.52238
G1 X123.641 Y130.443 E.01819
G1 X133.395 Y140.197 E.51493
G2 X133.074 Y140.524 I1.33 J1.627 E.01713
G1 X123.399 Y130.849 E.51077
G3 X123.132 Y131.23 I-1.872 J-1.027 E.0174
G1 X132.784 Y140.882 E.50951
G2 X132.526 Y141.272 I1.651 J1.372 E.01749
G1 X122.832 Y131.578 E.51172
G3 X122.503 Y131.896 I-1.617 J-1.343 E.01714
M73 P49 R9
G1 X132.297 Y141.691 E.51705
G2 X132.097 Y142.138 I2.62 J1.446 E.01831
G1 X122.147 Y132.188 E.52524
G3 X121.766 Y132.455 I-1.814 J-2.181 E.01738
G1 X131.94 Y142.629 E.53708
G2 X131.827 Y143.164 I3.632 J1.048 E.02042
G1 X121.347 Y132.684 E.55323
G3 X120.898 Y132.883 I-1.131 J-1.949 E.01837
G1 X131.766 Y143.751 E.57373
G2 X131.777 Y144.41 I3.01 J.279 E.02465
G1 X120.417 Y133.05 E.59971
G3 X119.886 Y133.166 I-.977 J-3.173 E.02032
G1 X132.177 Y145.457 E.64881
; WIPE_START
G1 X130.762 Y144.043 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X138.153 Y145.95 Z.6 F36000
G1 X141.241 Y146.747 Z.6
G1 Z.2
G1 E.8 F1800
G1 F6300
M204 S500
G1 X141.75 Y147.256 E.02685
G1 X141.75 Y147.904 E.02418
G1 X141.106 Y147.26 E.03398
G1 X140.806 Y147.608 E.01715
G1 X141.709 Y148.511 E.04767
G3 X141.603 Y149.053 I-2.316 J-.174 E.02065
G1 X140.474 Y147.924 E.0596
G3 X140.115 Y148.212 I-1.496 J-1.494 E.01723
G1 X141.427 Y149.525 E.06928
G1 X141.202 Y149.948 E.01788
G1 X139.731 Y148.477 E.07763
G3 X139.31 Y148.703 I-1.588 J-2.453 E.01788
G1 X140.934 Y150.328 E.08574
G3 X140.626 Y150.668 I-1.338 J-.9 E.01718
G1 X138.857 Y148.899 E.0934
G3 X138.373 Y149.062 I-1.238 J-2.86 E.01909
G1 X140.28 Y150.969 E.10067
G3 X139.894 Y151.231 I-1.104 J-1.212 E.01747
G1 X137.839 Y149.176 E.10848
G1 X137.254 Y149.238 E.02198
G1 X139.465 Y151.449 E.11671
G3 X138.986 Y151.619 I-.948 J-1.914 E.01898
G1 X136.597 Y149.229 E.12614
G3 X135.832 Y149.113 I.335 J-4.756 E.0289
G1 X138.444 Y151.724 E.13786
G3 X137.826 Y151.754 I-.601 J-5.969 E.02309
G1 X134.852 Y148.78 E.15703
G1 X134.715 Y148.723 E.00554
G3 X132.214 Y146.142 I2.366 J-4.795 E.13679
G1 X119.305 Y133.233 E.68145
G1 X118.658 Y133.234 E.02414
G1 X137.178 Y151.754 E.97766
G1 X136.531 Y151.754 E.02418
G1 X117.905 Y133.128 E.98325
G3 X116.949 Y132.82 I1.395 J-5.965 E.03753
G1 X135.883 Y151.754 E.99951
G1 X135.235 Y151.754 E.02418
M73 P49 R8
G1 X114.497 Y131.016 E1.09476
G1 X114.246 Y131.075 E.00963
G1 X114.246 Y131.413 E.0126
G1 X134.587 Y151.754 E1.07381
G1 X133.939 Y151.754 E.02418
G1 X114.246 Y132.061 E1.03962
G1 X114.246 Y132.709 E.02418
G1 X120.524 Y138.987 E.33143
G2 X119.693 Y138.804 I-1.724 J5.844 E.03179
G1 X114.246 Y133.356 E.28756
G1 X114.246 Y134.004 E.02418
G1 X119.002 Y138.761 E.2511
G2 X118.384 Y138.791 I-.124 J3.809 E.02311
G1 X114.246 Y134.652 E.21849
G1 X114.246 Y135.3 E.02418
G1 X117.833 Y138.887 E.18937
G1 X117.329 Y139.031 E.01956
G1 X114.246 Y135.948 E.16277
G1 X114.246 Y136.596 E.02418
G1 X116.865 Y139.215 E.13826
G2 X116.435 Y139.432 I.778 J2.07 E.01803
G1 X114.246 Y137.243 E.11556
G1 X114.246 Y137.891 E.02418
G1 X116.031 Y139.677 E.09425
G2 X115.665 Y139.959 I1.535 J2.371 E.01726
G1 X114.246 Y138.539 E.07494
G1 X114.246 Y139.187 E.02418
G1 X115.325 Y140.266 E.05699
M73 P50 R8
G2 X115.009 Y140.598 I1.861 J2.091 E.01712
G1 X114.246 Y139.835 E.0403
G1 X114.246 Y140.482 E.02418
G1 X114.876 Y141.113 E.0333
; WIPE_START
G1 X114.246 Y140.482 E-.33895
G1 X114.246 Y139.835 E-.24617
G1 X114.571 Y140.16 E-.17488
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X122.029 Y141.781 Z.6 F36000
G1 X123.677 Y142.14 Z.6
G1 Z.2
G1 E.8 F1800
G1 F6300
M204 S500
G1 X133.291 Y151.754 E.50756
G1 X132.644 Y151.754 E.02418
G1 X124.194 Y143.305 E.44606
G3 X124.239 Y143.997 I-3.133 J.551 E.02596
G1 X131.996 Y151.754 E.40949
G1 X131.348 Y151.754 E.02418
G1 X124.203 Y144.61 E.37717
G3 X124.108 Y145.162 I-2.566 J-.157 E.02098
G1 X130.7 Y151.754 E.34799
G1 X130.052 Y151.754 E.02418
G1 X123.966 Y145.668 E.32129
G3 X123.785 Y146.135 I-2.215 J-.592 E.01872
G1 X129.404 Y151.754 E.29666
G1 X128.757 Y151.754 E.02418
G1 X123.572 Y146.569 E.27372
G3 X123.319 Y146.965 I-2.554 J-1.353 E.01753
G1 X128.109 Y151.754 E.25285
G1 X127.461 Y151.754 E.02418
G1 X123.041 Y147.335 E.2333
G3 X122.737 Y147.678 I-1.717 J-1.217 E.01716
G1 X126.813 Y151.754 E.21519
G1 X126.165 Y151.754 E.02418
G1 X122.402 Y147.991 E.19867
G3 X122.035 Y148.272 I-1.466 J-1.534 E.01728
G1 X125.518 Y151.754 E.18384
G1 X124.87 Y151.754 E.02418
G1 X121.645 Y148.53 E.17023
G1 X121.218 Y148.751 E.01794
G1 X124.222 Y151.754 E.15856
G1 X123.574 Y151.754 E.02418
G1 X120.757 Y148.937 E.14872
G3 X120.26 Y149.089 I-1.345 J-3.521 E.01939
G1 X122.926 Y151.754 E.14072
G1 X122.278 Y151.754 E.02418
G1 X119.718 Y149.194 E.13517
G3 X119.117 Y149.241 I-.514 J-2.719 E.02254
G1 X121.631 Y151.754 E.1327
G1 X120.983 Y151.754 E.02418
G1 X118.443 Y149.215 E.13408
G3 X117.642 Y149.061 I.877 J-6.748 E.03047
G1 X120.335 Y151.754 E.14218
G1 X119.687 Y151.754 E.02418
G1 X116.582 Y148.649 E.16393
G3 X114.683 Y146.972 I2.29 J-4.505 E.09557
G1 X114.338 Y147.054 E.01323
G1 X119.039 Y151.754 E.24816
G1 X118.391 Y151.754 E.02418
G1 X114.246 Y147.609 E.21886
G2 X114.259 Y148.27 I7.035 J.186 E.0247
G1 X117.73 Y151.741 E.18322
G1 X117.115 Y151.647 E.02322
G1 X116.929 Y151.588 E.00728
G1 X114.411 Y149.069 E.13296
G2 X115.396 Y150.702 I3.728 J-1.136 E.07192
G1 X116.219 Y151.526 E.04346
; WIPE_START
G1 X115.396 Y150.702 E-.44241
G1 X115.167 Y150.462 E-.12624
G1 X114.865 Y150.059 E-.19135
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X116.636 Y142.635 Z.6 F36000
G1 X121.206 Y123.474 Z.6
G1 Z.2
G1 E.8 F1800
G1 F6300
M204 S500
G1 X114.246 Y116.513 E.36746
G1 X114.246 Y117.161 E.02418
G1 X119.927 Y122.842 E.2999
G1 X119.786 Y122.813 E.00538
G1 X119.195 Y122.758 E.02213
G1 X114.246 Y117.809 E.26128
G1 X114.246 Y118.456 E.02418
G1 X118.563 Y122.774 E.22792
G2 X117.999 Y122.857 I.219 J3.432 E.02132
G1 X114.246 Y119.104 E.19812
G1 X114.246 Y119.752 E.02418
G1 X117.48 Y122.987 E.17074
G2 X117.003 Y123.157 I.538 J2.26 E.01896
G1 X114.246 Y120.4 E.14554
G1 X114.246 Y121.048 E.02418
G1 X116.56 Y123.363 E.1222
G2 X116.148 Y123.598 I1.229 J2.626 E.01774
G1 X114.246 Y121.696 E.10045
G1 X114.246 Y122.343 E.02418
G1 X115.774 Y123.872 E.0807
G2 X115.424 Y124.169 I1.18 J1.748 E.01719
G1 X114.246 Y122.991 E.06219
G1 X114.246 Y123.639 E.02418
G1 X115.1 Y124.493 E.04509
G1 X114.809 Y124.85 E.01719
G1 X114.04 Y124.081 E.0406
; WIPE_START
G1 X114.809 Y124.85 E-.41335
G1 X115.1 Y124.493 E-.17499
G1 X114.78 Y124.174 E-.17166
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X117.202 Y116.936 Z.6 F36000
G1 X120.464 Y107.184 Z.6
G1 Z.2
G1 E.8 F1800
G1 F6300
M204 S500
G1 X117.556 Y104.276 E.15351
G2 X117.014 Y104.381 I.284 J2.909 E.02066
G1 X119.409 Y106.777 E.12645
G2 X118.749 Y106.764 I-.386 J3.011 E.0247
G1 X116.533 Y104.548 E.11699
G2 X116.103 Y104.766 I.933 J2.374 E.01802
G1 X118.164 Y106.828 E.10883
G2 X117.631 Y106.942 I.254 J2.486 E.02041
G1 X115.714 Y105.025 E.1012
G2 X115.368 Y105.327 I3.407 J4.252 E.01714
M73 P51 R8
G1 X117.141 Y107.099 E.09357
G2 X116.686 Y107.293 I.658 J2.172 E.01847
G1 X115.063 Y105.669 E.08571
G2 X114.796 Y106.05 I1.862 J1.588 E.01739
G1 X116.269 Y107.524 E.07778
G2 X115.883 Y107.786 I2.06 J3.45 E.01742
G1 X114.572 Y106.474 E.06923
G2 X114.4 Y106.95 I2.407 J1.136 E.01892
G1 X115.522 Y108.072 E.05922
G1 X115.196 Y108.394 E.0171
G1 X114.29 Y107.488 E.04783
G2 X114.246 Y108.091 I4.366 J.624 E.02261
G1 X114.897 Y108.743 E.03438
G2 X114.683 Y109.028 I1.193 J1.115 E.01333
G1 X114.488 Y108.982 E.00748
G1 X114.04 Y108.533 E.02367
; CHANGE_LAYER
; Z_HEIGHT: 0.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6300
G1 X114.488 Y108.982 E-.241
G1 X114.683 Y109.028 E-.07611
G1 X114.897 Y108.743 E-.13547
G1 X114.325 Y108.17 E-.30743
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====





    ;updata chamber autocooling in Xth layer
    
        
            M142 P1 R30 S40 U0.7 V1.0 O45; set PLA/TPU ND0.4 chamber autocooling
        
    
    M106 P10 S178.5; set left aux fan 

;not reset fan



; update layer progress
M73 L2
M991 S0 P1 ;notify layer change


M106 S255
; open powerlost recovery
M1003 S1
M204 S10000
G17
G3 Z.6 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X141.568 Y128.502
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.543 Y128.751 E.00833
G3 X136.7 Y123.408 I-4.536 J-.755 E.68354
G1 X136.937 Y123.398 E.00787
G3 X141.598 Y128.251 I.069 J4.598 E.25038
G1 X141.575 Y128.442 E.00637
G1 X141.192 Y128.379 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.188 Y128.46 E.00248
G3 X136.726 Y123.799 I-4.181 J-.463 E.58627
G1 X136.942 Y123.79 E.00665
G3 X141.207 Y128.23 I.064 J4.206 E.21219
G1 X141.198 Y128.319 E.00276
; WIPE_START
M204 S10000
G1 X141.188 Y128.46 E-.05339
G1 X141.11 Y128.913 E-.17476
G1 X140.986 Y129.356 E-.1747
G1 X140.814 Y129.782 E-.1747
G1 X140.59 Y130.199 E-.17985
G1 X140.586 Y130.204 E-.00259
; WIPE_END
G1 E-.04 F1800
G1 X140.968 Y137.827 Z.8 F36000
G1 X141.351 Y145.48 Z.8
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.271 Y145.718 E.00834
G3 X136.7 Y139.408 I-4.264 J-1.722 E.65016
G1 X136.937 Y139.398 E.00787
G3 X141.433 Y145.242 I.069 J4.598 E.28378
G1 X141.37 Y145.423 E.00634
G1 X141.014 Y145.255 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X140.988 Y145.356 E.00321
G3 X136.726 Y139.799 I-3.981 J-1.359 E.55799
G1 X136.942 Y139.79 E.00665
G3 X141.112 Y144.913 I.064 J4.206 E.23341
G1 X141.031 Y145.197 E.00908
; WIPE_START
M204 S10000
G1 X140.988 Y145.356 E-.06251
G1 X140.814 Y145.782 E-.17474
G1 X140.59 Y146.199 E-.17985
G1 X140.337 Y146.567 E-.16959
G1 X140.04 Y146.912 E-.17331
; WIPE_END
G1 E-.04 F1800
G1 X132.43 Y147.494 Z.8 F36000
G1 X118.415 Y148.564 Z.8
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X117.943 Y148.47 E.01598
G3 X118.7 Y139.408 I1.064 J-4.474 E.43347
G1 X118.937 Y139.398 E.00787
G3 X118.475 Y148.564 I.069 J4.598 E.49923
G1 X118.462 Y148.174 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.033 Y148.089 E.01343
G3 X118.726 Y139.799 I.973 J-4.093 E.36729
G1 X118.942 Y139.79 E.00665
G3 X118.521 Y148.175 I.064 J4.206 E.423
; WIPE_START
M204 S10000
G1 X118.033 Y148.089 E-.1884
G1 X117.59 Y147.967 E-.17461
G1 X117.166 Y147.789 E-.1748
G1 X116.95 Y147.677 E-.09241
G1 X116.661 Y147.495 E-.12977
; WIPE_END
G1 E-.04 F1800
G1 X116.632 Y139.863 Z.8 F36000
G1 X116.573 Y124.091 Z.8
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X116.996 Y123.86 E.01599
G3 X118.7 Y123.408 I2.01 J4.136 E.05883
G1 X118.937 Y123.398 E.00787
G3 X116.524 Y124.125 I.069 J4.598 E.87382
G1 X116.671 Y124.494 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X116.766 Y124.436 E.0034
G3 X118.726 Y123.799 I2.241 J3.56 E.06399
G1 X118.942 Y123.79 E.00665
G3 X116.575 Y124.564 I.064 J4.206 E.73448
G1 X116.623 Y124.529 E.00182
; WIPE_START
M204 S10000
G1 X116.766 Y124.436 E-.06485
G1 X117.166 Y124.21 E-.17462
G1 X117.59 Y124.033 E-.17479
G1 X118.031 Y123.903 E-.17471
G1 X118.474 Y123.823 E-.17104
; WIPE_END
G1 E-.04 F1800
G1 X118.234 Y116.195 Z.8 F36000
G1 X117.961 Y107.518 Z.8
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X118.437 Y107.433 E.01605
G3 X118.7 Y107.408 I.57 J4.563 E.00877
G1 X118.937 Y107.398 E.00787
G3 X117.902 Y107.532 I.069 J4.598 E.92381
G1 X118.026 Y107.904 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.032 Y107.904 E.00017
G3 X118.726 Y107.799 I.975 J4.092 E.02161
G1 X118.942 Y107.79 E.00665
G3 X117.591 Y108.035 I.064 J4.206 E.7698
G1 X117.969 Y107.922 E.01212
; WIPE_START
M204 S10000
G1 X118.032 Y107.904 E-.02478
G1 X118.484 Y107.822 E-.17483
G1 X118.726 Y107.799 E-.09234
G1 X118.942 Y107.79 E-.08226
G1 X119.172 Y107.793 E-.08743
G1 X119.63 Y107.837 E-.17476
G1 X119.949 Y107.904 E-.1236
; WIPE_END
G1 E-.04 F1800
G1 X127.504 Y108.984 Z.8 F36000
G1 X141.487 Y110.983 Z.8
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.496 Y111.002 E.00068
G3 X136.7 Y107.408 I-4.49 J.995 E.74196
G1 X136.937 Y107.398 E.00787
G3 X141.361 Y110.517 I.069 J4.598 E.19196
G1 X141.472 Y110.925 E.01403
G1 X141.089 Y111.012 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.114 Y111.086 E.00241
G3 X136.726 Y107.799 I-4.107 J.91 E.62872
G1 X136.942 Y107.79 E.00665
G3 X140.99 Y110.643 I.064 J4.206 E.16267
G1 X141.073 Y110.954 E.00989
; WIPE_START
M204 S10000
G1 X141.114 Y111.086 E-.05263
G1 X141.185 Y111.541 E-.17482
G1 X141.204 Y111.77 E-.08743
G1 X141.204 Y112.23 E-.17466
G1 X141.185 Y112.459 E-.08749
G1 X141.11 Y112.913 E-.1747
G1 X141.104 Y112.934 E-.00826
; WIPE_END
G1 E-.04 F1800
G1 X141.757 Y120.538 Z.8 F36000
G1 X142.398 Y128.001 Z.8
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.398 Y147.992 E.66314
G3 X137.992 Y152.398 I-4.401 J.004 E.22961
G1 X118.008 Y152.398 E.66294
G3 X113.602 Y147.992 I-.004 J-4.401 E.22961
G1 X113.602 Y108.008 E1.32637
G3 X118.007 Y103.602 I4.401 J-.004 E.22961
G1 X138.007 Y103.602 E.66342
G3 X142.398 Y108.008 I-.01 J4.401 E.22913
G1 X142.398 Y127.941 E.66124
G1 X142.79 Y128.001 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X142.79 Y147.997 E.61441
G3 X137.997 Y152.79 I-4.793 J0 E.23134
G1 X118.003 Y152.79 E.61436
G3 X113.21 Y147.997 I0 J-4.793 E.23134
G1 X113.21 Y108.003 E1.2289
G3 X118.003 Y103.21 I4.793 J0 E.23134
G1 X138.011 Y103.21 E.6148
G3 X142.79 Y108.003 I-.014 J4.793 E.23089
G1 X142.79 Y127.941 E.61265
M204 S10000
G1 X141.985 Y127.447 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.480864
G1 F14385.403
G1 X141.966 Y127.172 E.00984
; LINE_WIDTH: 0.521177
G1 F13172.852
G1 X141.921 Y126.703 E.01838
G1 X141.713 Y126.558 F36000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42017
G1 F15000
G1 X142.065 Y126.206 E.0153
G1 X142.065 Y125.673 E.0164
G1 X141.579 Y126.158 E.0211
G2 X141.41 Y125.794 I-2.304 J.851 E.01236
G1 X142.065 Y125.139 E.02847
G1 X142.065 Y124.606 E.0164
G1 X141.224 Y125.447 E.03656
G2 X141.008 Y125.129 I-1.576 J.838 E.01183
G1 X142.065 Y124.072 E.04594
G1 X142.065 Y123.539 E.0164
G1 X140.778 Y124.826 E.05594
G2 X140.52 Y124.55 I-1.748 J1.375 E.01162
G1 X142.065 Y123.005 E.06715
G1 X142.065 Y122.472 E.0164
G1 X140.247 Y124.29 E.07904
G1 X139.956 Y124.047 E.01164
G1 X142.065 Y121.938 E.09167
G1 X142.065 Y121.405 E.0164
G1 X139.636 Y123.834 E.10559
G2 X139.301 Y123.635 I-1.411 J1.994 E.01198
G1 X142.065 Y120.871 E.12013
G1 X142.065 Y120.338 E.0164
G1 X138.936 Y123.466 E.13602
G2 X138.548 Y123.321 I-.858 J1.693 E.01276
G1 X142.065 Y119.804 E.15288
G1 X142.065 Y119.271 E.0164
G1 X138.134 Y123.202 E.17089
G2 X137.687 Y123.115 I-.62 J1.991 E.01401
G1 X142.065 Y118.737 E.1903
G1 X142.065 Y118.204 E.0164
G1 X137.2 Y123.068 E.21148
G2 X136.658 Y123.077 I-.215 J3.399 E.0167
G1 X142.065 Y117.67 E.23506
G1 X142.065 Y117.137 E.0164
G1 X136.036 Y123.166 E.2621
G2 X135.299 Y123.369 I1.306 J6.166 E.02352
G1 X142.065 Y116.603 E.29415
G1 X142.065 Y116.07 E.0164
G1 X119.064 Y139.07 E.99992
G2 X118.51 Y139.091 I-.146 J3.481 E.01707
G1 X142.065 Y115.536 E1.02402
G1 X142.065 Y115.003 E.0164
G1 X117.864 Y139.196 E1.05196
G2 X117.068 Y139.466 I.829 J3.763 E.02588
G1 X142.065 Y114.469 E1.0867
G1 X142.065 Y113.936 E.0164
G1 X113.94 Y142.061 E1.22272
G1 X113.94 Y142.355 E.00905
G1 X114.155 Y142.379 E.00665
G1 X114.832 Y141.702 E.02945
; WIPE_START
G1 X114.155 Y142.379 E-.36404
G1 X113.94 Y142.355 E-.08224
G1 X113.94 Y142.061 E-.11189
G1 X114.315 Y141.685 E-.20183
; WIPE_END
G1 E-.04 F1800
G1 X121.356 Y144.632 Z.8 F36000
G1 X139.139 Y152.073 Z.8
G1 Z.4
G1 E.8 F1800
G1 F15000
G1 X141.8 Y149.413 E.11568
G2 X142.004 Y148.674 I-3.561 J-1.385 E.02359
G1 X138.683 Y151.995 E.14438
G3 X138.085 Y152.06 I-.568 J-2.461 E.01854
G1 X142.06 Y148.085 E.1728
G2 X142.065 Y147.547 I-5.687 J-.319 E.01655
G1 X137.547 Y152.065 E.19641
G1 X137.013 Y152.065 E.0164
G1 X142.065 Y147.013 E.2196
G1 X142.065 Y146.48 E.0164
G1 X136.48 Y152.065 E.2428
G1 X135.946 Y152.065 E.0164
G1 X142.065 Y145.946 E.26599
G1 X142.065 Y145.646 E.00924
G1 X141.852 Y145.625 E.00656
G1 X141.53 Y145.947 E.01399
G3 X138.945 Y148.532 I-4.56 J-1.976 E.11508
G1 X135.413 Y152.065 E.15358
G1 X134.879 Y152.065 E.0164
G1 X138.15 Y148.794 E.14218
G3 X137.502 Y148.909 I-.847 J-2.896 E.02028
G1 X134.346 Y152.065 E.1372
G1 X133.812 Y152.065 E.0164
G1 X136.949 Y148.928 E.13635
G3 X136.441 Y148.903 I-.098 J-3.105 E.01565
G1 X133.279 Y152.065 E.13746
G1 X132.745 Y152.065 E.0164
G1 X135.985 Y148.825 E.14083
G3 X135.562 Y148.714 I.294 J-1.983 E.01346
G1 X132.212 Y152.065 E.14565
G1 X131.678 Y152.065 E.0164
G1 X135.167 Y148.576 E.15168
G3 X134.795 Y148.414 I.763 J-2.266 E.01248
G1 X131.145 Y152.065 E.1587
G1 X130.611 Y152.065 E.0164
G1 X134.454 Y148.222 E.16708
G3 X134.129 Y148.013 I.796 J-1.601 E.0119
G1 X130.078 Y152.065 E.17613
G1 X129.544 Y152.065 E.0164
G1 X133.831 Y147.778 E.18638
G3 X133.553 Y147.523 I1.023 J-1.396 E.01163
G1 X129.011 Y152.065 E.19746
G1 X128.477 Y152.065 E.0164
G1 X133.291 Y147.251 E.20928
G1 X133.052 Y146.957 E.01166
G1 X127.944 Y152.065 E.22207
G1 X127.41 Y152.065 E.0164
G1 X132.837 Y146.638 E.23591
G3 X132.64 Y146.301 I1.439 J-1.064 E.01202
G1 X126.877 Y152.065 E.25057
G1 X126.343 Y152.065 E.0164
G1 X132.464 Y145.944 E.2661
G1 X132.32 Y145.555 E.01276
G1 X125.81 Y152.065 E.28303
G1 X125.276 Y152.065 E.0164
G1 X132.204 Y145.137 E.30118
G3 X132.12 Y144.688 I2.005 J-.609 E.01408
G1 X124.743 Y152.065 E.32071
G1 X124.209 Y152.065 E.0164
G1 X132.07 Y144.204 E.34175
G3 X132.079 Y143.662 I3.303 J-.218 E.01669
G1 X123.676 Y152.065 E.36532
G1 X123.142 Y152.065 E.0164
G1 X132.157 Y143.05 E.39191
G3 X132.363 Y142.31 I4.618 J.89 E.02365
G1 X122.609 Y152.065 E.42409
G1 X122.075 Y152.065 E.0164
G1 X142.065 Y132.075 E.86904
G1 X142.065 Y132.609 E.0164
M73 P52 R8
G1 X135.308 Y139.365 E.29375
G1 X135.347 Y139.349 E.0013
G3 X136.042 Y139.164 I1.188 J3.073 E.02216
G1 X142.065 Y133.142 E.26182
G1 X142.065 Y133.676 E.0164
G1 X136.664 Y139.077 E.2348
G3 X137.205 Y139.068 I.889 J41.133 E.01665
G1 X142.065 Y134.209 E.21125
G1 X142.065 Y134.743 E.0164
G1 X137.692 Y139.115 E.19009
G3 X138.138 Y139.203 I-.176 J2.079 E.014
G1 X142.065 Y135.276 E.1707
G1 X142.065 Y135.81 E.0164
G1 X138.552 Y139.322 E.1527
G3 X138.94 Y139.468 I-.471 J1.838 E.01275
G1 X142.065 Y136.343 E.13586
G1 X142.065 Y136.877 E.0164
G1 X139.305 Y139.637 E.11999
G3 X139.639 Y139.836 I-1.077 J2.19 E.01198
G1 X142.065 Y137.41 E.10545
G1 X142.065 Y137.944 E.0164
G1 X139.959 Y140.049 E.09155
G1 X140.249 Y140.292 E.01164
G1 X142.065 Y138.477 E.07892
G1 X142.065 Y139.011 E.0164
G1 X140.523 Y140.553 E.06703
G3 X140.78 Y140.829 I-1.489 J1.647 E.01162
G1 X142.065 Y139.544 E.05584
G1 X142.065 Y140.078 E.0164
G1 X141.01 Y141.132 E.04585
G3 X141.226 Y141.45 I-1.353 J1.149 E.01183
G1 X142.065 Y140.611 E.03648
G1 X142.065 Y141.145 E.0164
G1 X141.412 Y141.798 E.02839
G3 X141.575 Y142.168 I-1.602 J.931 E.01246
G1 X142.065 Y141.678 E.02127
G1 X142.065 Y142.212 E.0164
G1 X141.719 Y142.558 E.01504
G1 X141.921 Y142.703 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521165
G1 F13173.18
G1 X141.966 Y143.172 E.01838
; LINE_WIDTH: 0.480864
G1 F14385.426
G1 X141.985 Y143.447 E.00984
; LINE_WIDTH: 0.44258
G1 F15000
G1 X142 Y143.995 E.01783
G1 X141.985 Y144.541 E.01781
; LINE_WIDTH: 0.479226
G1 F14439.426
G1 X141.967 Y144.815 E.00975
; LINE_WIDTH: 0.520595
G1 F13188.903
G1 X141.921 Y145.297 E.01885
G1 X141.173 Y130.299 F36000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42017
G1 F15000
G1 X142.003 Y129.469 E.03606
G1 X141.921 Y129.297 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.5206
G1 F13188.755
G1 X141.967 Y128.815 E.01885
; LINE_WIDTH: 0.479245
G1 F14438.799
G1 X141.985 Y128.541 E.00976
; LINE_WIDTH: 0.44258
G1 F15000
G1 X142 Y127.995 E.01781
G1 X141.985 Y127.447 E.01783
; WIPE_START
G1 X142 Y127.995 E-.38024
G1 X141.985 Y128.541 E-.37976
; WIPE_END
G1 E-.04 F1800
G1 X134.628 Y126.513 Z.8 F36000
G1 X132.69 Y125.978 Z.8
G1 Z.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42017
G1 F15000
G1 X119.565 Y139.103 E.57058
G3 X120.023 Y139.179 I-.116 J2.124 E.01429
G1 X132.159 Y127.043 E.52759
G2 X132.081 Y127.596 I3.336 J.752 E.01719
G1 X132.079 Y127.656 E.00185
G1 X120.447 Y139.288 E.50569
G3 X120.844 Y139.425 I-.426 J1.875 E.01292
G1 X132.07 Y128.199 E.48805
G2 X132.119 Y128.683 I2.971 J-.057 E.01498
G1 X121.211 Y139.591 E.4742
G3 X121.556 Y139.78 I-2.068 J4.166 E.01208
G1 X132.203 Y129.133 E.46288
G2 X132.318 Y129.551 I1.964 J-.318 E.01336
G1 X121.876 Y139.993 E.45399
G3 X122.174 Y140.229 I-.934 J1.487 E.0117
G1 X132.463 Y129.94 E.44731
G2 X132.638 Y130.298 I1.716 J-.622 E.01228
G1 X122.454 Y140.482 E.44274
G1 X122.716 Y140.754 E.0116
G1 X132.835 Y130.635 E.43991
G2 X133.049 Y130.954 I1.557 J-.818 E.01184
G1 X122.953 Y141.05 E.43891
G1 X123.17 Y141.366 E.0118
G1 X133.289 Y131.248 E.43989
G2 X133.55 Y131.52 I1.372 J-1.057 E.01162
G1 X123.363 Y141.707 E.44288
G3 X123.535 Y142.068 I-1.56 J.967 E.01233
G1 X133.828 Y131.775 E.44748
G1 X134.126 Y132.011 E.01168
G1 X123.685 Y142.452 E.45393
G1 X123.802 Y142.869 E.0133
G1 X134.451 Y132.22 E.46298
G2 X134.792 Y132.412 I1.379 J-2.037 E.01205
G1 X123.883 Y143.321 E.47424
G3 X123.929 Y143.809 I-3.503 J.572 E.01508
G1 X135.163 Y132.574 E.48842
G2 X135.553 Y132.718 I1.068 J-2.302 E.01279
G1 X123.922 Y144.349 E.50568
G3 X123.835 Y144.969 I-3.818 J-.216 E.01926
G1 X135.981 Y132.824 E.52802
G2 X136.441 Y132.897 I.565 J-2.061 E.01435
G1 X123.315 Y146.023 E.57064
G1 X121.372 Y152.234 F36000
G1 F15000
G1 X142.065 Y131.542 E.89961
G1 X142.065 Y131.008 E.0164
G1 X121.008 Y152.065 E.91543
G1 X120.475 Y152.065 E.0164
G1 X142.065 Y130.475 E.93862
G1 X142.065 Y129.941 E.0164
G1 X119.941 Y152.065 E.96181
G1 X119.407 Y152.065 E.0164
G1 X138.937 Y132.535 E.84902
G3 X138.142 Y132.797 I-1.694 J-3.814 E.02576
G1 X118.874 Y152.065 E.83767
G1 X118.34 Y152.065 E.0164
G1 X137.502 Y132.903 E.83304
G3 X136.943 Y132.928 I-.394 J-2.534 E.01723
G1 X117.816 Y152.055 E.83153
G3 X117.333 Y152.005 I.019 J-2.548 E.01497
G1 X120.718 Y148.62 E.14718
G3 X119.966 Y148.839 I-2.163 J-6.037 E.0241
G1 X116.902 Y151.902 E.13319
G3 X116.499 Y151.772 I.343 J-1.75 E.01306
G1 X119.35 Y148.921 E.12392
G3 X118.811 Y148.927 I-.3 J-3.277 E.01658
G1 X116.137 Y151.601 E.11626
G3 X115.793 Y151.412 I.603 J-1.505 E.01211
G1 X118.319 Y148.885 E.10983
G1 X117.867 Y148.804 E.01413
G1 X115.481 Y151.189 E.10369
G1 X115.202 Y150.935 E.01159
G1 X117.454 Y148.683 E.09791
G3 X117.069 Y148.535 I.482 J-1.831 E.01272
G1 X114.942 Y150.662 E.09248
G1 X114.7 Y150.37 E.01165
G1 X116.704 Y148.366 E.08709
G3 X116.369 Y148.168 I1.077 J-2.197 E.01198
G1 X114.497 Y150.04 E.08139
G3 X114.314 Y149.689 I1.129 J-.81 E.0122
G1 X116.051 Y147.952 E.07553
G1 X115.753 Y147.716 E.01168
G1 X114.156 Y149.314 E.06946
G1 X114.043 Y148.893 E.01339
G1 X115.483 Y147.453 E.06259
G3 X115.228 Y147.174 I1.147 J-1.299 E.01163
G1 X113.97 Y148.433 E.05473
G3 X113.94 Y147.929 I2.096 J-.374 E.01557
G1 X114.991 Y146.878 E.04569
G1 X114.782 Y146.554 E.01186
G1 X113.94 Y147.395 E.03659
G1 X113.94 Y146.862 E.0164
G1 X114.589 Y146.213 E.02821
G3 X114.426 Y145.842 I2.242 J-1.204 E.01246
G1 X113.94 Y146.328 E.02114
G1 X113.94 Y145.795 E.0164
G1 X114.301 Y145.434 E.01567
G1 X114.083 Y145.294 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.53348
G1 F12842.467
G1 X114.046 Y144.965 E.0132
; LINE_WIDTH: 0.501771
G1 F13729.957
G1 X114.024 Y144.69 E.01033
; LINE_WIDTH: 0.448222
G1 F15000
G1 X114.001 Y144.131 E.01848
G1 X114.023 Y143.322 E.02674
; LINE_WIDTH: 0.499813
G1 F13788.793
G1 X114.045 Y143.046 E.01029
; LINE_WIDTH: 0.533332
G1 F12846.349
G1 X114.083 Y142.706 E.01367
G1 X113.77 Y141.697 F36000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42017
G1 F15000
G1 X138.923 Y116.544 E1.09352
G3 X138.135 Y116.798 I-2.281 J-5.716 E.02547
G1 X113.94 Y140.994 E1.05189
G1 X113.939 Y140.46 E.0164
G1 X137.496 Y116.904 E1.02411
G3 X136.938 Y116.928 I-.391 J-2.531 E.01721
G1 X113.939 Y139.927 E.99985
G1 X113.939 Y139.393 E.0164
G1 X120.704 Y132.629 E.2941
G3 X119.966 Y132.833 I-1.301 J-3.26 E.02359
G1 X113.939 Y138.86 E.26201
G1 X113.939 Y138.327 E.0164
G1 X119.348 Y132.918 E.23514
G3 X118.806 Y132.926 I-.31 J-2.466 E.0167
G1 X113.939 Y137.793 E.21157
G1 X113.939 Y137.26 E.0164
G1 X118.317 Y132.882 E.19033
G3 X117.868 Y132.797 I.162 J-2.087 E.01407
G1 X113.939 Y136.726 E.17082
G1 X113.939 Y136.193 E.0164
G1 X117.448 Y132.684 E.15256
G3 X117.065 Y132.533 I.723 J-2.404 E.01267
G1 X113.939 Y135.659 E.13591
G1 X113.939 Y135.126 E.0164
G1 X116.7 Y132.365 E.12005
G3 X116.365 Y132.166 I1.076 J-2.192 E.01198
G1 X113.939 Y134.592 E.1055
G1 X113.939 Y134.059 E.0164
G1 X116.048 Y131.949 E.09171
G1 X115.75 Y131.714 E.01168
G1 X113.939 Y133.526 E.07877
G1 X113.939 Y132.992 E.0164
G1 X115.48 Y131.451 E.06701
G3 X115.226 Y131.171 I1.149 J-1.298 E.01163
G1 X113.938 Y132.459 E.05598
G1 X113.938 Y131.925 E.0164
G1 X114.989 Y130.874 E.04568
G1 X114.78 Y130.55 E.01186
G1 X113.938 Y131.392 E.03658
G1 X113.938 Y130.858 E.0164
G1 X114.587 Y130.209 E.02821
G3 X114.425 Y129.838 I2.235 J-1.199 E.01247
G1 X113.938 Y130.325 E.02116
G1 X113.938 Y129.791 E.0164
G1 X114.295 Y129.435 E.0155
G1 X114.083 Y129.294 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.53348
G1 F12842.467
G1 X114.046 Y128.965 E.0132
; LINE_WIDTH: 0.501771
G1 F13729.957
G1 X114.024 Y128.69 E.01033
; LINE_WIDTH: 0.448221
G1 F15000
G1 X114.001 Y128.131 E.01848
G1 X114.023 Y127.322 E.02674
; LINE_WIDTH: 0.499693
G1 F13792.419
G1 X114.045 Y127.048 E.01023
; LINE_WIDTH: 0.533071
G1 F12853.191
G1 X114.083 Y126.706 E.01372
G1 X113.768 Y125.694 F36000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42017
G1 F15000
G1 X135.526 Y103.936 E.94592
G1 X134.992 Y103.936 E.0164
G1 X113.937 Y124.99 E.91535
G1 X113.937 Y124.457 E.0164
G1 X134.459 Y103.936 E.89216
G1 X133.925 Y103.936 E.0164
G1 X113.937 Y123.924 E.86897
G1 X113.937 Y123.39 E.0164
G1 X120.696 Y116.631 E.29384
G3 X119.959 Y116.835 I-1.296 J-3.257 E.02355
G1 X113.937 Y122.857 E.2618
G1 X113.937 Y122.323 E.0164
G1 X119.342 Y116.919 E.23497
G3 X118.8 Y116.926 I-.307 J-2.464 E.01668
G1 X113.937 Y121.79 E.21143
G1 X113.937 Y121.256 E.0164
G1 X118.312 Y116.881 E.19021
G3 X117.864 Y116.796 I.164 J-2.083 E.01406
G1 X113.937 Y120.723 E.17072
G1 X113.937 Y120.189 E.0164
G1 X117.444 Y116.682 E.15248
G3 X117.061 Y116.532 I.725 J-2.404 E.01266
G1 X113.937 Y119.656 E.13584
G1 X113.937 Y119.123 E.0164
G1 X116.697 Y116.363 E.11998
G3 X116.362 Y116.164 I1.079 J-2.193 E.01198
G1 X113.937 Y118.589 E.10545
G1 X113.937 Y118.056 E.0164
G1 X116.045 Y115.947 E.09167
G1 X115.747 Y115.711 E.01168
G1 X113.937 Y117.522 E.07873
G1 X113.936 Y116.989 E.0164
G1 X115.477 Y115.448 E.06698
G3 X115.224 Y115.168 I1.148 J-1.295 E.01163
G1 X113.936 Y116.455 E.05596
G1 X113.936 Y115.922 E.0164
G1 X114.987 Y114.871 E.04568
G1 X114.778 Y114.547 E.01186
G1 X113.936 Y115.388 E.03658
G1 X113.936 Y114.855 E.0164
G1 X114.585 Y114.206 E.02822
G3 X114.423 Y113.835 I2.219 J-1.19 E.01247
G1 X113.936 Y114.322 E.02117
G1 X113.936 Y113.788 E.0164
G1 X114.289 Y113.436 E.01532
G1 X114.083 Y113.294 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.53348
G1 F12842.467
G1 X114.046 Y112.965 E.0132
; LINE_WIDTH: 0.501771
G1 F13729.957
G1 X114.024 Y112.69 E.01033
; LINE_WIDTH: 0.448222
G1 F15000
G1 X114.001 Y112.131 E.01848
G1 X114.023 Y111.322 E.02674
; LINE_WIDTH: 0.499813
G1 F13788.793
G1 X114.045 Y111.046 E.01029
; LINE_WIDTH: 0.53333
G1 F12846.392
G1 X114.083 Y110.706 E.01367
G1 X113.766 Y109.69 F36000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42017
G1 F15000
G1 X119.521 Y103.935 E.25019
G1 X118.987 Y103.935 E.0164
G1 X113.935 Y108.987 E.21962
G1 X113.935 Y108.454 E.0164
G1 X118.454 Y103.935 E.19643
G2 X117.916 Y103.94 I-.219 J5.708 E.01655
G1 X113.94 Y107.916 E.17283
G3 X113.996 Y107.326 I3.1 J-.005 E.01822
G1 X117.317 Y104.005 E.14442
G2 X116.595 Y104.194 I.297 J2.608 E.02305
G1 X114.2 Y106.589 E.1041
G1 X114.303 Y106.312 E.00907
G3 X115.192 Y105.063 I3.912 J1.842 E.0474
G1 X115.959 Y104.296 E.03333
G1 X114.846 Y109.677 F36000
G1 F15000
G1 X114.145 Y110.378 E.03049
G1 X113.936 Y110.355 E.00648
G1 X113.936 Y110.054 E.00924
G1 X120.054 Y103.935 E.26601
G1 X120.588 Y103.935 E.0164
G1 X117.05 Y107.473 E.15381
G3 X117.859 Y107.198 I1.658 J3.547 E.02631
G1 X121.121 Y103.935 E.14184
G1 X121.655 Y103.935 E.0164
G1 X118.498 Y107.092 E.13723
G3 X119.054 Y107.07 I.414 J3.465 E.0171
G1 X122.188 Y103.935 E.13628
G1 X122.722 Y103.935 E.0164
G1 X119.555 Y107.102 E.13766
G3 X120.014 Y107.177 I-.111 J2.128 E.01432
G1 X123.255 Y103.935 E.14091
G1 X123.789 Y103.935 E.0164
G1 X120.439 Y107.285 E.14563
G3 X120.836 Y107.421 I-.422 J1.878 E.01294
G1 X124.322 Y103.935 E.15155
G1 X124.856 Y103.935 E.0164
G1 X121.204 Y107.587 E.15876
G3 X121.549 Y107.776 I-2.091 J4.242 E.01209
G1 X125.389 Y103.935 E.16695
G1 X125.923 Y103.935 E.0164
G1 X121.869 Y107.989 E.17623
G3 X122.168 Y108.224 I-.931 J1.49 E.0117
G1 X126.456 Y103.935 E.18645
G1 X126.99 Y103.935 E.0164
G1 X122.449 Y108.476 E.1974
G1 X122.711 Y108.748 E.0116
G1 X127.523 Y103.935 E.20923
G1 X128.057 Y103.935 E.0164
G1 X122.949 Y109.043 E.22206
G1 X123.166 Y109.36 E.0118
G1 X128.59 Y103.935 E.23583
G1 X129.124 Y103.936 E.0164
G1 X123.359 Y109.7 E.25061
G3 X123.532 Y110.061 I-1.556 J.969 E.01232
G1 X129.657 Y103.936 E.26628
G1 X130.191 Y103.936 E.0164
G1 X123.682 Y110.444 E.28295
G1 X123.799 Y110.861 E.0133
G1 X130.724 Y103.936 E.30106
G1 X131.258 Y103.936 E.0164
G1 X123.882 Y111.312 E.32067
G3 X123.929 Y111.798 I-3.57 J.59 E.01504
G1 X131.791 Y103.936 E.34182
G1 X132.325 Y103.936 E.0164
G1 X123.923 Y112.338 E.36528
G3 X123.837 Y112.956 I-3.808 J-.209 E.01922
M73 P53 R8
G1 X132.858 Y103.936 E.39218
G1 X133.392 Y103.936 E.0164
G1 X123.324 Y114.004 E.43772
G1 X132.694 Y109.969 F36000
G1 F15000
G1 X119.56 Y123.102 E.57098
G3 X120.018 Y123.178 I-.114 J2.127 E.01431
G1 X132.16 Y111.036 E.52787
G1 X132.079 Y111.651 E.01907
G1 X120.443 Y123.287 E.50587
G3 X120.84 Y123.423 I-.424 J1.877 E.01293
G1 X132.071 Y112.193 E.48824
G1 X132.112 Y112.684 E.01517
G1 X121.208 Y123.589 E.47407
G3 X121.552 Y123.778 I-2.077 J4.201 E.01208
G1 X132.199 Y113.131 E.46285
G2 X132.319 Y113.545 I1.944 J-.34 E.01326
G1 X121.872 Y123.991 E.45415
G3 X122.171 Y124.227 I-.932 J1.488 E.0117
G1 X132.465 Y113.932 E.44756
G2 X132.633 Y114.297 I2.308 J-.839 E.01238
G1 X122.452 Y124.479 E.44264
G1 X122.713 Y124.751 E.0116
G1 X132.832 Y114.632 E.43993
G2 X133.047 Y114.951 I1.56 J-.817 E.01184
G1 X122.951 Y125.046 E.4389
G1 X123.168 Y125.363 E.0118
G1 X133.286 Y115.245 E.43988
G2 X133.547 Y115.517 I1.373 J-1.055 E.01162
G1 X123.361 Y125.704 E.44284
G3 X123.534 Y126.064 I-1.558 J.968 E.01232
G1 X133.825 Y115.773 E.44741
G1 X134.123 Y116.009 E.01168
G1 X123.684 Y126.448 E.45385
G1 X123.8 Y126.865 E.01331
G1 X134.448 Y116.217 E.46289
G2 X134.788 Y116.411 I1.377 J-2.031 E.01204
G1 X123.883 Y127.316 E.47412
G3 X123.929 Y127.804 I-3.529 J.58 E.01506
G1 X135.16 Y116.573 E.48826
G2 X135.549 Y116.716 I1.069 J-2.298 E.01278
G1 X123.92 Y128.345 E.50557
G3 X123.835 Y128.965 I-2.864 J-.081 E.01926
G1 X135.977 Y116.823 E.52787
G2 X136.436 Y116.896 I.566 J-2.055 E.01434
G1 X123.32 Y130.013 E.57023
; WIPE_START
G1 X124.734 Y128.599 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X117.412 Y126.446 Z.8 F36000
G1 X114.839 Y125.689 Z.8
G1 Z.4
G1 E.8 F1800
G1 F15000
G1 X114.15 Y126.378 E.02997
G1 X113.938 Y126.355 E.00657
G1 X113.938 Y126.057 E.00915
G1 X136.059 Y103.936 E.96173
G1 X136.593 Y103.936 E.0164
G1 X117.059 Y123.469 E.84922
G3 X117.864 Y123.196 I1.646 J3.532 E.02619
G1 X137.126 Y103.936 E.83738
G1 X137.66 Y103.936 E.0164
G1 X118.504 Y123.091 E.83278
G3 X119.059 Y123.07 I.411 J3.46 E.01709
G1 X138.184 Y103.945 E.83147
G3 X138.668 Y103.995 I-.022 J2.567 E.01496
G1 X135.29 Y107.373 E.14687
G3 X136.029 Y107.167 I2.019 J5.812 E.02362
G1 X139.105 Y104.091 E.13373
G3 X139.505 Y104.225 I-.503 J2.158 E.01297
G1 X136.652 Y107.078 E.12402
G3 X137.195 Y107.068 I.33 J3.399 E.01671
G1 X139.871 Y104.392 E.11633
G3 X140.208 Y104.589 I-.854 J1.856 E.01201
G1 X137.682 Y107.114 E.10979
G3 X138.129 Y107.201 I-.171 J2.08 E.01402
G1 X140.519 Y104.811 E.10389
G1 X140.805 Y105.059 E.01162
G1 X138.544 Y107.319 E.09828
G3 X138.932 Y107.465 I-.468 J1.841 E.01277
G1 X141.065 Y105.332 E.09272
G3 X141.301 Y105.63 I-1.464 J1.399 E.01169
G1 X139.298 Y107.633 E.08707
G3 X139.633 Y107.831 I-1.076 J2.195 E.01198
G1 X141.51 Y105.954 E.08163
G3 X141.693 Y106.305 I-1.755 J1.137 E.01218
G1 X139.953 Y108.045 E.07566
G3 X140.244 Y108.288 I-.968 J1.455 E.01167
G1 X141.845 Y106.686 E.06962
G3 X141.96 Y107.105 I-1.694 J.688 E.01338
G1 X140.517 Y108.547 E.0627
G3 X140.775 Y108.823 I-1.487 J1.65 E.01162
G1 X142.036 Y107.562 E.05482
G3 X142.065 Y108.067 I-6.976 J.642 E.01556
G1 X141.006 Y109.126 E.04604
G3 X141.222 Y109.443 I-1.349 J1.15 E.01183
G1 X142.065 Y108.601 E.03664
G1 X142.065 Y109.134 E.0164
G1 X141.408 Y109.791 E.02855
G3 X141.572 Y110.16 I-1.601 J.935 E.01245
G1 X142.065 Y109.668 E.02141
G1 X142.065 Y110.201 E.0164
G1 X141.707 Y110.559 E.01556
G1 X141.921 Y110.703 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521175
G1 F13172.904
G1 X141.966 Y111.172 E.01838
; LINE_WIDTH: 0.480864
G1 F14385.426
G1 X141.985 Y111.447 E.00984
; LINE_WIDTH: 0.44258
G1 F15000
G1 X142 Y111.995 E.01783
G1 X141.985 Y112.541 E.01781
; LINE_WIDTH: 0.479226
G1 F14439.426
G1 X141.967 Y112.815 E.00975
; LINE_WIDTH: 0.520595
G1 F13188.903
G1 X141.921 Y113.297 E.01885
G1 X141.998 Y113.469 F36000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42017
G1 F15000
G1 X141.181 Y114.286 E.03553
; CHANGE_LAYER
; Z_HEIGHT: 0.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X141.998 Y113.469 E-.76
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L3
M991 S0 P2 ;notify layer change


G17
G3 Z.8 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X141.571 Y128.522
G1 Z.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.497 Y128.999 E.01599
G3 X136.709 Y123.407 I-4.491 J-.999 E.67601
G3 X137.189 Y123.402 I.294 J4.393 E.01591
G3 X141.583 Y128.464 I-.183 J4.598 E.24912
G1 X141.189 Y128.412 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.195 Y128.46 E.00149
G3 X136.735 Y123.799 I-4.184 J-.462 E.58677
G1 X136.942 Y123.79 E.00638
G3 X141.214 Y128.23 I.068 J4.208 E.21237
G1 X141.197 Y128.353 E.0038
; WIPE_START
M204 S10000
G1 X141.195 Y128.46 E-.04088
G1 X141.11 Y128.913 E-.1749
G1 X140.986 Y129.355 E-.17471
G1 X140.814 Y129.782 E-.17477
G1 X140.597 Y130.188 E-.17478
G1 X140.567 Y130.231 E-.01997
; WIPE_END
G1 E-.04 F1800
G1 X140.932 Y122.607 Z1 F36000
G1 X141.487 Y110.983 Z1
G1 Z.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.497 Y111.001 E.00068
G3 X136.709 Y107.407 I-4.492 J.998 E.7428
G3 X137.189 Y107.402 I.294 J4.393 E.01591
G3 X141.362 Y110.518 I-.183 J4.598 E.18366
G1 X141.472 Y110.925 E.01399
G1 X141.086 Y111.003 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.12 Y111.085 E.00271
G3 X136.735 Y107.799 I-4.109 J.914 E.62928
G1 X136.942 Y107.79 E.00638
G3 X140.995 Y110.642 I.068 J4.208 E.1628
G1 X141.072 Y110.945 E.00961
; WIPE_START
M204 S10000
G1 X141.12 Y111.085 E-.05624
G1 X141.185 Y111.541 E-.1749
G1 X141.204 Y111.77 E-.0875
G1 X141.204 Y112.23 E-.17465
G1 X141.185 Y112.459 E-.08749
G1 X141.11 Y112.913 E-.17466
G1 X141.107 Y112.924 E-.00455
; WIPE_END
G1 E-.04 F1800
G1 X133.674 Y111.188 Z1 F36000
G1 X117.961 Y107.518 Z1
G1 Z.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X118.437 Y107.433 E.01605
G3 X118.709 Y107.407 I.568 J4.566 E.00907
G3 X119.189 Y107.402 I.294 J4.393 E.01591
G3 X117.902 Y107.532 I-.183 J4.598 E.91599
G1 X118.019 Y107.907 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.032 Y107.905 E.00041
G3 X118.735 Y107.799 I.979 J4.094 E.02188
G1 X118.942 Y107.79 E.00638
G3 X117.591 Y108.036 I.068 J4.208 E.77023
G1 X117.961 Y107.924 E.01188
; WIPE_START
M204 S10000
G1 X118.032 Y107.905 E-.02774
G1 X118.484 Y107.822 E-.17481
G1 X118.735 Y107.799 E-.09572
G1 X118.942 Y107.79 E-.07887
G1 X119.172 Y107.793 E-.08742
G1 X119.63 Y107.837 E-.17476
G1 X119.941 Y107.902 E-.12068
; WIPE_END
G1 E-.04 F1800
G1 X118.373 Y115.372 Z1 F36000
G1 X116.539 Y124.112 Z1
G1 Z.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X116.557 Y124.104 E.00066
G3 X118.709 Y123.407 I2.449 J3.896 E.07581
G3 X119.189 Y123.402 I.294 J4.393 E.01591
G3 X116.147 Y124.394 I-.183 J4.598 E.85063
G1 X116.49 Y124.147 E.01402
G1 X116.691 Y124.484 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X116.767 Y124.438 E.00273
G3 X118.735 Y123.799 I2.244 J3.561 E.06425
G1 X118.942 Y123.79 E.00638
G3 X116.392 Y124.704 I.068 J4.208 E.72787
G1 X116.643 Y124.52 E.00955
; WIPE_START
M204 S10000
G1 X116.767 Y124.438 E-.05646
G1 X117.166 Y124.21 E-.17465
G1 X117.59 Y124.033 E-.17466
G1 X118.031 Y123.903 E-.17482
G1 X118.484 Y123.822 E-.17487
G1 X118.496 Y123.821 E-.00454
; WIPE_END
G1 E-.04 F1800
G1 X118.401 Y131.452 Z1 F36000
G1 X118.188 Y148.523 Z1
G1 Z.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X117.942 Y148.476 E.00834
G3 X118.709 Y139.407 I1.064 J-4.477 E.43406
G3 X119.189 Y139.402 I.294 J4.393 E.01591
G3 X118.436 Y148.565 I-.183 J4.598 E.49238
G1 X118.247 Y148.533 E.00634
G1 X118.457 Y148.169 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.257 Y148.14 E.0062
G3 X118.735 Y139.799 I.754 J-4.141 E.37454
G1 X118.942 Y139.79 E.00638
G3 X118.713 Y148.197 I.068 J4.208 E.41757
G1 X118.516 Y148.175 E.00608
; WIPE_START
M204 S10000
G1 X118.257 Y148.14 E-.09941
G1 X117.808 Y148.038 E-.17484
G1 X117.569 Y147.959 E-.09572
G1 X117.166 Y147.79 E-.16622
G1 X116.764 Y147.567 E-.17472
G1 X116.658 Y147.492 E-.0491
; WIPE_END
G1 E-.04 F1800
G1 X124.259 Y146.801 Z1 F36000
G1 X141.425 Y145.24 Z1
G1 Z.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.361 Y145.483 E.00834
G3 X136.709 Y139.407 I-4.355 J-1.484 E.65931
G3 X137.189 Y139.402 I.294 J4.393 E.01591
G3 X141.497 Y144.999 I-.183 J4.598 E.26709
G1 X141.442 Y145.182 E.00637
G1 X141.015 Y145.251 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X140.914 Y145.574 E.01042
G3 X136.735 Y139.799 I-3.903 J-1.576 E.55136
G1 X136.942 Y139.79 E.00638
G3 X141.063 Y145.138 I.068 J4.208 E.24072
G1 X141.038 Y145.196 E.00191
; WIPE_START
M204 S10000
G1 X140.914 Y145.574 E-.15154
G1 X140.711 Y145.988 E-.1749
G1 X140.597 Y146.188 E-.08747
G1 X140.337 Y146.567 E-.17469
G1 X140.043 Y146.909 E-.17141
; WIPE_END
G1 E-.04 F1800
G1 X140.986 Y139.335 Z1 F36000
G1 X142.398 Y128.002 Z1
G1 Z.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.398 Y147.992 E.66312
G3 X137.992 Y152.398 I-4.401 J.004 E.22961
G1 X118.008 Y152.398 E.66294
G3 X113.602 Y147.992 I-.004 J-4.401 E.22961
G1 X113.602 Y108.008 E1.32637
G3 X118.007 Y103.602 I4.401 J-.004 E.22961
G1 X138.016 Y103.603 E.66373
G3 X142.398 Y108.008 I-.019 J4.4 E.22881
G1 X142.398 Y127.942 E.66126
G1 X142.79 Y128.002 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X142.79 Y147.997 E.61439
G3 X137.997 Y152.79 I-4.793 J0 E.23134
G1 X118.003 Y152.79 E.61436
G3 X113.21 Y147.997 I0 J-4.793 E.23134
G1 X113.21 Y108.003 E1.2289
G3 X118.003 Y103.21 I4.793 J0 E.23134
G1 X138.021 Y103.211 E.61509
G3 X142.79 Y108.003 I-.023 J4.792 E.2306
G1 X142.79 Y127.942 E.61267
M204 S10000
G1 X141.985 Y127.447 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y127.995 E.01784
G1 X141.985 Y128.541 E.01781
; LINE_WIDTH: 0.479235
G1 F14439.127
G1 X141.967 Y128.815 E.00975
; LINE_WIDTH: 0.520592
G1 F13188.985
G1 X141.921 Y129.297 E.01885
G1 X141.718 Y129.442 F36000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4201
G1 F15000
G1 X142.065 Y129.789 E.01507
G1 X142.065 Y130.322 E.01639
G1 X141.575 Y129.833 E.02128
G3 X141.411 Y130.202 I-1.768 J-.562 E.01245
G1 X142.065 Y130.856 E.02839
G1 X142.065 Y131.389 E.01639
G1 X141.225 Y130.55 E.03648
G3 X141.01 Y130.868 I-1.554 J-.823 E.01183
G1 X142.065 Y131.923 E.04585
G1 X142.065 Y132.456 E.01639
G1 X140.777 Y131.168 E.05599
G3 X140.526 Y131.451 I-1.927 J-1.454 E.01163
G1 X142.065 Y132.989 E.06688
G1 X142.065 Y133.523 E.01639
G1 X140.249 Y131.708 E.0789
G1 X139.959 Y131.95 E.01164
G1 X142.065 Y134.056 E.09153
G1 X142.065 Y134.59 E.01639
G1 X139.639 Y132.164 E.10543
G3 X139.301 Y132.359 I-1.057 J-1.444 E.01203
G1 X142.065 Y135.123 E.12014
G1 X142.065 Y135.656 E.01639
G1 X138.942 Y132.534 E.13574
G1 X138.557 Y132.682 E.01268
G1 X142.065 Y136.19 E.15246
G1 X142.065 Y136.723 E.01639
G1 X138.139 Y132.797 E.17065
G3 X137.693 Y132.885 I-.966 J-3.735 E.01397
G1 X142.065 Y137.257 E.19003
G1 X142.065 Y137.79 E.01639
G1 X137.206 Y132.932 E.21118
G1 X136.666 Y132.925 E.01661
G1 X142.065 Y138.323 E.23467
G1 X142.065 Y138.857 E.01639
G1 X136.047 Y132.839 E.26156
G3 X135.311 Y132.637 I1.08 J-5.361 E.02348
G1 X142.065 Y139.39 E.29355
G1 X142.065 Y139.924 E.01639
G1 X119.071 Y116.93 E.99945
G2 X119.571 Y116.897 I.097 J-2.293 E.01543
G1 X132.373 Y129.699 E.55648
G3 X132.165 Y128.957 I3.559 J-1.401 E.02374
G1 X120.033 Y116.825 E.52732
G1 X120.454 Y116.713 E.0134
G1 X132.083 Y128.342 E.50544
G3 X132.075 Y127.8 I2.46 J-.306 E.01667
G1 X120.845 Y116.571 E.48811
G2 X121.213 Y116.405 I-.573 J-1.755 E.01241
G1 X132.114 Y127.306 E.47385
G3 X132.201 Y126.859 I2.883 J.327 E.014
M73 P54 R8
G1 X121.559 Y116.217 E.46256
G1 X121.879 Y116.004 E.01182
G1 X132.321 Y126.447 E.45389
G3 X132.469 Y126.061 I1.833 J.479 E.01273
G1 X122.177 Y115.768 E.44736
G2 X122.459 Y115.517 I-1.301 J-1.748 E.01163
G1 X132.639 Y125.697 E.44249
G1 X132.833 Y125.358 E.01202
G1 X122.715 Y115.24 E.4398
G2 X122.955 Y114.947 I-1.23 J-1.255 E.01167
G1 X133.054 Y125.046 E.43896
G3 X133.29 Y124.748 I1.939 J1.289 E.01169
G1 X123.172 Y114.63 E.43976
G2 X123.365 Y114.289 I-1.458 J-1.048 E.01206
G1 X133.553 Y124.477 E.44283
G3 X133.829 Y124.22 I1.706 J1.555 E.01161
G1 X123.537 Y113.928 E.44736
G2 X123.687 Y113.545 I-2.255 J-1.102 E.01267
G1 X134.133 Y123.991 E.45406
G3 X134.452 Y123.777 I1.135 J1.348 E.01184
G1 X123.799 Y113.124 E.46305
G2 X123.884 Y112.675 I-2 J-.611 E.01406
G1 X134.796 Y123.587 E.47429
G3 X135.167 Y123.424 I.926 J1.61 E.01247
G1 X123.929 Y112.186 E.48848
G2 X123.921 Y111.645 I-3.301 J-.225 E.01664
G1 X135.562 Y123.286 E.50596
G3 X135.984 Y123.175 I.716 J1.869 E.01345
G1 X123.834 Y111.025 E.5281
G2 X123.619 Y110.277 I-5.656 J1.221 E.02396
G1 X136.596 Y123.253 E.56406
; WIPE_START
G1 X135.182 Y121.839 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.071 Y126.694 Z1 F36000
G1 X141.985 Y127.447 Z1
G1 Z.6
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.480863
G1 F14385.452
G1 X141.966 Y127.172 E.00983
; LINE_WIDTH: 0.521165
G1 F13173.175
G1 X141.921 Y126.703 E.01839
G1 X142.006 Y126.53 F36000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4201
G1 F15000
G1 X141.156 Y125.679 E.03698
G1 X142.234 Y124.091 F36000
G1 F15000
G1 X122.079 Y103.935 E.87609
G1 X121.545 Y103.935 E.01639
G1 X142.065 Y124.455 E.8919
G1 X142.065 Y124.988 E.01639
G1 X121.012 Y103.935 E.91509
G1 X120.479 Y103.935 E.0164
G1 X142.065 Y125.522 E.93827
G1 X142.065 Y126.055 E.01639
G1 X119.945 Y103.935 E.96146
G1 X119.412 Y103.935 E.0164
G1 X138.948 Y123.472 E.84918
G2 X138.147 Y123.204 I-2.101 J4.957 E.02598
G1 X118.878 Y103.935 E.83756
G1 X118.345 Y103.935 E.01639
G1 X137.507 Y123.097 E.8329
G2 X136.947 Y123.071 I-.4 J2.569 E.01725
G1 X117.821 Y103.945 E.83137
G2 X117.343 Y104 I-.006 J2.019 E.01482
G1 X120.719 Y107.376 E.14674
G2 X119.979 Y107.169 I-1.312 J3.269 E.02367
G1 X116.904 Y104.095 E.13364
G2 X116.5 Y104.224 I.353 J1.8 E.01307
G1 X119.359 Y107.083 E.12428
G2 X118.815 Y107.073 I-.319 J2.504 E.01674
G1 X116.133 Y104.391 E.11658
G1 X115.802 Y104.593 E.01193
G1 X118.323 Y107.114 E.10959
G1 X117.871 Y107.195 E.01412
G1 X115.491 Y104.815 E.10344
G1 X115.199 Y105.057 E.01165
G1 X117.458 Y107.316 E.09821
G2 X117.073 Y107.464 I.479 J1.831 E.01272
G1 X114.938 Y105.329 E.09279
G2 X114.709 Y105.633 I1.167 J1.118 E.01173
G1 X116.71 Y107.634 E.08698
G2 X116.367 Y107.825 I.986 J2.169 E.01206
G1 X114.498 Y105.956 E.08126
G1 X114.31 Y106.301 E.01208
G1 X116.054 Y108.046 E.07584
G1 X115.757 Y108.281 E.01167
G1 X114.157 Y106.682 E.06953
G1 X114.043 Y107.102 E.01337
G1 X115.485 Y108.544 E.06268
G2 X115.231 Y108.823 I1.16 J1.315 E.01163
G1 X113.963 Y107.555 E.05511
G2 X113.935 Y108.06 I8.004 J.692 E.01557
G1 X114.995 Y109.12 E.04606
G1 X114.785 Y109.443 E.01185
G1 X113.935 Y108.594 E.03691
G1 X113.935 Y109.127 E.0164
G1 X114.591 Y109.783 E.02848
G2 X114.428 Y110.154 I2.177 J1.173 E.01246
G1 X113.936 Y109.661 E.02142
G1 X113.936 Y110.194 E.0164
G1 X114.308 Y110.566 E.01617
G1 X114.082 Y110.706 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533106
G1 F12852.262
G1 X114.045 Y111.047 E.0137
; LINE_WIDTH: 0.501742
G1 F13730.819
G1 X114.025 Y111.297 E.00937
; LINE_WIDTH: 0.448885
G1 F15000
G1 X114.001 Y111.869 E.01893
G1 X114.024 Y112.69 E.02718
; LINE_WIDTH: 0.501801
G1 F13729.074
G1 X114.047 Y112.966 E.01034
; LINE_WIDTH: 0.53351
G1 F12841.7
G1 X114.083 Y113.294 E.01319
G1 X121.039 Y123.699 F36000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4201
G1 F15000
G1 X113.936 Y116.596 E.30874
G1 X113.936 Y117.13 E.0164
G1 X119.976 Y123.169 E.2625
G2 X119.356 Y123.083 I-.701 J2.781 E.01925
G1 X113.937 Y117.663 E.23558
G1 X113.937 Y118.197 E.0164
G1 X118.813 Y123.073 E.21195
G2 X118.321 Y123.114 I.083 J3.917 E.01518
G1 X113.937 Y118.73 E.19057
G1 X113.937 Y119.264 E.0164
G1 X117.869 Y123.196 E.17091
G2 X117.456 Y123.317 I.349 J1.951 E.01323
G1 X113.937 Y119.797 E.15299
G1 X113.937 Y120.331 E.0164
G1 X117.071 Y123.464 E.13622
G2 X116.708 Y123.635 I.597 J1.739 E.01234
G1 X113.937 Y120.864 E.12045
G1 X113.937 Y121.398 E.0164
G1 X116.366 Y123.826 E.10558
G1 X116.053 Y124.047 E.01176
G1 X113.937 Y121.931 E.09198
G1 X113.937 Y122.464 E.0164
G1 X115.755 Y124.282 E.07901
G2 X115.484 Y124.545 I1.47 J1.784 E.01161
G1 X113.937 Y122.998 E.06724
G1 X113.937 Y123.531 E.0164
G1 X115.23 Y124.824 E.05618
G2 X114.994 Y125.122 I1.266 J1.245 E.01169
G1 X113.937 Y124.065 E.04593
G1 X113.937 Y124.598 E.0164
G1 X114.784 Y125.445 E.03678
G2 X114.59 Y125.784 I1.883 J1.299 E.01203
G1 X113.938 Y125.132 E.02835
G1 X113.938 Y125.665 E.0164
G1 X114.428 Y126.155 E.0213
G2 X114.336 Y126.399 I1.063 J.538 E.00801
G1 X114.113 Y126.374 E.0069
G1 X113.768 Y126.029 E.01501
G1 X114.082 Y126.706 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.53311
G1 F12852.162
G1 X114.045 Y127.047 E.01371
; LINE_WIDTH: 0.501742
G1 F13730.819
G1 X114.025 Y127.297 E.00937
; LINE_WIDTH: 0.448885
G1 F15000
G1 X114.001 Y127.869 E.01893
G1 X114.024 Y128.69 E.02718
; LINE_WIDTH: 0.50179
G1 F13729.375
G1 X114.047 Y128.966 E.01034
; LINE_WIDTH: 0.533498
G1 F12842.014
G1 X114.083 Y129.294 E.01319
G1 X121.035 Y139.697 F36000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4201
G1 F15000
G1 X113.938 Y132.601 E.30846
G1 X113.939 Y133.134 E.0164
G1 X119.973 Y139.168 E.26228
G2 X119.354 Y139.083 I-.699 J2.78 E.01924
G1 X113.939 Y133.668 E.23537
G1 X113.939 Y134.201 E.0164
G1 X118.811 Y139.073 E.21176
G2 X118.319 Y139.115 I.085 J3.901 E.01517
G1 X113.939 Y134.735 E.19039
G1 X113.939 Y135.268 E.0164
G1 X117.867 Y139.196 E.17073
G2 X117.455 Y139.317 I.362 J1.991 E.01323
G1 X113.939 Y135.802 E.15282
G1 X113.939 Y136.335 E.0164
G1 X117.069 Y139.465 E.13606
G2 X116.707 Y139.636 I.598 J1.739 E.01234
G1 X113.939 Y136.868 E.1203
G1 X113.939 Y137.402 E.0164
G1 X116.364 Y139.827 E.10542
G2 X116.052 Y140.048 I1.189 J2.018 E.01178
G1 X113.939 Y137.935 E.09182
G1 X113.939 Y138.469 E.0164
G1 X115.754 Y140.284 E.07888
G2 X115.483 Y140.546 I1.066 J1.37 E.01162
G1 X113.939 Y139.002 E.0671
G1 X113.939 Y139.536 E.0164
G1 X115.229 Y140.825 E.05605
G2 X114.993 Y141.123 I1.264 J1.243 E.01169
G1 X113.939 Y140.069 E.0458
G1 X113.939 Y140.603 E.0164
G1 X114.783 Y141.446 E.03665
G2 X114.589 Y141.786 I1.882 J1.298 E.01203
G1 X113.94 Y141.136 E.02823
G1 X113.94 Y141.67 E.0164
G1 X114.427 Y142.157 E.02118
G2 X114.336 Y142.399 I1.056 J.534 E.00795
G1 X114.111 Y142.374 E.00698
G1 X113.77 Y142.034 E.0148
G1 X114.082 Y142.706 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533107
G1 F12852.261
G1 X114.045 Y143.047 E.01371
; LINE_WIDTH: 0.501742
G1 F13730.819
G1 X114.025 Y143.297 E.00937
; LINE_WIDTH: 0.448885
G1 F15000
G1 X114.001 Y143.869 E.01893
G1 X114.024 Y144.69 E.02718
; LINE_WIDTH: 0.501801
G1 F13729.074
G1 X114.047 Y144.966 E.01034
; LINE_WIDTH: 0.53351
G1 F12841.7
G1 X114.083 Y145.294 E.01319
G1 X114.28 Y150.012 F36000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4201
G1 F15000
G1 X115.342 Y151.074 E.04616
G2 X116.312 Y151.696 I2.653 J-3.064 E.03553
G1 X116.609 Y151.807 E.00976
G1 X114.181 Y149.379 E.10554
G1 X114.01 Y148.769 E.01949
G1 X113.997 Y148.661 E.00333
G1 X117.342 Y152.007 E.1454
G2 X117.929 Y152.061 I.575 J-3.035 E.01816
G1 X113.94 Y148.072 E.17339
G1 X113.94 Y147.538 E.0164
G1 X118.467 Y152.065 E.19675
G1 X119 Y152.065 E.01639
G1 X113.94 Y147.005 E.21994
G1 X113.94 Y146.471 E.0164
G1 X119.534 Y152.065 E.24313
G1 X120.067 Y152.065 E.01639
G1 X113.94 Y145.938 E.26632
G1 X113.94 Y145.645 E.00901
G1 X114.157 Y145.621 E.0067
G1 X114.453 Y145.917 E.01289
G2 X117.073 Y148.537 I4.523 J-1.904 E.11674
G1 X120.601 Y152.065 E.15335
G1 X121.134 Y152.065 E.01639
G1 X117.866 Y148.796 E.14206
G2 X118.508 Y148.905 I.818 J-2.874 E.02007
G1 X121.667 Y152.065 E.13732
G1 X122.201 Y152.065 E.01639
G1 X119.066 Y148.93 E.13625
G2 X119.567 Y148.897 I.099 J-2.296 E.01544
G1 X122.734 Y152.065 E.13769
G1 X123.268 Y152.065 E.01639
G1 X120.029 Y148.826 E.14077
G1 X120.451 Y148.714 E.0134
G1 X123.801 Y152.065 E.14563
G1 X124.335 Y152.065 E.01639
G1 X120.842 Y148.572 E.15181
G2 X121.213 Y148.41 I-.797 J-2.333 E.01247
G1 X124.868 Y152.065 E.15885
G1 X125.401 Y152.065 E.01639
G1 X121.553 Y148.216 E.16727
G2 X121.875 Y148.005 I-.803 J-1.569 E.01186
G1 X125.935 Y152.065 E.17648
G1 X126.468 Y152.065 E.01639
G1 X122.179 Y147.775 E.18645
G1 X122.454 Y147.518 E.0116
G1 X127.002 Y152.065 E.19765
G1 X127.535 Y152.065 E.01639
G1 X122.712 Y147.242 E.20962
G2 X122.953 Y146.95 I-1.213 J-1.245 E.01167
G1 X128.068 Y152.065 E.22233
G1 X128.602 Y152.065 E.01639
G1 X123.17 Y146.633 E.23608
G2 X123.367 Y146.297 I-3.625 J-2.343 E.01199
G1 X129.135 Y152.065 E.25072
G1 X129.669 Y152.065 E.01639
G1 X123.537 Y145.933 E.26652
G2 X123.681 Y145.544 I-1.702 J-.851 E.01279
G1 X130.202 Y152.065 E.28345
G1 X130.735 Y152.065 E.01639
G1 X123.798 Y145.128 E.30153
G2 X123.884 Y144.679 I-1.998 J-.613 E.01405
G1 X131.269 Y152.065 E.32101
G1 X131.802 Y152.065 E.01639
G1 X123.929 Y144.191 E.34224
G2 X123.922 Y143.651 I-3.298 J-.228 E.01663
G1 X132.336 Y152.065 E.36572
G1 X132.869 Y152.065 E.01639
G1 X123.835 Y143.031 E.39266
G2 X123.622 Y142.285 I-5.663 J1.212 E.02387
G1 X133.403 Y152.065 E.42511
G1 X133.936 Y152.065 E.01639
G1 X113.938 Y132.067 E.86922
G1 X113.938 Y131.534 E.0164
G1 X134.469 Y152.065 E.89241
G1 X135.003 Y152.065 E.01639
G1 X113.938 Y131 E.9156
G1 X113.938 Y130.467 E.0164
G1 X135.536 Y152.065 E.93879
G1 X136.07 Y152.065 E.01639
G1 X113.938 Y129.933 E.96198
G1 X113.938 Y129.645 E.00886
G1 X114.159 Y129.621 E.00683
G1 X114.454 Y129.915 E.01281
G2 X117.077 Y132.538 I4.57 J-1.947 E.11685
G1 X136.603 Y152.065 E.84874
G1 X137.136 Y152.065 E.01639
G1 X117.869 Y132.797 E.83749
G2 X118.511 Y132.906 I.815 J-2.868 E.02005
G1 X137.84 Y152.234 E.84015
; WIPE_START
G1 X136.425 Y150.82 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.704 Y144.5 Z1 F36000
G1 X141.921 Y142.703 Z1
G1 Z.6
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.521177
G1 F13172.852
G1 X141.966 Y143.172 E.01838
; LINE_WIDTH: 0.480873
G1 F14385.128
G1 X141.985 Y143.447 E.00984
; LINE_WIDTH: 0.442588
G1 F15000
G1 X142 Y143.995 E.01784
G1 X141.985 Y144.541 E.01781
; LINE_WIDTH: 0.479245
G1 F14438.799
G1 X141.967 Y144.815 E.00976
; LINE_WIDTH: 0.520602
G1 F13188.688
G1 X141.921 Y145.297 E.01885
G1 X141.715 Y145.442 F36000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4201
G1 F15000
G1 X142.065 Y145.791 E.01519
G1 X142.065 Y146.325 E.01639
G1 X141.58 Y145.84 E.02106
G1 X141.41 Y146.204 E.01234
G1 X142.065 Y146.858 E.02844
G1 X142.065 Y147.392 E.01639
G1 X141.225 Y146.551 E.03652
G3 X141.009 Y146.869 I-2.027 J-1.145 E.01182
G1 X142.065 Y147.925 E.0459
G3 X142.039 Y148.433 I-8.575 J-.182 E.01562
G1 X140.775 Y147.169 E.05492
G3 X140.525 Y147.452 I-1.416 J-1.001 E.01164
G1 X141.96 Y148.887 E.06236
G1 X141.846 Y149.307 E.01337
G1 X140.249 Y147.71 E.06942
G3 X139.953 Y147.946 I-1.227 J-1.231 E.01169
G1 X141.696 Y149.69 E.07578
G3 X141.513 Y150.041 I-1.56 J-.59 E.01218
G1 X139.639 Y148.166 E.08148
G1 X139.303 Y148.364 E.01197
G1 X141.298 Y150.359 E.08672
G3 X141.063 Y150.657 I-1.156 J-.671 E.01171
G1 X138.94 Y148.534 E.09225
G1 X138.555 Y148.683 E.01268
G1 X140.809 Y150.936 E.09794
G1 X140.517 Y151.178 E.01164
G1 X138.137 Y148.798 E.10347
G3 X137.691 Y148.885 I-.957 J-3.699 E.01398
G1 X140.207 Y151.402 E.10938
G1 X139.876 Y151.604 E.01193
G1 X137.204 Y148.932 E.11613
G1 X136.663 Y148.925 E.01662
G1 X139.511 Y151.772 E.12378
G1 X139.107 Y151.902 E.01304
G1 X136.044 Y148.838 E.13314
G3 X135.307 Y148.635 I1.045 J-5.221 E.02352
G1 X138.67 Y151.998 E.14616
G3 X138.193 Y152.055 I-.477 J-1.957 E.01478
G1 X119.069 Y132.93 E.83128
G2 X119.569 Y132.897 I.098 J-2.295 E.01544
G1 X132.365 Y145.693 E.55619
G3 X132.166 Y144.96 I3.238 J-1.272 E.02337
G1 X120.031 Y132.826 E.52745
G1 X120.453 Y132.714 E.0134
M73 P55 R8
G1 X132.083 Y144.344 E.50553
G3 X132.075 Y143.803 I2.461 J-.308 E.01668
G1 X120.844 Y132.571 E.48818
G2 X121.211 Y132.405 I-.572 J-1.753 E.01241
G1 X132.114 Y143.308 E.4739
G3 X132.2 Y142.861 I2.899 J.329 E.01401
G1 X121.557 Y132.218 E.4626
G1 X121.878 Y132.005 E.01182
G1 X132.321 Y142.448 E.45393
G3 X132.468 Y142.062 I1.833 J.478 E.01273
G1 X122.175 Y131.769 E.44739
G2 X122.458 Y131.519 I-1.299 J-1.747 E.01163
G1 X132.638 Y141.699 E.4425
G1 X132.832 Y141.36 E.01202
G1 X122.714 Y131.241 E.43981
G2 X122.954 Y130.948 I-1.229 J-1.255 E.01167
G1 X133.053 Y141.047 E.43896
G3 X133.288 Y140.749 I1.942 J1.29 E.01169
G1 X123.171 Y130.632 E.43975
G2 X123.364 Y130.291 I-1.458 J-1.048 E.01206
G1 X133.552 Y140.479 E.44282
G3 X133.83 Y140.223 I1.301 J1.14 E.01163
G1 X123.536 Y129.93 E.44743
G2 X123.686 Y129.546 I-2.262 J-1.105 E.01267
G1 X134.128 Y139.988 E.45385
G3 X134.451 Y139.778 I2.574 J3.605 E.01185
G1 X123.799 Y129.126 E.46301
G2 X123.884 Y128.677 I-2 J-.612 E.01405
G1 X134.794 Y139.588 E.47423
G3 X135.165 Y139.425 I.928 J1.612 E.01247
G1 X123.929 Y128.189 E.4884
G2 X123.922 Y127.648 I-3.295 J-.227 E.01663
G1 X135.56 Y139.286 E.50587
G3 X135.982 Y139.175 I.717 J1.869 E.01345
G1 X123.835 Y127.028 E.52799
G2 X123.621 Y126.281 I-5.658 J1.216 E.02392
G1 X136.438 Y139.098 E.55711
G3 X136.945 Y139.071 I.421 J3.216 E.01562
G1 X113.936 Y116.063 E1.0001
G1 X113.936 Y115.529 E.0164
G1 X137.504 Y139.097 E1.02441
G3 X138.144 Y139.204 I-.167 J2.972 E.01999
G1 X113.936 Y114.996 E1.05224
G1 X113.936 Y114.462 E.0164
M73 P55 R7
G1 X138.944 Y139.47 E1.087
G3 X141.531 Y142.057 I-1.953 J4.54 E.11519
G1 X141.849 Y142.375 E.01382
G1 X142.065 Y142.354 E.00667
G1 X142.065 Y142.057 E.00912
G1 X113.936 Y113.929 E1.22265
G1 X113.936 Y113.645 E.00872
G1 X114.161 Y113.62 E.00696
G1 X114.45 Y113.909 E.01256
G2 X117.081 Y116.54 I4.526 J-1.895 E.11729
G1 X142.065 Y141.524 E1.08596
G1 X142.065 Y140.991 E.01639
G1 X117.872 Y116.798 E1.05157
G2 X118.514 Y116.906 I.814 J-2.868 E.02004
G1 X142.234 Y140.627 E1.03106
; WIPE_START
G1 X140.82 Y139.213 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X138.939 Y131.816 Z1 F36000
G1 X134.998 Y116.321 Z1
G1 Z.6
G1 E.8 F1800
G1 F15000
G1 X142.065 Y123.388 E.30716
G1 X142.065 Y122.854 E.01639
G1 X136.05 Y116.84 E.26143
G1 X136.668 Y116.925 E.01917
G1 X142.065 Y122.321 E.23457
G1 X142.065 Y121.788 E.01639
G1 X137.208 Y116.931 E.21109
G1 X137.695 Y116.885 E.01503
G1 X142.065 Y121.254 E.18993
G1 X142.065 Y120.721 E.01639
G1 X138.14 Y116.797 E.17057
G2 X138.559 Y116.682 I-.317 J-1.97 E.01336
G1 X142.065 Y120.187 E.15239
G1 X142.065 Y119.654 E.01639
G1 X138.944 Y116.533 E.13566
G2 X139.302 Y116.358 I-.617 J-1.721 E.01229
G1 X142.065 Y119.121 E.12008
G1 X142.065 Y118.587 E.01639
G1 X139.641 Y116.163 E.10537
G2 X139.96 Y115.949 I-.81 J-1.558 E.01184
G1 X142.065 Y118.054 E.09147
G1 X142.065 Y117.52 E.01639
G1 X140.251 Y115.706 E.07885
G2 X140.527 Y115.45 I-1.336 J-1.716 E.01162
G1 X142.065 Y116.987 E.06683
G1 X142.065 Y116.454 E.01639
G1 X140.778 Y115.167 E.05594
G2 X141.011 Y114.866 I-1.268 J-1.225 E.01171
G1 X142.065 Y115.92 E.04581
G1 X142.065 Y115.387 E.01639
G1 X141.226 Y114.548 E.03644
G1 X141.412 Y114.201 E.01211
G1 X142.065 Y114.853 E.02836
G1 X142.065 Y114.32 E.01639
G1 X141.576 Y113.831 E.02125
G1 X141.666 Y113.608 E.0074
G1 X141.909 Y113.631 E.00751
G1 X142.234 Y113.956 E.01414
G1 X141.921 Y113.297 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.520605
G1 F13188.628
G1 X141.967 Y112.815 E.01885
; LINE_WIDTH: 0.479245
G1 F14438.802
G1 X141.985 Y112.541 E.00976
; LINE_WIDTH: 0.442588
G1 F15000
G1 X142 Y111.995 E.01781
G1 X141.985 Y111.447 E.01784
; LINE_WIDTH: 0.480873
G1 F14385.128
G1 X141.966 Y111.172 E.00984
; LINE_WIDTH: 0.521177
G1 F13172.852
G1 X141.921 Y110.703 E.01838
G1 X142.009 Y110.53 F36000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4201
G1 F15000
G1 X141.153 Y109.674 E.03719
G1 X142.076 Y106.864 F36000
G1 F15000
G1 X139.402 Y104.189 E.11623
G2 X138.675 Y103.996 I-1.474 J4.071 E.02316
G1 X142.004 Y107.325 E.14471
G3 X142.06 Y107.914 I-3.044 J.585 E.01821
G1 X138.085 Y103.94 E.17276
G2 X137.548 Y103.936 I-.307 J5.527 E.01652
G1 X142.065 Y108.452 E.19631
G1 X142.065 Y108.986 E.01639
G1 X137.015 Y103.936 E.2195
G1 X136.481 Y103.936 E.0164
G1 X142.065 Y109.519 E.24269
G1 X142.065 Y110.053 E.01639
G1 X135.948 Y103.936 E.26587
G1 X135.414 Y103.936 E.0164
G1 X138.953 Y107.474 E.15379
G2 X138.15 Y107.205 I-2.108 J4.96 E.02603
G1 X134.881 Y103.936 E.1421
G1 X134.348 Y103.936 E.0164
G1 X137.509 Y107.098 E.13743
G2 X136.95 Y107.071 I-.401 J2.57 E.01726
G1 X133.814 Y103.936 E.13629
G1 X133.281 Y103.936 E.0164
G1 X136.442 Y107.097 E.13741
G2 X135.986 Y107.175 I.217 J2.66 E.01423
G1 X132.747 Y103.936 E.14078
G1 X132.214 Y103.936 E.0164
G1 X135.563 Y107.285 E.14559
G2 X135.168 Y107.424 I.434 J1.87 E.01289
G1 X131.681 Y103.936 E.15161
G1 X131.147 Y103.936 E.0164
G1 X134.797 Y107.586 E.15866
G1 X134.454 Y107.776 E.01206
G1 X130.614 Y103.936 E.16692
G1 X130.08 Y103.936 E.0164
G1 X134.13 Y107.986 E.17604
G1 X133.832 Y108.221 E.01167
G1 X129.547 Y103.936 E.18628
G1 X129.013 Y103.936 E.0164
G1 X133.554 Y108.476 E.19736
G2 X133.291 Y108.746 I1.511 J1.736 E.01161
G1 X128.48 Y103.936 E.20911
G1 X127.947 Y103.936 E.01639
G1 X133.055 Y109.044 E.22206
G2 X132.834 Y109.356 I1.31 J1.163 E.01178
G1 X127.413 Y103.936 E.23563
G1 X126.88 Y103.936 E.0164
G1 X132.64 Y109.696 E.25038
G2 X132.47 Y110.059 I1.569 J.958 E.01235
G1 X126.346 Y103.936 E.26616
G1 X125.813 Y103.936 E.0164
G1 X132.322 Y110.445 E.28293
G2 X132.201 Y110.857 I1.842 J.764 E.01323
G1 X125.279 Y103.936 E.30086
G1 X124.746 Y103.936 E.01639
G1 X132.114 Y111.304 E.32027
G2 X132.075 Y111.798 I2.82 J.473 E.01526
G1 X124.213 Y103.935 E.34176
G1 X123.679 Y103.935 E.0164
G1 X132.077 Y112.333 E.36503
G2 X132.156 Y112.946 I14.181 J-1.514 E.01897
G1 X123.146 Y103.935 E.39164
G1 X122.612 Y103.935 E.0164
G1 X132.682 Y114.005 E.43768
; CHANGE_LAYER
; Z_HEIGHT: 0.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X131.267 Y112.591 E-.76
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L4
M991 S0 P3 ;notify layer change


G17
G3 Z1 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X141.543 Y128.73
G1 Z.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.547 Y128.752 E.00073
G3 X136.719 Y123.407 I-4.539 J-.753 E.68458
G3 X137.188 Y123.402 I.286 J4.305 E.0156
G3 X141.602 Y128.251 I-.181 J4.598 E.24213
G1 X141.55 Y128.671 E.01401
G1 X141.18 Y128.447 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.16 Y128.688 E.00744
G3 X136.744 Y123.798 I-4.152 J-.689 E.58012
G3 X137.172 Y123.793 I.26 J3.921 E.01317
G3 X141.21 Y128.23 I-.165 J4.206 E.20518
G1 X141.188 Y128.387 E.00487
; WIPE_START
M204 S10000
G1 X141.16 Y128.688 E-.11478
G1 X141.11 Y128.913 E-.08761
G1 X140.986 Y129.356 E-.17466
G1 X140.814 Y129.782 E-.17474
G1 X140.597 Y130.188 E-.17474
G1 X140.547 Y130.26 E-.03346
; WIPE_END
G1 E-.04 F1800
G1 X140.919 Y122.637 Z1.2 F36000
G1 X141.486 Y111.003 Z1.2
G1 Z.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.547 Y111.248 E.00836
G3 X136.719 Y107.407 I-4.539 J.751 E.73469
G3 X137.188 Y107.402 I.286 J4.305 E.0156
G3 X141.438 Y110.757 I-.181 J4.598 E.19202
G1 X141.475 Y110.945 E.00635
G1 X141.084 Y110.994 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.116 Y111.086 E.00298
G3 X136.744 Y107.798 I-4.109 J.913 E.62967
G3 X137.172 Y107.793 I.26 J3.921 E.01317
G3 X140.992 Y110.642 I-.165 J4.206 E.15563
G1 X141.069 Y110.936 E.00933
; WIPE_START
M204 S10000
G1 X141.116 Y111.086 E-.05966
G1 X141.154 Y111.313 E-.08753
G1 X141.204 Y111.77 E-.17465
G1 X141.204 Y112.23 E-.17473
G1 X141.154 Y112.687 E-.17477
G1 X141.11 Y112.913 E-.08744
G1 X141.109 Y112.916 E-.00121
; WIPE_END
G1 E-.04 F1800
G1 X133.676 Y111.183 Z1.2 F36000
G1 X117.961 Y107.518 Z1.2
G1 Z.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X118.438 Y107.433 E.01607
G3 X118.719 Y107.407 I.57 J4.566 E.00936
G3 X119.188 Y107.402 I.286 J4.305 E.0156
G3 X117.903 Y107.533 I-.181 J4.598 E.91599
G1 X118.011 Y107.909 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.032 Y107.905 E.00066
G3 X118.744 Y107.798 I.976 J4.094 E.02216
G3 X119.172 Y107.793 I.26 J3.921 E.01317
G3 X117.591 Y108.036 I-.165 J4.206 E.76317
G1 X117.953 Y107.926 E.01163
; WIPE_START
M204 S10000
G1 X118.032 Y107.905 E-.03088
G1 X118.484 Y107.822 E-.17491
G1 X118.744 Y107.798 E-.09902
G1 X119.172 Y107.793 E-.16283
G1 X119.63 Y107.837 E-.17474
G1 X119.933 Y107.9 E-.11762
; WIPE_END
G1 E-.04 F1800
G1 X118.303 Y115.357 Z1.2 F36000
G1 X116.363 Y124.23 Z1.2
G1 Z.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X116.774 Y123.977 E.01601
G3 X118.719 Y123.407 I2.234 J4.023 E.06778
G3 X119.188 Y123.402 I.286 J4.305 E.0156
G3 X116.316 Y124.267 I-.181 J4.598 E.85765
G1 X116.709 Y124.475 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X116.964 Y124.32 E.00915
G3 X118.744 Y123.798 I2.044 J3.68 E.05747
G3 X119.172 Y123.793 I.26 J3.921 E.01317
G3 X116.575 Y124.564 I-.165 J4.206 E.72786
G1 X116.659 Y124.508 E.00312
; WIPE_START
M204 S10000
G1 X116.964 Y124.32 E-.13596
G1 X117.166 Y124.21 E-.08741
G1 X117.59 Y124.033 E-.17465
G1 X118.031 Y123.903 E-.1748
G1 X118.484 Y123.822 E-.17494
G1 X118.516 Y123.819 E-.01223
; WIPE_END
G1 E-.04 F1800
G1 X118.498 Y131.451 Z1.2 F36000
G1 X118.456 Y148.569 Z1.2
G1 Z.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X118.436 Y148.565 E.00068
G3 X118.719 Y139.407 I.572 J-4.566 E.45089
G3 X119.188 Y139.402 I.286 J4.305 E.0156
G3 X118.937 Y148.6 I-.181 J4.598 E.47584
G1 X118.516 Y148.573 E.014
G1 X118.453 Y148.174 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.257 Y148.141 E.0061
G3 X118.744 Y139.798 I.75 J-4.142 E.37504
G3 X119.172 Y139.793 I.26 J3.921 E.01317
G3 X118.512 Y148.179 I-.165 J4.206 E.41648
; WIPE_START
M204 S10000
G1 X118.257 Y148.141 E-.09817
G1 X117.809 Y148.038 E-.1747
G1 X117.376 Y147.884 E-.17465
G1 X116.962 Y147.684 E-.17482
G1 X116.764 Y147.567 E-.08735
G1 X116.655 Y147.491 E-.05031
; WIPE_END
G1 E-.04 F1800
G1 X124.263 Y146.871 Z1.2 F36000
G1 X141.351 Y145.48 Z1.2
G1 Z.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.275 Y145.72 E.00835
G3 X136.719 Y139.407 I-4.267 J-1.72 E.65117
G3 X137.188 Y139.402 I.286 J4.305 E.0156
G3 X141.437 Y145.243 I-.181 J4.598 E.27554
G1 X141.371 Y145.423 E.00636
G1 X141.015 Y145.25 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X140.991 Y145.357 E.00338
G3 X136.744 Y139.798 I-3.984 J-1.358 E.55889
G3 X137.172 Y139.793 I.26 J3.921 E.01317
G3 X141.116 Y144.914 I-.165 J4.206 E.22642
G1 X141.033 Y145.193 E.00893
; WIPE_START
M204 S10000
G1 X140.991 Y145.357 E-.06455
G1 X140.814 Y145.782 E-.17487
G1 X140.597 Y146.188 E-.17474
G1 X140.337 Y146.567 E-.17468
G1 X140.044 Y146.908 E-.17116
; WIPE_END
G1 E-.04 F1800
G1 X140.987 Y139.334 Z1.2 F36000
G1 X142.398 Y128.003 Z1.2
G1 Z.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.398 Y147.992 E.6631
G3 X137.992 Y152.398 I-4.401 J.004 E.22961
G1 X118.008 Y152.398 E.66294
G3 X113.602 Y147.992 I-.004 J-4.401 E.22961
G1 X113.602 Y108.008 E1.32637
G3 X118.007 Y103.602 I4.401 J-.004 E.22961
G1 X138.026 Y103.603 E.66405
M73 P56 R7
G3 X142.398 Y108.008 I-.03 J4.402 E.22847
G1 X142.398 Y127.943 E.66129
G1 X142.79 Y128.003 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X142.79 Y147.997 E.61437
G3 X137.997 Y152.79 I-4.793 J0 E.23134
G1 X118.003 Y152.79 E.61436
G3 X113.21 Y147.997 I0 J-4.793 E.23134
G1 X113.21 Y108.003 E1.2289
G3 X118.003 Y103.21 I4.793 J0 E.23134
G1 X138.03 Y103.211 E.61538
G3 X142.79 Y108.003 I-.035 J4.794 E.23028
G1 X142.79 Y127.943 E.61269
M204 S10000
G1 X141.985 Y127.447 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.480843
G1 F14386.094
G1 X141.966 Y127.172 E.00983
; LINE_WIDTH: 0.521155
G1 F13173.451
G1 X141.921 Y126.703 E.01839
G1 X141.985 Y127.447 F36000
; LINE_WIDTH: 0.442579
G1 F15000
G1 X142 Y127.995 E.01783
G1 X141.985 Y128.541 E.01781
; LINE_WIDTH: 0.479225
G1 F14439.447
G1 X141.967 Y128.815 E.00975
; LINE_WIDTH: 0.520584
G1 F13189.19
G1 X141.921 Y129.297 E.01885
G1 X142.05 Y130.96 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.05 Y129.659 E.04315
G1 X141.724 Y129.628 E.01086
G3 X140.838 Y131.119 I-8.407 J-3.986 E.05762
; WIPE_START
G1 X141.23 Y130.573 E-.25572
G1 X141.724 Y129.628 E-.40491
G1 X141.984 Y129.653 E-.09938
; WIPE_END
G1 E-.04 F1800
G1 X140.84 Y124.878 Z1.2 F36000
G1 Z.8
G1 E.8 F1800
G1 F15476.087
G3 X141.724 Y126.372 I-10.663 J7.318 E.05762
G1 X142.05 Y126.341 E.01086
G1 X142.05 Y125.04 E.04315
; WIPE_START
G1 X142.05 Y126.341 E-.49433
G1 X141.724 Y126.372 E-.12443
G1 X141.552 Y126.042 E-.14124
; WIPE_END
G1 E-.04 F1800
G1 X134.172 Y124.094 Z1.2 F36000
G1 X134.02 Y124.054 Z1.2
G1 Z.8
G1 E.8 F1800
G1 F15476.087
G2 X132.905 Y125.229 I4.972 J5.838 E.05383
G1 X122.818 Y115.142 E.47317
G2 X123.344 Y109.628 I-3.97 J-3.16 E.19435
G1 X129.021 Y103.951 E.26635
G1 X126.979 Y103.951 E.06776
G1 X132.657 Y109.629 E.26639
G2 X133.183 Y115.141 I4.356 J2.366 E.19489
G1 X123.095 Y125.23 E.47325
G3 X123.095 Y130.771 I-4.095 J2.771 E.19511
G1 X133.183 Y140.859 E.47325
G2 X132.658 Y146.37 I3.826 J3.145 E.19487
G1 X126.978 Y152.05 E.26645
G1 X129.022 Y152.05 E.06779
G1 X123.344 Y146.372 E.26634
G2 X122.818 Y140.858 I-4.335 J-2.369 E.19507
G1 X132.905 Y130.771 E.47318
G2 X134.019 Y131.947 I3.93 J-2.608 E.054
G1 X139.37 Y139.658 F36000
G1 F15476.087
G1 X142.05 Y136.978 E.12572
G1 X142.05 Y134.374 E.08639
G1 X139.771 Y132.095 E.1069
G3 X138.709 Y132.643 I-3.98 J-6.412 E.03967
G1 X119.302 Y152.05 E.91042
G1 X121.346 Y152.05 E.06779
G1 X118.17 Y148.874 E.14899
G3 X115.856 Y147.82 I1.173 J-5.64 E.08503
G1 X114.227 Y149.449 E.07642
G3 X113.955 Y147.855 I3.56 J-1.427 E.05403
G1 X114.082 Y145.294 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533466
G1 F12842.836
G1 X114.046 Y144.965 E.0132
; LINE_WIDTH: 0.50176
G1 F13730.28
G1 X114.024 Y144.69 E.01033
; LINE_WIDTH: 0.448222
G1 F15000
G1 X114.001 Y144.131 E.01848
G1 X114.023 Y143.322 E.02674
; LINE_WIDTH: 0.499926
G1 F13785.382
G1 X114.045 Y143.045 E.01034
; LINE_WIDTH: 0.533955
G1 F12830.043
G1 X114.085 Y142.707 E.01363
G1 X113.953 Y130.966 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X113.953 Y129.658 E.04339
G1 X114.271 Y129.623 E.01062
G2 X115.167 Y131.122 I13.028 J-6.767 E.05793
G1 X114.082 Y129.294 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533466
G1 F12842.836
G1 X114.046 Y128.965 E.0132
; LINE_WIDTH: 0.50176
G1 F13730.28
G1 X114.024 Y128.69 E.01033
; LINE_WIDTH: 0.448222
G1 F15000
G1 X114.001 Y128.131 E.01848
G1 X114.023 Y127.322 E.02674
; LINE_WIDTH: 0.499926
G1 F13785.382
G1 X114.045 Y127.045 E.01034
; LINE_WIDTH: 0.53395
G1 F12830.186
G1 X114.085 Y126.707 E.01363
G1 X115.158 Y124.889 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G2 X114.352 Y126.296 I4.051 J3.253 E.05397
G1 X114.27 Y126.378 E.00385
G1 X113.953 Y126.341 E.01061
G1 X113.953 Y125.032 E.0434
G1 X116.628 Y116.344 F36000
G1 F15476.087
G1 X113.952 Y119.02 E.12555
G1 X113.952 Y121.628 E.0865
G1 X116.227 Y123.903 E.10674
G3 X117.293 Y123.355 I2.702 J3.944 E.03984
G1 X136.697 Y103.951 E.9103
G1 X134.655 Y103.951 E.06774
G1 X137.826 Y107.122 E.14878
G3 X140.145 Y108.179 I-.878 J5 E.08545
G1 X141.777 Y106.547 E.07655
G3 X142.05 Y108.142 I-4.056 J1.514 E.05399
G1 X141.921 Y110.703 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521155
G1 F13173.451
G1 X141.966 Y111.172 E.01839
; LINE_WIDTH: 0.480843
G1 F14386.097
G1 X141.985 Y111.447 E.00983
; LINE_WIDTH: 0.44258
G1 F15000
G1 X142 Y111.995 E.01783
G1 X141.985 Y112.541 E.01781
; LINE_WIDTH: 0.479235
G1 F14439.12
G1 X141.967 Y112.815 E.00976
; LINE_WIDTH: 0.520591
G1 F13189.012
G1 X141.921 Y113.297 E.01885
G1 X142.05 Y115.579 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.05 Y113.95 E.05401
G1 X113.955 Y142.045 E1.31799
G1 X113.954 Y140.417 E.05401
G1 X114.082 Y113.294 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533466
G1 F12842.836
G1 X114.046 Y112.965 E.01321
; LINE_WIDTH: 0.50176
G1 F13730.28
G1 X114.024 Y112.69 E.01033
; LINE_WIDTH: 0.448222
G1 F15000
G1 X114.001 Y112.131 E.01848
G1 X114.023 Y111.322 E.02674
; LINE_WIDTH: 0.499926
G1 F13785.382
G1 X114.045 Y111.045 E.01034
; LINE_WIDTH: 0.533957
G1 F12829.991
G1 X114.085 Y110.707 E.01363
G1 X113.95 Y108.146 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G3 X114.229 Y106.553 I4.142 J-.096 E.05398
G1 X115.858 Y108.182 E.07642
G3 X118.17 Y107.126 I3.273 J4.109 E.08515
G1 X121.346 Y103.95 E.14899
G1 X119.302 Y103.95 E.06778
G1 X138.709 Y123.357 E.91042
G3 X139.774 Y123.902 I-7.897 J16.768 E.03968
G1 X142.05 Y121.626 E.10674
G1 X142.05 Y119.022 E.08639
G1 X139.37 Y116.342 E.12572
; WIPE_START
G1 X140.784 Y117.756 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.209 Y125.377 Z1.2 F36000
G1 X142.05 Y140.421 Z1.2
G1 Z.8
G1 E.8 F1800
G1 F15476.087
G1 X142.05 Y142.05 E.05401
G1 X115.527 Y115.528 E1.24422
G2 X113.951 Y113.951 I-39.13 J37.522 E.07395
G1 X113.951 Y115.579 E.05401
; WIPE_START
G1 X113.951 Y113.951 E-.61876
G1 X114.214 Y114.214 E-.14124
; WIPE_END
G1 E-.04 F1800
G1 X119.535 Y119.686 Z1.2 F36000
G1 X141.921 Y142.703 Z1.2
G1 Z.8
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.521155
G1 F13173.451
G1 X141.966 Y143.172 E.01839
; LINE_WIDTH: 0.480843
G1 F14386.097
G1 X141.985 Y143.447 E.00983
; LINE_WIDTH: 0.44258
G1 F15000
G1 X142 Y143.995 E.01783
G1 X141.985 Y144.541 E.01781
; LINE_WIDTH: 0.479235
G1 F14439.12
G1 X141.967 Y144.815 E.00976
; LINE_WIDTH: 0.520591
G1 F13189.012
G1 X141.921 Y145.297 E.01885
G1 X142.05 Y147.854 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G3 X141.771 Y149.446 I-4.126 J.097 E.05398
G1 X140.145 Y147.821 E.07625
G3 X137.826 Y148.878 I-3.204 J-3.959 E.08544
G1 X134.654 Y152.05 E.14881
G1 X136.698 Y152.05 E.06779
G1 X117.293 Y132.645 E.91033
G3 X116.229 Y132.095 I1.891 J-4.966 E.0398
G1 X113.954 Y134.37 E.10673
G1 X113.954 Y136.982 E.08663
G1 X116.628 Y139.656 E.12543
; CHANGE_LAYER
; Z_HEIGHT: 1
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X115.213 Y138.241 E-.76
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L5
M991 S0 P4 ;notify layer change


G17
G3 Z1.2 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X141.568 Y128.502
G1 Z1
G1 E.8 F1800
; FEATURE: Inner wall
G1 F15476.087
G1 X141.549 Y128.752 E.00834
G3 X136.728 Y123.407 I-4.539 J-.753 E.6848
G3 X137.189 Y123.402 I.278 J4.225 E.0153
G3 X141.604 Y128.252 I-.179 J4.598 E.24218
G1 X141.576 Y128.442 E.00639
G1 X141.181 Y128.482 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.117 Y128.915 E.01344
G3 X136.753 Y123.798 I-4.108 J-.915 E.57324
G3 X137.172 Y123.793 I.252 J3.842 E.0129
G3 X141.196 Y128.425 I-.163 J4.206 E.21124
; WIPE_START
M204 S10000
G1 X141.117 Y128.915 E-.1884
G1 X140.986 Y129.355 E-.17483
G1 X140.814 Y129.782 E-.17472
G1 X140.597 Y130.188 E-.17481
G1 X140.527 Y130.29 E-.04725
; WIPE_END
G1 E-.04 F1800
G1 X140.94 Y137.911 Z1.4 F36000
G1 X141.351 Y145.48 Z1.4
G1 Z1
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.277 Y145.72 E.00836
G3 X136.728 Y139.407 I-4.267 J-1.721 E.65138
G3 X137.189 Y139.402 I.278 J4.22 E.0153
G3 X141.439 Y145.244 I-.179 J4.598 E.27561
G1 X141.372 Y145.423 E.00636
G1 X141.016 Y145.247 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X140.993 Y145.358 E.00347
G3 X136.753 Y139.798 I-3.984 J-1.359 E.55908
G3 X137.172 Y139.793 I.252 J3.838 E.0129
G3 X141.117 Y144.915 I-.163 J4.206 E.22649
G1 X141.034 Y145.19 E.00885
; WIPE_START
M204 S10000
G1 X140.993 Y145.358 E-.06564
G1 X140.814 Y145.782 E-.1749
G1 X140.597 Y146.188 E-.17481
G1 X140.337 Y146.567 E-.17468
G1 X140.192 Y146.745 E-.08742
G1 X140.042 Y146.902 E-.08255
; WIPE_END
G1 E-.04 F1800
G1 X132.431 Y147.484 Z1.4 F36000
G1 X118.375 Y148.558 Z1.4
G1 Z1
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X117.942 Y148.475 E.01464
G3 X118.728 Y139.407 I1.068 J-4.476 E.4344
G3 X119.189 Y139.402 I.278 J4.22 E.0153
G3 X118.435 Y148.564 I-.179 J4.598 E.49267
G1 X118.447 Y148.172 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.444 Y148.17 E.0001
G3 X118.753 Y139.798 I.565 J-4.171 E.38102
G3 X119.172 Y139.793 I.252 J3.838 E.0129
G3 X118.942 Y148.208 I-.163 J4.206 E.40334
G1 X118.506 Y148.177 E.01343
; WIPE_START
M204 S10000
G1 X118.444 Y148.17 E-.02374
G1 X118.031 Y148.097 E-.15944
G1 X117.809 Y148.038 E-.08741
G1 X117.375 Y147.884 E-.17475
G1 X116.962 Y147.684 E-.17469
G1 X116.65 Y147.488 E-.13997
; WIPE_END
G1 E-.04 F1800
G1 X116.545 Y139.856 Z1.4 F36000
G1 X116.33 Y124.253 Z1.4
G1 Z1
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X116.349 Y124.245 E.0007
G3 X118.728 Y123.407 I2.66 J3.754 E.08474
G3 X119.189 Y123.402 I.278 J4.225 E.0153
G3 X115.956 Y124.557 I-.179 J4.598 E.84231
G1 X116.283 Y124.291 E.01399
G1 X116.727 Y124.457 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X116.766 Y124.437 E.00136
G3 X118.753 Y123.798 I2.243 J3.562 E.0648
G3 X119.172 Y123.793 I.252 J3.842 E.0129
G3 X116.575 Y124.565 I-.163 J4.206 E.72786
G1 X116.678 Y124.492 E.00387
; WIPE_START
M204 S10000
G1 X116.766 Y124.437 E-.0395
G1 X117.166 Y124.21 E-.17465
G1 X117.59 Y124.033 E-.17466
G1 X118.031 Y123.903 E-.17478
G1 X118.485 Y123.822 E-.17503
G1 X118.541 Y123.817 E-.02139
; WIPE_END
G1 E-.04 F1800
G1 X118.269 Y116.189 Z1.4 F36000
G1 X117.961 Y107.518 Z1.4
G1 Z1
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X118.438 Y107.434 E.01609
G3 X118.728 Y107.407 I.571 J4.566 E.00965
G3 X119.189 Y107.402 I.278 J4.223 E.0153
G3 X117.903 Y107.533 I-.179 J4.598 E.91597
G1 X118.002 Y107.911 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.032 Y107.905 E.00092
G3 X118.753 Y107.798 I.977 J4.094 E.02243
G3 X119.172 Y107.793 I.252 J3.842 E.0129
G3 X117.591 Y108.036 I-.163 J4.206 E.76316
G1 X117.945 Y107.929 E.01136
; WIPE_START
M204 S10000
G1 X118.032 Y107.905 E-.03416
G1 X118.485 Y107.822 E-.17498
G1 X118.753 Y107.798 E-.10234
G1 X119.172 Y107.793 E-.15946
G1 X119.63 Y107.837 E-.17473
G1 X119.857 Y107.878 E-.08741
G1 X119.925 Y107.896 E-.02692
; WIPE_END
G1 E-.04 F1800
G1 X127.492 Y108.897 Z1.4 F36000
G1 X141.425 Y110.74 Z1.4
G1 Z1
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.44 Y110.756 E.00073
G3 X136.728 Y107.407 I-4.43 J1.243 E.75166
G3 X137.189 Y107.402 I.278 J4.223 E.0153
G3 X141.277 Y110.279 I-.179 J4.598 E.17534
G1 X141.407 Y110.682 E.01404
G1 X141.08 Y110.983 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.162 Y111.312 E.01041
G3 X136.753 Y107.798 I-4.153 J.687 E.62281
G3 X137.172 Y107.793 I.252 J3.842 E.0129
G3 X141.062 Y110.862 I-.163 J4.206 E.16275
G1 X141.071 Y110.924 E.00192
; WIPE_START
M204 S10000
G1 X141.162 Y111.312 E-.15144
G1 X141.204 Y111.77 E-.17491
G1 X141.204 Y112.23 E-.17465
G1 X141.185 Y112.459 E-.0875
G1 X141.111 Y112.905 E-.17151
; WIPE_END
G1 E-.04 F1800
G1 X141.759 Y120.509 Z1.4 F36000
G1 X142.398 Y128.003 Z1.4
G1 Z1
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.398 Y147.992 E.66307
G3 X137.992 Y152.398 I-4.401 J.004 E.22961
G1 X118.008 Y152.398 E.66294
G3 X113.602 Y147.992 I-.004 J-4.401 E.22961
G1 X113.602 Y108.008 E1.32637
G3 X118.007 Y103.602 I4.401 J-.004 E.22961
G1 X138.035 Y103.603 E.66436
G3 X142.398 Y108.008 I-.037 J4.4 E.22818
G1 X142.398 Y127.943 E.66131
G1 X142.79 Y128.003 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X142.79 Y147.997 E.61434
G3 X137.997 Y152.79 I-4.793 J0 E.23134
G1 X118.003 Y152.79 E.61436
G3 X113.21 Y147.997 I0 J-4.793 E.23134
G1 X113.21 Y108.003 E1.2289
G3 X118.003 Y103.21 I4.793 J0 E.23134
G1 X138.04 Y103.211 E.61568
G3 X142.79 Y108.003 I-.042 J4.792 E.23001
G1 X142.79 Y127.943 E.61271
M204 S10000
G1 X141.985 Y127.447 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.480853
G1 F14385.774
G1 X141.966 Y127.172 E.00983
; LINE_WIDTH: 0.521155
M73 P57 R7
G1 F13173.451
G1 X141.921 Y126.703 E.01839
G1 X141.985 Y127.447 F36000
; LINE_WIDTH: 0.442586
G1 F15000
G1 X142 Y127.995 E.01784
G1 X141.985 Y128.541 E.01781
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.967 Y128.815 E.00975
; LINE_WIDTH: 0.520585
G1 F13189.182
G1 X141.921 Y129.297 E.01886
G1 X140.837 Y131.12 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G2 X141.724 Y129.628 I-9.7 J-6.774 E.05761
G1 X142.05 Y129.659 E.01086
G1 X142.05 Y130.96 E.04315
G1 X142.05 Y125.04 F36000
G1 F15476.087
G1 X142.05 Y126.341 E.04315
G1 X141.724 Y126.372 E.01086
G2 X140.838 Y124.881 I-8.414 J3.99 E.05762
G1 X139.369 Y116.341 F36000
G1 F15476.087
G1 X142.05 Y119.022 E.12578
G1 X142.05 Y121.626 E.08639
G1 X139.771 Y123.905 E.10692
G2 X138.709 Y123.357 I-3.946 J6.338 E.03967
G1 X119.302 Y103.95 E.91041
G1 X121.346 Y103.95 E.06778
G1 X118.17 Y107.126 E.14899
G2 X115.856 Y108.18 I1.178 J5.657 E.08504
G1 X114.224 Y106.549 E.07653
G2 X113.95 Y108.143 I4.006 J1.51 E.05399
G1 X114.082 Y110.706 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533093
G1 F12852.607
G1 X114.045 Y111.048 E.01371
; LINE_WIDTH: 0.503325
G1 F13683.605
G1 X114.026 Y111.278 E.00866
; LINE_WIDTH: 0.466183
G1 F14884.366
G1 X114.008 Y111.592 E.01086
; LINE_WIDTH: 0.444641
G1 F15000
G1 X114.001 Y112.142 E.018
G1 X114.024 Y112.69 E.01796
; LINE_WIDTH: 0.501781
G1 F13729.656
G1 X114.047 Y112.966 E.01034
; LINE_WIDTH: 0.533492
G1 F12842.155
G1 X114.083 Y113.294 E.01319
G1 X113.953 Y125.034 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X113.953 Y126.342 E.04338
G1 X114.271 Y126.377 E.01064
G3 X115.152 Y124.885 I24.752 J13.614 E.05747
G1 X114.083 Y126.706 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.53308
G1 F12852.956
G1 X114.045 Y127.048 E.01371
; LINE_WIDTH: 0.503325
G1 F13683.605
G1 X114.026 Y127.278 E.00866
; LINE_WIDTH: 0.466183
G1 F14884.366
G1 X114.008 Y127.592 E.01086
; LINE_WIDTH: 0.443298
G1 F15000
G1 X114.001 Y128.131 E.01759
G1 X114.021 Y128.645 E.01679
; LINE_WIDTH: 0.498865
G1 F13817.476
G1 X114.046 Y128.962 E.0118
; LINE_WIDTH: 0.533127
G1 F12851.73
G1 X114.082 Y129.294 E.01332
G1 X115.158 Y131.111 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G3 X114.271 Y129.623 I16.586 J-10.89 E.05745
G1 X113.953 Y129.658 E.01062
G1 X113.953 Y130.966 E.04339
G1 X116.632 Y139.66 F36000
G1 F15476.087
G1 X113.954 Y136.982 E.12564
G1 X113.954 Y134.37 E.08663
G1 X116.229 Y132.095 E.10673
G2 X117.293 Y132.645 I2.953 J-4.414 E.0398
G1 X136.698 Y152.05 E.91033
G1 X134.654 Y152.05 E.06779
G1 X137.826 Y148.878 E.14881
G2 X140.145 Y147.821 I-1.011 J-5.293 E.08534
G1 X141.771 Y149.446 E.07625
G2 X142.05 Y147.854 I-3.847 J-1.495 E.05398
G1 X141.921 Y145.297 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.520584
G1 F13189.19
G1 X141.967 Y144.815 E.01885
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.985 Y144.541 E.00975
; LINE_WIDTH: 0.442586
G1 F15000
G1 X142 Y143.995 E.01781
G1 X141.985 Y143.447 E.01784
; LINE_WIDTH: 0.480853
G1 F14385.787
G1 X141.966 Y143.172 E.00983
; LINE_WIDTH: 0.521155
G1 F13173.451
G1 X141.921 Y142.703 E.01839
G1 X142.05 Y140.421 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.05 Y142.05 E.05401
G1 X113.951 Y113.951 E1.31816
G1 X113.951 Y115.579 E.05401
G1 X121.983 Y124.05 F36000
G1 F15476.087
G3 X123.095 Y125.23 I-3.821 J4.714 E.05391
G1 X133.183 Y115.141 E.47325
G3 X132.659 Y109.632 I3.791 J-3.14 E.19497
G1 X126.979 Y103.951 E.2665
G1 X129.021 Y103.951 E.06776
G1 X123.34 Y109.632 E.26652
G3 X122.819 Y115.143 I-4.48 J2.357 E.19428
G1 X132.904 Y125.228 E.47308
G2 X132.905 Y130.771 I4.108 J2.771 E.19515
G1 X122.818 Y140.858 E.47318
G3 X123.344 Y146.372 I-3.807 J3.145 E.19505
G1 X129.022 Y152.05 E.26637
G1 X126.978 Y152.05 E.06779
G1 X132.658 Y146.37 E.26645
G3 X133.183 Y140.859 I4.35 J-2.367 E.19488
G1 X123.099 Y130.775 E.47306
G3 X121.982 Y131.949 I-4.107 J-2.788 E.05401
G1 X113.954 Y140.417 F36000
G1 F15476.087
G1 X113.955 Y142.045 E.05401
G1 X140.568 Y115.432 E1.2485
G3 X142.05 Y113.95 I16.207 J14.724 E.06952
G1 X142.05 Y115.579 E.05401
G1 X141.921 Y113.297 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.520584
G1 F13189.19
G1 X141.967 Y112.815 E.01886
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.985 Y112.541 E.00975
; LINE_WIDTH: 0.442586
G1 F15000
G1 X142 Y111.995 E.01781
G1 X141.985 Y111.447 E.01784
; LINE_WIDTH: 0.480853
G1 F14385.787
G1 X141.966 Y111.172 E.00983
; LINE_WIDTH: 0.521155
G1 F13173.451
G1 X141.921 Y110.703 E.01839
G1 X142.05 Y108.142 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G2 X141.777 Y106.547 I-4.328 J-.081 E.05399
G1 X140.141 Y108.183 E.07673
G2 X137.826 Y107.122 I-3.331 J4.215 E.08528
G1 X134.655 Y103.951 E.14877
G1 X136.697 Y103.951 E.06773
G1 X117.293 Y123.355 E.91029
G2 X116.226 Y123.902 I2.104 J5.423 E.03983
G1 X113.952 Y121.628 E.10666
G1 X113.952 Y119.02 E.0865
G1 X116.632 Y116.34 E.12575
; WIPE_START
G1 X115.218 Y117.754 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X114.871 Y125.379 Z1.4 F36000
G1 X114.082 Y142.706 Z1.4
G1 Z1
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.533093
G1 F12852.607
G1 X114.045 Y143.048 E.01371
; LINE_WIDTH: 0.503325
G1 F13683.605
G1 X114.026 Y143.278 E.00866
; LINE_WIDTH: 0.466183
G1 F14884.366
G1 X114.008 Y143.592 E.01086
; LINE_WIDTH: 0.443298
G1 F15000
G1 X114.001 Y144.131 E.01759
G1 X114.021 Y144.645 E.01679
; LINE_WIDTH: 0.498865
G1 F13817.476
G1 X114.046 Y144.962 E.0118
; LINE_WIDTH: 0.533127
G1 F12851.73
G1 X114.082 Y145.294 E.01332
G1 X113.955 Y147.857 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G2 X114.224 Y149.451 I3.881 J.165 E.05405
G1 X115.856 Y147.82 E.07655
G2 X118.171 Y148.875 I3.494 J-4.599 E.08507
G1 X121.346 Y152.05 E.14895
G1 X119.302 Y152.05 E.06779
G1 X138.709 Y132.643 E.91042
G2 X139.771 Y132.095 I-2.923 J-6.97 E.03968
G1 X142.05 Y134.374 E.1069
G1 X142.05 Y136.978 E.08639
G1 X139.369 Y139.659 E.12578
; CHANGE_LAYER
; Z_HEIGHT: 1.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.783 Y138.245 E-.76
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L6
M991 S0 P5 ;notify layer change


G17
G3 Z1.4 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X141.536 Y128.77
G1 Z1.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F15476.087
G1 X141.434 Y129.242 E.01603
G3 X136.737 Y123.406 I-4.427 J-1.245 E.66803
G3 X137.439 Y123.419 I.263 J5.019 E.02332
G3 X141.55 Y128.712 I-.432 J4.578 E.24908
G1 X141.172 Y128.522 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.163 Y128.688 E.00511
G3 X136.762 Y123.798 I-4.152 J-.689 E.58053
G3 X137.172 Y123.793 I.244 J3.759 E.01263
G3 X141.213 Y128.23 I-.162 J4.206 E.20528
G1 X141.18 Y128.463 E.00722
; WIPE_START
M204 S10000
G1 X141.163 Y128.688 E-.08598
G1 X141.054 Y129.136 E-.17507
G1 X140.906 Y129.572 E-.17509
G1 X140.792 Y129.826 E-.10564
G1 X140.597 Y130.188 E-.15608
G1 X140.505 Y130.322 E-.06214
; WIPE_END
G1 E-.04 F1800
G1 X140.835 Y122.697 Z1.6 F36000
G1 X141.363 Y110.538 Z1.6
G1 Z1.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.497 Y111.001 E.016
G3 X136.737 Y107.406 I-4.489 J.995 E.74315
G3 X137.439 Y107.419 I.263 J5.018 E.02333
G3 X141.348 Y110.48 I-.432 J4.578 E.17399
G1 X141.078 Y110.973 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.119 Y111.085 E.00366
G3 X136.762 Y107.798 I-4.109 J.914 E.63012
G3 X137.172 Y107.793 I.244 J3.759 E.01263
G3 X140.995 Y110.642 I-.162 J4.206 E.1557
G1 X141.063 Y110.915 E.00867
; WIPE_START
M204 S10000
G1 X141.119 Y111.085 E-.06801
G1 X141.185 Y111.541 E-.17489
G1 X141.204 Y111.77 E-.08751
G1 X141.204 Y112.23 E-.17464
G1 X141.154 Y112.687 E-.17472
G1 X141.108 Y112.893 E-.08023
; WIPE_END
G1 E-.04 F1800
G1 X133.673 Y111.166 Z1.6 F36000
G1 X117.961 Y107.518 Z1.6
G1 Z1.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X118.439 Y107.434 E.0161
G3 X118.737 Y107.406 I.568 J4.563 E.00993
G3 X119.439 Y107.419 I.263 J5.018 E.02333
G3 X117.903 Y107.533 I-.432 J4.578 E.90709
G1 X117.994 Y107.914 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.032 Y107.906 E.0012
G3 X118.762 Y107.798 I.979 J4.094 E.0227
G3 X119.172 Y107.793 I.244 J3.759 E.01263
G3 X117.592 Y108.037 I-.162 J4.206 E.76316
G1 X117.936 Y107.932 E.01108
; WIPE_START
M204 S10000
G1 X118.032 Y107.906 E-.03763
G1 X118.485 Y107.822 E-.17502
G1 X118.762 Y107.798 E-.10565
G1 X119.172 Y107.793 E-.15608
G1 X119.63 Y107.837 E-.17472
G1 X119.916 Y107.897 E-.11091
; WIPE_END
G1 E-.04 F1800
G1 X118.282 Y115.352 Z1.6 F36000
G1 X116.331 Y124.252 Z1.6
G1 Z1.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X116.352 Y124.243 E.00073
G3 X118.737 Y123.406 I2.656 J3.754 E.08494
G3 X119.439 Y123.419 I.263 J5.019 E.02332
G3 X115.956 Y124.557 I-.432 J4.578 E.83342
G1 X116.285 Y124.29 E.01405
G1 X116.75 Y124.449 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X116.965 Y124.321 E.00766
G3 X118.762 Y123.798 I2.046 J3.678 E.058
G3 X119.172 Y123.793 I.244 J3.759 E.01263
G3 X116.577 Y124.565 I-.162 J4.206 E.7279
G1 X116.701 Y124.482 E.00458
; WIPE_START
M204 S10000
G1 X116.965 Y124.321 E-.11747
G1 X117.166 Y124.21 E-.08733
G1 X117.59 Y124.033 E-.17473
G1 X118.031 Y123.903 E-.17476
G1 X118.485 Y123.822 E-.17507
G1 X118.565 Y123.815 E-.03064
; WIPE_END
G1 E-.04 F1800
G1 X118.504 Y131.447 Z1.6 F36000
G1 X118.366 Y148.556 Z1.6
G1 Z1.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X117.943 Y148.471 E.01433
G3 X118.737 Y139.406 I1.064 J-4.474 E.43462
G3 X119.439 Y139.419 I.263 J5.018 E.02333
G3 X118.426 Y148.559 I-.432 J4.578 E.48421
G1 X118.442 Y148.171 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.435 Y148.169 E.00022
G3 X118.762 Y139.798 I.575 J-4.169 E.38091
G3 X119.172 Y139.793 I.244 J3.759 E.01263
G3 X118.942 Y148.208 I-.162 J4.206 E.40344
G1 X118.502 Y148.176 E.01357
; WIPE_START
M204 S10000
G1 X118.435 Y148.169 E-.02536
G1 X118.031 Y148.097 E-.15606
G1 X117.809 Y148.038 E-.08741
G1 X117.375 Y147.884 E-.17474
G1 X116.962 Y147.684 E-.17472
G1 X116.646 Y147.486 E-.14171
; WIPE_END
G1 E-.04 F1800
G1 X124.248 Y146.803 Z1.6 F36000
G1 X141.425 Y145.261 Z1.6
G1 Z1.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.27 Y145.721 E.01611
G3 X136.737 Y139.406 I-4.263 J-1.724 E.65125
G3 X137.439 Y139.419 I.263 J5.018 E.02333
G3 X141.444 Y145.204 I-.432 J4.578 E.26577
G1 X141.017 Y145.243 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X140.914 Y145.575 E.0107
G3 X136.762 Y139.798 I-3.903 J-1.576 E.55216
G3 X137.172 Y139.793 I.244 J3.759 E.01263
G3 X141.063 Y145.138 I-.162 J4.206 E.23363
G1 X141.041 Y145.188 E.00166
; WIPE_START
M204 S10000
G1 X140.914 Y145.575 E-.15498
G1 X140.792 Y145.826 E-.10581
G1 X140.597 Y146.188 E-.15608
G1 X140.337 Y146.567 E-.17472
G1 X140.048 Y146.903 E-.16842
; WIPE_END
G1 E-.04 F1800
G1 X140.99 Y139.329 Z1.6 F36000
G1 X142.398 Y128.004 Z1.6
G1 Z1.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.398 Y147.992 E.66304
G3 X137.992 Y152.398 I-4.404 J.001 E.22957
G1 X118.008 Y152.398 E.66294
G3 X113.602 Y147.992 I-.004 J-4.401 E.22961
G1 X113.602 Y108.008 E1.32637
G3 X118.007 Y103.602 I4.401 J-.004 E.22961
G1 X138.045 Y103.603 E.66468
G3 X142.398 Y108.008 I-.05 J4.402 E.22782
G1 X142.398 Y127.944 E.66134
G1 X142.79 Y128.004 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X142.79 Y147.997 E.61432
G3 X137.997 Y152.79 I-4.796 J-.003 E.2313
G1 X118.003 Y152.79 E.61436
G3 X113.21 Y147.997 I0 J-4.793 E.23134
G1 X113.21 Y108.003 E1.2289
G3 X118.003 Y103.21 I4.793 J0 E.23134
G1 X138.049 Y103.211 E.61597
G3 X142.79 Y108.003 I-.054 J4.794 E.22968
G1 X142.79 Y127.944 E.61274
M204 S10000
G1 X141.985 Y127.447 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.442586
G1 F15000
G1 X142 Y127.995 E.01784
G1 X141.985 Y128.541 E.01781
; LINE_WIDTH: 0.479215
G1 F14439.775
G1 X141.967 Y128.815 E.00975
; LINE_WIDTH: 0.52057
G1 F13189.581
G1 X141.921 Y129.297 E.01886
G1 X142.05 Y130.96 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.05 Y129.659 E.04315
G1 X141.724 Y129.628 E.01086
G3 X140.837 Y131.12 I-13.609 J-7.078 E.05759
; WIPE_START
G1 X141.364 Y130.338 E-.3584
G1 X141.724 Y129.628 E-.30223
G1 X141.984 Y129.653 E-.09937
; WIPE_END
G1 E-.04 F1800
G1 X141.985 Y127.447 Z1.6 F36000
G1 Z1.2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.480853
G1 F14385.769
G1 X141.966 Y127.172 E.00983
; LINE_WIDTH: 0.521155
G1 F13173.451
G1 X141.921 Y126.703 E.01839
G1 X140.838 Y124.881 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G3 X141.64 Y126.288 I-6.378 J4.568 E.05384
G1 X141.724 Y126.372 E.00392
G1 X142.05 Y126.341 E.01086
G1 X142.05 Y125.04 E.04315
G1 X142.05 Y115.579 F36000
G1 F15476.087
G1 X142.05 Y113.95 E.05401
G3 X140.566 Y115.434 I-60.533 J-59.049 E.06962
G1 X113.955 Y142.045 E1.24838
G1 X113.954 Y140.417 E.05401
G1 X114.084 Y142.707 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533838
G1 F12833.115
G1 X114.046 Y143.044 E.01357
; LINE_WIDTH: 0.500025
G1 F13782.398
G1 X114.023 Y143.322 E.01039
; LINE_WIDTH: 0.448222
G1 F15000
G1 X114.001 Y144.131 E.02674
G1 X114.024 Y144.69 E.01848
; LINE_WIDTH: 0.501759
G1 F13730.329
G1 X114.046 Y144.965 E.01033
; LINE_WIDTH: 0.533478
G1 F12842.517
G1 X114.083 Y145.294 E.01321
G1 X113.953 Y130.966 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X113.953 Y129.658 E.04339
G1 X114.271 Y129.623 E.01062
G2 X115.158 Y131.111 I17.04 J-9.145 E.05745
G1 X114.083 Y129.294 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533478
G1 F12842.517
G1 X114.046 Y128.965 E.01321
; LINE_WIDTH: 0.501759
G1 F13730.329
G1 X114.024 Y128.69 E.01033
; LINE_WIDTH: 0.448218
G1 F15000
G1 X114.001 Y128.131 E.01848
G1 X114.023 Y127.322 E.02674
; LINE_WIDTH: 0.499723
G1 F13791.516
G1 X114.045 Y127.047 E.01025
; LINE_WIDTH: 0.533107
G1 F12852.258
G1 X114.082 Y126.706 E.01371
G1 X115.158 Y124.889 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G2 X114.352 Y126.296 I4.05 J3.252 E.05397
G1 X114.271 Y126.377 E.0038
G1 X113.953 Y126.342 E.01064
G1 X113.953 Y125.034 E.04338
G1 X116.628 Y116.344 F36000
G1 F15476.087
G1 X113.952 Y119.02 E.12553
G1 X113.952 Y121.628 E.0865
G1 X116.227 Y123.903 E.10673
G3 X117.293 Y123.355 I2.707 J3.955 E.03984
G1 X136.697 Y103.951 E.91028
G1 X134.655 Y103.951 E.06772
G1 X137.826 Y107.122 E.14876
G3 X140.141 Y108.183 I-1.184 J5.643 E.08517
G1 X141.777 Y106.547 E.07673
G3 X142.05 Y108.142 I-4.055 J1.514 E.05399
G1 X141.921 Y110.703 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521155
G1 F13173.451
G1 X141.966 Y111.172 E.01839
; LINE_WIDTH: 0.480853
G1 F14385.769
G1 X141.985 Y111.447 E.00983
; LINE_WIDTH: 0.442586
M73 P58 R7
G1 F15000
G1 X142 Y111.995 E.01784
G1 X141.985 Y112.541 E.01781
; LINE_WIDTH: 0.479215
G1 F14439.798
G1 X141.967 Y112.815 E.00975
; LINE_WIDTH: 0.520569
G1 F13189.602
G1 X141.921 Y113.297 E.01886
; WIPE_START
G1 X141.967 Y112.815 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.232 Y120.412 Z1.6 F36000
G1 X139.369 Y139.659 Z1.6
G1 Z1.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.05 Y136.978 E.12578
G1 X142.05 Y134.374 E.08639
G1 X139.774 Y132.098 E.10674
G3 X138.709 Y132.643 I-2.721 J-4.01 E.03978
G1 X119.302 Y152.05 E.91042
G1 X121.346 Y152.05 E.06779
G1 X118.171 Y148.875 E.14894
G3 X115.855 Y147.821 I1.191 J-5.687 E.08509
G1 X114.227 Y149.449 E.07638
G3 X113.955 Y147.855 I3.561 J-1.427 E.05403
; WIPE_START
G1 X114.025 Y148.766 E-.34714
G1 X114.227 Y149.449 E-.27063
G1 X114.492 Y149.184 E-.14223
; WIPE_END
G1 E-.03999 F1800
G1 X117.533 Y142.183 Z1.6 F36000
G1 X121.98 Y131.945 Z1.6
G1 Z1.2
G1 E.8 F1800
G1 F15476.087
G2 X123.095 Y130.77 I-4.765 J-5.64 E.05383
G1 X133.183 Y140.859 E.47325
G2 X132.658 Y146.37 I3.826 J3.145 E.19487
G1 X126.978 Y152.05 E.26645
G1 X129.022 Y152.05 E.06779
G1 X123.344 Y146.372 E.26634
G2 X122.819 Y140.857 I-4.34 J-2.37 E.19508
G1 X132.905 Y130.771 E.47313
G3 X132.902 Y125.226 I4.114 J-2.775 E.19519
G1 X122.818 Y115.142 E.47304
G2 X123.344 Y109.628 I-3.97 J-3.16 E.19435
G1 X129.021 Y103.951 E.26634
G1 X126.979 Y103.951 E.06775
G1 X132.659 Y109.632 E.26649
G2 X133.18 Y115.144 I4.356 J2.37 E.19488
G1 X123.099 Y125.225 E.47292
G2 X121.982 Y124.05 I-7.177 J5.696 E.05385
G1 X113.951 Y115.579 F36000
G1 F15476.087
G1 X113.951 Y113.951 E.05401
G1 X142.05 Y142.05 E1.31816
G1 X142.05 Y140.421 E.05401
G1 X141.921 Y142.703 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521167
G1 F13173.123
G1 X141.966 Y143.172 E.01839
; LINE_WIDTH: 0.480854
G1 F14385.748
G1 X141.985 Y143.447 E.00983
; LINE_WIDTH: 0.442586
G1 F15000
G1 X142 Y143.995 E.01784
G1 X141.985 Y144.541 E.01781
; LINE_WIDTH: 0.479215
G1 F14439.798
G1 X141.967 Y144.815 E.00975
; LINE_WIDTH: 0.520569
G1 F13189.602
G1 X141.921 Y145.297 E.01886
G1 X142.05 Y147.857 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G3 X141.776 Y149.451 I-4.368 J.07 E.05398
G1 X140.145 Y147.821 E.07648
G3 X137.824 Y148.88 I-3.35 J-4.27 E.08544
G1 X134.654 Y152.05 E.14869
G1 X136.698 Y152.05 E.06779
G1 X117.293 Y132.645 E.91033
G3 X116.227 Y132.097 I1.636 J-4.491 E.03984
G1 X113.954 Y134.37 E.10666
G1 X113.954 Y136.982 E.08663
G1 X116.632 Y139.66 E.12564
; WIPE_START
G1 X115.218 Y138.246 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X114.871 Y130.621 Z1.6 F36000
G1 X114.083 Y113.294 Z1.6
G1 Z1.2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.533471
G1 F12842.722
G1 X114.046 Y112.965 E.0132
; LINE_WIDTH: 0.501759
G1 F13730.307
G1 X114.024 Y112.69 E.01033
; LINE_WIDTH: 0.448218
G1 F15000
G1 X114.001 Y112.131 E.01848
G1 X114.023 Y111.322 E.02674
; LINE_WIDTH: 0.500027
G1 F13782.351
G1 X114.046 Y111.044 E.0104
; LINE_WIDTH: 0.533844
G1 F12832.958
G1 X114.084 Y110.707 E.01357
G1 X113.95 Y108.146 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G3 X114.229 Y106.554 I4.124 J-.098 E.05398
G1 X115.856 Y108.18 E.07633
G3 X118.17 Y107.126 I3.446 J4.497 E.08505
G1 X121.346 Y103.951 E.14899
G1 X119.302 Y103.95 E.06778
G1 X138.709 Y123.357 E.91041
G3 X139.771 Y123.905 I-2.885 J6.887 E.03967
G1 X142.05 Y121.626 E.10692
G1 X142.05 Y119.022 E.08639
G1 X139.37 Y116.342 E.12572
; CHANGE_LAYER
; Z_HEIGHT: 1.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.784 Y117.756 E-.76
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L7
M991 S0 P6 ;notify layer change


G17
G3 Z1.6 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X141.571 Y128.522
G1 Z1.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F15476.087
G1 X141.5 Y128.999 E.016
G3 X136.746 Y123.406 I-4.492 J-.999 E.67718
G3 X137.439 Y123.419 I.255 J4.995 E.02302
G3 X141.586 Y128.465 I-.431 J4.581 E.24091
G1 X141.168 Y128.561 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.114 Y128.914 E.01096
G3 X136.771 Y123.797 I-4.106 J-.916 E.57343
G3 X137.402 Y123.809 I.23 J4.564 E.01942
G3 X141.189 Y128.46 I-.394 J4.188 E.20515
G1 X141.18 Y128.502 E.00133
; WIPE_START
M204 S10000
G1 X141.114 Y128.914 E-.15838
G1 X140.986 Y129.356 E-.17482
G1 X140.814 Y129.782 E-.1747
G1 X140.597 Y130.188 E-.17481
G1 X140.487 Y130.358 E-.07729
; WIPE_END
G1 E-.04 F1800
G1 X140.856 Y122.735 Z1.8 F36000
G1 X141.436 Y110.778 Z1.8
G1 Z1.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.548 Y111.248 E.01601
G3 X136.746 Y107.406 I-4.54 J.752 E.73566
G3 X137.439 Y107.419 I.255 J4.995 E.02302
G3 X141.428 Y110.72 I-.431 J4.581 E.18242
G1 X141.076 Y110.962 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.158 Y111.312 E.01105
G3 X136.771 Y107.797 I-4.15 J.685 E.62296
G3 X137.402 Y107.809 I.23 J4.564 E.01942
G3 X141.059 Y110.863 I-.394 J4.188 E.15562
G1 X141.066 Y110.903 E.00126
; WIPE_START
M204 S10000
G1 X141.158 Y111.312 E-.15943
G1 X141.204 Y111.77 E-.17484
G1 X141.204 Y112.23 E-.17464
G1 X141.185 Y112.459 E-.0875
G1 X141.115 Y112.884 E-.16359
; WIPE_END
G1 E-.04 F1800
G1 X133.679 Y111.161 Z1.8 F36000
G1 X117.961 Y107.518 Z1.8
G1 Z1.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X118.439 Y107.434 E.01611
G3 X118.746 Y107.406 I.569 J4.566 E.01023
G3 X119.439 Y107.419 I.255 J4.995 E.02302
G3 X117.903 Y107.533 I-.431 J4.581 E.90771
G1 X117.985 Y107.917 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.032 Y107.905 E.00149
G3 X118.771 Y107.797 I.976 J4.092 E.02297
G3 X119.402 Y107.809 I.23 J4.563 E.01942
G3 X117.591 Y108.036 I-.394 J4.188 E.75563
G1 X117.927 Y107.934 E.01079
; WIPE_START
M204 S10000
G1 X118.032 Y107.905 E-.04122
G1 X118.485 Y107.822 E-.17507
G1 X118.771 Y107.797 E-.10897
G1 X119.402 Y107.809 E-.23995
G1 X119.857 Y107.878 E-.17472
G1 X119.908 Y107.892 E-.02006
; WIPE_END
G1 E-.04 F1800
G1 X118.369 Y115.367 Z1.8 F36000
G1 X116.573 Y124.091 Z1.8
G1 Z1.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X116.997 Y123.861 E.01598
G3 X118.746 Y123.406 I2.011 J4.139 E.06035
G3 X119.439 Y123.419 I.255 J4.995 E.02302
G3 X116.525 Y124.126 I-.431 J4.581 E.85773
G1 X116.769 Y124.43 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X117.168 Y124.214 E.01394
G3 X118.771 Y123.797 I1.84 J3.783 E.05123
G3 X119.402 Y123.809 I.23 J4.564 E.01942
G3 X116.722 Y124.466 I-.394 J4.188 E.72578
; WIPE_START
M204 S10000
G1 X117.168 Y124.214 E-.19434
G1 X117.59 Y124.033 E-.17469
G1 X118.031 Y123.903 E-.17475
G1 X118.485 Y123.822 E-.17511
G1 X118.593 Y123.812 E-.04111
; WIPE_END
G1 E-.04 F1800
G1 X118.52 Y131.445 Z1.8 F36000
G1 X118.357 Y148.555 Z1.8
G1 Z1.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X117.942 Y148.476 E.01403
G3 X118.746 Y139.406 I1.067 J-4.476 E.43512
G3 X119.439 Y139.419 I.255 J4.995 E.02302
G3 X118.417 Y148.563 I-.431 J4.581 E.48489
G1 X118.437 Y148.17 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.427 Y148.164 E.00037
G3 X118.771 Y139.797 I.581 J-4.166 E.38088
G3 X119.402 Y139.809 I.231 J4.559 E.01942
G3 X118.943 Y148.203 I-.394 J4.188 E.39596
G1 X118.497 Y148.174 E.01372
; WIPE_START
M204 S10000
G1 X118.427 Y148.164 E-.02687
G1 X118.031 Y148.097 E-.15258
G1 X117.59 Y147.967 E-.17473
G1 X117.375 Y147.884 E-.08748
G1 X116.912 Y147.654 E-.19666
G1 X116.641 Y147.483 E-.12168
; WIPE_END
G1 E-.04 F1800
G1 X124.248 Y146.861 Z1.8 F36000
G1 X141.363 Y145.463 Z1.8
G1 Z1.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.364 Y145.484 E.00071
G3 X136.746 Y139.406 I-4.356 J-1.484 E.66047
G3 X137.439 Y139.419 I.255 J4.995 E.02302
G3 X141.5 Y144.999 I-.431 J4.581 E.25886
G1 X141.38 Y145.405 E.01404
G1 X141.018 Y145.242 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X140.989 Y145.357 E.00364
G3 X136.771 Y139.797 I-3.981 J-1.359 E.55929
G3 X137.402 Y139.809 I.231 J4.559 E.01942
G3 X141.114 Y144.914 I-.394 J4.188 E.21929
G1 X141.035 Y145.184 E.00866
; WIPE_START
M204 S10000
G1 X140.989 Y145.357 E-.06778
G1 X140.814 Y145.782 E-.17477
G1 X140.711 Y145.988 E-.08741
G1 X140.472 Y146.381 E-.1747
G1 X140.192 Y146.745 E-.17484
G1 X140.045 Y146.898 E-.08049
; WIPE_END
G1 E-.04 F1800
G1 X140.988 Y139.324 Z1.8 F36000
G1 X142.398 Y128.005 Z1.8
G1 Z1.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.398 Y147.992 E.66302
G3 X137.992 Y152.398 I-4.401 J.004 E.22961
G1 X118.008 Y152.398 E.66294
G3 X113.602 Y147.992 I-.004 J-4.401 E.22961
G1 X113.602 Y108.008 E1.32637
G3 X118.007 Y103.602 I4.401 J-.004 E.22961
G1 X138.054 Y103.604 E.66499
G3 X142.398 Y108.008 I-.059 J4.402 E.2275
G1 X142.398 Y127.945 E.66137
G1 X142.79 Y128.005 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X142.79 Y147.997 E.61429
G3 X137.997 Y152.79 I-4.793 J0 E.23134
G1 X118.003 Y152.79 E.61436
G3 X113.21 Y147.997 I0 J-4.793 E.23134
G1 X113.21 Y108.003 E1.2289
G3 X118.003 Y103.21 I4.793 J0 E.23134
G1 X138.059 Y103.211 E.61626
G3 X142.79 Y108.003 I-.064 J4.795 E.22938
G1 X142.79 Y127.945 E.61276
M204 S10000
G1 X141.985 Y127.447 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y127.995 E.01784
G1 X141.985 Y128.541 E.01781
; LINE_WIDTH: 0.479225
G1 F14439.45
G1 X141.967 Y128.815 E.00975
; LINE_WIDTH: 0.520587
G1 F13189.116
G1 X141.921 Y129.297 E.01886
G1 X141.985 Y127.447 F36000
; LINE_WIDTH: 0.480863
G1 F14385.451
G1 X141.966 Y127.172 E.00983
; LINE_WIDTH: 0.521165
G1 F13173.175
G1 X141.921 Y126.703 E.01839
G1 X142.05 Y125.04 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.05 Y126.341 E.04315
G1 X141.724 Y126.372 E.01086
G2 X140.837 Y124.88 I-11.061 J5.563 E.0576
; WIPE_START
G1 X141.23 Y125.427 E-.25598
G1 X141.724 Y126.372 E-.40489
G1 X141.983 Y126.347 E-.09913
; WIPE_END
G1 E-.04 F1800
G1 X140.838 Y131.119 Z1.8 F36000
G1 Z1.4
G1 E.8 F1800
G1 F15476.087
G2 X141.64 Y129.712 I-6.381 J-4.57 E.05383
G1 X141.724 Y129.628 E.00392
G1 X142.05 Y129.66 E.01086
G1 X142.05 Y130.96 E.04315
; WIPE_START
G1 X142.05 Y129.66 E-.49431
G1 X141.724 Y129.628 E-.12445
G1 X141.64 Y129.712 E-.04492
G1 X141.531 Y129.941 E-.09632
; WIPE_END
G1 E-.04 F1800
G1 X134.157 Y131.909 Z1.8 F36000
G1 X134.02 Y131.946 Z1.8
G1 Z1.4
G1 E.8 F1800
G1 F15476.087
G3 X132.905 Y130.771 I4.954 J-5.819 E.05383
G1 X122.818 Y140.858 E.47318
G3 X123.344 Y146.372 I-3.837 J3.148 E.19492
G1 X129.022 Y152.05 E.26637
G1 X126.978 Y152.05 E.06779
G1 X132.658 Y146.37 E.26645
G3 X133.183 Y140.859 I4.321 J-2.369 E.19501
G1 X123.095 Y130.77 E.47325
G2 X123.095 Y125.23 I-4.095 J-2.77 E.19511
G1 X133.183 Y115.141 E.47325
G3 X132.657 Y109.63 I3.828 J-3.146 E.19488
G1 X126.979 Y103.951 E.2664
G1 X129.021 Y103.951 E.06774
G1 X123.34 Y109.632 E.26651
G3 X122.818 Y115.142 I-4.344 J2.368 E.19483
G1 X132.904 Y125.228 E.47313
G3 X134.02 Y124.054 I4.842 J3.488 E.05391
G1 X139.369 Y116.341 F36000
G1 F15476.087
G1 X142.05 Y119.022 E.12578
G1 X142.05 Y121.626 E.08639
G1 X139.771 Y123.905 E.10689
G2 X138.709 Y123.357 I-4.504 J7.431 E.03967
G1 X119.302 Y103.95 E.91041
G1 X121.346 Y103.951 E.06778
G1 X118.17 Y107.126 E.14898
G2 X115.858 Y108.182 I.962 J5.165 E.08515
G1 X114.228 Y106.552 E.07645
G2 X113.95 Y108.145 I3.88 J1.498 E.05398
G1 X114.083 Y110.706 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533101
G1 F12852.394
G1 X114.045 Y111.047 E.01371
; LINE_WIDTH: 0.499723
G1 F13791.501
G1 X114.023 Y111.322 E.01025
; LINE_WIDTH: 0.448217
G1 F15000
G1 X114.001 Y112.131 E.02674
G1 X114.024 Y112.69 E.01847
; LINE_WIDTH: 0.501762
G1 F13730.231
G1 X114.047 Y112.966 E.01035
; LINE_WIDTH: 0.533484
G1 F12842.36
G1 X114.082 Y113.294 E.01319
G1 X113.953 Y125.034 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X113.953 Y126.342 E.04338
G1 X114.271 Y126.377 E.01064
G3 X115.152 Y124.885 I25.715 J14.182 E.05748
G1 X114.082 Y126.706 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533097
G1 F12852.503
G1 X114.045 Y127.047 E.01371
; LINE_WIDTH: 0.499704
G1 F13792.102
G1 X114.023 Y127.322 E.01025
; LINE_WIDTH: 0.446881
G1 F15000
G1 X114.001 Y127.869 E.01802
G1 X114.02 Y128.626 E.02493
; LINE_WIDTH: 0.496393
G1 F13892.778
G1 X114.045 Y128.945 E.01184
; LINE_WIDTH: 0.532505
G1 F12868.044
G1 X114.083 Y129.294 E.01398
G1 X115.167 Y131.122 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G3 X114.363 Y129.715 I5.957 J-4.334 E.05383
G1 X114.271 Y129.623 E.00432
G1 X113.953 Y129.658 E.01062
G1 X113.953 Y130.966 E.04339
G1 X116.628 Y139.656 F36000
G1 F15476.087
G1 X113.954 Y136.982 E.12543
G1 X113.954 Y134.37 E.08663
G1 X116.227 Y132.097 E.10665
G2 X117.293 Y132.645 I2.794 J-4.126 E.03984
G1 X136.698 Y152.05 E.91033
G1 X134.654 Y152.05 E.06779
G1 X137.826 Y148.878 E.14881
G2 X140.146 Y147.822 I-1.211 J-5.735 E.08522
G1 X141.771 Y149.446 E.07623
G2 X142.05 Y147.854 I-3.847 J-1.495 E.05398
M73 P59 R7
G1 X141.921 Y145.297 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.520578
G1 F13189.372
G1 X141.967 Y144.815 E.01885
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.985 Y144.541 E.00975
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y143.995 E.01781
G1 X141.985 Y143.447 E.01784
; LINE_WIDTH: 0.480863
G1 F14385.452
G1 X141.966 Y143.172 E.00983
; LINE_WIDTH: 0.521175
G1 F13172.9
G1 X141.921 Y142.703 E.01839
G1 X142.05 Y140.421 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.05 Y142.05 E.05401
G1 X113.951 Y113.951 E1.31816
G1 X113.951 Y115.579 E.05401
G1 X113.954 Y140.417 F36000
G1 F15476.087
G1 X113.955 Y142.045 E.05401
G1 X140.572 Y115.428 E1.24866
G3 X142.05 Y113.95 I10.62 J9.139 E.0694
G1 X142.05 Y115.579 E.05401
G1 X141.921 Y113.297 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.520586
G1 F13189.153
G1 X141.967 Y112.815 E.01885
; LINE_WIDTH: 0.479226
G1 F14439.426
G1 X141.985 Y112.541 E.00975
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y111.995 E.01781
G1 X141.985 Y111.447 E.01784
; LINE_WIDTH: 0.480863
G1 F14385.452
G1 X141.966 Y111.172 E.00983
; LINE_WIDTH: 0.521165
G1 F13173.175
G1 X141.921 Y110.703 E.01839
G1 X142.05 Y108.142 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G2 X141.777 Y106.547 I-4.329 J-.081 E.05399
G1 X140.145 Y108.179 E.07655
G2 X137.826 Y107.122 I-3.198 J3.946 E.08544
G1 X134.655 Y103.952 E.14875
G1 X136.696 Y103.952 E.06771
G1 X117.293 Y123.355 E.91027
G2 X116.226 Y123.902 I2.102 J5.42 E.03983
G1 X113.952 Y121.628 E.10666
G1 X113.952 Y119.02 E.0865
G1 X116.629 Y116.343 E.12562
; WIPE_START
G1 X115.215 Y117.757 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X114.869 Y125.382 Z1.8 F36000
G1 X114.083 Y142.706 Z1.8
G1 Z1.4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.533101
G1 F12852.394
G1 X114.045 Y143.047 E.01371
; LINE_WIDTH: 0.499723
G1 F13791.501
G1 X114.023 Y143.322 E.01025
; LINE_WIDTH: 0.446885
G1 F15000
G1 X114.001 Y143.869 E.01802
G1 X114.02 Y144.626 E.02493
; LINE_WIDTH: 0.496393
G1 F13892.778
G1 X114.045 Y144.945 E.01184
; LINE_WIDTH: 0.532505
G1 F12868.044
G1 X114.083 Y145.294 E.01398
G1 X113.955 Y147.855 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G2 X114.227 Y149.449 I3.833 J.166 E.05403
G1 X115.858 Y147.818 E.0765
G2 X118.171 Y148.875 I3.331 J-4.23 E.08517
G1 X121.346 Y152.05 E.14893
G1 X119.302 Y152.05 E.06779
G1 X138.714 Y132.637 E.91067
G2 X139.771 Y132.095 I-1.77 J-4.752 E.03949
G1 X142.05 Y134.374 E.10688
G1 X142.05 Y136.978 E.0864
G1 X139.371 Y139.657 E.12567
; CHANGE_LAYER
; Z_HEIGHT: 1.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.785 Y138.243 E-.76
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L8
M991 S0 P7 ;notify layer change


G17
G3 Z1.8 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X141.571 Y128.522
G1 Z1.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F15476.087
G1 X141.49 Y128.997 E.01598
G3 X136.768 Y123.405 I-4.488 J-1 E.67763
G3 X141.452 Y126.838 I.218 J4.614 E.2083
G3 X141.577 Y128.463 I-4.45 J1.16 E.05434
G1 X141.161 Y128.602 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.118 Y128.915 E.00969
G3 X136.784 Y123.797 I-4.109 J-.914 E.57428
G3 X137.402 Y123.809 I.218 J4.539 E.01901
G3 X141.193 Y128.46 I-.393 J4.191 E.20524
G1 X141.174 Y128.544 E.00263
; WIPE_START
M204 S10000
G1 X141.118 Y128.915 E-.14252
G1 X140.986 Y129.355 E-.17492
G1 X140.814 Y129.782 E-.17475
G1 X140.597 Y130.188 E-.17482
G1 X140.459 Y130.39 E-.093
; WIPE_END
G1 E-.04 F1800
G1 X140.844 Y122.767 Z2 F36000
G1 X141.447 Y110.823 Z2
G1 Z1.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.462 Y110.835 E.00063
G3 X136.768 Y107.405 I-4.452 J1.165 E.75031
G3 X137.439 Y107.419 I.235 J4.956 E.0223
G3 X141.366 Y110.515 I-.429 J4.581 E.17536
G1 X141.432 Y110.765 E.00857
G1 X141.075 Y110.951 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.162 Y111.312 E.01139
G3 X136.784 Y107.797 I-4.153 J.688 E.62385
G3 X137.402 Y107.809 I.218 J4.539 E.01901
G3 X141.07 Y110.893 I-.393 J4.191 E.15667
; WIPE_START
M204 S10000
G1 X141.162 Y111.312 E-.16277
G1 X141.204 Y111.77 E-.17493
G1 X141.204 Y112.23 E-.17464
G1 X141.154 Y112.687 E-.17474
G1 X141.117 Y112.875 E-.07292
; WIPE_END
G1 E-.04 F1800
G1 X133.681 Y111.155 Z2 F36000
G1 X117.961 Y107.518 Z2
G1 Z1.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X118.436 Y107.435 E.01601
G3 X118.768 Y107.405 I.574 J4.566 E.01106
G3 X119.439 Y107.419 I.235 J4.955 E.0223
G3 X117.903 Y107.534 I-.429 J4.582 E.90773
G1 X117.975 Y107.919 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.032 Y107.906 E.00179
G3 X118.784 Y107.797 I.977 J4.094 E.02338
G3 X119.402 Y107.809 I.218 J4.539 E.01901
G3 X117.592 Y108.037 I-.393 J4.191 E.75615
G1 X117.918 Y107.937 E.01049
; WIPE_START
M204 S10000
G1 X118.032 Y107.906 E-.04489
G1 X118.484 Y107.822 E-.17463
G1 X118.784 Y107.797 E-.11446
G1 X119.402 Y107.809 E-.23492
G1 X119.857 Y107.878 E-.17472
G1 X119.898 Y107.889 E-.01638
; WIPE_END
G1 E-.04 F1800
G1 X118.435 Y115.38 Z2 F36000
G1 X116.754 Y123.984 Z2
G1 Z1.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X116.775 Y123.978 E.0007
G3 X118.768 Y123.405 I2.236 J4.022 E.0694
G3 X119.439 Y123.419 I.235 J4.956 E.0223
G3 X116.35 Y124.246 I-.429 J4.582 E.85073
G1 X116.704 Y124.017 E.01399
G1 X116.796 Y124.42 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X116.964 Y124.321 E.00601
G3 X118.784 Y123.797 I2.045 J3.679 E.05869
G3 X119.402 Y123.809 I.218 J4.539 E.01901
G3 X116.576 Y124.566 I-.393 J4.191 E.72085
G1 X116.746 Y124.453 E.00626
; WIPE_START
M204 S10000
G1 X116.964 Y124.321 E-.09711
G1 X117.166 Y124.21 E-.08746
G1 X117.59 Y124.033 E-.17472
G1 X118.031 Y123.903 E-.17473
G1 X118.484 Y123.822 E-.17468
G1 X118.618 Y123.811 E-.0513
; WIPE_END
G1 E-.04 F1800
G1 X118.491 Y131.442 Z2 F36000
G1 X118.207 Y148.532 Z2
G1 Z1.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X118.187 Y148.528 E.00066
G3 X118.768 Y139.405 I.823 J-4.528 E.44407
G3 X119.439 Y139.419 I.235 J4.955 E.0223
G3 X118.686 Y148.591 I-.429 J4.582 E.47607
G1 X118.266 Y148.54 E.01402
G1 X118.433 Y148.166 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.257 Y148.142 E.00547
G3 X118.784 Y139.797 I.752 J-4.142 E.37618
G3 X119.402 Y139.809 I.219 J4.535 E.01901
G3 X118.713 Y148.199 I-.393 J4.191 E.40337
G1 X118.493 Y148.173 E.00681
; WIPE_START
M204 S10000
G1 X118.257 Y148.142 E-.0905
G1 X117.809 Y148.038 E-.17473
G1 X117.375 Y147.884 E-.17475
G1 X116.962 Y147.684 E-.17471
G1 X116.638 Y147.481 E-.14531
; WIPE_END
G1 E-.04 F1800
G1 X124.245 Y146.86 Z2 F36000
G1 X141.363 Y145.463 Z2
G1 Z1.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.365 Y145.485 E.00073
G3 X136.768 Y139.405 I-4.355 J-1.485 E.66108
G3 X137.439 Y139.419 I.235 J4.956 E.0223
G3 X141.502 Y145 I-.429 J4.581 E.25893
G1 X141.38 Y145.405 E.01405
G1 X141.019 Y145.239 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X140.993 Y145.358 E.00375
G3 X136.784 Y139.797 I-3.984 J-1.358 E.56009
G3 X137.402 Y139.809 I.219 J4.535 E.01901
G3 X141.118 Y144.915 I-.393 J4.191 E.2194
G1 X141.036 Y145.181 E.00858
; WIPE_START
M204 S10000
G1 X140.993 Y145.358 E-.06906
G1 X140.814 Y145.782 E-.17494
G1 X140.597 Y146.188 E-.17482
G1 X140.337 Y146.567 E-.17464
G1 X140.051 Y146.899 E-.16654
; WIPE_END
G1 E-.04 F1800
G1 X140.992 Y139.325 Z2 F36000
G1 X142.398 Y128.006 Z2
G1 Z1.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.398 Y147.992 E.66299
G3 X137.992 Y152.398 I-4.401 J.004 E.22961
G1 X118.008 Y152.398 E.66294
G3 X113.602 Y147.992 I.005 J-4.41 E.22948
G1 X113.602 Y108.008 E1.32637
G3 X118.008 Y103.602 I4.401 J-.004 E.22961
G1 X138.064 Y103.604 E.66531
G3 X142.398 Y108.008 I-.068 J4.402 E.22719
G1 X142.398 Y127.946 E.66139
G1 X142.79 Y128.006 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X142.79 Y147.997 E.61427
G3 X139.718 Y152.47 I-4.793 J0 E.17724
G3 X137.997 Y152.79 I-1.778 J-4.772 E.05406
G1 X118.003 Y152.79 E.61436
G3 X113.21 Y147.997 I.01 J-4.803 E.23121
G1 X113.21 Y108.003 E1.2289
G3 X118.003 Y103.21 I4.793 J0 E.23134
G1 X138.068 Y103.212 E.61655
G3 X142.79 Y108.003 I-.073 J4.794 E.22908
G1 X142.79 Y127.946 E.61279
M204 S10000
G1 X141.985 Y127.447 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.480863
G1 F14385.452
G1 X141.966 Y127.172 E.00983
; LINE_WIDTH: 0.521155
G1 F13173.451
G1 X141.921 Y126.703 E.01839
G1 X141.985 Y127.447 F36000
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y127.995 E.01784
G1 X141.985 Y128.541 E.01781
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.967 Y128.815 E.00975
; LINE_WIDTH: 0.520588
G1 F13189.092
G1 X141.921 Y129.297 E.01886
G1 X142.05 Y130.96 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.05 Y129.66 E.04315
G1 X141.724 Y129.628 E.01086
G3 X140.837 Y131.12 I-13.741 J-7.156 E.05758
; WIPE_START
G1 X141.365 Y130.337 E-.35851
G1 X141.724 Y129.628 E-.30206
G1 X141.984 Y129.653 E-.09943
; WIPE_END
G1 E-.04 F1800
G1 X140.838 Y124.881 Z2 F36000
G1 Z1.6
G1 E.8 F1800
G1 F15476.087
G3 X141.64 Y126.288 I-4.728 J3.628 E.05391
G1 X141.724 Y126.372 E.00393
G1 X142.05 Y126.341 E.01086
G1 X142.05 Y125.04 E.04315
G1 X142.05 Y115.579 F36000
G1 F15476.087
G1 X142.05 Y113.95 E.05401
G3 X140.566 Y115.434 I-50.15 J-48.666 E.06962
G1 X113.955 Y142.045 E1.24838
G1 X113.954 Y140.417 E.05401
G1 X114.083 Y142.706 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533089
G1 F12852.725
G1 X114.045 Y143.048 E.01371
; LINE_WIDTH: 0.499713
G1 F13791.828
G1 X114.023 Y143.322 E.01024
; LINE_WIDTH: 0.448219
G1 F15000
G1 X114.001 Y144.131 E.02674
G1 X114.024 Y144.69 E.01847
; LINE_WIDTH: 0.501779
G1 F13729.711
G1 X114.047 Y144.966 E.01034
; LINE_WIDTH: 0.53349
G1 F12842.212
G1 X114.083 Y145.294 E.01319
G1 X113.953 Y130.966 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X113.953 Y129.658 E.04339
G1 X114.271 Y129.623 E.01062
G2 X115.161 Y131.126 I14.305 J-7.452 E.05796
G1 X114.083 Y129.294 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.53349
G1 F12842.212
G1 X114.047 Y128.966 E.01319
; LINE_WIDTH: 0.501779
G1 F13729.711
G1 X114.024 Y128.69 E.01034
; LINE_WIDTH: 0.448218
G1 F15000
G1 X114.001 Y128.131 E.01847
G1 X114.023 Y127.322 E.02674
; LINE_WIDTH: 0.499723
G1 F13791.516
G1 X114.045 Y127.047 E.01025
; LINE_WIDTH: 0.533106
G1 F12852.268
G1 X114.082 Y126.706 E.01371
G1 X115.158 Y124.889 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G2 X114.271 Y126.377 I17.339 J11.339 E.05745
G1 X113.953 Y126.342 E.01064
G1 X113.953 Y125.034 E.04338
G1 X116.632 Y116.34 F36000
G1 F15476.087
G1 X113.952 Y119.02 E.12575
G1 X113.952 Y121.628 E.0865
G1 X116.227 Y123.903 E.10674
G3 X117.293 Y123.355 I2.702 J3.943 E.03984
G1 X136.696 Y103.952 E.91026
G1 X134.656 Y103.952 E.06769
G1 X137.826 Y107.122 E.14874
G3 X140.145 Y108.179 I-.878 J5 E.08545
G1 X141.777 Y106.547 E.07655
G3 X142.05 Y108.142 I-4.056 J1.514 E.05399
G1 X141.921 Y110.703 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521165
G1 F13173.175
G1 X141.966 Y111.172 E.01839
; LINE_WIDTH: 0.480863
G1 F14385.452
G1 X141.985 Y111.447 E.00983
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y111.995 E.01784
G1 X141.985 Y112.541 E.01781
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.967 Y112.815 E.00975
; LINE_WIDTH: 0.520583
G1 F13189.226
G1 X141.921 Y113.297 E.01885
; WIPE_START
G1 X141.967 Y112.815 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.232 Y120.412 Z2 F36000
G1 X139.369 Y139.659 Z2
G1 Z1.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.05 Y136.978 E.12578
G1 X142.05 Y134.374 E.0864
G1 X139.772 Y132.096 E.10687
G3 X138.709 Y132.643 I-4.032 J-6.526 E.03968
G1 X119.302 Y152.05 E.91042
G1 X121.346 Y152.05 E.06779
G1 X118.176 Y148.879 E.14872
G3 X115.858 Y147.818 I.809 J-4.826 E.08555
G1 X114.227 Y149.449 E.0765
G3 X113.955 Y147.855 I3.559 J-1.427 E.05403
; WIPE_START
G1 X114.025 Y148.766 E-.34721
G1 X114.227 Y149.449 E-.27056
G1 X114.492 Y149.184 E-.14223
; WIPE_END
G1 E-.04 F1800
G1 X117.534 Y142.184 Z2 F36000
G1 X121.981 Y131.948 Z2
G1 Z1.6
G1 E.8 F1800
G1 F15476.087
G2 X123.099 Y130.775 I-3.293 J-4.257 E.05397
G1 X133.183 Y140.859 E.47306
G2 X132.658 Y146.37 I3.826 J3.145 E.19488
G1 X126.978 Y152.05 E.26645
G1 X129.022 Y152.05 E.06779
G1 X123.344 Y146.372 E.26637
G2 X122.819 Y140.857 I-4.337 J-2.37 E.19507
G1 X132.903 Y130.773 E.47307
G3 X132.905 Y125.229 I4.109 J-2.771 E.19516
G1 X122.818 Y115.142 E.47318
G2 X123.344 Y109.628 I-3.971 J-3.161 E.19435
G1 X129.021 Y103.951 E.26632
G1 X126.979 Y103.951 E.06773
G1 X132.656 Y109.628 E.26633
G2 X133.178 Y115.146 I4.434 J2.364 E.19472
G1 X123.099 Y125.225 E.47286
G2 X121.982 Y124.05 I-7.18 J5.699 E.05385
G1 X114.083 Y113.294 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.53349
G1 F12842.212
G1 X114.047 Y112.966 E.0132
; LINE_WIDTH: 0.501779
G1 F13729.711
G1 X114.024 Y112.69 E.01034
; LINE_WIDTH: 0.448219
G1 F15000
G1 X114.001 Y112.131 E.01847
G1 X114.023 Y111.322 E.02674
; LINE_WIDTH: 0.499713
G1 F13791.828
G1 X114.045 Y111.048 E.01024
; LINE_WIDTH: 0.533089
G1 F12852.725
G1 X114.083 Y110.706 E.01371
G1 X113.95 Y108.145 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G3 X114.228 Y106.552 I4.157 J-.095 E.05398
G1 X115.858 Y108.182 E.07645
G3 X118.17 Y107.126 I3.274 J4.11 E.08515
G1 X121.346 Y103.951 E.14898
G1 X119.302 Y103.95 E.06778
G1 X138.709 Y123.357 E.91041
G3 X139.771 Y123.905 I-2.88 J6.879 E.03967
G1 X142.05 Y121.626 E.10692
G1 X142.05 Y119.022 E.08639
G1 X139.369 Y116.341 E.12578
; WIPE_START
G1 X140.783 Y117.755 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.209 Y125.375 Z2 F36000
G1 X142.05 Y140.421 Z2
G1 Z1.6
G1 E.8 F1800
G1 F15476.087
G1 X142.05 Y142.05 E.05401
G1 X115.523 Y115.525 E1.24438
M73 P60 R7
G2 X113.951 Y113.951 I-17.244 J15.654 E.07381
G1 X113.951 Y115.579 E.05401
; WIPE_START
G1 X113.951 Y113.951 E-.61876
G1 X114.214 Y114.214 E-.14124
; WIPE_END
G1 E-.04 F1800
G1 X119.535 Y119.686 Z2 F36000
G1 X141.921 Y142.703 Z2
G1 Z1.6
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.521165
G1 F13173.175
G1 X141.966 Y143.172 E.01839
; LINE_WIDTH: 0.480863
G1 F14385.452
G1 X141.985 Y143.447 E.00983
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y143.995 E.01784
G1 X141.985 Y144.541 E.01781
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.967 Y144.815 E.00975
; LINE_WIDTH: 0.520583
G1 F13189.227
G1 X141.921 Y145.297 E.01885
G1 X142.05 Y147.857 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G3 X141.776 Y149.451 I-4.281 J.085 E.05399
G1 X140.145 Y147.821 E.07648
G3 X137.826 Y148.878 I-3.33 J-4.236 E.08534
G1 X134.654 Y152.05 E.14881
G1 X136.698 Y152.05 E.06779
G1 X117.292 Y132.644 E.91035
G3 X116.229 Y132.095 I5.033 J-11.053 E.03972
G1 X113.954 Y134.37 E.10673
G1 X113.954 Y136.982 E.08663
G1 X116.628 Y139.656 E.12543
; CHANGE_LAYER
; Z_HEIGHT: 1.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X115.213 Y138.241 E-.76
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L9
M991 S0 P8 ;notify layer change


G17
G3 Z2 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X141.571 Y128.522
G1 Z1.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F15476.087
G1 X141.503 Y129 E.01601
G3 X136.777 Y123.405 I-4.492 J-1 E.67811
G3 X137.439 Y123.419 I.227 J4.944 E.02201
G3 X141.589 Y128.467 I-.428 J4.582 E.24104
G1 X141.154 Y128.645 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.119 Y128.915 E.00837
G3 X136.793 Y123.796 I-4.109 J-.914 E.57452
G3 X137.402 Y123.809 I.21 J4.527 E.01874
G3 X141.194 Y128.46 I-.392 J4.191 E.20527
G1 X141.167 Y128.586 E.00395
; WIPE_START
M204 S10000
G1 X141.119 Y128.915 E-.12622
G1 X140.986 Y129.355 E-.17492
G1 X140.814 Y129.782 E-.17473
G1 X140.597 Y130.188 E-.17481
G1 X140.434 Y130.425 E-.10932
; WIPE_END
G1 E-.04 F1800
G1 X140.847 Y122.804 Z2.2 F36000
G1 X141.486 Y111.004 Z2.2
G1 Z1.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.534 Y111.25 E.00833
G3 X136.346 Y116.554 I-4.539 J.75 E.28629
G3 X136.777 Y107.405 I.654 J-4.554 E.45026
G3 X141.425 Y110.76 I.219 J4.595 E.20531
G1 X141.472 Y110.945 E.00634
G1 X141.069 Y110.942 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.118 Y111.085 E.00464
G3 X136.793 Y107.796 I-4.108 J.914 E.63099
G3 X137.402 Y107.809 I.21 J4.527 E.01874
G3 X140.993 Y110.642 I-.392 J4.19 E.14859
G1 X141.055 Y110.884 E.00768
; WIPE_START
M204 S10000
G1 X141.118 Y111.085 E-.08018
G1 X141.185 Y111.541 E-.17486
G1 X141.204 Y111.77 E-.08751
G1 X141.204 Y112.23 E-.17464
G1 X141.154 Y112.687 E-.17473
G1 X141.12 Y112.863 E-.06808
; WIPE_END
G1 E-.04 F1800
G1 X133.683 Y111.146 Z2.2 F36000
G1 X117.96 Y107.518 Z2.2
G1 Z1.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X118.436 Y107.434 E.01601
G3 X118.777 Y107.405 I.57 J4.566 E.01135
G3 X118.346 Y116.554 I.219 J4.595 E.50827
G3 X117.903 Y107.533 I.66 J-4.554 E.42059
G1 X117.966 Y107.922 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.032 Y107.906 E.00209
G3 X118.793 Y107.796 I.978 J4.093 E.02365
G3 X119.402 Y107.809 I.21 J4.527 E.01874
G3 X117.592 Y108.037 I-.392 J4.19 E.75597
G1 X117.908 Y107.94 E.01018
; WIPE_START
M204 S10000
G1 X118.032 Y107.906 E-.04867
G1 X118.484 Y107.822 E-.17462
G1 X118.793 Y107.796 E-.11778
G1 X119.402 Y107.809 E-.2316
G1 X119.63 Y107.837 E-.08737
G1 X119.888 Y107.891 E-.09995
; WIPE_END
G1 E-.04 F1800
G1 X118.358 Y115.368 Z2.2 F36000
G1 X116.573 Y124.091 Z2.2
G1 Z1.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X116.998 Y123.863 E.016
G3 X118.777 Y123.405 I2.013 J4.138 E.06135
G3 X119.439 Y123.419 I.227 J4.944 E.02201
G3 X116.526 Y124.128 I-.428 J4.581 E.85773
G1 X116.816 Y124.404 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X117.168 Y124.215 E.01228
G3 X118.793 Y123.796 I1.842 J3.785 E.05189
G3 X119.402 Y123.809 I.21 J4.527 E.01874
G3 X116.767 Y124.438 I-.392 J4.191 E.72793
; WIPE_START
M204 S10000
G1 X117.168 Y124.215 E-.17454
G1 X117.59 Y124.033 E-.17466
G1 X118.031 Y123.903 E-.17473
G1 X118.484 Y123.822 E-.17467
G1 X118.645 Y123.809 E-.0614
; WIPE_END
G1 E-.04 F1800
G1 X118.582 Y131.441 Z2.2 F36000
G1 X118.441 Y148.564 Z2.2
G1 Z1.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X118.346 Y148.554 E.00316
G3 X118.777 Y139.405 I.66 J-4.554 E.44993
G3 X118.686 Y148.59 I.219 J4.595 E.49692
G1 X118.5 Y148.571 E.00619
G1 X118.429 Y148.168 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.032 Y148.092 E.01241
G3 X118.793 Y139.796 I.978 J-4.093 E.36925
G3 X119.402 Y139.809 I.21 J4.522 E.01874
G3 X118.489 Y148.175 I-.392 J4.19 E.41023
; WIPE_START
M204 S10000
G1 X118.032 Y148.092 E-.17621
G1 X117.809 Y148.038 E-.08739
G1 X117.375 Y147.884 E-.17475
G1 X116.962 Y147.684 E-.17472
G1 X116.634 Y147.478 E-.14694
; WIPE_END
G1 E-.04 F1800
G1 X124.242 Y146.863 Z2.2 F36000
G1 X141.351 Y145.48 Z2.2
G1 Z1.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.264 Y145.715 E.00833
G3 X136.346 Y148.554 I-4.269 J-1.715 E.203
G3 X136.777 Y139.405 I.654 J-4.554 E.45026
G3 X141.425 Y145.24 I.219 J4.595 E.28861
G1 X141.369 Y145.422 E.00633
G1 X141.019 Y145.236 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X140.993 Y145.358 E.00384
G3 X136.793 Y139.796 I-3.983 J-1.359 E.56018
G3 X137.402 Y139.809 I.21 J4.522 E.01874
G3 X141.117 Y144.914 I-.392 J4.19 E.2194
G1 X141.037 Y145.178 E.00848
; WIPE_START
M204 S10000
G1 X140.993 Y145.358 E-.07024
G1 X140.814 Y145.782 E-.1749
G1 X140.597 Y146.188 E-.17481
G1 X140.337 Y146.567 E-.17465
G1 X140.091 Y146.856 E-.14437
G1 X140.052 Y146.896 E-.02103
; WIPE_END
G1 E-.04 F1800
G1 X140.993 Y139.321 Z2.2 F36000
G1 X142.398 Y128.007 Z2.2
G1 Z1.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.398 Y147.992 E.66296
G3 X137.992 Y152.398 I-4.401 J.004 E.22961
G1 X118.008 Y152.398 E.66294
G3 X113.602 Y147.992 I-.004 J-4.401 E.22961
G1 X113.602 Y108.008 E1.32637
G3 X118.007 Y103.602 I4.401 J-.004 E.22961
G1 X138.073 Y103.604 E.66561
G3 X142.398 Y108.008 I-.078 J4.402 E.22687
G1 X142.398 Y127.947 E.66142
G1 X142.79 Y128.007 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X142.79 Y147.997 E.61424
G3 X137.997 Y152.79 I-4.793 J0 E.23134
G1 X118.003 Y152.79 E.61436
G3 X113.21 Y147.997 I.01 J-4.803 E.23121
G1 X113.21 Y108.003 E1.2289
G3 X118.003 Y103.21 I4.803 J.01 E.23121
G1 X138.078 Y103.212 E.61685
G3 X142.79 Y108.003 I-.083 J4.795 E.22879
G1 X142.79 Y127.947 E.61281
M204 S10000
G1 X141.985 Y127.447 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.480862
G1 F14385.478
G1 X141.966 Y127.172 E.00983
; LINE_WIDTH: 0.521167
G1 F13173.123
G1 X141.921 Y126.703 E.01839
G1 X141.985 Y127.447 F36000
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y127.995 E.01784
G1 X141.985 Y128.541 E.01781
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.967 Y128.815 E.00975
; LINE_WIDTH: 0.520583
G1 F13189.234
G1 X141.921 Y129.297 E.01885
G1 X140.838 Y131.12 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G2 X141.64 Y129.712 I-6.441 J-4.6 E.05384
G1 X141.724 Y129.628 E.00392
G1 X142.05 Y129.659 E.01086
G1 X142.05 Y130.96 E.04315
G1 X142.05 Y125.04 F36000
G1 F15476.087
G1 X142.05 Y126.34 E.04315
G1 X141.724 Y126.372 E.01086
G2 X140.838 Y124.881 I-8.4 J3.983 E.05762
G1 X139.369 Y116.341 F36000
G1 F15476.087
G1 X142.05 Y119.022 E.12578
G1 X142.05 Y121.626 E.0864
G1 X139.771 Y123.904 E.10688
G2 X138.709 Y123.357 I-4.858 J8.125 E.03967
G1 X119.302 Y103.95 E.91041
G1 X121.346 Y103.951 E.06778
G1 X118.17 Y107.126 E.14898
G2 X115.857 Y108.181 I1.171 J5.634 E.08503
G1 X114.229 Y106.553 E.07633
G2 X113.95 Y108.146 I3.847 J1.495 E.05398
G1 X114.083 Y110.706 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533103
G1 F12852.352
G1 X114.045 Y111.047 E.01371
; LINE_WIDTH: 0.499713
G1 F13791.804
G1 X114.023 Y111.322 E.01025
; LINE_WIDTH: 0.448219
G1 F15000
G1 X114.001 Y112.131 E.02674
G1 X114.024 Y112.69 E.01848
; LINE_WIDTH: 0.501792
G1 F13729.339
G1 X114.047 Y112.966 E.01034
; LINE_WIDTH: 0.533492
G1 F12842.162
G1 X114.082 Y113.294 E.01319
G1 X113.953 Y125.034 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X113.953 Y126.342 E.04338
G1 X114.271 Y126.377 E.01064
G3 X115.158 Y124.889 I18.027 J9.733 E.05744
G1 X114.082 Y126.706 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533094
G1 F12852.576
G1 X114.045 Y127.047 E.01371
; LINE_WIDTH: 0.499711
G1 F13791.876
G1 X114.023 Y127.322 E.01025
; LINE_WIDTH: 0.448218
G1 F15000
G1 X114.001 Y128.131 E.02674
G1 X114.024 Y128.69 E.01848
; LINE_WIDTH: 0.501792
G1 F13729.339
G1 X114.047 Y128.966 E.01034
; LINE_WIDTH: 0.533492
G1 F12842.162
G1 X114.082 Y129.294 E.01319
G1 X115.167 Y131.122 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G3 X114.363 Y129.715 I5.958 J-4.335 E.05383
G1 X114.271 Y129.623 E.00432
G1 X113.953 Y129.658 E.01062
G1 X113.953 Y130.966 E.04339
G1 X116.632 Y139.66 F36000
G1 F15476.087
G1 X113.954 Y136.982 E.12564
G1 X113.954 Y134.37 E.08663
G1 X116.229 Y132.095 E.10673
G2 X117.293 Y132.645 I2.955 J-4.417 E.0398
G1 X136.698 Y152.05 E.91034
G1 X134.654 Y152.05 E.06779
G1 X137.826 Y148.878 E.14881
G2 X140.141 Y147.817 I-.981 J-5.201 E.08531
G1 X141.771 Y149.447 E.07642
G2 X142.05 Y147.854 I-3.848 J-1.495 E.05398
G1 X141.921 Y145.297 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.520583
G1 F13189.214
G1 X141.967 Y144.815 E.01885
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.985 Y144.541 E.00975
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y143.995 E.01781
G1 X141.985 Y143.447 E.01784
; LINE_WIDTH: 0.480863
G1 F14385.431
G1 X141.966 Y143.172 E.00983
; LINE_WIDTH: 0.521167
G1 F13173.123
G1 X141.921 Y142.703 E.01839
G1 X142.05 Y140.421 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.05 Y142.05 E.05401
G1 X113.951 Y113.951 E1.31816
G1 X113.951 Y115.579 E.05401
G1 X121.982 Y124.049 F36000
G1 F15476.087
G3 X123.099 Y125.225 I-6.076 J6.89 E.05386
G1 X133.183 Y115.141 E.47304
G3 X132.658 Y109.63 I3.818 J-3.144 E.19491
G1 X126.979 Y103.951 E.26641
G1 X129.021 Y103.951 E.06773
G1 X123.34 Y109.632 E.2665
G3 X122.819 Y115.143 I-4.347 J2.369 E.19484
G1 X132.904 Y125.228 E.47312
G2 X132.905 Y130.771 I4.105 J2.771 E.19515
G1 X122.819 Y140.857 E.47313
G3 X123.34 Y146.368 I-3.798 J3.139 E.19499
G1 X129.022 Y152.05 E.26655
G1 X126.978 Y152.05 E.06779
G1 X132.656 Y146.372 E.26637
G3 X133.183 Y140.859 I4.358 J-2.366 E.19491
G1 X123.095 Y130.771 E.47325
G3 X121.983 Y131.95 I-4.925 J-3.528 E.05391
G1 X113.954 Y140.417 F36000
G1 F15476.087
G1 X113.955 Y142.045 E.05401
G1 X142.05 Y113.95 E1.31799
M73 P60 R6
G1 X142.05 Y115.579 E.05401
G1 X141.921 Y113.297 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.520583
G1 F13189.212
G1 X141.967 Y112.815 E.01885
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.985 Y112.541 E.00975
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y111.995 E.01781
G1 X141.985 Y111.447 E.01784
; LINE_WIDTH: 0.480863
G1 F14385.431
G1 X141.966 Y111.172 E.00983
; LINE_WIDTH: 0.521167
G1 F13173.123
G1 X141.921 Y110.703 E.01839
G1 X142.05 Y108.142 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G2 X141.777 Y106.547 I-4.329 J-.081 E.05399
G1 X140.141 Y108.183 E.07673
G2 X137.826 Y107.122 I-3.37 J4.301 E.08525
G1 X134.656 Y103.952 E.14873
G1 X136.696 Y103.952 E.06768
G1 X117.293 Y123.355 E.91025
G2 X116.229 Y123.905 I1.891 J4.967 E.0398
G1 X113.952 Y121.628 E.10681
G1 X113.952 Y119.02 E.0865
G1 X116.632 Y116.34 E.12575
; WIPE_START
G1 X115.218 Y117.754 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X114.871 Y125.379 Z2.2 F36000
G1 X114.082 Y142.706 Z2.2
G1 Z1.8
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.533093
G1 F12852.612
G1 X114.045 Y143.047 E.01371
; LINE_WIDTH: 0.499711
G1 F13791.876
G1 X114.023 Y143.322 E.01025
; LINE_WIDTH: 0.448218
G1 F15000
G1 X114.001 Y144.131 E.02674
G1 X114.024 Y144.69 E.01848
; LINE_WIDTH: 0.501792
G1 F13729.339
G1 X114.047 Y144.966 E.01034
; LINE_WIDTH: 0.533492
G1 F12842.162
G1 X114.082 Y145.294 E.01319
G1 X113.955 Y147.855 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G2 X114.227 Y149.449 I3.831 J.166 E.05403
G1 X115.858 Y147.818 E.0765
G2 X118.172 Y148.876 I3.29 J-4.136 E.08524
G1 X121.346 Y152.05 E.14889
G1 X119.302 Y152.05 E.06779
G1 X138.709 Y132.643 E.91042
G2 X139.771 Y132.095 I-2.884 J-6.886 E.03967
G1 X142.05 Y134.374 E.10692
G1 X142.05 Y136.978 E.08639
G1 X139.371 Y139.657 E.12568
; CHANGE_LAYER
; Z_HEIGHT: 2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.785 Y138.243 E-.76
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L10
M991 S0 P9 ;notify layer change


G17
G3 Z2.2 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X141.571 Y128.522
G1 Z2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F15476.087
G1 X141.5 Y128.999 E.016
G3 X136.785 Y123.404 I-4.492 J-.999 E.67853
G3 X137.689 Y123.45 I.137 J6.306 E.03004
G3 X141.586 Y128.465 I-.681 J4.551 E.23256
G1 X141.147 Y128.688 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.119 Y128.915 E.00702
G3 X136.801 Y123.796 I-4.109 J-.915 E.57476
G3 X137.402 Y123.809 I.202 J4.515 E.01847
G3 X141.194 Y128.46 I-.392 J4.191 E.20528
G1 X141.159 Y128.629 E.0053
; WIPE_START
M204 S10000
G1 X141.119 Y128.915 E-.10959
G1 X140.986 Y129.355 E-.17494
G1 X140.814 Y129.782 E-.17476
G1 X140.597 Y130.188 E-.17474
M73 P61 R6
G1 X140.41 Y130.461 E-.12597
; WIPE_END
G1 E-.04 F1800
G1 X140.831 Y122.84 Z2.4 F36000
G1 X141.486 Y111.003 Z2.4
G1 Z2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.548 Y111.248 E.00837
G3 X136.785 Y107.404 I-4.54 J.753 E.73698
G3 X137.689 Y107.45 I.137 J6.306 E.03004
G3 X141.438 Y110.756 I-.681 J4.551 E.17531
G1 X141.475 Y110.944 E.00636
G1 X141.066 Y110.931 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.119 Y111.085 E.005
G3 X136.801 Y107.796 I-4.109 J.915 E.63143
G3 X137.402 Y107.809 I.202 J4.517 E.01847
G3 X140.994 Y110.642 I-.392 J4.191 E.14861
G1 X141.052 Y110.873 E.00733
; WIPE_START
M204 S10000
G1 X141.119 Y111.085 E-.08456
G1 X141.154 Y111.313 E-.0876
G1 X141.204 Y111.77 E-.17473
G1 X141.204 Y112.23 E-.17465
G1 X141.185 Y112.459 E-.0875
G1 X141.12 Y112.851 E-.15096
; WIPE_END
G1 E-.04 F1800
G1 X133.682 Y111.138 Z2.4 F36000
G1 X117.961 Y107.518 Z2.4
G1 Z2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X118.436 Y107.435 E.01601
G3 X118.785 Y107.404 I.572 J4.565 E.01164
G3 X119.689 Y107.45 I.137 J6.306 E.03004
G3 X117.903 Y107.534 I-.681 J4.551 E.89931
G1 X117.956 Y107.925 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.032 Y107.906 E.00241
G3 X118.801 Y107.796 I.978 J4.094 E.02391
G3 X119.402 Y107.809 I.202 J4.517 E.01847
G3 X117.592 Y108.037 I-.392 J4.191 E.75617
G1 X117.899 Y107.943 E.00987
; WIPE_START
M204 S10000
G1 X118.032 Y107.906 E-.05254
G1 X118.484 Y107.822 E-.1746
G1 X118.801 Y107.796 E-.1211
G1 X119.402 Y107.809 E-.22829
G1 X119.63 Y107.837 E-.08737
G1 X119.878 Y107.889 E-.09611
; WIPE_END
G1 E-.04 F1800
G1 X118.348 Y115.366 Z2.4 F36000
G1 X116.559 Y124.106 Z2.4
G1 Z2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X116.774 Y123.978 E.00831
G3 X118.785 Y123.404 I2.234 J4.023 E.06998
G3 X119.689 Y123.45 I.137 J6.306 E.03004
G3 X116.349 Y124.245 I-.681 J4.551 E.84235
G1 X116.509 Y124.139 E.00635
G1 X116.84 Y124.391 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X117.168 Y124.215 E.01143
G3 X118.801 Y123.796 I1.842 J3.785 E.05216
G3 X119.402 Y123.809 I.202 J4.515 E.01847
G3 X116.767 Y124.438 I-.392 J4.191 E.72793
G1 X116.79 Y124.423 E.00085
; WIPE_START
M204 S10000
G1 X117.168 Y124.215 E-.16406
G1 X117.59 Y124.033 E-.17462
G1 X118.031 Y123.903 E-.17475
G1 X118.484 Y123.822 E-.17467
G1 X118.672 Y123.807 E-.07191
; WIPE_END
G1 E-.04 F1800
G1 X118.6 Y131.439 Z2.4 F36000
G1 X118.436 Y148.561 Z2.4
G1 Z2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X118.188 Y148.528 E.00833
G3 X118.785 Y139.404 I.821 J-4.528 E.44476
G3 X119.689 Y139.45 I.138 J6.304 E.03004
G3 X118.686 Y148.591 I-.681 J4.551 E.46758
G1 X118.496 Y148.568 E.00634
G1 X118.424 Y148.167 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.032 Y148.094 E.01225
G3 X118.801 Y139.796 I.979 J-4.094 E.36956
G3 X119.402 Y139.809 I.202 J4.509 E.01847
G3 X118.484 Y148.176 I-.392 J4.191 E.4105
G1 X118.483 Y148.176 E.00003
; WIPE_START
M204 S10000
G1 X118.032 Y148.094 E-.17426
G1 X117.809 Y148.038 E-.08736
G1 X117.375 Y147.884 E-.17476
G1 X116.962 Y147.684 E-.17472
G1 X116.63 Y147.476 E-.1489
; WIPE_END
G1 E-.04 F1800
G1 X124.237 Y146.856 Z2.4 F36000
G1 X141.363 Y145.463 Z2.4
G1 Z2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.364 Y145.484 E.00071
G3 X136.785 Y139.404 I-4.356 J-1.484 E.66178
G3 X137.689 Y139.45 I.138 J6.304 E.03004
G3 X141.5 Y144.999 I-.681 J4.551 E.25051
G1 X141.38 Y145.405 E.01404
G1 X141.02 Y145.233 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X140.995 Y145.358 E.00395
G3 X136.801 Y139.796 I-3.984 J-1.358 E.56058
G3 X137.402 Y139.809 I.202 J4.509 E.01847
G3 X141.119 Y144.915 I-.392 J4.191 E.21945
G1 X141.038 Y145.175 E.00838
; WIPE_START
M204 S10000
G1 X140.995 Y145.358 E-.07153
G1 X140.814 Y145.782 E-.17499
G1 X140.597 Y146.188 E-.17474
G1 X140.337 Y146.567 E-.17472
G1 X140.192 Y146.745 E-.08742
G1 X140.052 Y146.891 E-.07661
; WIPE_END
G1 E-.04 F1800
G1 X140.993 Y139.316 Z2.4 F36000
G1 X142.398 Y128.008 Z2.4
G1 Z2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.398 Y147.992 E.66293
G3 X137.992 Y152.398 I-4.41 J-.005 E.22948
G1 X118.008 Y152.398 E.66294
G3 X113.602 Y147.992 I-.004 J-4.401 E.22961
G1 X113.602 Y108.008 E1.32637
G3 X118.008 Y103.602 I4.41 J.005 E.22948
G1 X138.083 Y103.604 E.66594
G3 X142.398 Y108.008 I-.088 J4.402 E.22654
G1 X142.398 Y127.948 E.66145
G1 X142.79 Y128.008 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X142.79 Y147.997 E.61422
G3 X137.997 Y152.79 I-4.793 J0 E.23134
G1 X118.003 Y152.79 E.61436
G3 X113.21 Y147.997 I0 J-4.793 E.23134
G1 X113.21 Y108.003 E1.2289
G3 X118.003 Y103.21 I4.803 J.01 E.23121
G1 X138.087 Y103.212 E.61714
G3 X142.79 Y108.003 I-.093 J4.795 E.22849
G1 X142.79 Y127.948 E.61284
M204 S10000
G1 X141.985 Y127.447 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.480862
G1 F14385.47
G1 X141.966 Y127.172 E.00982
; LINE_WIDTH: 0.521165
G1 F13173.175
G1 X141.921 Y126.703 E.01839
G1 X141.985 Y127.447 F36000
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y127.995 E.01784
G1 X141.985 Y128.541 E.01781
; LINE_WIDTH: 0.479225
G1 F14439.45
G1 X141.967 Y128.815 E.00975
; LINE_WIDTH: 0.520584
G1 F13189.196
G1 X141.921 Y129.297 E.01885
G1 X142.05 Y130.96 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.05 Y129.659 E.04315
G1 X141.724 Y129.628 E.01086
G3 X140.838 Y131.119 I-8.402 J-3.984 E.05762
; WIPE_START
G1 X141.233 Y130.568 E-.25762
G1 X141.724 Y129.628 E-.40305
G1 X141.984 Y129.653 E-.09933
; WIPE_END
G1 E-.04 F1800
G1 X140.84 Y124.879 Z2.4 F36000
G1 Z2
G1 E.8 F1800
G1 F15476.087
G3 X141.64 Y126.288 I-6.694 J4.73 E.05385
G1 X141.724 Y126.372 E.00392
G1 X142.05 Y126.341 E.01086
G1 X142.05 Y125.04 E.04315
G1 X142.05 Y115.579 F36000
G1 F15476.087
G1 X142.05 Y113.95 E.05401
G1 X113.955 Y142.045 E1.31799
G1 X113.954 Y140.417 E.05401
G1 X114.082 Y142.706 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533086
G1 F12852.797
G1 X114.045 Y143.048 E.01371
; LINE_WIDTH: 0.499694
G1 F13792.402
G1 X114.023 Y143.322 E.01024
; LINE_WIDTH: 0.44822
G1 F15000
G1 X114.001 Y144.131 E.02674
G1 X114.024 Y144.69 E.01848
; LINE_WIDTH: 0.50176
G1 F13730.278
G1 X114.046 Y144.965 E.01032
; LINE_WIDTH: 0.533468
G1 F12842.78
G1 X114.083 Y145.294 E.01321
G1 X113.953 Y130.966 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X113.953 Y129.658 E.04339
G1 X114.271 Y129.623 E.01062
G3 X114.701 Y130.456 I-3.524 J2.345 E.03115
G2 X115.158 Y131.111 I3.213 J-1.754 E.02652
G1 X114.083 Y129.294 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533478
G1 F12842.524
G1 X114.046 Y128.966 E.0132
; LINE_WIDTH: 0.50178
G1 F13729.692
G1 X114.024 Y128.69 E.01033
; LINE_WIDTH: 0.448222
G1 F15000
G1 X114.001 Y128.131 E.01848
G1 X114.023 Y127.322 E.02674
; LINE_WIDTH: 0.499702
G1 F13792.161
G1 X114.045 Y127.048 E.01024
; LINE_WIDTH: 0.533081
G1 F12852.936
G1 X114.083 Y126.706 E.01371
G1 X115.158 Y124.889 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G2 X114.271 Y126.377 I17.554 J11.467 E.05745
G1 X113.953 Y126.342 E.01064
G1 X113.953 Y125.034 E.04338
G1 X116.632 Y116.34 F36000
G1 F15476.087
G1 X113.952 Y119.02 E.12575
G1 X113.952 Y121.628 E.0865
G1 X116.226 Y123.902 E.10666
G3 X117.293 Y123.355 I3.169 J4.875 E.03983
G1 X136.696 Y103.952 E.91024
G1 X134.656 Y103.952 E.06767
G1 X137.826 Y107.122 E.14872
G3 X140.145 Y108.179 I-.878 J5.001 E.08545
G1 X141.777 Y106.547 E.07655
G3 X142.05 Y108.142 I-4.056 J1.514 E.05399
G1 X141.921 Y110.703 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521155
G1 F13173.451
G1 X141.966 Y111.172 E.01839
; LINE_WIDTH: 0.480863
G1 F14385.452
G1 X141.985 Y111.447 E.00983
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y111.995 E.01784
G1 X141.985 Y112.541 E.01781
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.967 Y112.815 E.00975
; LINE_WIDTH: 0.520582
G1 F13189.247
G1 X141.921 Y113.297 E.01885
; WIPE_START
G1 X141.967 Y112.815 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.232 Y120.412 Z2.4 F36000
G1 X139.369 Y139.659 Z2.4
G1 Z2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.05 Y136.978 E.12578
G1 X142.05 Y134.374 E.0864
G1 X139.771 Y132.095 E.10692
G3 X138.709 Y132.643 I-3.949 J-6.344 E.03967
G1 X119.302 Y152.05 E.91042
G1 X121.346 Y152.05 E.06779
G1 X118.17 Y148.874 E.14899
G3 X115.858 Y147.818 I1.154 J-5.586 E.08502
G1 X114.229 Y149.446 E.0764
G3 X113.955 Y147.854 I5.288 J-1.73 E.0538
; WIPE_START
G1 X113.992 Y148.572 E-.27326
G1 X114.229 Y149.446 E-.34439
G1 X114.494 Y149.182 E-.14236
; WIPE_END
G1 E-.04 F1800
G1 X117.536 Y142.182 Z2.4 F36000
G1 X121.982 Y131.951 Z2.4
G1 Z2
G1 E.8 F1800
G1 F15476.087
G2 X123.099 Y130.775 I-6.071 J-6.885 E.05386
G1 X133.183 Y140.859 E.47304
G2 X132.658 Y146.37 I3.826 J3.145 E.19487
G1 X126.978 Y152.05 E.26645
G1 X129.022 Y152.05 E.06779
G1 X123.34 Y146.368 E.26655
G2 X122.821 Y140.855 I-4.326 J-2.374 E.19501
G1 X132.905 Y130.771 E.47305
G3 X132.904 Y125.228 I4.105 J-2.772 E.19515
G1 X122.819 Y115.143 E.4731
G2 X123.34 Y109.632 I-3.828 J-3.142 E.19485
G1 X129.021 Y103.951 E.26649
G1 X126.979 Y103.951 E.06772
G1 X132.658 Y109.63 E.26641
G2 X133.183 Y115.141 I4.35 J2.367 E.19487
G1 X123.095 Y125.229 E.47325
G2 X121.983 Y124.05 I-4.934 J3.536 E.05391
G1 X113.951 Y115.579 F36000
G1 F15476.087
G1 X113.951 Y113.951 E.05401
G1 X142.05 Y142.05 E1.31816
G1 X142.05 Y140.421 E.05401
G1 X141.921 Y142.703 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521165
G1 F13173.175
G1 X141.966 Y143.172 E.01839
; LINE_WIDTH: 0.480863
G1 F14385.452
G1 X141.985 Y143.447 E.00983
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y143.995 E.01784
G1 X141.985 Y144.541 E.01781
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.967 Y144.815 E.00975
; LINE_WIDTH: 0.520582
G1 F13189.248
G1 X141.921 Y145.297 E.01885
G1 X142.05 Y147.854 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G3 X141.771 Y149.446 I-4.127 J.097 E.05398
G1 X140.141 Y147.817 E.07642
G3 X137.826 Y148.878 I-3.297 J-4.141 E.08531
G1 X134.654 Y152.05 E.14881
G1 X136.698 Y152.05 E.06779
G1 X117.293 Y132.645 E.91034
G3 X116.226 Y132.098 I2.103 J-5.422 E.03983
G1 X113.954 Y134.37 E.10659
G1 X113.954 Y136.982 E.08663
G1 X116.632 Y139.66 E.12564
; WIPE_START
G1 X115.218 Y138.246 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X114.871 Y130.621 Z2.4 F36000
G1 X114.083 Y113.294 Z2.4
G1 Z2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.533478
G1 F12842.517
G1 X114.046 Y112.965 E.01321
; LINE_WIDTH: 0.50176
G1 F13730.278
G1 X114.024 Y112.69 E.01032
; LINE_WIDTH: 0.44822
G1 F15000
G1 X114.001 Y112.131 E.01848
G1 X114.023 Y111.322 E.02674
; LINE_WIDTH: 0.499694
G1 F13792.402
G1 X114.045 Y111.048 E.01024
; LINE_WIDTH: 0.533086
G1 F12852.798
G1 X114.082 Y110.706 E.01371
G1 X113.95 Y108.146 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G3 X114.229 Y106.553 I4.126 J-.097 E.05398
G1 X115.857 Y108.181 E.07634
G3 X118.17 Y107.126 I3.482 J4.575 E.08503
G1 X121.346 Y103.951 E.14898
G1 X119.302 Y103.95 E.06777
G1 X138.709 Y123.357 E.91041
G3 X139.771 Y123.905 I-2.884 J6.885 E.03967
G1 X142.05 Y121.626 E.10692
G1 X142.05 Y119.022 E.08639
G1 X139.369 Y116.341 E.12578
; CHANGE_LAYER
; Z_HEIGHT: 2.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.783 Y117.755 E-.76
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L11
M991 S0 P10 ;notify layer change


G17
G3 Z2.4 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X141.568 Y128.502
G1 Z2.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F15476.087
G1 X141.534 Y128.75 E.00831
G3 X136.329 Y132.551 I-4.539 J-.75 E.2369
G3 X136.794 Y123.404 I.671 J-4.551 E.45026
G3 X141.589 Y128.251 I.201 J4.596 E.2547
G1 X141.573 Y128.442 E.00636
G1 X141.14 Y128.732 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.12 Y128.915 E.00566
G3 X136.81 Y123.796 I-4.109 J-.915 E.57501
G3 X137.402 Y123.809 I.194 J4.508 E.0182
G3 X141.195 Y128.46 I-.391 J4.191 E.2053
G1 X141.152 Y128.673 E.00667
; WIPE_START
M204 S10000
G1 X141.12 Y128.915 E-.09272
G1 X140.986 Y129.356 E-.17498
G1 X140.814 Y129.782 E-.1747
G1 X140.597 Y130.188 E-.17484
G1 X140.385 Y130.497 E-.14275
; WIPE_END
G1 E-.04 F1800
G1 X140.875 Y138.114 Z2.6 F36000
G1 X141.35 Y145.5 Z2.6
G1 Z2.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.164 Y145.945 E.01601
G3 X136.329 Y148.551 I-4.168 J-1.946 E.19525
G3 X133.364 Y146.819 I.708 J-4.615 E.11665
G3 X136.794 Y139.404 I3.636 J-2.819 E.33352
G3 X141.363 Y145.442 I.201 J4.596 E.29505
G1 X141.021 Y145.229 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X140.995 Y145.359 E.00405
G3 X136.81 Y139.796 I-3.984 J-1.358 E.56084
G3 X137.402 Y139.809 I.194 J4.504 E.0182
G3 X141.12 Y144.915 I-.391 J4.191 E.21946
G1 X141.039 Y145.172 E.00828
; WIPE_START
M204 S10000
G1 X140.995 Y145.359 E-.07282
G1 X140.814 Y145.782 E-.17494
G1 X140.597 Y146.188 E-.17484
G1 X140.337 Y146.567 E-.17465
G1 X140.058 Y146.891 E-.16275
; WIPE_END
G1 E-.04 F1800
G1 X132.448 Y147.48 Z2.6 F36000
G1 X118.44 Y148.564 Z2.6
G1 Z2.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X118.329 Y148.551 E.00372
G3 X118.794 Y139.404 I.677 J-4.551 E.44993
G3 X118.686 Y148.59 I.206 J4.596 E.4967
G1 X118.5 Y148.57 E.00621
G1 X118.418 Y148.167 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.032 Y148.094 E.01208
G3 X118.81 Y139.796 I.979 J-4.094 E.3698
G3 X119.402 Y139.809 I.194 J4.503 E.0182
G3 X118.484 Y148.177 I-.391 J4.191 E.41054
G1 X118.478 Y148.176 E.0002
; WIPE_START
M204 S10000
G1 X118.032 Y148.094 E-.17217
G1 X117.809 Y148.038 E-.0874
G1 X117.375 Y147.884 E-.17474
G1 X116.962 Y147.684 E-.17468
M73 P62 R6
G1 X116.625 Y147.473 E-.15101
; WIPE_END
G1 E-.04 F1800
G1 X116.667 Y139.84 Z2.6 F36000
G1 X116.754 Y123.984 Z2.6
G1 Z2.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X116.774 Y123.977 E.00069
G3 X118.794 Y123.404 I2.232 J4.024 E.07027
G3 X118.329 Y132.551 I.206 J4.596 E.50862
G3 X116.349 Y124.244 I.677 J-4.551 E.36299
G1 X116.704 Y124.016 E.014
G1 X116.866 Y124.376 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X116.965 Y124.322 E.00346
G3 X118.81 Y123.796 I2.046 J3.679 E.05948
G3 X119.402 Y123.809 I.194 J4.508 E.0182
G3 X116.576 Y124.566 I-.391 J4.191 E.72087
G1 X116.816 Y124.409 E.00881
; WIPE_START
M204 S10000
G1 X116.965 Y124.322 E-.06559
G1 X117.166 Y124.21 E-.08739
G1 X117.59 Y124.033 E-.17472
G1 X118.031 Y123.903 E-.17473
G1 X118.484 Y123.822 E-.17468
G1 X118.701 Y123.804 E-.08288
; WIPE_END
G1 E-.04 F1800
G1 X118.354 Y116.18 Z2.6 F36000
G1 X117.96 Y107.518 Z2.6
G1 Z2.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X118.436 Y107.435 E.01601
G3 X118.794 Y107.404 I.57 J4.566 E.01193
G3 X118.329 Y116.551 I.201 J4.596 E.50826
G3 X117.903 Y107.533 I.677 J-4.551 E.42
G1 X117.946 Y107.928 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.032 Y107.906 E.00272
G3 X118.81 Y107.796 I.979 J4.094 E.02418
G3 X119.402 Y107.809 I.194 J4.508 E.0182
G3 X117.592 Y108.037 I-.391 J4.191 E.75616
G1 X117.889 Y107.946 E.00955
; WIPE_START
M204 S10000
G1 X118.032 Y107.906 E-.05644
G1 X118.484 Y107.822 E-.17462
G1 X118.81 Y107.796 E-.12442
G1 X119.402 Y107.809 E-.22497
G1 X119.856 Y107.878 E-.17465
G1 X119.869 Y107.881 E-.0049
; WIPE_END
G1 E-.04 F1800
G1 X127.429 Y108.929 Z2.6 F36000
G1 X141.457 Y110.874 Z2.6
G1 Z2.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.539 Y111.249 E.01275
G3 X136.329 Y116.551 I-4.539 J.751 E.28708
G3 X133.364 Y114.819 I.708 J-4.615 E.11665
G3 X136.794 Y107.404 I3.636 J-2.819 E.33352
G3 X141.43 Y110.759 I.206 J4.596 E.20486
G1 X141.443 Y110.815 E.00194
G1 X141.066 Y110.919 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.089 Y110.956 E.00133
G3 X136.81 Y107.796 I-4.078 J1.044 E.63576
G3 X137.402 Y107.809 I.194 J4.508 E.0182
G3 X140.995 Y110.641 I-.391 J4.191 E.14862
G1 X141.051 Y110.861 E.00696
; WIPE_START
M204 S10000
G1 X141.089 Y110.956 E-.03885
G1 X141.154 Y111.313 E-.13797
G1 X141.204 Y111.77 E-.17473
G1 X141.204 Y112.23 E-.17465
G1 X141.154 Y112.687 E-.17473
G1 X141.124 Y112.84 E-.05908
; WIPE_END
G1 E-.04 F1800
G1 X141.763 Y120.445 Z2.6 F36000
G1 X142.398 Y128.009 Z2.6
G1 Z2.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.398 Y147.992 E.6629
G3 X137.992 Y152.398 I-4.401 J.004 E.22961
G1 X118.008 Y152.398 E.66294
G3 X113.602 Y147.992 I-.004 J-4.401 E.22961
G1 X113.602 Y108.008 E1.32637
G3 X118.007 Y103.602 I4.401 J-.004 E.22961
G1 X138.092 Y103.604 E.66624
G3 X142.398 Y108.008 I-.098 J4.403 E.22623
G1 X142.398 Y127.949 E.66148
G1 X142.79 Y128.009 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X142.79 Y147.997 E.61419
G3 X137.997 Y152.79 I-4.793 J0 E.23134
G1 X118.003 Y152.79 E.61436
G3 X113.21 Y147.997 I.01 J-4.803 E.23121
G1 X113.21 Y108.003 E1.2289
G3 X116.524 Y103.445 I4.801 J.006 E.18507
G3 X118.003 Y103.21 I1.489 J4.611 E.04621
G1 X138.097 Y103.212 E.61743
G3 X142.79 Y108.003 I-.103 J4.795 E.22819
G1 X142.79 Y127.949 E.61287
M204 S10000
G1 X141.985 Y127.447 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.480862
G1 F14385.47
G1 X141.966 Y127.172 E.00982
; LINE_WIDTH: 0.521165
G1 F13173.175
G1 X141.921 Y126.703 E.01839
G1 X141.985 Y127.447 F36000
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y127.995 E.01784
G1 X141.985 Y128.541 E.01781
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.967 Y128.815 E.00975
; LINE_WIDTH: 0.52058
G1 F13189.321
G1 X141.921 Y129.297 E.01885
G1 X140.837 Y131.12 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G2 X141.724 Y129.628 I-12.86 J-8.651 E.05758
G1 X142.05 Y129.659 E.01086
G1 X142.05 Y130.96 E.04315
G1 X142.05 Y125.04 F36000
G1 F15476.087
G1 X142.05 Y126.341 E.04315
G1 X141.724 Y126.372 E.01086
G2 X140.84 Y124.879 I-8.657 J4.114 E.05763
G1 X139.369 Y116.341 F36000
G1 F15476.087
G1 X142.05 Y119.022 E.12578
G1 X142.05 Y121.626 E.0864
G1 X139.771 Y123.905 E.10692
G2 X138.709 Y123.357 I-3.946 J6.339 E.03967
G1 X119.302 Y103.95 E.91041
G1 X121.345 Y103.951 E.06777
G1 X118.17 Y107.126 E.14897
G2 X115.857 Y108.181 I1.168 J5.627 E.08503
G1 X114.224 Y106.549 E.07657
G2 X113.95 Y108.143 I4.005 J1.509 E.05399
G1 X114.083 Y110.706 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.5331
G1 F12852.432
G1 X114.045 Y111.047 E.01371
; LINE_WIDTH: 0.499723
G1 F13791.516
G1 X114.023 Y111.322 E.01025
; LINE_WIDTH: 0.448213
G1 F15000
G1 X114.001 Y112.131 E.02674
G1 X114.024 Y112.69 E.01847
; LINE_WIDTH: 0.501761
G1 F13730.255
G1 X114.047 Y112.966 E.01035
; LINE_WIDTH: 0.533475
G1 F12842.616
G1 X114.082 Y113.294 E.01319
G1 X113.953 Y125.034 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X113.953 Y126.342 E.04338
G1 X114.271 Y126.377 E.01064
G2 X114.702 Y125.543 I-4.491 J-2.845 E.03116
G3 X115.158 Y124.889 I3.207 J1.751 E.02649
G1 X114.082 Y126.706 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533111
G1 F12852.131
G1 X114.045 Y127.047 E.01371
; LINE_WIDTH: 0.499723
G1 F13791.516
G1 X114.023 Y127.322 E.01025
; LINE_WIDTH: 0.448213
G1 F15000
G1 X114.001 Y128.131 E.02674
G1 X114.024 Y128.69 E.01847
; LINE_WIDTH: 0.501761
G1 F13730.255
G1 X114.047 Y128.966 E.01035
; LINE_WIDTH: 0.533475
G1 F12842.616
G1 X114.082 Y129.294 E.01319
G1 X115.167 Y131.122 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G3 X114.363 Y129.715 I5.959 J-4.336 E.05383
G1 X114.271 Y129.623 E.00432
G1 X113.953 Y129.658 E.01062
G1 X113.953 Y130.966 E.04339
G1 X116.632 Y139.66 F36000
G1 F15476.087
G1 X113.954 Y136.982 E.12564
G1 X113.954 Y134.37 E.08663
G1 X116.227 Y132.097 E.10666
G2 X117.293 Y132.645 I2.941 J-4.405 E.03985
G1 X136.698 Y152.05 E.9103
G1 X134.654 Y152.05 E.06779
G1 X137.826 Y148.878 E.14881
G2 X140.145 Y147.821 I-1.014 J-5.3 E.08534
G1 X141.771 Y149.447 E.07624
G2 X142.05 Y147.854 I-3.847 J-1.495 E.05398
G1 X141.921 Y145.297 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.520587
G1 F13189.117
G1 X141.967 Y144.815 E.01885
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.985 Y144.541 E.00975
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y143.995 E.01781
G1 X141.985 Y143.447 E.01784
; LINE_WIDTH: 0.480863
G1 F14385.452
G1 X141.966 Y143.172 E.00983
; LINE_WIDTH: 0.521165
G1 F13173.175
G1 X141.921 Y142.703 E.01839
G1 X142.05 Y140.421 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.05 Y142.05 E.05401
G1 X113.951 Y113.951 E1.31816
G1 X113.951 Y115.579 E.05401
G1 X121.983 Y124.05 F36000
G1 F15476.087
G3 X123.096 Y125.228 I-4.49 J5.356 E.05388
G1 X133.183 Y115.141 E.4732
G3 X132.656 Y109.628 I3.804 J-3.145 E.19504
G1 X126.979 Y103.951 E.26632
G1 X129.021 Y103.952 E.06771
G1 X123.34 Y109.632 E.26649
G3 X122.818 Y115.142 I-4.344 J2.368 E.19483
G1 X132.905 Y125.229 E.47318
G2 X132.905 Y130.771 I4.102 J2.771 E.19513
G1 X122.82 Y140.856 E.4731
G3 X123.344 Y146.372 I-3.848 J3.149 E.19496
G1 X129.022 Y152.05 E.26634
G1 X126.978 Y152.05 E.06779
G1 X132.658 Y146.37 E.26645
G3 X133.183 Y140.859 I4.35 J-2.366 E.19487
G1 X123.095 Y130.77 E.47325
G3 X121.981 Y131.947 I-6.042 J-4.604 E.05383
G1 X113.954 Y140.417 F36000
G1 F15476.087
G1 X113.955 Y142.045 E.05401
G1 X140.572 Y115.429 E1.24866
G3 X142.05 Y113.95 I10.791 J9.31 E.0694
G1 X142.05 Y115.579 E.05401
G1 X141.921 Y113.297 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.520587
G1 F13189.117
G1 X141.967 Y112.815 E.01885
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.985 Y112.541 E.00975
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y111.995 E.01781
G1 X141.985 Y111.447 E.01784
; LINE_WIDTH: 0.480863
G1 F14385.452
G1 X141.966 Y111.172 E.00983
; LINE_WIDTH: 0.521165
G1 F13173.175
G1 X141.921 Y110.703 E.01839
G1 X142.05 Y108.142 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G2 X141.777 Y106.547 I-4.329 J-.081 E.05399
G1 X140.141 Y108.183 E.07673
G2 X137.826 Y107.122 I-3.384 J4.332 E.08524
G1 X134.656 Y103.952 E.14871
G1 X136.696 Y103.953 E.06765
G1 X117.293 Y123.355 E.91023
G2 X116.227 Y123.903 I1.637 J4.492 E.03984
G1 X113.952 Y121.628 E.10674
G1 X113.952 Y119.02 E.0865
G1 X116.628 Y116.344 E.12554
; WIPE_START
G1 X115.214 Y117.758 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X114.868 Y125.383 Z2.6 F36000
G1 X114.083 Y142.706 Z2.6
G1 Z2.2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.5331
G1 F12852.432
G1 X114.045 Y143.047 E.01371
; LINE_WIDTH: 0.499723
G1 F13791.516
G1 X114.023 Y143.322 E.01025
; LINE_WIDTH: 0.448213
G1 F15000
G1 X114.001 Y144.131 E.02674
G1 X114.024 Y144.69 E.01847
; LINE_WIDTH: 0.501761
G1 F13730.255
G1 X114.047 Y144.966 E.01035
; LINE_WIDTH: 0.533475
G1 F12842.616
G1 X114.082 Y145.294 E.01319
G1 X113.955 Y147.855 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G2 X114.227 Y149.449 I3.831 J.166 E.05403
G1 X115.858 Y147.818 E.0765
G2 X118.173 Y148.876 I3.293 J-4.14 E.08527
G1 X121.346 Y152.05 E.14886
G1 X119.302 Y152.05 E.06779
G1 X138.709 Y132.643 E.91042
G2 X139.772 Y132.096 I-3.005 J-7.151 E.03969
G1 X142.05 Y134.374 E.10685
G1 X142.05 Y136.978 E.08639
G1 X139.369 Y139.659 E.12578
; CHANGE_LAYER
; Z_HEIGHT: 2.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.783 Y138.245 E-.76
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L12
M991 S0 P11 ;notify layer change


G17
G3 Z2.6 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X141.568 Y128.502
G1 Z2.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F15476.087
G1 X141.539 Y128.751 E.00832
G3 X136.32 Y132.55 I-4.539 J-.751 E.23735
G3 X136.803 Y123.404 I.68 J-4.55 E.45025
G3 X141.594 Y128.251 I.197 J4.596 E.25459
G1 X141.574 Y128.442 E.00637
G1 X141.133 Y128.776 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.114 Y128.914 E.00427
G3 X136.819 Y123.795 I-4.106 J-.916 E.57492
G3 X137.63 Y123.837 I.105 J5.84 E.02498
G3 X141.189 Y128.46 I-.622 J4.16 E.19808
G1 X141.143 Y128.717 E.00803
; WIPE_START
M204 S10000
G1 X141.114 Y128.914 E-.07553
G1 X140.986 Y129.356 E-.17482
G1 X140.906 Y129.571 E-.08742
G1 X140.711 Y129.988 E-.1747
G1 X140.597 Y130.188 E-.08743
G1 X140.359 Y130.535 E-.16011
; WIPE_END
G1 E-.04 F1800
G1 X140.774 Y122.914 Z2.8 F36000
G1 X141.436 Y110.778 Z2.8
G1 Z2.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.534 Y111.25 E.01601
G3 X136.32 Y116.55 I-4.539 J.75 E.28715
G3 X136.803 Y107.404 I.68 J-4.55 E.45025
G3 X141.414 Y110.722 I.192 J4.596 E.20313
G1 X141.063 Y110.906 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.161 Y111.312 E.01282
G3 X136.819 Y107.795 I-4.152 J.688 E.62489
G3 X137.63 Y107.837 I.105 J5.84 E.02498
G3 X141.056 Y110.847 I-.622 J4.163 E.14808
; WIPE_START
M204 S10000
G1 X141.161 Y111.312 E-.18105
G1 X141.204 Y111.77 E-.17489
G1 X141.204 Y112.23 E-.17465
G1 X141.185 Y112.459 E-.0875
G1 X141.124 Y112.828 E-.14191
; WIPE_END
G1 E-.04 F1800
G1 X133.591 Y114.059 Z2.8 F36000
G1 X118.334 Y116.552 Z2.8
G1 Z2.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X118.32 Y116.55 E.00046
G3 X118.803 Y107.404 I.686 J-4.55 E.44993
G3 X118.686 Y116.59 I.197 J4.596 E.4964
G1 X118.393 Y116.558 E.00976
G1 X118.379 Y116.162 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G3 X118.819 Y107.795 I.629 J-4.162 E.38108
G3 X119.63 Y107.837 I.105 J5.84 E.02498
G3 X118.438 Y116.171 I-.622 J4.163 E.40469
; WIPE_START
M204 S10000
G1 X118.031 Y116.097 E-.15717
G1 X117.59 Y115.967 E-.17468
G1 X117.166 Y115.79 E-.17472
G1 X116.962 Y115.684 E-.08743
G1 X116.592 Y115.452 E-.166
; WIPE_END
G1 E-.04 F1800
G1 X116.738 Y123.083 Z2.8 F36000
G1 X116.755 Y123.984 Z2.8
G1 Z2.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X116.774 Y123.977 E.00066
G3 X118.803 Y123.404 I2.232 J4.024 E.07056
G3 X118.32 Y132.55 I.192 J4.596 E.50826
G3 X116.349 Y124.244 I.686 J-4.55 E.36271
G1 X116.705 Y124.016 E.01402
G1 X116.89 Y124.361 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X116.964 Y124.321 E.0026
G3 X118.819 Y123.795 I2.044 J3.677 E.05976
G3 X119.63 Y123.837 I.105 J5.84 E.02498
G3 X116.576 Y124.566 I-.622 J4.16 E.71327
G1 X116.84 Y124.394 E.00968
; WIPE_START
M204 S10000
G1 X116.964 Y124.321 E-.05485
G1 X117.376 Y124.116 E-.17461
G1 X117.809 Y123.962 E-.17473
G1 X118.031 Y123.903 E-.08744
G1 X118.484 Y123.822 E-.17468
G1 X118.729 Y123.802 E-.09369
; WIPE_END
G1 E-.04 F1800
G1 X118.607 Y131.434 Z2.8 F36000
G1 X118.334 Y148.552 Z2.8
G1 Z2.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X118.32 Y148.55 E.00046
G3 X118.803 Y139.404 I.686 J-4.55 E.44993
G3 X118.686 Y148.59 I.197 J4.596 E.4964
G1 X118.393 Y148.558 E.00976
G1 X118.412 Y148.166 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.379 Y148.162 E.00102
G3 X118.819 Y139.795 I.629 J-4.162 E.38108
G3 X119.63 Y139.837 I.105 J5.84 E.02498
G3 X118.713 Y148.199 I-.622 J4.163 E.39621
G1 X118.471 Y148.173 E.00747
; WIPE_START
M204 S10000
G1 X118.379 Y148.162 E-.0354
G1 X118.031 Y148.097 E-.13438
G1 X117.59 Y147.967 E-.17468
G1 X117.166 Y147.79 E-.17472
G1 X116.962 Y147.684 E-.08743
G1 X116.62 Y147.469 E-.15338
; WIPE_END
G1 E-.04 F1800
G1 X124.228 Y146.857 Z2.8 F36000
G1 X141.351 Y145.479 Z2.8
G1 Z2.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.264 Y145.715 E.00834
G3 X136.32 Y148.55 I-4.268 J-1.715 E.20387
G3 X136.803 Y139.404 I.68 J-4.55 E.45025
G3 X141.425 Y145.24 I.192 J4.596 E.28774
G1 X141.369 Y145.422 E.00632
G1 X141.022 Y145.226 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X140.992 Y145.358 E.00414
G3 X136.819 Y139.795 I-3.984 J-1.358 E.56118
G3 X137.63 Y139.837 I.105 J5.84 E.02498
G3 X141.117 Y144.914 I-.622 J4.163 E.21228
G1 X141.039 Y145.169 E.00818
; WIPE_START
M204 S10000
G1 X140.992 Y145.358 E-.07391
G1 X140.906 Y145.571 E-.08752
M73 P63 R6
G1 X140.711 Y145.988 E-.1747
G1 X140.597 Y146.188 E-.08743
G1 X140.337 Y146.567 E-.17468
G1 X140.06 Y146.889 E-.16176
; WIPE_END
G1 E-.04 F1800
G1 X140.998 Y139.315 Z2.8 F36000
G1 X142.398 Y128.009 Z2.8
G1 Z2.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.398 Y147.992 E.66287
G3 X137.992 Y152.398 I-4.401 J.004 E.22961
G1 X118.008 Y152.398 E.66294
G3 X113.602 Y147.992 I.005 J-4.41 E.22948
G1 X113.602 Y108.008 E1.32637
G3 X118.008 Y103.602 I4.401 J-.004 E.22961
G1 X138.095 Y103.604 E.66634
G3 X142.398 Y108.008 I-.101 J4.403 E.22612
G1 X142.398 Y127.949 E.66151
G1 X142.79 Y128.009 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X142.79 Y147.997 E.61416
G3 X137.997 Y152.79 I-4.793 J0 E.23134
G1 X118.003 Y152.79 E.61436
G3 X116.335 Y152.49 I.058 J-5.107 E.0523
G3 X113.21 Y147.997 I1.667 J-4.493 E.17899
G1 X113.21 Y108.003 E1.2289
G3 X113.51 Y106.335 I5.107 J.058 E.0523
G3 X118.003 Y103.21 I4.493 J1.667 E.17899
G1 X138.104 Y103.213 E.61766
G3 X142.79 Y108.003 I-.111 J4.795 E.22795
G1 X142.79 Y127.949 E.6129
M204 S10000
G1 X141.985 Y127.447 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y127.995 E.01784
G1 X141.985 Y128.541 E.01781
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.967 Y128.815 E.00975
; LINE_WIDTH: 0.520582
G1 F13189.248
G1 X141.921 Y129.297 E.01885
G1 X142.05 Y130.96 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.05 Y129.659 E.04315
G1 X141.724 Y129.628 E.01086
G3 X140.837 Y131.12 I-10.971 J-5.51 E.0576
; WIPE_START
G1 X141.229 Y130.574 E-.2555
G1 X141.724 Y129.628 E-.4054
G1 X141.983 Y129.653 E-.0991
; WIPE_END
G1 E-.04 F1800
G1 X141.985 Y127.447 Z2.8 F36000
G1 Z2.4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.480864
G1 F14385.429
G1 X141.966 Y127.172 E.00983
; LINE_WIDTH: 0.521167
G1 F13173.123
G1 X141.921 Y126.703 E.01839
G1 X140.838 Y124.881 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G3 X141.64 Y126.288 I-4.718 J3.622 E.05391
G1 X141.724 Y126.372 E.00392
G1 X142.05 Y126.341 E.01086
G1 X142.05 Y125.04 E.04315
G1 X142.05 Y115.579 F36000
G1 F15476.087
G1 X142.05 Y113.95 E.05401
G3 X140.566 Y115.434 I-55.086 J-53.602 E.06962
G1 X113.955 Y142.045 E1.24837
G1 X113.954 Y140.417 E.05401
G1 X114.083 Y142.706 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533083
G1 F12852.865
G1 X114.045 Y143.048 E.01372
; LINE_WIDTH: 0.499704
G1 F13792.101
G1 X114.023 Y143.322 E.01024
; LINE_WIDTH: 0.448223
G1 F15000
G1 X114.001 Y144.131 E.02674
G1 X114.024 Y144.69 E.01848
; LINE_WIDTH: 0.501753
G1 F13730.507
G1 X114.046 Y144.966 E.01033
; LINE_WIDTH: 0.533463
G1 F12842.928
G1 X114.082 Y145.294 E.01319
G1 X113.953 Y130.966 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X113.953 Y129.658 E.04339
G1 X114.271 Y129.623 E.01062
G2 X115.167 Y131.122 I13.012 J-6.757 E.05793
G1 X114.082 Y129.294 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533463
G1 F12842.928
G1 X114.046 Y128.966 E.01319
; LINE_WIDTH: 0.501753
G1 F13730.507
G1 X114.024 Y128.69 E.01033
; LINE_WIDTH: 0.448223
G1 F15000
G1 X114.001 Y128.131 E.01848
G1 X114.023 Y127.322 E.02674
; LINE_WIDTH: 0.499704
G1 F13792.077
G1 X114.045 Y127.048 E.01024
; LINE_WIDTH: 0.533082
G1 F12852.906
G1 X114.083 Y126.706 E.01372
G1 X115.158 Y124.889 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G2 X114.271 Y126.377 I17.805 J11.617 E.05745
G1 X113.953 Y126.342 E.01064
G1 X113.953 Y125.034 E.04338
G1 X116.628 Y116.344 F36000
G1 F15476.087
G1 X113.952 Y119.02 E.12554
G1 X113.952 Y121.628 E.0865
G1 X116.227 Y123.903 E.10674
G3 X117.293 Y123.355 I2.702 J3.944 E.03984
G1 X136.695 Y103.953 E.91023
G1 X134.656 Y103.952 E.06765
G1 X137.826 Y107.122 E.14871
G3 X140.141 Y108.183 I-.981 J5.201 E.08531
G1 X141.777 Y106.547 E.07673
G3 X142.05 Y108.142 I-4.056 J1.514 E.05399
G1 X141.921 Y110.703 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521155
G1 F13173.451
G1 X141.966 Y111.172 E.01839
; LINE_WIDTH: 0.480863
G1 F14385.451
G1 X141.985 Y111.447 E.00983
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y111.995 E.01784
G1 X141.985 Y112.541 E.01781
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.967 Y112.815 E.00975
; LINE_WIDTH: 0.520582
G1 F13189.256
G1 X141.921 Y113.297 E.01885
; WIPE_START
G1 X141.967 Y112.815 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.232 Y120.412 Z2.8 F36000
G1 X139.372 Y139.656 Z2.8
G1 Z2.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.05 Y136.978 E.12564
G1 X142.05 Y134.374 E.08639
G1 X139.772 Y132.096 E.10684
G3 X138.709 Y132.643 I-4.083 J-6.636 E.03969
G1 X119.302 Y152.05 E.91042
G1 X121.346 Y152.05 E.06779
G1 X118.173 Y148.877 E.14885
G3 X115.858 Y147.818 I.98 J-5.203 E.08528
G1 X114.227 Y149.449 E.0765
G3 X113.955 Y147.855 I3.559 J-1.427 E.05403
; WIPE_START
G1 X114.025 Y148.766 E-.34717
G1 X114.227 Y149.449 E-.2706
G1 X114.492 Y149.184 E-.14223
; WIPE_END
G1 E-.04 F1800
G1 X117.533 Y142.184 Z2.8 F36000
G1 X121.981 Y131.947 Z2.8
G1 Z2.4
G1 E.8 F1800
G1 F15476.087
G2 X123.095 Y130.771 I-4.917 J-5.77 E.05383
G1 X133.183 Y140.859 E.47325
G2 X132.658 Y146.37 I3.826 J3.145 E.19487
G1 X126.978 Y152.05 E.26645
G1 X129.022 Y152.05 E.06779
G1 X123.341 Y146.369 E.26649
G2 X122.819 Y140.857 I-4.355 J-2.368 E.19488
G1 X132.905 Y130.771 E.47313
G3 X132.905 Y125.229 I4.102 J-2.771 E.19513
G1 X122.818 Y115.142 E.47318
G2 X123.342 Y109.63 I-3.829 J-3.144 E.19488
G1 X129.02 Y103.952 E.2664
G1 X126.979 Y103.951 E.06771
G1 X132.658 Y109.63 E.2664
G2 X133.183 Y115.141 I4.322 J2.369 E.195
G1 X123.099 Y125.225 E.47305
G2 X121.982 Y124.049 I-7.18 J5.7 E.05385
G1 X113.951 Y115.579 F36000
G1 F15476.087
G1 X113.951 Y113.951 E.05401
G1 X142.05 Y142.05 E1.31816
G1 X142.05 Y140.421 E.05401
G1 X141.921 Y142.703 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521167
G1 F13173.123
G1 X141.966 Y143.172 E.01839
; LINE_WIDTH: 0.480864
G1 F14385.429
G1 X141.985 Y143.447 E.00983
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y143.995 E.01784
G1 X141.985 Y144.541 E.01781
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.967 Y144.815 E.00975
; LINE_WIDTH: 0.520582
G1 F13189.256
G1 X141.921 Y145.297 E.01885
G1 X142.05 Y147.854 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G3 X141.771 Y149.446 I-4.126 J.097 E.05398
G1 X140.145 Y147.821 E.07624
G3 X137.826 Y148.878 I-3.333 J-4.243 E.08534
G1 X134.654 Y152.05 E.14881
G1 X136.698 Y152.05 E.06779
G1 X117.293 Y132.645 E.9103
G3 X116.227 Y132.097 I1.86 J-4.924 E.03985
G1 X113.954 Y134.37 E.10666
G1 X113.954 Y136.982 E.08663
G1 X116.631 Y139.659 E.12558
; WIPE_START
G1 X115.217 Y138.245 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X114.87 Y130.62 Z2.8 F36000
G1 X114.082 Y113.294 Z2.8
G1 Z2.4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.53347
G1 F12842.728
G1 X114.047 Y112.966 E.01319
; LINE_WIDTH: 0.50177
G1 F13729.98
G1 X114.024 Y112.69 E.01034
; LINE_WIDTH: 0.44822
G1 F15000
G1 X114.001 Y112.131 E.01848
G1 X114.023 Y111.322 E.02674
; LINE_WIDTH: 0.499704
G1 F13792.101
G1 X114.045 Y111.048 E.01024
; LINE_WIDTH: 0.533083
G1 F12852.865
G1 X114.083 Y110.706 E.01372
G1 X113.95 Y108.146 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G3 X114.229 Y106.553 I4.126 J-.097 E.05398
G1 X115.858 Y108.182 E.0764
G3 X118.17 Y107.126 I3.378 J4.339 E.08508
G1 X121.345 Y103.951 E.14897
G1 X119.302 Y103.95 E.06777
G1 X138.709 Y123.357 E.91041
G3 X139.771 Y123.905 I-2.882 J6.881 E.03967
G1 X142.05 Y121.626 E.10692
G1 X142.05 Y119.022 E.0864
G1 X139.369 Y116.341 E.12578
; CHANGE_LAYER
; Z_HEIGHT: 2.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.783 Y117.755 E-.76
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L13
M991 S0 P12 ;notify layer change


G17
G3 Z2.8 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X141.543 Y128.731
G1 Z2.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F15476.087
G1 X141.54 Y128.751 E.00065
G3 X136.686 Y123.408 I-4.54 J-.752 E.68382
G1 X136.937 Y123.398 E.00834
G3 X141.594 Y128.251 I.063 J4.601 E.25021
G1 X141.549 Y128.672 E.01403
G1 X141.124 Y128.821 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.05 Y129.135 E.0099
G3 X136.713 Y123.8 I-4.05 J-1.138 E.56492
G1 X136.942 Y123.79 E.00706
G3 X141.15 Y128.686 I.057 J4.207 E.2261
G1 X141.135 Y128.762 E.00238
; WIPE_START
M204 S10000
G1 X141.05 Y129.135 E-.1452
G1 X140.906 Y129.571 E-.1746
G1 X140.814 Y129.782 E-.08735
G1 X140.597 Y130.188 E-.17477
G1 X140.337 Y130.567 E-.17472
G1 X140.331 Y130.573 E-.00335
; WIPE_END
G1 E-.04 F1800
G1 X140.718 Y122.951 Z3 F36000
G1 X141.35 Y110.5 Z3
G1 Z2.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.355 Y110.519 E.00066
G3 X136.686 Y107.408 I-4.355 J1.478 E.75836
G1 X136.937 Y107.398 E.00834
G3 X141.168 Y110.053 I.063 J4.598 E.17514
G1 X141.327 Y110.444 E.01402
G1 X141.056 Y110.896 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.109 Y111.087 E.0061
G3 X136.713 Y107.8 I-4.109 J.912 E.62891
G1 X136.942 Y107.79 E.00706
G3 X140.985 Y110.645 I.058 J4.209 E.16256
G1 X141.04 Y110.838 E.00618
; WIPE_START
M204 S10000
G1 X141.109 Y111.087 E-.09823
G1 X141.154 Y111.313 E-.08744
G1 X141.204 Y111.77 E-.17472
G1 X141.204 Y112.23 E-.17465
G1 X141.154 Y112.687 E-.17469
G1 X141.125 Y112.816 E-.05028
; WIPE_END
G1 E-.04 F1800
G1 X133.68 Y111.133 Z3 F36000
G1 X117.833 Y107.55 Z3
G1 Z2.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X118.187 Y107.47 E.01206
G3 X118.686 Y107.408 I.813 J4.526 E.01668
G1 X118.937 Y107.398 E.00834
G3 X117.774 Y107.564 I.063 J4.598 E.91944
G1 X117.925 Y107.931 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.256 Y107.856 E.01044
G3 X118.713 Y107.8 I.744 J4.143 E.01414
G1 X118.942 Y107.79 E.00706
G3 X117.867 Y107.945 I.058 J4.209 E.77918
; WIPE_START
M204 S10000
G1 X118.256 Y107.856 E-.15181
G1 X118.713 Y107.8 E-.17481
G1 X118.942 Y107.79 E-.08736
G1 X119.172 Y107.793 E-.08743
G1 X119.63 Y107.837 E-.17472
G1 X119.846 Y107.882 E-.08388
; WIPE_END
G1 E-.04 F1800
G1 X118.407 Y115.378 Z3 F36000
G1 X116.754 Y123.984 Z3
G1 Z2.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X116.772 Y123.973 E.00068
G3 X118.686 Y123.408 I2.228 J4.026 E.06673
G1 X118.937 Y123.398 E.00834
G3 X116.346 Y124.24 I.063 J4.601 E.8673
G1 X116.704 Y124.016 E.014
G1 X116.914 Y124.346 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X116.962 Y124.317 E.00172
G3 X118.713 Y123.8 I2.038 J3.68 E.05654
G1 X118.942 Y123.79 E.00706
G3 X116.572 Y124.561 I.057 J4.207 E.73446
G1 X116.864 Y124.378 E.01057
; WIPE_START
M204 S10000
G1 X116.962 Y124.317 E-.04404
G1 X117.166 Y124.21 E-.0874
G1 X117.59 Y124.033 E-.17471
G1 X117.92 Y123.932 E-.13106
G1 X118.256 Y123.856 E-.13101
G1 X118.713 Y123.8 E-.17479
G1 X118.757 Y123.798 E-.01699
; WIPE_END
G1 E-.04 F1800
G1 X118.575 Y131.428 Z3 F36000
G1 X118.168 Y148.525 Z3
G1 Z2.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X117.698 Y148.413 E.01602
G3 X118.686 Y139.408 I1.302 J-4.413 E.42532
G1 X118.937 Y139.398 E.00834
G3 X118.227 Y148.535 I.063 J4.601 E.50737
G1 X118.407 Y148.162 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.258 Y148.138 E.00465
G3 X118.713 Y139.8 I.742 J-4.141 E.37434
G1 X118.942 Y139.79 E.00706
G3 X118.713 Y148.194 I.057 J4.207 E.41669
G1 X118.466 Y148.169 E.00762
; WIPE_START
M204 S10000
G1 X118.258 Y148.138 E-.08025
G1 X117.809 Y148.038 E-.17468
G1 X117.483 Y147.926 E-.13102
G1 X117.166 Y147.79 E-.13102
G1 X116.764 Y147.567 E-.17479
G1 X116.617 Y147.463 E-.06825
; WIPE_END
G1 E-.04 F1800
G1 X124.218 Y146.777 Z3 F36000
G1 X141.436 Y145.223 Z3
G1 Z2.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.43 Y145.242 E.00066
G3 X136.686 Y139.408 I-4.431 J-1.242 E.66713
G1 X136.937 Y139.398 E.00834
G3 X141.54 Y144.751 I.063 J4.601 E.26688
G1 X141.449 Y145.164 E.01404
G1 X141.024 Y145.223 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X140.902 Y145.57 E.01131
G3 X136.713 Y139.8 I-3.902 J-1.573 E.5508
G1 X136.942 Y139.79 E.00706
G3 X141.05 Y145.135 I.057 J4.207 E.24023
G1 X141.041 Y145.165 E.00096
; WIPE_START
M204 S10000
G1 X140.902 Y145.57 E-.1626
G1 X140.814 Y145.782 E-.08733
G1 X140.597 Y146.188 E-.17477
G1 X140.337 Y146.567 E-.17472
G1 X140.062 Y146.887 E-.16058
; WIPE_END
G1 E-.04 F1800
G1 X140.999 Y139.312 Z3 F36000
G1 X142.398 Y128.01 Z3
G1 Z2.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.398 Y147.992 E.66284
G3 X137.992 Y152.398 I-4.41 J-.005 E.22948
G1 X118.008 Y152.398 E.66294
G3 X113.602 Y147.992 I-.004 J-4.401 E.22961
G1 X113.602 Y108.008 E1.32637
G3 X118.008 Y103.602 I4.401 J-.004 E.22961
G1 X138.105 Y103.605 E.66666
G3 X142.398 Y108.008 I-.111 J4.403 E.2258
G1 X142.398 Y127.95 E.66154
G1 X142.79 Y128.01 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X142.79 Y147.997 E.61413
G3 X137.997 Y152.79 I-4.803 J-.01 E.23121
G1 X118.003 Y152.79 E.61436
G3 X113.21 Y147.997 I0 J-4.793 E.23134
G1 X113.21 Y108.003 E1.2289
G3 X118.003 Y103.21 I4.793 J0 E.23134
G1 X138.114 Y103.213 E.61795
G3 X142.79 Y108.003 I-.121 J4.796 E.22766
M73 P64 R6
G1 X142.79 Y127.95 E.61292
M204 S10000
G1 X141.985 Y127.447 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.480862
G1 F14385.47
G1 X141.966 Y127.172 E.00982
; LINE_WIDTH: 0.521165
G1 F13173.175
G1 X141.921 Y126.703 E.01839
G1 X141.985 Y127.447 F36000
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y127.995 E.01784
G1 X141.985 Y128.541 E.01781
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.967 Y128.815 E.00975
; LINE_WIDTH: 0.520581
G1 F13189.283
G1 X141.921 Y129.297 E.01886
G1 X140.837 Y131.12 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G2 X141.724 Y129.628 I-10.166 J-7.05 E.0576
G1 X142.05 Y129.659 E.01086
G1 X142.05 Y130.96 E.04315
G1 X142.05 Y125.04 F36000
G1 F15476.087
G1 X142.05 Y126.341 E.04315
G1 X141.724 Y126.372 E.01086
G2 X140.838 Y124.881 I-8.412 J3.989 E.05762
G1 X139.369 Y116.341 F36000
G1 F15476.087
G1 X142.05 Y119.022 E.12578
G1 X142.05 Y121.626 E.08639
G1 X139.774 Y123.902 E.10674
G2 X138.714 Y123.363 I-4.211 J6.968 E.03948
G1 X119.302 Y103.95 E.91066
G1 X121.345 Y103.951 E.06777
G1 X118.176 Y107.121 E.1487
G2 X115.857 Y108.181 I.877 J4.983 E.0855
G1 X114.229 Y106.553 E.07635
G2 X113.95 Y108.146 I3.847 J1.495 E.05398
G1 X114.083 Y110.706 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533092
G1 F12852.629
G1 X114.045 Y111.048 E.01371
; LINE_WIDTH: 0.499712
G1 F13791.85
G1 X114.023 Y111.322 E.01024
; LINE_WIDTH: 0.448221
G1 F15000
G1 X114.001 Y112.131 E.02674
G1 X114.024 Y112.69 E.01848
; LINE_WIDTH: 0.501753
G1 F13730.485
G1 X114.046 Y112.966 E.01034
; LINE_WIDTH: 0.533465
G1 F12842.87
G1 X114.083 Y113.294 E.01319
G1 X113.951 Y115.579 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X113.951 Y113.951 E.05401
G2 X115.538 Y115.538 I42.825 J-41.238 E.07444
G1 X140.572 Y140.572 E1.17439
G2 X142.05 Y142.05 I10.619 J-9.139 E.0694
G1 X142.05 Y140.421 E.05401
G1 X141.921 Y142.703 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521165
G1 F13173.175
G1 X141.966 Y143.172 E.01839
; LINE_WIDTH: 0.480863
G1 F14385.451
G1 X141.985 Y143.447 E.00983
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y143.995 E.01784
G1 X141.985 Y144.541 E.01781
; LINE_WIDTH: 0.479215
G1 F14439.798
G1 X141.967 Y144.815 E.00975
; LINE_WIDTH: 0.520581
G1 F13189.267
G1 X141.921 Y145.297 E.01886
; WIPE_START
G1 X141.967 Y144.815 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X137.957 Y138.321 Z3 F36000
G1 X134.02 Y131.946 Z3
G1 Z2.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G3 X132.905 Y130.771 I4.953 J-5.818 E.05383
G1 X122.819 Y140.857 E.47313
G3 X123.34 Y146.368 I-3.96 J3.154 E.19428
G1 X129.022 Y152.05 E.26655
G1 X126.978 Y152.05 E.06779
G1 X132.656 Y146.372 E.26637
G3 X133.183 Y140.859 I4.359 J-2.365 E.19491
G1 X123.095 Y130.77 E.47325
G2 X123.095 Y125.23 I-4.095 J-2.77 E.19511
G1 X133.183 Y115.141 E.47325
G3 X132.658 Y109.63 I3.826 J-3.145 E.19488
G1 X126.979 Y103.952 E.26639
G1 X129.02 Y103.952 E.0677
G1 X123.34 Y109.632 E.26648
G3 X122.819 Y115.143 I-4.348 J2.369 E.19485
G1 X132.905 Y125.229 E.47314
G3 X134.02 Y124.054 I6.068 J4.643 E.05383
G1 X141.921 Y113.297 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.520581
G1 F13189.267
G1 X141.967 Y112.815 E.01886
; LINE_WIDTH: 0.479215
G1 F14439.798
G1 X141.985 Y112.541 E.00975
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y111.995 E.01781
G1 X141.985 Y111.447 E.01784
; LINE_WIDTH: 0.480863
G1 F14385.451
G1 X141.966 Y111.172 E.00983
; LINE_WIDTH: 0.521155
G1 F13173.451
G1 X141.921 Y110.703 E.01839
G1 X142.05 Y108.142 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G2 X141.777 Y106.547 I-4.329 J-.081 E.05399
G1 X140.145 Y108.179 E.07655
G2 X137.826 Y107.122 I-3.329 J4.234 E.08534
G1 X134.656 Y103.953 E.1487
G1 X136.695 Y103.953 E.06764
G1 X117.293 Y123.355 E.91022
G2 X116.227 Y123.903 I1.637 J4.492 E.03984
G1 X113.952 Y121.628 E.10674
G1 X113.952 Y119.02 E.0865
G1 X116.632 Y116.34 E.12575
G1 X113.953 Y125.034 F36000
G1 F15476.087
G1 X113.953 Y126.342 E.04338
G1 X114.271 Y126.377 E.01064
G2 X114.704 Y125.54 I-5.983 J-3.621 E.03126
G3 X115.158 Y124.889 I3.19 J1.742 E.02637
G1 X114.083 Y126.706 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.53309
G1 F12852.683
G1 X114.045 Y127.048 E.01371
; LINE_WIDTH: 0.499713
G1 F13791.831
G1 X114.023 Y127.322 E.01024
; LINE_WIDTH: 0.448222
G1 F15000
G1 X114.001 Y128.131 E.02674
G1 X114.024 Y128.69 E.01848
; LINE_WIDTH: 0.501753
G1 F13730.508
G1 X114.046 Y128.966 E.01034
; LINE_WIDTH: 0.533463
G1 F12842.928
G1 X114.082 Y129.294 E.01319
G1 X115.161 Y131.126 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G3 X114.363 Y129.715 I6.504 J-4.608 E.05385
G1 X114.271 Y129.623 E.00432
G1 X113.953 Y129.658 E.01062
G1 X113.953 Y130.966 E.04339
G1 X116.632 Y139.66 F36000
G1 F15476.087
G1 X113.954 Y136.982 E.12564
G1 X113.954 Y134.37 E.08663
G1 X116.229 Y132.095 E.10673
G2 X117.29 Y132.642 I5.151 J-8.694 E.03962
G1 X136.698 Y152.05 E.91046
G1 X134.654 Y152.05 E.06779
G1 X137.826 Y148.878 E.14881
G2 X140.145 Y147.821 I-1.012 J-5.294 E.08534
G1 X141.771 Y149.447 E.07625
G2 X142.05 Y147.854 I-3.848 J-1.495 E.05398
; WIPE_START
G1 X141.976 Y148.766 E-.34773
G1 X141.771 Y149.447 E-.27003
G1 X141.506 Y149.182 E-.14224
; WIPE_END
G1 E-.04 F1800
G1 X133.949 Y148.11 Z3 F36000
G1 X114.082 Y145.294 Z3
G1 Z2.6
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.533463
G1 F12842.928
G1 X114.046 Y144.966 E.01319
; LINE_WIDTH: 0.501753
G1 F13730.508
G1 X114.024 Y144.69 E.01034
; LINE_WIDTH: 0.448221
G1 F15000
G1 X114.001 Y144.131 E.01848
G1 X114.023 Y143.322 E.02674
; LINE_WIDTH: 0.499712
G1 F13791.85
G1 X114.045 Y143.048 E.01024
; LINE_WIDTH: 0.533092
G1 F12852.629
G1 X114.083 Y142.706 E.01371
G1 X113.954 Y140.417 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X113.955 Y142.045 E.05401
G1 X140.572 Y115.429 E1.24865
G3 X142.05 Y113.95 I10.791 J9.31 E.0694
G1 X142.05 Y115.579 E.05401
; WIPE_START
G1 X142.05 Y113.95 E-.61876
G1 X141.787 Y114.213 E-.14124
; WIPE_END
G1 E-.04 F1800
G1 X136.922 Y120.094 Z3 F36000
G1 X113.955 Y147.855 Z3
G1 Z2.6
G1 E.8 F1800
G1 F15476.087
G2 X114.227 Y149.449 I3.831 J.166 E.05403
G1 X115.856 Y147.82 E.07642
G2 X118.176 Y148.879 I3.171 J-3.87 E.08553
G1 X121.346 Y152.05 E.14872
G1 X119.302 Y152.05 E.06779
G1 X138.709 Y132.643 E.91042
G2 X139.774 Y132.098 I-2.03 J-5.286 E.03976
G1 X142.05 Y134.374 E.10674
G1 X142.05 Y136.978 E.08639
G1 X139.369 Y139.659 E.12578
; CHANGE_LAYER
; Z_HEIGHT: 2.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.783 Y138.245 E-.76
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L14
M991 S0 P13 ;notify layer change


G17
G3 Z3 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X141.487 Y129.017
G1 Z2.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F15476.087
G1 X141.365 Y129.484 E.01604
G3 X136.82 Y123.403 I-4.356 J-1.484 E.66291
G3 X137.689 Y123.45 I.086 J6.503 E.02888
G3 X141.509 Y128.962 I-.68 J4.551 E.24927
G1 X141.118 Y128.866 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.117 Y128.914 E.00148
G3 X136.836 Y123.795 I-4.109 J-.914 E.57591
G3 X137.63 Y123.837 I.078 J5.953 E.02445
G3 X141.192 Y128.46 I-.622 J4.163 E.19814
G1 X141.128 Y128.807 E.01085
; WIPE_START
M204 S10000
G1 X141.117 Y128.914 E-.04091
G1 X140.986 Y129.355 E-.17489
G1 X140.906 Y129.571 E-.08744
G1 X140.711 Y129.988 E-.17469
G1 X140.597 Y130.188 E-.08745
G1 X140.337 Y130.567 E-.1747
G1 X140.303 Y130.606 E-.01992
; WIPE_END
G1 E-.04 F1800
G1 X140.738 Y122.986 Z3.2 F36000
G1 X141.436 Y110.778 Z3.2
G1 Z2.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.534 Y111.25 E.01602
G3 X136.303 Y116.547 I-4.539 J.749 E.28773
G3 X136.82 Y107.403 I.697 J-4.547 E.45025
G3 X141.414 Y110.722 I.175 J4.597 E.20255
G1 X141.058 Y110.883 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.161 Y111.312 E.01355
G3 X136.836 Y107.795 I-4.153 J.689 E.62549
G3 X137.63 Y107.837 I.078 J5.953 E.02445
G3 X141.05 Y110.825 I-.622 J4.163 E.14738
; WIPE_START
M204 S10000
G1 X141.161 Y111.312 E-.18978
G1 X141.204 Y111.77 E-.1749
G1 X141.204 Y112.23 E-.17465
G1 X141.185 Y112.459 E-.0875
G1 X141.128 Y112.805 E-.13317
; WIPE_END
G1 E-.04 F1800
G1 X133.677 Y111.149 Z3.2 F36000
G1 X117.679 Y107.593 Z3.2
G1 Z2.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X117.698 Y107.587 E.00068
G3 X118.82 Y107.403 I1.302 J4.413 E.03781
G3 X118.303 Y116.547 I.175 J4.597 E.50826
G3 X117.225 Y107.756 I.697 J-4.547 E.39577
G1 X117.622 Y107.613 E.014
G1 X117.915 Y107.934 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.032 Y107.906 E.0037
G3 X118.836 Y107.795 I.976 J4.095 E.02499
G3 X119.63 Y107.837 I.078 J5.953 E.02445
G3 X117.81 Y107.965 I-.622 J4.163 E.75617
G1 X117.857 Y107.951 E.00152
; WIPE_START
M204 S10000
G1 X118.032 Y107.906 E-.06859
G1 X118.484 Y107.822 E-.17462
G1 X118.836 Y107.795 E-.13438
G1 X119.172 Y107.793 E-.12773
G1 X119.63 Y107.837 E-.17473
G1 X119.836 Y107.88 E-.07994
; WIPE_END
G1 E-.04 F1800
G1 X118.416 Y115.379 Z3.2 F36000
G1 X116.79 Y123.964 Z3.2
G1 Z2.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X117.226 Y123.759 E.01601
G3 X118.82 Y123.403 I1.783 J4.242 E.05447
G3 X119.689 Y123.45 I.086 J6.503 E.02888
G3 X116.74 Y123.997 I-.68 J4.551 E.85771
G1 X116.939 Y124.331 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X116.964 Y124.321 E.00085
G3 X118.836 Y123.795 I2.044 J3.68 E.0603
G3 X119.63 Y123.837 I.078 J5.953 E.02445
G3 X116.575 Y124.565 I-.622 J4.163 E.71378
G1 X116.888 Y124.363 E.01144
; WIPE_START
M204 S10000
G1 X116.964 Y124.321 E-.03315
G1 X117.376 Y124.116 E-.17465
G1 X117.809 Y123.962 E-.1747
G1 X118.031 Y123.903 E-.08744
G1 X118.484 Y123.822 E-.17468
G1 X118.786 Y123.798 E-.11539
; WIPE_END
G1 E-.04 F1800
G1 X118.904 Y131.43 Z3.2 F36000
G1 X119.169 Y148.598 Z3.2
G1 Z2.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X118.686 Y148.589 E.01602
G3 X118.303 Y148.547 I.309 J-4.59 E.0128
G3 X118.82 Y139.403 I.697 J-4.547 E.45025
G3 X119.229 Y148.594 I.175 J4.597 E.47746
G1 X119.172 Y148.207 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G3 X118.836 Y139.795 I-.164 J-4.206 E.40611
G3 X119.63 Y139.837 I.078 J5.953 E.02445
G3 X119.232 Y148.204 I-.622 J4.163 E.38027
; WIPE_START
M204 S10000
G1 X118.713 Y148.2 E-.19746
G1 X118.256 Y148.144 E-.17472
G1 X117.809 Y148.038 E-.17477
G1 X117.376 Y147.884 E-.17473
G1 X117.284 Y147.843 E-.03832
; WIPE_END
G1 E-.04 F1800
G1 X124.865 Y146.958 Z3.2 F36000
G1 X141.487 Y145.017 Z3.2
G1 Z2.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.351 Y145.48 E.01601
G3 X136.303 Y148.547 I-4.356 J-1.48 E.21278
G3 X136.82 Y139.403 I.697 J-4.547 E.45025
G3 X141.495 Y144.958 I.175 J4.597 E.27752
G1 X141.024 Y145.219 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X140.993 Y145.358 E.00437
G3 X136.836 Y139.795 I-3.985 J-1.357 E.56177
G3 X137.63 Y139.837 I.078 J5.953 E.02445
G3 X141.117 Y144.914 I-.622 J4.163 E.21229
G1 X141.042 Y145.162 E.00795
; WIPE_START
M204 S10000
G1 X140.993 Y145.358 E-.07677
G1 X140.906 Y145.571 E-.08756
G1 X140.711 Y145.988 E-.17469
G1 X140.472 Y146.381 E-.17473
G1 X140.192 Y146.745 E-.17472
G1 X140.065 Y146.884 E-.07153
; WIPE_END
G1 E-.04 F1800
G1 X141.002 Y139.31 Z3.2 F36000
G1 X142.398 Y128.011 Z3.2
G1 Z2.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.398 Y147.992 E.66281
G3 X137.992 Y152.398 I-4.41 J-.005 E.22948
G1 X118.008 Y152.398 E.66294
G3 X113.602 Y147.992 I-.004 J-4.401 E.22961
G1 X113.602 Y108.008 E1.32637
G3 X118.008 Y103.602 I4.401 J-.004 E.22961
G1 X138.114 Y103.605 E.66697
G3 X142.398 Y108.008 I-.125 J4.407 E.22543
G1 X142.398 Y127.951 E.66157
G1 X142.79 Y128.011 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X142.79 Y147.997 E.6141
G3 X139.665 Y152.49 I-4.811 J-.013 E.17889
G3 X137.997 Y152.79 I-1.725 J-4.806 E.0523
G1 X118.003 Y152.79 E.61436
G3 X113.21 Y147.997 I0 J-4.793 E.23134
G1 X113.21 Y108.003 E1.2289
G3 X116.335 Y103.51 I4.792 J0 E.17899
G3 X118.003 Y103.21 I1.726 J4.807 E.05231
G1 X138.123 Y103.213 E.61824
G3 X142.79 Y108.003 I-.135 J4.8 E.22731
G1 X142.79 Y127.951 E.61295
M204 S10000
G1 X141.985 Y127.447 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y127.995 E.01784
G1 X141.985 Y128.541 E.01781
; LINE_WIDTH: 0.479225
G1 F14439.45
G1 X141.967 Y128.815 E.00975
; LINE_WIDTH: 0.520585
G1 F13189.174
G1 X141.921 Y129.297 E.01885
G1 X142.05 Y130.96 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.05 Y129.659 E.04315
G1 X141.724 Y129.628 E.01086
G3 X140.839 Y131.12 I-8.494 J-4.031 E.05762
; WIPE_START
G1 X141.23 Y130.573 E-.25576
G1 X141.724 Y129.628 E-.4049
G1 X141.984 Y129.653 E-.09934
; WIPE_END
G1 E-.04 F1800
G1 X141.985 Y127.447 Z3.2 F36000
G1 Z2.8
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.480863
G1 F14385.454
G1 X141.966 Y127.172 E.00983
; LINE_WIDTH: 0.521165
G1 F13173.175
G1 X141.921 Y126.703 E.01839
G1 X140.84 Y124.879 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G3 X141.64 Y126.288 I-6.694 J4.73 E.05385
G1 X141.724 Y126.372 E.00392
G1 X142.05 Y126.341 E.01086
G1 X142.05 Y125.04 E.04315
; WIPE_START
G1 X142.05 Y126.341 E-.49432
G1 X141.724 Y126.372 E-.12444
G1 X141.64 Y126.288 E-.04495
G1 X141.531 Y126.059 E-.09628
; WIPE_END
G1 E-.04 F1800
G1 X134.157 Y124.09 Z3.2 F36000
G1 X134.019 Y124.053 Z3.2
G1 Z2.8
G1 E.8 F1800
G1 F15476.087
G2 X132.905 Y125.229 I2.815 J3.784 E.054
G1 X122.821 Y115.145 E.47305
G2 X123.34 Y109.632 I-3.837 J-3.142 E.19487
M73 P65 R6
G1 X129.02 Y103.952 E.26647
G1 X126.979 Y103.952 E.0677
G1 X132.658 Y109.63 E.26639
G2 X133.183 Y115.141 I4.322 J2.369 E.195
G1 X123.095 Y125.229 E.47325
G3 X123.095 Y130.77 I-4.095 J2.77 E.19511
G1 X133.183 Y140.859 E.47325
G2 X132.658 Y146.37 I3.826 J3.145 E.19488
G1 X126.978 Y152.05 E.26645
G1 X129.022 Y152.05 E.06779
G1 X123.34 Y146.368 E.26655
G2 X122.821 Y140.855 I-4.326 J-2.374 E.19501
G1 X132.905 Y130.771 E.47305
G2 X134.019 Y131.947 I4.075 J-2.746 E.05398
G1 X139.369 Y139.659 F36000
G1 F15476.087
G1 X142.05 Y136.978 E.12578
G1 X142.05 Y134.374 E.08639
G1 X139.771 Y132.095 E.10692
G3 X138.709 Y132.643 I-3.947 J-6.34 E.03967
G1 X119.302 Y152.05 E.91042
G1 X121.346 Y152.05 E.06779
G1 X118.174 Y148.877 E.14882
G3 X115.856 Y147.82 I1.201 J-5.702 E.08519
G1 X114.229 Y149.446 E.0763
G3 X113.955 Y147.854 I5.289 J-1.73 E.0538
G1 X114.082 Y145.294 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533472
G1 F12842.672
G1 X114.047 Y144.966 E.01319
; LINE_WIDTH: 0.50176
G1 F13730.299
G1 X114.024 Y144.69 E.01035
; LINE_WIDTH: 0.448216
G1 F15000
G1 X114.001 Y144.131 E.01847
G1 X114.023 Y143.322 E.02674
; LINE_WIDTH: 0.499711
G1 F13791.879
G1 X114.045 Y143.048 E.01024
; LINE_WIDTH: 0.533085
G1 F12852.813
G1 X114.082 Y142.706 E.01371
G1 X113.953 Y130.966 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X113.953 Y129.658 E.04339
G1 X114.271 Y129.623 E.01062
G2 X115.167 Y131.122 I13.012 J-6.757 E.05793
G1 X114.082 Y129.294 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533472
G1 F12842.672
G1 X114.047 Y128.966 E.01319
; LINE_WIDTH: 0.50176
G1 F13730.299
G1 X114.024 Y128.69 E.01035
; LINE_WIDTH: 0.448214
G1 F15000
G1 X114.001 Y128.131 E.01847
G1 X114.023 Y127.322 E.02674
; LINE_WIDTH: 0.499723
G1 F13791.516
G1 X114.045 Y127.047 E.01025
; LINE_WIDTH: 0.533101
G1 F12852.414
G1 X114.082 Y126.706 E.0137
G1 X115.158 Y124.889 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G2 X114.271 Y126.377 I16.226 J10.676 E.05745
G1 X113.953 Y126.342 E.01064
G1 X113.953 Y125.034 E.04338
G1 X116.632 Y116.34 F36000
G1 F15476.087
G1 X113.952 Y119.02 E.12575
G1 X113.952 Y121.628 E.0865
G1 X116.227 Y123.903 E.10672
G3 X117.293 Y123.355 I2.898 J4.331 E.03983
G1 X136.695 Y103.953 E.91021
G1 X134.657 Y103.953 E.06762
G1 X137.826 Y107.122 E.1487
G3 X140.141 Y108.183 I-1.09 J5.438 E.08523
G1 X141.777 Y106.547 E.07673
G3 X142.05 Y108.142 I-4.056 J1.514 E.05399
G1 X141.921 Y110.703 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521153
G1 F13173.503
G1 X141.966 Y111.172 E.01839
; LINE_WIDTH: 0.480862
G1 F14385.472
G1 X141.985 Y111.447 E.00983
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y111.995 E.01784
G1 X141.985 Y112.541 E.01781
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.967 Y112.815 E.00975
; LINE_WIDTH: 0.520585
G1 F13189.182
G1 X141.921 Y113.297 E.01885
G1 X142.05 Y115.579 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.05 Y113.95 E.05401
G1 X113.955 Y142.045 E1.31799
G1 X113.954 Y140.417 E.05401
G1 X113.951 Y115.579 F36000
G1 F15476.087
G1 X113.951 Y113.951 E.05401
G1 X142.05 Y142.05 E1.31816
G1 X142.05 Y140.421 E.05401
G1 X141.921 Y142.703 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521165
G1 F13173.175
G1 X141.966 Y143.172 E.01839
; LINE_WIDTH: 0.480863
G1 F14385.448
G1 X141.985 Y143.447 E.00983
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y143.995 E.01784
G1 X141.985 Y144.541 E.01781
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.967 Y144.815 E.00975
; LINE_WIDTH: 0.520585
G1 F13189.183
G1 X141.921 Y145.297 E.01885
G1 X142.05 Y147.854 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G3 X141.771 Y149.446 I-4.126 J.097 E.05398
G1 X140.141 Y147.817 E.07642
G3 X137.826 Y148.878 I-3.296 J-4.141 E.08531
G1 X134.654 Y152.05 E.14881
G1 X136.698 Y152.05 E.06779
G1 X117.293 Y132.645 E.91033
G3 X116.229 Y132.095 I1.892 J-4.969 E.0398
G1 X113.954 Y134.37 E.10673
G1 X113.954 Y136.982 E.08663
G1 X116.632 Y139.66 E.12564
; WIPE_START
G1 X115.218 Y138.246 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X114.871 Y130.621 Z3.2 F36000
G1 X114.082 Y113.294 Z3.2
G1 Z2.8
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.533472
G1 F12842.672
G1 X114.047 Y112.966 E.01319
; LINE_WIDTH: 0.50176
G1 F13730.299
G1 X114.024 Y112.69 E.01035
; LINE_WIDTH: 0.448216
G1 F15000
G1 X114.001 Y112.131 E.01847
G1 X114.023 Y111.322 E.02674
; LINE_WIDTH: 0.499711
G1 F13791.879
G1 X114.045 Y111.048 E.01024
; LINE_WIDTH: 0.533085
G1 F12852.815
G1 X114.082 Y110.706 E.01371
G1 X113.95 Y108.145 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G3 X114.227 Y106.551 I4.194 J-.092 E.05399
G1 X115.857 Y108.181 E.07646
G3 X118.17 Y107.126 I3.478 J4.563 E.08503
G1 X121.345 Y103.951 E.14897
G1 X119.302 Y103.951 E.06777
G1 X138.709 Y123.357 E.91041
G3 X139.771 Y123.905 I-2.888 J6.893 E.03967
G1 X142.05 Y121.626 E.10692
G1 X142.05 Y119.022 E.0864
G1 X139.369 Y116.341 E.12578
; CHANGE_LAYER
; Z_HEIGHT: 3
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.783 Y117.755 E-.76
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L15
M991 S0 P14 ;notify layer change


G17
G3 Z3.2 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X141.487 Y129.017
G1 Z3
G1 E.8 F1800
; FEATURE: Inner wall
G1 F15476.087
G1 X141.365 Y129.484 E.01604
G3 X136.829 Y123.403 I-4.356 J-1.484 E.6632
G3 X137.689 Y123.45 I.072 J6.572 E.02859
G3 X141.509 Y128.962 I-.68 J4.551 E.24926
G1 X141.11 Y128.911 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.114 Y128.914 E.00015
G3 X136.845 Y123.794 I-4.106 J-.916 E.57576
G3 X137.63 Y123.837 I.063 J6.023 E.02418
G3 X141.19 Y128.46 I-.622 J4.161 E.19809
G1 X141.121 Y128.852 E.01222
; WIPE_START
M204 S10000
G1 X141.114 Y128.914 E-.02374
G1 X140.986 Y129.356 E-.17484
G1 X140.814 Y129.782 E-.1747
G1 X140.711 Y129.988 E-.08744
G1 X140.472 Y130.381 E-.1747
G1 X140.273 Y130.64 E-.12458
; WIPE_END
G1 E-.04 F1800
G1 X140.714 Y123.021 Z3.4 F36000
G1 X141.425 Y110.739 Z3.4
G1 Z3
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.425 Y110.76 E.0007
G3 X136.294 Y116.546 I-4.43 J1.24 E.30469
G3 X136.829 Y107.403 I.712 J-4.546 E.44993
G3 X141.264 Y110.285 I.166 J4.597 E.18692
G1 X141.405 Y110.682 E.01399
G1 X141.056 Y110.872 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.117 Y111.086 E.00684
G3 X136.845 Y107.794 I-4.109 J.915 E.63283
G3 X137.63 Y107.837 I.063 J6.023 E.02418
G3 X141.047 Y110.815 I-.622 J4.163 E.14705
; WIPE_START
M204 S10000
G1 X141.117 Y111.086 E-.10631
G1 X141.185 Y111.541 E-.17482
G1 X141.21 Y112 E-.17479
G1 X141.185 Y112.459 E-.17478
G1 X141.129 Y112.795 E-.12929
; WIPE_END
G1 E-.04 F1800
G1 X133.678 Y111.142 Z3.4 F36000
G1 X117.679 Y107.593 Z3.4
G1 Z3
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X117.698 Y107.587 E.00068
G3 X118.829 Y107.403 I1.302 J4.413 E.0381
G3 X118.294 Y116.546 I.166 J4.597 E.50826
G3 X115.078 Y109.595 I.706 J-4.546 E.30017
G3 X117.225 Y107.756 I3.922 J2.406 E.09531
G1 X117.622 Y107.613 E.014
G1 X117.905 Y107.936 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.032 Y107.906 E.00402
G3 X118.845 Y107.794 I.976 J4.094 E.02526
G3 X119.63 Y107.837 I.063 J6.023 E.02418
G3 X117.81 Y107.965 I-.622 J4.163 E.75606
G1 X117.847 Y107.954 E.0012
; WIPE_START
M204 S10000
G1 X118.032 Y107.906 E-.07251
G1 X118.484 Y107.822 E-.17462
G1 X118.845 Y107.794 E-.1377
G1 X119.172 Y107.793 E-.12442
G1 X119.63 Y107.837 E-.17473
G1 X119.826 Y107.878 E-.07602
; WIPE_END
G1 E-.04 F1800
G1 X118.396 Y115.375 Z3.4 F36000
G1 X116.755 Y123.984 Z3.4
G1 Z3
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X116.773 Y123.975 E.00065
G3 X118.829 Y123.403 I2.228 J4.026 E.07145
G3 X115.078 Y125.595 I.171 J4.597 E.80879
G3 X116.347 Y124.241 I3.922 J2.406 E.06196
G1 X116.704 Y124.016 E.01402
G1 X116.963 Y124.316 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X117.377 Y124.12 E.01409
G3 X118.845 Y123.794 I1.631 J3.88 E.04644
G3 X119.63 Y123.837 I.063 J6.023 E.02418
G3 X116.917 Y124.348 I-.622 J4.163 E.72618
; WIPE_START
M204 S10000
G1 X117.377 Y124.12 E-.19532
G1 X117.809 Y123.962 E-.17461
G1 X118.031 Y123.903 E-.08744
G1 X118.484 Y123.822 E-.17468
G1 X118.819 Y123.796 E-.12795
; WIPE_END
G1 E-.04 F1800
G1 X118.65 Y131.427 Z3.4 F36000
G1 X118.27 Y148.541 Z3.4
G1 Z3
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X117.698 Y148.413 E.01942
G3 X115.078 Y141.595 I1.302 J-4.413 E.2799
G3 X118.829 Y139.403 I3.922 J2.406 E.15008
G3 X118.329 Y148.551 I.171 J4.597 E.50746
G1 X118.396 Y148.163 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.353 Y148.155 E.00132
G3 X118.845 Y139.794 I.655 J-4.156 E.38095
G3 X119.63 Y139.837 I.063 J6.023 E.02418
G3 X118.713 Y148.196 I-.622 J4.161 E.39607
G1 X118.455 Y148.17 E.00796
; WIPE_START
M204 S10000
G1 X118.353 Y148.155 E-.03911
G1 X118.031 Y148.097 E-.1244
G1 X117.59 Y147.967 E-.17469
G1 X117.166 Y147.79 E-.17472
G1 X116.962 Y147.684 E-.08743
G1 X116.606 Y147.461 E-.15966
; WIPE_END
G1 E-.04 F1800
G1 X124.201 Y146.708 Z3.4 F36000
G1 X141.489 Y144.994 Z3.4
G1 Z3
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.458 Y145.137 E.00484
G3 X136.294 Y148.546 I-4.458 J-1.137 E.22513
G3 X136.829 Y139.403 I.706 J-4.546 E.45026
G3 X141.539 Y144.751 I.171 J4.597 E.2704
G1 X141.501 Y144.935 E.00626
G1 X141.025 Y145.216 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X140.993 Y145.358 E.00447
G3 X136.845 Y139.794 I-3.985 J-1.357 E.56203
G3 X137.63 Y139.837 I.063 J6.023 E.02418
G3 X141.117 Y144.914 I-.622 J4.163 E.21229
G1 X141.043 Y145.159 E.00785
; WIPE_START
M204 S10000
G1 X140.993 Y145.358 E-.07804
G1 X140.814 Y145.782 E-.17487
G1 X140.711 Y145.988 E-.08744
G1 X140.472 Y146.381 E-.1747
G1 X140.192 Y146.745 E-.17478
G1 X140.064 Y146.878 E-.07018
; WIPE_END
G1 E-.04 F1800
G1 X141.001 Y139.304 Z3.4 F36000
G1 X142.398 Y128.012 Z3.4
G1 Z3
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.398 Y147.992 E.66279
G3 X137.992 Y152.398 I-4.41 J-.005 E.22948
G1 X118.008 Y152.398 E.66294
G3 X113.602 Y147.992 I.005 J-4.41 E.22948
G1 X113.602 Y108.008 E1.32637
G3 X118.008 Y103.602 I4.401 J-.004 E.22961
G1 X138.124 Y103.605 E.66729
G3 X142.398 Y108.008 I-.131 J4.404 E.22516
G1 X142.398 Y127.952 E.6616
G1 X142.79 Y128.012 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X142.79 Y147.997 E.61408
G3 X142.555 Y149.476 I-4.845 J-.01 E.04621
G3 X137.997 Y152.79 I-4.559 J-1.479 E.18512
G1 X118.003 Y152.79 E.61436
G3 X113.21 Y147.997 I0 J-4.793 E.23134
G1 X113.21 Y108.003 E1.2289
G3 X113.445 Y106.524 I4.845 J.01 E.04621
G3 X114.966 Y104.295 I4.642 J1.535 E.084
G3 X118.003 Y103.21 I3.04 J3.715 E.10107
G1 X138.133 Y103.213 E.61854
G3 X142.79 Y108.003 I-.141 J4.796 E.22706
G1 X142.79 Y127.952 E.61298
M204 S10000
G1 X141.985 Y127.447 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.480863
G1 F14385.452
G1 X141.966 Y127.172 E.00983
; LINE_WIDTH: 0.521165
G1 F13173.175
G1 X141.921 Y126.703 E.01839
G1 X141.985 Y127.447 F36000
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y127.995 E.01784
G1 X141.985 Y128.541 E.01781
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.967 Y128.815 E.00975
; LINE_WIDTH: 0.52058
G1 F13189.321
G1 X141.921 Y129.297 E.01885
G1 X140.84 Y131.121 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G2 X141.64 Y129.712 I-6.697 J-4.732 E.05385
G1 X141.724 Y129.628 E.00392
G1 X142.05 Y129.659 E.01086
G1 X142.05 Y130.96 E.04315
G1 X142.05 Y125.04 F36000
G1 F15476.087
G1 X142.05 Y126.34 E.04315
G1 X141.724 Y126.372 E.01086
G2 X140.838 Y124.881 I-8.411 J3.989 E.05762
G1 X139.369 Y116.341 F36000
G1 F15476.087
G1 X142.05 Y119.022 E.12578
G1 X142.05 Y121.626 E.0864
G1 X139.771 Y123.905 E.10692
G2 X138.709 Y123.357 I-3.948 J6.342 E.03967
G1 X119.302 Y103.951 E.91041
G1 X121.345 Y103.951 E.06777
G1 X118.17 Y107.126 E.14897
G2 X115.858 Y108.182 I1.046 J5.35 E.08509
G1 X114.229 Y106.553 E.0764
G2 X113.95 Y108.146 I3.847 J1.495 E.05398
G1 X114.082 Y110.706 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533097
G1 F12852.501
G1 X114.045 Y111.048 E.01372
; LINE_WIDTH: 0.499713
G1 F13791.831
G1 X114.023 Y111.322 E.01024
; LINE_WIDTH: 0.448219
G1 F15000
G1 X114.001 Y112.131 E.02674
G1 X114.024 Y112.69 E.01848
; LINE_WIDTH: 0.501771
G1 F13729.957
G1 X114.047 Y112.966 E.01034
; LINE_WIDTH: 0.533472
G1 F12842.672
G1 X114.082 Y113.294 E.01319
G1 X113.953 Y125.034 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X113.953 Y126.342 E.04338
G1 X114.271 Y126.377 E.01064
G3 X115.158 Y124.889 I18.985 J10.304 E.05745
G1 X114.082 Y126.706 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533097
G1 F12852.518
G1 X114.045 Y127.048 E.01372
; LINE_WIDTH: 0.499713
G1 F13791.831
G1 X114.023 Y127.322 E.01024
; LINE_WIDTH: 0.448219
G1 F15000
G1 X114.001 Y128.131 E.02674
G1 X114.024 Y128.69 E.01848
; LINE_WIDTH: 0.501782
G1 F13729.629
G1 X114.047 Y128.966 E.01034
; LINE_WIDTH: 0.53349
G1 F12842.212
G1 X114.083 Y129.294 E.01319
G1 X115.167 Y131.122 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G3 X114.363 Y129.715 I5.957 J-4.335 E.05383
G1 X114.271 Y129.623 E.00432
G1 X113.953 Y129.658 E.01062
G1 X113.953 Y130.966 E.04339
G1 X116.63 Y139.658 F36000
G1 F15476.087
G1 X113.954 Y136.982 E.12556
G1 X113.954 Y134.37 E.08663
G1 X116.227 Y132.097 E.10666
G2 X117.295 Y132.646 I3.131 J-4.766 E.03989
G1 X136.698 Y152.05 E.91025
G1 X134.654 Y152.05 E.06779
G1 X137.826 Y148.878 E.14881
G2 X140.141 Y147.817 I-.981 J-5.201 E.08531
G1 X141.771 Y149.446 E.07642
G2 X142.05 Y147.854 I-3.847 J-1.495 E.05398
G1 X141.921 Y145.297 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.520581
G1 F13189.278
G1 X141.967 Y144.815 E.01885
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.985 Y144.541 E.00975
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y143.995 E.01781
G1 X141.985 Y143.447 E.01784
; LINE_WIDTH: 0.480863
G1 F14385.431
G1 X141.966 Y143.172 E.00983
; LINE_WIDTH: 0.521167
G1 F13173.123
G1 X141.921 Y142.703 E.01839
G1 X142.05 Y140.421 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.05 Y142.05 E.05401
G1 X113.951 Y113.951 E1.31816
G1 X113.951 Y115.579 E.05401
G1 X113.954 Y140.417 F36000
G1 F15476.087
G1 X113.955 Y142.045 E.05401
G1 X142.05 Y113.95 E1.31799
G1 X142.05 Y115.579 E.05401
G1 X141.921 Y113.297 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.520581
G1 F13189.278
G1 X141.967 Y112.815 E.01885
; LINE_WIDTH: 0.479225
G1 F14439.449
M73 P66 R6
G1 X141.985 Y112.541 E.00975
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y111.995 E.01781
G1 X141.985 Y111.447 E.01784
; LINE_WIDTH: 0.480863
G1 F14385.431
G1 X141.966 Y111.172 E.00983
; LINE_WIDTH: 0.521167
G1 F13173.123
G1 X141.921 Y110.703 E.01839
G1 X142.05 Y108.142 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G2 X141.777 Y106.547 I-4.329 J-.081 E.05399
G1 X140.141 Y108.183 E.07673
G2 X137.826 Y107.122 I-3.412 J4.393 E.08523
G1 X134.657 Y103.953 E.14869
G1 X136.695 Y103.953 E.06761
G1 X117.293 Y123.355 E.9102
G2 X116.229 Y123.905 I1.892 J4.968 E.0398
G1 X113.952 Y121.628 E.10681
G1 X113.952 Y119.02 E.0865
G1 X116.628 Y116.344 E.12555
G1 X134.02 Y131.946 F36000
G1 F15476.087
G3 X132.905 Y130.771 I4.952 J-5.817 E.05383
G1 X122.818 Y140.858 E.47318
G3 X123.34 Y146.368 I-3.822 J3.142 E.19484
G1 X129.022 Y152.05 E.26655
G1 X126.978 Y152.05 E.06779
G1 X132.658 Y146.37 E.26645
G3 X133.183 Y140.859 I4.35 J-2.366 E.19488
G1 X123.095 Y130.77 E.47325
G2 X123.095 Y125.229 I-4.095 J-2.771 E.19511
G1 X133.183 Y115.141 E.47325
G3 X132.658 Y109.63 I3.797 J-3.142 E.195
G1 X126.98 Y103.952 E.26638
G1 X129.02 Y103.952 E.06769
G1 X123.34 Y109.632 E.26647
G3 X122.818 Y115.142 I-4.344 J2.368 E.19483
G1 X132.905 Y125.229 E.47318
G3 X134.019 Y124.053 I3.93 J2.608 E.054
; WIPE_START
G1 X133.333 Y124.674 E-.35167
G1 X132.905 Y125.229 E-.26622
G1 X132.64 Y124.964 E-.14211
; WIPE_END
G1 E-.04 F1800
G1 X127.123 Y130.239 Z3.4 F36000
G1 X114.082 Y142.706 Z3.4
G1 Z3
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.533097
G1 F12852.501
G1 X114.045 Y143.048 E.01372
; LINE_WIDTH: 0.499713
G1 F13791.831
G1 X114.023 Y143.322 E.01024
; LINE_WIDTH: 0.448219
G1 F15000
G1 X114.001 Y144.131 E.02674
G1 X114.024 Y144.69 E.01848
; LINE_WIDTH: 0.501782
G1 F13729.629
G1 X114.047 Y144.966 E.01034
; LINE_WIDTH: 0.53349
G1 F12842.212
G1 X114.083 Y145.294 E.01319
G1 X113.955 Y147.855 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G2 X114.227 Y149.449 I3.831 J.166 E.05403
G1 X115.858 Y147.818 E.0765
G2 X118.174 Y148.878 I3.304 J-4.159 E.08532
G1 X121.346 Y152.05 E.1488
G1 X119.302 Y152.05 E.06779
G1 X138.709 Y132.643 E.91042
G2 X139.771 Y132.095 I-2.886 J-6.89 E.03967
G1 X142.05 Y134.374 E.10692
G1 X142.05 Y136.978 E.08639
G1 X139.369 Y139.659 E.12578
; CHANGE_LAYER
; Z_HEIGHT: 3.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.783 Y138.245 E-.76
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L16
M991 S0 P15 ;notify layer change


G17
G3 Z3.4 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X141.487 Y129.017
G1 Z3.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F15476.087
G1 X141.364 Y129.484 E.01604
G3 X136.838 Y123.402 I-4.355 J-1.484 E.66345
G3 X137.689 Y123.45 I.057 J6.649 E.0283
G3 X141.508 Y128.962 I-.68 J4.551 E.24925
G1 X141.098 Y128.955 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X140.992 Y129.358 E.0128
G3 X136.854 Y123.794 I-3.984 J-1.358 E.56225
G3 X137.63 Y123.837 I.048 J6.102 E.02391
G3 X141.12 Y128.899 I-.622 J4.163 E.21181
; WIPE_START
M204 S10000
G1 X140.992 Y129.358 E-.18081
G1 X140.906 Y129.571 E-.0875
G1 X140.711 Y129.988 E-.17472
G1 X140.472 Y130.381 E-.17478
G1 X140.244 Y130.677 E-.14219
; WIPE_END
G1 E-.04 F1800
G1 X140.695 Y123.058 Z3.6 F36000
G1 X141.425 Y110.74 Z3.6
G1 Z3.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.438 Y110.756 E.0007
G3 X136.838 Y107.402 I-4.429 J1.242 E.75503
G3 X137.689 Y107.45 I.057 J6.649 E.0283
G3 X141.276 Y110.28 I-.68 J4.549 E.15861
G1 X141.407 Y110.682 E.01403
G1 X141.053 Y110.86 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.059 Y110.862 E.00022
G3 X136.854 Y107.794 I-4.051 J1.136 E.63985
G3 X137.63 Y107.837 I.048 J6.102 E.02391
G3 X140.911 Y110.427 I-.622 J4.161 E.1344
G1 X141.034 Y110.803 E.01217
; WIPE_START
M204 S10000
G1 X141.059 Y110.862 E-.02447
G1 X141.154 Y111.313 E-.17495
G1 X141.204 Y111.77 E-.17473
G1 X141.204 Y112.23 E-.17465
G1 X141.185 Y112.459 E-.0875
G1 X141.132 Y112.78 E-.12371
; WIPE_END
G1 E-.04 F1800
G1 X133.68 Y111.131 Z3.6 F36000
G1 X117.699 Y107.592 Z3.6
G1 Z3.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X117.942 Y107.525 E.00834
G3 X118.838 Y107.402 I1.067 J4.474 E.03005
G3 X119.689 Y107.45 I.057 J6.649 E.0283
G3 X117.46 Y107.668 I-.68 J4.549 E.88362
G1 X117.642 Y107.61 E.00632
G1 X117.895 Y107.939 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.032 Y107.906 E.00434
G3 X118.854 Y107.794 I.976 J4.093 E.02553
G3 X119.63 Y107.837 I.048 J6.102 E.02391
G3 X117.81 Y107.965 I-.622 J4.161 E.7558
G1 X117.837 Y107.957 E.00089
; WIPE_START
M204 S10000
G1 X118.032 Y107.906 E-.07642
G1 X118.484 Y107.822 E-.17459
G1 X118.854 Y107.794 E-.14103
G1 X119.172 Y107.793 E-.12109
G1 X119.63 Y107.837 E-.17473
G1 X119.816 Y107.876 E-.07214
; WIPE_END
G1 E-.04 F1800
G1 X118.391 Y115.374 Z3.6 F36000
G1 X116.755 Y123.984 Z3.6
G1 Z3.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X116.775 Y123.978 E.00067
G3 X118.838 Y123.402 I2.234 J4.023 E.07171
G3 X119.689 Y123.45 I.057 J6.649 E.0283
G3 X116.35 Y124.245 I-.68 J4.551 E.84236
G1 X116.705 Y124.016 E.01402
G1 X116.988 Y124.303 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X117.377 Y124.12 E.01321
G3 X118.854 Y123.794 I1.631 J3.878 E.04672
G3 X119.63 Y123.837 I.048 J6.102 E.02391
G3 X116.938 Y124.336 I-.622 J4.16 E.72646
; WIPE_START
M204 S10000
G1 X117.377 Y124.12 E-.18598
G1 X117.809 Y123.962 E-.17462
G1 X118.031 Y123.903 E-.08748
G1 X118.484 Y123.822 E-.17466
G1 X118.844 Y123.795 E-.13726
; WIPE_END
G1 E-.04 F1800
G1 X118.635 Y131.424 Z3.6 F36000
M73 P66 R5
G1 X118.168 Y148.525 Z3.6
G1 Z3.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X117.699 Y148.412 E.01602
G3 X118.838 Y139.402 I1.31 J-4.411 E.42979
G3 X119.689 Y139.45 I.057 J6.649 E.0283
G3 X118.227 Y148.535 I-.68 J4.551 E.48296
G1 X118.391 Y148.16 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.257 Y148.142 E.00415
G3 X118.854 Y139.794 I.751 J-4.142 E.37839
G3 X119.63 Y139.837 I.048 J6.102 E.02391
G3 X118.713 Y148.199 I-.622 J4.163 E.39623
G1 X118.45 Y148.168 E.00813
; WIPE_START
M204 S10000
G1 X118.257 Y148.142 E-.07416
G1 X117.809 Y148.038 E-.17473
G1 X117.59 Y147.967 E-.08736
G1 X117.166 Y147.79 E-.17472
G1 X116.84 Y147.612 E-.14105
G1 X116.601 Y147.458 E-.10798
; WIPE_END
G1 E-.04 F1800
G1 X124.197 Y146.713 Z3.6 F36000
G1 X141.487 Y145.017 Z3.6
G1 Z3.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.365 Y145.484 E.01604
G3 X136.838 Y139.402 I-4.356 J-1.484 E.66351
G3 X137.689 Y139.45 I.057 J6.649 E.0283
G3 X141.509 Y144.962 I-.68 J4.551 E.24926
G1 X141.026 Y145.213 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X140.993 Y145.358 E.00457
G3 X136.854 Y139.794 I-3.985 J-1.357 E.5623
G3 X137.63 Y139.837 I.048 J6.102 E.02391
G3 X141.117 Y144.914 I-.622 J4.163 E.21229
G1 X141.043 Y145.155 E.00775
; WIPE_START
M204 S10000
G1 X140.993 Y145.358 E-.07928
G1 X140.906 Y145.571 E-.0875
G1 X140.711 Y145.988 E-.17472
G1 X140.472 Y146.381 E-.17478
G1 X140.192 Y146.745 E-.17473
G1 X140.07 Y146.88 E-.06898
; WIPE_END
G1 E-.04 F1800
G1 X141.034 Y151.182 Z3.6 F36000
G1 Z3.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G3 X137.992 Y152.398 I-3.037 J-3.184 E.11135
G1 X118.008 Y152.398 E.66294
G3 X113.602 Y147.992 I-.005 J-4.4 E.22963
G1 X113.602 Y108.008 E1.32637
G3 X118.008 Y103.602 I4.401 J-.004 E.22961
G1 X138.133 Y103.605 E.66761
G3 X142.398 Y108.008 I-.144 J4.406 E.2248
G1 X142.398 Y147.992 E1.32637
G3 X141.077 Y151.141 I-4.4 J.005 E.11629
G1 X141.305 Y151.466 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G3 X137.997 Y152.79 I-3.307 J-3.468 E.11218
G1 X118.003 Y152.79 E.61436
G3 X113.21 Y147.997 I-.001 J-4.792 E.23136
G1 X113.21 Y108.003 E1.2289
G3 X118.003 Y103.21 I4.793 J0 E.23134
G1 X138.143 Y103.213 E.61883
G3 X142.79 Y108.003 I-.154 J4.799 E.22673
G1 X142.79 Y147.997 E1.2289
G3 X141.348 Y151.424 I-4.792 J.001 E.11733
; WIPE_START
M204 S10000
G1 X140.961 Y151.765 E-.19606
G1 X140.59 Y152.03 E-.17316
G1 X140.195 Y152.257 E-.17323
G1 X139.78 Y152.447 E-.17316
G1 X139.67 Y152.485 E-.04439
; WIPE_END
G1 E-.04 F1800
G1 X142.05 Y147.854 Z3.6 F36000
G1 Z3.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G3 X141.771 Y149.446 I-4.126 J.097 E.05398
G1 X140.141 Y147.817 E.07642
G3 X137.826 Y148.878 I-3.296 J-4.14 E.08531
G1 X134.654 Y152.05 E.14881
G1 X136.698 Y152.05 E.06779
G1 X117.295 Y132.646 E.91025
G3 X116.227 Y132.097 I2.063 J-5.316 E.03989
G1 X113.954 Y134.37 E.10666
G1 X113.954 Y136.982 E.08663
G1 X116.63 Y139.658 E.12555
G1 X114.082 Y142.706 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.53311
G1 F12852.165
G1 X114.045 Y143.047 E.01371
; LINE_WIDTH: 0.499723
G1 F13791.516
G1 X114.023 Y143.322 E.01025
; LINE_WIDTH: 0.448222
G1 F15000
G1 X114.001 Y144.131 E.02674
G1 X114.024 Y144.69 E.01848
; LINE_WIDTH: 0.501771
G1 F13729.968
G1 X114.047 Y144.966 E.01034
; LINE_WIDTH: 0.53347
G1 F12842.728
G1 X114.082 Y145.294 E.01319
G1 X113.953 Y130.966 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X113.953 Y129.658 E.04339
G1 X114.271 Y129.623 E.01062
G3 X114.704 Y130.46 I-5.992 J3.625 E.03126
G2 X115.158 Y131.111 I3.191 J-1.743 E.02637
G1 X114.082 Y129.294 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533484
G1 F12842.36
G1 X114.047 Y128.966 E.01319
; LINE_WIDTH: 0.501762
G1 F13730.231
G1 X114.024 Y128.69 E.01035
; LINE_WIDTH: 0.448214
G1 F15000
G1 X114.001 Y128.131 E.01847
G1 X114.023 Y127.322 E.02674
; LINE_WIDTH: 0.499712
G1 F13791.832
G1 X114.045 Y127.047 E.01025
; LINE_WIDTH: 0.533095
G1 F12852.56
G1 X114.082 Y126.706 E.01371
G1 X115.158 Y124.889 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G2 X114.271 Y126.377 I18.061 J11.769 E.05745
G1 X113.953 Y126.342 E.01064
G1 X113.953 Y125.034 E.04338
G1 X116.631 Y116.341 F36000
G1 F15476.087
G1 X113.952 Y119.02 E.1257
G1 X113.952 Y121.628 E.0865
G1 X116.227 Y123.903 E.10672
G3 X117.293 Y123.355 I2.869 J4.272 E.03983
G1 X136.695 Y103.953 E.91019
G1 X134.657 Y103.953 E.0676
G1 X137.826 Y107.122 E.14868
G3 X140.141 Y108.183 I-1.104 J5.469 E.08522
G1 X141.777 Y106.547 E.07673
G3 X142.05 Y108.142 I-4.057 J1.514 E.05399
G1 X141.921 Y110.703 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521167
G1 F13173.123
G1 X141.966 Y111.172 E.01839
; LINE_WIDTH: 0.480863
G1 F14385.431
G1 X141.985 Y111.447 E.00983
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y111.995 E.01784
G1 X141.985 Y112.541 E.01781
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.967 Y112.815 E.00975
; LINE_WIDTH: 0.520582
G1 F13189.259
G1 X141.921 Y113.297 E.01886
G1 X142.05 Y115.579 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.05 Y113.95 E.05401
G1 X113.955 Y142.045 E1.31799
G1 X113.954 Y140.417 E.05401
G1 X121.982 Y131.951 F36000
G1 F15476.087
G2 X123.099 Y130.775 I-6.075 J-6.889 E.05386
G1 X133.183 Y140.859 E.47304
G2 X132.658 Y146.37 I3.826 J3.145 E.19487
G1 X126.978 Y152.05 E.26645
G1 X129.022 Y152.05 E.06779
G1 X123.34 Y146.368 E.26655
G2 X122.819 Y140.857 I-4.318 J-2.372 E.19499
G1 X132.905 Y130.771 E.47313
G3 X132.903 Y125.227 I4.107 J-2.773 E.19516
G1 X122.819 Y115.143 E.47307
G2 X123.34 Y109.632 I-3.828 J-3.142 E.19485
G1 X129.02 Y103.952 E.26646
G1 X126.98 Y103.952 E.06768
G1 X132.659 Y109.631 E.26642
G2 X133.183 Y115.141 I4.332 J2.368 E.19493
G1 X123.099 Y125.225 E.47304
G2 X121.982 Y124.049 I-7.185 J5.707 E.05386
G1 X113.951 Y115.579 F36000
G1 F15476.087
G1 X113.951 Y113.951 E.05401
G1 X142.05 Y142.05 E1.31816
G1 X142.05 Y140.421 E.05401
G1 X141.921 Y142.703 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521165
G1 F13173.175
G1 X141.966 Y143.172 E.01839
; LINE_WIDTH: 0.480863
G1 F14385.452
G1 X141.985 Y143.447 E.00983
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y143.995 E.01784
G1 X141.985 Y144.541 E.01781
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.967 Y144.815 E.00975
; LINE_WIDTH: 0.520582
G1 F13189.26
G1 X141.921 Y145.297 E.01886
; WIPE_START
G1 X141.967 Y144.815 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X139.369 Y139.659 Z3.6 F36000
G1 Z3.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.05 Y136.978 E.12578
G1 X142.05 Y134.374 E.08639
G1 X139.771 Y132.095 E.10692
G3 X138.709 Y132.643 I-3.947 J-6.341 E.03967
G1 X119.302 Y152.05 E.91042
G1 X121.346 Y152.05 E.06779
G1 X118.174 Y148.878 E.14879
G3 X115.858 Y147.818 I1.109 J-5.483 E.08525
G1 X114.229 Y149.446 E.0764
G3 X113.955 Y147.854 I5.285 J-1.729 E.0538
; WIPE_START
G1 X114.025 Y148.77 E-.34926
G1 X114.229 Y149.446 E-.26846
G1 X114.494 Y149.182 E-.14229
; WIPE_END
G1 E-.04 F1800
G1 X120.861 Y144.972 Z3.6 F36000
G1 X142.05 Y130.96 Z3.6
G1 Z3.2
G1 E.8 F1800
G1 F15476.087
G1 X142.05 Y129.659 E.04315
G1 X141.724 Y129.628 E.01086
M73 P67 R5
G3 X140.838 Y131.119 I-8.397 J-3.981 E.05762
G1 X141.921 Y129.297 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.520585
G1 F13189.168
G1 X141.967 Y128.815 E.01885
; LINE_WIDTH: 0.479225
G1 F14439.45
G1 X141.985 Y128.541 E.00975
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y127.995 E.01781
G1 X141.985 Y127.447 E.01784
; LINE_WIDTH: 0.480863
G1 F14385.451
G1 X141.966 Y127.172 E.00983
; LINE_WIDTH: 0.521155
G1 F13173.451
G1 X141.921 Y126.703 E.01839
G1 X140.838 Y124.881 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G3 X141.64 Y126.288 I-4.73 J3.629 E.05391
G1 X141.724 Y126.372 E.00392
G1 X142.05 Y126.341 E.01086
G1 X142.05 Y125.04 E.04315
; WIPE_START
G1 X142.05 Y126.341 E-.49431
G1 X141.724 Y126.372 E-.12445
G1 X141.64 Y126.288 E-.04493
G1 X141.531 Y126.059 E-.09631
; WIPE_END
G1 E-.04 F1800
G1 X134.611 Y122.841 Z3.6 F36000
G1 X114.082 Y113.294 Z3.6
G1 Z3.2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.533472
G1 F12842.672
G1 X114.047 Y112.966 E.01319
; LINE_WIDTH: 0.501771
G1 F13729.945
G1 X114.024 Y112.69 E.01034
; LINE_WIDTH: 0.448222
G1 F15000
G1 X114.001 Y112.131 E.01848
G1 X114.023 Y111.322 E.02674
; LINE_WIDTH: 0.499723
G1 F13791.516
G1 X114.045 Y111.047 E.01025
; LINE_WIDTH: 0.53311
G1 F12852.167
G1 X114.082 Y110.706 E.01371
G1 X113.95 Y108.146 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G3 X114.229 Y106.554 I4.125 J-.098 E.05398
G1 X115.858 Y108.182 E.0764
G3 X118.17 Y107.126 I3.352 J4.281 E.08509
G1 X121.345 Y103.951 E.14897
G1 X119.302 Y103.951 E.06777
G1 X138.709 Y123.357 E.91041
G3 X139.771 Y123.905 I-2.874 J6.867 E.03967
G1 X142.05 Y121.626 E.10692
G1 X142.05 Y119.022 E.08639
G1 X139.369 Y116.341 E.12578
; CHANGE_LAYER
; Z_HEIGHT: 3.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.783 Y117.755 E-.76
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L17
M991 S0 P16 ;notify layer change


G17
G3 Z3.6 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X141.595 Y128.232
G1 Z3.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F15476.087
G1 X141.594 Y128.251 E.00062
G3 X136.277 Y132.544 I-4.594 J-.251 E.25548
G3 X136.846 Y123.402 I.723 J-4.543 E.45026
G3 X141.594 Y127.749 I.153 J4.598 E.23648
G1 X141.595 Y128.172 E.01405
G1 X141.204 Y128.015 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.214 Y128.23 E.00664
G3 X136.863 Y123.794 I-4.203 J-.23 E.59787
G3 X137.402 Y123.809 I.137 J4.59 E.01659
G3 X141.214 Y127.77 I-.391 J4.191 E.18405
G1 X141.206 Y127.955 E.00569
; WIPE_START
M204 S10000
G1 X141.214 Y128.23 E-.10484
G1 X141.185 Y128.459 E-.08769
G1 X141.11 Y128.913 E-.17467
G1 X140.986 Y129.355 E-.17471
G1 X140.814 Y129.782 E-.17473
G1 X140.76 Y129.883 E-.04336
; WIPE_END
G1 E-.04 F1800
G1 X141.054 Y122.256 Z3.8 F36000
G1 X141.486 Y111.003 Z3.8
G1 Z3.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.539 Y111.249 E.00835
G3 X136.277 Y116.543 I-4.539 J.751 E.28882
G3 X136.846 Y107.402 I.723 J-4.543 E.45026
G3 X141.43 Y110.759 I.153 J4.598 E.20312
G1 X141.473 Y110.945 E.00634
G1 X141.12 Y111.085 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G3 X136.863 Y107.794 I-4.109 J.915 E.63329
G3 X137.402 Y107.809 I.137 J4.59 E.01659
G3 X141.106 Y111.027 I-.391 J4.191 E.16095
; WIPE_START
M204 S10000
G1 X141.154 Y111.313 E-.11032
G1 X141.204 Y111.77 E-.17473
G1 X141.204 Y112.23 E-.17465
G1 X141.154 Y112.687 E-.17473
G1 X141.11 Y112.913 E-.08743
G1 X141.083 Y113.009 E-.03815
; WIPE_END
G1 E-.04 F1800
G1 X133.638 Y111.327 Z3.8 F36000
G1 X117.461 Y107.67 Z3.8
G1 Z3.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X117.699 Y107.589 E.00833
G3 X118.846 Y107.402 I1.307 J4.412 E.03868
G3 X118.277 Y116.543 I.153 J4.598 E.50863
G3 X117.225 Y107.757 I.729 J-4.543 E.39458
G1 X117.405 Y107.691 E.00635
G1 X117.886 Y107.946 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.032 Y107.906 E.00465
G3 X118.863 Y107.794 I.979 J4.094 E.02579
G3 X119.402 Y107.809 I.137 J4.59 E.01659
G3 X117.592 Y108.037 I-.391 J4.191 E.75616
G1 X117.829 Y107.964 E.00762
; WIPE_START
M204 S10000
G1 X118.032 Y107.906 E-.08029
G1 X118.484 Y107.822 E-.17462
G1 X118.863 Y107.794 E-.14434
G1 X119.402 Y107.809 E-.20509
G1 X119.807 Y107.87 E-.15567
; WIPE_END
G1 E-.04 F1800
G1 X118.36 Y115.364 Z3.8 F36000
G1 X116.686 Y124.027 Z3.8
G1 Z3.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X116.773 Y123.975 E.00334
G3 X118.846 Y123.402 I2.228 J4.025 E.07204
G3 X118.277 Y132.544 I.153 J4.598 E.50863
G3 X116.347 Y124.241 I.723 J-4.543 E.36155
G1 X116.636 Y124.059 E.01134
G1 X116.895 Y124.361 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G3 X118.863 Y123.794 I2.116 J3.639 E.06355
G3 X119.402 Y123.809 I.137 J4.59 E.01659
G3 X116.844 Y124.392 I-.391 J4.191 E.73068
; WIPE_START
M204 S10000
G1 X117.166 Y124.21 E-.14055
G1 X117.59 Y124.033 E-.17472
G1 X118.031 Y123.903 E-.17474
G1 X118.484 Y123.822 E-.17468
G1 X118.734 Y123.803 E-.09531
; WIPE_END
G1 E-.04 F1800
G1 X118.643 Y131.435 Z3.8 F36000
G1 X118.438 Y148.562 Z3.8
G1 Z3.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X118.277 Y148.543 E.0054
G3 X118.846 Y139.402 I.729 J-4.543 E.44993
G3 X118.686 Y148.59 I.149 J4.598 E.4946
G1 X118.498 Y148.569 E.00627
G1 X118.386 Y148.161 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.032 Y148.094 E.01107
G3 X118.863 Y139.794 I.979 J-4.094 E.3714
G3 X119.402 Y139.809 I.138 J4.583 E.01659
G3 X118.484 Y148.176 I-.391 J4.191 E.41055
G1 X118.445 Y148.17 E.00121
; WIPE_START
M204 S10000
G1 X118.032 Y148.094 E-.15968
G1 X117.809 Y148.038 E-.08735
G1 X117.375 Y147.884 E-.17477
G1 X116.962 Y147.684 E-.17471
G1 X116.597 Y147.455 E-.16348
; WIPE_END
G1 E-.04 F1800
G1 X124.193 Y146.711 Z3.8 F36000
G1 X141.487 Y145.017 Z3.8
G1 Z3.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.351 Y145.48 E.01598
G3 X136.277 Y148.543 I-4.356 J-1.48 E.21365
G3 X136.846 Y139.402 I.723 J-4.543 E.45026
G3 X141.494 Y144.958 I.149 J4.598 E.27667
G1 X141.12 Y144.915 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G3 X136.863 Y139.794 I-4.109 J-.915 E.57661
G3 X137.402 Y139.809 I.138 J4.583 E.01659
G3 X141.132 Y144.856 I-.391 J4.191 E.21763
; WIPE_START
M204 S10000
G1 X140.986 Y145.355 E-.19766
G1 X140.814 Y145.782 E-.17472
G1 X140.597 Y146.188 E-.17477
G1 X140.472 Y146.381 E-.0874
G1 X140.271 Y146.642 E-.12545
; WIPE_END
G1 E-.04 F1800
G1 X140.186 Y151.805 Z3.8 F36000
G1 Z3.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X140.015 Y151.908 E.00662
G3 X137.992 Y152.398 I-2.018 J-3.911 E.06968
G1 X118.008 Y152.398 E.66294
G3 X113.602 Y147.992 I-.004 J-4.401 E.22961
G1 X113.602 Y108.008 E1.32637
G3 X118.008 Y103.602 I4.41 J.005 E.22948
G1 X138.143 Y103.606 E.66792
G3 X142.398 Y108.008 I-.151 J4.404 E.22452
G1 X142.398 Y147.992 E1.32637
G3 X140.55 Y151.581 I-4.401 J.004 E.1391
G1 X140.237 Y151.774 E.0122
G1 X140.394 Y152.147 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G3 X137.997 Y152.79 I-2.398 J-4.151 E.07715
G1 X118.003 Y152.79 E.61436
G3 X113.21 Y147.997 I0 J-4.793 E.23134
G1 X113.21 Y108.003 E1.2289
G3 X118.003 Y103.21 I4.803 J.01 E.23121
G1 X138.152 Y103.214 E.61912
G3 X142.79 Y108.003 I-.161 J4.796 E.22647
G1 X142.79 Y147.997 E1.2289
G3 X140.446 Y152.117 I-4.793 J0 E.15235
; WIPE_START
M204 S10000
G1 X139.78 Y152.447 E-.28232
G1 X139.35 Y152.596 E-.17325
G1 X138.907 Y152.703 E-.17323
G1 X138.565 Y152.753 E-.1312
; WIPE_END
G1 E-.04 F1800
G1 X141.698 Y145.793 Z3.8 F36000
G1 X141.921 Y145.297 Z3.8
G1 Z3.4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.520585
G1 F13189.174
G1 X141.967 Y144.815 E.01885
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.985 Y144.541 E.00975
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y143.995 E.01781
G1 X141.985 Y143.447 E.01784
; LINE_WIDTH: 0.480863
G1 F14385.431
G1 X141.966 Y143.172 E.00983
; LINE_WIDTH: 0.521167
G1 F13173.123
G1 X141.921 Y142.703 E.01839
G1 X140.837 Y131.12 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G2 X141.724 Y129.628 I-10.164 J-7.049 E.0576
G1 X142.05 Y129.659 E.01086
G1 X142.05 Y130.96 E.04315
G1 X141.921 Y129.297 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.520587
G1 F13189.116
G1 X141.967 Y128.815 E.01886
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.985 Y128.541 E.00975
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y127.995 E.01781
G1 X141.985 Y127.447 E.01784
; LINE_WIDTH: 0.480864
G1 F14385.429
G1 X141.966 Y127.172 E.00983
; LINE_WIDTH: 0.521167
G1 F13173.123
G1 X141.921 Y126.703 E.01839
G1 X142.05 Y125.04 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.05 Y126.341 E.04315
G1 X141.724 Y126.372 E.01086
G2 X140.838 Y124.881 I-8.413 J3.989 E.05762
G1 X139.369 Y116.341 F36000
G1 F15476.087
G1 X142.05 Y119.022 E.12578
G1 X142.05 Y121.626 E.08639
G1 X139.771 Y123.905 E.10692
G2 X138.709 Y123.357 I-3.948 J6.342 E.03967
G1 X119.302 Y103.951 E.91041
G1 X121.345 Y103.951 E.06776
G1 X118.17 Y107.126 E.14896
G2 X115.858 Y108.182 I1.033 J5.321 E.0851
G1 X114.224 Y106.549 E.07663
G2 X113.95 Y108.143 I4.005 J1.509 E.05399
G1 X114.082 Y110.706 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533105
G1 F12852.287
G1 X114.045 Y111.047 E.01371
; LINE_WIDTH: 0.499724
G1 F13791.486
G1 X114.023 Y111.322 E.01024
; LINE_WIDTH: 0.448218
G1 F15000
G1 X114.001 Y112.131 E.02674
G1 X114.024 Y112.69 E.01847
; LINE_WIDTH: 0.501763
G1 F13730.21
G1 X114.047 Y112.966 E.01035
; LINE_WIDTH: 0.533487
G1 F12842.304
G1 X114.083 Y113.294 E.01319
G1 X113.951 Y115.579 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X113.951 Y113.951 E.05401
G2 X115.538 Y115.538 I64.255 J-62.669 E.07445
G1 X142.05 Y142.05 E1.24372
G1 X142.05 Y140.421 E.05401
G1 X134.019 Y131.947 F36000
G1 F15476.087
G3 X132.905 Y130.771 I2.815 J-3.784 E.054
G1 X122.818 Y140.858 E.47318
G3 X123.34 Y146.368 I-3.792 J3.139 E.19497
G1 X129.022 Y152.05 E.26655
G1 X126.978 Y152.05 E.06779
G1 X132.658 Y146.37 E.26645
G3 X133.183 Y140.859 I4.35 J-2.366 E.19488
G1 X123.095 Y130.77 E.47325
G2 X123.095 Y125.229 I-4.095 J-2.771 E.19511
G1 X133.183 Y115.141 E.47325
G3 X132.658 Y109.63 I3.797 J-3.142 E.19501
G1 X126.98 Y103.952 E.26637
G1 X129.02 Y103.952 E.06767
G1 X123.34 Y109.632 E.26646
G3 X122.818 Y115.142 I-4.344 J2.368 E.19484
G1 X132.905 Y125.229 E.47318
G3 X134.02 Y124.054 I6.07 J4.645 E.05383
G1 X141.921 Y113.297 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.520587
G1 F13189.124
G1 X141.967 Y112.815 E.01886
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.985 Y112.541 E.00975
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y111.995 E.01781
G1 X141.985 Y111.447 E.01784
; LINE_WIDTH: 0.480863
G1 F14385.431
G1 X141.966 Y111.172 E.00983
; LINE_WIDTH: 0.521167
G1 F13173.123
G1 X141.921 Y110.703 E.01839
G1 X142.05 Y108.142 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G2 X141.777 Y106.547 I-4.329 J-.081 E.05399
G1 X140.141 Y108.183 E.07673
G2 X137.826 Y107.122 I-3.297 J4.141 E.08531
G1 X134.657 Y103.953 E.14867
G1 X136.694 Y103.954 E.06758
G1 X117.293 Y123.355 E.91018
G2 X116.227 Y123.903 I1.788 J4.79 E.03983
G1 X113.952 Y121.628 E.10672
G1 X113.952 Y119.02 E.0865
G1 X116.632 Y116.34 E.12575
G1 X113.953 Y125.034 F36000
G1 F15476.087
G1 X113.953 Y126.342 E.04338
G1 X114.271 Y126.377 E.01064
G3 X115.158 Y124.889 I19.193 J10.428 E.05745
G1 X114.083 Y126.706 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533084
G1 F12852.852
G1 X114.045 Y127.048 E.01372
; LINE_WIDTH: 0.499704
G1 F13792.075
G1 X114.023 Y127.322 E.01024
; LINE_WIDTH: 0.448218
G1 F15000
G1 X114.001 Y128.131 E.02674
G1 X114.024 Y128.69 E.01847
; LINE_WIDTH: 0.501763
G1 F13730.21
G1 X114.047 Y128.966 E.01035
; LINE_WIDTH: 0.533487
G1 F12842.304
G1 X114.082 Y129.294 E.01319
G1 X115.167 Y131.122 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G3 X114.363 Y129.715 I5.956 J-4.334 E.05383
G1 X114.271 Y129.623 E.00432
G1 X113.953 Y129.658 E.01062
G1 X113.953 Y130.966 E.04339
G1 X116.63 Y139.658 F36000
G1 F15476.087
G1 X113.954 Y136.982 E.12554
G1 X113.954 Y134.37 E.08663
G1 X116.229 Y132.095 E.10673
G2 X117.293 Y132.645 I2.956 J-4.419 E.0398
G1 X136.698 Y152.05 E.91034
G1 X134.654 Y152.05 E.06779
G1 X137.826 Y148.878 E.14881
G2 X140.145 Y147.821 I-1.011 J-5.293 E.08534
G1 X141.776 Y149.451 E.07648
G2 X142.05 Y147.857 I-4.006 J-1.51 E.05399
; WIPE_START
G1 X141.977 Y148.762 E-.34505
G1 X141.776 Y149.451 E-.2729
G1 X141.511 Y149.187 E-.14205
; WIPE_END
G1 E-.04 F1800
G1 X133.954 Y148.114 Z3.8 F36000
G1 X114.082 Y145.294 Z3.8
G1 Z3.4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.533487
G1 F12842.304
G1 X114.047 Y144.966 E.01319
; LINE_WIDTH: 0.501763
G1 F13730.21
G1 X114.024 Y144.69 E.01035
; LINE_WIDTH: 0.448218
G1 F15000
G1 X114.001 Y144.131 E.01847
G1 X114.023 Y143.322 E.02674
; LINE_WIDTH: 0.499724
G1 F13791.486
G1 X114.045 Y143.047 E.01024
; LINE_WIDTH: 0.533106
G1 F12852.285
G1 X114.082 Y142.706 E.01371
G1 X113.954 Y140.417 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X113.955 Y142.045 E.05401
G1 X142.05 Y113.95 E1.31799
G1 X142.05 Y115.579 E.05401
; WIPE_START
G1 X142.05 Y113.95 E-.61876
G1 X141.787 Y114.213 E-.14124
; WIPE_END
G1 E-.04 F1800
G1 X136.922 Y120.094 Z3.8 F36000
G1 X113.955 Y147.855 Z3.8
G1 Z3.4
G1 E.8 F1800
G1 F15476.087
G2 X114.227 Y149.449 I3.831 J.166 E.05403
G1 X115.856 Y147.819 E.07642
G2 X118.175 Y148.879 I3.522 J-4.644 E.08523
G1 X121.346 Y152.05 E.14877
G1 X119.302 Y152.05 E.06779
G1 X138.709 Y132.643 E.91042
G2 X139.774 Y132.098 I-2.029 J-5.285 E.03976
G1 X142.05 Y134.374 E.10674
G1 X142.05 Y136.978 E.08639
G1 X139.369 Y139.659 E.12578
; CHANGE_LAYER
; Z_HEIGHT: 3.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.783 Y138.245 E-.76
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L18
M991 S0 P17 ;notify layer change


G17
G3 Z3.8 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X141.444 Y129.171
G1 Z3.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F15476.087
G1 X141.363 Y129.484 E.01073
G3 X136.855 Y123.401 I-4.355 J-1.484 E.66401
G3 X137.689 Y123.45 I.024 J6.843 E.02772
M73 P68 R5
G3 X141.5 Y128.999 I-.681 J4.55 E.2505
G1 X141.463 Y129.114 E.00399
G1 X141.077 Y129.039 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.082 Y129.069 E.00093
G3 X136.871 Y123.793 I-4.071 J-1.069 E.57196
G3 X137.402 Y123.809 I.126 J4.636 E.01632
G3 X141.163 Y128.688 I-.391 J4.191 E.21236
G1 X141.091 Y128.981 E.00926
; WIPE_START
M204 S10000
G1 X141.082 Y129.069 E-.03375
G1 X140.986 Y129.356 E-.11465
G1 X140.814 Y129.782 E-.17473
G1 X140.597 Y130.188 E-.17478
G1 X140.472 Y130.381 E-.08736
G1 X140.192 Y130.745 E-.17473
; WIPE_END
G1 E-.04 F1800
G1 X140.684 Y123.129 Z4 F36000
G1 X141.471 Y110.934 Z4
G1 Z3.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.548 Y111.248 E.01074
G3 X136.855 Y107.401 I-4.539 J.752 E.73924
G3 X137.689 Y107.45 I.024 J6.843 E.02772
G3 X141.438 Y110.756 I-.681 J4.551 E.17531
G1 X141.46 Y110.875 E.00399
G1 X141.042 Y110.841 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.103 Y111.016 E.00569
G3 X136.871 Y107.793 I-4.092 J.984 E.63571
G3 X137.402 Y107.809 I.126 J4.636 E.01632
G3 X140.994 Y110.642 I-.391 J4.191 E.14861
G1 X141.028 Y110.782 E.00445
; WIPE_START
M204 S10000
G1 X141.103 Y111.016 E-.09305
G1 X141.154 Y111.313 E-.1147
G1 X141.204 Y111.77 E-.17473
G1 X141.204 Y112.23 E-.17465
G1 X141.154 Y112.687 E-.17473
G1 X141.138 Y112.759 E-.02814
; WIPE_END
G1 E-.04 F1800
G1 X133.676 Y111.157 Z4 F36000
G1 X117.441 Y107.671 Z4
G1 Z3.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X117.46 Y107.666 E.00066
G3 X118.855 Y107.401 I1.543 J4.332 E.0473
G3 X123.452 Y113.162 I.134 J4.607 E.28329
G3 X116.996 Y107.86 I-4.449 J-1.164 E.61096
G1 X117.385 Y107.695 E.01402
G1 X117.876 Y107.949 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.032 Y107.906 E.00496
G3 X118.871 Y107.793 I.979 J4.094 E.02606
G3 X119.402 Y107.809 I.126 J4.636 E.01632
G3 X117.592 Y108.037 I-.391 J4.191 E.75611
G1 X117.819 Y107.966 E.00732
; WIPE_START
M204 S10000
G1 X118.032 Y107.906 E-.08408
G1 X118.484 Y107.822 E-.17462
G1 X118.871 Y107.793 E-.14766
G1 X119.402 Y107.809 E-.20177
G1 X119.797 Y107.869 E-.15188
; WIPE_END
G1 E-.04 F1800
G1 X118.365 Y115.366 Z4 F36000
G1 X116.715 Y124.007 Z4
G1 Z3.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X116.996 Y123.859 E.01055
G3 X118.855 Y123.401 I2.004 J4.141 E.06398
G3 X123.452 Y129.162 I.144 J4.599 E.2835
G3 X116.663 Y124.037 I-4.451 J-1.162 E.59887
G1 X117.037 Y124.279 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X117.168 Y124.215 E.00449
G3 X118.871 Y123.793 I1.842 J3.784 E.0543
G3 X119.402 Y123.809 I.126 J4.636 E.01632
G3 X116.903 Y124.357 I-.391 J4.19 E.73268
G1 X116.985 Y124.309 E.00291
; WIPE_START
M204 S10000
G1 X117.168 Y124.215 E-.07833
G1 X117.59 Y124.033 E-.17461
G1 X118.031 Y123.903 E-.17474
G1 X118.484 Y123.822 E-.17468
G1 X118.871 Y123.793 E-.14767
G1 X118.898 Y123.794 E-.00998
; WIPE_END
G1 E-.04 F1800
G1 X118.749 Y131.425 Z4 F36000
G1 X118.416 Y148.564 Z4
G1 Z3.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X117.942 Y148.476 E.01601
G3 X118.855 Y139.401 I1.067 J-4.476 E.43869
G3 X119.689 Y139.45 I.024 J6.843 E.02772
G3 X118.476 Y148.57 I-.681 J4.55 E.47453
G1 X118.381 Y148.16 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.032 Y148.093 E.0109
G3 X118.871 Y139.793 I.979 J-4.093 E.37165
G3 X119.402 Y139.809 I.127 J4.629 E.01632
G3 X118.484 Y148.175 I-.391 J4.19 E.41046
G1 X118.44 Y148.169 E.00137
; WIPE_START
M204 S10000
G1 X118.032 Y148.093 E-.15763
G1 X117.809 Y148.038 E-.08739
G1 X117.375 Y147.884 E-.17475
G1 X116.962 Y147.684 E-.17471
G1 X116.593 Y147.452 E-.16552
; WIPE_END
G1 E-.04 F1800
G1 X124.193 Y146.755 Z4 F36000
G1 X141.444 Y145.171 Z4
G1 Z3.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.364 Y145.484 E.01073
G3 X136.855 Y139.401 I-4.356 J-1.484 E.66411
G3 X137.689 Y139.45 I.024 J6.843 E.02772
G3 X141.5 Y144.999 I-.681 J4.551 E.25051
G1 X141.463 Y145.114 E.00399
G1 X141.03 Y145.207 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X140.994 Y145.358 E.00479
G3 X136.871 Y139.793 I-3.984 J-1.358 E.56268
G3 X137.402 Y139.809 I.127 J4.629 E.01632
G3 X141.082 Y145.069 I-.391 J4.191 E.22434
G1 X141.051 Y145.151 E.00266
; WIPE_START
M204 S10000
G1 X140.994 Y145.358 E-.08189
G1 X140.814 Y145.782 E-.17492
G1 X140.597 Y146.188 E-.17481
G1 X140.472 Y146.381 E-.08736
G1 X140.192 Y146.745 E-.17474
G1 X140.071 Y146.871 E-.06628
; WIPE_END
G1 E-.04 F1800
G1 X141.006 Y139.296 Z4 F36000
G1 X142.398 Y128.015 Z4
G1 Z3.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.398 Y147.992 E.6627
G3 X137.992 Y152.398 I-4.401 J.004 E.22961
G1 X118.008 Y152.398 E.66294
G3 X113.602 Y147.992 I-.004 J-4.401 E.22961
G1 X113.602 Y108.008 E1.32637
G3 X118.008 Y103.602 I4.401 J-.004 E.22961
G1 X138.152 Y103.606 E.66824
G3 X142.398 Y108.008 I-.163 J4.406 E.22417
G1 X142.398 Y127.955 E.66169
G1 X142.79 Y128.015 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X142.79 Y147.997 E.614
G3 X137.997 Y152.79 I-4.793 J0 E.23134
G1 X118.003 Y152.79 E.61436
G3 X113.21 Y147.997 I0 J-4.793 E.23134
G1 X113.21 Y108.003 E1.2289
G3 X118.003 Y103.21 I4.793 J0 E.23134
G1 X138.162 Y103.214 E.61941
G3 X142.79 Y108.003 I-.174 J4.799 E.22614
G1 X142.79 Y127.955 E.61306
M204 S10000
G1 X141.985 Y127.447 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.480863
G1 F14385.448
G1 X141.966 Y127.172 E.00983
; LINE_WIDTH: 0.521165
G1 F13173.175
G1 X141.921 Y126.703 E.01839
G1 X141.985 Y127.447 F36000
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y127.995 E.01784
G1 X141.985 Y128.541 E.01781
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.967 Y128.815 E.00975
; LINE_WIDTH: 0.520585
G1 F13189.177
G1 X141.921 Y129.297 E.01885
G1 X142.05 Y130.96 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.05 Y129.659 E.04315
G1 X141.724 Y129.628 E.01086
G3 X140.839 Y131.12 I-8.528 J-4.048 E.05762
; WIPE_START
G1 X141.23 Y130.572 E-.25584
G1 X141.724 Y129.628 E-.40484
G1 X141.984 Y129.653 E-.09932
; WIPE_END
G1 E-.04 F1800
G1 X140.838 Y124.881 Z4 F36000
G1 Z3.6
G1 E.8 F1800
G1 F15476.087
G3 X141.64 Y126.288 I-6.379 J4.568 E.05384
G1 X141.724 Y126.372 E.00392
G1 X142.05 Y126.34 E.01086
G1 X142.05 Y125.04 E.04315
; WIPE_START
G1 X142.05 Y126.34 E-.49431
G1 X141.724 Y126.372 E-.12445
G1 X141.64 Y126.288 E-.04493
G1 X141.531 Y126.059 E-.09631
; WIPE_END
G1 E-.04 F1800
G1 X134.157 Y124.09 Z4 F36000
G1 X134.02 Y124.053 Z4
G1 Z3.6
G1 E.8 F1800
G1 F15476.087
G2 X132.902 Y125.226 I5.242 J6.123 E.05385
G1 X122.82 Y115.144 E.47297
G2 X123.34 Y109.632 I-3.83 J-3.142 E.19485
G1 X129.02 Y103.952 E.26645
G1 X126.98 Y103.952 E.06767
G1 X132.659 Y109.632 E.26644
G2 X133.183 Y115.141 I4.314 J2.37 E.19497
G1 X123.095 Y125.229 E.47325
G3 X123.095 Y130.77 I-4.095 J2.77 E.19511
G1 X133.183 Y140.859 E.47325
G2 X132.658 Y146.37 I3.826 J3.145 E.19488
G1 X126.978 Y152.05 E.26645
G1 X129.022 Y152.05 E.06779
G1 X123.34 Y146.368 E.26655
G2 X122.818 Y140.858 I-4.314 J-2.371 E.19497
G1 X132.905 Y130.771 E.47318
G2 X134.019 Y131.947 I3.93 J-2.608 E.054
G1 X139.37 Y139.658 F36000
G1 F15476.087
G1 X142.05 Y136.978 E.12571
G1 X142.05 Y134.374 E.08639
G1 X139.771 Y132.095 E.10692
G3 X138.709 Y132.643 I-3.948 J-6.342 E.03967
G1 X119.302 Y152.05 E.91042
G1 X121.346 Y152.05 E.06779
G1 X118.176 Y148.879 E.14872
G3 X115.856 Y147.819 I.839 J-4.903 E.08554
G1 X114.229 Y149.446 E.07633
G3 X113.955 Y147.854 I5.291 J-1.73 E.0538
G1 X114.082 Y145.294 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533472
G1 F12842.672
G1 X114.046 Y144.966 E.01319
; LINE_WIDTH: 0.501762
G1 F13730.236
G1 X114.024 Y144.69 E.01034
; LINE_WIDTH: 0.448214
G1 F15000
G1 X114.001 Y144.131 E.01847
G1 X114.023 Y143.322 E.02674
; LINE_WIDTH: 0.499703
G1 F13792.104
G1 X114.045 Y143.047 E.01025
; LINE_WIDTH: 0.533091
G1 F12852.676
G1 X114.083 Y142.706 E.01371
G1 X113.953 Y130.966 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X113.953 Y129.658 E.04339
G1 X114.271 Y129.623 E.01062
G3 X114.701 Y130.456 I-3.517 J2.342 E.03114
G2 X115.158 Y131.111 I3.209 J-1.751 E.02654
G1 X114.083 Y129.294 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.53348
G1 F12842.467
G1 X114.046 Y128.966 E.0132
; LINE_WIDTH: 0.50176
G1 F13730.272
G1 X114.024 Y128.69 E.01034
; LINE_WIDTH: 0.448218
G1 F15000
G1 X114.001 Y128.131 E.01847
G1 X114.023 Y127.322 E.02674
; LINE_WIDTH: 0.499723
G1 F13791.501
G1 X114.045 Y127.047 E.01025
; LINE_WIDTH: 0.533101
G1 F12852.394
G1 X114.083 Y126.706 E.01371
G1 X115.158 Y124.889 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G2 X114.271 Y126.377 I15.952 J10.512 E.05745
G1 X113.953 Y126.342 E.01064
G1 X113.953 Y125.034 E.04338
G1 X116.632 Y116.34 F36000
G1 F15476.087
G1 X113.952 Y119.02 E.12575
G1 X113.952 Y121.628 E.0865
G1 X116.227 Y123.903 E.10673
G3 X117.293 Y123.355 I2.84 J4.215 E.03983
G1 X136.694 Y103.954 E.91017
G1 X134.657 Y103.953 E.06757
G1 X137.826 Y107.122 E.14866
G3 X140.141 Y108.183 I-1.118 J5.5 E.08521
G1 X141.777 Y106.547 E.07673
G3 X142.05 Y108.142 I-4.057 J1.514 E.05399
G1 X141.921 Y110.703 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521165
G1 F13173.175
G1 X141.966 Y111.172 E.01839
; LINE_WIDTH: 0.480863
G1 F14385.452
G1 X141.985 Y111.447 E.00983
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y111.995 E.01784
G1 X141.985 Y112.541 E.01781
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.967 Y112.815 E.00975
; LINE_WIDTH: 0.52058
G1 F13189.319
G1 X141.921 Y113.297 E.01885
G1 X142.05 Y115.579 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.05 Y113.95 E.05401
G1 X113.955 Y142.045 E1.31799
G1 X113.954 Y140.417 E.05401
G1 X114.083 Y113.294 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.53348
G1 F12842.467
G1 X114.046 Y112.966 E.0132
; LINE_WIDTH: 0.50176
G1 F13730.272
G1 X114.024 Y112.69 E.01034
; LINE_WIDTH: 0.448214
G1 F15000
G1 X114.001 Y112.131 E.01847
G1 X114.023 Y111.322 E.02674
; LINE_WIDTH: 0.499703
G1 F13792.104
G1 X114.045 Y111.047 E.01025
; LINE_WIDTH: 0.533091
G1 F12852.676
G1 X114.083 Y110.706 E.01371
G1 X113.95 Y108.146 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G3 X114.229 Y106.554 I4.125 J-.098 E.05398
G1 X115.858 Y108.182 E.0764
G3 X118.17 Y107.126 I3.338 J4.251 E.0851
G1 X121.345 Y103.951 E.14896
G1 X119.302 Y103.951 E.06776
G1 X138.709 Y123.357 E.91041
G3 X139.771 Y123.905 I-2.887 J6.89 E.03967
G1 X142.05 Y121.626 E.10692
G1 X142.05 Y119.022 E.08639
G1 X139.369 Y116.341 E.12578
; WIPE_START
G1 X140.783 Y117.755 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.209 Y125.375 Z4 F36000
G1 X142.05 Y140.421 Z4
G1 Z3.6
G1 E.8 F1800
G1 F15476.087
G1 X142.05 Y142.05 E.05401
G1 X115.527 Y115.528 E1.24422
G2 X113.951 Y113.951 I-39.521 J37.913 E.07395
G1 X113.951 Y115.579 E.05401
; WIPE_START
G1 X113.951 Y113.951 E-.61876
G1 X114.214 Y114.214 E-.14124
; WIPE_END
G1 E-.04 F1800
G1 X119.535 Y119.686 Z4 F36000
G1 X141.921 Y142.703 Z4
G1 Z3.6
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.521165
G1 F13173.175
G1 X141.966 Y143.172 E.01839
; LINE_WIDTH: 0.480863
G1 F14385.452
G1 X141.985 Y143.447 E.00983
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y143.995 E.01784
G1 X141.985 Y144.541 E.01781
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.967 Y144.815 E.00975
; LINE_WIDTH: 0.520587
G1 F13189.109
G1 X141.921 Y145.297 E.01885
G1 X142.05 Y147.854 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G3 X141.771 Y149.446 I-4.126 J.097 E.05398
G1 X140.141 Y147.817 E.07642
G3 X137.826 Y148.878 I-3.297 J-4.141 E.08531
G1 X134.654 Y152.05 E.14881
G1 X136.698 Y152.05 E.06779
G1 X117.288 Y132.64 E.91055
G3 X116.229 Y132.095 I3.436 J-7.982 E.03954
G1 X113.954 Y134.37 E.10673
G1 X113.954 Y136.982 E.08663
G1 X116.632 Y139.66 E.12564
; CHANGE_LAYER
; Z_HEIGHT: 3.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X115.218 Y138.246 E-.76
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L19
M991 S0 P18 ;notify layer change


G17
G3 Z4 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X141.425 Y129.24
G1 Z3.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F15476.087
G1 X141.357 Y129.482 E.00833
G3 X136.686 Y123.408 I-4.356 J-1.483 E.65875
G3 X137.185 Y123.401 I.332 J5.734 E.01657
G3 X141.493 Y128.998 I-.184 J4.598 E.26704
G1 X141.441 Y129.182 E.00635
G1 X141.066 Y129.08 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.053 Y129.136 E.00176
G3 X136.713 Y123.8 I-4.053 J-1.137 E.56529
G3 X137.171 Y123.793 I.302 J5.267 E.0141
G3 X141.153 Y128.687 I-.171 J4.206 E.21914
G1 X141.079 Y129.022 E.01054
; WIPE_START
M204 S10000
G1 X141.053 Y129.136 E-.0445
G1 X140.906 Y129.571 E-.17466
G1 X140.814 Y129.782 E-.0874
G1 X140.597 Y130.188 E-.17476
G1 X140.336 Y130.568 E-.17516
G1 X140.159 Y130.774 E-.10351
; WIPE_END
G1 E-.04 F1800
G1 X140.64 Y123.157 Z4.2 F36000
G1 X141.425 Y110.739 Z4.2
G1 Z3.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.432 Y110.758 E.00066
G3 X136.686 Y107.408 I-4.431 J1.241 E.75051
G3 X137.185 Y107.401 I.332 J5.734 E.01657
G3 X141.27 Y110.282 I-.184 J4.598 E.17529
G1 X141.406 Y110.683 E.01402
G1 X141.042 Y110.828 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.054 Y110.864 E.00117
G3 X136.713 Y107.8 I-4.053 J1.135 E.63597
G3 X137.171 Y107.793 I.302 J5.267 E.0141
G3 X140.906 Y110.429 I-.171 J4.206 E.14846
G1 X141.022 Y110.771 E.01111
; WIPE_START
M204 S10000
G1 X141.054 Y110.864 E-.03733
G1 X141.154 Y111.312 E-.17439
G1 X141.185 Y111.541 E-.08775
G1 X141.21 Y112 E-.17479
G1 X141.204 Y112.23 E-.08736
G1 X141.154 Y112.687 E-.17472
G1 X141.14 Y112.748 E-.02367
; WIPE_END
G1 E-.04 F1800
G1 X133.686 Y111.11 Z4.2 F36000
G1 X117.679 Y107.592 Z4.2
G1 Z3.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X117.698 Y107.586 E.00065
G3 X118.686 Y107.408 I1.303 J4.413 E.03336
M73 P69 R5
G3 X119.185 Y107.401 I.331 J5.734 E.01657
G3 X117.225 Y107.754 I-.184 J4.598 E.89244
G1 X117.623 Y107.613 E.01402
G1 X117.867 Y107.948 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.256 Y107.856 E.0123
G3 X118.713 Y107.8 I.744 J4.143 E.01414
G3 X119.171 Y107.793 I.303 J5.267 E.0141
G3 X117.808 Y107.962 I-.171 J4.206 E.77028
; WIPE_START
M204 S10000
G1 X118.256 Y107.856 E-.17493
G1 X118.713 Y107.8 E-.17473
G1 X119.171 Y107.793 E-.17427
G1 X119.402 Y107.809 E-.08787
G1 X119.788 Y107.868 E-.1482
; WIPE_END
G1 E-.04 F1800
G1 X118.376 Y115.368 Z4.2 F36000
G1 X116.754 Y123.984 Z4.2
G1 Z3.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X116.772 Y123.974 E.00068
G3 X118.686 Y123.408 I2.229 J4.026 E.06672
G3 X119.185 Y123.401 I.331 J5.734 E.01657
G3 X116.346 Y124.241 I-.184 J4.598 E.85908
G1 X116.704 Y124.016 E.014
G1 X117.061 Y124.265 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X117.166 Y124.211 E.00365
G3 X118.713 Y123.8 I1.834 J3.789 E.04947
G3 X119.171 Y123.793 I.303 J5.267 E.0141
G3 X116.962 Y124.317 I-.171 J4.206 E.74202
G1 X117.007 Y124.293 E.00158
; WIPE_START
M204 S10000
G1 X117.166 Y124.211 E-.0679
G1 X117.59 Y124.033 E-.17472
G1 X117.809 Y123.962 E-.08734
G1 X118.256 Y123.856 E-.17471
G1 X118.713 Y123.8 E-.17479
G1 X118.925 Y123.797 E-.08054
; WIPE_END
G1 E-.04 F1800
G1 X118.722 Y131.427 Z4.2 F36000
G1 X118.266 Y148.541 Z4.2
G1 Z3.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X118.247 Y148.538 E.00066
G3 X118.686 Y139.408 I.754 J-4.539 E.44393
G3 X119.185 Y139.401 I.331 J5.734 E.01657
G3 X118.686 Y148.59 I-.184 J4.598 E.48387
G1 X118.326 Y148.548 E.01202
G1 X118.375 Y148.16 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.314 Y148.152 E.0019
G3 X118.713 Y139.8 I.687 J-4.153 E.37629
G3 X119.171 Y139.793 I.303 J5.267 E.0141
G3 X118.713 Y148.199 I-.171 J4.206 E.40992
G1 X118.435 Y148.167 E.0086
; WIPE_START
M204 S10000
G1 X118.314 Y148.152 E-.04626
G1 X118.032 Y148.097 E-.10898
G1 X117.59 Y147.967 E-.17513
G1 X117.375 Y147.884 E-.08748
G1 X116.962 Y147.684 E-.17472
G1 X116.588 Y147.45 E-.16743
; WIPE_END
G1 E-.04 F1800
G1 X124.19 Y146.768 Z4.2 F36000
G1 X141.436 Y145.223 Z4.2
G1 Z3.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.432 Y145.242 E.00066
G3 X136.686 Y139.408 I-4.43 J-1.243 E.66709
G3 X137.185 Y139.401 I.332 J5.734 E.01657
G3 X141.541 Y144.751 I-.184 J4.598 E.2587
G1 X141.449 Y145.164 E.01404
G1 X141.031 Y145.205 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X140.905 Y145.571 E.01189
G3 X136.713 Y139.8 I-3.905 J-1.572 E.55116
G3 X137.171 Y139.793 I.302 J5.267 E.0141
G3 X141.053 Y145.136 I-.171 J4.206 E.23328
G1 X141.049 Y145.148 E.00039
; WIPE_START
M204 S10000
G1 X140.905 Y145.571 E-.16983
G1 X140.711 Y145.988 E-.17471
G1 X140.597 Y146.188 E-.08744
G1 X140.337 Y146.567 E-.17471
G1 X140.074 Y146.873 E-.15332
; WIPE_END
G1 E-.04 F1800
G1 X141.008 Y139.297 Z4.2 F36000
G1 X142.398 Y128.016 Z4.2
G1 Z3.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.398 Y147.992 E.66267
G3 X137.992 Y152.398 I-4.405 J.001 E.22956
G1 X118.008 Y152.398 E.66294
G3 X113.602 Y147.992 I-.004 J-4.401 E.22961
G1 X113.602 Y108.008 E1.32637
G3 X118.008 Y103.602 I4.401 J-.004 E.22961
G1 X138.15 Y103.606 E.66818
G3 X142.398 Y108.008 I-.159 J4.404 E.22426
G1 X142.398 Y127.956 E.66171
G1 X142.79 Y128.016 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X142.79 Y147.997 E.61397
G3 X137.997 Y152.79 I-4.797 J-.004 E.23129
G1 X118.003 Y152.79 E.61436
G3 X113.21 Y147.997 I0 J-4.793 E.23134
G1 X113.21 Y108.003 E1.2289
G3 X118.003 Y103.21 I4.793 J0 E.23134
G1 X138.167 Y103.214 E.61959
G3 X142.79 Y108.003 I-.177 J4.797 E.226
G1 X142.79 Y127.956 E.61309
M204 S10000
G1 X141.985 Y127.447 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y127.995 E.01784
G1 X141.985 Y128.541 E.01781
; LINE_WIDTH: 0.479226
G1 F14439.407
G1 X141.967 Y128.815 E.00975
; LINE_WIDTH: 0.520588
G1 F13189.094
G1 X141.921 Y129.297 E.01886
G1 X141.985 Y127.447 F36000
; LINE_WIDTH: 0.481345
G1 F14369.639
G1 X141.965 Y127.165 E.01009
; LINE_WIDTH: 0.522698
G1 F13131.071
G1 X141.918 Y126.703 E.01817
G1 X142.05 Y125.038 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.05 Y126.34 E.04318
G1 X141.725 Y126.373 E.01084
G2 X140.837 Y124.88 I-11.154 J5.62 E.05764
; WIPE_START
G1 X141.23 Y125.427 E-.25595
G1 X141.725 Y126.373 E-.4054
G1 X141.983 Y126.346 E-.09864
; WIPE_END
G1 E-.04 F1800
G1 X140.839 Y131.121 Z4.2 F36000
G1 Z3.8
G1 E.8 F1800
G1 F15476.087
G2 X141.64 Y129.712 I-6.611 J-4.689 E.05384
G1 X141.724 Y129.628 E.00392
G1 X142.05 Y129.66 E.01086
G1 X142.05 Y130.96 E.04315
; WIPE_START
G1 X142.05 Y129.66 E-.49431
G1 X141.724 Y129.628 E-.12445
G1 X141.64 Y129.712 E-.04492
G1 X141.531 Y129.941 E-.09632
; WIPE_END
G1 E-.04 F1800
G1 X134.157 Y131.909 Z4.2 F36000
G1 X134.02 Y131.946 Z4.2
G1 Z3.8
G1 E.8 F1800
G1 F15476.087
G3 X132.905 Y130.771 I4.951 J-5.816 E.05383
G1 X122.818 Y140.858 E.47318
G3 X123.34 Y146.368 I-3.822 J3.142 E.19483
G1 X129.022 Y152.05 E.26655
G1 X126.978 Y152.05 E.06779
G1 X132.656 Y146.372 E.26637
G3 X133.183 Y140.859 I4.359 J-2.365 E.19491
G1 X123.095 Y130.77 E.47326
G2 X123.095 Y125.23 I-4.095 J-2.77 E.19511
G1 X133.182 Y115.142 E.47323
G3 X132.658 Y109.63 I3.83 J-3.145 E.19488
G1 X126.98 Y103.952 E.26637
G1 X129.02 Y103.952 E.06767
G1 X123.34 Y109.632 E.26645
G3 X122.82 Y115.144 I-4.352 J2.37 E.19486
G1 X132.905 Y125.229 E.47309
G3 X134.02 Y124.054 I6.101 J4.676 E.05383
G1 X139.369 Y116.341 F36000
G1 F15476.087
G1 X142.05 Y119.022 E.12578
G1 X142.05 Y121.626 E.0864
G1 X139.774 Y123.902 E.10674
G2 X138.714 Y123.363 I-4.213 J6.972 E.03948
G1 X119.302 Y103.951 E.91066
G1 X121.345 Y103.951 E.06776
G1 X118.176 Y107.121 E.14869
G2 X115.856 Y108.181 I.814 J4.847 E.08556
G1 X114.229 Y106.553 E.07633
G2 X113.95 Y108.146 I3.847 J1.495 E.05398
G1 X114.083 Y110.706 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533091
G1 F12852.667
G1 X114.045 Y111.047 E.01371
; LINE_WIDTH: 0.499711
G1 F13791.871
G1 X114.023 Y111.322 E.01024
; LINE_WIDTH: 0.448216
G1 F15000
G1 X114.001 Y112.131 E.02674
G1 X114.024 Y112.69 E.01847
; LINE_WIDTH: 0.50178
G1 F13729.689
G1 X114.047 Y112.966 E.01035
; LINE_WIDTH: 0.533492
G1 F12842.162
G1 X114.082 Y113.294 E.01319
G1 X113.953 Y125.034 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X113.953 Y126.342 E.04338
G1 X114.271 Y126.377 E.01064
G3 X115.158 Y124.889 I16.817 J9.013 E.05744
G1 X114.082 Y126.706 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533113
G1 F12852.092
G1 X114.045 Y127.047 E.01371
; LINE_WIDTH: 0.499723
G1 F13791.51
G1 X114.023 Y127.322 E.01025
; LINE_WIDTH: 0.448215
G1 F15000
G1 X114.001 Y128.131 E.02674
G1 X114.024 Y128.69 E.01847
; LINE_WIDTH: 0.50178
G1 F13729.689
G1 X114.047 Y128.966 E.01035
; LINE_WIDTH: 0.533492
G1 F12842.162
G1 X114.082 Y129.294 E.01319
G1 X115.158 Y131.111 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G3 X114.271 Y129.623 I16.054 J-10.574 E.05746
G1 X113.953 Y129.658 E.01062
G1 X113.953 Y130.966 E.04339
G1 X116.632 Y139.66 F36000
G1 F15476.087
G1 X113.954 Y136.982 E.12564
G1 X113.954 Y134.37 E.08663
G1 X116.227 Y132.097 E.10666
G2 X117.295 Y132.646 I3.138 J-4.783 E.0399
G1 X136.698 Y152.05 E.91025
G1 X134.654 Y152.05 E.06779
G1 X137.826 Y148.878 E.14881
G2 X140.142 Y147.818 I-.982 J-5.204 E.08531
G1 X141.771 Y149.447 E.07642
G2 X142.05 Y147.854 I-3.847 J-1.495 E.05398
G1 X141.921 Y145.297 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.520587
G1 F13189.117
G1 X141.967 Y144.815 E.01886
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.985 Y144.541 E.00975
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y143.995 E.01781
G1 X141.985 Y143.447 E.01784
; LINE_WIDTH: 0.481346
G1 F14369.6
G1 X141.965 Y143.165 E.01009
; LINE_WIDTH: 0.5227
G1 F13131.015
G1 X141.918 Y142.703 E.01817
G1 X142.05 Y140.421 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.05 Y142.05 E.05401
G2 X140.566 Y140.566 I-54.283 J52.799 E.06963
G1 X113.951 Y113.951 E1.24854
G1 X113.951 Y115.579 E.05401
G1 X114.082 Y142.706 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533091
G1 F12852.665
G1 X114.045 Y143.047 E.01371
; LINE_WIDTH: 0.499711
G1 F13791.871
G1 X114.023 Y143.322 E.01024
; LINE_WIDTH: 0.448216
G1 F15000
G1 X114.001 Y144.131 E.02674
G1 X114.024 Y144.69 E.01847
; LINE_WIDTH: 0.50178
G1 F13729.689
G1 X114.047 Y144.966 E.01035
; LINE_WIDTH: 0.533492
G1 F12842.162
G1 X114.082 Y145.294 E.01319
G1 X113.955 Y147.855 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G2 X114.227 Y149.449 I3.832 J.166 E.05403
G1 X115.858 Y147.818 E.0765
G2 X118.176 Y148.88 I3.32 J-4.185 E.08541
G1 X121.346 Y152.05 E.1487
G1 X119.302 Y152.05 E.06779
G1 X138.709 Y132.643 E.91042
G2 X139.771 Y132.095 I-2.885 J-6.887 E.03967
G1 X142.05 Y134.374 E.10692
G1 X142.05 Y136.978 E.08639
G1 X139.369 Y139.659 E.12578
; WIPE_START
G1 X140.783 Y138.245 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.209 Y130.625 Z4.2 F36000
G1 X142.05 Y115.579 Z4.2
G1 Z3.8
G1 E.8 F1800
G1 F15476.087
G1 X142.05 Y113.95 E.05401
G1 X115.527 Y140.472 E1.24422
G3 X113.955 Y142.045 I-38.848 J-37.244 E.07377
G1 X113.954 Y140.417 E.05401
; WIPE_START
G1 X113.955 Y142.045 E-.61876
G1 X114.217 Y141.782 E-.14124
; WIPE_END
G1 E-.04 F1800
G1 X119.539 Y136.311 Z4.2 F36000
G1 X141.921 Y113.297 Z4.2
G1 Z3.8
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.520589
G1 F13189.064
G1 X141.967 Y112.815 E.01886
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.985 Y112.541 E.00975
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y111.995 E.01781
G1 X141.985 Y111.447 E.01784
; LINE_WIDTH: 0.481345
G1 F14369.617
G1 X141.965 Y111.165 E.01009
; LINE_WIDTH: 0.5227
G1 F13131.015
G1 X141.918 Y110.703 E.01817
G1 X142.05 Y108.142 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G2 X141.777 Y106.547 I-4.329 J-.081 E.05399
G1 X140.145 Y108.179 E.07656
G2 X137.826 Y107.122 I-3.328 J4.23 E.08534
G1 X134.657 Y103.953 E.14866
G1 X136.694 Y103.954 E.06757
G1 X117.285 Y123.363 E.91052
G2 X116.227 Y123.903 I1.841 J4.909 E.03949
G1 X113.952 Y121.628 E.10674
G1 X113.952 Y119.02 E.0865
G1 X116.628 Y116.344 E.12555
; CHANGE_LAYER
; Z_HEIGHT: 4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X115.214 Y117.758 E-.76
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L20
M991 S0 P19 ;notify layer change


G17
G3 Z4.2 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X141.425 Y129.26
G1 Z4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F15476.087
G1 X141.269 Y129.717 E.01601
G3 X136.686 Y123.408 I-4.269 J-1.718 E.65042
G3 X137.186 Y123.401 I.329 J5.561 E.01658
G3 X141.442 Y129.203 I-.185 J4.598 E.27404
G1 X141.057 Y129.12 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.053 Y129.136 E.0005
G3 X136.713 Y123.8 I-4.053 J-1.137 E.56529
G3 X137.171 Y123.793 I.3 J5.108 E.0141
G3 X141.153 Y128.687 I-.171 J4.206 E.21913
G1 X141.07 Y129.062 E.01179
; WIPE_START
M204 S10000
G1 X141.053 Y129.136 E-.02899
G1 X140.906 Y129.571 E-.17464
G1 X140.814 Y129.782 E-.08741
G1 X140.598 Y130.187 E-.17435
G1 X140.337 Y130.567 E-.17511
G1 X140.132 Y130.805 E-.11951
; WIPE_END
G1 E-.04 F1800
G1 X140.628 Y123.189 Z4.4 F36000
G1 X141.436 Y110.777 Z4.4
G1 Z4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.54 Y111.246 E.01594
G3 X136.686 Y107.408 I-4.539 J.753 E.73392
G3 X137.186 Y107.401 I.329 J5.562 E.01658
G3 X141.421 Y110.719 I-.185 J4.598 E.19061
G1 X141.038 Y110.817 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.054 Y110.864 E.00151
G3 X136.713 Y107.8 I-4.053 J1.135 E.63597
G3 X137.171 Y107.793 I.3 J5.108 E.0141
G3 X140.906 Y110.429 I-.171 J4.206 E.14846
G1 X141.019 Y110.761 E.01077
; WIPE_START
M204 S10000
G1 X141.054 Y110.864 E-.04147
G1 X141.154 Y111.312 E-.17445
G1 X141.185 Y111.541 E-.08768
G1 X141.21 Y112 E-.17479
G1 X141.204 Y112.23 E-.08736
G1 X141.154 Y112.687 E-.17473
G1 X141.143 Y112.737 E-.01953
; WIPE_END
G1 E-.04 F1800
G1 X133.687 Y111.102 Z4.4 F36000
G1 X117.679 Y107.592 Z4.4
G1 Z4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X117.698 Y107.586 E.00065
G3 X118.686 Y107.408 I1.303 J4.413 E.03336
G3 X119.186 Y107.401 I.329 J5.562 E.01658
G3 X117.225 Y107.754 I-.185 J4.598 E.89243
G1 X117.623 Y107.613 E.01402
G1 X117.858 Y107.95 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.256 Y107.856 E.01258
G3 X118.713 Y107.8 I.744 J4.143 E.01414
G3 X119.171 Y107.793 I.3 J5.108 E.0141
G3 X117.799 Y107.965 I-.171 J4.206 E.76999
; WIPE_START
M204 S10000
G1 X118.256 Y107.856 E-.1784
G1 X118.713 Y107.8 E-.17479
G1 X119.171 Y107.793 E-.17434
G1 X119.402 Y107.809 E-.08781
G1 X119.778 Y107.866 E-.14466
; WIPE_END
G1 E-.04 F1800
G1 X118.462 Y115.384 Z4.4 F36000
G1 X116.976 Y123.868 Z4.4
G1 Z4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X116.992 Y123.859 E.00062
G3 X118.686 Y123.408 I2.008 J4.14 E.05848
G3 X119.186 Y123.401 I.329 J5.561 E.01658
G3 X116.555 Y124.101 I-.185 J4.598 E.8674
G1 X116.924 Y123.897 E.01397
G1 X117.085 Y124.255 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X117.165 Y124.211 E.0028
G3 X118.713 Y123.8 I1.835 J3.788 E.04951
G3 X119.171 Y123.793 I.3 J5.108 E.0141
G3 X116.764 Y124.433 I-.171 J4.206 E.73495
G1 X117.033 Y124.284 E.00946
; WIPE_START
M204 S10000
G1 X117.165 Y124.211 E-.05742
G1 X117.376 Y124.116 E-.08776
G1 X117.809 Y123.962 E-.17472
G1 X118.256 Y123.856 E-.17471
G1 X118.713 Y123.8 E-.17478
G1 X118.951 Y123.796 E-.09061
; WIPE_END
G1 E-.04 F1800
G1 X118.737 Y131.426 Z4.4 F36000
G1 X118.257 Y148.54 Z4.4
G1 Z4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X118.238 Y148.537 E.00066
G3 X118.686 Y139.408 I.763 J-4.538 E.44363
M73 P70 R5
G3 X119.186 Y139.401 I.329 J5.56 E.01658
G3 X118.686 Y148.59 I-.185 J4.598 E.48385
G1 X118.317 Y148.547 E.01233
G1 X118.37 Y148.159 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.305 Y148.151 E.00202
G3 X118.713 Y139.8 I.695 J-4.151 E.37602
G3 X119.171 Y139.793 I.3 J5.106 E.0141
G3 X118.713 Y148.199 I-.171 J4.206 E.40992
G1 X118.43 Y148.166 E.00876
; WIPE_START
M204 S10000
G1 X118.305 Y148.151 E-.04777
G1 X118.032 Y148.097 E-.10567
G1 X117.59 Y147.967 E-.17506
G1 X117.375 Y147.884 E-.08747
G1 X116.963 Y147.684 E-.17433
G1 X116.584 Y147.447 E-.1697
; WIPE_END
G1 E-.04 F1800
G1 X124.186 Y146.767 Z4.4 F36000
G1 X141.436 Y145.223 Z4.4
G1 Z4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.431 Y145.242 E.00066
G3 X136.686 Y139.408 I-4.43 J-1.243 E.66709
G3 X137.186 Y139.401 I.329 J5.56 E.01658
G3 X141.541 Y144.751 I-.185 J4.598 E.25869
G1 X141.449 Y145.164 E.01404
G1 X141.031 Y145.202 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X140.905 Y145.571 E.01198
G3 X136.713 Y139.8 I-3.905 J-1.572 E.55116
G3 X137.171 Y139.793 I.3 J5.106 E.0141
G3 X141.053 Y145.136 I-.171 J4.206 E.23327
G1 X141.05 Y145.145 E.0003
; WIPE_START
M204 S10000
G1 X140.905 Y145.571 E-.17093
G1 X140.814 Y145.782 E-.0874
G1 X140.598 Y146.187 E-.17435
G1 X140.337 Y146.567 E-.17511
G1 X140.076 Y146.87 E-.1522
; WIPE_END
G1 E-.04 F1800
G1 X141.009 Y139.295 Z4.4 F36000
G1 X142.398 Y128.016 Z4.4
G1 Z4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.398 Y147.992 E.66264
G3 X137.992 Y152.398 I-4.404 J.001 E.22957
G1 X118.008 Y152.398 E.66294
G3 X113.602 Y147.992 I-.001 J-4.404 E.22957
G1 X113.602 Y108.008 E1.32638
G3 X118.008 Y103.602 I4.401 J-.004 E.22961
G1 X138.159 Y103.606 E.66848
G3 X142.398 Y108.008 I-.169 J4.404 E.22396
G1 X142.398 Y127.956 E.66174
G1 X142.79 Y128.016 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X142.79 Y147.997 E.61395
G3 X137.997 Y152.79 I-4.796 J-.003 E.2313
G1 X118.003 Y152.79 E.61436
G3 X113.21 Y147.997 I.003 J-4.796 E.2313
G1 X113.21 Y108.003 E1.2289
G3 X118.003 Y103.21 I4.793 J0 E.23134
G1 X138.177 Y103.214 E.61988
G3 X142.79 Y108.003 I-.187 J4.797 E.2257
G1 X142.79 Y127.956 E.61311
M204 S10000
G1 X141.985 Y127.447 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y127.995 E.01784
G1 X141.985 Y128.541 E.01781
; LINE_WIDTH: 0.479225
G1 F14439.45
G1 X141.967 Y128.815 E.00975
; LINE_WIDTH: 0.520589
G1 F13189.07
G1 X141.921 Y129.297 E.01885
G1 X141.985 Y127.447 F36000
; LINE_WIDTH: 0.481293
G1 F14371.319
G1 X141.965 Y127.166 E.01006
; LINE_WIDTH: 0.522526
G1 F13135.782
G1 X141.919 Y126.703 E.0182
; WIPE_START
G1 X141.965 Y127.166 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X134.354 Y126.596 Z4.4 F36000
G1 X131.921 Y126.414 Z4.4
G1 Z4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G3 X132.632 Y124.956 I5.887 J1.969 E.05395
G1 X123.086 Y115.41 E.44784
G2 X123.619 Y109.354 I-4.092 J-3.412 E.21461
G1 X128.643 Y104.33 E.23569
G1 X127.357 Y104.329 E.04264
G1 X132.382 Y109.355 E.23575
G2 X132.915 Y115.409 I4.592 J2.647 E.21472
G1 X123.366 Y124.958 E.44795
G3 X123.366 Y131.042 I-4.366 J3.042 E.21482
G1 X132.915 Y140.591 E.44795
G2 X132.378 Y146.65 I4.241 J3.43 E.21407
G1 X127.355 Y151.673 E.2356
G1 X128.645 Y151.673 E.04277
G1 X123.619 Y146.646 E.23578
G1 X123.723 Y146.451 E.00734
G2 X123.086 Y140.59 I-4.881 J-2.434 E.20661
G1 X132.632 Y131.044 E.44784
G2 X133.752 Y132.215 I5.996 J-4.614 E.05388
G1 X141.919 Y142.703 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.522516
G1 F13136.056
G1 X141.965 Y143.166 E.01819
; LINE_WIDTH: 0.481293
G1 F14371.348
G1 X141.985 Y143.447 E.01006
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y143.995 E.01784
G1 X141.985 Y144.541 E.01781
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.967 Y144.815 E.00975
; LINE_WIDTH: 0.520582
G1 F13189.248
G1 X141.921 Y145.297 E.01885
G1 X140.643 Y150.535 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G2 X141.48 Y149.156 I-2.795 J-2.642 E.05392
G1 X140.414 Y148.09 E.05001
G3 X137.397 Y149.307 I-3.507 J-4.348 E.10953
G1 X135.031 Y151.673 E.11096
G1 X136.321 Y151.673 E.04277
G1 X117.842 Y133.194 E.86687
G3 X115.954 Y132.37 I1.106 J-5.111 E.06878
G1 X114.331 Y133.993 E.07614
G1 X114.331 Y137.359 E.11165
G1 X116.355 Y139.383 E.09492
G3 X116.892 Y139.108 I1.926 J3.108 E.02003
G1 X139.159 Y116.87 E1.0439
G2 X139.648 Y116.62 I-1.28 J-3.115 E.01826
G1 X141.673 Y118.645 E.09496
G1 X141.673 Y122.003 E.11142
G1 X140.043 Y123.633 E.07646
G2 X138.158 Y122.806 I-3.06 J4.41 E.0687
G1 X119.68 Y104.328 E.86685
G1 X120.968 Y104.328 E.04274
G1 X118.609 Y106.687 E.11066
G2 X115.589 Y107.913 I.416 J5.357 E.10985
G1 X114.52 Y106.844 E.05018
G3 X115.355 Y105.462 I3.662 J1.271 E.05394
G1 X114.083 Y110.706 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.53309
G1 F12852.681
G1 X114.045 Y111.048 E.01371
; LINE_WIDTH: 0.499713
G1 F13791.823
G1 X114.023 Y111.322 E.01024
; LINE_WIDTH: 0.448471
G1 F15000
G1 X114.001 Y112.135 E.02689
G1 X114.024 Y112.69 E.01836
; LINE_WIDTH: 0.501771
G1 F13729.96
G1 X114.046 Y112.966 E.01033
; LINE_WIDTH: 0.533472
G1 F12842.672
G1 X114.083 Y113.294 E.01319
G1 X114.082 Y126.706 F36000
; LINE_WIDTH: 0.533095
G1 F12852.565
G1 X114.045 Y127.048 E.01371
; LINE_WIDTH: 0.499712
G1 F13791.85
G1 X114.023 Y127.322 E.01024
; LINE_WIDTH: 0.448471
G1 F15000
G1 X114.001 Y128.135 E.02689
G1 X114.024 Y128.69 E.01836
; LINE_WIDTH: 0.501772
G1 F13729.937
G1 X114.046 Y128.966 E.01033
; LINE_WIDTH: 0.533475
G1 F12842.616
G1 X114.083 Y129.294 E.01319
G1 X114.083 Y142.706 F36000
; LINE_WIDTH: 0.533091
G1 F12852.68
G1 X114.045 Y143.048 E.01371
; LINE_WIDTH: 0.499713
G1 F13791.823
G1 X114.023 Y143.322 E.01024
; LINE_WIDTH: 0.448221
G1 F15000
G1 X114.001 Y144.131 E.02674
G1 X114.024 Y144.69 E.01848
; LINE_WIDTH: 0.501779
G1 F13729.707
G1 X114.047 Y144.966 E.01034
; LINE_WIDTH: 0.533478
G1 F12842.53
G1 X114.082 Y145.294 E.01319
G1 X115.357 Y150.535 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G3 X114.52 Y149.156 I2.501 J-2.463 E.05398
G1 X115.589 Y148.086 E.05019
G2 X118.602 Y149.306 I3.508 J-4.333 E.10941
G1 X120.969 Y151.673 E.11101
G1 X119.679 Y151.673 E.04277
G1 X138.158 Y133.194 E.86687
G2 X140.043 Y132.367 I-1.174 J-5.235 E.0687
G1 X141.673 Y133.997 E.07646
G1 X141.673 Y137.355 E.11142
G1 X139.648 Y139.38 E.09496
G2 X139.112 Y139.112 I-1.49 J2.315 E.01993
G1 X116.89 Y116.89 E1.04246
G3 X116.352 Y116.62 I.963 J-2.589 E.02001
G1 X114.329 Y118.643 E.09491
G1 X114.329 Y122.005 E.11152
G1 X115.958 Y123.634 E.07642
G3 X117.842 Y122.806 I3.172 J4.66 E.06864
G1 X136.317 Y104.331 E.86671
G1 X135.035 Y104.331 E.04254
G1 X137.397 Y106.693 E.11081
G3 X140.414 Y107.91 I-.416 J5.38 E.10964
G1 X141.481 Y106.844 E.05003
G2 X140.647 Y105.461 I-3.369 J1.088 E.05401
G1 X141.919 Y110.703 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.522526
G1 F13135.782
G1 X141.965 Y111.166 E.0182
; LINE_WIDTH: 0.481294
G1 F14371.303
G1 X141.985 Y111.447 E.01006
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y111.995 E.01784
G1 X141.985 Y112.541 E.01781
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.967 Y112.815 E.00975
; LINE_WIDTH: 0.520582
G1 F13189.247
G1 X141.921 Y113.297 E.01885
G1 X142.022 Y113.727 F36000
; Slow Down Start
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.38326
G1 F3000;_EXTRUDE_SET_SPEED
G1 X142.035 Y113.817 E.00253
G1 X142.035 Y126.183 E.34294
G1 X142.022 Y126.273 E.00254
G1 X141.927 Y126.319 E.00292
G1 X141.684 Y126.333 E.00674
G2 X140.168 Y124.179 I-4.93 J1.858 E.07386
G1 X139.514 Y123.719 E.02218
G2 X137.734 Y123.095 I-2.61 J4.594 E.05258
G2 X135.587 Y123.241 I-.753 J4.813 E.06018
G1 X134.831 Y123.542 E.02258
G2 X133.903 Y124.121 I1.826 J3.961 E.03042
G1 X133.32 Y124.668 E.02215
G2 X132.037 Y127.887 I3.747 J3.358 E.09811
G1 X132.088 Y128.684 E.02215
G2 X132.572 Y130.243 I5.245 J-.772 E.04546
G1 X133.005 Y130.946 E.02291
G2 X134.604 Y132.348 I3.975 J-2.92 E.05943
G1 X135.356 Y132.677 E.02278
G1 X136.101 Y132.876 E.02138
G2 X139.017 Y132.529 I.897 J-4.89 E.08265
G2 X141.299 Y130.475 I-2.082 J-4.608 E.08653
G1 X141.682 Y129.669 E.02475
G1 X141.791 Y129.66 E.00303
G1 X142.022 Y129.727 E.00667
G1 X142.035 Y129.817 E.00253
G1 X142.035 Y142.183 E.34294
G1 X142.022 Y142.273 E.00254
G1 X141.927 Y142.319 E.00292
G1 X141.684 Y142.333 E.00674
G2 X139.032 Y139.47 I-4.817 J1.802 E.11102
G1 X138.263 Y139.206 E.02256
G2 X135.587 Y139.241 I-1.275 J4.891 E.07512
G1 X134.829 Y139.543 E.02263
G2 X133.913 Y140.112 I1.846 J3.994 E.02999
G1 X133.325 Y140.673 E.02254
G1 X132.972 Y141.098 E.01534
G2 X132.044 Y144.145 I4.123 J2.919 E.08984
G2 X132.353 Y145.746 I5.201 J-.173 E.04543
G1 X132.695 Y146.472 E.02223
G2 X134.144 Y148.061 I4.327 J-2.49 E.06011
G1 X134.876 Y148.481 E.02342
G2 X137.212 Y148.96 I2.173 J-4.661 E.06673
G2 X140.67 Y147.337 I-.256 J-5.039 E.10864
G1 X141.01 Y146.919 E.01495
G1 X141.402 Y146.282 E.02074
G1 X141.682 Y145.669 E.01869
G1 X141.791 Y145.66 E.00303
G1 X142.022 Y145.727 E.00667
G1 X142.035 Y145.817 E.00253
G1 X142.035 Y147.98 E.05998
G1 X142.005 Y148.397 E.01159
G1 X141.865 Y149.14 E.02097
G3 X138.742 Y151.964 I-3.859 J-1.129 E.12289
G1 X137.98 Y152.035 E.02122
G1 X118.02 Y152.035 E.55357
G1 X117.603 Y152.005 E.01159
G1 X116.859 Y151.869 E.02099
G3 X113.97 Y148.178 I1.163 J-3.886 E.13858
G1 X113.978 Y145.739 E.06766
G1 X114.078 Y145.686 E.00312
G1 X114.321 Y145.675 E.00674
G2 X114.988 Y146.925 I6.218 J-2.514 E.03939
G2 X116.144 Y148.061 I4.433 J-3.356 E.04509
G1 X116.876 Y148.481 E.02342
G2 X119.212 Y148.96 I2.173 J-4.661 E.06673
G2 X122.588 Y147.432 I-.264 J-5.077 E.10519
G2 X123.958 Y144.262 I-3.749 J-3.502 E.09767
G1 X123.927 Y143.45 E.02255
G2 X122.179 Y140.186 I-4.976 J.566 E.10517
G1 X121.51 Y139.725 E.02254
G1 X121.032 Y139.47 E.01501
G1 X120.263 Y139.206 E.02256
G2 X117.587 Y139.241 I-1.275 J4.891 E.07512
G1 X116.829 Y139.543 E.02263
G2 X115.913 Y140.112 I1.846 J3.994 E.02999
G1 X115.325 Y140.673 E.02254
G1 X114.971 Y141.099 E.01536
G2 X114.314 Y142.328 I5.573 J3.771 E.03873
G1 X114.201 Y142.336 E.00315
G1 X113.978 Y142.262 E.0065
G1 X113.969 Y142.186 E.00212
G1 X113.977 Y129.735 E.34532
G1 X114.075 Y129.684 E.00305
G1 X114.321 Y129.672 E.00683
G1 X114.572 Y130.243 E.01731
G1 X115.005 Y130.946 E.02291
G2 X116.604 Y132.348 I3.975 J-2.921 E.05943
G1 X117.356 Y132.677 E.02278
G1 X118.101 Y132.876 E.02138
G2 X121.016 Y132.529 I.897 J-4.89 E.08264
G1 X121.541 Y132.264 E.01631
G1 X122.189 Y131.799 E.02212
G2 X123.958 Y128.262 I-3.277 J-3.85 E.11268
G1 X123.927 Y127.45 E.02255
G2 X122.179 Y124.186 I-4.976 J.566 E.10517
G1 X121.51 Y123.724 E.02255
G2 X120.511 Y123.272 I-2.284 J3.71 E.03049
G1 X119.734 Y123.095 E.02209
G2 X117.587 Y123.241 I-.753 J4.813 E.06018
G1 X116.831 Y123.542 E.02258
G2 X115.903 Y124.12 I1.827 J3.963 E.0304
G1 X115.32 Y124.668 E.02218
G1 X114.983 Y125.098 E.01516
G1 X114.557 Y125.784 E.0224
G1 X114.311 Y126.331 E.01663
G1 X114.2 Y126.339 E.00309
G1 X113.977 Y126.266 E.00651
G1 X113.976 Y113.731 E.34765
G1 X114.072 Y113.682 E.00298
G1 X114.319 Y113.668 E.00685
G1 X114.7 Y114.467 E.02455
G2 X116.604 Y116.348 I4.377 J-2.527 E.07512
G1 X117.346 Y116.674 E.02247
G1 X117.873 Y116.826 E.0152
G1 X118.67 Y116.954 E.0224
G2 X121.541 Y116.264 I.274 J-5.178 E.08303
G1 X122.189 Y115.799 E.02212
G2 X123.899 Y112.801 I-3.304 J-3.872 E.09765
G1 X123.958 Y112.262 E.01504
G1 X123.927 Y111.45 E.02255
G2 X122.168 Y108.178 I-4.97 J.564 E.10555
G1 X121.511 Y107.724 E.02214
G2 X119.192 Y107.039 I-2.576 J4.46 E.06771
G2 X117.587 Y107.241 I-.122 J5.529 E.04501
G1 X116.831 Y107.542 E.02258
G2 X115.903 Y108.121 I1.826 J3.96 E.03041
G1 X115.32 Y108.668 E.02216
G1 X114.971 Y109.099 E.01537
G2 X114.309 Y110.335 I5.731 J3.866 E.03896
G1 X114.2 Y110.341 E.00302
G1 X113.976 Y110.27 E.00652
G1 X113.965 Y110.186 E.00235
M73 P71 R5
G1 X113.965 Y108.02 E.06007
G1 X113.995 Y107.603 E.01159
G1 X114.135 Y106.86 E.02097
G3 X117.258 Y104.036 I3.859 J1.129 E.12289
G1 X118.02 Y103.965 E.02122
G1 X138.143 Y103.969 E.55809
G1 X138.396 Y103.991 E.00704
G1 X139.148 Y104.142 E.02127
G1 X139.857 Y104.429 E.02122
G1 X140.499 Y104.845 E.02122
G1 X141.049 Y105.373 E.02113
G1 X141.396 Y105.832 E.01597
G1 X141.742 Y106.517 E.02128
G1 X141.955 Y107.253 E.02123
G1 X142.035 Y108.016 E.0213
G1 X142.035 Y110.183 E.06009
G1 X142.022 Y110.273 E.00254
G1 X141.927 Y110.319 E.00292
G1 X141.684 Y110.333 E.00674
G2 X138.509 Y107.271 I-4.772 J1.771 E.12653
G1 X137.734 Y107.095 E.02205
G2 X135.587 Y107.241 I-.753 J4.814 E.06018
G1 X134.831 Y107.542 E.02258
G2 X133.903 Y108.121 I1.825 J3.96 E.03042
G1 X133.32 Y108.668 E.02215
G2 X132.08 Y111.335 I4.042 J3.502 E.08266
G1 X132.044 Y112.147 E.02254
G2 X132.348 Y113.735 I5.24 J-.18 E.04499
G1 X132.7 Y114.467 E.02254
G2 X134.604 Y116.348 I4.377 J-2.527 E.07512
G1 X135.346 Y116.674 E.02247
G1 X135.873 Y116.826 E.0152
G1 X136.67 Y116.954 E.0224
G2 X141.396 Y114.294 I.304 J-4.988 E.15896
G1 X141.682 Y113.669 E.01908
G3 X141.965 Y113.71 I.085 J.399 E.00809
; Slow Down End
; CHANGE_LAYER
; Z_HEIGHT: 4.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F3000
G1 X141.791 Y113.66 E-.06856
G1 X141.682 Y113.669 E-.04155
G1 X141.396 Y114.294 E-.26141
G1 X141.01 Y114.919 E-.27885
G1 X140.828 Y115.142 E-.10964
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L21
M991 S0 P20 ;notify layer change


G17
G3 Z4.4 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X141.363 Y129.462
G1 Z4.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.357 Y129.482 E.00068
G3 X136.686 Y123.408 I-4.356 J-1.483 E.65876
G3 X137.186 Y123.401 I.326 J5.383 E.0166
G3 X141.493 Y128.998 I-.185 J4.598 E.267
G1 X141.379 Y129.404 E.01401
G1 X141.041 Y129.158 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X140.985 Y129.355 E.00631
G3 X136.713 Y123.8 I-3.985 J-1.356 E.55823
G3 X137.172 Y123.793 I.298 J4.937 E.01411
G3 X141.109 Y128.913 I-.171 J4.206 E.22619
G1 X141.057 Y129.1 E.00598
; WIPE_START
M204 S10000
G1 X140.985 Y129.355 E-.10079
G1 X140.906 Y129.571 E-.08737
G1 X140.691 Y130.023 E-.18995
G1 X140.472 Y130.381 E-.15948
G1 X140.192 Y130.745 E-.17468
G1 X140.108 Y130.838 E-.04772
; WIPE_END
G1 E-.04 F1800
G1 X140.76 Y138.443 Z4.6 F36000
G1 X141.363 Y145.462 Z4.6
G1 Z4.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.357 Y145.482 E.00068
G3 X136.686 Y139.408 I-4.356 J-1.483 E.65876
G3 X137.186 Y139.401 I.326 J5.393 E.0166
G3 X141.493 Y144.998 I-.185 J4.598 E.267
G1 X141.379 Y145.404 E.01401
G1 X141.03 Y145.199 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X140.985 Y145.355 E.00501
G3 X136.713 Y139.8 I-3.985 J-1.356 E.55823
G3 X137.172 Y139.793 I.298 J4.946 E.01411
G3 X141.109 Y144.913 I-.171 J4.206 E.22619
G1 X141.046 Y145.141 E.00728
; WIPE_START
M204 S10000
G1 X140.985 Y145.355 E-.08473
G1 X140.906 Y145.571 E-.08737
G1 X140.814 Y145.782 E-.08735
G1 X140.597 Y146.188 E-.17481
G1 X140.337 Y146.567 E-.17468
G1 X140.078 Y146.868 E-.15105
; WIPE_END
G1 E-.04 F1800
G1 X132.469 Y147.467 Z4.6 F36000
G1 X118.455 Y148.569 Z4.6
G1 Z4.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X118.436 Y148.566 E.00066
G3 X118.686 Y139.408 I.565 J-4.567 E.45028
G3 X119.186 Y139.401 I.326 J5.393 E.0166
G3 X118.937 Y148.6 I-.185 J4.598 E.47549
G1 X118.515 Y148.573 E.01402
G1 X118.366 Y148.157 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.032 Y148.096 E.01042
G3 X118.713 Y139.8 I.968 J-4.096 E.36748
G3 X119.172 Y139.793 I.298 J4.946 E.01411
G3 X118.484 Y148.177 I-.171 J4.206 E.41698
G1 X118.425 Y148.167 E.00183
; WIPE_START
M204 S10000
G1 X118.032 Y148.096 E-.15167
G1 X117.59 Y147.967 E-.17498
G1 X117.375 Y147.884 E-.08748
G1 X116.962 Y147.684 E-.17471
G1 X116.58 Y147.444 E-.17116
; WIPE_END
G1 E-.04 F1800
G1 X116.709 Y139.813 Z4.6 F36000
G1 X116.977 Y123.867 Z4.6
G1 Z4.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X116.995 Y123.858 E.00068
G3 X118.686 Y123.408 I2.006 J4.141 E.05838
G3 X119.186 Y123.401 I.326 J5.383 E.0166
G3 X116.556 Y124.101 I-.185 J4.598 E.86739
G1 X116.925 Y123.896 E.014
G1 X117.107 Y124.243 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X117.166 Y124.211 E.00206
G3 X118.713 Y123.8 I1.834 J3.789 E.04948
G3 X119.172 Y123.793 I.298 J4.937 E.01411
G3 X116.764 Y124.433 I-.171 J4.206 E.73494
G1 X117.055 Y124.272 E.01022
; WIPE_START
M204 S10000
G1 X117.166 Y124.211 E-.04832
G1 X117.375 Y124.116 E-.08735
G1 X117.809 Y123.962 E-.17477
G1 X118.256 Y123.856 E-.17469
G1 X118.713 Y123.8 E-.17479
G1 X118.976 Y123.796 E-.10008
; WIPE_END
G1 E-.04 F1800
G1 X118.385 Y116.187 Z4.6 F36000
G1 X117.717 Y107.581 Z4.6
G1 Z4.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X118.187 Y107.47 E.01602
G3 X118.686 Y107.408 I.814 J4.529 E.01668
G3 X119.186 Y107.401 I.326 J5.384 E.0166
G3 X117.659 Y107.598 I-.185 J4.598 E.90775
G1 X117.849 Y107.952 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.256 Y107.856 E.01286
G3 X118.713 Y107.8 I.744 J4.143 E.01414
G3 X119.172 Y107.793 I.298 J4.937 E.01411
G3 X117.791 Y107.967 I-.171 J4.206 E.76971
; WIPE_START
M204 S10000
G1 X118.256 Y107.856 E-.18181
G1 X118.713 Y107.8 E-.1748
G1 X119.172 Y107.793 E-.17439
G1 X119.402 Y107.809 E-.08775
G1 X119.77 Y107.865 E-.14125
; WIPE_END
G1 E-.04 F1800
G1 X127.335 Y108.876 Z4.6 F36000
G1 X141.425 Y110.76 Z4.6
G1 Z4.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.493 Y111.002 E.00835
G3 X136.686 Y107.408 I-4.492 J.997 E.74216
G3 X137.186 Y107.401 I.326 J5.384 E.0166
G3 X141.357 Y110.518 I-.185 J4.598 E.1836
G1 X141.409 Y110.702 E.00634
G1 X141.035 Y110.808 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.054 Y110.864 E.00183
G3 X136.713 Y107.8 I-4.053 J1.135 E.63597
G3 X137.172 Y107.793 I.298 J4.937 E.01411
G3 X140.906 Y110.429 I-.171 J4.206 E.14845
G1 X141.015 Y110.751 E.01045
; WIPE_START
M204 S10000
G1 X141.054 Y110.864 E-.04545
G1 X141.154 Y111.313 E-.17484
G1 X141.204 Y111.77 E-.17473
G1 X141.21 Y112 E-.08736
G1 X141.185 Y112.459 E-.1748
G1 X141.141 Y112.726 E-.10283
; WIPE_END
G1 E-.04 F1800
G1 X141.766 Y120.333 Z4.6 F36000
G1 X142.398 Y128.017 Z4.6
G1 Z4.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.398 Y147.992 E.66262
G3 X137.992 Y152.398 I-4.404 J.002 E.22958
G1 X118.008 Y152.398 E.66294
G3 X113.602 Y147.992 I-.004 J-4.401 E.22961
G1 X113.602 Y108.007 E1.32638
G3 X118.008 Y103.602 I4.401 J-.004 E.22961
G1 X138.169 Y103.606 E.66879
G3 X142.398 Y108.008 I-.181 J4.406 E.22362
G1 X142.398 Y127.957 E.66177
G1 X142.79 Y128.017 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X142.79 Y147.997 E.61392
G3 X137.997 Y152.79 I-4.796 J-.003 E.23131
G1 X118.003 Y152.79 E.61436
G3 X113.21 Y147.997 I0 J-4.793 E.23134
G1 X113.21 Y108.003 E1.2289
G3 X118.003 Y103.21 I4.793 J0 E.23134
G1 X138.186 Y103.214 E.62017
G3 X142.79 Y108.003 I-.199 J4.799 E.22539
G1 X142.79 Y127.957 E.61313
M204 S10000
G1 X141.985 Y127.447 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y127.995 E.01784
G1 X141.985 Y128.541 E.01781
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.967 Y128.815 E.00975
; LINE_WIDTH: 0.520582
G1 F13189.26
G1 X141.921 Y129.297 E.01885
G1 X141.608 Y129.493 F36000
; FEATURE: Bridge
; LINE_WIDTH: 0.40062
; LAYER_HEIGHT: 0.4
G1 F3000
G1 X142.028 Y129.913 E.0305
G1 X142.028 Y130.551 E.03273
G1 X141.527 Y130.049 E.0364
G3 X141.31 Y130.47 I-4.249 J-1.927 E.0243
G1 X142.028 Y131.188 E.05216
G1 X142.028 Y131.825 E.03273
G1 X141.064 Y130.86 E.07006
G1 X140.787 Y131.221 E.02334
G1 X142.028 Y132.462 E.09018
G1 X142.028 Y133.1 E.03273
G1 X140.477 Y131.548 E.1127
G3 X140.139 Y131.847 I-1.535 J-1.391 E.02323
G1 X142.028 Y133.737 E.13723
G1 X142.028 Y134.374 E.03273
G1 X139.773 Y132.119 E.16382
G3 X139.377 Y132.36 I-1.299 J-1.682 E.02386
G1 X142.028 Y135.011 E.19256
G1 X142.028 Y135.649 E.03273
G1 X138.949 Y132.57 E.22364
G3 X138.485 Y132.743 I-1.021 J-2.028 E.02549
G1 X142.028 Y136.286 E.25735
G1 X142.028 Y136.923 E.03273
G1 X137.979 Y132.874 E.29411
G3 X137.731 Y132.918 I-.435 J-1.74 E.01293
G1 X137.416 Y132.948 E.01628
G1 X142.028 Y137.561 E.33502
G1 X142.028 Y138.198 E.03273
G1 X136.793 Y132.963 E.38024
G3 X136.122 Y132.894 I-.024 J-3.099 E.03474
G1 X136.077 Y132.884 E.00235
G1 X142.028 Y138.835 E.43226
G1 X142.028 Y139.472 E.03273
G1 X134.766 Y132.21 E.52751
; WIPE_START
G1 X136.18 Y133.624 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X133.454 Y126.495 Z4.6 F36000
G1 X133.024 Y125.37 Z4.6
G1 Z4.2
G1 E.8 F1800
G1 F3000
G1 X122.825 Y115.171 E.7408
G2 X123.102 Y114.81 I-2.054 J-1.862 E.02337
G1 X133.153 Y124.861 E.73004
G3 X133.45 Y124.521 I2.212 J1.632 E.02322
G1 X123.341 Y114.412 E.73426
G2 X123.553 Y113.987 I-1.836 J-1.181 E.02445
G1 X133.783 Y124.217 E.74306
G3 X134.143 Y123.939 I1.443 J1.5 E.02338
G1 X123.729 Y113.526 E.75639
G2 X123.864 Y113.024 I-2.988 J-1.076 E.02672
G1 X134.532 Y123.691 E.77481
G3 X134.95 Y123.472 I2.809 J4.855 E.02425
G1 X123.944 Y112.466 E.79942
G2 X123.965 Y111.85 I-2.797 J-.405 E.03172
G1 X135.411 Y123.296 E.83132
G3 X135.604 Y123.228 I.462 J1.013 E.01051
G1 X135.908 Y123.156 E.01609
G1 X123.89 Y111.137 E.87294
G2 X123.653 Y110.264 I-5.138 J.922 E.04656
G1 X136.454 Y123.065 E.92977
M73 P72 R5
G3 X136.707 Y123.038 I.377 J2.408 E.01306
G1 X137.06 Y123.034 E.01815
G1 X117.999 Y103.972 E1.38444
M73 P72 R4
G2 X117.415 Y104.025 I-.037 J2.868 E.0302
G1 X120.739 Y107.349 E.24142
G2 X119.861 Y107.109 I-1.802 J4.86 E.04679
G1 X116.887 Y104.135 E.21599
G2 X116.421 Y104.305 I.499 J2.09 E.02558
G1 X119.147 Y107.032 E.19806
G2 X118.533 Y107.055 I-.204 J2.824 E.03165
G1 X115.995 Y104.518 E.1843
G2 X115.607 Y104.767 I.674 J1.477 E.02377
G1 X117.98 Y107.139 E.17233
G2 X117.581 Y107.235 I.223 J1.809 E.02113
G1 X117.476 Y107.272 E.00572
G1 X115.258 Y105.055 E.16107
G2 X114.944 Y105.378 I1.125 J1.404 E.02321
G1 X117.011 Y107.445 E.15009
G2 X116.609 Y107.649 I1.364 J3.188 E.02317
G1 X116.589 Y107.66 E.00118
G1 X114.671 Y105.743 E.13924
G2 X114.436 Y106.145 I1.447 J1.117 E.02399
G1 X116.194 Y107.903 E.1277
G2 X115.83 Y108.176 I1.058 J1.796 E.02343
G1 X114.24 Y106.586 E.11546
G2 X114.086 Y107.069 I1.943 J.886 E.02611
G1 X115.493 Y108.476 E.1022
G2 X115.192 Y108.813 I1.896 J1.996 E.02321
G1 X113.991 Y107.612 E.08724
G2 X113.972 Y108.229 I11.441 J.672 E.03174
G1 X114.914 Y109.172 E.06843
G2 X114.672 Y109.566 I2.469 J1.787 E.02382
G1 X113.972 Y108.867 E.05082
G1 X113.972 Y109.504 E.03273
G1 X114.459 Y109.991 E.0354
G1 X114.331 Y110.288 E.01659
G1 X114.063 Y110.232 E.01405
G1 X113.769 Y109.939 E.0213
G1 X114.083 Y110.706 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533112
; LAYER_HEIGHT: 0.2
G1 F12852.104
G1 X114.045 Y111.047 E.0137
; LINE_WIDTH: 0.49931
G1 F13803.992
G1 X114.023 Y111.327 E.01043
; LINE_WIDTH: 0.448525
G1 F15000
G1 X114.001 Y112.134 E.0267
G1 X114.024 Y112.69 E.01838
; LINE_WIDTH: 0.501762
G1 F13730.236
G1 X114.046 Y112.966 E.01034
; LINE_WIDTH: 0.533482
G1 F12842.41
G1 X114.083 Y113.294 E.0132
G1 X113.77 Y113.763 F36000
; FEATURE: Bridge
; LINE_WIDTH: 0.40062
; LAYER_HEIGHT: 0.4
G1 F3000
G1 X142.028 Y142.021 E2.05248
G1 X142.028 Y141.384 E.03273
G1 X117.326 Y116.681 E1.79422
G2 X118.185 Y116.903 I2.033 J-6.099 E.04561
G1 X142.028 Y140.747 E1.73182
G1 X142.028 Y140.11 E.03273
G1 X118.883 Y116.964 E1.68113
G2 X119.496 Y116.94 I.199 J-2.808 E.0316
G1 X125.564 Y123.008 E.44071
G1 X125.883 Y122.689 E.02314
G1 X120.051 Y116.858 E.42354
G1 X120.553 Y116.723 E.0267
G1 X126.201 Y122.371 E.41023
G1 X126.52 Y122.052 E.02314
G1 X121.013 Y116.545 E.39998
G2 X121.435 Y116.33 I-.767 J-2.03 E.02439
G1 X132.131 Y127.026 E.77688
G3 X132.261 Y126.519 I2.375 J.337 E.02696
G1 X121.826 Y116.083 E.75794
G1 X121.853 Y116.066 E.00166
G2 X122.187 Y115.807 I-1.009 J-1.652 E.02174
G1 X132.433 Y126.053 E.74417
G3 X132.64 Y125.623 I2.111 J.75 E.02457
G1 X129.988 Y122.971 E.1926
G1 X129.967 Y125.499 F36000
G1 F3000
G1 X132.052 Y127.584 E.15147
G2 X132.039 Y128.208 I2.847 J.373 E.03211
G1 X129.791 Y125.961 E.16324
G1 X129.473 Y126.279 E.02314
G1 X132.115 Y128.922 E.19191
G2 X132.138 Y129.031 I.676 J-.084 E.00574
G2 X132.378 Y129.822 I6.314 J-1.488 E.04252
G1 X129.011 Y126.455 E.24459
G1 X127.938 Y120.921 F36000
G1 F3000
G1 X122.377 Y115.36 E.4039
; WIPE_START
G1 X123.791 Y116.774 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X120.884 Y109.717 Z4.6 F36000
G1 X118.433 Y103.769 Z4.6
G1 Z4.2
G1 E.8 F1800
G1 F3000
G1 X137.757 Y123.093 E1.40353
G3 X138.595 Y123.293 I-.938 J5.774 E.04428
G1 X119.273 Y103.972 E1.40336
G1 X119.911 Y103.972 E.03274
G1 X142.028 Y126.09 E1.60645
G1 X142.028 Y125.452 E.03273
G1 X120.548 Y103.972 E1.56015
G1 X121.186 Y103.972 E.03274
G1 X142.028 Y124.815 E1.51385
G1 X142.028 Y124.178 E.03273
G1 X121.823 Y103.972 E1.46756
G1 X122.46 Y103.973 E.03274
G1 X132.431 Y113.943 E.72416
G3 X132.139 Y113.014 I4.695 J-1.984 E.05008
M73 P73 R4
G1 X123.098 Y103.973 E.65668
G1 X123.735 Y103.973 E.03274
G1 X132.041 Y112.279 E.60326
G3 X132.047 Y111.647 I3.535 J-.281 E.03246
G1 X124.373 Y103.973 E.55741
G1 X125.01 Y103.973 E.03274
G1 X132.12 Y111.083 E.51643
G3 X132.245 Y110.571 I2.396 J.311 E.02715
G1 X125.647 Y103.973 E.47919
G1 X126.285 Y103.973 E.03274
G1 X132.412 Y110.1 E.44502
G3 X132.615 Y109.666 I2.127 J.729 E.02467
G1 X126.922 Y103.974 E.41346
G1 X127.56 Y103.974 E.03274
G1 X132.851 Y109.265 E.38432
G3 X133.122 Y108.899 I2.162 J1.319 E.02343
G1 X128.197 Y103.974 E.35773
G1 X128.835 Y103.974 E.03274
G1 X133.416 Y108.556 E.3328
G3 X133.747 Y108.249 I2.037 J1.86 E.02318
G1 X129.472 Y103.974 E.31049
G1 X130.109 Y103.974 E.03274
G1 X134.103 Y107.968 E.29005
G3 X134.488 Y107.716 I1.343 J1.631 E.02369
G1 X130.747 Y103.974 E.27173
G1 X131.384 Y103.974 E.03274
G1 X134.903 Y107.493 E.25559
G1 X134.949 Y107.473 E.0026
G3 X135.36 Y107.313 I1.175 J2.423 E.02267
G1 X132.022 Y103.975 E.24251
G1 X132.659 Y103.975 E.03274
G1 X135.853 Y107.169 E.23202
G3 X136.394 Y107.072 I.712 J2.412 E.02825
G1 X133.296 Y103.975 E.22496
G1 X133.934 Y103.975 E.03274
G1 X136.993 Y107.034 E.22221
G1 X137.188 Y107.032 E.01003
G3 X137.677 Y107.081 I-.077 J3.215 E.02523
G1 X134.571 Y103.975 E.22557
G1 X135.209 Y103.975 E.03274
G1 X138.838 Y107.604 E.26358
G1 X141.764 Y106.07 F36000
G1 F3000
G1 X140.777 Y105.083 E.07165
G2 X139.225 Y104.167 I-2.748 J2.881 E.09339
G1 X141.834 Y106.777 E.18954
G3 X142.005 Y107.585 I-4.259 J1.322 E.04248
G1 X138.415 Y103.995 E.26076
G2 X137.758 Y103.976 I-.47 J4.829 E.03376
G1 X142.028 Y108.246 E.31015
G1 X142.028 Y108.883 E.03273
G1 X137.121 Y103.976 E.35645
G1 X136.483 Y103.976 E.03274
G1 X142.028 Y109.52 E.40274
G1 X142.028 Y110.158 E.03273
G1 X135.643 Y103.773 E.46375
; WIPE_START
G1 X137.058 Y105.187 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.921 Y110.703 Z4.6 F36000
G1 Z4.2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.521153
; LAYER_HEIGHT: 0.2
G1 F13173.503
G1 X141.966 Y111.172 E.01839
; LINE_WIDTH: 0.480862
G1 F14385.472
G1 X141.985 Y111.447 E.00983
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y111.995 E.01784
G1 X141.985 Y112.541 E.01781
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.967 Y112.815 E.00975
; LINE_WIDTH: 0.520586
G1 F13189.15
G1 X141.921 Y113.297 E.01885
G1 X141.535 Y113.488 F36000
; FEATURE: Bridge
; LINE_WIDTH: 0.40062
; LAYER_HEIGHT: 0.4
G1 F3000
G1 X142.028 Y113.981 E.03584
G1 X142.028 Y114.619 E.03273
G1 X141.508 Y114.098 E.03781
G1 X141.286 Y114.514 E.02419
G1 X142.028 Y115.256 E.05391
G1 X142.028 Y115.893 E.03273
G1 X141.034 Y114.899 E.07221
G3 X140.755 Y115.258 I-1.773 J-1.09 E.02337
G1 X142.028 Y116.531 E.09246
G1 X142.028 Y117.168 E.03273
G1 X140.443 Y115.583 E.11513
G3 X140.28 Y115.729 I-.749 J-.669 E.01128
G1 X140.102 Y115.878 E.01195
G1 X142.028 Y117.805 E.13993
G1 X142.028 Y118.442 E.03273
G1 X139.732 Y116.146 E.16679
G3 X139.513 Y116.29 I-.699 J-.824 E.0135
G1 X139.332 Y116.384 E.01045
G1 X142.028 Y119.08 E.19582
G1 X142.028 Y119.717 E.03273
G1 X138.9 Y116.589 E.22721
G3 X138.431 Y116.757 I-1.002 J-2.053 E.02564
G1 X142.028 Y120.354 E.26126
G1 X142.028 Y120.991 E.03273
G1 X137.921 Y116.884 E.29831
G3 X137.731 Y116.918 I-.333 J-1.334 E.00991
G1 X137.354 Y116.954 E.01949
G1 X142.028 Y121.629 E.33954
G1 X142.028 Y122.266 E.03273
G1 X136.724 Y116.962 E.38526
G3 X135.991 Y116.866 I.706 J-8.24 E.03799
G1 X142.028 Y122.903 E.43852
G1 X142.028 Y123.541 E.03273
G1 X134.612 Y116.124 E.5387
G1 X141.921 Y126.703 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521155
; LAYER_HEIGHT: 0.2
G1 F13173.451
G1 X141.966 Y127.172 E.01839
; LINE_WIDTH: 0.480861
G1 F14385.5
G1 X141.985 Y127.447 E.00983
; WIPE_START
G1 X141.966 Y127.172 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X134.363 Y127.847 Z4.6 F36000
G1 X123.703 Y128.794 Z4.6
G1 Z4.2
G1 E.8 F1800
; FEATURE: Bridge
; LINE_WIDTH: 0.40062
; LAYER_HEIGHT: 0.4
G1 F3000
G1 X125.578 Y130.67 E.13623
G1 X125.897 Y130.351 E.02314
G1 X123.95 Y128.404 E.14137
G2 X123.965 Y127.782 I-2.832 J-.378 E.03205
G1 X126.216 Y130.032 E.16346
G1 X126.534 Y129.714 E.02314
G1 X123.876 Y127.056 E.19304
G2 X123.607 Y126.15 I-5.116 J1.025 E.04862
G1 X136.515 Y139.057 E.93751
G2 X135.964 Y139.143 I.116 J2.554 E.02871
G1 X130.124 Y133.304 E.42412
G1 X129.806 Y133.622 E.02314
G1 X135.461 Y139.278 E.41075
G2 X134.997 Y139.451 I.824 J2.912 E.02546
G1 X129.487 Y133.941 E.4002
G1 X129.168 Y134.26 E.02314
G1 X134.576 Y139.667 E.39274
G2 X134.183 Y139.911 I1.322 J2.564 E.02379
G1 X123.744 Y129.472 E.7582
G3 X123.572 Y129.938 I-2.203 J-.548 E.02554
G1 X133.819 Y140.185 E.74426
G2 X133.483 Y140.486 I1.668 J2.196 E.0232
G1 X123.368 Y130.372 E.73466
G3 X123.128 Y130.768 I-2.724 J-1.382 E.02385
G1 X133.183 Y140.824 E.73037
G2 X132.906 Y141.184 I1.849 J1.714 E.02337
G1 X122.855 Y131.132 E.73004
G3 X122.553 Y131.468 I-1.679 J-1.204 E.02322
G1 X132.664 Y141.579 E.73439
G2 X132.453 Y142.005 I1.882 J1.197 E.02447
G1 X122.224 Y131.776 E.74297
G3 X121.867 Y132.056 I-1.454 J-1.488 E.02336
G1 X132.277 Y142.467 E.75614
G2 X132.142 Y142.969 I2.221 J.865 E.02677
G1 X121.48 Y132.307 E.77442
G1 X121.06 Y132.524 E.02428
M73 P74 R4
G1 X132.057 Y143.521 E.79874
G2 X132.03 Y144.131 I3.716 J.474 E.03138
G1 X120.602 Y132.704 E.83
G3 X120.105 Y132.844 I-.886 J-2.195 E.02658
G1 X132.106 Y144.845 E.87168
G2 X132.18 Y145.221 I1.884 J-.176 E.01973
G1 X132.331 Y145.707 E.02611
G1 X119.373 Y132.749 E.94118
G1 X117.069 Y132.356 F36000
G1 F3000
G1 X136.741 Y152.028 E1.42882
G1 X137.378 Y152.028 E.03273
G1 X118.261 Y132.911 E1.3885
G2 X118.952 Y132.965 I.589 J-3.123 E.03565
G1 X138.014 Y152.027 E1.38452
G2 X138.602 Y151.978 I.039 J-3.091 E.03037
G1 X135.293 Y148.669 E.24036
G2 X136.154 Y148.893 I2.015 J-5.979 E.04574
G1 X139.12 Y151.859 E.21542
G2 X139.588 Y151.69 I-.354 J-1.714 E.02566
G1 X136.866 Y148.967 E.19771
G2 X137.478 Y148.942 I.144 J-3.909 E.03149
G1 X140.013 Y151.477 E.18414
G1 X140.164 Y151.386 E.00905
G2 X140.402 Y151.229 I-.537 J-1.078 E.01468
G1 X138.03 Y148.857 E.17228
G1 X138.109 Y148.841 E.00414
G2 X138.533 Y148.722 I-.613 J-3.019 E.02262
G1 X140.746 Y150.935 E.16071
G1 X141.061 Y150.614 E.02314
G1 X138.995 Y148.547 E.1501
G2 X139.421 Y148.336 I-.746 J-2.047 E.02448
G1 X141.334 Y150.249 E.13894
G2 X141.569 Y149.846 I-1.283 J-1.017 E.02402
G1 X139.816 Y148.094 E.12729
G1 X140.181 Y147.821 E.02338
G1 X141.764 Y149.404 E.11496
G2 X141.917 Y148.92 I-1.948 J-.882 E.02614
G1 X140.51 Y147.513 E.10217
G2 X140.816 Y147.182 I-1.354 J-1.56 E.02321
G1 X142.01 Y148.376 E.08669
G2 X142.028 Y147.757 I-6.543 J-.505 E.03181
G1 X141.093 Y146.822 E.06791
G2 X141.334 Y146.425 I-3.877 J-2.617 E.02384
G1 X142.028 Y147.12 E.05046
G1 X142.028 Y146.482 E.03273
G1 X141.547 Y146.001 E.03497
G1 X141.664 Y145.71 E.01608
G1 X141.949 Y145.766 E.01492
G1 X142.231 Y146.048 E.02048
G1 X141.921 Y145.297 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.520586
; LAYER_HEIGHT: 0.2
G1 F13189.15
G1 X141.967 Y144.815 E.01885
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.985 Y144.541 E.00975
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y143.995 E.01781
G1 X141.985 Y143.447 E.01784
; LINE_WIDTH: 0.480862
G1 F14385.472
G1 X141.966 Y143.172 E.00983
; LINE_WIDTH: 0.521153
G1 F13173.503
G1 X141.921 Y142.703 E.01839
; WIPE_START
G1 X141.966 Y143.172 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X139.087 Y139.718 Z4.6 F36000
G1 Z4.2
G1 E.8 F1800
; FEATURE: Bridge
; LINE_WIDTH: 0.40062
; LAYER_HEIGHT: 0.4
G1 F3000
G1 X113.973 Y114.603 E1.82413
G1 X113.973 Y115.24 E.03273
G1 X137.835 Y139.102 E1.73316
G1 X137.128 Y139.033 E.03649
G1 X113.973 Y115.878 E1.6818
G1 X113.973 Y116.515 E.03273
G1 X120.85 Y123.392 E.49949
G2 X120.012 Y123.132 I-1.605 J3.686 E.04515
G1 X119.941 Y123.121 E.00366
G1 X113.973 Y117.152 E.43351
G1 X113.973 Y117.79 E.03273
G1 X119.216 Y123.033 E.38083
G2 X118.593 Y123.047 I-.041 J11.654 E.032
G1 X113.973 Y118.427 E.33559
G1 X113.973 Y119.064 E.03273
G1 X118.035 Y123.126 E.29502
G1 X117.526 Y123.255 E.02696
G1 X113.973 Y119.702 E.25805
G1 X113.973 Y120.339 E.03273
G1 X117.058 Y123.424 E.22404
G2 X116.632 Y123.636 I1.493 J3.529 E.02442
G1 X113.973 Y120.976 E.19314
G1 X113.973 Y121.614 E.03273
G1 X116.234 Y123.875 E.16422
G2 X115.866 Y124.144 I1.04 J1.812 E.02347
G1 X113.974 Y122.251 E.13745
G1 X113.974 Y122.889 E.03273
G1 X115.528 Y124.443 E.11288
G2 X115.223 Y124.775 I2.992 J3.048 E.02318
G1 X113.974 Y123.526 E.09074
G1 X113.974 Y124.163 E.03273
G1 X114.941 Y125.131 E.07028
G2 X114.696 Y125.523 I2.449 J1.803 E.02377
G1 X113.974 Y124.801 E.05247
G1 X113.974 Y125.438 E.03273
G1 X114.48 Y125.944 E.03675
G1 X114.333 Y126.283 E.01899
G1 X114.142 Y126.243 E.00999
G1 X113.771 Y125.873 E.02692
G1 X114.083 Y126.706 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533112
; LAYER_HEIGHT: 0.2
G1 F12852.104
G1 X114.045 Y127.047 E.0137
; LINE_WIDTH: 0.49931
G1 F13803.992
G1 X114.023 Y127.327 E.01043
; LINE_WIDTH: 0.448317
G1 F15000
G1 X114.001 Y128.131 E.02658
G1 X114.024 Y128.69 E.01848
; LINE_WIDTH: 0.501762
G1 F13730.236
G1 X114.046 Y128.966 E.01034
; LINE_WIDTH: 0.533472
G1 F12842.672
G1 X114.082 Y129.294 E.01319
G1 X113.772 Y129.697 F36000
; FEATURE: Bridge
; LINE_WIDTH: 0.40062
; LAYER_HEIGHT: 0.4
G1 F3000
G1 X136.103 Y152.028 E1.62198
G1 X135.466 Y152.028 E.03273
G1 X113.975 Y130.537 E1.56098
G1 X113.975 Y131.174 E.03273
G1 X134.829 Y152.028 E1.51469
G1 X134.191 Y152.028 E.03273
G1 X113.772 Y131.609 E1.4831
G1 X114.082 Y145.294 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533472
; LAYER_HEIGHT: 0.2
G1 F12842.672
G1 X114.046 Y144.966 E.01319
; LINE_WIDTH: 0.501762
M73 P75 R4
G1 F13730.236
G1 X114.024 Y144.69 E.01034
; LINE_WIDTH: 0.448525
G1 F15000
G1 X114.001 Y144.134 E.01838
G1 X114.023 Y143.327 E.0267
; LINE_WIDTH: 0.49931
G1 F13803.992
G1 X114.045 Y143.047 E.01043
; LINE_WIDTH: 0.533112
G1 F12852.104
G1 X114.083 Y142.706 E.0137
G1 X114.461 Y142.495 F36000
; FEATURE: Bridge
; LINE_WIDTH: 0.40062
; LAYER_HEIGHT: 0.4
G1 F3000
G1 X113.976 Y142.009 E.03526
G1 X113.976 Y141.372 E.03273
G1 X114.501 Y141.896 E.0381
G3 X114.63 Y141.639 I1.264 J.476 E.01481
G1 X114.721 Y141.479 E.00944
G1 X113.976 Y140.734 E.05411
G1 X113.976 Y140.097 E.03273
G1 X114.969 Y141.09 E.07212
G3 X115.254 Y140.738 I2.09 J1.397 E.02331
G1 X113.976 Y139.46 E.09281
G1 X113.976 Y138.822 E.03273
G1 X115.564 Y140.411 E.11536
G1 X115.902 Y140.112 E.02319
G1 X113.976 Y138.185 E.13993
G1 X113.975 Y137.548 E.03273
G1 X116.274 Y139.847 E.16697
G3 X116.492 Y139.713 I.72 J.93 E.01315
G1 X116.676 Y139.611 E.0108
G1 X113.975 Y136.91 E.19617
G1 X113.975 Y136.273 E.03273
G1 X117.106 Y139.404 E.2274
G1 X117.576 Y139.237 E.02563
G1 X113.975 Y135.636 E.26155
G1 X113.975 Y134.998 E.03273
G1 X118.09 Y139.113 E.29888
G1 X118.654 Y139.04 E.02921
G1 X113.975 Y134.361 E.33985
G1 X113.975 Y133.724 E.03273
G1 X119.292 Y139.04 E.38616
G3 X120.032 Y139.143 I-.099 J3.422 E.03847
G1 X113.975 Y133.086 E.43994
G1 X113.975 Y132.449 E.03273
G1 X120.961 Y139.435 E.50741
G3 X123.561 Y142.036 I-1.964 J4.565 E.19349
G1 X133.554 Y152.028 E.7258
G1 X132.917 Y152.028 E.03273
G1 X123.863 Y142.974 E.65762
G3 X123.963 Y143.712 I-4.444 J.981 E.03828
G1 X132.28 Y152.028 E.60404
G1 X131.642 Y152.028 E.03273
G1 X123.957 Y144.343 E.5582
G3 X123.886 Y144.91 I-3.482 J-.147 E.02935
G1 X131.005 Y152.028 E.51705
G1 X130.368 Y152.028 E.03273
G1 X123.759 Y145.419 E.48004
G3 X123.654 Y145.735 I-1.488 J-.319 E.01711
G1 X123.592 Y145.889 E.00857
G1 X129.731 Y152.028 E.44588
G1 X129.093 Y152.028 E.03273
G1 X123.388 Y146.323 E.41438
G3 X123.155 Y146.727 I-2.575 J-1.214 E.02399
G1 X128.456 Y152.028 E.38502
G1 X127.819 Y152.028 E.03273
G1 X122.884 Y147.094 E.35841
G3 X122.591 Y147.438 I-2.243 J-1.611 E.02324
G1 X127.182 Y152.028 E.33339
G1 X126.544 Y152.028 E.03273
G1 X122.263 Y147.747 E.31099
G3 X121.906 Y148.027 I-1.456 J-1.487 E.02336
G1 X125.907 Y152.028 E.29063
G1 X125.27 Y152.028 E.03273
G1 X121.52 Y148.278 E.27238
G3 X121.103 Y148.498 I-1.212 J-1.791 E.02427
G1 X124.632 Y152.028 E.25638
G1 X123.995 Y152.028 E.03273
G1 X120.651 Y148.684 E.2429
G3 X120.16 Y148.83 I-1.662 J-4.693 E.02633
G1 X123.358 Y152.028 E.23229
G1 X122.721 Y152.028 E.03273
G1 X119.621 Y148.928 E.22516
G3 X119.025 Y148.97 I-.552 J-3.584 E.03069
G1 X122.083 Y152.028 E.22211
G1 X121.446 Y152.028 E.03273
G1 X118.344 Y148.927 E.22527
G3 X117.521 Y148.74 I.436 J-3.838 E.04347
G1 X120.809 Y152.028 E.23882
G1 X120.172 Y152.028 E.03273
G1 X113.977 Y145.833 E.44996
G1 X113.977 Y146.471 E.03273
G1 X119.534 Y152.028 E.40366
G1 X118.897 Y152.028 E.03273
G1 X113.977 Y147.108 E.35737
G1 X113.977 Y147.745 E.03273
G1 X118.26 Y152.028 E.31108
G3 X117.601 Y152.007 I-.009 J-9.995 E.03384
G1 X114.003 Y148.409 E.26133
G2 X114.165 Y149.208 I2.859 J-.163 E.04201
G1 X116.792 Y151.835 E.19078
G3 X115.823 Y151.388 I1.158 J-3.785 E.05497
G1 X115.363 Y151.044 E.02948
G1 X114.227 Y149.907 E.08257
; CHANGE_LAYER
; Z_HEIGHT: 4.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F3000
G1 X115.363 Y151.044 E-.61091
G1 X115.677 Y151.279 E-.14909
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L22
M991 S0 P21 ;notify layer change


G17
G3 Z4.6 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X141.363 Y129.462
G1 Z4.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.357 Y129.482 E.00068
G3 X136.686 Y123.408 I-4.356 J-1.483 E.65877
G3 X137.187 Y123.401 I.324 J5.222 E.01662
G3 X141.493 Y128.998 I-.186 J4.598 E.26698
G1 X141.379 Y129.404 E.01401
G1 X141.031 Y129.194 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X140.985 Y129.355 E.00515
G3 X136.713 Y123.8 I-3.985 J-1.356 E.55823
G3 X137.172 Y123.793 I.296 J4.785 E.01411
G3 X141.109 Y128.913 I-.171 J4.206 E.22619
G1 X141.047 Y129.136 E.00713
; WIPE_START
M204 S10000
G1 X140.985 Y129.355 E-.08655
G1 X140.906 Y129.571 E-.08743
G1 X140.814 Y129.782 E-.08733
G1 X140.598 Y130.187 E-.17451
G1 X140.337 Y130.567 E-.17498
G1 X140.081 Y130.864 E-.1492
; WIPE_END
G1 E-.04 F1800
G1 X140.59 Y123.249 Z4.8 F36000
G1 X141.425 Y110.739 Z4.8
G1 Z4.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.432 Y110.758 E.00065
G3 X136.686 Y107.408 I-4.431 J1.241 E.75052
G3 X137.187 Y107.401 I.324 J5.222 E.01662
G3 X141.27 Y110.282 I-.186 J4.598 E.17524
G1 X141.406 Y110.683 E.01402
G1 X141.031 Y110.798 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.054 Y110.864 E.00214
G3 X136.713 Y107.8 I-4.053 J1.135 E.63597
G3 X137.172 Y107.793 I.296 J4.785 E.01411
G3 X140.906 Y110.429 I-.171 J4.206 E.14845
G1 X141.012 Y110.741 E.01014
; WIPE_START
M204 S10000
G1 X141.054 Y110.864 E-.04927
G1 X141.154 Y111.312 E-.17451
G1 X141.185 Y111.541 E-.08762
G1 X141.21 Y112 E-.17479
G1 X141.185 Y112.459 E-.17479
G1 X141.142 Y112.716 E-.09901
; WIPE_END
G1 E-.04 F1800
G1 X133.687 Y111.082 Z4.8 F36000
G1 X117.717 Y107.581 Z4.8
G1 Z4.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X118.187 Y107.47 E.01602
G3 X118.686 Y107.408 I.814 J4.529 E.01668
G3 X119.187 Y107.401 I.324 J5.222 E.01662
G3 X117.659 Y107.598 I-.186 J4.598 E.90774
G1 X117.841 Y107.954 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.256 Y107.856 E.01312
G3 X118.713 Y107.8 I.744 J4.143 E.01414
G3 X119.172 Y107.793 I.296 J4.785 E.01411
G3 X117.783 Y107.97 I-.171 J4.206 E.76944
; WIPE_START
M204 S10000
G1 X118.256 Y107.856 E-.18508
G1 X118.713 Y107.8 E-.17479
G1 X119.172 Y107.793 E-.17445
G1 X119.402 Y107.809 E-.08769
G1 X119.761 Y107.864 E-.13799
; WIPE_END
G1 E-.04 F1800
G1 X118.453 Y115.383 Z4.8 F36000
G1 X116.976 Y123.868 Z4.8
G1 Z4.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X116.993 Y123.859 E.00064
G3 X118.686 Y123.408 I2.007 J4.14 E.05845
G3 X119.187 Y123.401 I.324 J5.222 E.01662
G3 X116.555 Y124.101 I-.186 J4.598 E.86736
G1 X116.924 Y123.897 E.01398
G1 X117.128 Y124.231 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X117.165 Y124.211 E.00131
G3 X118.713 Y123.8 I1.835 J3.788 E.0495
G3 X119.172 Y123.793 I.296 J4.785 E.01411
G3 X116.764 Y124.433 I-.171 J4.206 E.73494
G1 X117.076 Y124.26 E.01096
; WIPE_START
M204 S10000
G1 X117.165 Y124.211 E-.03895
G1 X117.376 Y124.116 E-.08767
G1 X117.809 Y123.962 E-.17474
G1 X118.256 Y123.856 E-.17469
G1 X118.713 Y123.8 E-.1748
G1 X119 Y123.796 E-.10915
; WIPE_END
G1 E-.04 F1800
G1 X118.82 Y131.426 Z4.8 F36000
G1 X118.415 Y148.564 Z4.8
G1 Z4.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X117.941 Y148.477 E.016
G3 X118.686 Y139.408 I1.06 J-4.478 E.43361
G3 X119.187 Y139.401 I.324 J5.222 E.01662
G3 X118.475 Y148.57 I-.186 J4.598 E.49083
G1 X118.361 Y148.156 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.031 Y148.095 E.01031
G3 X118.713 Y139.8 I.969 J-4.096 E.36745
G3 X119.172 Y139.793 I.296 J4.785 E.01411
G3 X118.484 Y148.177 I-.171 J4.206 E.41697
G1 X118.421 Y148.166 E.00197
; WIPE_START
M204 S10000
G1 X118.031 Y148.095 E-.15033
G1 X117.59 Y147.967 E-.17464
G1 X117.166 Y147.79 E-.17472
G1 X116.764 Y147.567 E-.17475
G1 X116.58 Y147.437 E-.08557
; WIPE_END
G1 E-.04 F1800
G1 X124.188 Y146.831 Z4.8 F36000
G1 X141.363 Y145.462 Z4.8
G1 Z4.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.357 Y145.482 E.00068
G3 X136.686 Y139.408 I-4.356 J-1.483 E.65877
G3 X137.187 Y139.401 I.324 J5.222 E.01662
G3 X141.493 Y144.998 I-.186 J4.598 E.26698
G1 X141.379 Y145.404 E.01401
G1 X141.031 Y145.196 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X140.985 Y145.355 E.00508
G3 X136.713 Y139.8 I-3.985 J-1.356 E.55823
G3 X137.172 Y139.793 I.296 J4.785 E.01411
G3 X141.109 Y144.913 I-.171 J4.206 E.22619
G1 X141.047 Y145.138 E.0072
; WIPE_START
M204 S10000
G1 X140.985 Y145.355 E-.08566
G1 X140.906 Y145.571 E-.08743
G1 X140.711 Y145.988 E-.17467
G1 X140.597 Y146.188 E-.08743
G1 X140.356 Y146.541 E-.16283
G1 X140.079 Y146.866 E-.16198
; WIPE_END
G1 E-.04 F1800
G1 X141.011 Y139.291 Z4.8 F36000
G1 X142.398 Y128.018 Z4.8
G1 Z4.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.398 Y147.992 E.66259
G3 X137.992 Y152.398 I-4.403 J.002 E.22958
G1 X118.008 Y152.398 E.66294
G3 X113.602 Y147.992 I-.004 J-4.401 E.22961
G1 X113.602 Y108.008 E1.32638
G3 X118.008 Y103.602 I4.401 J-.004 E.22961
M73 P76 R4
G1 X138.178 Y103.606 E.66908
G3 X142.398 Y108.008 I-.189 J4.405 E.22335
G1 X142.398 Y127.958 E.66179
G1 X142.79 Y128.018 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X142.79 Y147.997 E.6139
G3 X137.997 Y152.79 I-4.795 J-.002 E.23131
G1 X118.003 Y152.79 E.61436
G3 X113.21 Y147.997 I0 J-4.793 E.23134
G1 X113.21 Y108.003 E1.2289
G3 X118.003 Y103.21 I4.793 J0 E.23134
G1 X138.195 Y103.215 E.62045
G3 X142.79 Y108.003 I-.207 J4.797 E.22512
G1 X142.79 Y127.958 E.61316
M204 S10000
G1 X141.985 Y127.447 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y127.995 E.01784
G1 X141.985 Y128.541 E.01781
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.967 Y128.815 E.00975
; LINE_WIDTH: 0.52058
G1 F13189.319
G1 X141.921 Y129.297 E.01885
G1 X142.003 Y129.469 F36000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42017
G1 F15000
G1 X141.163 Y130.309 E.03652
G1 X141.985 Y127.447 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.481162
G1 F14375.63
G1 X141.966 Y127.168 E.00998
; LINE_WIDTH: 0.5221
G1 F13147.473
G1 X141.919 Y126.703 E.01826
G1 X141.712 Y126.559 F36000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42017
G1 F15000
G1 X142.065 Y126.206 E.01534
G1 X142.065 Y125.673 E.0164
G1 X141.574 Y126.164 E.02135
G2 X141.41 Y125.794 I-1.763 J.562 E.01245
G1 X142.065 Y125.139 E.02848
G1 X142.065 Y124.606 E.0164
G1 X141.224 Y125.447 E.03657
G2 X141.008 Y125.129 I-1.556 J.826 E.01183
G1 X142.065 Y124.072 E.04596
G1 X142.065 Y123.539 E.0164
G1 X140.774 Y124.83 E.05612
G2 X140.523 Y124.547 I-1.416 J1.002 E.01164
G1 X142.065 Y123.005 E.06702
G1 X142.065 Y122.472 E.0164
G1 X140.247 Y124.289 E.07901
G2 X139.956 Y124.047 I-1.619 J1.656 E.01166
G1 X142.065 Y121.938 E.09169
G1 X142.065 Y121.405 E.0164
G1 X139.636 Y123.834 E.1056
G2 X139.297 Y123.639 I-1.059 J1.452 E.01204
G1 X142.065 Y120.871 E.12034
G1 X142.065 Y120.338 E.0164
G1 X138.938 Y123.465 E.13596
G1 X138.553 Y123.316 E.01268
G1 X142.065 Y119.804 E.15268
G1 X142.065 Y119.271 E.0164
G1 X138.134 Y123.202 E.1709
G2 X137.683 Y123.119 I-.603 J2.011 E.01411
G1 X142.065 Y118.737 E.19048
G1 X142.065 Y118.204 E.0164
G1 X137.2 Y123.068 E.21149
G2 X136.659 Y123.076 I.981 J88.123 E.01664
G1 X142.065 Y117.67 E.23502
G1 X142.065 Y117.137 E.0164
G1 X136.039 Y123.163 E.26198
G2 X135.291 Y123.377 I.602 J3.514 E.02395
G1 X142.065 Y116.603 E.29448
G1 X142.065 Y116.07 E.0164
G1 X130.887 Y127.248 E.48596
G1 X130.887 Y127.781 E.0164
G1 X132.366 Y126.302 E.06432
G2 X132.167 Y127.035 I3.248 J1.278 E.0234
G1 X130.887 Y128.315 E.05565
G1 X130.887 Y128.848 E.0164
G1 X132.083 Y127.651 E.05203
G2 X132.071 Y128.197 I3.704 J.357 E.0168
G1 X130.887 Y129.382 E.05149
G1 X130.887 Y129.915 E.0164
G1 X132.113 Y128.689 E.05332
G1 X132.2 Y129.136 E.014
G1 X130.887 Y130.449 E.05708
G1 X130.887 Y130.982 E.0164
G1 X132.32 Y129.549 E.06232
G2 X132.462 Y129.94 I2.453 J-.671 E.01281
G1 X130.887 Y131.516 E.0685
G1 X130.887 Y132.049 E.0164
G1 X132.639 Y130.297 E.07616
G2 X132.835 Y130.635 I1.637 J-.726 E.01202
G1 X130.887 Y132.583 E.08468
G1 X130.887 Y133.116 E.0164
G1 X133.049 Y130.954 E.09402
G1 X133.289 Y131.248 E.01166
G1 X130.887 Y133.65 E.10442
G1 X130.887 Y134.183 E.0164
G1 X133.546 Y131.524 E.11561
G2 X133.829 Y131.775 I1.767 J-1.704 E.01163
G1 X130.887 Y134.717 E.12789
G1 X130.887 Y135.25 E.0164
G1 X134.13 Y132.007 E.141
G2 X134.449 Y132.221 I1.137 J-1.348 E.01184
G1 X130.887 Y135.784 E.15488
G1 X130.887 Y136.317 E.0164
G1 X134.918 Y132.287 E.17524
; WIPE_START
G1 X133.503 Y133.701 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X130.717 Y126.884 Z4.8 F36000
G1 Z4.4
G1 E.8 F1800
G1 F15000
G1 X142.065 Y115.536 E.49334
G1 X142.065 Y115.003 E.0164
G1 X130.887 Y126.181 E.48596
G1 X130.887 Y125.647 E.0164
G1 X142.065 Y114.469 E.48596
G1 X142.065 Y113.936 E.0164
G1 X130.887 Y125.114 E.48596
G1 X130.887 Y124.58 E.0164
G1 X138.923 Y116.543 E.34939
G3 X138.135 Y116.798 I-2.284 J-5.723 E.02548
G1 X130.887 Y124.047 E.31513
G1 X130.887 Y123.513 E.0164
G1 X137.496 Y116.904 E.28734
G3 X136.938 Y116.928 I-.391 J-2.531 E.01721
G1 X130.887 Y122.98 E.26308
G1 X130.887 Y122.446 E.0164
G1 X136.431 Y116.902 E.24103
G3 X135.976 Y116.823 I.248 J-2.807 E.01422
G1 X130.887 Y121.913 E.22124
G1 X130.887 Y121.379 E.0164
G1 X135.554 Y116.712 E.2029
G3 X135.16 Y116.573 I.438 J-1.866 E.01288
G1 X130.887 Y120.845 E.18576
G1 X130.887 Y120.312 E.0164
G1 X134.789 Y116.409 E.16966
G1 X134.446 Y116.219 E.01207
G1 X130.887 Y119.778 E.15473
G1 X130.887 Y119.319 E.01413
G1 X130.85 Y119.282 E.0016
G1 X134.127 Y116.005 E.14247
G3 X133.826 Y115.772 I.926 J-1.513 E.01172
G1 X130.483 Y119.116 E.14534
G1 X129.949 Y119.116 E.0164
G1 X133.543 Y115.521 E.15627
G3 X133.286 Y115.245 I1.427 J-1.585 E.01162
G1 X129.416 Y119.116 E.16828
G1 X128.882 Y119.116 E.0164
G1 X133.047 Y114.951 E.18107
G3 X132.832 Y114.632 I1.344 J-1.135 E.01184
G1 X128.349 Y119.116 E.19494
G1 X127.815 Y119.116 E.0164
G1 X132.637 Y114.294 E.20962
G3 X132.461 Y113.936 I2.09 J-1.249 E.01227
G1 X127.281 Y119.116 E.22517
G1 X126.748 Y119.116 E.0164
G1 X132.319 Y113.545 E.24219
G3 X132.199 Y113.131 I1.826 J-.754 E.01326
G1 X126.214 Y119.116 E.26017
G1 X125.681 Y119.116 E.0164
G1 X132.112 Y112.684 E.2796
G1 X132.071 Y112.192 E.01517
G1 X120.837 Y123.426 E.48838
G3 X121.205 Y123.592 I-.571 J1.761 E.01243
G1 X125.113 Y119.683 E.16991
G1 X125.113 Y120.217 E.0164
G1 X121.552 Y123.778 E.15482
G1 X121.872 Y123.991 E.01183
G1 X125.113 Y120.75 E.14089
G1 X125.113 Y121.284 E.0164
G1 X122.175 Y124.222 E.12772
G1 X122.451 Y124.479 E.0116
G1 X125.113 Y121.817 E.11573
G1 X125.113 Y122.351 E.0164
G1 X122.709 Y124.755 E.1045
G3 X122.951 Y125.047 I-1.211 J1.247 E.01167
G1 X125.113 Y122.884 E.09401
G1 X125.113 Y123.418 E.0164
G1 X123.168 Y125.363 E.08457
G3 X123.361 Y125.704 I-1.459 J1.053 E.01205
G1 X125.113 Y123.951 E.07617
G1 X125.113 Y124.485 E.0164
G1 X123.537 Y126.061 E.06853
G3 X123.679 Y126.452 I-2.306 J1.062 E.01281
G1 X125.113 Y125.018 E.06233
G1 X125.113 Y125.552 E.0164
G1 X123.797 Y126.868 E.05721
G3 X123.883 Y127.316 I-1.993 J.614 E.01404
G1 X125.113 Y126.085 E.05348
G1 X125.113 Y126.619 E.0164
G1 X123.929 Y127.804 E.0515
G3 X123.92 Y128.346 I-2.474 J.233 E.01669
G1 X125.113 Y127.152 E.05187
G1 X125.113 Y127.686 E.0164
G1 X123.834 Y128.965 E.0556
G3 X123.625 Y129.708 I-3.488 J-.582 E.02377
G1 X125.113 Y128.22 E.0647
G1 X125.113 Y128.753 E.0164
G1 X113.939 Y139.927 E.48578
G1 X113.939 Y140.46 E.0164
G1 X125.113 Y129.287 E.48578
G1 X125.113 Y129.82 E.0164
G1 X113.939 Y140.994 E.48578
G1 X113.939 Y141.527 E.0164
G1 X125.283 Y130.184 E.49315
G1 X125.505 Y128.866 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X125.505 Y130.495 E.05401
G1 X130.495 Y125.505 E.23405
G1 X130.495 Y122.819 E.08913
G1 X127.184 Y119.508 E.15532
G1 X128.816 Y119.508 E.05415
G1 X125.505 Y122.819 E.15532
G1 X125.505 Y125.505 E.08913
G1 X130.495 Y130.495 E.23405
G1 X130.495 Y133.181 E.08913
G1 X127.184 Y136.492 E.15532
G1 X128.816 Y136.492 E.05415
G1 X125.505 Y133.181 E.15532
G1 X125.505 Y134.81 E.05401
G1 X123.298 Y146.04 F36000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42017
G1 F15000
G1 X136.441 Y132.897 E.57139
G3 X135.981 Y132.824 I.104 J-2.131 E.01435
G1 X123.833 Y144.972 E.52814
G2 X123.92 Y144.352 I-2.783 J-.705 E.01929
G1 X135.553 Y132.718 E.50578
G3 X135.163 Y132.574 I.677 J-2.443 E.01279
G1 X123.929 Y143.809 E.48843
G2 X123.884 Y143.321 I-2.247 J-.039 E.01511
G1 X130.32 Y136.884 E.27981
G1 X129.786 Y136.884 E.0164
G1 X123.798 Y142.872 E.26032
G2 X123.681 Y142.456 I-1.962 J.329 E.01332
G1 X129.253 Y136.884 E.24224
G1 X128.719 Y136.884 E.0164
G1 X123.539 Y142.065 E.22522
G2 X123.363 Y141.707 I-2.26 J.886 E.01227
G1 X128.186 Y136.884 E.20966
G1 X127.652 Y136.884 E.0164
G1 X123.17 Y141.366 E.19486
G1 X122.953 Y141.05 E.0118
G1 X127.119 Y136.884 E.1811
G1 X126.585 Y136.884 E.0164
G1 X122.712 Y140.758 E.16838
G2 X122.454 Y140.482 I-1.386 J1.039 E.01163
G1 X126.052 Y136.884 E.15641
G1 X125.518 Y136.884 E.0164
G1 X122.178 Y140.224 E.14521
G2 X121.876 Y139.993 I-3.213 J3.892 E.0117
G1 X125.15 Y136.718 E.14237
G1 X125.113 Y136.681 E.00162
G1 X125.113 Y136.222 E.01411
G1 X121.555 Y139.78 E.15468
G2 X121.208 Y139.593 I-1.029 J1.495 E.01213
G1 X125.113 Y135.689 E.16976
G1 X125.113 Y135.155 E.0164
G1 X120.841 Y139.428 E.18574
G2 X120.449 Y139.285 I-.844 J1.715 E.01283
G1 X125.113 Y134.622 E.20276
G1 X125.113 Y134.088 E.0164
G1 X120.028 Y139.174 E.22108
G2 X119.567 Y139.101 I-.561 J2.066 E.01438
G1 X125.113 Y133.555 E.24113
G1 X125.113 Y133.021 E.0164
G1 X119.064 Y139.07 E.26297
G2 X118.506 Y139.095 I-.165 J2.567 E.01722
G1 X125.113 Y132.488 E.28725
G1 X125.113 Y131.954 E.0164
G1 X117.863 Y139.204 E.3152
G2 X117.08 Y139.453 I1.661 J6.571 E.02526
G1 X125.113 Y131.421 E.34923
G1 X125.113 Y130.887 E.0164
G1 X113.94 Y142.061 E.48577
G1 X113.94 Y142.358 E.00915
G1 X114.152 Y142.382 E.00657
G1 X114.825 Y141.709 E.02926
G1 X114.082 Y142.709 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.532806
G1 F12860.153
G1 X114.045 Y143.048 E.01359
; LINE_WIDTH: 0.499712
G1 F13791.835
G1 X114.023 Y143.322 E.01024
; LINE_WIDTH: 0.448222
G1 F15000
G1 X114.001 Y144.131 E.02674
G1 X114.024 Y144.69 E.01848
; LINE_WIDTH: 0.501759
G1 F13730.305
G1 X114.046 Y144.965 E.01033
; LINE_WIDTH: 0.533468
G1 F12842.78
G1 X114.083 Y145.294 E.0132
G1 X114.301 Y145.434 F36000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42017
G1 F15000
G1 X113.94 Y145.795 E.01568
G1 X113.94 Y146.328 E.0164
G1 X114.424 Y145.844 E.02104
G2 X114.594 Y146.208 I2.297 J-.851 E.01235
G1 X113.94 Y146.862 E.02841
G1 X113.94 Y147.395 E.0164
G1 X114.782 Y146.553 E.03659
G1 X114.991 Y146.878 E.01186
G1 X113.94 Y147.929 E.04569
G2 X113.97 Y148.433 I2.126 J.13 E.01557
G1 X115.229 Y147.174 E.05474
G2 X115.48 Y147.456 I1.713 J-1.273 E.01163
G1 X114.041 Y148.895 E.06258
G2 X114.161 Y149.309 I1.827 J-.307 E.01326
G1 X115.757 Y147.712 E.06941
G2 X116.052 Y147.951 I1.256 J-1.244 E.01168
G1 X114.307 Y149.696 E.07582
G1 X114.496 Y150.041 E.01209
G1 X116.364 Y148.172 E.08123
G2 X116.706 Y148.364 I1.043 J-1.462 E.01208
G1 X114.706 Y150.364 E.08695
G1 X114.936 Y150.668 E.01171
G1 X117.069 Y148.535 E.09275
G2 X117.454 Y148.683 I.867 J-1.683 E.01272
G1 X115.202 Y150.935 E.09791
G2 X115.488 Y151.183 I1.006 J-.869 E.01167
G1 X117.867 Y148.804 E.10342
G1 X118.319 Y148.885 E.01413
G1 X115.793 Y151.411 E.10982
G1 X116.137 Y151.601 E.01207
G1 X118.811 Y148.926 E.11627
G2 X119.354 Y148.917 I.229 J-2.478 E.01672
G1 X116.503 Y151.768 E.12393
G2 X116.895 Y151.909 I.787 J-1.568 E.01284
G1 X119.973 Y148.832 E.1338
G2 X120.712 Y148.626 I-.568 J-3.472 E.02364
G1 X117.333 Y152.005 E.14692
G2 X117.816 Y152.055 I.502 J-2.496 E.01497
G1 X136.943 Y132.928 E.83154
G2 X137.502 Y132.903 I.165 J-2.559 E.01723
G1 X118.34 Y152.065 E.83305
G1 X118.874 Y152.065 E.0164
G1 X138.142 Y132.797 E.83768
G2 X138.933 Y132.54 I-1.518 J-6.013 E.02557
G1 X119.407 Y152.065 E.84885
G1 X119.941 Y152.065 E.0164
G1 X142.065 Y129.941 E.96182
G1 X142.065 Y130.474 E.0164
G1 X120.474 Y152.065 E.93863
G1 X121.008 Y152.065 E.0164
G1 X142.065 Y131.008 E.91544
G1 X142.065 Y131.541 E.0164
G1 X121.372 Y152.234 E.89962
; WIPE_START
G1 X122.786 Y150.82 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X118.015 Y144.863 Z4.8 F36000
M73 P77 R4
G1 X113.77 Y139.563 Z4.8
G1 Z4.4
G1 E.8 F1800
G1 F15000
G1 X120.704 Y132.628 E.30149
G3 X119.966 Y132.833 I-1.302 J-3.261 E.0236
G1 X113.939 Y138.86 E.26202
G1 X113.939 Y138.327 E.0164
G1 X119.348 Y132.918 E.23515
G3 X118.806 Y132.926 I-.31 J-2.466 E.0167
G1 X113.939 Y137.793 E.21158
G1 X113.939 Y137.26 E.0164
G1 X118.317 Y132.882 E.19034
G3 X117.868 Y132.797 I.162 J-2.086 E.01407
G1 X113.939 Y136.726 E.17083
G1 X113.939 Y136.193 E.0164
G1 X117.448 Y132.683 E.15257
G3 X117.065 Y132.533 I.724 J-2.407 E.01267
G1 X113.939 Y135.659 E.13592
G1 X113.939 Y135.126 E.0164
G1 X116.703 Y132.362 E.12018
G3 X116.361 Y132.17 I.703 J-1.654 E.01207
G1 X113.939 Y134.593 E.10532
G1 X113.939 Y134.059 E.0164
G1 X116.048 Y131.949 E.09172
G3 X115.754 Y131.71 I.964 J-1.483 E.01168
G1 X113.938 Y133.526 E.07895
G1 X113.938 Y132.992 E.0164
G1 X115.477 Y131.453 E.0669
G3 X115.226 Y131.171 I1.462 J-1.554 E.01163
G1 X113.938 Y132.459 E.05599
G1 X113.938 Y131.925 E.0164
G1 X114.989 Y130.874 E.04569
G1 X114.78 Y130.55 E.01186
G1 X113.938 Y131.392 E.03659
G1 X113.938 Y130.858 E.0164
G1 X114.592 Y130.205 E.02843
G3 X114.422 Y129.841 I2.131 J-1.214 E.01236
G1 X113.938 Y130.325 E.02106
G1 X113.938 Y129.792 E.0164
G1 X114.295 Y129.435 E.0155
G1 X114.083 Y129.294 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533466
G1 F12842.836
G1 X114.046 Y128.965 E.0132
; LINE_WIDTH: 0.50176
G1 F13730.28
G1 X114.024 Y128.69 E.01033
; LINE_WIDTH: 0.448222
G1 F15000
G1 X114.001 Y128.131 E.01848
G1 X114.023 Y127.322 E.02674
; LINE_WIDTH: 0.499704
G1 F13792.101
G1 X114.045 Y127.048 E.01024
; LINE_WIDTH: 0.532804
G1 F12860.205
G1 X114.082 Y126.709 E.01359
; WIPE_START
G1 X114.045 Y127.048 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X118.305 Y123.291 Z4.8 F36000
G1 Z4.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42017
G1 F15000
G1 X137.656 Y103.94 E.84129
G1 X137.123 Y103.939 E.0164
G1 X117.856 Y123.206 E.8376
G2 X117.071 Y123.458 I1.618 J6.397 E.02537
G1 X136.589 Y103.939 E.84856
G1 X136.056 Y103.939 E.0164
G1 X113.938 Y126.057 E.96158
G1 X113.938 Y126.358 E.00925
G1 X114.147 Y126.381 E.00649
G1 X114.831 Y125.698 E.02971
G1 X113.768 Y125.694 F36000
G1 F15000
G1 X135.522 Y103.939 E.94577
G1 X134.989 Y103.939 E.0164
G1 X113.937 Y124.991 E.91521
G1 X113.937 Y124.457 E.0164
G1 X134.456 Y103.939 E.89202
G1 X133.922 Y103.939 E.0164
G1 X113.937 Y123.924 E.86884
G1 X113.937 Y123.39 E.0164
G1 X120.696 Y116.631 E.29385
G3 X119.959 Y116.835 I-1.296 J-3.256 E.02355
G1 X113.937 Y122.857 E.26181
G1 X113.937 Y122.323 E.0164
G1 X119.342 Y116.918 E.23498
G3 X118.801 Y116.926 I-.307 J-2.462 E.01668
G1 X113.937 Y121.79 E.21144
G1 X113.937 Y121.256 E.0164
G1 X118.31 Y116.883 E.19011
G1 X117.858 Y116.802 E.01411
G1 X113.937 Y120.723 E.17048
G1 X113.937 Y120.19 E.0164
G1 X117.446 Y116.68 E.15257
G3 X117.061 Y116.531 I.485 J-1.828 E.01271
G1 X113.937 Y119.656 E.13584
G1 X113.937 Y119.123 E.0164
G1 X116.699 Y116.36 E.12011
G3 X116.358 Y116.168 I.704 J-1.652 E.01207
G1 X113.937 Y118.589 E.10527
G1 X113.937 Y118.056 E.0164
G1 X116.045 Y115.947 E.09168
G3 X115.752 Y115.707 I.965 J-1.481 E.01168
G1 X113.936 Y117.522 E.07891
G1 X113.936 Y116.989 E.0164
G1 X115.475 Y115.451 E.06688
G3 X115.224 Y115.168 I1.465 J-1.554 E.01163
G1 X113.936 Y116.455 E.05597
G1 X113.936 Y115.922 E.0164
G1 X114.987 Y114.871 E.04569
G1 X114.778 Y114.547 E.01186
G1 X113.936 Y115.389 E.03659
G1 X113.936 Y114.855 E.0164
G1 X114.59 Y114.201 E.02844
G3 X114.421 Y113.837 I2.132 J-1.212 E.01236
G1 X113.936 Y114.322 E.02108
G1 X113.936 Y113.788 E.0164
G1 X114.289 Y113.436 E.01533
G1 X114.083 Y113.294 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533466
G1 F12842.836
G1 X114.046 Y112.965 E.0132
; LINE_WIDTH: 0.50176
G1 F13730.28
G1 X114.024 Y112.69 E.01033
; LINE_WIDTH: 0.448222
G1 F15000
G1 X114.001 Y112.131 E.01848
G1 X114.023 Y111.322 E.02674
; LINE_WIDTH: 0.499712
G1 F13791.835
G1 X114.045 Y111.048 E.01024
; LINE_WIDTH: 0.532806
G1 F12860.153
G1 X114.082 Y110.709 E.01359
G1 X113.766 Y109.69 F36000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42017
G1 F15000
G1 X119.521 Y103.936 E.25019
G1 X118.987 Y103.935 E.0164
G1 X113.935 Y108.987 E.21962
G1 X113.935 Y108.454 E.0164
G1 X118.454 Y103.935 E.19644
G2 X117.916 Y103.94 I-.221 J5.661 E.01655
G1 X113.94 Y107.916 E.17284
G3 X113.995 Y107.327 I3.097 J-.005 E.01822
G1 X117.318 Y104.004 E.14443
G2 X116.595 Y104.194 I.298 J2.61 E.02305
G1 X114.2 Y106.588 E.10409
G1 X114.303 Y106.312 E.00906
G3 X115.179 Y105.076 I4.191 J2.041 E.04678
G1 X115.958 Y104.297 E.03386
G1 X114.836 Y109.687 F36000
G1 F15000
G1 X114.142 Y110.381 E.03015
G1 X113.936 Y110.358 E.0064
G1 X113.935 Y110.054 E.00934
G1 X120.054 Y103.936 E.266
G1 X120.587 Y103.936 E.0164
G1 X117.061 Y107.462 E.15331
G3 X117.849 Y107.208 I2.37 J5.989 E.02548
G1 X121.121 Y103.936 E.14224
G1 X121.654 Y103.936 E.0164
G1 X118.494 Y107.097 E.1374
G3 X119.054 Y107.07 I.401 J2.547 E.01727
G1 X122.188 Y103.936 E.13625
G1 X122.721 Y103.936 E.0164
G1 X119.558 Y107.1 E.13753
G3 X120.019 Y107.171 I-.094 J2.133 E.0144
G1 X123.254 Y103.936 E.14064
G1 X123.788 Y103.936 E.0164
G1 X120.441 Y107.283 E.1455
G3 X120.833 Y107.425 I-.448 J1.858 E.01284
G1 X124.321 Y103.937 E.15164
G1 X124.854 Y103.937 E.0164
G1 X121.205 Y107.586 E.15865
G3 X121.546 Y107.779 I-1.031 J2.219 E.01205
G1 X125.388 Y103.937 E.16703
G1 X125.921 Y103.937 E.0164
G1 X121.867 Y107.992 E.17628
G3 X122.173 Y108.219 I-.837 J1.445 E.01175
G1 X126.455 Y103.937 E.18616
G1 X126.988 Y103.937 E.0164
G1 X122.448 Y108.477 E.19736
G3 X122.707 Y108.752 I-1.125 J1.317 E.01163
G1 X127.521 Y103.937 E.20931
G1 X128.055 Y103.937 E.0164
G1 X122.949 Y109.044 E.22199
G1 X123.166 Y109.36 E.0118
G1 X128.588 Y103.938 E.23574
G1 X129.122 Y103.938 E.0164
G1 X123.359 Y109.7 E.25052
G3 X123.535 Y110.057 I-2.082 J1.248 E.01226
G1 X129.655 Y103.938 E.26605
G1 X130.188 Y103.938 E.0164
G1 X123.678 Y110.448 E.28303
G3 X123.796 Y110.864 I-1.84 J.748 E.0133
G1 X130.722 Y103.938 E.30108
G1 X131.255 Y103.938 E.0164
G1 X123.883 Y111.311 E.32053
G3 X123.929 Y111.798 I-2.196 J.454 E.01508
G1 X131.789 Y103.938 E.34171
G1 X132.322 Y103.938 E.0164
G1 X123.921 Y112.339 E.36523
G3 X123.836 Y112.958 I-2.859 J-.078 E.01923
G1 X132.855 Y103.938 E.39212
G1 X133.389 Y103.939 E.0164
G1 X123.31 Y114.017 E.43816
G1 X132.269 Y111.46 F36000
G1 F15000
G1 X120.445 Y123.284 E.51405
G1 X120.024 Y123.172 E.01341
G1 X132.168 Y111.028 E.52797
G3 X132.369 Y110.294 I3.459 J.551 E.02344
G1 X119.562 Y123.1 E.55676
G2 X119.059 Y123.07 I-.462 J3.471 E.01551
G1 X138.186 Y103.943 E.83155
G1 X138.665 Y103.998 E.01481
G1 X135.283 Y107.38 E.14703
G3 X136.032 Y107.164 I1.355 J3.305 E.024
G1 X139.105 Y104.091 E.13363
G3 X139.505 Y104.225 I-.502 J2.158 E.01297
G1 X136.653 Y107.077 E.12399
G1 X137.195 Y107.068 E.01667
G1 X139.871 Y104.392 E.11633
G3 X140.208 Y104.589 I-.865 J1.876 E.01201
G1 X137.679 Y107.118 E.10996
G3 X138.13 Y107.201 I-.151 J2.095 E.01412
G1 X140.519 Y104.811 E.10388
G3 X140.804 Y105.059 I-.897 J1.321 E.01165
G1 X138.549 Y107.315 E.09806
G1 X138.934 Y107.463 E.01268
G1 X141.058 Y105.339 E.09237
G3 X141.298 Y105.633 I-1.111 J1.15 E.01168
M73 P77 R3
G1 X139.298 Y107.633 E.08697
G1 X139.634 Y107.83 E.01198
G1 X141.508 Y105.956 E.08147
G3 X141.69 Y106.308 I-1.746 J1.129 E.01218
G1 X139.947 Y108.051 E.07579
G3 X140.245 Y108.287 I-.877 J1.415 E.0117
G1 X141.842 Y106.689 E.06945
G3 X141.96 Y107.105 I-2.115 J.825 E.0133
G1 X140.521 Y108.544 E.06259
G3 X140.771 Y108.827 I-1.161 J1.284 E.01164
G1 X142.038 Y107.56 E.05507
G3 X142.065 Y108.067 I-8.494 J.701 E.0156
G1 X141.005 Y109.126 E.04605
G3 X141.222 Y109.444 I-1.324 J1.135 E.01183
G1 X142.065 Y108.6 E.03665
G1 X142.065 Y109.134 E.0164
G1 X141.408 Y109.791 E.02856
G3 X141.572 Y110.16 I-1.599 J.933 E.01245
G1 X142.065 Y109.667 E.02141
G1 X142.065 Y110.201 E.0164
G1 X141.706 Y110.56 E.0156
G1 X141.919 Y110.703 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.522106
G1 F13147.317
G1 X141.966 Y111.168 E.01824
; LINE_WIDTH: 0.481174
G1 F14375.245
G1 X141.985 Y111.447 E.01
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y111.995 E.01784
G1 X141.985 Y112.541 E.01781
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.967 Y112.815 E.00975
; LINE_WIDTH: 0.520579
G1 F13189.328
G1 X141.921 Y113.297 E.01885
G1 X141.998 Y113.469 F36000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42017
G1 F15000
G1 X141.171 Y114.296 E.03595
; WIPE_START
G1 X141.998 Y113.469 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.979 Y121.101 Z4.8 F36000
G1 X141.921 Y145.297 Z4.8
G1 Z4.4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.520579
G1 F13189.328
G1 X141.967 Y144.815 E.01885
; LINE_WIDTH: 0.479225
G1 F14439.449
G1 X141.985 Y144.541 E.00975
; LINE_WIDTH: 0.442584
G1 F15000
G1 X142 Y143.995 E.01781
G1 X141.985 Y143.447 E.01784
; LINE_WIDTH: 0.481173
G1 F14375.267
G1 X141.966 Y143.168 E.01
; LINE_WIDTH: 0.522104
G1 F13147.372
G1 X141.919 Y142.703 E.01825
G1 X141.718 Y142.559 F36000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42017
G1 F15000
G1 X142.065 Y142.212 E.01508
G1 X142.065 Y141.678 E.0164
G1 X141.575 Y142.168 E.02128
G2 X141.412 Y141.798 I-1.765 J.561 E.01246
G1 X142.065 Y141.145 E.0284
G1 X142.065 Y140.611 E.0164
G1 X141.225 Y141.45 E.03649
G2 X141.01 Y141.133 I-1.557 J.825 E.01183
G1 X142.065 Y140.078 E.04586
G1 X142.065 Y139.544 E.0164
G1 X140.776 Y140.832 E.05601
G2 X140.526 Y140.549 I-1.417 J1 E.01164
G1 X142.065 Y139.011 E.0669
G1 X142.065 Y138.477 E.0164
G1 X140.25 Y140.292 E.07889
G2 X139.959 Y140.05 I-1.621 J1.656 E.01166
G1 X142.065 Y137.944 E.09156
G1 X142.065 Y137.41 E.0164
G1 X139.639 Y139.836 E.10546
G2 X139.3 Y139.641 I-1.06 J1.451 E.01203
G1 X142.065 Y136.877 E.12018
G1 X142.065 Y136.343 E.0164
G1 X138.941 Y139.466 E.13579
G1 X138.557 Y139.318 E.01268
G1 X142.065 Y135.81 E.15252
G1 X142.065 Y135.276 E.0164
G1 X138.138 Y139.203 E.17071
G2 X137.688 Y139.119 I-.605 J2.008 E.0141
G1 X142.065 Y134.743 E.19028
G1 X142.065 Y134.209 E.0164
G1 X137.205 Y139.069 E.21127
G2 X136.665 Y139.076 I-.229 J3.279 E.01663
G1 X142.065 Y133.676 E.23476
G1 X142.065 Y133.142 E.0164
G1 X136.046 Y139.161 E.26168
G2 X135.299 Y139.374 I.595 J3.505 E.0239
G1 X142.065 Y132.608 E.29412
G1 X142.065 Y132.075 E.0164
G1 X122.075 Y152.065 E.86905
G1 X122.608 Y152.065 E.0164
G1 X132.364 Y142.309 E.42411
G2 X132.166 Y143.041 I3.249 J1.273 E.02336
G1 X123.142 Y152.065 E.39229
G1 X123.675 Y152.065 E.0164
G1 X132.083 Y143.657 E.36551
G2 X132.071 Y144.202 I3.653 J.35 E.01677
G1 X124.209 Y152.065 E.34181
G1 X124.743 Y152.065 E.0164
G1 X132.114 Y144.693 E.32048
G1 X132.201 Y145.14 E.014
G1 X125.276 Y152.065 E.30104
G1 X125.81 Y152.065 E.0164
G1 X132.321 Y145.553 E.2831
G2 X132.464 Y145.944 I2.449 J-.672 E.01281
G1 X126.343 Y152.065 E.2661
G1 X126.877 Y152.065 E.0164
G1 X132.64 Y146.301 E.25058
G2 X132.837 Y146.638 I1.634 J-.726 E.01202
G1 X127.41 Y152.065 E.23592
G1 X127.944 Y152.065 E.0164
G1 X133.052 Y146.957 E.22208
G1 X133.291 Y147.251 E.01166
G1 X128.477 Y152.065 E.20929
G1 X129.011 Y152.065 E.0164
G1 X133.549 Y147.527 E.19729
G2 X133.831 Y147.778 I1.763 J-1.702 E.01163
G1 X129.544 Y152.065 E.18639
G1 X130.078 Y152.065 E.0164
G1 X134.133 Y148.009 E.17632
G2 X134.453 Y148.223 I1.136 J-1.349 E.01184
G1 X130.611 Y152.065 E.16701
G1 X131.145 Y152.065 E.0164
G1 X134.796 Y148.413 E.15875
G2 X135.167 Y148.576 I.926 J-1.61 E.01248
G1 X131.678 Y152.065 E.15168
G1 X132.212 Y152.065 E.0164
G1 X135.562 Y148.714 E.14566
G2 X135.985 Y148.825 I.716 J-1.871 E.01346
G1 X132.745 Y152.065 E.14084
G1 X133.279 Y152.065 E.0164
G1 X136.441 Y148.903 E.13747
G2 X136.949 Y148.928 I.41 J-3.081 E.01565
G1 X133.812 Y152.065 E.13636
G1 X134.346 Y152.065 E.0164
G1 X137.508 Y148.902 E.13748
G2 X138.149 Y148.795 I-.169 J-2.975 E.02001
G1 X134.879 Y152.065 E.14215
G1 X135.413 Y152.065 E.0164
G1 X138.951 Y148.527 E.15381
G2 X141.53 Y145.947 I-1.893 J-4.473 E.11496
G1 X141.852 Y145.625 E.014
G1 X142.065 Y145.646 E.00657
G1 X142.065 Y145.946 E.00924
G1 X135.946 Y152.065 E.266
G1 X136.48 Y152.065 E.0164
G1 X142.065 Y146.48 E.2428
G1 X142.065 Y147.013 E.0164
G1 X137.013 Y152.065 E.21961
G1 X137.547 Y152.065 E.0164
G1 X142.065 Y147.547 E.19642
G3 X142.06 Y148.085 I-5.707 J.219 E.01655
G1 X138.085 Y152.06 E.17281
G2 X138.683 Y151.995 I.03 J-2.525 E.01854
G1 X142.004 Y148.674 E.14439
G1 X141.813 Y149.4 E.02307
G1 X139.144 Y152.068 E.116
; CHANGE_LAYER
; Z_HEIGHT: 4.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X140.559 Y150.654 E-.76
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L23
M991 S0 P22 ;notify layer change


G17
G3 Z4.8 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X141.436 Y129.223
M73 P78 R3
G1 Z4.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.431 Y129.242 E.00065
G3 X136.686 Y123.408 I-4.43 J-1.243 E.66711
G3 X137.187 Y123.401 I.321 J5.038 E.01663
G3 X141.54 Y128.751 I-.187 J4.598 E.25862
G1 X141.449 Y129.164 E.01403
G1 X141.022 Y129.229 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X140.905 Y129.571 E.01111
G3 X136.713 Y123.8 I-3.905 J-1.572 E.55117
G3 X137.172 Y123.793 I.293 J4.614 E.01412
G3 X141.053 Y129.136 I-.172 J4.206 E.23325
G1 X141.041 Y129.172 E.00117
; WIPE_START
M204 S10000
G1 X140.905 Y129.571 E-.16023
G1 X140.814 Y129.782 E-.08735
G1 X140.597 Y130.188 E-.17479
G1 X140.337 Y130.567 E-.17491
G1 X140.058 Y130.892 E-.16272
; WIPE_END
G1 E-.04 F1800
G1 X140.579 Y123.277 Z5 F36000
G1 X141.436 Y110.777 Z5
G1 Z4.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.54 Y111.248 E.01599
G3 X136.686 Y107.408 I-4.54 J.751 E.73388
G3 X137.187 Y107.401 I.321 J5.038 E.01663
G3 X141.42 Y110.719 I-.187 J4.598 E.19055
G1 X141.028 Y110.789 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.053 Y110.864 E.00243
G3 X136.713 Y107.8 I-4.053 J1.135 E.63598
G3 X137.172 Y107.793 I.293 J4.614 E.01412
G3 X140.906 Y110.429 I-.172 J4.206 E.14844
G1 X141.009 Y110.732 E.00984
; WIPE_START
M204 S10000
G1 X141.053 Y110.864 E-.05289
G1 X141.154 Y111.313 E-.17463
G1 X141.204 Y111.77 E-.17493
G1 X141.21 Y112 E-.08736
G1 X141.204 Y112.23 E-.08755
G1 X141.154 Y112.687 E-.17454
G1 X141.149 Y112.708 E-.0081
; WIPE_END
G1 E-.04 F1800
G1 X133.693 Y111.076 Z5 F36000
G1 X117.717 Y107.581 Z5
G1 Z4.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X118.187 Y107.47 E.01602
G3 X118.686 Y107.408 I.813 J4.529 E.01668
G3 X119.187 Y107.401 I.321 J5.038 E.01663
G3 X117.659 Y107.597 I-.187 J4.598 E.90772
G1 X117.833 Y107.956 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.256 Y107.856 E.01338
G3 X118.713 Y107.8 I.744 J4.143 E.01414
G3 X119.172 Y107.793 I.293 J4.614 E.01412
G3 X117.775 Y107.972 I-.172 J4.206 E.76918
; WIPE_START
M204 S10000
G1 X118.256 Y107.856 E-.18822
G1 X118.713 Y107.8 E-.17474
G1 X119.172 Y107.793 E-.17454
G1 X119.402 Y107.809 E-.08762
G1 X119.753 Y107.862 E-.13489
; WIPE_END
G1 E-.04 F1800
G1 X118.448 Y115.382 Z5 F36000
G1 X116.977 Y123.867 Z5
G1 Z4.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X116.994 Y123.858 E.00065
G3 X118.686 Y123.408 I2.007 J4.141 E.05843
G3 X119.187 Y123.401 I.321 J5.038 E.01663
G3 X116.555 Y124.101 I-.187 J4.598 E.86735
G1 X116.924 Y123.897 E.01399
G1 X117.148 Y124.22 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X117.166 Y124.211 E.00062
G3 X118.713 Y123.8 I1.835 J3.788 E.04949
G3 X119.172 Y123.793 I.293 J4.614 E.01412
G3 X116.764 Y124.433 I-.172 J4.206 E.73493
G1 X117.095 Y124.249 E.01165
; WIPE_START
M204 S10000
G1 X117.166 Y124.211 E-.03044
G1 X117.376 Y124.116 E-.08758
G1 X117.809 Y123.962 E-.17477
G1 X118.256 Y123.856 E-.17465
G1 X118.713 Y123.8 E-.17477
G1 X119.023 Y123.795 E-.11779
; WIPE_END
G1 E-.04 F1800
G1 X118.836 Y131.426 Z5 F36000
G1 X118.415 Y148.564 Z5
G1 Z4.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X117.941 Y148.477 E.016
G3 X118.686 Y139.408 I1.059 J-4.478 E.43363
G3 X119.187 Y139.401 I.321 J5.038 E.01663
G3 X118.475 Y148.57 I-.187 J4.598 E.4908
G1 X118.357 Y148.156 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.031 Y148.096 E.01018
G3 X118.713 Y139.8 I.969 J-4.096 E.36746
G3 X119.172 Y139.793 I.293 J4.614 E.01412
G3 X118.484 Y148.177 I-.172 J4.206 E.41695
G1 X118.416 Y148.165 E.0021
; WIPE_START
M204 S10000
G1 X118.031 Y148.096 E-.14866
G1 X117.59 Y147.967 E-.17468
G1 X117.166 Y147.79 E-.17449
G1 X116.962 Y147.684 E-.08767
G1 X116.573 Y147.44 E-.17451
; WIPE_END
G1 E-.04 F1800
G1 X124.176 Y146.773 Z5 F36000
G1 X141.425 Y145.26 Z5
G1 Z4.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.269 Y145.717 E.01601
G3 X136.686 Y139.408 I-4.269 J-1.718 E.65044
G3 X137.187 Y139.401 I.321 J5.038 E.01663
G3 X141.442 Y145.203 I-.187 J4.598 E.27397
G1 X141.034 Y145.194 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X140.905 Y145.571 E.01223
G3 X136.713 Y139.8 I-3.905 J-1.572 E.55117
G3 X137.172 Y139.793 I.293 J4.614 E.01412
G3 X141.053 Y145.136 I-.172 J4.206 E.23325
G1 X141.053 Y145.137 E.00005
; WIPE_START
M204 S10000
G1 X140.905 Y145.571 E-.174
G1 X140.711 Y145.988 E-.17474
G1 X140.472 Y146.381 E-.17467
G1 X140.192 Y146.745 E-.17474
G1 X140.083 Y146.866 E-.06185
; WIPE_END
G1 E-.04 F1800
G1 X141.013 Y139.29 Z5 F36000
G1 X142.398 Y128.019 Z5
G1 Z4.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.398 Y147.992 E.66257
G3 X137.992 Y152.398 I-4.403 J.003 E.22959
G1 X118.008 Y152.398 E.66294
G3 X113.602 Y147.992 I-.003 J-4.403 E.22959
G1 X113.602 Y108.008 E1.32638
G3 X118.008 Y103.602 I4.401 J-.004 E.22961
G1 X138.187 Y103.607 E.66939
G3 X142.398 Y108.008 I-.199 J4.406 E.22303
G1 X142.398 Y127.959 E.66182
G1 X142.79 Y128.019 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X142.79 Y147.997 E.61388
G3 X137.997 Y152.79 I-4.795 J-.002 E.23132
G1 X118.003 Y152.79 E.61436
G3 X113.21 Y147.997 I.002 J-4.795 E.23132
G1 X113.21 Y108.003 E1.2289
G3 X118.003 Y103.21 I4.793 J0 E.23134
G1 X138.205 Y103.215 E.62074
G3 X142.79 Y108.003 I-.218 J4.798 E.22482
G1 X142.79 Y127.959 E.61318
M204 S10000
G1 X141.985 Y127.447 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.481063
G1 F14378.869
G1 X141.966 Y127.169 E.00995
; LINE_WIDTH: 0.521848
G1 F13154.392
G1 X141.92 Y126.703 E.01829
G1 X142.006 Y126.53 F36000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4201
G1 F15000
G1 X141.156 Y125.679 E.03697
G1 X142.234 Y124.091 F36000
G1 F15000
G1 X122.08 Y103.936 E.87605
G1 X121.546 Y103.936 E.0164
G1 X142.065 Y124.455 E.89187
G1 X142.065 Y124.988 E.01639
G1 X121.013 Y103.936 E.91506
G1 X120.479 Y103.936 E.0164
G1 X142.065 Y125.522 E.93825
G1 X142.065 Y126.055 E.01639
G1 X119.945 Y103.936 E.96144
G1 X119.412 Y103.936 E.0164
G1 X138.943 Y123.467 E.84896
G2 X138.147 Y123.204 I-1.71 J3.844 E.02581
G1 X118.878 Y103.936 E.83755
G1 X118.345 Y103.935 E.0164
G1 X137.507 Y123.097 E.8329
G2 X136.948 Y123.072 I-.397 J2.534 E.01724
G1 X117.821 Y103.945 E.83138
G2 X117.343 Y104 I-.006 J2.019 E.01482
G1 X120.726 Y107.383 E.14703
G2 X119.979 Y107.169 I-1.391 J3.452 E.02392
G1 X116.901 Y104.092 E.13375
G2 X116.506 Y104.23 I.386 J1.751 E.01291
G1 X119.359 Y107.083 E.12403
G2 X118.816 Y107.073 I-.316 J2.468 E.01673
G1 X116.133 Y104.391 E.1166
G1 X115.802 Y104.593 E.01193
G1 X118.326 Y107.117 E.10972
G2 X117.877 Y107.201 I.157 J2.088 E.01408
G1 X115.491 Y104.815 E.1037
G1 X115.199 Y105.057 E.01165
G1 X117.459 Y107.317 E.09825
G2 X117.068 Y107.459 I.67 J2.454 E.01281
G1 X114.939 Y105.33 E.09254
G2 X114.708 Y105.633 I1.176 J1.134 E.01173
G1 X116.71 Y107.634 E.08699
G2 X116.367 Y107.825 I.707 J1.668 E.01207
G1 X114.498 Y105.956 E.08126
G1 X114.309 Y106.301 E.01208
G1 X116.055 Y108.046 E.07586
G2 X115.756 Y108.281 I1.281 J1.935 E.01169
G1 X114.157 Y106.682 E.06951
G1 X114.044 Y107.103 E.01339
G1 X115.485 Y108.544 E.06265
G2 X115.231 Y108.823 I1.143 J1.297 E.01163
G1 X113.963 Y107.555 E.05513
G2 X113.935 Y108.06 I8.261 J.702 E.01558
G1 X114.993 Y109.119 E.04599
G2 X114.784 Y109.443 I1.964 J1.498 E.01187
G1 X113.935 Y108.594 E.03689
G1 X113.935 Y109.127 E.0164
G1 X114.591 Y109.783 E.02847
G2 X114.428 Y110.154 I1.645 J.94 E.01248
G1 X113.936 Y109.661 E.02142
G1 X113.936 Y110.194 E.0164
G1 X114.307 Y110.566 E.01614
G1 X114.082 Y110.706 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.53133
G1 F12899.006
G1 X114.043 Y111.071 E.01462
; LINE_WIDTH: 0.497747
G1 F13851.428
G1 X114.023 Y111.322 E.00931
; LINE_WIDTH: 0.448334
G1 F15000
G1 X114.001 Y112.133 E.02682
G1 X114.024 Y112.69 E.01841
; LINE_WIDTH: 0.50177
G1 F13729.986
G1 X114.047 Y112.966 E.01034
; LINE_WIDTH: 0.533478
G1 F12842.53
G1 X114.082 Y113.294 E.01319
G1 X121.035 Y123.694 F36000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4201
G1 F15000
G1 X113.936 Y116.596 E.30853
G1 X113.936 Y117.13 E.0164
G1 X119.976 Y123.169 E.2625
G2 X119.356 Y123.083 I-.7 J2.777 E.01925
G1 X113.937 Y117.663 E.23558
G1 X113.937 Y118.197 E.0164
G1 X118.813 Y123.073 E.21198
G2 X118.324 Y123.117 I-.044 J2.258 E.01513
G1 X113.937 Y118.73 E.1907
G1 X113.937 Y119.264 E.0164
G1 X117.875 Y123.201 E.17117
G2 X117.457 Y123.318 I.321 J1.961 E.01334
G1 X113.937 Y119.797 E.15302
G1 X113.937 Y120.331 E.0164
G1 X117.066 Y123.46 E.13602
G2 X116.708 Y123.635 I.884 J2.257 E.01227
G1 X113.937 Y120.864 E.12045
G1 X113.937 Y121.397 E.0164
G1 X116.366 Y123.826 E.10558
G1 X116.053 Y124.047 E.01176
G1 X113.937 Y121.931 E.09198
G1 X113.937 Y122.464 E.0164
G1 X115.759 Y124.286 E.0792
G2 X115.481 Y124.541 I1.412 J1.821 E.01162
G1 X113.937 Y122.998 E.06709
G1 X113.937 Y123.531 E.0164
G1 X115.23 Y124.824 E.05619
G2 X114.992 Y125.12 I1.575 J1.508 E.01168
G1 X113.937 Y124.065 E.04586
G1 X113.937 Y124.598 E.0164
G1 X114.783 Y125.444 E.03676
G1 X114.59 Y125.784 E.01202
G1 X113.938 Y125.132 E.02835
G1 X113.938 Y125.665 E.0164
G1 X114.428 Y126.155 E.0213
G2 X114.336 Y126.398 I1.062 J.537 E.00799
G1 X114.113 Y126.374 E.0069
G1 X113.768 Y126.029 E.01501
G1 X114.082 Y126.706 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.53133
G1 F12899.004
G1 X114.043 Y127.071 E.01462
; LINE_WIDTH: 0.497747
G1 F13851.428
G1 X114.023 Y127.322 E.00931
; LINE_WIDTH: 0.448333
G1 F15000
G1 X114.001 Y128.133 E.02682
G1 X114.024 Y128.69 E.01841
; LINE_WIDTH: 0.50177
G1 F13729.986
G1 X114.047 Y128.966 E.01034
; LINE_WIDTH: 0.533488
G1 F12842.268
G1 X114.083 Y129.294 E.01319
; WIPE_START
G1 X114.047 Y128.966 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X121.668 Y128.551 Z5 F36000
G1 X141.985 Y127.447 Z5
G1 Z4.6
G1 E.8 F1800
; LINE_WIDTH: 0.443158
G1 F15000
G1 X142 Y128.005 E.0182
G1 X141.984 Y128.566 E.0183
; LINE_WIDTH: 0.480908
G1 F14383.974
G1 X141.967 Y128.815 E.00891
; LINE_WIDTH: 0.520578
G1 F13189.374
G1 X141.921 Y129.297 E.01885
G1 X141.718 Y129.442 F36000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4201
G1 F15000
G1 X142.065 Y129.789 E.01507
G1 X142.065 Y130.322 E.01639
G1 X141.581 Y129.838 E.02104
G3 X141.411 Y130.202 I-1.756 J-.597 E.01236
G1 X142.065 Y130.856 E.0284
G1 X142.065 Y131.389 E.01639
G1 X141.221 Y130.545 E.03668
G3 X141.013 Y130.871 I-2.084 J-1.101 E.01189
G1 X142.065 Y131.923 E.04572
G1 X142.065 Y132.456 E.01639
G1 X140.776 Y131.168 E.05599
G3 X140.526 Y131.451 I-1.416 J-1.001 E.01164
G1 X142.065 Y132.989 E.06688
G1 X142.065 Y133.523 E.01639
G1 X140.25 Y131.708 E.07887
G3 X139.954 Y131.945 I-1.229 J-1.233 E.01169
G1 X142.065 Y134.056 E.09175
G1 X142.065 Y134.59 E.01639
G1 X139.642 Y132.167 E.1053
G3 X139.301 Y132.359 I-1.338 J-1.979 E.01205
G1 X142.065 Y135.123 E.12014
G1 X142.065 Y135.656 E.01639
G1 X138.943 Y132.535 E.13567
G3 X138.553 Y132.678 I-1.064 J-2.307 E.0128
G1 X142.065 Y136.19 E.15265
G1 X142.065 Y136.723 E.01639
G1 X138.139 Y132.797 E.17064
G3 X137.693 Y132.885 I-.621 J-1.986 E.014
G1 X142.065 Y137.257 E.19003
G1 X142.065 Y137.79 E.01639
G1 X137.206 Y132.932 E.21118
G1 X136.666 Y132.925 E.01661
G1 X142.065 Y138.323 E.23467
G1 X142.065 Y138.857 E.01639
G1 X136.047 Y132.839 E.26156
G3 X135.31 Y132.636 I.914 J-4.741 E.02353
G1 X142.065 Y139.39 E.29361
G1 X142.065 Y139.924 E.01639
G1 X130.887 Y128.746 E.48586
G1 X130.887 Y128.212 E.01639
G1 X132.364 Y129.689 E.06419
G3 X132.165 Y128.957 I3.235 J-1.27 E.02335
G1 X130.887 Y127.679 E.05556
G1 X130.887 Y127.146 E.01639
G1 X132.083 Y128.341 E.05198
G3 X132.071 Y127.797 I3.655 J-.348 E.01676
G1 X130.887 Y126.612 E.05149
G1 X130.887 Y126.079 E.01639
G1 X132.114 Y127.306 E.05335
G1 X132.201 Y126.859 E.01399
G1 X130.887 Y125.545 E.0571
G1 X130.887 Y125.012 E.01639
G1 X132.321 Y126.447 E.06236
G3 X132.469 Y126.061 I1.831 J.478 E.01273
G1 X130.887 Y124.479 E.06876
G1 X130.887 Y123.945 E.01639
G1 X132.637 Y125.696 E.07608
G3 X132.837 Y125.362 I2.138 J1.05 E.01197
G1 X130.887 Y123.412 E.08475
G1 X130.887 Y122.878 E.01639
G1 X133.052 Y125.043 E.0941
G1 X133.291 Y124.749 E.01165
G1 X130.887 Y122.345 E.1045
G1 X130.887 Y121.812 E.01639
G1 X133.548 Y124.473 E.11568
G1 X133.831 Y124.223 E.01161
G1 X130.887 Y121.278 E.12799
G1 X130.887 Y120.745 E.01639
G1 X134.133 Y123.991 E.1411
G3 X134.452 Y123.777 I1.138 J1.352 E.01184
G1 X130.887 Y120.211 E.15498
G1 X130.887 Y119.678 E.01639
G1 X134.796 Y123.587 E.1699
G3 X135.164 Y123.422 I1.825 J3.584 E.01241
G1 X123.929 Y112.186 E.48837
G2 X123.919 Y111.643 I-2.477 J-.228 E.01672
G1 X135.558 Y123.282 E.50589
G3 X135.985 Y123.175 I.699 J1.894 E.01355
G1 X123.836 Y111.027 E.52804
G2 X123.619 Y110.277 I-5.863 J1.289 E.02403
G1 X136.597 Y123.255 E.56411
G1 X132.683 Y114.006 F36000
G1 F15000
G1 X122.613 Y103.936 E.43769
G1 X123.147 Y103.936 E.0164
M73 P79 R3
G1 X132.165 Y112.954 E.39197
G3 X132.082 Y112.339 I2.773 J-.683 E.01912
G1 X123.68 Y103.937 E.36522
G1 X124.214 Y103.937 E.0164
G1 X132.072 Y111.795 E.34155
G1 X132.115 Y111.304 E.01513
G1 X124.747 Y103.937 E.32023
G1 X125.281 Y103.937 E.0164
G1 X132.201 Y110.857 E.30079
G3 X132.322 Y110.445 I1.936 J.345 E.01323
G1 X125.814 Y103.937 E.28287
G1 X126.348 Y103.937 E.0164
G1 X132.47 Y110.059 E.26609
G3 X132.638 Y109.694 I2.307 J.844 E.01237
G1 X126.881 Y103.937 E.25022
G1 X127.415 Y103.937 E.0164
G1 X132.838 Y109.36 E.2357
G3 X133.053 Y109.042 I1.554 J.819 E.01183
G1 X127.948 Y103.938 E.22187
G1 X128.482 Y103.938 E.0164
G1 X133.292 Y108.748 E.20908
G3 X133.554 Y108.476 I1.369 J1.058 E.01162
G1 X129.016 Y103.938 E.19727
G1 X129.549 Y103.938 E.0164
G1 X133.83 Y108.219 E.18608
G3 X134.134 Y107.99 I1.547 J1.736 E.01172
G1 X130.083 Y103.938 E.17612
G1 X130.616 Y103.938 E.0164
G1 X134.454 Y107.776 E.16681
G1 X134.797 Y107.586 E.01206
G1 X131.15 Y103.938 E.15854
G1 X131.683 Y103.938 E.0164
G1 X135.166 Y107.421 E.15138
G1 X135.559 Y107.281 E.01284
G1 X132.217 Y103.939 E.14529
G1 X132.75 Y103.939 E.0164
G1 X135.987 Y107.175 E.14067
G3 X136.447 Y107.102 I.562 J2.06 E.01436
G1 X133.284 Y103.939 E.1375
G1 X133.817 Y103.939 E.0164
G1 X136.95 Y107.071 E.13616
G3 X137.509 Y107.098 I.161 J2.561 E.01725
G1 X134.351 Y103.939 E.13729
G1 X134.884 Y103.939 E.0164
G1 X138.15 Y107.205 E.14195
G3 X138.947 Y107.469 I-.923 J4.129 E.02584
G1 X135.418 Y103.939 E.15341
G1 X135.952 Y103.939 E.0164
G1 X142.065 Y110.053 E.26572
G1 X142.065 Y109.519 E.01639
G1 X136.485 Y103.94 E.24253
G1 X137.019 Y103.94 E.0164
G1 X142.065 Y108.986 E.21933
G1 X142.065 Y108.452 E.01639
G1 X137.552 Y103.94 E.19614
G1 X138.086 Y103.94 E.0164
G1 X142.06 Y107.914 E.17275
G2 X142.004 Y107.325 I-3.098 J-.004 E.01821
G1 X138.678 Y103.999 E.14456
G3 X139.402 Y104.189 I-.619 J3.828 E.02303
G1 X142.076 Y106.864 E.11624
G1 X141.153 Y109.674 F36000
G1 F15000
G1 X142.008 Y110.53 E.03719
G1 X141.92 Y110.703 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.52185
G1 F13154.338
G1 X141.966 Y111.169 E.01829
; LINE_WIDTH: 0.481063
G1 F14378.876
G1 X141.985 Y111.447 E.00995
; LINE_WIDTH: 0.443158
G1 F15000
G1 X142 Y112.005 E.01821
G1 X141.984 Y112.566 E.0183
; LINE_WIDTH: 0.480908
G1 F14383.974
G1 X141.967 Y112.815 E.00891
; LINE_WIDTH: 0.520586
G1 F13189.153
G1 X141.921 Y113.297 E.01885
G1 X142.234 Y113.956 F36000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4201
G1 F15000
G1 X141.909 Y113.631 E.01414
G1 X141.659 Y113.607 E.00771
G1 X141.581 Y113.837 E.00745
G1 X142.065 Y114.32 E.02101
G1 X142.065 Y114.853 E.01639
G1 X141.412 Y114.201 E.02837
G3 X141.222 Y114.544 I-1.661 J-.697 E.01208
G1 X142.065 Y115.387 E.03664
G1 X142.065 Y115.92 E.01639
G1 X141.014 Y114.869 E.04567
G3 X140.778 Y115.166 I-1.921 J-1.285 E.01168
G1 X142.065 Y116.454 E.05595
G1 X142.065 Y116.987 E.01639
G1 X140.527 Y115.45 E.06682
G1 X140.252 Y115.707 E.0116
G1 X142.065 Y117.52 E.07881
G1 X142.065 Y118.054 E.01639
G1 X139.96 Y115.949 E.09148
G3 X139.641 Y116.163 I-1.461 J-1.838 E.01183
G1 X142.065 Y118.587 E.10537
G1 X142.065 Y119.121 E.01639
G1 X139.302 Y116.358 E.12008
G3 X138.945 Y116.534 I-1.252 J-2.086 E.01225
G1 X142.065 Y119.654 E.1356
G1 X142.065 Y120.187 E.01639
G1 X138.554 Y116.677 E.15258
G3 X138.141 Y116.797 I-.753 J-1.828 E.01326
G1 X142.065 Y120.721 E.17056
G1 X142.065 Y121.254 E.01639
G1 X137.695 Y116.885 E.18993
G1 X137.208 Y116.931 E.01503
G1 X142.065 Y121.788 E.21109
G1 X142.065 Y122.321 E.01639
G1 X136.668 Y116.925 E.23458
G3 X136.046 Y116.836 I.226 J-3.818 E.01931
G1 X142.065 Y122.854 E.26159
G1 X142.065 Y123.388 E.01639
G1 X134.998 Y116.321 E.30716
G1 X130.494 Y119.285 F36000
G1 F15000
G1 X123.884 Y112.675 E.28731
G3 X123.799 Y113.124 I-2.088 J-.164 E.01406
G1 X129.791 Y119.116 E.26045
G1 X129.258 Y119.116 E.01639
G1 X123.682 Y113.54 E.24235
G3 X123.539 Y113.93 I-1.848 J-.46 E.01279
G1 X128.724 Y119.116 E.22541
G1 X128.191 Y119.116 E.01639
G1 X123.369 Y114.293 E.20961
G3 X123.17 Y114.628 I-1.625 J-.736 E.01199
G1 X127.657 Y119.116 E.19505
G1 X127.124 Y119.116 E.01639
G1 X122.957 Y114.948 E.18114
G3 X122.715 Y115.24 I-1.89 J-1.323 E.01166
G1 X126.591 Y119.116 E.16847
G1 X126.057 Y119.116 E.01639
G1 X122.457 Y115.515 E.15649
G1 X122.181 Y115.773 E.0116
G1 X125.524 Y119.116 E.14529
G1 X125.316 Y119.116 E.00638
G1 X125.153 Y119.279 E.00708
G1 X121.879 Y116.004 E.14232
G1 X121.559 Y116.217 E.01182
G1 X125.113 Y119.772 E.15449
G1 X125.113 Y120.305 E.01639
G1 X121.213 Y116.405 E.16954
G3 X120.849 Y116.575 I-1.218 J-2.13 E.01235
G1 X125.113 Y120.839 E.18534
G1 X125.113 Y121.372 E.01639
G1 X120.452 Y116.711 E.20261
G3 X120.028 Y116.82 I-.713 J-1.879 E.01348
G1 X125.113 Y121.905 E.22103
G1 X125.113 Y122.439 E.01639
G1 X119.571 Y116.897 E.2409
G3 X119.071 Y116.93 I-.403 J-2.26 E.01543
G1 X125.113 Y122.972 E.26263
G1 X125.113 Y123.506 E.01639
G1 X118.518 Y116.91 E.28668
G3 X117.881 Y116.807 I.312 J-3.926 E.01986
G1 X125.113 Y124.039 E.31437
G1 X125.113 Y124.572 E.01639
G1 X117.08 Y116.54 E.34916
G3 X114.46 Y113.919 I1.921 J-4.541 E.11675
G1 X114.161 Y113.62 E.013
G1 X113.936 Y113.645 E.00696
G1 X113.936 Y113.929 E.00872
G1 X125.113 Y125.106 E.48583
G1 X125.113 Y125.639 E.01639
G1 X113.936 Y114.462 E.48582
G1 X113.936 Y114.996 E.0164
G1 X125.113 Y126.173 E.48582
G1 X125.113 Y126.706 E.01639
G1 X113.936 Y115.529 E.48582
G1 X113.936 Y116.063 E.0164
G1 X125.113 Y127.239 E.48582
G1 X125.113 Y127.773 E.01639
G1 X123.621 Y126.281 E.06487
G3 X123.837 Y127.03 I-5.666 J2.04 E.02399
G1 X125.113 Y128.306 E.05547
G1 X125.113 Y128.84 E.01639
G1 X123.919 Y127.646 E.05189
G3 X123.929 Y128.189 I-2.467 J.313 E.01671
G1 X125.113 Y129.373 E.05149
G1 X125.113 Y129.907 E.01639
G1 X123.884 Y128.677 E.05343
G3 X123.799 Y129.126 I-2.089 J-.165 E.01405
G1 X125.113 Y130.44 E.05713
G1 X125.113 Y130.973 E.01639
G1 X123.682 Y129.542 E.06223
G3 X123.538 Y129.931 I-1.846 J-.46 E.01279
G1 X125.113 Y131.507 E.06848
G1 X125.113 Y132.04 E.01639
G1 X123.368 Y130.295 E.07586
G3 X123.169 Y130.63 I-1.625 J-.738 E.01199
G1 X125.113 Y132.574 E.08449
G1 X125.113 Y133.107 E.01639
G1 X122.956 Y130.949 E.09378
G3 X122.714 Y131.241 I-1.888 J-1.322 E.01166
G1 X125.113 Y133.64 E.1043
G1 X125.113 Y134.174 E.01639
G1 X122.456 Y131.516 E.11551
G1 X122.18 Y131.774 E.0116
G1 X125.113 Y134.707 E.1275
G1 X125.113 Y135.241 E.01639
G1 X121.876 Y132.004 E.1407
G3 X121.558 Y132.219 I-1.472 J-1.826 E.01182
G1 X125.113 Y135.774 E.15451
G1 X125.113 Y136.308 E.01639
G1 X121.211 Y132.405 E.16961
G3 X120.847 Y132.575 I-1.216 J-2.129 E.01235
G1 X132.071 Y143.799 E.48786
G1 X132.114 Y143.308 E.01514
G1 X125.69 Y136.884 E.27921
G1 X126.224 Y136.884 E.01639
G1 X132.2 Y142.861 E.25978
G3 X132.321 Y142.448 I1.94 J.344 E.01324
G1 X126.757 Y136.884 E.24185
G1 X127.29 Y136.884 E.01639
G1 X132.468 Y142.062 E.22506
G3 X132.636 Y141.697 I2.306 J.842 E.01237
G1 X127.824 Y136.884 E.20919
G1 X128.357 Y136.884 E.01639
G1 X132.836 Y141.363 E.19467
G3 X133.051 Y141.045 I1.556 J.818 E.01183
G1 X128.891 Y136.884 E.18082
G1 X129.424 Y136.884 E.01639
G1 X133.29 Y140.75 E.16804
G3 X133.552 Y140.479 I1.37 J1.056 E.01162
G1 X129.957 Y136.884 E.15622
G1 X130.491 Y136.884 E.01639
G1 X133.828 Y140.221 E.14504
G3 X134.132 Y139.992 I1.548 J1.735 E.01172
G1 X130.854 Y136.714 E.14247
G1 X130.887 Y136.681 E.00143
G1 X130.887 Y136.214 E.01437
G1 X134.451 Y139.778 E.15491
G1 X134.794 Y139.588 E.01206
G1 X130.887 Y135.68 E.16984
G1 X130.887 Y135.147 E.01639
G1 X135.162 Y139.422 E.18584
G1 X135.556 Y139.283 E.01284
G1 X130.887 Y134.613 E.20295
G1 X130.887 Y134.08 E.01639
G1 X135.983 Y139.176 E.2215
G3 X136.443 Y139.103 I.564 J2.06 E.01435
G1 X130.887 Y133.547 E.2415
G1 X130.887 Y133.013 E.01639
G1 X136.945 Y139.072 E.26334
G3 X137.504 Y139.097 I.163 J2.558 E.01723
G1 X130.887 Y132.48 E.28763
G1 X130.887 Y131.946 E.01639
G1 X138.144 Y139.204 E.31545
G3 X138.94 Y139.466 I-.905 J4.087 E.02578
G1 X130.887 Y131.413 E.35002
G1 X130.887 Y130.88 E.01639
G1 X142.065 Y142.057 E.48586
G1 X142.065 Y142.354 E.00911
G1 X141.849 Y142.375 E.00667
G1 X141.158 Y141.685 E.03001
G1 X141.92 Y142.703 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.52184
G1 F13154.608
G1 X141.966 Y143.169 E.01829
; LINE_WIDTH: 0.481062
G1 F14378.902
G1 X141.985 Y143.447 E.00995
; LINE_WIDTH: 0.443158
G1 F15000
G1 X142 Y144.005 E.0182
G1 X141.984 Y144.566 E.0183
; LINE_WIDTH: 0.480908
G1 F14383.974
G1 X141.967 Y144.815 E.00891
; LINE_WIDTH: 0.520586
G1 F13189.153
G1 X141.921 Y145.297 E.01885
G1 X142.234 Y145.961 F36000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4201
G1 F15000
G1 X141.904 Y145.63 E.01437
G1 X141.666 Y145.608 E.00735
G1 X141.575 Y145.835 E.00752
G1 X142.065 Y146.325 E.0213
G1 X142.065 Y146.858 E.01639
G1 X141.411 Y146.204 E.02843
G1 X141.225 Y146.551 E.01211
G1 X142.065 Y147.392 E.03652
G1 X142.065 Y147.925 E.01639
G1 X141.01 Y146.87 E.04584
G1 X140.778 Y147.172 E.01169
G1 X142.039 Y148.433 E.0548
G3 X141.959 Y148.886 I-1.936 J-.109 E.01418
G1 X140.522 Y147.449 E.06248
G3 X140.248 Y147.709 I-1.321 J-1.115 E.01162
G1 X141.846 Y149.307 E.06946
G3 X141.696 Y149.69 I-11.016 J-4.108 E.01265
G1 X139.958 Y147.952 E.07554
G3 X139.638 Y148.165 I-1.133 J-1.352 E.01185
G1 X141.507 Y150.035 E.08126
G3 X141.298 Y150.358 I-1.232 J-.568 E.0119
G1 X139.299 Y148.36 E.08687
G3 X138.941 Y148.535 I-1.296 J-2.194 E.01227
G1 X141.069 Y150.663 E.0925
G1 X140.809 Y150.937 E.0116
G1 X138.551 Y148.678 E.09815
G3 X138.137 Y148.798 I-.75 J-1.823 E.01327
G1 X140.517 Y151.178 E.10346
G3 X140.211 Y151.405 I-1.103 J-1.17 E.01175
G1 X137.691 Y148.885 E.10953
G1 X137.204 Y148.932 E.01503
G1 X139.87 Y151.598 E.11589
G1 X139.511 Y151.772 E.01227
G1 X136.663 Y148.924 E.1238
G3 X136.041 Y148.835 I.23 J-3.829 E.01934
G1 X139.107 Y151.902 E.13328
G3 X138.67 Y151.998 I-.553 J-1.473 E.01381
G1 X134.99 Y148.318 E.15995
; WIPE_START
G1 X136.404 Y149.732 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X132.268 Y144.53 Z5 F36000
G1 Z4.6
G1 E.8 F1800
G1 F15000
G1 X120.45 Y132.711 E.51371
G3 X120.026 Y132.821 I-.712 J-1.881 E.01348
G1 X132.166 Y144.96 E.52766
G2 X132.365 Y145.693 I3.436 J-.54 E.02337
G1 X119.569 Y132.897 E.55619
G3 X119.069 Y132.93 I-.402 J-2.26 E.01543
G1 X138.193 Y152.055 E.83128
G3 X137.67 Y152.065 I-.366 J-5.545 E.0161
G1 X118.511 Y132.906 E.83277
G3 X117.869 Y132.797 I.173 J-2.978 E.02005
G1 X137.136 Y152.065 E.83749
G1 X136.603 Y152.065 E.01639
G1 X117.076 Y132.538 E.84876
G3 X114.462 Y129.924 I1.925 J-4.54 E.11647
G1 X114.159 Y129.621 E.01317
G1 X113.938 Y129.645 E.00683
G1 X113.938 Y129.933 E.00886
G1 X136.07 Y152.065 E.96198
G1 X135.536 Y152.065 E.01639
G1 X113.938 Y130.467 E.93879
G1 X113.938 Y131 E.0164
G1 X135.003 Y152.065 E.9156
G1 X134.469 Y152.065 E.01639
G1 X113.938 Y131.534 E.89241
G1 X113.938 Y132.067 E.0164
G1 X133.936 Y152.065 E.86922
G1 X133.403 Y152.065 E.01639
G1 X123.622 Y142.285 E.4251
G3 X123.838 Y143.033 I-5.684 J2.039 E.02395
G1 X132.869 Y152.065 E.39257
G1 X132.336 Y152.065 E.01639
G1 X123.92 Y143.649 E.36581
G3 X123.929 Y144.191 I-2.465 J.312 E.01671
G1 X131.802 Y152.065 E.34224
G1 X131.269 Y152.065 E.01639
G1 X123.884 Y144.68 E.32101
G3 X123.798 Y145.128 I-2.087 J-.166 E.01405
G1 X130.735 Y152.065 E.30153
G1 X130.202 Y152.065 E.01639
G1 X123.686 Y145.548 E.28325
G3 X123.536 Y145.932 I-2.414 J-.724 E.01267
G1 X129.669 Y152.065 E.26658
G1 X129.135 Y152.065 E.01639
M73 P80 R3
G1 X123.363 Y146.293 E.25089
G3 X123.172 Y146.635 I-2.177 J-.994 E.01206
G1 X128.602 Y152.065 E.23602
G1 X128.068 Y152.065 E.01639
G1 X122.951 Y146.947 E.22243
G3 X122.716 Y147.246 I-1.48 J-.923 E.0117
G1 X127.535 Y152.065 E.20946
G1 X127.002 Y152.065 E.01639
G1 X122.455 Y147.518 E.19763
G3 X122.174 Y147.771 I-1.293 J-1.155 E.01163
G1 X126.468 Y152.065 E.18665
G1 X125.935 Y152.065 E.01639
G1 X121.876 Y148.006 E.17641
G1 X121.556 Y148.219 E.01182
G1 X125.401 Y152.065 E.16714
G1 X124.868 Y152.065 E.01639
G1 X121.21 Y148.407 E.15901
G3 X120.846 Y148.576 I-1.261 J-2.236 E.01235
G1 X124.335 Y152.065 E.15165
G1 X123.801 Y152.065 E.01639
G1 X120.448 Y148.712 E.14574
G3 X120.024 Y148.821 I-.71 J-1.875 E.01349
G1 X123.268 Y152.065 E.14098
G1 X122.734 Y152.065 E.01639
G1 X119.567 Y148.897 E.13769
G3 X119.066 Y148.93 I-.401 J-2.264 E.01544
G1 X122.201 Y152.065 E.13625
G1 X121.667 Y152.065 E.01639
G1 X118.512 Y148.91 E.13713
G3 X117.875 Y148.805 I.315 J-3.93 E.01988
G1 X121.134 Y152.065 E.14167
G1 X120.601 Y152.065 E.01639
G1 X117.072 Y148.536 E.15337
G3 X114.464 Y145.928 I1.929 J-4.538 E.1162
G1 X114.157 Y145.621 E.01335
G1 X113.94 Y145.645 E.0067
G1 X113.94 Y145.938 E.00901
G1 X120.067 Y152.065 E.26632
G1 X119.534 Y152.065 E.01639
G1 X113.94 Y146.471 E.24313
G1 X113.94 Y147.005 E.0164
G1 X119 Y152.065 E.21994
G1 X118.467 Y152.065 E.01639
G1 X113.94 Y147.538 E.19675
G1 X113.94 Y148.072 E.0164
G1 X117.929 Y152.061 E.17339
G3 X117.342 Y152.007 I-.012 J-3.09 E.01816
G1 X113.997 Y148.661 E.1454
G1 X114.01 Y148.769 E.00334
G1 X114.178 Y149.376 E.01936
G1 X116.609 Y151.807 E.10568
G1 X116.312 Y151.696 E.00976
G3 X115.342 Y151.074 I1.682 J-3.685 E.03554
G1 X114.295 Y150.026 E.04553
G1 X114.083 Y145.294 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533488
G1 F12842.268
G1 X114.047 Y144.966 E.01319
; LINE_WIDTH: 0.50177
G1 F13729.986
G1 X114.024 Y144.69 E.01034
; LINE_WIDTH: 0.448334
G1 F15000
G1 X114.001 Y144.133 E.01841
G1 X114.023 Y143.322 E.02682
; LINE_WIDTH: 0.497747
G1 F13851.428
G1 X114.043 Y143.071 E.00931
; LINE_WIDTH: 0.53133
G1 F12899.006
G1 X114.082 Y142.706 E.01462
G1 X113.77 Y142.034 F36000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4201
G1 F15000
G1 X114.111 Y142.374 E.0148
G1 X114.336 Y142.398 E.00698
G3 X114.427 Y142.157 I1.144 J.292 E.00793
G1 X113.94 Y141.67 E.02118
G1 X113.94 Y141.136 E.0164
G1 X114.589 Y141.786 E.02822
G1 X114.782 Y141.446 E.01202
G1 X113.939 Y140.603 E.03664
G1 X113.939 Y140.069 E.0164
G1 X114.991 Y141.121 E.04573
G3 X115.229 Y140.825 I1.818 J1.215 E.01168
G1 X113.939 Y139.536 E.05605
G1 X113.939 Y139.002 E.0164
G1 X115.483 Y140.546 E.0671
G3 X115.754 Y140.283 I1.731 J1.51 E.01161
G1 X113.939 Y138.469 E.07886
G1 X113.939 Y137.935 E.0164
G1 X116.052 Y140.048 E.09183
G1 X116.365 Y139.827 E.01176
G1 X113.939 Y137.402 E.10543
G1 X113.939 Y136.868 E.0164
G1 X116.707 Y139.636 E.1203
G3 X117.065 Y139.461 I1.243 J2.082 E.01227
G1 X113.939 Y136.335 E.13586
G1 X113.939 Y135.801 E.0164
G1 X117.456 Y139.318 E.15286
G3 X117.873 Y139.202 I.739 J1.844 E.01334
G1 X113.939 Y135.268 E.17099
G1 X113.939 Y134.735 E.0164
G1 X118.322 Y139.118 E.19052
G3 X118.811 Y139.073 I.447 J2.213 E.01513
G1 X113.939 Y134.201 E.21178
G1 X113.939 Y133.668 E.0164
G1 X119.354 Y139.083 E.23537
G3 X119.973 Y139.168 I-.08 J2.861 E.01924
G1 X113.939 Y133.134 E.26228
G1 X113.938 Y132.601 E.0164
G1 X121.03 Y139.692 E.30822
G1 X125.505 Y134.81 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X125.505 Y133.181 E.05401
G1 X128.816 Y136.492 E.15533
G1 X127.184 Y136.492 E.05416
G1 X130.495 Y133.181 E.15533
G1 X130.495 Y130.495 E.08912
G1 X125.505 Y125.505 E.23406
G1 X125.505 Y122.819 E.08912
G1 X128.816 Y119.508 E.15533
G1 X127.184 Y119.508 E.05416
G1 X130.495 Y122.819 E.15533
G1 X130.495 Y125.505 E.08912
G1 X125.505 Y130.495 E.23406
G1 X125.505 Y128.866 E.05401
G1 X130.717 Y130.176 F36000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4201
G1 F15000
G1 X142.065 Y141.524 E.49324
G1 X142.065 Y140.991 E.01639
G1 X130.887 Y129.813 E.48586
G1 X130.887 Y129.279 E.01639
G1 X142.234 Y140.627 E.49324
; CHANGE_LAYER
; Z_HEIGHT: 4.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X140.82 Y139.213 E-.76
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L24
M991 S0 P23 ;notify layer change


G17
G3 Z5 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X141.351 Y129.48
G1 Z4.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.26 Y129.713 E.00832
G3 X136.686 Y123.408 I-4.266 J-1.716 E.65032
G1 X136.923 Y123.399 E.00788
G3 X141.421 Y129.239 I.07 J4.598 E.28366
G1 X141.368 Y129.422 E.00632
G1 X141.012 Y129.261 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X140.976 Y129.352 E.00301
G3 X136.713 Y123.8 I-3.983 J-1.355 E.55813
G1 X136.929 Y123.791 E.00665
G3 X141.1 Y128.911 I.064 J4.206 E.23331
G1 X141.027 Y129.203 E.00926
; WIPE_START
M204 S10000
G1 X140.976 Y129.352 E-.05993
G1 X140.814 Y129.782 E-.17456
G1 X140.597 Y130.187 E-.17475
G1 X140.337 Y130.567 E-.17486
G1 X140.183 Y130.755 E-.09238
G1 X140.031 Y130.914 E-.08351
; WIPE_END
G1 E-.04 F1800
G1 X140.523 Y123.297 Z5.2 F36000
G1 X141.35 Y110.5 Z5.2
G1 Z4.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.349 Y110.521 E.0007
G3 X136.686 Y107.408 I-4.356 J1.476 E.7585
G1 X136.923 Y107.399 E.00788
G3 X141.162 Y110.055 I.07 J4.598 E.17543
G1 X141.326 Y110.445 E.01404
G1 X141.024 Y110.781 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X141.101 Y111.089 E.00976
G3 X136.713 Y107.8 I-4.108 J.908 E.62864
G1 X136.929 Y107.791 E.00665
G3 X140.978 Y110.647 I.064 J4.206 E.1628
G1 X141.004 Y110.724 E.0025
; WIPE_START
M204 S10000
G1 X141.101 Y111.089 E-.14343
G1 X141.154 Y111.313 E-.08745
G1 X141.204 Y111.77 E-.17472
G1 X141.204 Y112.23 E-.17477
G1 X141.183 Y112.472 E-.09242
G1 X141.145 Y112.699 E-.08721
; WIPE_END
G1 E-.04 F1800
G1 X133.696 Y111.039 Z5.2 F36000
G1 X117.943 Y107.528 Z5.2
G1 Z4.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X118.187 Y107.469 E.00833
G3 X118.686 Y107.408 I.806 J4.528 E.01668
G1 X118.923 Y107.399 E.00788
G3 X117.698 Y107.584 I.07 J4.598 E.91725
G1 X117.884 Y107.541 E.00636
G1 X117.826 Y107.963 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.031 Y107.902 E.00657
G3 X118.713 Y107.8 I.962 J4.095 E.0212
G1 X118.929 Y107.791 E.00665
G3 X117.59 Y108.032 I.064 J4.206 E.77019
G1 X117.769 Y107.98 E.00572
; WIPE_START
M204 S10000
G1 X118.031 Y107.902 E-.10407
G1 X118.484 Y107.822 E-.17467
G1 X118.713 Y107.8 E-.08742
G1 X118.929 Y107.791 E-.08227
G1 X119.172 Y107.793 E-.09238
G1 X119.63 Y107.837 E-.17486
G1 X119.744 Y107.861 E-.04433
; WIPE_END
G1 E-.04 F1800
G1 X118.444 Y115.382 Z5.2 F36000
G1 X116.977 Y123.867 Z5.2
G1 Z4.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X116.993 Y123.856 E.00067
G3 X118.686 Y123.408 I2 J4.141 E.05843
G1 X118.923 Y123.399 E.00788
G3 X116.554 Y124.099 I.07 J4.598 E.87552
G1 X116.924 Y123.896 E.01401
G1 X117.167 Y124.21 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X117.375 Y124.114 E.00703
G3 X118.713 Y123.8 I1.618 J3.883 E.04242
G1 X118.929 Y123.791 E.00665
G3 X117.113 Y124.234 I.064 J4.206 E.75428
; WIPE_START
M204 S10000
G1 X117.375 Y124.114 E-.10928
G1 X117.809 Y123.962 E-.17476
G1 X118.256 Y123.856 E-.17471
G1 X118.713 Y123.8 E-.17477
G1 X118.929 Y123.791 E-.08228
G1 X119.045 Y123.792 E-.0442
; WIPE_END
G1 E-.04 F1800
G1 X118.791 Y131.42 Z5.2 F36000
G1 X118.221 Y148.534 Z5.2
G1 Z4.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X118.202 Y148.527 E.00069
G3 X118.686 Y139.408 I.792 J-4.53 E.44266
G1 X118.923 Y139.399 E.00788
G3 X118.686 Y148.585 I.07 J4.598 E.49176
G1 X118.281 Y148.541 E.01354
G1 X118.353 Y148.156 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X118.27 Y148.141 E.00257
G3 X118.713 Y139.8 I.723 J-4.144 E.37514
G1 X118.929 Y139.791 E.00665
G3 X118.713 Y148.195 I.064 J4.206 E.41669
G1 X118.412 Y148.162 E.0093
; WIPE_START
M204 S10000
G1 X118.27 Y148.141 E-.05453
G1 X118.031 Y148.097 E-.09234
G1 X117.59 Y147.967 E-.17482
G1 X117.375 Y147.884 E-.0875
G1 X116.962 Y147.684 E-.17466
G1 X116.572 Y147.439 E-.17478
G1 X116.569 Y147.437 E-.00138
; WIPE_END
G1 E-.04 F1800
G1 X124.178 Y146.836 Z5.2 F36000
G1 X141.351 Y145.48 Z5.2
G1 Z4.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X141.26 Y145.713 E.00832
G3 X136.686 Y139.408 I-4.266 J-1.716 E.65032
G1 X136.923 Y139.399 E.00788
G3 X141.421 Y145.239 I.07 J4.598 E.28366
G1 X141.368 Y145.422 E.00632
G1 X141.032 Y145.191 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X140.976 Y145.352 E.00524
G3 X136.713 Y139.8 I-3.983 J-1.355 E.55813
G1 X136.929 Y139.791 E.00665
G3 X141.1 Y144.911 I.064 J4.206 E.23331
G1 X141.046 Y145.133 E.00703
; WIPE_START
M204 S10000
G1 X140.976 Y145.352 E-.0875
G1 X140.814 Y145.782 E-.17456
G1 X140.597 Y146.187 E-.17475
G1 X140.337 Y146.567 E-.17486
G1 X140.183 Y146.755 E-.09238
G1 X140.081 Y146.861 E-.05595
; WIPE_END
G1 E-.04 F1800
G1 X141.012 Y139.286 Z5.2 F36000
G1 X142.398 Y128.019 Z5.2
G1 Z4.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.398 Y147.992 E.66255
G3 X137.992 Y152.398 I-4.401 J.004 E.22961
G1 X118.008 Y152.398 E.66294
G3 X113.602 Y147.992 I-.004 J-4.401 E.22961
G1 X113.602 Y108.008 E1.32638
G3 X118.007 Y103.602 I4.401 J-.004 E.22961
G1 X138.196 Y103.607 E.66968
G3 X142.398 Y108.007 I-.208 J4.405 E.22274
G1 X142.398 Y127.959 E.66184
G1 X142.79 Y128.019 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X142.79 Y147.997 E.61386
G3 X137.997 Y152.79 I-4.793 J0 E.23134
G1 X118.003 Y152.79 E.61436
G3 X113.21 Y147.997 I0 J-4.793 E.23134
G1 X113.21 Y108.003 E1.2289
G3 X118.003 Y103.21 I4.793 J0 E.23134
G1 X138.214 Y103.215 E.62103
G3 X142.79 Y108.003 I-.227 J4.798 E.22454
G1 X142.79 Y127.959 E.6132
M204 S10000
G1 X141.985 Y127.447 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.480841
G1 F14386.163
G1 X141.966 Y127.173 E.00983
; LINE_WIDTH: 0.521141
G1 F13173.826
G1 X141.921 Y126.703 E.01839
G1 X141.703 Y126.559 F36000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4201
G1 F15000
G1 X142.065 Y126.197 E.01574
G1 X142.065 Y125.664 E.01639
G1 X141.571 Y126.157 E.02145
G2 X141.407 Y125.788 I-1.761 J.565 E.01244
G1 X142.065 Y125.13 E.0286
G1 X142.065 Y124.597 E.01639
G1 X141.221 Y125.441 E.03669
G2 X141.004 Y125.124 I-1.57 J.839 E.01182
G1 X142.065 Y124.064 E.0461
G1 X142.065 Y123.53 E.01639
G1 X140.77 Y124.825 E.05627
G2 X140.519 Y124.543 I-1.413 J1.004 E.01164
G1 X142.065 Y122.997 E.06719
G1 X142.065 Y122.463 E.01639
G1 X140.243 Y124.285 E.07918
G2 X139.951 Y124.044 I-3.636 J4.103 E.01165
G1 X142.065 Y121.93 E.09187
G1 X142.065 Y121.397 E.01639
G1 X139.631 Y123.83 E.10579
G2 X139.291 Y123.636 I-1.054 J1.449 E.01204
G1 X142.065 Y120.863 E.12054
G1 X142.065 Y120.33 E.01639
G1 X138.932 Y123.463 E.13618
G1 X138.547 Y123.314 E.01268
G1 X142.065 Y119.796 E.1529
G1 X142.065 Y119.263 E.01639
G1 X138.128 Y123.2 E.17113
G2 X137.677 Y123.118 I-.601 J2.013 E.01412
G1 X142.065 Y118.729 E.19074
G1 X142.065 Y118.196 E.01639
G1 X137.193 Y123.068 E.21177
G1 X136.65 Y123.077 E.01667
G1 X142.065 Y117.663 E.23535
G1 X142.065 Y117.129 E.01639
G1 X136.029 Y123.165 E.26235
G2 X135.28 Y123.381 I.608 J3.522 E.02401
G1 X142.065 Y116.596 E.29491
G1 X142.065 Y116.062 E.01639
G1 X130.887 Y127.24 E.48586
G1 X130.887 Y127.774 E.01639
G1 X132.37 Y126.291 E.06446
G2 X132.168 Y127.025 I3.246 J1.284 E.02346
G1 X130.887 Y128.307 E.05571
G1 X130.887 Y128.84 E.01639
G1 X132.084 Y127.643 E.05204
G2 X132.07 Y128.19 I3.803 J.369 E.01684
G1 X130.887 Y129.374 E.05144
G1 X130.887 Y129.907 E.01639
G1 X132.112 Y128.682 E.05325
G1 X132.198 Y129.129 E.01399
G1 X130.887 Y130.441 E.05701
G1 X130.887 Y130.974 E.01639
G1 X132.318 Y129.543 E.06221
G2 X132.465 Y129.93 I1.836 J-.474 E.01274
G1 X130.887 Y131.508 E.06858
G1 X130.887 Y132.041 E.01639
G1 X132.632 Y130.295 E.07587
G2 X132.831 Y130.63 I2.138 J-1.044 E.01198
G1 X130.887 Y132.574 E.08452
G1 X130.887 Y133.108 E.01639
G1 X133.045 Y130.949 E.09383
G1 X133.285 Y131.243 E.01165
G1 X130.887 Y133.641 E.10423
G1 X130.887 Y134.175 E.01639
G1 X133.546 Y131.516 E.11557
G2 X133.823 Y131.771 I1.306 J-1.139 E.01163
G1 X130.887 Y134.708 E.12764
G1 X130.887 Y135.241 E.01639
G1 X134.121 Y132.007 E.14059
G2 X134.443 Y132.218 I2.537 J-3.52 E.01185
G1 X130.887 Y135.775 E.15459
G1 X130.887 Y136.308 E.01639
G1 X134.912 Y132.283 E.17494
; WIPE_START
G1 X133.497 Y133.698 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.471 Y130.594 Z5.2 F36000
G1 X141.187 Y130.276 Z5.2
G1 Z4.8
G1 E.8 F1800
G1 F15000
G1 X141.994 Y129.469 E.03508
G1 X141.921 Y129.297 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.520583
G1 F13189.221
G1 X141.967 Y128.815 E.01885
; LINE_WIDTH: 0.480233
G1 F14406.159
G1 X141.984 Y128.556 E.00925
; LINE_WIDTH: 0.442921
G1 F15000
G1 X142 Y128.005 E.01796
G1 X141.985 Y127.447 E.01819
; WIPE_START
G1 X142 Y128.005 E-.38247
G1 X141.984 Y128.556 E-.37753
; WIPE_END
G1 E-.04 F1800
G1 X134.435 Y127.431 Z5.2 F36000
G1 X130.717 Y126.876 Z5.2
G1 Z4.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4201
G1 F15000
G1 X142.065 Y115.529 E.49324
G1 X142.065 Y114.996 E.01639
G1 X130.887 Y126.173 E.48586
G1 X130.887 Y125.64 E.01639
G1 X142.065 Y114.462 E.48586
G1 X142.065 Y113.929 E.01639
M73 P81 R3
G1 X130.887 Y125.107 E.48586
G1 X130.887 Y124.573 E.01639
G1 X138.911 Y116.549 E.3488
G3 X138.127 Y116.8 I-2.259 J-5.701 E.02535
G1 X130.887 Y124.04 E.31469
G1 X130.887 Y123.506 E.01639
G1 X137.489 Y116.904 E.28696
G3 X136.932 Y116.928 I-.387 J-2.528 E.01717
G1 X130.887 Y122.973 E.26274
G1 X130.887 Y122.44 E.01639
G1 X136.43 Y116.896 E.24096
G3 X135.968 Y116.825 I.215 J-2.928 E.01439
G1 X130.887 Y121.906 E.22087
G1 X130.887 Y121.373 E.01639
G1 X135.549 Y116.711 E.20264
G3 X135.151 Y116.575 I.627 J-2.489 E.01293
G1 X130.887 Y120.839 E.18536
G1 X130.887 Y120.306 E.01639
G1 X134.788 Y116.405 E.16956
G3 X134.444 Y116.215 I.694 J-1.659 E.01209
G1 X130.887 Y119.772 E.15463
G1 X130.887 Y119.319 E.01394
G1 X130.847 Y119.279 E.00173
G1 X134.12 Y116.006 E.14226
G1 X133.822 Y115.77 E.01167
G1 X130.477 Y119.116 E.1454
G1 X129.944 Y119.116 E.01639
G1 X133.545 Y115.515 E.15652
G3 X133.284 Y115.242 I1.112 J-1.325 E.01162
G1 X129.41 Y119.116 E.16837
G1 X128.877 Y119.116 E.01639
G1 X133.044 Y114.948 E.18116
G3 X132.83 Y114.628 I1.348 J-1.135 E.01184
G1 X128.343 Y119.116 E.19504
G1 X127.81 Y119.116 E.01639
G1 X132.632 Y114.294 E.20958
G3 X132.464 Y113.928 I2.142 J-1.203 E.01238
G1 X127.276 Y119.116 E.22548
G1 X126.743 Y119.116 E.01639
G1 X132.318 Y113.541 E.24231
G3 X132.198 Y113.127 I1.828 J-.752 E.01327
G1 X126.21 Y119.116 E.26029
G1 X125.676 Y119.116 E.01639
G1 X132.112 Y112.68 E.27972
G1 X132.07 Y112.188 E.01518
G1 X120.834 Y123.425 E.48841
G3 X121.202 Y123.59 I-.568 J1.76 E.01243
G1 X125.113 Y119.679 E.17001
G1 X125.113 Y120.212 E.01639
G1 X121.549 Y123.776 E.15492
G1 X121.869 Y123.989 E.01182
G1 X125.113 Y120.745 E.141
G1 X125.113 Y121.279 E.01639
G1 X122.173 Y124.219 E.12781
G1 X122.449 Y124.477 E.0116
G1 X125.113 Y121.812 E.11582
G1 X125.113 Y122.346 E.01639
G1 X122.707 Y124.752 E.10458
G3 X122.949 Y125.043 I-1.211 J1.249 E.01167
G1 X125.113 Y122.879 E.09408
G1 X125.113 Y123.412 E.01639
G1 X123.166 Y125.36 E.08465
G3 X123.359 Y125.7 I-1.454 J1.052 E.01205
G1 X125.113 Y123.946 E.07624
G1 X125.113 Y124.479 E.01639
G1 X123.532 Y126.06 E.06872
G3 X123.682 Y126.443 I-1.669 J.875 E.01268
G1 X125.113 Y125.013 E.06219
G1 X125.113 Y125.546 E.01639
G1 X123.799 Y126.86 E.05712
G3 X123.883 Y127.31 I-3.516 J.885 E.01408
G1 X125.113 Y126.08 E.05349
G1 X125.113 Y126.613 E.01639
G1 X123.929 Y127.797 E.05148
G3 X123.921 Y128.338 I-2.468 J.236 E.01666
G1 X125.113 Y127.146 E.05181
G1 X125.113 Y127.68 E.01639
G1 X123.836 Y128.957 E.0555
G3 X123.629 Y129.698 I-3.484 J-.577 E.02371
G1 X125.113 Y128.213 E.06453
G1 X125.113 Y128.747 E.01639
G1 X113.939 Y139.92 E.48568
G1 X113.939 Y140.454 E.01639
G1 X125.113 Y129.28 E.48568
G1 X125.113 Y129.813 E.01639
G1 X113.94 Y140.987 E.48568
G1 X113.94 Y141.52 E.01639
G1 X125.283 Y130.177 E.49305
G1 X125.505 Y128.866 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X125.505 Y130.495 E.05401
G1 X130.495 Y125.505 E.23406
G1 X130.495 Y122.819 E.08912
G1 X127.184 Y119.508 E.15533
G1 X128.816 Y119.508 E.05416
G1 X125.505 Y122.819 E.15533
G1 X125.505 Y125.505 E.08912
G1 X130.495 Y130.495 E.23406
G1 X130.495 Y133.181 E.08912
G1 X127.184 Y136.492 E.15533
G1 X128.816 Y136.492 E.05416
G1 X125.505 Y133.181 E.15533
G1 X125.505 Y134.81 E.05401
G1 X132.695 Y141.967 F36000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4201
G1 F15000
G1 X122.598 Y152.065 E.43889
G1 X123.132 Y152.065 E.01639
G1 X132.168 Y143.028 E.39277
G2 X132.084 Y143.646 I2.775 J.692 E.01919
G1 X123.665 Y152.065 E.36593
G1 X124.198 Y152.065 E.01639
G1 X132.07 Y144.193 E.34217
G1 X132.112 Y144.684 E.01516
G1 X124.732 Y152.065 E.3208
G1 X125.265 Y152.065 E.01639
G1 X132.199 Y145.131 E.30138
G2 X132.319 Y145.545 I1.943 J-.34 E.01326
G1 X125.799 Y152.065 E.2834
G1 X126.332 Y152.065 E.01639
G1 X132.465 Y145.931 E.26659
G2 X132.633 Y146.297 I2.309 J-.84 E.01238
G1 X126.865 Y152.065 E.2507
G1 X127.399 Y152.065 E.01639
G1 X132.832 Y146.631 E.23617
G2 X133.047 Y146.95 I1.561 J-.818 E.01184
G1 X127.932 Y152.065 E.2223
G1 X128.466 Y152.065 E.01639
G1 X133.286 Y147.245 E.20951
G2 X133.547 Y147.517 I1.37 J-1.052 E.01162
G1 X128.999 Y152.065 E.19768
G1 X129.533 Y152.065 E.01639
G1 X133.825 Y147.773 E.18656
G1 X134.123 Y148.008 E.01167
G1 X130.066 Y152.065 E.17632
G1 X130.599 Y152.065 E.01639
G1 X134.447 Y148.217 E.16725
G2 X134.791 Y148.406 I1.035 J-1.47 E.01209
G1 X131.133 Y152.065 E.15901
G1 X131.666 Y152.065 E.01639
G1 X135.155 Y148.576 E.15163
G2 X135.553 Y148.712 I1.023 J-2.354 E.01294
G1 X132.2 Y152.065 E.14574
G1 X132.733 Y152.065 E.01639
G1 X135.972 Y148.825 E.1408
G2 X136.435 Y148.896 I.676 J-2.858 E.01439
G1 X133.266 Y152.065 E.13771
G1 X133.8 Y152.065 E.01639
G1 X136.936 Y148.928 E.13633
G2 X137.494 Y148.904 I.168 J-2.553 E.01719
G1 X134.333 Y152.065 E.13739
G1 X134.867 Y152.065 E.01639
G1 X138.133 Y148.799 E.14196
G2 X138.92 Y148.545 I-1.49 J-5.973 E.02543
G1 X135.4 Y152.065 E.15298
G1 X135.934 Y152.065 E.01639
G1 X142.065 Y145.934 E.2665
G1 X142.065 Y146.467 E.01639
G1 X136.467 Y152.065 E.24331
G1 X137 Y152.065 E.01639
G1 X142.065 Y147 E.22013
G1 X142.065 Y147.534 E.01639
G1 X137.534 Y152.065 E.19694
G2 X138.071 Y152.061 I.226 J-5.692 E.01653
G1 X142.061 Y148.071 E.17341
G3 X142.006 Y148.659 I-3.138 J.006 E.01817
G1 X138.659 Y152.007 E.14551
G1 X138.765 Y151.991 E.0033
G1 X139.381 Y151.818 E.01966
G1 X141.807 Y149.392 E.10547
G3 X141.072 Y150.661 I-4.071 J-1.512 E.04529
G1 X140.014 Y151.718 E.04596
G1 X141.184 Y146.281 F36000
G1 F15000
G1 X141.996 Y145.469 E.03531
G1 X141.921 Y145.297 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.520582
G1 F13189.24
G1 X141.967 Y144.815 E.01885
; LINE_WIDTH: 0.480233
G1 F14406.18
G1 X141.984 Y144.556 E.00925
; LINE_WIDTH: 0.442921
G1 F15000
G1 X142 Y144.005 E.01796
G1 X141.985 Y143.447 E.01819
; LINE_WIDTH: 0.480852
G1 F14385.803
G1 X141.966 Y143.172 E.00983
; LINE_WIDTH: 0.521155
G1 F13173.451
G1 X141.921 Y142.703 E.01839
G1 X141.705 Y142.559 F36000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4201
G1 F15000
G1 X142.065 Y142.2 E.01562
G1 X142.065 Y141.666 E.01639
G1 X141.572 Y142.159 E.02142
G2 X141.407 Y141.79 I-1.761 J.564 E.01244
G1 X142.065 Y141.133 E.02857
G1 X142.065 Y140.599 E.01639
G1 X141.221 Y141.443 E.03666
G2 X141.005 Y141.126 I-1.56 J.832 E.01182
G1 X142.065 Y140.066 E.04606
G1 X142.065 Y139.533 E.01639
G1 X140.771 Y140.826 E.05623
G2 X140.52 Y140.544 I-1.411 J1.001 E.01164
G1 X142.065 Y138.999 E.06714
G1 X142.065 Y138.466 E.01639
G1 X140.244 Y140.286 E.07912
G2 X139.952 Y140.045 I-1.617 J1.657 E.01166
G1 X142.065 Y137.932 E.09181
G1 X142.065 Y137.399 E.01639
G1 X139.632 Y139.831 E.10573
G2 X139.293 Y139.637 I-1.054 J1.448 E.01204
G1 X142.065 Y136.865 E.12047
G1 X142.065 Y136.332 E.01639
G1 X138.933 Y139.463 E.1361
G1 X138.549 Y139.315 E.01268
G1 X142.065 Y135.799 E.15282
G1 X142.065 Y135.265 E.01639
G1 X138.13 Y139.2 E.17105
G2 X137.679 Y139.118 I-.601 J2.012 E.01412
G1 X142.065 Y134.732 E.19065
G1 X142.065 Y134.198 E.01639
G1 X137.195 Y139.068 E.21167
G2 X136.653 Y139.077 I-.218 J3.311 E.01668
G1 X142.065 Y133.665 E.23523
G1 X142.065 Y133.132 E.01639
G1 X136.03 Y139.167 E.26233
G2 X135.29 Y139.373 I1.281 J6.027 E.02361
G1 X142.065 Y132.598 E.29447
G1 X142.065 Y132.065 E.01639
G1 X122.065 Y152.065 E.86932
G1 X121.531 Y152.065 E.01639
G1 X142.065 Y131.531 E.89251
G1 X142.065 Y130.998 E.01639
G1 X120.998 Y152.065 E.91569
G1 X120.465 Y152.065 E.01639
G1 X142.065 Y130.465 E.93888
G1 X142.065 Y129.931 E.01639
G1 X119.931 Y152.065 E.96207
G1 X119.398 Y152.065 E.01639
G1 X138.916 Y132.547 E.84837
G3 X138.13 Y132.799 I-2.266 J-5.706 E.02539
G1 X118.864 Y152.065 E.8374
G1 X118.331 Y152.065 E.01639
G1 X137.491 Y132.904 E.83284
G3 X136.934 Y132.928 I-.388 J-2.531 E.01718
G1 X117.807 Y152.055 E.83137
G3 X117.325 Y152.004 I.023 J-2.545 E.01494
G1 X120.698 Y148.631 E.14664
G3 X119.961 Y148.834 I-1.297 J-3.257 E.02355
G1 X116.895 Y151.9 E.13327
G3 X116.493 Y151.769 I.346 J-1.749 E.01304
G1 X119.344 Y148.918 E.12392
G3 X118.802 Y148.926 I-.308 J-2.464 E.01668
G1 X116.131 Y151.598 E.11611
G1 X115.788 Y151.407 E.01206
G1 X118.313 Y148.882 E.10978
G3 X117.859 Y148.802 I.682 J-5.235 E.01417
G1 X115.483 Y151.179 E.10331
G3 X115.198 Y150.93 I.722 J-1.115 E.01166
G1 X117.448 Y148.681 E.09778
G3 X117.059 Y148.536 I1.222 J-3.879 E.01276
G1 X114.931 Y150.664 E.09247
G1 X114.703 Y150.359 E.01171
G1 X116.699 Y148.362 E.08679
G3 X116.364 Y148.164 I.733 J-1.629 E.012
G1 X114.493 Y150.035 E.08131
G1 X114.305 Y149.69 E.01208
G1 X116.047 Y147.948 E.07571
G1 X115.749 Y147.712 E.01167
G1 X114.159 Y149.302 E.0691
G3 X114.039 Y148.889 I1.683 J-.715 E.01325
G1 X115.478 Y147.449 E.06258
G3 X115.225 Y147.17 I1.147 J-1.294 E.01163
G1 X113.969 Y148.426 E.0546
G3 X113.94 Y147.921 I2.101 J-.371 E.01559
G1 X114.988 Y146.873 E.04554
G1 X114.779 Y146.549 E.01186
G1 X113.94 Y147.387 E.03644
G1 X113.94 Y146.854 E.01639
G1 X114.586 Y146.208 E.02806
G1 X114.424 Y145.837 E.01246
G1 X113.94 Y146.32 E.02104
G1 X113.94 Y145.787 E.01639
G1 X114.292 Y145.435 E.01529
G1 X114.082 Y145.294 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533478
G1 F12842.53
G1 X114.047 Y144.966 E.01319
; LINE_WIDTH: 0.501779
G1 F13729.728
G1 X114.024 Y144.69 E.01034
; LINE_WIDTH: 0.448285
G1 F15000
G1 X114.001 Y144.132 E.01843
G1 X114.023 Y143.322 E.02679
; LINE_WIDTH: 0.498547
G1 F13827.121
G1 X114.044 Y143.062 E.00969
; LINE_WIDTH: 0.532048
G1 F12880.074
G1 X114.082 Y142.706 E.01425
G1 X114.832 Y141.695 F36000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4201
G1 F15000
G1 X114.149 Y142.378 E.02971
G1 X113.94 Y142.356 E.00646
G1 X113.94 Y142.054 E.00928
G1 X125.113 Y130.88 E.48567
G1 X125.113 Y131.414 E.01639
G1 X117.056 Y139.471 E.3502
G3 X117.864 Y139.197 I1.652 J3.542 E.02626
G1 X125.113 Y131.947 E.31511
G1 X125.113 Y132.481 E.01639
G1 X118.502 Y139.091 E.28735
G3 X119.057 Y139.07 I.407 J3.38 E.01708
G1 X125.113 Y133.014 E.26324
G1 X125.113 Y133.547 E.01639
G1 X119.56 Y139.1 E.24135
G3 X120.022 Y139.172 I-.095 J2.127 E.01439
G1 X125.113 Y134.081 E.22129
G1 X125.113 Y134.614 E.01639
G1 X120.443 Y139.284 E.20297
G3 X120.835 Y139.425 I-.45 J1.86 E.01283
G1 X125.113 Y135.148 E.18594
G1 X125.113 Y135.681 E.01639
G1 X121.203 Y139.591 E.16994
G3 X121.551 Y139.777 I-.676 J1.676 E.01213
G1 X125.113 Y136.214 E.15485
G1 X125.113 Y136.681 E.01435
G1 X125.146 Y136.715 E.00145
G1 X121.871 Y139.99 E.14238
G3 X122.174 Y140.22 I-3.007 J4.275 E.0117
G1 X125.51 Y136.884 E.145
G1 X126.043 Y136.884 E.01639
G1 X122.45 Y140.478 E.1562
G3 X122.708 Y140.753 I-1.123 J1.314 E.01162
G1 X126.577 Y136.884 E.16815
G1 X127.11 Y136.884 E.01639
G1 X122.95 Y141.045 E.18084
G1 X123.167 Y141.361 E.01179
G1 X127.644 Y136.884 E.19459
G1 X128.177 Y136.884 E.01639
G1 X123.36 Y141.701 E.20938
G3 X123.533 Y142.062 I-1.554 J.967 E.01231
G1 X128.71 Y136.884 E.22505
G1 X129.244 Y136.884 E.01639
G1 X123.683 Y142.445 E.24171
G1 X123.8 Y142.862 E.0133
G1 X129.777 Y136.884 E.25982
G1 X130.311 Y136.884 E.01639
G1 X123.883 Y143.312 E.27939
G3 X123.929 Y143.8 I-2.2 J.453 E.01508
G1 X135.157 Y132.572 E.48805
G2 X135.546 Y132.715 I1.071 J-2.299 E.01278
G1 X123.921 Y144.341 E.50532
G3 X123.836 Y144.96 I-2.866 J-.08 E.01923
G1 X135.973 Y132.822 E.52759
G2 X136.433 Y132.896 I.567 J-2.054 E.01433
G1 X123.309 Y146.019 E.57043
; WIPE_START
G1 X124.724 Y144.605 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X117.792 Y141.41 Z5.2 F36000
G1 X113.77 Y139.557 Z5.2
G1 Z4.8
M73 P82 R3
G1 E.8 F1800
G1 F15000
G1 X120.695 Y132.632 E.301
G3 X119.958 Y132.835 I-1.294 J-3.256 E.02353
G1 X113.939 Y138.854 E.26161
G1 X113.939 Y138.32 E.01639
G1 X119.341 Y132.919 E.23479
G3 X118.8 Y132.926 I-.306 J-2.462 E.01667
G1 X113.939 Y137.787 E.21127
G1 X113.939 Y137.254 E.01639
G1 X118.312 Y132.881 E.19006
G3 X117.863 Y132.796 I.164 J-2.084 E.01405
G1 X113.939 Y136.72 E.17058
G1 X113.939 Y136.187 E.01639
G1 X117.444 Y132.682 E.15234
G3 X117.061 Y132.531 I.726 J-2.406 E.01266
G1 X113.939 Y135.654 E.13571
G1 X113.939 Y135.12 E.01639
G1 X116.699 Y132.36 E.11999
G3 X116.358 Y132.168 I.705 J-1.653 E.01206
G1 X113.939 Y134.587 E.10515
G1 X113.939 Y134.054 E.01639
G1 X116.045 Y131.947 E.09156
G3 X115.747 Y131.712 I1.285 J-1.931 E.01168
G1 X113.939 Y133.52 E.07862
G1 X113.939 Y132.987 E.01639
G1 X115.477 Y131.448 E.06688
G3 X115.224 Y131.168 I1.149 J-1.295 E.01163
G1 X113.938 Y132.454 E.05587
G1 X113.938 Y131.92 E.01639
G1 X114.987 Y130.871 E.04559
G1 X114.778 Y130.547 E.01186
G1 X113.938 Y131.387 E.03649
G1 X113.938 Y130.853 E.01639
G1 X114.585 Y130.207 E.02811
G1 X114.423 Y129.835 E.01246
G1 X113.938 Y130.32 E.02109
G1 X113.938 Y129.787 E.01639
G1 X114.289 Y129.436 E.01527
G1 X114.083 Y129.294 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533478
G1 F12842.524
G1 X114.046 Y128.965 E.0132
; LINE_WIDTH: 0.501759
G1 F13730.323
G1 X114.024 Y128.69 E.01034
; LINE_WIDTH: 0.448287
G1 F15000
G1 X114.001 Y128.132 E.01843
G1 X114.023 Y127.322 E.02679
; LINE_WIDTH: 0.498527
G1 F13827.727
G1 X114.044 Y127.062 E.00968
; LINE_WIDTH: 0.532031
G1 F12880.524
G1 X114.082 Y126.706 E.01426
G1 X113.768 Y125.69 F36000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4201
G1 F15000
G1 X135.518 Y103.94 E.9454
G1 X134.985 Y103.939 E.01639
G1 X113.937 Y124.987 E.91485
G1 X113.937 Y124.453 E.01639
G1 X134.452 Y103.939 E.89167
G1 X133.918 Y103.939 E.01639
G1 X113.937 Y123.92 E.8685
G1 X113.937 Y123.387 E.01639
G1 X120.691 Y116.633 E.29356
G3 X119.955 Y116.836 I-1.292 J-3.254 E.02351
G1 X113.937 Y122.853 E.26157
G1 X113.937 Y122.32 E.01639
G1 X119.338 Y116.919 E.23477
G3 X118.797 Y116.926 I-.305 J-2.46 E.01666
G1 X113.937 Y121.787 E.21126
G1 X113.937 Y121.253 E.01639
G1 X118.309 Y116.881 E.19004
G3 X117.856 Y116.801 I.656 J-5.044 E.01416
G1 X113.937 Y120.72 E.17034
G1 X113.937 Y120.187 E.01639
G1 X117.444 Y116.68 E.15244
G3 X117.059 Y116.531 I.486 J-1.826 E.0127
G1 X113.937 Y119.653 E.13572
G1 X113.937 Y119.12 E.01639
G1 X116.698 Y116.359 E.12001
G3 X116.356 Y116.167 I.707 J-1.654 E.01206
G1 X113.937 Y118.587 E.10518
G1 X113.937 Y118.053 E.01639
G1 X116.044 Y115.946 E.09159
G3 X115.75 Y115.706 I.955 J-1.466 E.01167
G1 X113.937 Y117.52 E.07884
G1 X113.936 Y116.987 E.01639
G1 X115.473 Y115.45 E.06679
G3 X115.223 Y115.167 I1.535 J-1.611 E.01163
G1 X113.936 Y116.453 E.05591
G1 X113.936 Y115.92 E.01639
G1 X114.986 Y114.87 E.04564
G1 X114.777 Y114.546 E.01186
G1 X113.936 Y115.386 E.03654
G1 X113.936 Y114.853 E.01639
G1 X114.589 Y114.2 E.0284
G3 X114.42 Y113.836 I2.135 J-1.213 E.01236
G1 X113.936 Y114.32 E.02105
G1 X113.936 Y113.786 E.01639
G1 X114.287 Y113.436 E.01524
G1 X114.083 Y113.294 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.533468
G1 F12842.786
G1 X114.046 Y112.965 E.0132
; LINE_WIDTH: 0.501749
G1 F13730.628
G1 X114.024 Y112.69 E.01034
; LINE_WIDTH: 0.448216
G1 F15000
G1 X114.001 Y112.131 E.01847
G1 X114.023 Y111.322 E.02674
; LINE_WIDTH: 0.498547
G1 F13827.121
G1 X114.044 Y111.062 E.00969
; LINE_WIDTH: 0.532048
G1 F12880.074
G1 X114.082 Y110.706 E.01425
G1 X113.766 Y109.689 F36000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4201
G1 F15000
G1 X119.52 Y103.936 E.25009
G1 X118.986 Y103.936 E.01639
G1 X113.935 Y108.986 E.21954
G1 X113.935 Y108.453 E.01639
G1 X118.453 Y103.935 E.19636
G2 X117.915 Y103.94 I-.22 J5.668 E.01654
G1 X113.94 Y107.915 E.17277
G3 X113.996 Y107.326 I3.101 J-.004 E.01821
G1 X117.317 Y104.005 E.14436
G2 X116.597 Y104.191 I.541 J3.577 E.02288
G1 X114.201 Y106.587 E.10417
G1 X114.304 Y106.312 E.00903
G3 X115.184 Y105.071 I4.231 J2.069 E.04699
G1 X115.952 Y104.303 E.03338
G1 X114.837 Y109.685 F36000
G1 F15000
G1 X114.144 Y110.378 E.0301
G1 X113.936 Y110.355 E.00645
G1 X113.936 Y110.053 E.00929
G1 X120.053 Y103.936 E.26589
G1 X120.586 Y103.936 E.01639
G1 X117.059 Y107.463 E.15331
G3 X117.848 Y107.208 I2.365 J5.965 E.02549
G1 X121.119 Y103.936 E.14222
G1 X121.653 Y103.936 E.01639
G1 X118.492 Y107.097 E.13737
G3 X119.052 Y107.07 I.401 J2.543 E.01726
G1 X122.186 Y103.936 E.13621
G1 X122.719 Y103.936 E.01639
G1 X119.556 Y107.099 E.13748
G1 X120.018 Y107.171 E.01437
G1 X123.253 Y103.937 E.14058
G1 X123.786 Y103.937 E.01639
G1 X120.44 Y107.283 E.14544
G3 X120.835 Y107.421 I-1.071 J3.701 E.01288
G1 X124.319 Y103.937 E.15144
G1 X124.852 Y103.937 E.01639
G1 X121.203 Y107.587 E.15864
G3 X121.544 Y107.779 I-.704 J1.653 E.01206
G1 X125.386 Y103.937 E.16697
G1 X125.919 Y103.937 E.01639
G1 X121.867 Y107.989 E.17614
G3 X122.172 Y108.218 I-.889 J1.502 E.01173
G1 X126.452 Y103.937 E.18607
G1 X126.986 Y103.937 E.01639
G1 X122.447 Y108.476 E.19726
G3 X122.706 Y108.75 I-1.123 J1.316 E.01162
G1 X127.519 Y103.938 E.2092
G1 X128.052 Y103.938 E.01639
G1 X122.948 Y109.042 E.22187
G1 X123.165 Y109.358 E.01179
G1 X128.585 Y103.938 E.23561
G1 X129.119 Y103.938 E.01639
G1 X123.358 Y109.698 E.25038
G3 X123.532 Y110.059 I-1.554 J.969 E.01231
G1 X129.652 Y103.938 E.26603
G1 X130.185 Y103.938 E.01639
G1 X123.682 Y110.442 E.28268
G1 X123.799 Y110.858 E.0133
G1 X130.719 Y103.938 E.30078
G1 X131.252 Y103.938 E.01639
G1 X123.882 Y111.308 E.32033
G3 X123.929 Y111.795 I-2.194 J.455 E.01507
G1 X131.785 Y103.939 E.34149
G1 X132.318 Y103.939 E.01639
G1 X123.921 Y112.336 E.36498
G3 X123.837 Y112.954 I-2.861 J-.077 E.01921
G1 X132.852 Y103.939 E.39184
G1 X133.385 Y103.939 E.01639
G1 X123.313 Y114.01 E.43777
G1 X132.27 Y111.455 F36000
G1 F15000
G1 X120.442 Y123.283 E.51413
G1 X120.02 Y123.171 E.0134
G1 X132.169 Y111.023 E.52807
G3 X132.371 Y110.288 I3.447 J.551 E.02345
G1 X119.558 Y123.1 E.55689
G2 X119.055 Y123.07 I-.457 J3.481 E.01552
G1 X138.184 Y103.941 E.83147
G1 X138.661 Y103.997 E.01477
G1 X135.276 Y107.382 E.14713
G3 X136.026 Y107.166 I1.359 J3.306 E.02403
G1 X139.102 Y104.09 E.13369
G3 X139.501 Y104.224 I-.5 J2.156 E.01297
G1 X136.648 Y107.077 E.12404
G1 X137.19 Y107.068 E.01668
G1 X139.868 Y104.391 E.11638
G3 X140.205 Y104.587 I-.863 J1.875 E.01201
G1 X137.674 Y107.117 E.11
G3 X138.126 Y107.199 I-.149 J2.096 E.01413
G1 X140.516 Y104.809 E.10391
G1 X140.802 Y105.056 E.01162
G1 X138.545 Y107.313 E.09809
G1 X138.93 Y107.462 E.01268
G1 X141.063 Y105.329 E.09271
G1 X141.298 Y105.627 E.01167
G1 X139.294 Y107.631 E.08711
G1 X139.63 Y107.829 E.01197
G1 X141.502 Y105.957 E.08136
G3 X141.688 Y106.304 I-1.358 J.954 E.01213
G1 X139.945 Y108.048 E.07579
G3 X140.242 Y108.284 I-.927 J1.473 E.01169
G1 X141.841 Y106.685 E.06949
G3 X141.959 Y107.1 I-2.115 J.827 E.01329
G1 X140.518 Y108.541 E.06265
G3 X140.769 Y108.824 I-1.158 J1.284 E.01164
G1 X142.037 Y107.555 E.05513
G3 X142.065 Y108.061 I-8.304 J.703 E.01558
G1 X141.003 Y109.123 E.04614
G3 X141.22 Y109.44 I-1.372 J1.17 E.01182
G1 X142.065 Y108.595 E.03673
G1 X142.065 Y109.128 E.01639
G1 X141.406 Y109.787 E.02864
G3 X141.571 Y110.156 I-1.595 J.934 E.01244
G1 X142.065 Y109.661 E.02148
G1 X142.065 Y110.195 E.01639
G1 X141.7 Y110.56 E.01585
G1 X141.921 Y110.703 F36000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521153
G1 F13173.503
G1 X141.966 Y111.172 E.01839
; LINE_WIDTH: 0.480851
G1 F14385.824
G1 X141.985 Y111.447 E.00983
; LINE_WIDTH: 0.442921
G1 F15000
G1 X142 Y112.005 E.01819
G1 X141.984 Y112.556 E.01796
; LINE_WIDTH: 0.480233
G1 F14406.18
G1 X141.967 Y112.815 E.00925
; LINE_WIDTH: 0.520582
G1 F13189.24
G1 X141.921 Y113.297 E.01885
G1 X141.992 Y113.468 F36000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.4201
G1 F15000
G1 X141.19 Y114.27 E.03485
; WIPE_START
G1 X141.992 Y113.468 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X134.941 Y116.392 Z5.2 F36000
G1 X118.3 Y123.291 Z5.2
G1 Z4.8
G1 E.8 F1800
G1 F15000
G1 X137.651 Y103.94 E.84113
G1 X137.118 Y103.94 E.01639
G1 X117.851 Y123.207 E.83748
G2 X117.063 Y123.461 I1.591 J6.281 E.02544
G1 X136.585 Y103.94 E.84852
G1 X136.051 Y103.94 E.01639
G1 X113.938 Y126.053 E.96121
G1 X113.938 Y126.355 E.00928
G1 X114.146 Y126.378 E.00645
G1 X114.834 Y125.69 E.0299
; CHANGE_LAYER
; Z_HEIGHT: 5
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X114.146 Y126.378 E-.36972
G1 X113.938 Y126.355 E-.07979
G1 X113.938 Y126.053 E-.11477
G1 X114.302 Y125.689 E-.19571
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L25
M991 S0 P24 ;notify layer change


G17
G3 Z5.2 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X130.922 Y136.92
G1 Z5
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X125.078 Y136.92 E.19387
G1 X125.078 Y119.08 E.59178
G1 X130.922 Y119.08 E.19387
G1 X130.922 Y136.86 E.58979
; WIPE_START
G1 X128.922 Y136.88 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X135.216 Y141.198 Z5.4 F36000
G1 X141.033 Y145.189 Z5.4
G1 Z5
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X140.98 Y145.353 E.00531
G3 X136.713 Y139.8 I-3.982 J-1.356 E.55795
G1 X136.938 Y139.79 E.00693
G3 X141.104 Y144.911 I.06 J4.206 E.23321
G1 X141.048 Y145.131 E.00696
; WIPE_START
M204 S10000
G1 X140.98 Y145.353 E-.08844
G1 X140.814 Y145.782 E-.17461
G1 X140.597 Y146.188 E-.17481
G1 X140.337 Y146.567 E-.17475
G1 X140.189 Y146.748 E-.08901
G1 X140.083 Y146.859 E-.05838
; WIPE_END
G1 E-.04 F1800
G1 X140.482 Y139.237 Z5.4 F36000
G1 X141.004 Y129.291 Z5.4
G1 Z5
G1 E.8 F1800
G1 F12000
M204 S6000
G1 X140.98 Y129.353 E.00205
G3 X136.713 Y123.8 I-3.982 J-1.356 E.55795
G1 X136.938 Y123.79 E.00693
G3 X141.104 Y128.911 I.06 J4.206 E.23321
G1 X141.019 Y129.233 E.01023
; WIPE_START
M204 S10000
G1 X140.98 Y129.353 E-.04802
G1 X140.814 Y129.782 E-.17461
G1 X140.597 Y130.188 E-.17481
G1 X140.337 Y130.567 E-.17475
G1 X140.189 Y130.748 E-.08901
G1 X140.009 Y130.936 E-.0988
; WIPE_END
G1 E-.04 F1800
G1 X140.392 Y123.313 Z5.4 F36000
G1 X141.022 Y110.773 Z5.4
G1 Z5
G1 E.8 F1800
G1 F12000
M204 S6000
G1 X141.105 Y111.088 E.01002
G3 X136.713 Y107.8 I-4.108 J.909 E.62853
G1 X136.938 Y107.79 E.00693
G3 X140.982 Y110.646 I.06 J4.206 E.16262
G1 X141.004 Y110.716 E.00225
; WIPE_START
M204 S10000
G1 X141.105 Y111.088 E-.14672
G1 X141.154 Y111.313 E-.08742
G1 X141.204 Y111.77 E-.17467
G1 X141.204 Y112.23 E-.17476
G1 X141.184 Y112.464 E-.08907
G1 X141.147 Y112.69 E-.08737
; WIPE_END
G1 E-.04 F1800
G1 X133.667 Y111.173 Z5.4 F36000
G1 X117.819 Y107.96 Z5.4
G1 Z5
G1 E.8 F1800
G1 F12000
M204 S6000
G1 X118.256 Y107.856 E.01382
G3 X118.713 Y107.8 I.741 J4.141 E.01413
G1 X118.938 Y107.79 E.00693
G3 X117.761 Y107.976 I.06 J4.206 E.77547
; WIPE_START
M204 S10000
G1 X118.256 Y107.856 E-.19361
G1 X118.713 Y107.8 E-.1747
G1 X118.938 Y107.79 E-.08574
G1 X119.172 Y107.793 E-.08904
G1 X119.63 Y107.837 E-.17482
G1 X119.739 Y107.86 E-.0421
; WIPE_END
G1 E-.04 F1800
G1 X118.56 Y115.401 Z5.4 F36000
G1 X117.185 Y124.202 Z5.4
G1 Z5
G1 E.8 F1800
G1 F12000
M204 S6000
G1 X117.376 Y124.115 E.00642
G3 X118.713 Y123.8 I1.622 J3.882 E.0424
G1 X118.938 Y123.79 E.00693
G3 X117.131 Y124.227 I.06 J4.206 E.7546
; WIPE_START
M204 S10000
G1 X117.376 Y124.115 E-.10218
G1 X117.809 Y123.962 E-.17469
G1 X118.256 Y123.856 E-.1747
G1 X118.713 Y123.8 E-.17473
G1 X118.938 Y123.79 E-.08574
G1 X119.064 Y123.792 E-.04797
; WIPE_END
G1 E-.04 F1800
G1 X118.84 Y131.421 Z5.4 F36000
G1 X118.349 Y148.155 Z5.4
G1 Z5
G1 E.8 F1800
G1 F12000
M204 S6000
G1 X118.257 Y148.138 E.00286
G3 X118.713 Y139.8 I.74 J-4.141 E.37447
G1 X118.938 Y139.79 E.00693
G3 X118.713 Y148.194 I.06 J4.206 E.41669
G1 X118.409 Y148.162 E.00941
; WIPE_START
M204 S10000
G1 X118.257 Y148.138 E-.05812
G1 X118.031 Y148.097 E-.08739
G1 X117.59 Y147.967 E-.17472
G1 X117.166 Y147.79 E-.17476
G1 X116.764 Y147.567 E-.17467
G1 X116.572 Y147.439 E-.08746
G1 X116.566 Y147.435 E-.00288
; WIPE_END
G1 E-.04 F1800
G1 X122.7 Y142.893 Z5.4 F36000
G1 X142.79 Y128.02 Z5.4
G1 Z5
G1 E.8 F1800
G1 F12000
M204 S6000
G1 X142.79 Y147.997 E.61384
G3 X137.997 Y152.79 I-4.794 J-.001 E.23133
G1 X118.003 Y152.79 E.61436
G3 X113.21 Y147.997 I0 J-4.793 E.23134
G1 X113.21 Y108.003 E1.2289
G3 X118.003 Y103.21 I4.793 J0 E.23134
G1 X138.223 Y103.215 E.62132
G3 X142.79 Y108.003 I-.238 J4.798 E.22425
G1 X142.79 Y127.96 E.61322
; WIPE_START
M204 S10000
G1 X142.79 Y129.96 E-.76
; WIPE_END
M73 P83 R3
G1 E-.04 F1800
G1 X135.43 Y131.982 Z5.4 F36000
G1 X125.426 Y134.73 Z5.4
G1 Z5
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X125.426 Y133.102 E.05401
G1 X128.896 Y136.572 E.16277
G1 X127.104 Y136.572 E.05942
G1 X130.574 Y133.102 E.16277
G1 X130.574 Y130.574 E.08386
G1 X125.426 Y125.426 E.2415
G1 X125.426 Y122.898 E.08386
G1 X128.896 Y119.428 E.16277
G1 X127.104 Y119.428 E.05942
G1 X130.574 Y122.898 E.16277
G1 X130.574 Y125.426 E.08386
G1 X125.426 Y130.574 E.2415
G1 X125.426 Y128.946 E.05401
; WIPE_START
G1 X125.426 Y130.574 E-.61876
G1 X125.689 Y130.311 E-.14124
; WIPE_END
G1 E-.04 F1800
G1 X129.266 Y123.569 Z5.4 F36000
G1 X139.769 Y103.774 Z5.4
G1 Z5
G1 E.8 F1800
; FEATURE: Top surface
; LINE_WIDTH: 0.42
G1 F12000
M204 S2000
G1 X142.226 Y106.231 E.10679
G1 X142.473 Y107.012
G1 X138.988 Y103.527 E.15145
G1 X138.361 Y103.433
G1 X142.567 Y107.639 E.18276
G1 X142.583 Y108.188
G1 X137.812 Y103.417 E.20729
G1 X137.279 Y103.417
G1 X142.583 Y108.721 E.23046
G1 X142.583 Y109.254
G1 X136.746 Y103.417 E.25363
G1 X136.213 Y103.417
G1 X142.583 Y109.787 E.27681
G1 X142.583 Y110.321
G1 X135.679 Y103.417 E.29998
G1 X135.146 Y103.417
G1 X142.583 Y110.854 E.32315
G1 X142.583 Y111.387
G1 X140.499 Y109.303 E.09056
; WIPE_START
M204 S10000
G1 X141.913 Y110.717 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.148 Y110.486 Z5.4 F36000
M73 P83 R2
G1 Z5
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X142.583 Y111.92 E.06233
G1 X142.583 Y112.454
G1 X141.346 Y111.217 E.05372
G1 X141.413 Y111.817
G1 X142.583 Y112.987 E.05085
G1 X142.583 Y113.52
G1 X141.403 Y112.34 E.05127
G1 X141.341 Y112.812
G1 X142.583 Y114.053 E.05396
G1 X142.583 Y114.587
G1 X141.238 Y113.242 E.05843
G1 X141.102 Y113.639
G1 X142.583 Y115.12 E.06434
G1 X142.583 Y115.653
G1 X140.935 Y114.005 E.07162
G1 X140.742 Y114.346
G1 X142.583 Y116.186 E.07999
G1 X142.583 Y116.72
G1 X140.525 Y114.662 E.08943
G1 X140.283 Y114.953
G1 X142.583 Y117.253 E.09993
G1 X142.583 Y117.786
G1 X140.02 Y115.224 E.11135
G1 X139.732 Y115.469
G1 X142.583 Y118.319 E.12386
G1 X142.583 Y118.853
G1 X139.423 Y115.693 E.13731
G1 X139.088 Y115.891
G1 X142.583 Y119.386 E.15185
G1 X142.583 Y119.919
G1 X138.727 Y116.064 E.16753
G1 X138.339 Y116.209
G1 X142.583 Y120.452 E.1844
G1 X142.583 Y120.986
G1 X137.918 Y116.321 E.20272
G1 X137.457 Y116.393
G1 X142.583 Y121.519 E.22275
G1 X142.583 Y122.052
G1 X136.947 Y116.417 E.24488
G1 X136.368 Y116.37
G1 X142.583 Y122.586 E.27007
G1 X142.583 Y123.119
G1 X135.677 Y116.213 E.30008
G1 X134.702 Y115.771
G1 X142.583 Y123.652 E.34245
; WIPE_START
M204 S10000
G1 X141.168 Y122.238 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X138.658 Y115.03 Z5.4 F36000
G1 X134.613 Y103.417 Z5.4
G1 Z5
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X139.704 Y108.509 E.22124
; WIPE_START
M204 S10000
G1 X138.29 Y107.094 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X138.514 Y107.852 Z5.4 F36000
G1 Z5
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X134.08 Y103.417 E.19268
G1 X133.546 Y103.417
G1 X137.783 Y107.654 E.18411
G1 X137.182 Y107.586
G1 X133.013 Y103.417 E.18116
G1 X132.48 Y103.417
G1 X136.659 Y107.597 E.18161
G1 X136.188 Y107.659
G1 X131.947 Y103.417 E.1843
G1 X131.413 Y103.417
G1 X135.757 Y107.761 E.18876
G1 X135.362 Y107.899
G1 X130.88 Y103.417 E.19475
G1 X130.347 Y103.417
G1 X134.995 Y108.065 E.20198
G1 X134.653 Y108.257
G1 X129.814 Y103.417 E.21032
G1 X129.28 Y103.417
G1 X134.339 Y108.476 E.21982
G1 X134.046 Y108.716
G1 X128.747 Y103.417 E.23027
G1 X128.214 Y103.417
G1 X133.777 Y108.981 E.24175
G1 X133.531 Y109.268
G1 X127.681 Y103.417 E.25422
G1 X127.147 Y103.417
G1 X133.307 Y109.577 E.26768
G1 X133.109 Y109.912
G1 X126.614 Y103.417 E.28223
G1 X126.081 Y103.417
G1 X132.935 Y110.272 E.29787
G1 X132.791 Y110.661
G1 X125.548 Y103.417 E.31477
G1 X125.014 Y103.417
G1 X132.68 Y111.083 E.33312
G1 X132.608 Y111.544
G1 X124.481 Y103.417 E.35314
G1 X123.948 Y103.417
G1 X132.584 Y112.054 E.37529
G1 X132.629 Y112.631
G1 X123.414 Y103.417 E.4004
G1 X122.881 Y103.417
G1 X132.785 Y113.321 E.43037
G1 X133.23 Y114.299
G1 X122.348 Y103.417 E.47288
G1 X121.815 Y103.417
G1 X142.583 Y124.185 E.90247
G1 X142.583 Y124.719
G1 X121.281 Y103.417 E.92564
G1 X120.748 Y103.417
G1 X142.583 Y125.252 E.94881
G1 X142.583 Y125.785
G1 X120.215 Y103.417 E.97198
G1 X119.682 Y103.417
G1 X142.583 Y126.318 E.99516
G1 X142.583 Y126.852
G1 X119.148 Y103.417 E1.01833
G1 X118.615 Y103.417
G1 X139.715 Y124.517 E.91689
; WIPE_START
M204 S10000
G1 X138.301 Y123.103 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X138.517 Y123.853 Z5.4 F36000
G1 Z5
G1 E.8 F1800
M73 P84 R2
G1 F12000
M204 S2000
G1 X118.082 Y103.417 E.88802
G1 X117.569 Y103.438
G1 X137.786 Y123.655 E.87851
G1 X137.184 Y123.586
G1 X117.104 Y103.506 E.87257
G1 X116.678 Y103.613
G1 X121.286 Y108.221 E.20024
G1 X120.316 Y107.784
G1 X116.283 Y103.752 E.17523
G1 X115.917 Y103.919
G1 X119.626 Y107.628 E.16118
G1 X119.049 Y107.584
G1 X115.577 Y104.112 E.1509
G1 X115.26 Y104.328
G1 X118.54 Y107.608 E.14251
G1 X118.08 Y107.681
G1 X114.966 Y104.567 E.13531
G1 X114.693 Y104.828
G1 X117.658 Y107.793 E.12884
G1 X117.269 Y107.937
G1 X114.444 Y105.112 E.12275
G1 X114.216 Y105.417
G1 X116.909 Y108.11 E.11701
G1 X116.575 Y108.309
G1 X114.011 Y105.746 E.11141
G1 X113.831 Y106.099
G1 X116.264 Y108.532 E.10574
G1 X115.979 Y108.78
G1 X113.678 Y106.479 E.09997
G1 X113.555 Y106.889
G1 X115.714 Y109.048 E.09383
G1 X115.474 Y109.341
G1 X113.466 Y107.334 E.08723
G1 X113.422 Y107.823
G1 X115.256 Y109.657 E.07972
G1 X115.063 Y109.997
G1 X113.417 Y108.351 E.07152
G1 X113.417 Y108.885
G1 X114.898 Y110.365 E.06433
G1 X114.761 Y110.762
G1 X113.417 Y109.418 E.05839
G1 X113.417 Y109.951
G1 X114.658 Y111.192 E.0539
G1 X114.596 Y111.663
G1 X113.417 Y110.485 E.05121
G1 X113.417 Y111.018
G1 X114.588 Y112.188 E.05086
G1 X114.654 Y112.788
G1 X113.417 Y111.551 E.05376
G1 X113.417 Y112.084
G1 X114.852 Y113.519 E.06236
; WIPE_START
M204 S10000
G1 X113.438 Y112.105 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X115.525 Y114.725 Z5.4 F36000
G1 Z5
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X113.417 Y112.618 E.0916
; WIPE_START
M204 S10000
G1 X114.832 Y114.032 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X121.539 Y110.39 Z5.4 F36000
G1 X122.781 Y109.716 Z5.4
G1 Z5
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X136.661 Y123.596 E.60316
G1 X136.19 Y123.658
G1 X123.215 Y110.684 E.5638
G1 X123.371 Y111.373
G1 X130.855 Y118.857 E.3252
G1 X130.322 Y118.857
G1 X123.416 Y111.951 E.30007
G1 X123.393 Y112.461
G1 X129.788 Y118.857 E.27792
G1 X129.255 Y118.857
G1 X123.32 Y112.921 E.25793
G1 X123.207 Y113.342
G1 X128.722 Y118.857 E.23964
G1 X128.189 Y118.857
G1 X123.063 Y113.731 E.22274
G1 X122.891 Y114.092
G1 X127.655 Y118.857 E.20705
G1 X127.122 Y118.857
G1 X122.691 Y114.425 E.19257
G1 X122.467 Y114.735
G1 X126.589 Y118.857 E.1791
G1 X126.056 Y118.857
G1 X122.221 Y115.022 E.16664
G1 X121.951 Y115.285
G1 X125.522 Y118.857 E.15519
G1 X124.989 Y118.857
G1 X121.659 Y115.527 E.14469
G1 X121.342 Y115.743
G1 X124.807 Y119.208 E.15055
G1 X124.807 Y119.741
G1 X121.003 Y115.937 E.16533
G1 X120.635 Y116.103
G1 X124.807 Y120.274 E.18129
G1 X124.807 Y120.808
G1 X120.238 Y116.239 E.19854
G1 X119.808 Y116.342
G1 X124.807 Y121.341 E.21725
G1 X124.807 Y121.874
G1 X119.336 Y116.403 E.23774
G1 X118.811 Y116.412
G1 X124.807 Y122.408 E.26054
G1 X124.807 Y122.941
G1 X118.213 Y116.347 E.28654
G1 X117.48 Y116.147
G1 X124.807 Y123.474 E.31841
G1 X124.807 Y124.007
G1 X116.279 Y115.48 E.37057
; WIPE_START
M204 S10000
G1 X117.694 Y116.894 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X113.417 Y113.151 Z5.4 F36000
G1 Z5
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X124.807 Y124.541 E.49494
G1 X124.807 Y125.074
G1 X113.417 Y113.684 E.49494
G1 X113.417 Y114.217
G1 X124.807 Y125.607 E.49494
G1 X124.807 Y126.14
G1 X113.417 Y114.751 E.49494
G1 X113.417 Y115.284
G1 X124.807 Y126.674 E.49494
G1 X124.807 Y127.207
G1 X113.417 Y115.817 E.49494
G1 X113.417 Y116.35
G1 X121.292 Y124.225 E.34219
G1 X120.319 Y123.785
G1 X113.417 Y116.884 E.2999
G1 X113.417 Y117.417
G1 X119.629 Y123.628 E.26991
G1 X119.052 Y123.585
G1 X113.417 Y117.95 E.24484
G1 X113.417 Y118.483
G1 X118.542 Y123.608 E.22268
G1 X118.081 Y123.681
G1 X113.417 Y119.017 E.20267
G1 X113.417 Y119.55
G1 X117.66 Y123.792 E.18435
G1 X117.27 Y123.936
G1 X113.417 Y120.083 E.16742
G1 X113.417 Y120.616
G1 X116.91 Y124.109 E.15178
G1 X116.576 Y124.309
G1 X113.417 Y121.15 E.13727
G1 X113.417 Y121.683
G1 X116.265 Y124.531 E.12376
G1 X115.98 Y124.779
G1 X113.417 Y122.216 E.11134
G1 X113.417 Y122.749
G1 X115.715 Y125.047 E.09985
G1 X115.475 Y125.34
G1 X113.417 Y123.283 E.08941
G1 X113.417 Y123.816
G1 X115.257 Y125.656 E.07995
G1 X115.064 Y125.996
G1 X113.417 Y124.349 E.07155
G1 X113.417 Y124.882
G1 X114.898 Y126.364 E.06436
G1 X114.762 Y126.76
G1 X113.417 Y125.416 E.05841
G1 X113.417 Y125.949
G1 X114.658 Y127.19 E.05392
G1 X114.596 Y127.661
G1 X113.417 Y126.482 E.05122
G1 X113.417 Y127.016
G1 X114.588 Y128.186 E.05085
G1 X114.654 Y128.785
G1 X113.417 Y127.549 E.05374
G1 X113.417 Y128.082
M73 P85 R2
G1 X114.851 Y129.516 E.06231
; WIPE_START
M204 S10000
G1 X113.437 Y128.102 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X115.518 Y130.716 Z5.4 F36000
G1 Z5
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X113.417 Y128.615 E.09127
; WIPE_START
M204 S10000
G1 X114.832 Y130.029 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X121.538 Y126.385 Z5.4 F36000
G1 X122.778 Y125.711 Z5.4
G1 Z5
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X124.807 Y127.74 E.08817
G1 X124.807 Y128.273
G1 X123.214 Y126.68 E.06922
G1 X123.371 Y127.37
G1 X124.807 Y128.807 E.06241
G1 X124.807 Y129.34
G1 X123.416 Y127.949 E.06044
G1 X123.393 Y128.459
G1 X124.807 Y129.873 E.06146
G1 X124.807 Y130.406
G1 X123.32 Y128.919 E.06463
G1 X123.208 Y129.34
G1 X124.807 Y130.94 E.0695
G1 X124.807 Y131.473
G1 X123.063 Y129.729 E.07577
G1 X122.891 Y130.09
G1 X124.807 Y132.006 E.08325
G1 X124.807 Y132.539
G1 X122.691 Y130.424 E.09194
G1 X122.468 Y130.734
G1 X124.807 Y133.073 E.10163
G1 X124.807 Y133.606
G1 X122.222 Y131.021 E.11234
G1 X121.952 Y131.284
G1 X124.807 Y134.139 E.12406
G1 X124.807 Y134.672
G1 X121.661 Y131.526 E.13673
G1 X121.344 Y131.742
G1 X124.807 Y135.206 E.15049
G1 X124.807 Y135.739
G1 X121.004 Y131.936 E.16526
G1 X120.637 Y132.102
G1 X124.807 Y136.272 E.18122
G1 X124.807 Y136.805
G1 X120.24 Y132.238 E.19847
; WIPE_START
M204 S10000
G1 X121.654 Y133.652 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X125.857 Y127.282 Z5.4 F36000
G1 X131.193 Y119.195 Z5.4
G1 Z5
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X135.759 Y123.761 E.19841
G1 X135.363 Y123.898
G1 X131.193 Y119.728 E.18123
G1 X131.193 Y120.261
G1 X134.996 Y124.065 E.16528
G1 X134.655 Y124.256
G1 X131.193 Y120.794 E.15044
G1 X131.193 Y121.328
G1 X134.34 Y124.475 E.13676
G1 X134.047 Y124.715
G1 X131.193 Y121.861 E.12404
G1 X131.193 Y122.394
G1 X133.778 Y124.98 E.11235
G1 X133.532 Y125.266
G1 X131.193 Y122.927 E.10163
G1 X131.193 Y123.461
G1 X133.308 Y125.576 E.09192
G1 X133.11 Y125.911
G1 X131.193 Y123.994 E.08329
G1 X131.193 Y124.527
G1 X132.936 Y126.27 E.07575
G1 X132.792 Y126.659
G1 X131.193 Y125.06 E.06948
G1 X131.193 Y125.594
G1 X132.681 Y127.081 E.06465
G1 X132.608 Y127.542
G1 X131.193 Y126.127 E.06149
G1 X131.193 Y126.66
G1 X132.584 Y128.051 E.06046
G1 X132.628 Y128.629
G1 X131.193 Y127.194 E.06237
G1 X131.193 Y127.727
G1 X132.784 Y129.318 E.06914
G1 X133.227 Y130.294
G1 X131.193 Y128.26 E.08837
; WIPE_START
M204 S10000
G1 X132.607 Y129.674 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X139.277 Y125.965 Z5.4 F36000
G1 X140.489 Y125.291 Z5.4
G1 Z5
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X142.583 Y127.385 E.09099
G1 X142.583 Y127.918
G1 X141.147 Y126.483 E.06238
G1 X141.346 Y127.215
G1 X142.583 Y128.451 E.05374
G1 X142.583 Y128.985
G1 X141.412 Y127.814 E.05085
G1 X141.403 Y128.338
G1 X142.583 Y129.518 E.05126
G1 X142.583 Y130.051
G1 X141.341 Y128.81 E.05395
G1 X141.239 Y129.24
G1 X142.583 Y130.584 E.0584
G1 X142.583 Y131.118
G1 X141.103 Y129.638 E.06432
G1 X140.935 Y130.004
G1 X142.583 Y131.651 E.07158
G1 X142.583 Y132.184
G1 X140.743 Y130.344 E.07995
G1 X140.526 Y130.66
G1 X142.583 Y132.717 E.08939
G1 X142.583 Y133.251
G1 X140.284 Y130.952 E.09988
G1 X140.021 Y131.223
G1 X142.583 Y133.784 E.1113
G1 X142.583 Y134.317
G1 X139.734 Y131.468 E.12381
G1 X139.424 Y131.692
G1 X142.583 Y134.85 E.13725
G1 X142.583 Y135.384
G1 X139.09 Y131.891 E.15179
G1 X138.729 Y132.063
G1 X142.583 Y135.917 E.16746
G1 X142.583 Y136.45
G1 X138.341 Y132.208 E.18432
G1 X137.919 Y132.32
G1 X142.583 Y136.983 E.20264
G1 X142.583 Y137.517
G1 X137.459 Y132.393 E.22266
G1 X136.95 Y132.417
G1 X142.583 Y138.05 E.24478
G1 X142.583 Y138.583
G1 X136.37 Y132.371 E.26996
G1 X135.68 Y132.214
G1 X142.583 Y139.116 E.29994
G1 X142.583 Y139.65
G1 X134.708 Y131.775 E.34221
; WIPE_START
M204 S10000
G1 X136.122 Y133.189 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X131.193 Y128.793 Z5.4 F36000
G1 Z5
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X142.583 Y140.183 E.49494
G1 X142.583 Y140.716
G1 X131.193 Y129.327 E.49494
G1 X131.193 Y129.86
G1 X142.583 Y141.25 E.49494
G1 X142.583 Y141.783
G1 X131.193 Y130.393 E.49494
G1 X131.193 Y130.926
G1 X142.583 Y142.316 E.49494
G1 X142.583 Y142.849
G1 X131.193 Y131.46 E.49494
G1 X131.193 Y131.993
G1 X139.726 Y140.526 E.3708
; WIPE_START
M204 S10000
G1 X138.312 Y139.112 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X138.521 Y139.854 Z5.4 F36000
G1 Z5
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X131.193 Y132.526 E.31843
G1 X131.193 Y133.059
G1 X137.789 Y139.655 E.28662
G1 X137.187 Y139.587
G1 X131.193 Y133.593 E.26047
G1 X131.193 Y134.126
G1 X136.663 Y139.596 E.23771
G1 X136.192 Y139.658
G1 X131.193 Y134.659 E.21722
G1 X131.193 Y135.192
G1 X135.761 Y139.76 E.19849
G1 X135.365 Y139.898
G1 X131.193 Y135.726 E.1813
G1 X131.193 Y136.259
G1 X134.998 Y140.064 E.16535
G1 X134.656 Y140.256
G1 X131.193 Y136.792 E.1505
G1 X131.011 Y137.143
G1 X134.341 Y140.474 E.14473
G1 X134.048 Y140.714
G1 X130.478 Y137.143 E.15517
G1 X129.944 Y137.143
G1 X133.779 Y140.978 E.16665
G1 X133.533 Y141.265
G1 X129.411 Y137.143 E.1791
G1 X128.878 Y137.143
G1 X133.309 Y141.574 E.19255
G1 X133.11 Y141.909
G1 X128.345 Y137.143 E.2071
G1 X127.811 Y137.143
G1 X132.937 Y142.269 E.22272
G1 X132.792 Y142.658
G1 X127.278 Y137.143 E.23962
G1 X126.745 Y137.143
G1 X132.681 Y143.08 E.25795
G1 X132.608 Y143.54
M73 P86 R2
G1 X126.212 Y137.143 E.27796
G1 X125.678 Y137.143
G1 X132.584 Y144.049 E.30009
G1 X132.628 Y144.626
G1 X125.145 Y137.143 E.32516
; WIPE_START
M204 S10000
G1 X126.559 Y138.558 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X131.73 Y144.172 Z5.4 F36000
G1 X132.783 Y145.314 Z5.4
G1 Z5
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X119.81 Y132.341 E.56375
G1 X119.338 Y132.403
G1 X133.223 Y146.288 E.60336
; WIPE_START
M204 S10000
G1 X131.809 Y144.874 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X138.859 Y141.95 Z5.4 F36000
G1 X140.479 Y141.279 Z5.4
G1 Z5
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X142.583 Y143.383 E.09142
G1 X142.583 Y143.916
G1 X141.146 Y142.479 E.06244
G1 X141.345 Y143.212
G1 X142.583 Y144.449 E.05377
G1 X142.583 Y144.982
G1 X141.412 Y143.812 E.05085
G1 X141.403 Y144.336
G1 X142.583 Y145.516 E.05126
G1 X142.583 Y146.049
G1 X141.342 Y144.808 E.05393
G1 X141.239 Y145.239
G1 X142.583 Y146.582 E.05838
G1 X142.583 Y147.115
G1 X141.103 Y145.636 E.06429
G1 X140.936 Y146.002
G1 X142.583 Y147.649 E.07155
G1 X142.578 Y148.178
G1 X140.744 Y146.343 E.07972
G1 X140.526 Y146.659
G1 X142.534 Y148.666 E.08722
G1 X142.445 Y149.111
G1 X140.285 Y146.951 E.09386
G1 X140.022 Y147.221
G1 X142.322 Y149.521 E.09993
G1 X142.169 Y149.902
G1 X139.735 Y147.467 E.10579
G1 X139.426 Y147.691
G1 X141.989 Y150.254 E.11138
G1 X141.784 Y150.583
G1 X139.091 Y147.89 E.11701
G1 X138.731 Y148.063
G1 X141.556 Y150.888 E.12279
G1 X141.307 Y151.172
G1 X138.343 Y148.208 E.1288
G1 X137.921 Y148.32
G1 X141.034 Y151.433 E.13528
G1 X140.74 Y151.672
G1 X137.461 Y148.393 E.14249
G1 X136.952 Y148.417
G1 X140.423 Y151.888 E.15084
G1 X140.083 Y152.081
G1 X136.373 Y148.371 E.16122
G1 X135.684 Y148.216
G1 X139.717 Y152.248 E.17525
G1 X139.322 Y152.387
G1 X134.713 Y147.778 E.20029
; WIPE_START
M204 S10000
G1 X136.127 Y149.192 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X138.895 Y152.494 Z5.4 F36000
G1 Z5
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X118.814 Y132.412 E.87264
G1 X118.216 Y132.347
G1 X138.431 Y152.562 E.87843
G1 X137.918 Y152.583
G1 X117.483 Y132.148 E.88798
; WIPE_START
M204 S10000
G1 X118.898 Y133.562 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X116.288 Y131.486 Z5.4 F36000
G1 Z5
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X137.385 Y152.583 E.91674
G1 X136.851 Y152.583
G1 X113.417 Y129.149 E1.01832
G1 X113.417 Y129.682
G1 X136.318 Y152.583 E.99515
G1 X135.785 Y152.583
G1 X113.417 Y130.215 E.97198
G1 X113.417 Y130.748
G1 X135.252 Y152.583 E.94881
G1 X134.718 Y152.583
G1 X113.417 Y131.282 E.92563
G1 X113.417 Y131.815
G1 X134.185 Y152.583 E.90246
G1 X133.652 Y152.583
G1 X122.775 Y141.706 E.47265
G1 X123.213 Y142.677
G1 X133.119 Y152.583 E.43044
G1 X132.585 Y152.583
G1 X123.371 Y143.368 E.40043
G1 X123.416 Y143.947
G1 X132.052 Y152.583 E.37528
G1 X131.519 Y152.583
G1 X123.393 Y144.457 E.35311
G1 X123.32 Y144.917
G1 X130.986 Y152.583 E.3331
G1 X130.452 Y152.583
G1 X123.208 Y145.339 E.31479
G1 X123.064 Y145.728
G1 X129.919 Y152.583 E.29788
G1 X129.386 Y152.583
G1 X122.892 Y146.089 E.28218
G1 X122.692 Y146.422
G1 X128.853 Y152.583 E.26769
G1 X128.319 Y152.583
G1 X122.469 Y146.733 E.25421
G1 X122.223 Y147.019
G1 X127.786 Y152.583 E.24174
G1 X127.253 Y152.583
G1 X121.953 Y147.283 E.23029
G1 X121.662 Y147.525
G1 X126.72 Y152.583 E.21978
G1 X126.186 Y152.583
G1 X121.345 Y147.742 E.21036
G1 X121.006 Y147.935
G1 X125.653 Y152.583 E.20195
G1 X125.12 Y152.583
G1 X120.638 Y148.101 E.19474
G1 X120.242 Y148.238
G1 X124.587 Y152.583 E.18881
G1 X124.053 Y152.583
G1 X119.811 Y148.341 E.18433
G1 X119.34 Y148.403
G1 X123.52 Y152.583 E.18163
G1 X122.987 Y152.583
G1 X118.816 Y148.412 E.18123
G1 X118.219 Y148.348
G1 X122.453 Y152.583 E.18402
G1 X121.92 Y152.583
G1 X117.487 Y148.15 E.19264
; WIPE_START
M204 S10000
G1 X118.901 Y149.564 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X116.297 Y147.493 Z5.4 F36000
G1 Z5
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X121.387 Y152.583 E.22117
; WIPE_START
M204 S10000
G1 X119.973 Y151.168 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X120.891 Y143.591 Z5.4 F36000
G1 X121.298 Y140.229 Z5.4
G1 Z5
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X113.417 Y132.348 E.34245
G1 X113.417 Y132.881
G1 X120.322 Y139.786 E.30004
G1 X119.631 Y139.629
M73 P87 R2
G1 X113.417 Y133.415 E.27003
G1 X113.417 Y133.948
G1 X119.054 Y139.585 E.24494
G1 X118.544 Y139.608
G1 X113.417 Y134.481 E.22277
G1 X113.417 Y135.014
G1 X118.083 Y139.68 E.20276
G1 X117.661 Y139.792
G1 X113.417 Y135.548 E.18443
G1 X113.417 Y136.081
G1 X117.272 Y139.935 E.16749
G1 X116.912 Y140.109
G1 X113.417 Y136.614 E.15185
G1 X113.417 Y137.147
G1 X116.578 Y140.308 E.13733
G1 X116.267 Y140.53
G1 X113.417 Y137.681 E.12382
G1 X113.417 Y138.214
G1 X115.981 Y140.777 E.1114
G1 X115.716 Y141.046
G1 X113.417 Y138.747 E.09989
G1 X113.417 Y139.28
G1 X115.476 Y141.339 E.08945
G1 X115.258 Y141.654
G1 X113.417 Y139.814 E.07999
G1 X113.417 Y140.347
G1 X115.065 Y141.994 E.07159
G1 X114.899 Y142.362
G1 X113.417 Y140.88 E.06439
G1 X113.417 Y141.413
G1 X114.762 Y142.758 E.05843
G1 X114.658 Y143.188
G1 X113.417 Y141.947 E.05393
G1 X113.417 Y142.48
G1 X114.596 Y143.659 E.05122
G1 X114.588 Y144.183
G1 X113.417 Y143.013 E.05085
G1 X113.417 Y143.546
G1 X114.654 Y144.783 E.05372
G1 X114.85 Y145.512
G1 X113.417 Y144.08 E.06226
G1 X113.417 Y144.613
G1 X115.51 Y146.706 E.09094
; WIPE_START
M204 S10000
G1 X114.096 Y145.291 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X113.417 Y145.146 Z5.4 F36000
G1 Z5
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X120.854 Y152.583 E.32315
G1 X120.32 Y152.583
G1 X113.417 Y145.68 E.29997
G1 X113.417 Y146.213
G1 X119.787 Y152.583 E.2768
G1 X119.254 Y152.583
G1 X113.417 Y146.746 E.25363
G1 X113.417 Y147.279
G1 X118.721 Y152.583 E.23046
G1 X118.187 Y152.583
G1 X113.417 Y147.813 E.20728
G1 X113.433 Y148.361
G1 X117.639 Y152.567 E.18276
G1 X117.012 Y152.473
G1 X113.527 Y148.988 E.15144
G1 X113.774 Y149.769
G1 X116.231 Y152.226 E.10678
; WIPE_START
M204 S10000
G1 X114.817 Y150.812 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X115.697 Y143.23 Z5.4 F36000
G1 X119.834 Y107.57 Z5.4
G1 Z5
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.0920249
G1 F15000
G1 X119.61 Y107.644 E.00094
; WIPE_START
G1 X119.834 Y107.57 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X117.831 Y107.7 Z5.4 F36000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.103547
G1 F15000
G1 X117.692 Y107.783 E.0008
; WIPE_START
G1 X117.831 Y107.7 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X114.523 Y111.736 Z5.4 F36000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.0903497
G1 F15000
G1 X114.601 Y111.935 E.00083
; WIPE_START
G1 X114.523 Y111.736 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X114.6 Y113 Z5.4 F36000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.110782
G1 F15000
G1 X114.67 Y112.773 E.00131
; WIPE_START
G1 X114.6 Y113 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X115.032 Y113.939 Z5.4 F36000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.103561
G1 F15000
G1 X114.975 Y113.857 E.00049
; LINE_WIDTH: 0.145442
G3 X114.788 Y113.584 I9.111 J-6.445 E.00276
; WIPE_START
G1 X114.975 Y113.857 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X116.219 Y115.54 Z5.4 F36000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.225416
G1 F15000
G1 X115.68 Y115.02 E.01114
G1 X115.53 Y114.859 E.00327
G1 X115.531 Y114.824 E.00051
; LINE_WIDTH: 0.187934
G1 X115.537 Y114.714 E.00131
; WIPE_START
G1 X115.531 Y114.824 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X117.415 Y116.211 Z5.4 F36000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.173892
G1 F15000
G1 X117.276 Y116.118 E.00179
; LINE_WIDTH: 0.151927
G1 X117.17 Y116.044 E.00115
; LINE_WIDTH: 0.109424
G1 X117.063 Y115.97 E.0007
; WIPE_START
G1 X117.17 Y116.044 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X123.163 Y113.564 Z5.4 F36000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.0941776
G1 F15000
G1 X123.082 Y113.686 E.00061
; WIPE_START
G1 X123.163 Y113.564 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X123.487 Y111.88 Z5.4 F36000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.123248
G1 F15000
G1 X123.386 Y111.654 E.00162
; WIPE_START
G1 X123.487 Y111.88 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X123.284 Y110.615 Z5.4 F36000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.097825
G1 F15000
G2 X123.078 Y110.306 I-12.028 J7.765 E.00166
G1 X122.842 Y109.655 F36000
; LINE_WIDTH: 0.212372
G1 F15000
G1 X122.69 Y109.468 E.00334
; LINE_WIDTH: 0.177465
G1 X122.532 Y109.282 E.00268
; LINE_WIDTH: 0.136159
G1 X122.031 Y108.757 E.00552
G1 X121.67 Y108.426 E.00372
; LINE_WIDTH: 0.188102
G1 X121.482 Y108.268 E.0029
; LINE_WIDTH: 0.218165
G1 X121.347 Y108.16 E.00247
; WIPE_START
G1 X121.482 Y108.268 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X120.666 Y115.857 Z5.4 F36000
G1 X119.838 Y123.571 Z5.4
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.0894507
G1 F15000
G1 X119.613 Y123.644 E.0009
; WIPE_START
G1 X119.838 Y123.571 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X117.833 Y123.699 Z5.4 F36000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.102956
G1 F15000
G2 X117.694 Y123.783 I2.472 J4.285 E.0008
; WIPE_START
G1 X117.833 Y123.699 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X114.523 Y127.734 Z5.4 F36000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.0884309
G1 F15000
G1 X114.601 Y127.933 E.00079
; WIPE_START
G1 X114.523 Y127.734 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X114.599 Y128.997 Z5.4 F36000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.11357
G1 F15000
G1 X114.669 Y128.77 E.00137
; WIPE_START
G1 X114.599 Y128.997 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X115.03 Y129.935 Z5.4 F36000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.103145
G1 F15000
G1 X114.974 Y129.855 E.00048
; LINE_WIDTH: 0.144031
G3 X114.786 Y129.581 I9.803 J-6.93 E.00273
; WIPE_START
G1 X114.974 Y129.855 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X116.228 Y131.547 Z5.4 F36000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.223026
G1 F15000
G1 X115.852 Y131.195 E.00756
G1 X115.522 Y130.849 E.00701
G1 X115.529 Y130.704 E.00213
; WIPE_START
G1 X115.522 Y130.849 E-.09687
G1 X115.852 Y131.195 E-.31916
G1 X116.228 Y131.547 E-.34397
; WIPE_END
G1 E-.04 F1800
G1 X117.419 Y132.213 Z5.4 F36000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.172126
G1 F15000
G1 X117.276 Y132.117 E.00181
; LINE_WIDTH: 0.150623
G1 X117.172 Y132.044 E.00111
; LINE_WIDTH: 0.108991
G1 X117.067 Y131.972 E.00068
; WIPE_START
G1 X117.172 Y132.044 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X118.149 Y132.415 Z5.4 F36000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.12325
G1 F15000
G1 X117.9 Y132.276 E.00186
; WIPE_START
G1 X118.149 Y132.415 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X123.164 Y129.563 Z5.4 F36000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.0936309
G1 F15000
G1 X123.083 Y129.684 E.0006
; WIPE_START
G1 X123.164 Y129.563 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X123.487 Y127.878 Z5.4 F36000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.125087
G1 F15000
G1 X123.386 Y127.653 E.00165
; WIPE_START
G1 X123.487 Y127.878 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X123.282 Y126.613 Z5.4 F36000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.0993146
G1 F15000
G2 X123.077 Y126.302 I-9.412 J5.991 E.00171
G1 X122.839 Y125.65 F36000
; LINE_WIDTH: 0.213338
G1 F15000
G1 X122.691 Y125.467 E.00327
; LINE_WIDTH: 0.179078
G1 X122.532 Y125.281 E.00271
; LINE_WIDTH: 0.137768
G1 X122.031 Y124.756 E.00561
G1 X121.67 Y124.426 E.00378
; LINE_WIDTH: 0.18973
G1 X121.482 Y124.267 E.00294
; LINE_WIDTH: 0.218992
G1 X121.353 Y124.164 E.00237
; WIPE_START
G1 X121.482 Y124.267 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X127.908 Y120.148 Z5.4 F36000
G1 X134.64 Y115.833 Z5.4
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.208186
G1 F15000
G1 X134.42 Y115.652 E.00384
; LINE_WIDTH: 0.171622
G1 X134.235 Y115.492 E.00256
; LINE_WIDTH: 0.134425
G1 X133.883 Y115.161 E.0036
G1 X133.546 Y114.808 E.00364
; LINE_WIDTH: 0.163434
G1 X133.388 Y114.628 E.00235
; LINE_WIDTH: 0.208462
G1 X133.169 Y114.36 E.00466
; WIPE_START
G1 X133.388 Y114.628 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X132.685 Y112.933 Z5.4 F36000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.131864
G1 F15000
G1 X132.561 Y112.699 E.00192
; WIPE_START
G1 X132.685 Y112.933 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X138.688 Y108.219 Z5.4 F36000
G1 X138.93 Y108.028 Z5.4
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.106275
G1 F15000
G1 X138.823 Y107.952 E.00068
; LINE_WIDTH: 0.145069
G1 X138.735 Y107.893 E.00088
; LINE_WIDTH: 0.175273
G1 X138.647 Y107.834 E.00114
G1 X138.501 Y107.864 E.00161
; WIPE_START
G1 X138.647 Y107.834 E-.44443
G1 X138.735 Y107.893 E-.31557
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y109.243 Z5.4 F36000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.224595
G1 F15000
G1 X140.234 Y108.893 E.00707
G1 X139.764 Y108.448 E.00958
; WIPE_START
G1 X140.234 Y108.893 E-.43728
G1 X140.559 Y109.243 E-.32272
; WIPE_END
G1 E-.04 F1800
G1 X141.211 Y110.423 Z5.4 F36000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.200805
G1 F15000
G1 X141.15 Y110.328 E.00145
; LINE_WIDTH: 0.171159
G1 X141.081 Y110.227 E.00128
; LINE_WIDTH: 0.125185
G1 X141.012 Y110.125 E.00083
; LINE_WIDTH: 0.0951242
G1 X140.973 Y110.071 E.00028
; WIPE_START
G1 X141.012 Y110.125 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.413 Y111.151 Z5.4 F36000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.156295
G1 F15000
G1 X141.277 Y110.902 E.00262
; WIPE_START
G1 X141.413 Y111.151 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X139.971 Y118.646 Z5.4 F36000
G1 X138.935 Y124.031 Z5.4
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.107106
G1 F15000
G1 X138.823 Y123.951 E.00071
; LINE_WIDTH: 0.146351
G1 X138.737 Y123.893 E.00088
; LINE_WIDTH: 0.18547
G1 X138.651 Y123.835 E.00121
G1 X138.608 Y123.844 E.0005
; LINE_WIDTH: 0.156559
G1 X138.504 Y123.866 E.00098
; WIPE_START
G1 X138.608 Y123.844 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.549 Y125.231 Z5.4 F36000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.225688
G1 F15000
G1 X140.234 Y124.893 E.00688
G1 X139.775 Y124.457 E.00943
; WIPE_START
G1 X140.234 Y124.893 E-.4395
G1 X140.549 Y125.231 E-.3205
; WIPE_END
G1 E-.04 F1800
G1 X141.21 Y126.42 Z5.4 F36000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.201676
G1 F15000
G1 X141.151 Y126.328 E.00141
; LINE_WIDTH: 0.172839
G1 X141.082 Y126.227 E.0013
; LINE_WIDTH: 0.12685
G1 X141.012 Y126.124 E.00085
; LINE_WIDTH: 0.0959516
G1 X140.971 Y126.066 E.00031
; WIPE_START
G1 X141.012 Y126.124 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.479 Y127.615 Z5.4 F36000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.106626
G1 F15000
G1 X141.396 Y127.831 E.0012
G1 X141.425 Y128.627 F36000
; LINE_WIDTH: 0.115817
G1 F15000
G1 X141.344 Y128.786 E.00106
; WIPE_START
G1 X141.425 Y128.627 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X135.615 Y132.279 Z5.4 F36000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.178817
G1 F15000
G1 X135.3 Y132.079 E.00413
G1 X134.646 Y131.836 F36000
; LINE_WIDTH: 0.207215
G1 F15000
G1 X134.42 Y131.652 E.00391
; LINE_WIDTH: 0.170012
G1 X134.236 Y131.492 E.00253
; LINE_WIDTH: 0.132818
G1 X133.884 Y131.161 E.00354
G1 X133.547 Y130.808 E.00358
; LINE_WIDTH: 0.162125
G1 X133.386 Y130.624 E.00238
; LINE_WIDTH: 0.20774
G1 X133.166 Y130.354 E.00467
; WIPE_START
G1 X133.386 Y130.624 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X132.684 Y128.93 Z5.4 F36000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.130138
G1 F15000
G1 X132.56 Y128.696 E.00188
; WIPE_START
G1 X132.684 Y128.93 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X136.431 Y135.58 Z5.4 F36000
G1 X138.939 Y140.033 Z5.4
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.107936
G1 F15000
G1 X138.824 Y139.951 E.00075
; LINE_WIDTH: 0.147662
G1 X138.704 Y139.87 E.00123
; LINE_WIDTH: 0.187191
G1 X138.585 Y139.79 E.00169
; WIPE_START
G1 X138.704 Y139.87 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.539 Y141.219 Z5.4 F36000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.226794
G1 F15000
G1 X140.235 Y140.892 E.00668
G1 X139.786 Y140.466 E.00928
; WIPE_START
G1 X140.235 Y140.892 E-.44181
G1 X140.539 Y141.219 E-.31819
; WIPE_END
G1 E-.04 F1800
G1 X141.208 Y142.416 Z5.4 F36000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.202535
G1 F15000
G1 X141.152 Y142.328 E.00137
; LINE_WIDTH: 0.174509
G1 X141.083 Y142.227 E.00131
; LINE_WIDTH: 0.128501
G1 X141.013 Y142.124 E.00087
; LINE_WIDTH: 0.0967789
G1 X140.968 Y142.062 E.00034
; WIPE_START
G1 X141.013 Y142.124 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.479 Y143.612 Z5.4 F36000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.104581
G1 F15000
G1 X141.395 Y143.829 E.00117
G1 X141.426 Y144.625 F36000
; LINE_WIDTH: 0.10946
G1 F15000
G3 X141.343 Y144.783 I-5.645 J-2.837 E.00097
; WIPE_START
G1 X141.426 Y144.625 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X135.619 Y148.28 Z5.4 F36000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.177025
G1 F15000
G1 X135.304 Y148.081 E.00407
G1 X134.651 Y147.84 F36000
; LINE_WIDTH: 0.206245
G1 F15000
G1 X134.421 Y147.651 E.00397
; LINE_WIDTH: 0.168395
M73 P88 R2
G1 X134.236 Y147.491 E.0025
; LINE_WIDTH: 0.131208
G1 X133.883 Y147.159 E.00349
G1 X133.547 Y146.807 E.0035
; LINE_WIDTH: 0.160531
G1 X133.386 Y146.623 E.00234
; LINE_WIDTH: 0.206692
G1 X133.162 Y146.349 E.00473
G1 X132.921 Y145.697 F36000
; LINE_WIDTH: 0.149925
G1 F15000
G1 X132.717 Y145.38 E.00329
G1 X132.684 Y144.927 F36000
; LINE_WIDTH: 0.128342
G1 F15000
G1 X132.56 Y144.694 E.00184
; WIPE_START
G1 X132.684 Y144.927 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X125.443 Y142.514 Z5.4 F36000
G1 X122.836 Y141.645 Z5.4
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.21431
G1 F15000
G1 X122.691 Y141.467 E.00321
; LINE_WIDTH: 0.180697
G1 X122.533 Y141.281 E.00274
; LINE_WIDTH: 0.139385
G1 X122.032 Y140.755 E.00571
G1 X121.671 Y140.425 E.00385
; LINE_WIDTH: 0.191357
G1 X121.483 Y140.267 E.00297
; LINE_WIDTH: 0.21981
G1 X121.359 Y140.168 E.00228
; WIPE_START
G1 X121.483 Y140.267 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X118.594 Y147.332 Z5.4 F36000
G1 X118.151 Y148.415 Z5.4
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.116165
G1 F15000
G1 X117.903 Y148.276 E.0017
G1 X117.423 Y148.214 F36000
; LINE_WIDTH: 0.170546
G1 F15000
G1 X117.277 Y148.116 E.00183
; LINE_WIDTH: 0.149445
G1 X117.174 Y148.045 E.00108
; LINE_WIDTH: 0.108597
G1 X117.072 Y147.974 E.00067
G1 X116.236 Y147.554 F36000
; LINE_WIDTH: 0.224508
G1 F15000
G1 X115.853 Y147.194 E.00779
G1 X115.514 Y146.839 E.00726
G1 X115.522 Y146.694 E.00214
G1 X115.028 Y145.93 F36000
; LINE_WIDTH: 0.102726
G1 F15000
G1 X114.973 Y145.852 E.00046
; LINE_WIDTH: 0.142604
G3 X114.785 Y145.578 I9.935 J-7.02 E.00271
; WIPE_START
G1 X114.973 Y145.852 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X114.61 Y144.452 Z5.4 F36000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.138018
G1 F15000
G1 X114.518 Y144.253 E.0017
; WIPE_START
G1 X114.61 Y144.452 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X120.545 Y139.742 Z5.4 F36000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.109105
G1 F15000
G1 X120.308 Y139.8 E.00132
G1 X120.703 Y139.926 F36000
; LINE_WIDTH: 0.120677
G1 F15000
G2 X120.389 Y139.719 I-9.621 J14.236 E.00239
; WIPE_START
G1 X120.703 Y139.926 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X124.718 Y133.435 Z5.4 F36000
G1 X141.918 Y105.629 Z5.4
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.100237
G1 F15000
G1 X141.842 Y105.531 E.00058
; LINE_WIDTH: 0.133007
G1 X141.703 Y105.363 E.0016
; LINE_WIDTH: 0.169154
G1 X141.561 Y105.199 E.00223
; LINE_WIDTH: 0.205097
G2 X140.801 Y104.439 I-7.028 J6.268 E.01422
; LINE_WIDTH: 0.169156
G1 X140.637 Y104.297 E.00223
; LINE_WIDTH: 0.132996
G1 X140.469 Y104.158 E.0016
; LINE_WIDTH: 0.100229
G1 X140.371 Y104.082 E.00058
; WIPE_START
G1 X140.469 Y104.158 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X136.947 Y110.93 Z5.4 F36000
G1 X115.628 Y151.918 Z5.4
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.100192
G1 F15000
G1 X115.531 Y151.842 E.00058
; LINE_WIDTH: 0.132921
G1 X115.363 Y151.703 E.0016
; LINE_WIDTH: 0.169057
G1 X115.199 Y151.561 E.00222
; LINE_WIDTH: 0.204997
G3 X114.439 Y150.801 I6.271 J-7.031 E.01421
; LINE_WIDTH: 0.169399
G1 X114.3 Y150.64 E.00218
; LINE_WIDTH: 0.13322
G1 X114.158 Y150.469 E.00164
; LINE_WIDTH: 0.100161
G1 X114.082 Y150.372 E.00058
; CHANGE_LAYER
; Z_HEIGHT: 5.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X114.158 Y150.469 E-.76
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L26
M991 S0 P25 ;notify layer change


G17
G3 Z5.4 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X131.398 Y137.396
G1 Z5.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F3187
G1 X124.602 Y137.396 E.22543
G1 X124.602 Y118.604 E.62334
G1 X131.398 Y118.604 E.22543
G1 X131.398 Y137.336 E.62135
G1 X131.79 Y137.788 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3187
M204 S6000
G1 X124.21 Y137.788 E.23291
G1 X124.21 Y118.212 E.60149
G1 X131.79 Y118.212 E.23291
G1 X131.79 Y137.728 E.59965
; WIPE_START
G1 F12000
M204 S10000
G1 X129.79 Y137.743 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X126.472 Y130.87 Z5.6 F36000
G1 X125.505 Y128.866 Z5.6
G1 Z5.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F3187
G1 X125.505 Y130.495 E.05401
G1 X130.495 Y125.505 E.23406
G1 X130.495 Y122.819 E.08912
G1 X127.184 Y119.508 E.15533
G1 X128.816 Y119.508 E.05416
G1 X125.505 Y122.819 E.15533
G1 X125.505 Y125.505 E.08912
G1 X130.495 Y130.495 E.23406
G1 X130.495 Y133.181 E.08912
G1 X127.184 Y136.492 E.15533
G1 X128.816 Y136.492 E.05416
G1 X125.505 Y133.181 E.15533
G1 X125.505 Y134.81 E.05401
G1 X130.877 Y119.126 F36000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.65532
G1 F3187
G1 X130.786 Y119.103 E.00466
; LINE_WIDTH: 0.60884
G1 X130.696 Y119.079 E.0043
; LINE_WIDTH: 0.539529
G1 X130.606 Y119.056 E.00378
G1 X125.394 Y119.056 E.21088
; LINE_WIDTH: 0.562357
G1 X125.304 Y119.079 E.00395
; LINE_WIDTH: 0.60883
G1 X125.214 Y119.103 E.0043
; LINE_WIDTH: 0.655304
G1 X125.123 Y119.126 E.00466
G1 X125.1 Y119.216 E.00466
; LINE_WIDTH: 0.60883
G1 X125.077 Y119.307 E.0043
; LINE_WIDTH: 0.539246
G1 X125.054 Y119.397 E.00377
G1 X125.054 Y136.603 E.69589
; LINE_WIDTH: 0.562357
G1 X125.077 Y136.693 E.00395
; LINE_WIDTH: 0.60883
G1 X125.1 Y136.784 E.0043
; LINE_WIDTH: 0.655304
G1 X125.123 Y136.874 E.00466
G1 X125.214 Y136.897 E.00466
; LINE_WIDTH: 0.60883
G1 X125.304 Y136.921 E.0043
; LINE_WIDTH: 0.539529
G1 X125.394 Y136.944 E.00378
G1 X130.606 Y136.944 E.21088
; LINE_WIDTH: 0.56236
G1 X130.696 Y136.921 E.00395
; LINE_WIDTH: 0.60884
G1 X130.786 Y136.897 E.0043
; LINE_WIDTH: 0.65532
G1 X130.877 Y136.874 E.00466
; LINE_WIDTH: 0.655317
G1 X130.9 Y136.784 E.00466
; LINE_WIDTH: 0.60883
G1 X130.923 Y136.693 E.0043
; LINE_WIDTH: 0.539226
G1 X130.946 Y136.603 E.00377
G1 X130.946 Y119.397 E.69587
; LINE_WIDTH: 0.562344
G1 X130.928 Y119.326 E.0031
; LINE_WIDTH: 0.60883
G1 X130.91 Y119.255 E.00338
; LINE_WIDTH: 0.655317
G1 X130.892 Y119.184 E.00366
; CHANGE_LAYER
; Z_HEIGHT: 5.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F10287.45
G1 X130.91 Y119.255 E-.76
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L27
M991 S0 P26 ;notify layer change


G17
G3 Z5.6 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X131.398 Y137.388
G1 Z5.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F3167
G1 X124.602 Y137.388 E.22543
G1 X124.602 Y118.612 E.62282
G1 X131.398 Y118.612 E.22543
G1 X131.398 Y137.328 E.62083
G1 X131.79 Y137.78 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3167
M204 S6000
G1 X124.21 Y137.78 E.23291
G1 X124.21 Y118.22 E.60102
G1 X131.79 Y118.22 E.23291
G1 X131.79 Y137.72 E.59917
; WIPE_START
G1 F12000
M204 S10000
G1 X129.79 Y137.736 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X125.505 Y134.81 Z5.8 F36000
G1 Z5.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F3167
G1 X125.505 Y133.181 E.05401
G1 X128.816 Y136.492 E.15533
G1 X127.184 Y136.492 E.05416
G1 X130.495 Y133.181 E.15533
G1 X130.495 Y130.495 E.08912
G1 X125.505 Y125.505 E.23406
G1 X125.505 Y122.819 E.08912
G1 X128.816 Y119.508 E.15533
G1 X127.184 Y119.508 E.05416
G1 X130.495 Y122.819 E.15533
G1 X130.495 Y125.505 E.08912
G1 X125.505 Y130.495 E.23406
G1 X125.505 Y128.866 E.05401
G1 X130.879 Y119.131 F36000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.65025
M73 P88 R1
G1 F3167
G1 X130.788 Y119.107 E.00466
; LINE_WIDTH: 0.60271
G1 X130.697 Y119.084 E.0043
; LINE_WIDTH: 0.531822
G1 X130.606 Y119.06 E.00375
G1 X125.394 Y119.06 E.2076
; LINE_WIDTH: 0.555174
G1 X125.303 Y119.084 E.00393
; LINE_WIDTH: 0.60272
G1 X125.212 Y119.107 E.0043
; LINE_WIDTH: 0.650267
G1 X125.121 Y119.131 E.00466
; LINE_WIDTH: 0.651554
G1 X125.099 Y119.22 E.00453
; LINE_WIDTH: 0.60658
G1 X125.076 Y119.308 E.0042
; LINE_WIDTH: 0.539239
G1 X125.054 Y119.397 E.00369
G1 X125.054 Y136.603 E.69588
; LINE_WIDTH: 0.561604
G1 X125.076 Y136.692 E.00386
; LINE_WIDTH: 0.60657
G1 X125.099 Y136.78 E.0042
; LINE_WIDTH: 0.651537
G1 X125.121 Y136.869 E.00453
; LINE_WIDTH: 0.650247
G1 X125.212 Y136.893 E.00466
; LINE_WIDTH: 0.6027
G1 X125.303 Y136.916 E.0043
; LINE_WIDTH: 0.531802
G1 X125.394 Y136.94 E.00375
G1 X130.606 Y136.94 E.20759
; LINE_WIDTH: 0.555154
G1 X130.697 Y136.916 E.00393
; LINE_WIDTH: 0.6027
G1 X130.788 Y136.893 E.0043
; LINE_WIDTH: 0.650247
G1 X130.879 Y136.869 E.00466
; LINE_WIDTH: 0.651534
G1 X130.901 Y136.78 E.00453
; LINE_WIDTH: 0.60656
G1 X130.924 Y136.692 E.0042
; LINE_WIDTH: 0.539219
G1 X130.946 Y136.603 E.00369
G1 X130.946 Y119.397 E.69586
; LINE_WIDTH: 0.561587
G1 X130.929 Y119.328 E.00302
; LINE_WIDTH: 0.60656
G1 X130.911 Y119.259 E.00328
; LINE_WIDTH: 0.651534
G1 X130.894 Y119.189 E.00354
; CHANGE_LAYER
; Z_HEIGHT: 5.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F10351.4
G1 X130.911 Y119.259 E-.76
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L28
M991 S0 P27 ;notify layer change


G17
G3 Z5.8 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X131.398 Y137.372
G1 Z5.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2501
G1 X124.602 Y137.372 E.22543
G1 X124.602 Y118.628 E.6218
G1 X131.398 Y118.628 E.22543
G1 X131.398 Y137.312 E.61981
G1 X131.79 Y137.764 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2501
M204 S6000
G1 X124.21 Y137.764 E.23291
M73 P89 R1
G1 X124.21 Y118.236 E.60007
G1 X131.79 Y118.236 E.23291
G1 X131.79 Y137.704 E.59822
; WIPE_START
G1 F12000
M204 S10000
G1 X129.79 Y137.72 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X125.024 Y137.024 Z6 F36000
G1 Z5.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2501
G1 X126.652 Y137.024 E.05401
G1 X131.05 Y132.626 E.20631
G1 X131.05 Y131.05 E.0523
G1 X124.95 Y124.95 E.28613
G1 X124.95 Y123.374 E.0523
G1 X129.348 Y118.976 E.20631
G1 X126.652 Y118.976 E.08944
G1 X131.05 Y123.374 E.20631
G1 X131.05 Y124.95 E.0523
G1 X124.95 Y131.05 E.28613
G1 X124.95 Y132.626 E.0523
G1 X129.348 Y137.024 E.20631
G1 X130.976 Y137.024 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 5.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X129.348 Y137.024 E-.61876
G1 X129.085 Y136.761 E-.14125
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L29
M991 S0 P28 ;notify layer change


G17
G3 Z6 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X131.398 Y137.348
G1 Z5.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2479
G1 X124.602 Y137.348 E.22543
G1 X124.602 Y118.652 E.62021
G1 X131.398 Y118.652 E.22543
G1 X131.398 Y137.288 E.61822
G1 X131.79 Y137.74 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2479
M204 S6000
G1 X124.21 Y137.74 E.23291
G1 X124.21 Y118.259 E.5986
G1 X131.79 Y118.259 E.23291
G1 X131.79 Y137.68 E.59675
; WIPE_START
G1 F12000
M204 S10000
G1 X129.79 Y137.696 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X130.953 Y137 Z6.2 F36000
G1 Z5.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2479
G1 X129.324 Y137 E.05401
G1 X124.95 Y132.626 E.20519
G1 X124.95 Y131.05 E.0523
G1 X131.05 Y124.95 E.28613
G1 X131.05 Y123.374 E.0523
G1 X126.676 Y119 E.20519
G1 X129.324 Y119 E.08785
G1 X124.95 Y123.374 E.20519
G1 X124.95 Y124.95 E.0523
G1 X131.05 Y131.05 E.28613
G1 X131.05 Y132.626 E.0523
G1 X126.676 Y137 E.20519
G1 X125.047 Y137 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X126.676 Y137 E-.61876
G1 X126.939 Y136.737 E-.14125
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L30
M991 S0 P29 ;notify layer change


G17
G3 Z6.2 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X131.398 Y137.315
G1 Z6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2477
G1 X124.602 Y137.315 E.22543
G1 X124.602 Y118.685 E.61802
G1 X131.398 Y118.685 E.22543
G1 X131.398 Y137.255 E.61602
G1 X131.79 Y137.707 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2477
M204 S6000
G1 X124.21 Y137.707 E.23291
G1 X124.21 Y118.293 E.59656
G1 X131.79 Y118.293 E.23291
G1 X131.79 Y137.647 E.59472
; WIPE_START
G1 F12000
M204 S10000
G1 X129.79 Y137.663 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X125.081 Y136.967 Z6.4 F36000
G1 Z6
M73 P90 R1
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2477
G1 X126.709 Y136.967 E.05401
G1 X131.05 Y132.626 E.20364
G1 X131.05 Y131.05 E.0523
G1 X124.95 Y124.95 E.28613
G1 X124.95 Y123.374 E.0523
G1 X129.291 Y119.033 E.20364
G1 X126.709 Y119.033 E.08566
G1 X131.05 Y123.374 E.20364
G1 X131.05 Y124.95 E.0523
G1 X124.95 Y131.05 E.28613
G1 X124.95 Y132.626 E.0523
G1 X129.291 Y136.967 E.20364
G1 X130.919 Y136.967 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 6.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X129.291 Y136.967 E-.61876
G1 X129.028 Y136.704 E-.14125
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L31
M991 S0 P30 ;notify layer change


G17
G3 Z6.4 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X131.398 Y137.274
G1 Z6.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2461
G1 X124.602 Y137.274 E.22543
G1 X124.602 Y118.726 E.61528
G1 X131.398 Y118.726 E.22543
G1 X131.398 Y137.214 E.61329
G1 X131.79 Y137.666 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2461
M204 S6000
G1 X124.21 Y137.666 E.23291
G1 X124.21 Y118.334 E.59403
G1 X131.79 Y118.334 E.23291
G1 X131.79 Y137.606 E.59219
; WIPE_START
G1 F12000
M204 S10000
G1 X129.79 Y137.622 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X130.878 Y136.926 Z6.6 F36000
G1 Z6.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2461
G1 X129.25 Y136.926 E.05401
G1 X124.95 Y132.626 E.2017
G1 X124.95 Y131.05 E.0523
G1 X131.05 Y124.95 E.28613
G1 X131.05 Y123.374 E.0523
G1 X126.75 Y119.074 E.2017
G1 X129.25 Y119.074 E.08292
G1 X124.95 Y123.374 E.2017
G1 X124.95 Y124.95 E.0523
G1 X131.05 Y131.05 E.28613
G1 X131.05 Y132.626 E.0523
G1 X126.75 Y136.926 E.2017
G1 X125.122 Y136.926 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 6.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X126.75 Y136.926 E-.61876
G1 X127.013 Y136.663 E-.14125
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L32
M991 S0 P31 ;notify layer change


G17
G3 Z6.6 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X131.398 Y137.225
G1 Z6.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2470
G1 X124.602 Y137.225 E.22543
G1 X124.602 Y118.775 E.61199
G1 X131.398 Y118.775 E.22543
G1 X131.398 Y137.165 E.61
G1 X131.79 Y137.617 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2470
M204 S6000
G1 X124.21 Y137.617 E.23291
G1 X124.21 Y118.383 E.59098
G1 X131.79 Y118.383 E.23291
G1 X131.79 Y137.557 E.58914
; WIPE_START
G1 F12000
M204 S10000
G1 X129.79 Y137.572 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X130.219 Y129.952 Z6.8 F36000
G1 X130.829 Y119.124 Z6.8
G1 Z6.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2470
G1 X129.2 Y119.124 E.05401
G1 X124.95 Y123.374 E.19938
G1 X124.95 Y124.95 E.0523
G1 X131.05 Y131.05 E.28613
G1 X131.05 Y132.626 E.0523
G1 X126.8 Y136.876 E.19938
G1 X129.2 Y136.876 E.07963
G1 X124.95 Y132.626 E.19938
G1 X124.95 Y131.05 E.0523
G1 X131.05 Y124.95 E.28613
G1 X131.05 Y123.374 E.0523
G1 X126.8 Y119.124 E.19938
G1 X125.171 Y119.124 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 6.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X126.8 Y119.124 E-.61876
G1 X127.063 Y119.387 E-.14125
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L33
M991 S0 P32 ;notify layer change


G17
G3 Z6.8 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X131.398 Y137.166
G1 Z6.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2590
G1 X124.602 Y137.166 E.22543
G1 X124.602 Y118.834 E.60812
G1 X131.398 Y118.834 E.22543
G1 X131.398 Y137.106 E.60613
G1 X131.79 Y137.558 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2590
M204 S6000
M73 P91 R1
G1 X124.21 Y137.558 E.23291
G1 X124.21 Y118.442 E.5874
G1 X131.79 Y118.442 E.23291
G1 X131.79 Y137.498 E.58555
; WIPE_START
G1 F12000
M204 S10000
G1 X129.79 Y137.514 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X131.02 Y136.788 Z7 F36000
G1 Z6.6
G1 E.8 F1800
; Slow Down Start
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.39244
G1 F3000;_EXTRUDE_SET_SPEED
G1 X125.04 Y136.788 E.1703
; Slow Down End
G1 X131.05 Y121.745 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2590
G1 X131.05 Y123.374 E.05401
G1 X127.266 Y119.59 E.17749
G1 X128.734 Y119.59 E.04868
G1 X124.95 Y123.374 E.17749
G1 X124.95 Y124.95 E.0523
G1 X131.05 Y131.05 E.28613
G1 X131.05 Y132.626 E.0523
G1 X127.266 Y136.41 E.17749
G1 X128.734 Y136.41 E.04868
G1 X124.95 Y132.626 E.17749
G1 X124.95 Y131.05 E.0523
G1 X131.05 Y124.95 E.28613
G1 X131.05 Y126.579 E.05401
G1 X131.02 Y119.212 F36000
; Slow Down Start
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.39244
G1 F3000;_EXTRUDE_SET_SPEED
G1 X125.04 Y119.212 E.1703
; Slow Down End
; CHANGE_LAYER
; Z_HEIGHT: 6.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F3000
G1 X127.04 Y119.212 E-.76
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L34
M991 S0 P33 ;notify layer change


G17
G3 Z7 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X131.398 Y137.099
G1 Z6.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2620
G1 X124.602 Y137.099 E.22543
G1 X124.602 Y118.901 E.60365
G1 X131.398 Y118.901 E.22543
G1 X131.398 Y137.039 E.60166
G1 X131.79 Y137.491 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2620
M204 S6000
G1 X124.21 Y137.491 E.23291
G1 X124.21 Y118.509 E.58326
G1 X131.79 Y118.509 E.23291
G1 X131.79 Y137.431 E.58141
; WIPE_START
G1 F12000
M204 S10000
G1 X129.79 Y137.447 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X125.001 Y136.7 Z7.2 F36000
G1 Z6.8
G1 E.8 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.43427
G1 F2620
G1 X130.939 Y136.7 E.18935
G1 X124.95 Y129.421 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2620
G1 X124.95 Y131.05 E.05401
G1 X131.05 Y124.95 E.28613
G1 X131.05 Y123.374 E.0523
G1 X127.375 Y119.699 E.17237
G1 X128.625 Y119.699 E.04144
G1 X124.95 Y123.374 E.17237
G1 X124.95 Y124.95 E.0523
G1 X131.05 Y131.05 E.28613
G1 X131.05 Y132.626 E.0523
G1 X127.375 Y136.301 E.17237
G1 X128.625 Y136.301 E.04144
G1 X124.95 Y132.626 E.17237
G1 X124.95 Y134.255 E.05401
G1 X125.001 Y119.3 F36000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.43426
G1 F2620
G1 X130.939 Y119.3 E.18934
; CHANGE_LAYER
; Z_HEIGHT: 7
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F12000
G1 X128.939 Y119.3 E-.76
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L35
M991 S0 P34 ;notify layer change


G17
G3 Z7.2 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X131.398 Y137.022
G1 Z7
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2559
G1 X124.602 Y137.022 E.22543
G1 X124.602 Y118.978 E.59855
G1 X131.398 Y118.978 E.22543
G1 X131.398 Y136.962 E.59656
G1 X131.79 Y137.414 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2559
M204 S6000
G1 X124.21 Y137.414 E.23291
G1 X124.21 Y118.586 E.57853
G1 X131.79 Y118.586 E.23291
G1 X131.79 Y137.354 E.57669
; WIPE_START
G1 F12000
M204 S10000
G1 X129.79 Y137.37 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X125.024 Y136.6 Z7.4 F36000
M73 P92 R1
G1 Z7
G1 E.8 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.47926
G1 F2559
G1 X130.916 Y136.6 E.20951
G1 X124.95 Y134.255 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2559
G1 X124.95 Y132.626 E.05401
G1 X128.503 Y136.179 E.16665
G1 X127.497 Y136.179 E.03335
G1 X131.05 Y132.626 E.16665
G1 X131.05 Y131.05 E.0523
G1 X124.95 Y124.95 E.28613
G1 X124.95 Y123.374 E.0523
G1 X128.503 Y119.821 E.16665
G1 X127.497 Y119.821 E.03335
G1 X131.05 Y123.374 E.16665
G1 X131.05 Y124.95 E.0523
G1 X124.95 Y131.05 E.28613
G1 X124.95 Y129.421 E.05401
G1 X125.024 Y119.4 F36000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.47927
G1 F2559
G1 X130.916 Y119.4 E.20952
; CHANGE_LAYER
; Z_HEIGHT: 7.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F12000
G1 X128.916 Y119.4 E-.76
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L36
M991 S0 P35 ;notify layer change


G17
G3 Z7.4 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X131.398 Y136.935
G1 Z7.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2535
G1 X124.602 Y136.935 E.22543
G1 X124.602 Y119.065 E.59278
G1 X131.398 Y119.065 E.22543
G1 X131.398 Y136.875 E.59079
G1 X131.79 Y137.327 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2535
M204 S6000
G1 X124.21 Y137.327 E.23291
G1 X124.21 Y118.673 E.57319
G1 X131.79 Y118.673 E.23291
G1 X131.79 Y137.267 E.57134
; WIPE_START
G1 F12000
M204 S10000
G1 X129.79 Y137.283 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X125.048 Y136.489 Z7.6 F36000
G1 Z7.2
G1 E.8 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.52744
G1 F2535
G1 X130.892 Y136.489 E.23075
G1 X124.95 Y129.421 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2535
G1 X124.95 Y131.05 E.05401
G1 X131.05 Y124.95 E.28613
G1 X131.05 Y123.374 E.0523
G1 X127.632 Y119.957 E.16031
G1 X128.368 Y119.957 E.02438
G1 X124.95 Y123.374 E.16031
G1 X124.95 Y124.95 E.0523
G1 X131.05 Y131.05 E.28613
G1 X131.05 Y132.626 E.0523
G1 X127.632 Y136.043 E.16031
G1 X128.368 Y136.043 E.02438
G1 X124.95 Y132.626 E.16031
G1 X124.95 Y134.255 E.05401
G1 X125.048 Y119.511 F36000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.52745
G1 F2535
G1 X130.892 Y119.511 E.23075
; CHANGE_LAYER
; Z_HEIGHT: 7.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F12000
G1 X128.892 Y119.511 E-.76
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L37
M991 S0 P36 ;notify layer change


G17
G3 Z7.6 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X131.398 Y136.837
G1 Z7.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2490
G1 X124.602 Y136.837 E.22543
G1 X124.602 Y119.163 E.5863
G1 X131.398 Y119.163 E.22543
G1 X131.398 Y136.777 E.58431
G1 X131.79 Y137.229 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2490
M204 S6000
G1 X124.21 Y137.229 E.23291
G1 X124.21 Y118.771 E.56718
G1 X131.79 Y118.771 E.23291
G1 X131.79 Y137.169 E.56534
; WIPE_START
G1 F12000
M204 S10000
G1 X129.79 Y137.185 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X125.074 Y136.365 Z7.8 F36000
G1 Z7.4
G1 E.8 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.58016
G1 F2490
G1 X130.866 Y136.365 E.25355
G1 X124.95 Y134.255 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2490
G1 X124.95 Y132.626 E.05401
G1 X128.217 Y135.893 E.15325
G1 X127.783 Y135.893 E.0144
G1 X131.05 Y132.626 E.15325
G1 X131.05 Y131.05 E.0523
G1 X124.95 Y124.95 E.28613
G1 X124.95 Y123.374 E.0523
G1 X128.217 Y120.107 E.15325
G1 X127.783 Y120.107 E.0144
G1 X131.05 Y123.374 E.15325
G1 X131.05 Y124.95 E.0523
G1 X124.95 Y131.05 E.28613
G1 X124.95 Y129.421 E.05401
G1 X125.074 Y119.635 F36000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.58018
G1 F2490
G1 X130.866 Y119.635 E.25355
; CHANGE_LAYER
; Z_HEIGHT: 7.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F11726.166
M73 P93 R1
G1 X128.866 Y119.635 E-.76
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L38
M991 S0 P37 ;notify layer change


G17
G3 Z7.8 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X131.398 Y136.728
G1 Z7.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2457
G1 X124.602 Y136.728 E.22543
G1 X124.602 Y119.272 E.57905
G1 X131.398 Y119.272 E.22543
G1 X131.398 Y136.668 E.57706
G1 X131.79 Y137.12 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2457
M204 S6000
G1 X124.21 Y137.12 E.23291
G1 X124.21 Y118.88 E.56047
G1 X131.79 Y118.88 E.23291
G1 X131.79 Y137.06 E.55863
; WIPE_START
G1 F12000
M204 S10000
G1 X129.79 Y137.076 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X125.103 Y136.227 Z8 F36000
G1 Z7.6
G1 E.8 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.63822
G1 F2457
G1 X130.837 Y136.227 E.27813
G1 X124.95 Y129.421 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2457
G1 X124.95 Y131.05 E.05401
G1 X131.05 Y124.95 E.28613
G1 X131.05 Y123.374 E.0523
G1 X127.95 Y120.274 E.1454
G1 X128.05 Y120.274 E.00331
G1 X124.95 Y123.374 E.1454
G1 X124.95 Y124.95 E.0523
G1 X131.05 Y131.05 E.28613
G1 X131.05 Y132.626 E.0523
G1 X127.95 Y135.726 E.1454
G1 X128.05 Y135.726 E.00331
G1 X124.95 Y132.626 E.1454
G1 X124.95 Y134.255 E.05401
G1 X125.103 Y119.773 F36000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.63823
G1 F2457
G1 X130.837 Y119.773 E.27813
; CHANGE_LAYER
; Z_HEIGHT: 7.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F10582.722
G1 X128.837 Y119.773 E-.76
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L39
M991 S0 P38 ;notify layer change


G17
G3 Z8 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X131.398 Y136.606
G1 Z7.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2644
G1 X124.602 Y136.606 E.22543
G1 X124.602 Y119.394 E.57096
G1 X131.398 Y119.394 E.22543
G1 X131.398 Y136.546 E.56897
G1 X131.79 Y136.998 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2644
M204 S6000
G1 X124.21 Y136.998 E.23291
G1 X124.21 Y119.002 E.55298
G1 X131.79 Y119.002 E.23291
G1 X131.79 Y136.938 E.55114
; WIPE_START
G1 F12000
M204 S10000
G1 X129.79 Y136.954 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X124.971 Y136.238 Z8.2 F36000
G1 Z7.8
G1 E.8 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.372785
G1 F2644
G1 X131.029 Y136.238 E.16286
G1 X131.029 Y135.908 E.00887
G1 X124.971 Y135.908 E.16286
G1 X124.971 Y136.178 E.00725
G1 X131.05 Y121.745 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2644
G1 X131.05 Y123.374 E.05401
G1 X128.136 Y120.461 E.13666
G1 X127.863 Y120.461 E.00906
G1 X124.95 Y123.374 E.13666
G1 X124.95 Y124.95 E.0523
G1 X131.05 Y131.05 E.28613
G1 X131.05 Y132.626 E.0523
G1 X128.136 Y135.539 E.13666
G1 X127.864 Y135.539 E.00905
G1 X124.95 Y132.626 E.13666
G1 X124.95 Y131.05 E.0523
G1 X131.05 Y124.95 E.28613
G1 X131.05 Y126.579 E.05401
G1 X131.029 Y119.927 F36000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.37279
G1 F2644
G1 X131.029 Y119.762 E.00443
G1 X124.971 Y119.762 E.16287
G1 X124.971 Y120.092 E.00887
G1 X131.029 Y120.092 E.16287
G1 X131.029 Y119.987 E.00282
; CHANGE_LAYER
; Z_HEIGHT: 8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F12000
G1 X131.029 Y120.092 E-.03988
G1 X129.134 Y120.092 E-.72012
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L40
M991 S0 P39 ;notify layer change


G17
G3 Z8.2 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X131.398 Y136.471
G1 Z8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2619
G1 X124.602 Y136.471 E.22543
G1 X124.602 Y119.529 E.562
G1 X131.398 Y119.529 E.22543
G1 X131.398 Y136.411 E.56001
G1 X131.79 Y136.863 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2619
M204 S6000
G1 X124.21 Y136.863 E.23291
G1 X124.21 Y119.137 E.54468
G1 X131.79 Y119.137 E.23291
G1 X131.79 Y136.803 E.54283
; WIPE_START
G1 F12000
M204 S10000
G1 X129.79 Y136.819 E-.76
; WIPE_END
G1 E-.04 F1800
M73 P94 R1
G1 X124.989 Y136.084 Z8.4 F36000
G1 Z8
G1 E.8 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.40928
G1 F2619
G1 X131.011 Y136.084 E.17979
G1 X131.011 Y135.718 E.01094
G1 X124.989 Y135.718 E.17979
G1 X124.989 Y136.024 E.00915
G1 X124.95 Y129.421 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2619
G1 X124.95 Y131.05 E.05401
G1 X131.05 Y124.95 E.28613
G1 X131.05 Y123.374 E.0523
G1 X128.345 Y120.669 E.1269
G1 X127.655 Y120.669 E.02286
G1 X124.95 Y123.374 E.1269
G1 X124.95 Y124.95 E.0523
G1 X131.05 Y131.05 E.28613
G1 X131.05 Y132.626 E.0523
G1 X128.345 Y135.331 E.1269
G1 X127.655 Y135.331 E.02286
G1 X124.95 Y132.626 E.1269
G1 X124.95 Y134.255 E.05401
G1 X131.011 Y120.099 F36000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.40928
G1 F2619
G1 X131.011 Y119.916 E.00547
G1 X124.989 Y119.916 E.17979
G1 X124.989 Y120.282 E.01094
G1 X131.011 Y120.282 E.17979
G1 X131.011 Y120.159 E.00368
; CHANGE_LAYER
; Z_HEIGHT: 8.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F12000
G1 X131.011 Y120.282 E-.04681
G1 X129.134 Y120.282 E-.71319
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L41
M991 S0 P40 ;notify layer change


G17
G3 Z8.4 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X131.398 Y136.321
G1 Z8.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2583
G1 X124.602 Y136.321 E.22543
G1 X124.602 Y119.679 E.55202
G1 X131.398 Y119.679 E.22543
G1 X131.398 Y136.261 E.55003
G1 X131.79 Y136.713 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2583
M204 S6000
G1 X124.21 Y136.713 E.23291
G1 X124.21 Y119.287 E.53543
G1 X131.79 Y119.287 E.23291
G1 X131.79 Y136.653 E.53359
; WIPE_START
G1 F12000
M204 S10000
G1 X129.79 Y136.669 E-.76
; WIPE_END
G1 E-.04 F1800
M73 P94 R0
G1 X125.01 Y135.913 Z8.6 F36000
G1 Z8.2
G1 E.8 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.45082
G1 F2583
G1 X130.99 Y135.913 E.1988
G1 X130.99 Y135.505 E.01356
G1 X125.01 Y135.505 E.1988
G1 X125.01 Y135.853 E.01156
G1 X124.95 Y134.255 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2583
G1 X124.95 Y132.626 E.05401
G1 X127.422 Y135.098 E.11595
G1 X128.578 Y135.098 E.03835
G1 X131.05 Y132.626 E.11595
G1 X131.05 Y131.05 E.0523
G1 X124.95 Y124.95 E.28613
G1 X124.95 Y123.374 E.0523
G1 X127.422 Y120.902 E.11595
G1 X128.578 Y120.902 E.03835
G1 X131.05 Y123.374 E.11595
G1 X131.05 Y124.95 E.0523
G1 X124.95 Y131.05 E.28613
G1 X124.95 Y129.421 E.05401
G1 X130.99 Y120.291 F36000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.450815
G1 F2583
G1 X130.99 Y120.087 E.00678
G1 X125.01 Y120.087 E.1988
G1 X125.01 Y120.495 E.01356
G1 X130.99 Y120.495 E.1988
G1 X130.99 Y120.351 E.00478
; CHANGE_LAYER
; Z_HEIGHT: 8.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F12000
G1 X130.99 Y120.495 E-.0547
G1 X129.134 Y120.495 E-.7053
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L42
M991 S0 P41 ;notify layer change


G17
G3 Z8.6 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X131.398 Y136.153
G1 Z8.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2562
G1 X124.602 Y136.153 E.22543
G1 X124.602 Y119.847 E.54092
G1 X131.398 Y119.847 E.22543
G1 X131.398 Y136.093 E.53893
G1 X131.79 Y136.545 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2562
M204 S6000
G1 X124.21 Y136.545 E.23291
G1 X124.21 Y119.455 E.52515
G1 X131.79 Y119.455 E.23291
G1 X131.79 Y136.485 E.52331
; WIPE_START
G1 F12000
M204 S10000
G1 X129.79 Y136.501 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X125.035 Y135.721 Z8.8 F36000
G1 Z8.4
G1 E.8 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.5008
G1 F2562
G1 X130.965 Y135.721 E.22129
G1 X130.965 Y135.263 E.01708
G1 X125.035 Y135.263 E.22129
G1 X125.035 Y135.661 E.01485
G1 X130.474 Y121.169 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2562
G1 X128.845 Y121.169 E.05401
G1 X131.05 Y123.374 E.10341
G1 X131.05 Y124.95 E.0523
G1 X124.95 Y131.05 E.28613
G1 X124.95 Y132.626 E.0523
G1 X127.155 Y134.831 E.10341
G1 X128.845 Y134.831 E.05608
G1 X131.05 Y132.626 E.10341
G1 X131.05 Y131.05 E.0523
G1 X124.95 Y124.95 E.28613
G1 X124.95 Y123.374 E.0523
M73 P95 R0
G1 X127.155 Y121.169 E.10341
G1 X125.526 Y121.169 E.05401
G1 X130.965 Y120.508 F36000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.5008
G1 F2562
G1 X130.965 Y120.279 E.00854
G1 X125.035 Y120.279 E.22129
G1 X125.035 Y120.737 E.01708
G1 X130.965 Y120.737 E.22129
G1 X130.965 Y120.568 E.0063
; CHANGE_LAYER
; Z_HEIGHT: 8.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F12000
G1 X130.965 Y120.737 E-.0642
G1 X129.134 Y120.737 E-.6958
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L43
M991 S0 P42 ;notify layer change


G17
G3 Z8.8 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X131.398 Y135.967
G1 Z8.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2514
G1 X124.602 Y135.967 E.22543
G1 X124.602 Y120.033 E.52856
G1 X131.398 Y120.033 E.22543
G1 X131.398 Y135.907 E.52657
G1 X131.79 Y136.359 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2514
M204 S6000
G1 X124.21 Y136.359 E.23291
G1 X124.21 Y119.641 E.5137
G1 X131.79 Y119.641 E.23291
G1 X131.79 Y136.299 E.51186
; WIPE_START
G1 F12000
M204 S10000
G1 X129.79 Y136.315 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X125.066 Y135.503 Z9 F36000
G1 Z8.6
G1 E.8 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.56303
G1 F2514
G1 X130.934 Y135.503 E.24873
G1 X130.934 Y134.983 E.02204
G1 X125.066 Y134.983 E.24873
G1 X125.066 Y135.443 E.0195
G1 X125.216 Y121.48 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2514
G1 X126.844 Y121.48 E.05401
G1 X124.95 Y123.374 E.08883
G1 X124.95 Y124.95 E.0523
G1 X131.05 Y131.05 E.28613
G1 X131.05 Y132.626 E.0523
G1 X129.156 Y134.52 E.08883
G1 X126.844 Y134.52 E.0767
G1 X124.95 Y132.626 E.08883
G1 X124.95 Y131.05 E.0523
G1 X131.05 Y124.95 E.28613
G1 X131.05 Y123.374 E.0523
G1 X129.156 Y121.48 E.08883
G1 X130.784 Y121.48 E.05401
G1 X130.934 Y120.757 F36000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.563025
G1 F2514
G1 X130.934 Y120.497 E.01102
G1 X125.066 Y120.497 E.24873
G1 X125.066 Y121.017 E.02204
G1 X130.934 Y121.017 E.24873
G1 X130.934 Y120.817 E.00848
; CHANGE_LAYER
; Z_HEIGHT: 8.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F12000
G1 X130.934 Y121.017 E-.07602
G1 X129.134 Y121.017 E-.68398
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L44
M991 S0 P43 ;notify layer change


G17
G3 Z9 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X131.398 Y135.759
G1 Z8.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2668
G1 X124.602 Y135.759 E.22543
G1 X124.602 Y120.241 E.51475
G1 X131.398 Y120.241 E.22543
G1 X131.398 Y135.699 E.51276
G1 X131.79 Y136.151 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2668
M204 S6000
G1 X124.21 Y136.151 E.23291
G1 X124.21 Y119.849 E.50091
G1 X131.79 Y119.849 E.23291
G1 X131.79 Y136.091 E.49907
; WIPE_START
G1 F12000
M204 S10000
G1 X129.79 Y136.107 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X124.994 Y135.367 Z9.2 F36000
G1 Z8.8
G1 E.8 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.41999
G1 F2668
G1 X131.006 Y135.367 E.18472
G1 X131.006 Y134.539 E.02545
G1 X124.994 Y134.539 E.18472
G1 X124.994 Y135.307 E.0236
G1 X125.408 Y134.953 F36000
; LINE_WIDTH: 0.49407
G1 F2668
G1 X130.532 Y134.953 E.18836
G1 X131.006 Y121.047 F36000
; LINE_WIDTH: 0.41999
G1 F2668
G1 X131.006 Y120.633 E.01272
G1 X124.994 Y120.633 E.18472
G1 X124.994 Y121.461 E.02545
G1 X131.006 Y121.461 E.18472
G1 X131.006 Y121.107 E.01088
G1 X125.408 Y121.047 F36000
; LINE_WIDTH: 0.49408
G1 F2668
G1 X130.532 Y121.047 E.18836
G1 X127.901 Y121.853 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2668
G1 X129.529 Y121.853 E.05401
G1 X131.05 Y123.374 E.07132
G1 X131.05 Y124.95 E.0523
G1 X124.95 Y131.05 E.28613
G1 X124.95 Y132.626 E.0523
G1 X126.471 Y134.147 E.07132
G1 X129.529 Y134.147 E.10146
G1 X131.05 Y132.626 E.07132
G1 X131.05 Y131.05 E.0523
G1 X124.95 Y124.95 E.28613
G1 X124.95 Y123.374 E.0523
G1 X126.471 Y121.853 E.07132
G1 X124.95 Y121.853 E.05043
G1 X124.95 Y121.961 E.00358
; CHANGE_LAYER
; Z_HEIGHT: 9
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X124.95 Y121.853 E-.04103
G1 X126.471 Y121.853 E-.57773
G1 X126.208 Y122.116 E-.14124
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L45
M991 S0 P44 ;notify layer change


G17
G3 Z9.2 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X131.398 Y135.525
G1 Z9
G1 E.8 F1800
; FEATURE: Inner wall
G1 F3222
G1 X124.602 Y135.525 E.22543
G1 X124.602 Y120.475 E.49926
G1 X131.398 Y120.475 E.22543
G1 X131.398 Y135.465 E.49727
G1 X131.79 Y135.917 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3222
M204 S6000
G1 X124.21 Y135.917 E.23291
G1 X124.21 Y120.083 E.48656
G1 X131.79 Y120.083 E.23291
M73 P96 R0
G1 X131.79 Y135.857 E.48472
; WIPE_START
G1 F12000
M204 S10000
G1 X129.79 Y135.873 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X124.966 Y133.92 Z9.4 F36000
G1 Z9
G1 E.8 F1800
; Slow Down Start
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.38292
G1 F3000;_EXTRUDE_SET_SPEED
G1 X124.965 Y122.168 E.32561
; Slow Down End
G1 X131.035 Y122.108 F36000
; Slow Down Start
G1 F3000;_EXTRUDE_SET_SPEED
G1 X131.035 Y133.86 E.32562
; Slow Down End
G1 X124.994 Y134.607 F36000
; LINE_WIDTH: 0.417481
G1 F3222
G1 X124.994 Y135.133 E.01606
G1 X131.006 Y135.133 E.18349
G3 X131.034 Y133.92 I14.817 J-.263 E.03705
G1 X130.876 Y134.076 E.00678
G1 X130.48 Y134.081 E.0121
G1 X125.124 Y134.076 E.16347
G1 X124.966 Y133.92 E.00678
G1 X124.992 Y134.547 E.01915
G1 X125.351 Y134.438 F36000
; LINE_WIDTH: 0.38055
G1 F3222
G1 X125.351 Y134.776 E.00929
G1 X130.649 Y134.776 E.14574
G1 X130.649 Y134.438 E.00929
G1 X125.411 Y134.438 E.14408
G1 X125.124 Y121.922 F36000
; LINE_WIDTH: 0.417472
G1 F3222
G3 X130.876 Y121.922 I2.876 J1276.481 E.17556
G1 X131.035 Y122.108 E.00746
G3 X131.006 Y120.867 I15.094 J-.978 E.03789
G1 X124.994 Y120.867 E.18349
G3 X124.965 Y122.108 I-15.123 J.263 E.03789
G1 X125.085 Y121.968 E.00562
G1 X125.351 Y121.562 F36000
; LINE_WIDTH: 0.38055
G1 F3222
G1 X130.649 Y121.562 E.14574
G1 X130.649 Y121.224 E.00929
G1 X125.351 Y121.224 E.14574
G1 X125.351 Y121.502 E.00764
G1 X127.641 Y122.311 F36000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F3222
G1 X126.013 Y122.311 E.05401
G1 X125.327 Y122.997 E.03216
G1 X125.327 Y125.327 E.07732
G1 X130.673 Y130.673 E.25075
G1 X130.673 Y133.003 E.07732
G1 X129.987 Y133.689 E.03216
G1 X126.013 Y133.689 E.13183
G1 X125.327 Y133.003 E.03216
G1 X125.327 Y130.673 E.07732
G1 X130.673 Y125.327 E.25075
G1 X130.673 Y122.997 E.07732
G1 X129.987 Y122.311 E.03216
G1 X128.359 Y122.311 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 9.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X129.987 Y122.311 E-.61876
G1 X130.25 Y122.574 E-.14124
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L46
M991 S0 P45 ;notify layer change


G17
G3 Z9.4 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X131.398 Y135.258
G1 Z9.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F15476.087
G1 X124.602 Y135.258 E.22543
G1 X124.602 Y120.742 E.48153
G1 X131.398 Y120.742 E.22543
G1 X131.398 Y135.198 E.47954
G1 X131.79 Y135.65 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S6000
G1 X124.21 Y135.65 E.23291
G1 X124.21 Y120.35 E.47014
G1 X131.79 Y120.35 E.23291
G1 X131.79 Y135.59 E.4683
; WIPE_START
M204 S10000
G1 X129.79 Y135.606 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X125.049 Y134.811 Z9.6 F36000
G1 Z9.2
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.52988
G1 F12937.408
G1 X130.891 Y134.811 E.23181
G1 X124.769 Y133.608 F36000
; FEATURE: Bridge
; LINE_WIDTH: 0.41296
; LAYER_HEIGHT: 0.4
G1 F3000
G1 X125.504 Y134.343 E.0567
G1 X126.159 Y134.343 E.03573
G1 X124.972 Y133.156 E.0916
G1 X124.972 Y132.501 E.03573
G1 X126.813 Y134.343 E.14213
G1 X127.468 Y134.343 E.03573
G1 X124.972 Y131.846 E.19266
G1 X124.972 Y131.192 E.03573
G1 X128.123 Y134.343 E.24319
G1 X128.778 Y134.343 E.03573
G1 X124.972 Y130.537 E.29371
G1 X124.972 Y129.882 E.03573
G1 X129.432 Y134.343 E.34424
G1 X130.087 Y134.343 E.03573
G1 X124.972 Y129.227 E.39477
G1 X124.972 Y128.573 E.03573
G1 X130.742 Y134.343 E.4453
G1 X131.028 Y134.343 E.01563
G1 X131.028 Y133.974 E.0201
G1 X124.972 Y127.918 E.46741
G1 X124.972 Y127.263 E.03573
G1 X131.028 Y133.32 E.46741
G1 X131.028 Y132.665 E.03573
G1 X124.972 Y126.609 E.46741
G1 X124.972 Y125.954 E.03573
G1 X131.028 Y132.01 E.46741
G1 X131.028 Y131.355 E.03573
G1 X124.972 Y125.299 E.46741
G1 X124.972 Y124.644 E.03573
G1 X131.028 Y130.701 E.46741
G1 X131.028 Y130.046 E.03573
G1 X124.972 Y123.99 E.46741
G1 X124.972 Y123.335 E.03573
G1 X131.028 Y129.391 E.46741
G1 X131.028 Y128.737 E.03573
G1 X124.972 Y122.68 E.46741
G1 X124.972 Y122.025 E.03573
G1 X131.028 Y128.082 E.46741
G1 X131.028 Y127.427 E.03573
G1 X125.258 Y121.657 E.44529
G1 X125.913 Y121.657 E.03573
G1 X131.028 Y126.772 E.39476
G1 X131.028 Y126.118 E.03573
G1 X126.568 Y121.657 E.34423
G1 X127.223 Y121.657 E.03573
G1 X131.028 Y125.463 E.29371
G1 X131.028 Y124.808 E.03573
G1 X127.877 Y121.657 E.24318
G1 X128.532 Y121.657 E.03573
G1 X131.028 Y124.154 E.19265
G1 X131.028 Y123.499 E.03573
G1 X129.187 Y121.657 E.14212
G1 X129.841 Y121.657 E.03573
G1 X131.028 Y122.844 E.09159
G1 X131.028 Y122.189 E.03573
G1 X130.294 Y121.455 E.05669
G1 X125.049 Y121.189 F36000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.52988
; LAYER_HEIGHT: 0.2
G1 F12937.408
G1 X130.891 Y121.189 E.23181
; CHANGE_LAYER
; Z_HEIGHT: 9.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F12937.408
G1 X128.891 Y121.189 E-.76
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L47
M991 S0 P46 ;notify layer change


G17
G3 Z9.6 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X131.398 Y134.947
G1 Z9.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F4914
G1 X124.602 Y134.947 E.22543
G1 X124.602 Y121.053 E.46091
G1 X131.398 Y121.053 E.22543
G1 X131.398 Y134.887 E.45892
G1 X131.79 Y135.339 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F4914
M204 S6000
G1 X124.21 Y135.339 E.23291
G1 X124.21 Y120.661 E.45104
G1 X131.79 Y120.661 E.23291
G1 X131.79 Y135.279 E.4492
; WIPE_START
G1 F12000
M204 S10000
G1 X129.79 Y135.295 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X124.766 Y134.006 Z9.8 F36000
G1 Z9.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42727
G1 F4914
G1 X125.374 Y134.614 E.02694
G1 X125.917 Y134.614 E.01702
G1 X124.935 Y133.632 E.0435
G1 X124.935 Y133.089 E.01702
G1 X126.461 Y134.614 E.06757
G1 X127.004 Y134.614 E.01702
G1 X124.935 Y132.545 E.09165
G1 X124.935 Y132.001 E.01702
G1 X127.548 Y134.614 E.11572
G1 X128.092 Y134.614 E.01702
G1 X124.935 Y131.458 E.1398
G1 X124.935 Y130.914 E.01702
G1 X128.635 Y134.614 E.16387
G1 X129.179 Y134.614 E.01702
G1 X124.935 Y130.371 E.18795
G1 X124.935 Y129.827 E.01702
G1 X129.722 Y134.614 E.21202
G1 X130.266 Y134.614 E.01702
G1 X124.935 Y129.284 E.2361
G1 X124.935 Y128.74 E.01702
M73 P97 R0
G1 X130.809 Y134.614 E.26017
G1 X131.065 Y134.614 E.008
G1 X131.065 Y134.326 E.00903
G1 X124.935 Y128.197 E.27149
G1 X124.935 Y127.653 E.01702
G1 X131.065 Y133.782 E.27149
G1 X131.065 Y133.239 E.01702
G1 X124.935 Y127.109 E.27149
G1 X124.935 Y126.566 E.01702
G1 X131.065 Y132.695 E.27149
G1 X131.065 Y132.152 E.01702
G1 X124.935 Y126.022 E.27149
G1 X124.935 Y125.479 E.01702
G1 X131.065 Y131.608 E.27149
G1 X131.065 Y131.065 E.01702
G1 X124.935 Y124.935 E.27149
G1 X124.935 Y124.392 E.01702
G1 X131.065 Y130.521 E.27149
G1 X131.065 Y129.978 E.01702
G1 X124.935 Y123.848 E.27149
G1 X124.935 Y123.305 E.01702
G1 X131.065 Y129.434 E.27149
G1 X131.065 Y128.89 E.01702
G1 X124.935 Y122.761 E.27149
G1 X124.935 Y122.217 E.01702
G1 X131.065 Y128.347 E.27149
G1 X131.065 Y127.803 E.01702
G1 X124.935 Y121.674 E.27149
G1 X124.935 Y121.386 E.00902
G1 X125.191 Y121.386 E.008
G1 X131.065 Y127.26 E.26017
G1 X131.065 Y126.716 E.01702
G1 X125.734 Y121.386 E.23609
G1 X126.278 Y121.386 E.01702
G1 X131.065 Y126.173 E.21202
G1 X131.065 Y125.629 E.01702
G1 X126.821 Y121.386 E.18794
G1 X127.365 Y121.386 E.01702
G1 X131.065 Y125.086 E.16387
G1 X131.065 Y124.542 E.01702
G1 X127.909 Y121.386 E.13979
G1 X128.452 Y121.386 E.01702
G1 X131.065 Y123.998 E.11572
G1 X131.065 Y123.455 E.01702
G1 X128.996 Y121.386 E.09164
G1 X129.539 Y121.386 E.01702
G1 X131.065 Y122.911 E.06757
G1 X131.065 Y122.368 E.01702
G1 X130.083 Y121.386 E.04349
G1 X130.626 Y121.386 E.01702
G1 X131.234 Y121.994 E.02693
; CHANGE_LAYER
; Z_HEIGHT: 9.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15000
G1 X130.626 Y121.386 E-.32675
G1 X130.083 Y121.386 E-.20655
G1 X130.505 Y121.808 E-.2267
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L48
M991 S0 P47 ;notify layer change


G17
G3 Z9.8 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X131.398 Y134.574
G1 Z9.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F4691
G1 X124.602 Y134.574 E.22543
G1 X124.602 Y121.426 E.43615
G1 X131.398 Y121.426 E.22543
G1 X131.398 Y134.514 E.43416
G1 X131.79 Y134.966 F36000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F4691
M204 S6000
G1 X124.21 Y134.966 E.23291
G1 X124.21 Y121.034 E.42811
G1 X131.79 Y121.034 E.23291
G1 X131.79 Y134.906 E.42626
; WIPE_START
G1 F12000
M204 S10000
G1 X129.79 Y134.922 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X130.465 Y134.411 Z10 F36000
G1 Z9.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42328
G1 F4691
G1 X131.065 Y133.811 E.02628
G1 X131.065 Y133.273 E.01667
G1 X130.097 Y134.241 E.04242
G1 X129.559 Y134.241 E.01667
G1 X131.065 Y132.735 E.066
G1 X131.065 Y132.197 E.01667
G1 X129.021 Y134.241 E.08958
G1 X128.483 Y134.241 E.01667
G1 X131.065 Y131.659 E.11316
G1 X131.065 Y131.121 E.01667
G1 X127.945 Y134.241 E.13673
G1 X127.407 Y134.241 E.01667
G1 X131.065 Y130.584 E.16031
G1 X131.065 Y130.046 E.01667
G1 X126.869 Y134.241 E.18389
G1 X126.332 Y134.241 E.01667
G1 X131.065 Y129.508 E.20747
G1 X131.065 Y128.97 E.01667
G1 X125.794 Y134.241 E.23105
G1 X125.256 Y134.241 E.01667
G1 X131.065 Y128.432 E.25462
G1 X131.065 Y127.894 E.01667
G1 X124.935 Y134.023 E.26867
G1 X124.935 Y133.485 E.01667
G1 X131.065 Y127.356 E.26867
G1 X131.065 Y126.818 E.01667
G1 X124.935 Y132.948 E.26867
G1 X124.935 Y132.41 E.01667
G1 X131.065 Y126.28 E.26867
G1 X131.065 Y125.742 E.01667
G1 X124.935 Y131.872 E.26867
G1 X124.935 Y131.334 E.01667
G1 X131.065 Y125.204 E.26867
G1 X131.065 Y124.667 E.01667
G1 X124.935 Y130.796 E.26867
G1 X124.935 Y130.258 E.01667
G1 X131.065 Y124.129 E.26867
G1 X131.065 Y123.591 E.01667
G1 X124.935 Y129.72 E.26867
G1 X124.935 Y129.182 E.01667
G1 X131.065 Y123.053 E.26867
G1 X131.065 Y122.515 E.01667
G1 X124.935 Y128.644 E.26867
G1 X124.935 Y128.106 E.01667
G1 X131.065 Y121.977 E.26867
G1 X131.065 Y121.759 E.00675
G1 X130.745 Y121.759 E.00992
G1 X124.935 Y127.568 E.25464
G1 X124.935 Y127.031 E.01667
G1 X130.207 Y121.759 E.23106
G1 X129.669 Y121.759 E.01667
G1 X124.935 Y126.493 E.20748
G1 X124.935 Y125.955 E.01667
G1 X129.131 Y121.759 E.18391
G1 X128.593 Y121.759 E.01667
G1 X124.935 Y125.417 E.16033
G1 X124.935 Y124.879 E.01667
G1 X128.055 Y121.759 E.13675
G1 X127.517 Y121.759 E.01667
G1 X124.935 Y124.341 E.11317
G1 X124.935 Y123.803 E.01667
G1 X126.979 Y121.759 E.08959
G1 X126.441 Y121.759 E.01667
G1 X124.935 Y123.265 E.06602
G1 X124.935 Y122.727 E.01667
G1 X125.903 Y121.759 E.04244
G1 X125.366 Y121.759 E.01667
G1 X124.766 Y122.359 E.0263
; CHANGE_LAYER
; Z_HEIGHT: 9.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X125.366 Y121.759 E-.3224
G1 X125.903 Y121.759 E-.20441
G1 X125.47 Y122.193 E-.2332
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L49
M991 S0 P48 ;notify layer change


G17
G3 Z10 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X131.398 Y132.913
G1 Z9.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F4781
G1 X124.602 Y132.913 E.22543
G1 X124.602 Y123.087 E.32593
G1 X131.398 Y123.087 E.22543
G1 X131.398 Y132.853 E.32394
; WIPE_START
G1 F15476.087
G1 X129.398 Y132.87 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X131.79 Y134.492 Z10.2 F36000
G1 Z9.8
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F4781
M204 S6000
G1 X124.21 Y134.492 E.23291
G1 X124.21 Y121.508 E.39899
G1 X131.79 Y121.508 E.23291
G1 X131.79 Y134.432 E.39714
; WIPE_START
G1 F12000
M204 S10000
G1 X129.79 Y134.448 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X130.736 Y133.135 Z10.2 F36000
G1 Z9.8
G1 E.8 F1800
; FEATURE: Top surface
G1 F4781
M204 S2000
G1 X131.583 Y133.982 E.03681
G1 X131.352 Y134.285
G1 X130.202 Y133.135 E.04996
G1 X129.669 Y133.135
G1 X130.819 Y134.285 E.04996
G1 X130.285 Y134.285
G1 X129.136 Y133.135 E.04996
G1 X128.603 Y133.135
G1 X129.752 Y134.285 E.04996
G1 X129.219 Y134.285
G1 X128.069 Y133.135 E.04996
G1 X127.536 Y133.135
G1 X128.686 Y134.285 E.04996
G1 X128.152 Y134.285
G1 X127.003 Y133.135 E.04996
G1 X126.47 Y133.135
G1 X127.619 Y134.285 E.04996
G1 X127.086 Y134.285
G1 X125.936 Y133.135 E.04996
G1 X125.403 Y133.135
G1 X126.553 Y134.285 E.04996
G1 X126.019 Y134.285
G1 X124.87 Y133.135 E.04996
G1 X124.417 Y133.216
G1 X125.486 Y134.285 E.04644
G1 X124.953 Y134.285
G1 X124.417 Y133.749 E.02327
; WIPE_START
G1 F12000
M204 S10000
G1 X124.953 Y134.285 E-.28781
G1 X125.486 Y134.285 E-.20264
G1 X124.985 Y133.783 E-.26956
; WIPE_END
G1 E-.04 F1800
G1 X125.53 Y132.749 Z10.2 F36000
G1 Z9.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42104
G1 F4781
G1 X124.935 Y132.154 E.02593
G1 X124.935 Y131.619 E.01648
G1 X125.895 Y132.58 E.04183
G1 X126.43 Y132.58 E.01648
G1 X124.935 Y131.085 E.06514
G1 X124.935 Y130.55 E.01648
G1 X126.965 Y132.58 E.08844
G1 X127.5 Y132.58 E.01648
G1 X124.935 Y130.015 E.11174
G1 X124.935 Y129.481 E.01648
G1 X128.034 Y132.58 E.13504
G1 X128.569 Y132.58 E.01648
G1 X124.935 Y128.946 E.15834
G1 X124.935 Y128.411 E.01648
G1 X129.104 Y132.58 E.18164
G1 X129.639 Y132.58 E.01648
G1 X124.935 Y127.876 E.20494
G1 X124.935 Y127.342 E.01648
G1 X130.173 Y132.58 E.22824
G1 X130.708 Y132.58 E.01648
M73 P98 R0
G1 X124.935 Y126.807 E.25155
G1 X124.935 Y126.272 E.01648
G1 X131.065 Y132.401 E.26709
G1 X131.065 Y131.867 E.01648
G1 X124.935 Y125.737 E.26709
G1 X124.935 Y125.203 E.01648
G1 X131.065 Y131.332 E.26709
G1 X131.065 Y130.797 E.01648
G1 X124.935 Y124.668 E.26709
G1 X124.935 Y124.133 E.01648
G1 X131.065 Y130.262 E.26709
G1 X131.065 Y129.728 E.01648
G1 X124.935 Y123.598 E.26709
G1 X124.935 Y123.42 E.00548
G1 X125.292 Y123.42 E.01099
G1 X131.065 Y129.193 E.25154
G1 X131.065 Y128.658 E.01648
G1 X125.827 Y123.42 E.22824
G1 X126.362 Y123.42 E.01648
G1 X131.065 Y128.123 E.20493
G1 X131.065 Y127.589 E.01648
G1 X126.896 Y123.42 E.18163
G1 X127.431 Y123.42 E.01648
G1 X131.065 Y127.054 E.15833
G1 X131.065 Y126.519 E.01648
G1 X127.966 Y123.42 E.13503
G1 X128.501 Y123.42 E.01648
G1 X131.065 Y125.985 E.11173
G1 X131.065 Y125.45 E.01648
G1 X129.035 Y123.42 E.08843
G1 X129.57 Y123.42 E.01648
G1 X131.065 Y124.915 E.06513
G1 X131.065 Y124.38 E.01648
G1 X130.105 Y123.42 E.04183
G1 X130.64 Y123.42 E.01648
G1 X131.234 Y124.015 E.02592
; WIPE_START
G1 F15000
G1 X130.64 Y123.42 E-.31965
G1 X130.105 Y123.42 E-.2032
G1 X130.546 Y123.862 E-.23715
; WIPE_END
G1 E-.04 F1800
G1 X131.583 Y122.251 Z10.2 F36000
G1 Z9.8
G1 E.8 F1800
; FEATURE: Top surface
; LINE_WIDTH: 0.42
G1 F4781
M204 S2000
G1 X131.047 Y121.715 E.02328
G1 X130.514 Y121.715
G1 X131.583 Y122.784 E.04645
G1 X131.13 Y122.865
G1 X129.98 Y121.715 E.04996
G1 X129.447 Y121.715
G1 X130.597 Y122.865 E.04996
G1 X130.064 Y122.865
G1 X128.914 Y121.715 E.04996
G1 X128.381 Y121.715
G1 X129.53 Y122.865 E.04996
G1 X128.997 Y122.865
G1 X127.847 Y121.715 E.04996
G1 X127.314 Y121.715
G1 X128.464 Y122.865 E.04996
G1 X127.931 Y122.865
G1 X126.781 Y121.715 E.04996
G1 X126.248 Y121.715
G1 X127.397 Y122.865 E.04996
G1 X126.864 Y122.865
G1 X125.714 Y121.715 E.04996
G1 X125.181 Y121.715
G1 X126.331 Y122.865 E.04996
G1 X125.798 Y122.865
G1 X124.648 Y121.715 E.04996
G1 X124.417 Y122.018
G1 X125.264 Y122.865 E.0368
; CHANGE_LAYER
; Z_HEIGHT: 10
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F12000
M204 S10000
G1 X124.417 Y122.018 E-.45513
G1 X124.648 Y121.715 E-.1446
G1 X124.946 Y122.013 E-.16028
; WIPE_END
G1 E-.04 F1800
;======== P2S layer_change gcode ==========
;===== 2025/11/04 ====






; update layer progress
M73 L50
M991 S0 P49 ;notify layer change


G17
G3 Z10.2 I1.217 J0 P1  F36000
;======== P2S timeslape gcode ==========
;===== 2025/06/16 ====
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firware, default turned on

M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
  M971 S11 C10 O0
  M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; OBJECT_ID: 75
G1 X131.79 Y133.781
G1 Z10
G1 E.8 F1800
; FEATURE: Outer wall
G1 F4302
M204 S6000
G1 X124.21 Y133.781 E.23291
G1 X124.21 Y122.219 E.35524
G1 X131.79 Y122.219 E.23291
G1 X131.79 Y133.721 E.3534
M204 S10000
G1 X131.583 Y133.216 F36000
; FEATURE: Top surface
G1 F4302
M204 S2000
G1 X131.225 Y133.573 E.01552
G1 X130.692 Y133.573
G1 X131.583 Y132.683 E.03869
G1 X131.583 Y132.15
G1 X130.159 Y133.573 E.06187
G1 X129.626 Y133.573
G1 X131.583 Y131.616 E.08504
G1 X131.583 Y131.083
G1 X129.092 Y133.573 E.10821
G1 X128.559 Y133.573
G1 X131.583 Y130.55 E.13138
G1 X131.583 Y130.017
G1 X128.026 Y133.573 E.15456
G1 X127.493 Y133.573
G1 X131.583 Y129.483 E.17773
G1 X131.583 Y128.95
G1 X126.959 Y133.573 E.2009
G1 X126.426 Y133.573
G1 X131.583 Y128.417 E.22407
G1 X131.583 Y127.883
G1 X125.893 Y133.573 E.24725
G1 X125.36 Y133.573
G1 X131.583 Y127.35 E.27042
G1 X131.583 Y126.817
G1 X124.826 Y133.573 E.29359
G1 X124.417 Y133.449
G1 X131.583 Y126.284 E.31137
G1 X131.583 Y125.75
G1 X124.417 Y132.916 E.31137
G1 X124.417 Y132.382
G1 X131.583 Y125.217 E.31137
G1 X131.583 Y124.684
G1 X124.417 Y131.849 E.31137
G1 X124.417 Y131.316
M73 P99 R0
G1 X131.583 Y124.151 E.31137
G1 X131.583 Y123.617
G1 X124.417 Y130.783 E.31137
G1 X124.417 Y130.249
G1 X131.583 Y123.084 E.31137
G1 X131.583 Y122.551
G1 X124.417 Y129.716 E.31137
G1 X124.417 Y129.183
G1 X131.173 Y122.427 E.29359
G1 X130.64 Y122.427
G1 X124.417 Y128.65 E.27041
G1 X124.417 Y128.116
G1 X130.107 Y122.427 E.24724
G1 X129.574 Y122.427
G1 X124.417 Y127.583 E.22407
G1 X124.417 Y127.05
G1 X129.04 Y122.427 E.2009
G1 X128.507 Y122.427
G1 X124.417 Y126.517 E.17772
G1 X124.417 Y125.983
G1 X127.974 Y122.427 E.15455
G1 X127.441 Y122.427
G1 X124.417 Y125.45 E.13138
G1 X124.417 Y124.917
G1 X126.907 Y122.427 E.10821
G1 X126.374 Y122.427
G1 X124.417 Y124.384 E.08503
G1 X124.417 Y123.85
G1 X125.841 Y122.427 E.06186
G1 X125.308 Y122.427
G1 X124.417 Y123.317 E.03869
G1 X124.417 Y122.784
G1 X124.774 Y122.427 E.01551
; close powerlost recovery
M1003 S0
; WIPE_START
G1 F12000
M204 S10000
G1 X124.417 Y122.784 E-.19187
G1 X124.417 Y123.317 E-.20264
G1 X125.097 Y122.637 E-.36549
; WIPE_END
G1 E-.04 F1800
M106 S0
M106 P2 S0
M981 S0 P20000 ; close spaghetti detector
; FEATURE: Custom
; MACHINE_END_GCODE_START
; filament end gcode 

;======== P2S end gcode ==========
;===== 2025/11/12 =====
M400 ; wait for buffer to clear
G92 E0 ; zero the extruder
G1 E-0.8 F1800 ; retract
G0 Z10.8 F900

; pull back filament to AMS
M620 S65535
T65535
G150.2
M621 S65535

G150.3

M400 ; wait all motion done

M1002 judge_flag timelapse_record_flag
M622 J1
    M991 S0 P-1 ;end smooth timelapse at safe pos
    M400 S5 ;wait for last picture to be taken
M623  ;end of "timelapse_record_flag"

M106 S0 ; turn off fan
M106 P2 S0 ; turn off remote part cooling fan
M106 P3 S0 ; turn off chamber cooling fan
M106 P10 S0 ; turn off left aux fan

M400 ; wait all motion done
M17 S
M17 Z0.4 ; lower z motor current to reduce impact if there is something in the bottom

    
        G1 Z85 F600
        G1 Z83
    

M400 P100
M17 R ; restore z current


M220 S100  ; Reset feedrate magnitude
M201.2 K1.0 ; Reset acc magnitude
M73.2 R1.0 ;Reset left time magnitude
M1002 set_gcode_claim_speed_level : 0

M1015.3 S0 ;disable clog detect
M1015.4 S0 K0 ;disable air printing detect

;=====printer finish air purification=========
M622.1 S0
M1002 judge_flag print_finish_air_filt_flag

M622 J1
M1002 gcode_claim_action : 66
M145 P1
M106 P2 S255
M400 S180
M106 P2 S0
M623

M622 J2
M1002 gcode_claim_action : 66
M145 P0
M106 P3 S255
M400 S180
M106 P3 S0
M623
;=====printer finish air purification=========

;=====printer finish  sound=========
M17
M400 S1
M1006 S1
M1006 A53 B10 L50 C53 D10 M50 E53 F10 N50 
M1006 A57 B10 L50 C57 D10 M50 E57 F10 N50 
M1006 A0 B15 L0 C0 D15 M0 E0 F15 N0 
M1006 A53 B10 L50 C53 D10 M50 E53 F10 N50 
M1006 A57 B10 L50 C57 D10 M50 E57 F10 N50 
M1006 A0 B15 L0 C0 D15 M0 E0 F15 N0 
M1006 A48 B10 L50 C48 D10 M50 E48 F10 N50 
M1006 A0 B15 L0 C0 D15 M0 E0 F15 N0 
M1006 A60 B10 L50 C60 D10 M50 E60 F10 N50 
M1006 W
;=====printer finish  sound=========
M400
M18

M104 S0 ; turn off hotend
M140 S0 ; turn off bed
M73 P100 R0
; EXECUTABLE_BLOCK_END

