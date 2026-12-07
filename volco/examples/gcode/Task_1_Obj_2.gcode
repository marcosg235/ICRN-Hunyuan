; HEADER_BLOCK_START
; BambuStudio 02.08.02.61
; model printing time: 17m 19s; total estimated time: 27m 36s
; total layer number: 105
; total filament length [mm] : 980.52
; total filament volume [cm^3] : 2358.43
; total filament weight [g] : 2.97
; filament_density: 1.26,1.26,1.27,1.19,1.24
; filament_diameter: 1.75,1.75,1.75,1.75,1.75
; max_z_height: 8.52
; filament: 1
; support_material_on_wipe_tower: 0
; HEADER_BLOCK_END

; CONFIG_BLOCK_START
; accel_to_decel_enable = 0
; accel_to_decel_factor = 50%
; activate_air_filtration = 0,0,0,0,0
; additional_cooling_fan_speed = 70,70,0,70,70
; additional_fan_full_speed_layer = 0,0,0,0,0
; alternate_extra_wall = 0
; ams_filament_load_time_ams = 0
; ams_filament_load_time_ams_lite = 0
; ams_filament_load_time_n3f_s = 0
; ams_filament_unload_time_ams = 0
; ams_filament_unload_time_ams_lite = 0
; ams_filament_unload_time_n3f_s = 0
; apply_scarf_seam_on_circles = 1
; auxiliary_fan = 1
; avoid_crossing_wall_includes_support = 0
; bed_custom_model = 
; bed_custom_texture = 
; bed_exclude_area = 0x0,18x0,18x28,0x28
; bed_heat_soak_area = 
; bed_temperature_formula = by_first_filament
; before_layer_change_gcode = 
; best_object_pos = 0.5,0.5
; bottom_color_penetration_layers = 7
; bottom_shell_layers = 7
; bottom_shell_thickness = 0
; bottom_surface_density = 100%
; bottom_surface_pattern = monotonic
; bridge_angle = 0
; bridge_flow = 1
; bridge_no_support = 0
; bridge_speed = 50
; brim_object_gap = 0.1
; brim_type = auto_brim
; brim_width = 5
; chamber_temperatures = 0,0,0,0,0
; change_filament_gcode = ;=X1 20251031=\nM620 S[next_extruder]A\nM204 S9000\nG1 Z{max_layer_z + 3.0} F1200\n\nG1 X70 F21000\nG1 Y245\nG1 Y265 F3000\nM400\nM106 P1 S0\nM106 P2 S0\n{if old_filament_temp > 142 && next_extruder < 255}\nM104 S[old_filament_temp]\n{endif}\n{if long_retractions_when_cut[previous_extruder]}\nM620.11 S1 I[previous_extruder] E-{retraction_distances_when_cut[previous_extruder]} F{flush_volumetric_speeds[previous_extruder]/2.4053*60}\n{else}\nM620.11 S0\n{endif}\nM400\nG1 X90 F3000\nG1 Y255 F4000\nG1 X100 F5000\nG1 X120 F15000\nG1 X20 Y50 F21000\nG1 Y-3\n{if toolchange_count == 2}\n; get travel path for change filament\nM620.1 X[travel_point_1_x] Y[travel_point_1_y] F21000 P0\nM620.1 X[travel_point_2_x] Y[travel_point_2_y] F21000 P1\nM620.1 X[travel_point_3_x] Y[travel_point_3_y] F21000 P2\n{endif}\nM620.1 E F{flush_volumetric_speeds[previous_extruder]/2.4053*60} T{flush_temperatures[previous_extruder]}\nT[next_extruder]\nM620.1 E F{flush_volumetric_speeds[next_extruder]/2.4053*60} T{flush_temperatures[next_extruder]}\n\n{if next_extruder < 255}\n{if long_retractions_when_cut[previous_extruder]}\nM620.11 S1 I[previous_extruder] E{retraction_distances_when_cut[previous_extruder]} F{flush_volumetric_speeds[previous_extruder]/2.4053*60}\nM628 S1\nG92 E0\nG1 E{retraction_distances_when_cut[previous_extruder]} F{flush_volumetric_speeds[previous_extruder]/2.4053*60}\nM400\nM629 S1\n{else}\nM620.11 S0\n{endif}\nG92 E0\n{if flush_length_1 > 1}\nM83\n; FLUSH_START\n; always use highest temperature to flush\nM400\n{if filament_type[next_extruder] == \"PETG\"}\nM109 S260\n{elsif filament_type[next_extruder] == \"PVA\"}\nM109 S210\n{else}\nM109 S{flush_temperatures[next_extruder]}\n{endif}\n{if flush_length_1 > 23.7}\nG1 E23.7 F{flush_volumetric_speeds[previous_extruder]/2.4053*60} ; do not need pulsatile flushing for start part\nG1 E{(flush_length_1 - 23.7) * 0.02} F50\nG1 E{(flush_length_1 - 23.7) * 0.23} F{flush_volumetric_speeds[previous_extruder]/2.4053*60}\nG1 E{(flush_length_1 - 23.7) * 0.02} F50\nG1 E{(flush_length_1 - 23.7) * 0.23} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{(flush_length_1 - 23.7) * 0.02} F50\nG1 E{(flush_length_1 - 23.7) * 0.23} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{(flush_length_1 - 23.7) * 0.02} F50\nG1 E{(flush_length_1 - 23.7) * 0.23} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\n{else}\nG1 E{flush_length_1} F{flush_volumetric_speeds[previous_extruder]/2.4053*60}\n{endif}\n; FLUSH_END\nG1 E-[old_retract_length_toolchange] F1800\nG1 E[old_retract_length_toolchange] F300\n{endif}\n\n{if flush_length_2 > 1}\n\nG91\nG1 X3 F12000; move aside to extrude\nG90\nM83\n\n; FLUSH_START\nG1 E{flush_length_2 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_2 * 0.02} F50\nG1 E{flush_length_2 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_2 * 0.02} F50\nG1 E{flush_length_2 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_2 * 0.02} F50\nG1 E{flush_length_2 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_2 * 0.02} F50\nG1 E{flush_length_2 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_2 * 0.02} F50\n; FLUSH_END\nG1 E-[new_retract_length_toolchange] F1800\nG1 E[new_retract_length_toolchange] F300\n{endif}\n\n{if flush_length_3 > 1}\n\nG91\nG1 X3 F12000; move aside to extrude\nG90\nM83\n\n; FLUSH_START\nG1 E{flush_length_3 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_3 * 0.02} F50\nG1 E{flush_length_3 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_3 * 0.02} F50\nG1 E{flush_length_3 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_3 * 0.02} F50\nG1 E{flush_length_3 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_3 * 0.02} F50\nG1 E{flush_length_3 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_3 * 0.02} F50\n; FLUSH_END\nG1 E-[new_retract_length_toolchange] F1800\nG1 E[new_retract_length_toolchange] F300\n{endif}\n\n{if flush_length_4 > 1}\n\nG91\nG1 X3 F12000; move aside to extrude\nG90\nM83\n\n; FLUSH_START\nG1 E{flush_length_4 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_4 * 0.02} F50\nG1 E{flush_length_4 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_4 * 0.02} F50\nG1 E{flush_length_4 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_4 * 0.02} F50\nG1 E{flush_length_4 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_4 * 0.02} F50\nG1 E{flush_length_4 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_4 * 0.02} F50\n; FLUSH_END\n{endif}\n; FLUSH_START\nM400\nM109 S[new_filament_temp]\nG1 E2 F{flush_volumetric_speeds[next_extruder]/2.4053*60} ;Compensate for filament spillage during waiting temperature\n; FLUSH_END\nM400\nG92 E0\nG1 E-[new_retract_length_toolchange] F1800\nM106 P1 S255\nM400 S3\n\nG1 X70 F5000\nG1 X90 F3000\nG1 Y255 F4000\nG1 X105 F5000\nG1 Y265 F5000\nG1 X70 F10000\nG1 X100 F5000\nG1 X70 F10000\nG1 X100 F5000\n\nG1 X70 F10000\nG1 X80 F15000\nG1 X60\nG1 X80\nG1 X60\nG1 X80 ; shake to put down garbage\nG1 X100 F5000\nG1 X165 F15000; wipe and shake\nG1 Y256 ; move Y to aside, prevent collision\nM400\nG1 Z{max_layer_z + 3.0} F3000\n{if layer_z <= (initial_layer_print_height + 0.001)}\nM204 S[initial_layer_acceleration]\n{else}\nM204 S[default_acceleration]\n{endif}\n{else}\nG1 X[x_after_toolchange] Y[y_after_toolchange] Z[z_after_toolchange] F12000\n{endif}\nM621 S[next_extruder]A\n
; circle_compensation_manual_offset = 0
; circle_compensation_speed = 200,200,200,200,200
; close_additional_fan_first_x_layers = 1,1,3,1,1
; close_fan_the_first_x_layers = 1,1,3,1,1
; complete_print_exhaust_fan_speed = 70,70,70,70,70
; cool_plate_temp = 35,35,0,35,35
; cool_plate_temp_initial_layer = 35,35,0,35,35
; cooling_filter_enabled = 0
; cooling_perimeter_transition_distance = 10,10,10,10,10
; cooling_slowdown_logic = uniform_cooling,uniform_cooling,uniform_cooling,uniform_cooling,uniform_cooling
; counter_coef_1 = 0,0,0,0,0
; counter_coef_2 = 0.008,0.008,0.008,0.008,0.008
; counter_coef_3 = -0.041,-0.041,-0.041,-0.041,-0.041
; counter_limit_max = 0.033,0.033,0.033,0.033,0.033
; counter_limit_min = -0.035,-0.035,-0.035,-0.035,-0.035
; counterbore_hole_bridging = none
; curr_bed_type = Textured PEI Plate
; default_acceleration = 4000
; default_ams_type = -1
; default_filament_colour = ;;;;
; default_filament_profile = "Bambu PLA Basic @BBL X1C"
; default_jerk = 0
; default_nozzle_volume_type = Standard
; default_print_profile = 0.20mm Standard @BBL X1C
; deretraction_speed = 30
; detect_floating_vertical_shell = 1
; detect_narrow_internal_solid_infill = 1
; detect_overhang_wall = 1
; detect_thin_wall = 0
; diameter_limit = 50,50,50,50,50
; draft_shield = disabled
; during_print_exhaust_fan_speed = 70,70,70,70,70
; elefant_foot_compensation = 0.15
; embedding_wall_into_infill = 0
; enable_arc_fitting = 1
; enable_circle_compensation = 0
; enable_filament_dynamic_map = 0
; enable_height_slowdown = 0
; enable_long_retraction_when_cut = 2
; enable_mixed_color_sublayer = 0
; enable_order_independent_overlap_carving = 0
; enable_overhang_bridge_fan = 1,1,1,1,1
; enable_overhang_speed = 1
; enable_pre_heating = 0
; enable_pressure_advance = 0,0,0,0,0
; enable_prime_tower = 0
; enable_support = 0
; enable_support_ironing = 0
; enable_tower_interface_features = 0
; enable_wrapping_detection = 0
; enforce_support_layers = 0
; eng_plate_temp = 0,0,70,60,0
; eng_plate_temp_initial_layer = 0,0,70,60,0
; ensure_vertical_shell_thickness = enabled
; exclude_object = 1
; extruder_ams_count = 1#0|4#0;1#0|4#0
; extruder_clearance_dist_to_rod = 33
; extruder_clearance_height_to_lid = 90
; extruder_clearance_height_to_rod = 34
; extruder_clearance_max_radius = 68
; extruder_colour = #018001
; extruder_max_nozzle_count = 1
; extruder_nozzle_stats = "High Flow#1"
; extruder_nozzle_stats_new = 
; extruder_offset = 0x2
; extruder_printable_area = 
; extruder_type = Direct Drive
; extruder_variant_list = "Direct Drive Standard,Direct Drive High Flow"
; fan_cooling_layer_time = 100,100,30,80,100
; fan_direction = left
; fan_max_speed = 100,100,90,30,100
; fan_min_speed = 100,100,40,20,100
; farthest_point_timelapse = 1
; filament_adaptive_volumetric_speed = 0,0,0,0,0
; filament_adhesiveness_category = 100,100,300,705,100
; filament_bridge_speed = 25,25,25,25,25
; filament_change_length = 5,5,10,10,10
; filament_change_length_nc = 10,10,10,10,10
; filament_colour = #FFFFFF;#545454;#00000000;#00000000;#161616
; filament_colour_type = 0;0;0;0;0
; filament_cooling_before_tower = 0,0,0,0,0
; filament_cost = 19.99,19.99,30,63.98,25.4
; filament_density = 1.26,1.26,1.27,1.19,1.24
; filament_dev_ams_drying_ams_limitations = 1;0;1;0;1;0;1;0;1;0
; filament_dev_ams_drying_heat_distortion_temperature = 45,45,75,50,45
; filament_dev_ams_drying_temperature = 45,45,45,45,45,45,45,45,65,65,55,55,60,60,50,50,45,45,45,45
; filament_dev_ams_drying_time = 12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12
; filament_dev_chamber_drying_bed_temperature = 70,70,80,80,70
; filament_dev_chamber_drying_time = 12,12,12,12,12
; filament_dev_drying_cooling_temperature = 45,45,55,45,45
; filament_dev_drying_softening_temperature = 50,50,60,55,50
; filament_diameter = 1.75,1.75,1.75,1.75,1.75
; filament_enable_overhang_speed = 1,1,1,1,1
; filament_end_gcode = "; filament end gcode \n\n";"; filament end gcode \n\n";"; filament end gcode \n\n";"; filament end gcode \n\n";"; filament end gcode \n\n"
; filament_extruder_compatibility = 0,0,0,0,0
; filament_extruder_variant = "Direct Drive High Flow";"Direct Drive High Flow";"Direct Drive High Flow";"Direct Drive High Flow";"Direct Drive High Flow"
; filament_flow_ratio = 0.98,0.98,0.95,1,0.95
; filament_flush_temp = 0,0,0,0,0
; filament_flush_temp_fast = 0,0,0,0,0
; filament_flush_volumetric_speed = 0,0,0,0,0
; filament_ids = GFA00;GFA00;GFG60;GFS05;GFL00
; filament_is_mixed = 0,0,0,0,0
; filament_is_support = 0,0,0,1,0
; filament_long_retractions_when_cut = 1,1,nil,1,nil
; filament_map = 1,1,1,1,1
; filament_map_2 = 0,0,0,0,0
; filament_map_mode = Auto For Flush
; filament_max_volumetric_speed = 29,29,11.5,6,15
; filament_metal_stickiness = None,None,High,None,None
; filament_minimal_purge_on_wipe_tower = 15,15,15,15,15
; filament_mixed_components = ""
; filament_mixed_gradient = 0,0,0,0,0
; filament_mixed_gradient_curve = ;;;;
; filament_mixed_gradient_per_part = 0,0,0,0,0
; filament_mixed_gradient_range = ""
; filament_mixed_sublayer_ratios = ""
; filament_multi_colour = #FFFFFF;#545454;#00000000;#00000000;#161616
; filament_notes = 
; filament_nozzle_map = 0,0,0,0,0
; filament_overhang_1_4_speed = 0,0,0,0,0
; filament_overhang_2_4_speed = 50,50,50,50,50
; filament_overhang_3_4_speed = 30,30,30,30,30
; filament_overhang_4_4_speed = 10,10,10,10,10
; filament_overhang_totally_speed = 10,10,10,10,10
; filament_pre_cooling_temperature = 0,0,0,0,0
; filament_pre_cooling_temperature_nc = 0,0,0,0,0
; filament_preheat_temperature_delta = 10,10,10,10,10
; filament_prime_volume = 30,30,45,45,45
; filament_prime_volume_nc = 60,60,60,60,60
; filament_printable = 3,3,3,3,3
; filament_ramming_travel_time = 0,0,0,0,0
; filament_ramming_travel_time_nc = 0,0,0,0,0
; filament_ramming_volumetric_speed = -1,-1,-1,-1,-1
; filament_ramming_volumetric_speed_nc = -1,-1,-1,-1,-1
; filament_retract_length_nc = 14,14,14,14,14
; filament_retraction_distances_when_cut = 18,18,nil,18,nil
; filament_retraction_length = 0.4,0.4,nil,nil,nil
; filament_scarf_gap = 0%,0%,0%,15%,15%
; filament_scarf_height = 10%,10%,10%,10%,10%
; filament_scarf_length = 10,10,10,10,10
; filament_scarf_seam_type = none,none,none,none,none
; filament_self_index = 1,2,3,4,5
; filament_settings_id = "Bambu PLA Basic @BBL X1C";"Bambu PLA Basic @BBL X1C";"PolyLite PETG @BBL X1C";"Bambu Support For PLA/PETG @BBL X1C";"PolyLite PLA @BBL X1C"
; filament_shrink = 100%,100%,100%,100%,100%
; filament_soluble = 0,0,0,0,0
; filament_start_gcode = "; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\nM142 P1 R35 S40\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}";"; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\nM142 P1 R35 S40\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}";"; filament start gcode\n{if (bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S180\n{elsif (bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S255\n{endif};Prevent PLA from jamming\n\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}";"; filament start gcode\n{if  (bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S255\n{elsif(bed_temperature[current_extruder] >35)||(bed_temperature_initial_layer[current_extruder] >35)}M106 P3 S180\n{endif}\n\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}";"; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}"
; filament_tower_interface_pre_extrusion_dist = 10,10,10,10,10
; filament_tower_interface_pre_extrusion_length = 0,0,0,0,0
; filament_tower_interface_print_temp = -1,-1,-1,-1,-1
; filament_tower_interface_purge_volume = 20,20,20,20,20
; filament_tower_ironing_area = 4,4,4,4,4
; filament_type = PLA;PLA;PETG;PLA;PLA
; filament_velocity_adaptation_factor = 1,1,1,1,1
; filament_vendor = "Bambu Lab";"Bambu Lab";Polymaker;"Bambu Lab";Polymaker
; filament_volume_map = 1,0,0,0,0
; filament_z_hop = 0.6,0.6,nil,nil,nil
; filename_format = {input_filename_base}_{filament_type[0]}_{print_time}.gcode
; fill_multiline = 1
; filter_out_gap_fill = 0
; first_layer_print_sequence = 0
; first_x_layer_fan_speed = 0,0,0,0,0
; first_x_layer_part_fan_speed = 0,0,0,0,0
; flush_into_infill = 0
; flush_into_objects = 0
; flush_into_support = 1
; flush_multiplier = 1
; flush_multiplier_fast = 1.2
; flush_volumes_matrix = 0,123,123,230,136,486,0,486,230,123,167,167,0,230,180,700,700,700,0,700,632,315,632,230,0
; flush_volumes_vector = 140,140,140,140,140,140,140,140,140,140
; full_fan_speed_layer = 0,0,0,0,0
; fuzzy_skin = none
; fuzzy_skin_first_layer = 0
; fuzzy_skin_mode = displacement
; fuzzy_skin_noise_type = classic
; fuzzy_skin_octaves = 4
; fuzzy_skin_persistence = 0.5
; fuzzy_skin_point_distance = 0.8
; fuzzy_skin_scale = 1
; fuzzy_skin_thickness = 0.3
; gap_infill_speed = 210
; gcode_add_line_number = 0
; gcode_flavor = marlin
; grab_length = 0
; group_algo_with_time = 0
; has_filament_switcher = 0
; has_scarf_joint_seam = 0
; head_wrap_detect_zone = 
; hole_coef_1 = 0,0,0,0,0
; hole_coef_2 = -0.008,-0.008,-0.008,-0.008,-0.008
; hole_coef_3 = 0.23415,0.23415,0.23415,0.23415,0.23415
; hole_limit_max = 0.22,0.22,0.22,0.22,0.22
; hole_limit_min = 0.088,0.088,0.088,0.088,0.088
; host_type = octoprint
; hot_plate_temp = 55,55,70,60,55
; hot_plate_temp_initial_layer = 55,55,70,60,55
; hotend_cooling_rate = 2
; hotend_heating_rate = 2
; impact_strength_z = 13.8,13.8,10,10,10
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
; inner_wall_speed = 120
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
; internal_solid_infill_speed = 150
; ironing_direction = 45
; ironing_fan_speed = -1,-1,-1,-1,-1
; ironing_flow = 8%
; ironing_inset = 0.21
; ironing_pattern = zig-zag
; ironing_spacing = 0.15
; ironing_speed = 30
; ironing_type = no ironing
; is_infill_first = 0
; layer_change_gcode = ; layer num/total_layer_count: {layer_num+1}/[total_layer_count]\n; update layer progress\nM73 L{layer_num+1}\nM991 S0 P{layer_num} ;notify layer change
; layer_height = 0.08
; line_width = 0.42
; locked_skeleton_infill_pattern = zigzag
; locked_skin_infill_pattern = crosszag
; long_retractions_when_cut = 0
; long_retractions_when_ec = 0,0,0,0,0
; machine_bed_mass_Y = 0
; machine_end_gcode = ;===== date: 20240528 =====================\nM400 ; wait for buffer to clear\nG92 E0 ; zero the extruder\nG1 E-0.8 F1800 ; retract\nG1 Z{max_layer_z + 0.5} F900 ; lower z a little\nG1 X65 Y245 F12000 ; move to safe pos\nG1 Y265 F3000\n\nG1 X65 Y245 F12000\nG1 Y265 F3000\nM140 S0 ; turn off bed\nM106 S0 ; turn off fan\nM106 P2 S0 ; turn off remote part cooling fan\nM106 P3 S0 ; turn off chamber cooling fan\n\nG1 X100 F12000 ; wipe\n; pull back filament to AMS\nM620 S255\nG1 X20 Y50 F12000\nG1 Y-3\nT255\nG1 X65 F12000\nG1 Y265\nG1 X100 F12000 ; wipe\nM621 S255\nM104 S0 ; turn off hotend\n\nM622.1 S1 ; for prev firware, default turned on\nM1002 judge_flag timelapse_record_flag\nM622 J1\n    M400 ; wait all motion done\n    M991 S0 P-1 ;end smooth timelapse at safe pos\n    M400 S3 ;wait for last picture to be taken\nM623; end of \"timelapse_record_flag\"\n\nM400 ; wait all motion done\nM17 S\nM17 Z0.4 ; lower z motor current to reduce impact if there is something in the bottom\n{if (max_layer_z + 100.0) < 250}\n    G1 Z{max_layer_z + 100.0} F600\n    G1 Z{max_layer_z +98.0}\n{else}\n    G1 Z250 F600\n    G1 Z248\n{endif}\nM400 P100\nM17 R ; restore z current\n\nM220 S100  ; Reset feedrate magnitude\nM201.2 K1.0 ; Reset acc magnitude\nM73.2   R1.0 ;Reset left time magnitude\nM1002 set_gcode_claim_speed_level : 0\n;=====printer finish  sound=========\nM17\nM400 S1\nM1006 S1\nM1006 A0 B20 L100 C37 D20 M40 E42 F20 N60\nM1006 A0 B10 L100 C44 D10 M60 E44 F10 N60\nM1006 A0 B10 L100 C46 D10 M80 E46 F10 N80\nM1006 A44 B20 L100 C39 D20 M60 E48 F20 N60\nM1006 A0 B10 L100 C44 D10 M60 E44 F10 N60\nM1006 A0 B10 L100 C0 D10 M60 E0 F10 N60\nM1006 A0 B10 L100 C39 D10 M60 E39 F10 N60\nM1006 A0 B10 L100 C0 D10 M60 E0 F10 N60\nM1006 A0 B10 L100 C44 D10 M60 E44 F10 N60\nM1006 A0 B10 L100 C0 D10 M60 E0 F10 N60\nM1006 A0 B10 L100 C39 D10 M60 E39 F10 N60\nM1006 A0 B10 L100 C0 D10 M60 E0 F10 N60\nM1006 A0 B10 L100 C48 D10 M60 E44 F10 N100\nM1006 A0 B10 L100 C0 D10 M60 E0 F10  N100\nM1006 A49 B20 L100 C44 D20 M100 E41 F20 N100\nM1006 A0 B20 L100 C0 D20 M60 E0 F20 N100\nM1006 A0 B20 L100 C37 D20 M30 E37 F20 N60\nM1006 W\n\nM17 X0.8 Y0.8 Z0.5 ; lower motor current to 45% power\nM960 S5 P0 ; turn off logo lamp\n
; machine_hotend_change_time = 0
; machine_load_filament_time = 29
; machine_max_acceleration_e = 5000,5000
; machine_max_acceleration_extruding = 20000,20000
; machine_max_acceleration_retracting = 5000,5000
; machine_max_acceleration_travel = 9000,9000
; machine_max_acceleration_x = 20000,20000
; machine_max_acceleration_y = 20000,20000
; machine_max_acceleration_z = 500,500
; machine_max_force_Y = 0
; machine_max_jerk_e = 2.5,2.5
; machine_max_jerk_x = 9,9
; machine_max_jerk_y = 9,9
; machine_max_jerk_z = 3,3
; machine_max_printed_mass = 0
; machine_max_speed_e = 30,30
; machine_max_speed_x = 500,500
; machine_max_speed_y = 500,500
; machine_max_speed_z = 20,20
; machine_min_extruding_rate = 0
; machine_min_travel_rate = 0
; machine_pause_gcode = M400 U1
; machine_prepare_compensation_time = 260
; machine_start_gcode = ;===== machine: X1-0.4 ====================\n;===== date: 20251031 ==================\n;===== start printer sound ================\nM17\nM400 S1\nM1006 S1\nM1006 A0 B10 L100 C37 D10 M60 E37 F10 N60\nM1006 A0 B10 L100 C41 D10 M60 E41 F10 N60\nM1006 A0 B10 L100 C44 D10 M60 E44 F10 N60\nM1006 A0 B10 L100 C0 D10 M60 E0 F10 N60\nM1006 A46 B10 L100 C43 D10 M70 E39 F10 N100\nM1006 A0 B10 L100 C0 D10 M60 E0 F10 N100\nM1006 A43 B10 L100 C0 D10 M60 E39 F10 N100\nM1006 A0 B10 L100 C0 D10 M60 E0 F10 N100\nM1006 A41 B10 L100 C0 D10 M100 E41 F10 N100\nM1006 A44 B10 L100 C0 D10 M100 E44 F10 N100\nM1006 A49 B10 L100 C0 D10 M100 E49 F10 N100\nM1006 A0 B10 L100 C0 D10 M100 E0 F10 N100\nM1006 A48 B10 L100 C44 D10 M60 E39 F10 N100\nM1006 A0 B10 L100 C0 D10 M60 E0 F10 N100\nM1006 A44 B10 L100 C0 D10 M90 E39 F10 N100\nM1006 A0 B10 L100 C0 D10 M60 E0 F10 N100\nM1006 A46 B10 L100 C43 D10 M60 E39 F10 N100\nM1006 W\n;===== turn on the HB fan =================\nM104 S75 ;set extruder temp to turn on the HB fan and prevent filament oozing from nozzle\n;===== reset machine status =================\nM290 X40 Y40 Z2.6666666\nG91\nM17 Z0.4 ; lower the z-motor current\nG380 S2 Z30 F300 ; G380 is same as G38; lower the hotbed , to prevent the nozzle is below the hotbed\nG380 S2 Z-25 F300 ;\nG1 Z5 F300;\nG90\nM17 X1.2 Y1.2 Z0.75 ; reset motor current to default\nM960 S5 P1 ; turn on logo lamp\nG90\nM220 S100 ;Reset Feedrate\nM221 S100 ;Reset Flowrate\nM73.2   R1.0 ;Reset left time magnitude\nM1002 set_gcode_claim_speed_level : 5\nM221 X0 Y0 Z0 ; turn off soft endstop to prevent protential logic problem\nG29.1 Z{+0.0} ; clear z-trim value first\nM204 S10000 ; init ACC set to 10m/s^2\n\n;===== heatbed preheat ====================\nM1002 gcode_claim_action:54\nM140 S[bed_temperature_initial_layer_single] ;set bed temp\nM190 S[bed_temperature_initial_layer_single] ;wait for bed temp\n\n{if scan_first_layer}\n;=========register first layer scan=====\nM977 S1 P60\n{endif}\n\n;=============turn on fans to prevent PLA jamming=================\n{if filament_type[initial_no_support_extruder]==\"PLA\"}\n    {if (bed_temperature[initial_no_support_extruder] >45)||(bed_temperature_initial_layer[initial_no_support_extruder] >45)}\n    M106 P3 S180\n    {endif};Prevent PLA from jamming\n    M142 P1 R35 S40\n{endif}\nM106 P2 S100 ; turn on big fan ,to cool down toolhead\n\n;===== prepare print temperature and material ==========\nM104 S[nozzle_temperature_initial_layer] ;set extruder temp\nG91\nG0 Z10 F1200\nG90\nG28 X\nM975 S1 ; turn on\nG1 X60 F12000\nG1 Y245\nG1 Y265 F3000\nM620 M\nM620 S[initial_no_support_extruder]A   ; switch material if AMS exist\n    M109 S[nozzle_temperature_initial_layer]\n    G1 X120 F12000\n\n    G1 X20 Y50 F12000\n    G1 Y-3\n    T[initial_no_support_extruder]\n    G1 X54 F12000\n    G1 Y265\n    M400\nM621 S[initial_no_support_extruder]A\nM620.1 E F{flush_volumetric_speeds[initial_no_support_extruder]/2.4053*60} T{flush_temperatures[initial_no_support_extruder]}\n\nM412 S1 ; ===turn on filament runout detection===\n\nM109 S250 ;set nozzle to common flush temp\nM106 P1 S0\nG92 E0\nG1 E50 F200\nM400\nM104 S[nozzle_temperature_initial_layer]\nG92 E0\nG1 E50 F200\nM400\nM106 P1 S255\nG92 E0\nG1 E5 F300\nM109 S{nozzle_temperature_initial_layer[initial_no_support_extruder]-20} ; drop nozzle temp, make filament shink a bit\nG92 E0\nG1 E-0.5 F300\n\nG1 X70 F9000\nG1 X76 F15000\nG1 X65 F15000\nG1 X76 F15000\nG1 X65 F15000; shake to put down garbage\nG1 X80 F6000\nG1 X95 F15000\nG1 X80 F15000\nG1 X165 F15000; wipe and shake\nM400\nM106 P1 S0\n;===== prepare print temperature and material end =====\n\n\n;===== wipe nozzle ===============================\nM1002 gcode_claim_action : 14\nM975 S1\nM106 S255\nG1 X65 Y230 F18000\nG1 Y264 F6000\nM109 S{nozzle_temperature_initial_layer[initial_no_support_extruder]-20}\nG1 X100 F18000 ; first wipe mouth\n\nG0 X135 Y253 F20000  ; move to exposed steel surface edge\nG28 Z P0 T300; home z with low precision,permit 300deg temperature\nG29.2 S0 ; turn off ABL\nG0 Z5 F20000\n\nG1 X60 Y265\nG92 E0\nG1 E-0.5 F300 ; retrack more\nG1 X100 F5000; second wipe mouth\nG1 X70 F15000\nG1 X100 F5000\nG1 X70 F15000\nG1 X100 F5000\nG1 X70 F15000\nG1 X100 F5000\nG1 X70 F15000\nG1 X90 F5000\nG0 X128 Y261 Z-1.5 F20000  ; move to exposed steel surface and stop the nozzle\nM104 S140 ; set temp down to heatbed acceptable\nM106 S255 ; turn on fan (G28 has turn off fan)\n\nM221 S; push soft endstop status\nM221 Z0 ;turn off Z axis endstop\nG0 Z0.5 F20000\nG0 X125 Y259.5 Z-1.01\nG0 X131 F211\nG0 X124\nG0 Z0.5 F20000\nG0 X125 Y262.5\nG0 Z-1.01\nG0 X131 F211\nG0 X124\nG0 Z0.5 F20000\nG0 X125 Y260.0\nG0 Z-1.01\nG0 X131 F211\nG0 X124\nG0 Z0.5 F20000\nG0 X125 Y262.0\nG0 Z-1.01\nG0 X131 F211\nG0 X124\nG0 Z0.5 F20000\nG0 X125 Y260.5\nG0 Z-1.01\nG0 X131 F211\nG0 X124\nG0 Z0.5 F20000\nG0 X125 Y261.5\nG0 Z-1.01\nG0 X131 F211\nG0 X124\nG0 Z0.5 F20000\nG0 X125 Y261.0\nG0 Z-1.01\nG0 X131 F211\nG0 X124\nG0 X128\nG2 I0.5 J0 F300\nG2 I0.5 J0 F300\nG2 I0.5 J0 F300\nG2 I0.5 J0 F300\n\nM109 S140 ; wait nozzle temp down to heatbed acceptable\nG2 I0.5 J0 F3000\nG2 I0.5 J0 F3000\nG2 I0.5 J0 F3000\nG2 I0.5 J0 F3000\n\nM221 R; pop softend status\nG1 Z10 F1200\nM400\nG1 Z10\nG1 F30000\nG1 X128 Y128\nG29.2 S1 ; turn on ABL\n;G28 ; home again after hard wipe mouth\nM106 S0 ; turn off fan , too noisy\n;===== wipe nozzle end ================================\n\n;===== check scanner clarity ===========================\nG1 X128 Y128 F24000\nG28 Z P0\nM972 S5 P0\nG1 X230 Y15 F24000\n;===== check scanner clarity end =======================\n\n;===== bed leveling ==================================\nM1002 judge_flag g29_before_print_flag\nM622 J1\n\n    M1002 gcode_claim_action : 1\n    G29 A X{first_layer_print_min[0]} Y{first_layer_print_min[1]} I{first_layer_print_size[0]} J{first_layer_print_size[1]}\n    M400\n    M500 ; save cali data\n\nM623\n;===== bed leveling end ================================\n\n;===== home after wipe mouth============================\nM1002 judge_flag g29_before_print_flag\nM622 J0\n\n    M1002 gcode_claim_action : 13\n    G28\n\nM623\n;===== home after wipe mouth end =======================\n\nM975 S1 ; turn on vibration supression\n\n;=============turn on fans to prevent PLA jamming=================\n{if filament_type[initial_no_support_extruder]==\"PLA\"}\n    {if (bed_temperature[initial_no_support_extruder] >45)||(bed_temperature_initial_layer[initial_no_support_extruder] >45)}\n    M106 P3 S180\n    {endif};Prevent PLA from jamming\n    M142 P1 R35 S40\n{endif}\nM106 P2 S100 ; turn on big fan ,to cool down toolhead\n\nM104 S{nozzle_temperature_initial_layer[initial_no_support_extruder]} ; set extrude temp earlier, to reduce wait time\n\n;===== mech mode fast check============================\nG1 X128 Y128 Z10 F20000\nM400 P200\nM970.3 Q1 A7 B30 C80  H15 K0\nM974 Q1 S2 P0\n\nG1 X128 Y128 Z10 F20000\nM400 P200\nM970.3 Q0 A7 B30 C90 Q0 H15 K0\nM974 Q0 S2 P0\n\nM975 S1\nG1 F30000\nG1 X230 Y15\nG28 X ; re-home XY\n;===== mech mode fast check============================\n\n{if scan_first_layer}\n;start heatbed  scan====================================\nM976 S2 P1\nG90\nG1 X128 Y128 F20000\nM976 S3 P2  ;register void printing detection\n{endif}\n\n;===== nozzle load line ===============================\nM975 S1\nG90\nM83\nT1000\nG1 X18.0 Y1.0 Z0.8 F18000;Move to start position\nM109 S{nozzle_temperature[initial_no_support_extruder]}\nG1 Z0.2\nG0 E2 F300\nG0 X240 E15 F{outer_wall_volumetric_speed/(0.3*0.5)     * 60}\nG0 Y11 E0.700 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\nG0 X239.5\nG0 E0.2\nG0 Y1.5 E0.700\nG0 X231 E0.700 F{outer_wall_volumetric_speed/(0.3*0.5)     * 60}\nM400\n\n;===== for Textured PEI Plate , lower the nozzle as the nozzle was touching topmost of the texture when homing ==\n;curr_bed_type={curr_bed_type}\n{if curr_bed_type==\"Textured PEI Plate\"}\nG29.1 Z{-0.04} ; for Textured PEI Plate\n{endif}\n\n;===== draw extrinsic para cali paint =================\nM1002 judge_flag extrude_cali_flag\nM622 J1\n\n    M1002 gcode_claim_action : 8\n\n    T1000\n\n    G0 F1200.0 X231 Y12   Z0.2 E0.577\n    G0 F1200.0 X226 Y12   Z0.2 E0.275\n    G0 F1200.0 X226 Y1.5  Z0.2 E0.577\n    G0 F1200.0 X220 Y1.5  Z0.2 E0.330\n    G0 F1200.0 X220 Y8    Z0.2 E0.358\n    G0 F1200.0 X210 Y8    Z0.2 E0.549\n    G0 F1200.0 X210 Y1.5  Z0.2 E0.357\n\n    G0 X48.0 E11.9 F{outer_wall_volumetric_speed/(0.3*0.5)     * 60}\n    G0 X48.0 Y12 E0.772 F1200.0\n    G0 X45.0 E0.22 F1200.0\n    G0 X35.0 Y6.0 E0.86 F1200.0\n\n    ;=========== extruder cali extrusion ==================\n    T1000\n    M83\n    {if default_acceleration > 0}\n        {if outer_wall_acceleration > 0}\n            M204 S[outer_wall_acceleration]\n        {else}\n            M204 S[default_acceleration]\n        {endif}\n    {endif}\n    G0 X35.000 Y6.000 Z0.300 F30000 E0\n    G1 F1500.000 E0.800\n    M106 S0 ; turn off fan\n    G0 X185.000 E9.35441 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G0 X187 Z0\n    G1 F1500.000 E-0.800\n    G0 Z1\n    G0 X180 Z0.3 F18000\n\n    M900 L1000.0 M1.0\n    M900 K0.040\n    G0 X45.000 F30000\n    G0 Y8.000 F30000\n    G1 F1500.000 E0.800\n    G1 X65.000 E1.24726 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X70.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X75.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X80.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X85.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X90.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X95.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X100.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X105.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X110.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X115.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X120.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X125.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X130.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X135.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X140.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X145.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X150.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X155.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X160.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X165.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X170.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X175.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X180.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 F1500.000 E-0.800\n    G1 X183 Z0.15 F30000\n    G1 X185\n    G1 Z1.0\n    G0 Y6.000 F30000 ; move y to clear pos\n    G1 Z0.3\n    M400\n\n    G0 X45.000 F30000\n    M900 K0.020\n    G0 X45.000 F30000\n    G0 Y10.000 F30000\n    G1 F1500.000 E0.800\n    G1 X65.000 E1.24726 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X70.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X75.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X80.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X85.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X90.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X95.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X100.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X105.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X110.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X115.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X120.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X125.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X130.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X135.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X140.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X145.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X150.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X155.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X160.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X165.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X170.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X175.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X180.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 F1500.000 E-0.800\n    G1 X183 Z0.15 F30000\n    G1 X185\n    G1 Z1.0\n    G0 Y6.000 F30000 ; move y to clear pos\n    G1 Z0.3\n    M400\n\n    G0 X45.000 F30000\n    M900 K0.000\n    G0 X45.000 F30000\n    G0 Y12.000 F30000\n    G1 F1500.000 E0.800\n    G1 X65.000 E1.24726 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X70.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X75.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X80.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X85.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X90.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X95.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X100.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X105.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X110.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X115.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X120.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X125.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X130.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X135.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X140.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X145.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X150.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X155.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X160.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X165.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X170.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X175.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X180.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 F1500.000 E-0.800\n    G1 X183 Z0.15 F30000\n    G1 X185\n    G1 Z1.0\n    G0 Y6.000 F30000 ; move y to clear pos\n    G1 Z0.3\n\n    G0 X45.000 F30000 ; move to start point\n\nM623 ; end of \"draw extrinsic para cali paint\"\n\n\nM1002 judge_flag extrude_cali_flag\nM622 J0\n    G0 X231 Y1.5 F30000\n    G0 X18 E14.3 F{outer_wall_volumetric_speed/(0.3*0.5)     * 60}\nM623\n\nM104 S140\n\n\n;=========== laser and rgb calibration ===========\nM400\nM18 E\nM500 R\n\nM973 S3 P14\n\nG1 X120 Y1.0 Z0.3 F18000.0;Move to first extrude line pos\nT1100\nG1 X235.0 Y1.0 Z0.3 F18000.0;Move to first extrude line pos\nM400 P100\nM960 S1 P1\nM400 P100\nM973 S6 P0; use auto exposure for horizontal laser by xcam\nM960 S0 P0\n\nG1 X240.0 Y6.0 Z0.3 F18000.0;Move to vertical extrude line pos\nM960 S2 P1\nM400 P100\nM973 S6 P1; use auto exposure for vertical laser by xcam\nM960 S0 P0\n\n;=========== handeye calibration ======================\nM1002 judge_flag extrude_cali_flag\nM622 J1\n\n    M973 S3 P1 ; camera start stream\n    M400 P500\n    M973 S1\n    G0 F6000 X228.500 Y4.750 Z0.000\n    M960 S0 P1\n    M973 S1\n    M400 P800\n    M971 S6 P0\n    M973 S2 P0\n    M400 P500\n    G0 Z0.000 F12000\n    M960 S0 P0\n    M960 S1 P1\n    G0 X215.00 Y4.750\n    M400 P200\n    M971 S5 P1\n    M973 S2 P1\n    M400 P500\n    M960 S0 P0\n    M960 S2 P1\n    G0 X228.5 Y6.75\n    M400 P200\n    M971 S5 P3\n    G0 Z0.500 F12000\n    M960 S0 P0\n    M960 S2 P1\n    G0 X228.5 Y6.75\n    M400 P200\n    M971 S5 P4\n    M973 S2 P0\n    M400 P500\n    M960 S0 P0\n    M960 S1 P1\n    G0 X215.00 Y4.750\n    M400 P500\n    M971 S5 P2\n    M963 S1\n    M400 P1500\n    M964\n    T1100\n    G1 Z3 F3000\n\n    M400\n    M500 ; save cali data\n\n    M104 S{nozzle_temperature[initial_no_support_extruder]} ; rise nozzle temp now ,to reduce temp waiting time.\n\n    T1100\n    M400 P400\n    M960 S0 P0\n    G0 F30000.000 Y10.000 X65.000 Z0.000\n    M400 P400\n    M960 S1 P1\n    M400 P50\n\n    M969 S1 N3 A2000\n    G0 F360.000 X181.000 Z0.000\n    M980.3 A70.000 B{outer_wall_volumetric_speed/(1.75*1.75/4*3.14)*60/4} C5.000 D{outer_wall_volumetric_speed/(1.75*1.75/4*3.14)*60} E5.000 F175.000 H1.000 I0.000 J0.020 K0.040\n    M400 P100\n    G0 F20000\n    G0 Z1 ; rise nozzle up\n    T1000 ; change to nozzle space\n    G0 X45.000 Y4.000 F30000 ; move to test line pos\n    M969 S0 ; turn off scanning\n    M960 S0 P0\n\n\n    G1 Z2 F20000\n    T1000\n    G0 X45.000 Y4.000 F30000 E0\n    M109 S{nozzle_temperature[initial_no_support_extruder]}\n    G0 Z0.3\n    G1 F1500.000 E3.600\n    G1 X65.000 E1.24726 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X70.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X75.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X80.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X85.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X90.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X95.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X100.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X105.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X110.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X115.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X120.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X125.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X130.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X135.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n\n    ; see if extrude cali success, if not ,use default value\n    M1002 judge_last_extrude_cali_success\n    M622 J0\n        M400\n        M900 K0.02 M{outer_wall_volumetric_speed/(1.75*1.75/4*3.14)*0.02}\n    M623\n\n    G1 X140.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X145.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X150.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X155.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X160.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X165.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X170.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X175.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X180.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X185.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X190.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X195.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X200.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X205.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X210.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X215.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    G1 X220.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\n    G1 X225.000 E0.31181 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\n    M973 S4\n\nM623\n\n;========turn off light and wait extrude temperature =============\nM1002 gcode_claim_action : 0\nM973 S4 ; turn off scanner\nM400 ; wait all motion done before implement the emprical L parameters\n;M900 L500.0 ; Empirical parameters\nM109 S[nozzle_temperature_initial_layer]\nM960 S1 P0 ; turn off laser\nM960 S2 P0 ; turn off laser\nM106 S0 ; turn off fan\nM106 P2 S0 ; turn off big fan\nM106 P3 S0 ; turn off chamber fan\n\nM975 S1 ; turn on mech mode supression\nG90\nM83\nT1000\n;===== purge line to wipe the nozzle ============================\nG1 E{-retraction_length[initial_no_support_extruder]} F1800\nG1 X18.0 Y2.5 Z0.8 F18000.0;Move to start position\nG1 E{retraction_length[initial_no_support_extruder]} F1800\nM109 S{nozzle_temperature_initial_layer[initial_no_support_extruder]}\nG1 Z0.2\nG0 X239 E15 F{outer_wall_volumetric_speed/(0.3*0.5)    * 60}\nG0 Y12 E0.7 F{outer_wall_volumetric_speed/(0.3*0.5)/4* 60}\n
; machine_switch_extruder_time = 0
; machine_unload_filament_time = 28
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
; monotonic_travel_into_wall = 0%
; no_slow_down_for_cooling_on_outwalls = 0,0,0,0,0
; nozzle_diameter = 0.4
; nozzle_flush_dataset = 0
; nozzle_height = 4.2
; nozzle_temperature = 220,220,255,210,220
; nozzle_temperature_initial_layer = 220,220,255,210,220
; nozzle_temperature_range_high = 240,240,270,240,240
; nozzle_temperature_range_low = 190,190,220,190,190
; nozzle_type = hardened_steel
; nozzle_volume = 107
; nozzle_volume_type = High Flow
; only_one_wall_first_layer = 0
; ooze_prevention = 0
; other_layers_print_sequence = 0
; other_layers_print_sequence_nums = 0
; outer_wall_acceleration = 2000
; outer_wall_jerk = 9
; outer_wall_line_width = 0.42
; outer_wall_speed = 60
; overhang_1_4_speed = 60
; overhang_2_4_speed = 30
; overhang_3_4_speed = 10
; overhang_4_4_speed = 10
; overhang_fan_speed = 100,100,90,100,100
; overhang_fan_threshold = 50%,50%,10%,50%,50%
; overhang_threshold_participating_cooling = 95%,95%,95%,95%,95%
; overhang_totally_speed = 10
; override_filament_scarf_seam_setting = 0
; override_process_overhang_speed = 0,0,0,0,0
; physical_extruder_map = 0
; post_process = 
; pre_start_fan_time = 0,0,0,0,0
; precise_outer_wall = 0
; precise_z_height = 0
; pressure_advance = 0.02,0.02,0.02,0.02,0.02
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
; print_compatible_printers = "Bambu Lab X1 Carbon 0.4 nozzle";"Bambu Lab X1 0.4 nozzle";"Bambu Lab P1S 0.4 nozzle";"Bambu Lab X1E 0.4 nozzle"
; print_extruder_id = 1
; print_extruder_variant = "Direct Drive High Flow"
; print_flow_ratio = 1
; print_in_clockwise = 0
; print_sequence = by layer
; print_settings_id = 0.08mm High Quality @BBL X1C
; printable_area = 0x0,256x0,256x256,0x256
; printable_height = 250
; printer_extruder_id = 1
; printer_extruder_variant = "Direct Drive High Flow"
; printer_model = Bambu Lab X1 Carbon
; printer_notes = 
; printer_settings_id = Bambu Lab X1 Carbon 0.4 nozzle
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
; reduce_fan_stop_start_freq = 1,1,1,1,1
; reduce_infill_retraction_mode = Auto
; required_nozzle_HRC = 3,3,3,3,3
; resolution = 0.012
; retract_before_wipe = 0%
; retract_length_toolchange = 2
; retract_lift_above = 0
; retract_lift_below = 249
; retract_restart_extra = 0
; retract_restart_extra_toolchange = 0
; retract_when_changing_layer = 1
; retraction_distances_when_cut = 18
; retraction_distances_when_ec = 0,0,0,0,0
; retraction_length = 0.8
; retraction_minimum_travel = 1
; retraction_speed = 30
; role_base_wipe_speed = 1
; scan_first_layer = 1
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
; skirt_per_object = 1
; slice_closing_radius = 0.049
; slicing_mode = regular
; slow_down_for_layer_cooling = 1,1,1,1,1
; slow_down_layer_time = 4,4,12,8,4
; slow_down_min_speed = 20,20,20,20,20
; slowdown_end_acc = 100000
; slowdown_end_height = 400
; slowdown_end_speed = 1000
; slowdown_start_acc = 100000
; slowdown_start_height = 0
; slowdown_start_speed = 1000
; small_perimeter_speed = 50%
; small_perimeter_threshold = 0
; smooth_coefficient = 150
; smooth_speed_discontinuity_area = 1
; solid_infill_filament = 0
; sparse_infill_acceleration = 100%
; sparse_infill_anchor = 400%
; sparse_infill_anchor_max = 20
; sparse_infill_density = 15%
; sparse_infill_filament = 0
; sparse_infill_lattice_angle_1 = -45
; sparse_infill_lattice_angle_2 = 45
; sparse_infill_line_width = 0.45
; sparse_infill_pattern = gyroid
; sparse_infill_speed = 150
; spiral_mode = 0
; spiral_mode_max_xy_smoothing = 200%
; spiral_mode_smooth = 0
; standby_temperature_delta = -5
; start_end_points = 30x-3,54x245
; supertack_plate_temp = 45,45,70,45,45
; supertack_plate_temp_initial_layer = 45,45,70,0,45
; support_air_filtration = 0
; support_angle = 0
; support_base_pattern = default
; support_base_pattern_spacing = 2.5
; support_bottom_interface_spacing = 0.5
; support_bottom_z_distance = 0.08
; support_chamber_temp_control = 0
; support_cooling_filter = 0
; support_critical_regions_only = 0
; support_expansion = 0
; support_fast_purge_mode = 0
; support_filament = 0
; support_interface_bottom_layers = 2
; support_interface_filament = 0
; support_interface_loop_pattern = 0
; support_interface_not_for_body = 1
; support_interface_pattern = auto
; support_interface_spacing = 0.5
; support_interface_speed = 80
; support_interface_top_layers = 2
; support_ironing_direction = 0
; support_ironing_flow = 10%
; support_ironing_inset = 0
; support_ironing_pattern = zig-zag
; support_ironing_spacing = 0.15
; support_ironing_speed = 30
; support_line_width = 0.42
; support_object_first_layer_gap = 0.2
; support_object_skip_flush = 0
; support_object_xy_distance = 0.35
; support_on_build_plate_only = 0
; support_remove_small_overhang = 1
; support_speed = 150
; support_style = default
; support_threshold_angle = 15
; support_top_z_distance = 0.08
; support_type = tree(auto)
; symmetric_infill_y_axis = 0
; temperature_vitrification = 45,45,70,45,45
; template_custom_gcode = 
; textured_plate_temp = 55,55,70,60,55
; textured_plate_temp_initial_layer = 55,55,70,60,55
; thick_bridges = 0
; thumbnail_size = 50x50
; time_lapse_gcode = ;========Date 20250206========\n; SKIPPABLE_START\n; SKIPTYPE: timelapse\nM622.1 S1 ; for prev firmware, default turned on\nM1002 judge_flag timelapse_record_flag\nM622 J1\n{if timelapse_type == 0} ; timelapse without wipe tower\nM971 S11 C10 O0\nM1004 S5 P1  ; external shutter\n{elsif timelapse_type == 1} ; timelapse with wipe tower\nG92 E0\nG1 X65 Y245 F20000 ; move to safe pos\nG17\nG2 Z{layer_z} I0.86 J0.86 P1 F20000\nG1 Y265 F3000\nM400\nM1004 S5 P1  ; external shutter\nM400 P300\nM971 S11 C10 O0\nG92 E0\nG1 X100 F5000\nG1 Y255 F20000\n{endif}\nM623\n; SKIPPABLE_END\n
; timelapse_type = 0
; top_area_threshold = 200%
; top_color_penetration_layers = 9
; top_one_wall_type = all top
; top_shell_layers = 9
; top_shell_thickness = 0.8
; top_solid_infill_flow_ratio = 1
; top_surface_acceleration = 2000
; top_surface_density = 100%
; top_surface_jerk = 9
; top_surface_line_width = 0.42
; top_surface_pattern = monotonicline
; top_surface_speed = 150
; top_z_overrides_xy_distance = 0
; travel_acceleration = 10000
; travel_jerk = 9
; travel_short_distance_acceleration = 250
; travel_speed = 500
; travel_speed_z = 0
; tree_support_branch_angle = 45
; tree_support_branch_diameter = 2
; tree_support_branch_diameter_angle = 5
; tree_support_branch_distance = 5
; tree_support_wall_count = -1
; upward_compatible_machine = "Bambu Lab P1S 0.4 nozzle";"Bambu Lab P1P 0.4 nozzle";"Bambu Lab X1 0.4 nozzle";"Bambu Lab X1E 0.4 nozzle";"Bambu Lab A1 0.4 nozzle";"Bambu Lab H2D 0.4 nozzle";"Bambu Lab H2D Pro 0.4 nozzle";"Bambu Lab H2S 0.4 nozzle";"Bambu Lab P2S 0.4 nozzle";"Bambu Lab H2C 0.4 nozzle";"Bambu Lab X2D 0.4 nozzle";"Bambu Lab A2L 0.4 nozzle"
; use_firmware_retraction = 0
; use_relative_e_distances = 1
; vertical_shell_speed = 80%
; volumetric_speed_coefficients = "0 0 0 0 0 0";"0 0 0 0 0 0";"0 0 0 0 0 0";"0 0 0 0 0 0";"0 0 0 0 0 0"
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
; wipe_tower_y = 206.296
; wrapping_detection_gcode = 
; wrapping_detection_layers = 20
; wrapping_exclude_area = 
; xy_contour_compensation = 0
; xy_hole_compensation = 0
; z_direction_outwall_speed_continuous = 0
; z_hop = 0.4
; z_hop_types = Auto Lift
; CONFIG_BLOCK_END

; EXECUTABLE_BLOCK_START
M73 P0 R27
M201 X20000 Y20000 Z500 E5000
M203 X500 Y500 Z20 E30
M204 P20000 R5000 T20000
M205 X9.00 Y9.00 Z3.00 E2.50
M106 S0
M106 P2 S0
; FEATURE: Custom
;===== machine: X1-0.4 ====================
;===== date: 20251031 ==================
;===== start printer sound ================
M17
M400 S1
M1006 S1
M1006 A0 B10 L100 C37 D10 M60 E37 F10 N60
M1006 A0 B10 L100 C41 D10 M60 E41 F10 N60
M1006 A0 B10 L100 C44 D10 M60 E44 F10 N60
M1006 A0 B10 L100 C0 D10 M60 E0 F10 N60
M1006 A46 B10 L100 C43 D10 M70 E39 F10 N100
M1006 A0 B10 L100 C0 D10 M60 E0 F10 N100
M1006 A43 B10 L100 C0 D10 M60 E39 F10 N100
M1006 A0 B10 L100 C0 D10 M60 E0 F10 N100
M1006 A41 B10 L100 C0 D10 M100 E41 F10 N100
M1006 A44 B10 L100 C0 D10 M100 E44 F10 N100
M1006 A49 B10 L100 C0 D10 M100 E49 F10 N100
M1006 A0 B10 L100 C0 D10 M100 E0 F10 N100
M1006 A48 B10 L100 C44 D10 M60 E39 F10 N100
M1006 A0 B10 L100 C0 D10 M60 E0 F10 N100
M1006 A44 B10 L100 C0 D10 M90 E39 F10 N100
M1006 A0 B10 L100 C0 D10 M60 E0 F10 N100
M1006 A46 B10 L100 C43 D10 M60 E39 F10 N100
M1006 W
;===== turn on the HB fan =================
M104 S75 ;set extruder temp to turn on the HB fan and prevent filament oozing from nozzle
;===== reset machine status =================
M290 X40 Y40 Z2.6666666
G91
M17 Z0.4 ; lower the z-motor current
G380 S2 Z30 F300 ; G380 is same as G38; lower the hotbed , to prevent the nozzle is below the hotbed
G380 S2 Z-25 F300 ;
G1 Z5 F300;
G90
M17 X1.2 Y1.2 Z0.75 ; reset motor current to default
M960 S5 P1 ; turn on logo lamp
G90
M220 S100 ;Reset Feedrate
M221 S100 ;Reset Flowrate
M73.2   R1.0 ;Reset left time magnitude
M1002 set_gcode_claim_speed_level : 5
M221 X0 Y0 Z0 ; turn off soft endstop to prevent protential logic problem
G29.1 Z0 ; clear z-trim value first
M204 S10000 ; init ACC set to 10m/s^2

;===== heatbed preheat ====================
M1002 gcode_claim_action:54
M140 S55 ;set bed temp
M190 S55 ;wait for bed temp


;=========register first layer scan=====
M977 S1 P60


;=============turn on fans to prevent PLA jamming=================

    
    M106 P3 S180
    ;Prevent PLA from jamming
    M142 P1 R35 S40

M106 P2 S100 ; turn on big fan ,to cool down toolhead

;===== prepare print temperature and material ==========
M104 S220 ;set extruder temp
G91
G0 Z10 F1200
G90
G28 X
M975 S1 ; turn on
G1 X60 F12000
G1 Y245
G1 Y265 F3000
M620 M
M620 S0A   ; switch material if AMS exist
    M109 S220
    G1 X120 F12000

    G1 X20 Y50 F12000
    G1 Y-3
    T0
    G1 X54 F12000
    G1 Y265
    M400
M621 S0A
M620.1 E F723.402 T240

M412 S1 ; ===turn on filament runout detection===

M109 S250 ;set nozzle to common flush temp
M106 P1 S0
G92 E0
M73 P2 R27
G1 E50 F200
M400
M104 S220
G92 E0
M73 P17 R22
G1 E50 F200
M400
M106 P1 S255
G92 E0
G1 E5 F300
M109 S200 ; drop nozzle temp, make filament shink a bit
G92 E0
M73 P18 R22
G1 E-0.5 F300

M73 P19 R22
G1 X70 F9000
G1 X76 F15000
G1 X65 F15000
G1 X76 F15000
G1 X65 F15000; shake to put down garbage
G1 X80 F6000
G1 X95 F15000
G1 X80 F15000
G1 X165 F15000; wipe and shake
M400
M106 P1 S0
;===== prepare print temperature and material end =====


;===== wipe nozzle ===============================
M1002 gcode_claim_action : 14
M975 S1
M106 S255
G1 X65 Y230 F18000
G1 Y264 F6000
M109 S200
G1 X100 F18000 ; first wipe mouth

G0 X135 Y253 F20000  ; move to exposed steel surface edge
G28 Z P0 T300; home z with low precision,permit 300deg temperature
G29.2 S0 ; turn off ABL
G0 Z5 F20000

G1 X60 Y265
G92 E0
G1 E-0.5 F300 ; retrack more
G1 X100 F5000; second wipe mouth
G1 X70 F15000
G1 X100 F5000
G1 X70 F15000
G1 X100 F5000
M73 P20 R22
G1 X70 F15000
G1 X100 F5000
G1 X70 F15000
G1 X90 F5000
G0 X128 Y261 Z-1.5 F20000  ; move to exposed steel surface and stop the nozzle
M104 S140 ; set temp down to heatbed acceptable
M106 S255 ; turn on fan (G28 has turn off fan)

M221 S; push soft endstop status
M221 Z0 ;turn off Z axis endstop
G0 Z0.5 F20000
G0 X125 Y259.5 Z-1.01
G0 X131 F211
G0 X124
G0 Z0.5 F20000
G0 X125 Y262.5
G0 Z-1.01
G0 X131 F211
G0 X124
G0 Z0.5 F20000
G0 X125 Y260.0
G0 Z-1.01
G0 X131 F211
G0 X124
G0 Z0.5 F20000
G0 X125 Y262.0
G0 Z-1.01
G0 X131 F211
G0 X124
G0 Z0.5 F20000
G0 X125 Y260.5
G0 Z-1.01
G0 X131 F211
G0 X124
G0 Z0.5 F20000
G0 X125 Y261.5
G0 Z-1.01
G0 X131 F211
G0 X124
G0 Z0.5 F20000
G0 X125 Y261.0
G0 Z-1.01
G0 X131 F211
G0 X124
G0 X128
G2 I0.5 J0 F300
G2 I0.5 J0 F300
G2 I0.5 J0 F300
G2 I0.5 J0 F300

M109 S140 ; wait nozzle temp down to heatbed acceptable
G2 I0.5 J0 F3000
G2 I0.5 J0 F3000
G2 I0.5 J0 F3000
G2 I0.5 J0 F3000

M221 R; pop softend status
G1 Z10 F1200
M400
G1 Z10
M73 P20 R21
G1 F30000
G1 X128 Y128
G29.2 S1 ; turn on ABL
;G28 ; home again after hard wipe mouth
M106 S0 ; turn off fan , too noisy
;===== wipe nozzle end ================================

;===== check scanner clarity ===========================
G1 X128 Y128 F24000
G28 Z P0
M972 S5 P0
G1 X230 Y15 F24000
;===== check scanner clarity end =======================

;===== bed leveling ==================================
M1002 judge_flag g29_before_print_flag
M622 J1

    M1002 gcode_claim_action : 1
    G29 A X120 Y105.5 I16 J45
    M400
    M500 ; save cali data

M623
;===== bed leveling end ================================

;===== home after wipe mouth============================
M1002 judge_flag g29_before_print_flag
M622 J0

    M1002 gcode_claim_action : 13
    G28

M623
;===== home after wipe mouth end =======================

M975 S1 ; turn on vibration supression

;=============turn on fans to prevent PLA jamming=================

    
    M106 P3 S180
    ;Prevent PLA from jamming
    M142 P1 R35 S40

M106 P2 S100 ; turn on big fan ,to cool down toolhead

M104 S220 ; set extrude temp earlier, to reduce wait time

;===== mech mode fast check============================
G1 X128 Y128 Z10 F20000
M400 P200
M970.3 Q1 A7 B30 C80  H15 K0
M974 Q1 S2 P0

G1 X128 Y128 Z10 F20000
M400 P200
M970.3 Q0 A7 B30 C90 Q0 H15 K0
M974 Q0 S2 P0

M975 S1
G1 F30000
G1 X230 Y15
G28 X ; re-home XY
;===== mech mode fast check============================


;start heatbed  scan====================================
M976 S2 P1
G90
G1 X128 Y128 F20000
M976 S3 P2  ;register void printing detection


;===== nozzle load line ===============================
M975 S1
G90
M83
T1000
G1 X18.0 Y1.0 Z0.8 F18000;Move to start position
M109 S220
G1 Z0.2
G0 E2 F300
G0 X240 E15 F773.437
G0 Y11 E0.700 F193.359
G0 X239.5
G0 E0.2
G0 Y1.5 E0.700
G0 X231 E0.700 F773.437
M400

;===== for Textured PEI Plate , lower the nozzle as the nozzle was touching topmost of the texture when homing ==
;curr_bed_type=Textured PEI Plate

G29.1 Z-0.04 ; for Textured PEI Plate


;===== draw extrinsic para cali paint =================
M1002 judge_flag extrude_cali_flag
M622 J1

    M1002 gcode_claim_action : 8

    T1000

    G0 F1200.0 X231 Y12   Z0.2 E0.577
    G0 F1200.0 X226 Y12   Z0.2 E0.275
    G0 F1200.0 X226 Y1.5  Z0.2 E0.577
    G0 F1200.0 X220 Y1.5  Z0.2 E0.330
    G0 F1200.0 X220 Y8    Z0.2 E0.358
    G0 F1200.0 X210 Y8    Z0.2 E0.549
    G0 F1200.0 X210 Y1.5  Z0.2 E0.357

    G0 X48.0 E11.9 F773.437
    G0 X48.0 Y12 E0.772 F1200.0
    G0 X45.0 E0.22 F1200.0
    G0 X35.0 Y6.0 E0.86 F1200.0

    ;=========== extruder cali extrusion ==================
    T1000
    M83
    
        
            M204 S2000
        
    
    G0 X35.000 Y6.000 Z0.300 F30000 E0
    G1 F1500.000 E0.800
    M106 S0 ; turn off fan
    G0 X185.000 E9.35441 F773.437
    G0 X187 Z0
    G1 F1500.000 E-0.800
    G0 Z1
    G0 X180 Z0.3 F18000

    M900 L1000.0 M1.0
    M900 K0.040
    G0 X45.000 F30000
    G0 Y8.000 F30000
    G1 F1500.000 E0.800
    G1 X65.000 E1.24726 F193.359
M73 P21 R21
    G1 X70.000 E0.31181 F193.359
    G1 X75.000 E0.31181 F773.437
    G1 X80.000 E0.31181 F193.359
    G1 X85.000 E0.31181 F773.437
    G1 X90.000 E0.31181 F193.359
    G1 X95.000 E0.31181 F773.437
    G1 X100.000 E0.31181 F193.359
    G1 X105.000 E0.31181 F773.437
    G1 X110.000 E0.31181 F193.359
    G1 X115.000 E0.31181 F773.437
    G1 X120.000 E0.31181 F193.359
    G1 X125.000 E0.31181 F773.437
    G1 X130.000 E0.31181 F193.359
    G1 X135.000 E0.31181 F773.437
    G1 X140.000 E0.31181 F193.359
    G1 X145.000 E0.31181 F773.437
    G1 X150.000 E0.31181 F193.359
    G1 X155.000 E0.31181 F773.437
    G1 X160.000 E0.31181 F193.359
M73 P22 R21
    G1 X165.000 E0.31181 F773.437
    G1 X170.000 E0.31181 F193.359
    G1 X175.000 E0.31181 F773.437
    G1 X180.000 E0.31181 F773.437
    G1 F1500.000 E-0.800
    G1 X183 Z0.15 F30000
    G1 X185
    G1 Z1.0
    G0 Y6.000 F30000 ; move y to clear pos
    G1 Z0.3
    M400

    G0 X45.000 F30000
    M900 K0.020
    G0 X45.000 F30000
    G0 Y10.000 F30000
    G1 F1500.000 E0.800
    G1 X65.000 E1.24726 F193.359
    G1 X70.000 E0.31181 F193.359
    G1 X75.000 E0.31181 F773.437
    G1 X80.000 E0.31181 F193.359
    G1 X85.000 E0.31181 F773.437
    G1 X90.000 E0.31181 F193.359
    G1 X95.000 E0.31181 F773.437
    G1 X100.000 E0.31181 F193.359
    G1 X105.000 E0.31181 F773.437
    G1 X110.000 E0.31181 F193.359
    G1 X115.000 E0.31181 F773.437
    G1 X120.000 E0.31181 F193.359
    G1 X125.000 E0.31181 F773.437
M73 P23 R21
    G1 X130.000 E0.31181 F193.359
    G1 X135.000 E0.31181 F773.437
    G1 X140.000 E0.31181 F193.359
    G1 X145.000 E0.31181 F773.437
    G1 X150.000 E0.31181 F193.359
    G1 X155.000 E0.31181 F773.437
    G1 X160.000 E0.31181 F193.359
    G1 X165.000 E0.31181 F773.437
    G1 X170.000 E0.31181 F193.359
M73 P23 R20
    G1 X175.000 E0.31181 F773.437
M73 P24 R20
    G1 X180.000 E0.31181 F773.437
    G1 F1500.000 E-0.800
    G1 X183 Z0.15 F30000
    G1 X185
    G1 Z1.0
    G0 Y6.000 F30000 ; move y to clear pos
    G1 Z0.3
    M400

    G0 X45.000 F30000
    M900 K0.000
    G0 X45.000 F30000
    G0 Y12.000 F30000
    G1 F1500.000 E0.800
    G1 X65.000 E1.24726 F193.359
    G1 X70.000 E0.31181 F193.359
M73 P25 R20
    G1 X75.000 E0.31181 F773.437
    G1 X80.000 E0.31181 F193.359
    G1 X85.000 E0.31181 F773.437
    G1 X90.000 E0.31181 F193.359
    G1 X95.000 E0.31181 F773.437
    G1 X100.000 E0.31181 F193.359
    G1 X105.000 E0.31181 F773.437
    G1 X110.000 E0.31181 F193.359
M73 P26 R20
    G1 X115.000 E0.31181 F773.437
    G1 X120.000 E0.31181 F193.359
    G1 X125.000 E0.31181 F773.437
    G1 X130.000 E0.31181 F193.359
    G1 X135.000 E0.31181 F773.437
    G1 X140.000 E0.31181 F193.359
    G1 X145.000 E0.31181 F773.437
    G1 X150.000 E0.31181 F193.359
    G1 X155.000 E0.31181 F773.437
    G1 X160.000 E0.31181 F193.359
    G1 X165.000 E0.31181 F773.437
    G1 X170.000 E0.31181 F193.359
    G1 X175.000 E0.31181 F773.437
    G1 X180.000 E0.31181 F773.437
    G1 F1500.000 E-0.800
    G1 X183 Z0.15 F30000
    G1 X185
M73 P27 R20
    G1 Z1.0
    G0 Y6.000 F30000 ; move y to clear pos
    G1 Z0.3

    G0 X45.000 F30000 ; move to start point

M623 ; end of "draw extrinsic para cali paint"


M1002 judge_flag extrude_cali_flag
M622 J0
    G0 X231 Y1.5 F30000
    G0 X18 E14.3 F773.437
M623

M104 S140


;=========== laser and rgb calibration ===========
M400
M18 E
M500 R

M973 S3 P14

G1 X120 Y1.0 Z0.3 F18000.0;Move to first extrude line pos
T1100
G1 X235.0 Y1.0 Z0.3 F18000.0;Move to first extrude line pos
M400 P100
M960 S1 P1
M400 P100
M973 S6 P0; use auto exposure for horizontal laser by xcam
M960 S0 P0

G1 X240.0 Y6.0 Z0.3 F18000.0;Move to vertical extrude line pos
M960 S2 P1
M400 P100
M973 S6 P1; use auto exposure for vertical laser by xcam
M960 S0 P0

;=========== handeye calibration ======================
M1002 judge_flag extrude_cali_flag
M622 J1

    M973 S3 P1 ; camera start stream
    M400 P500
    M973 S1
    G0 F6000 X228.500 Y4.750 Z0.000
    M960 S0 P1
    M973 S1
    M400 P800
    M971 S6 P0
    M973 S2 P0
    M400 P500
    G0 Z0.000 F12000
    M960 S0 P0
    M960 S1 P1
    G0 X215.00 Y4.750
    M400 P200
    M971 S5 P1
    M973 S2 P1
    M400 P500
    M960 S0 P0
    M960 S2 P1
    G0 X228.5 Y6.75
    M400 P200
    M971 S5 P3
    G0 Z0.500 F12000
    M960 S0 P0
    M960 S2 P1
    G0 X228.5 Y6.75
    M400 P200
    M971 S5 P4
    M973 S2 P0
    M400 P500
    M960 S0 P0
    M960 S1 P1
    G0 X215.00 Y4.750
    M400 P500
    M971 S5 P2
    M963 S1
    M400 P1500
    M964
    T1100
    G1 Z3 F3000

    M400
    M500 ; save cali data

    M104 S220 ; rise nozzle temp now ,to reduce temp waiting time.

    T1100
    M400 P400
    M960 S0 P0
    G0 F30000.000 Y10.000 X65.000 Z0.000
    M400 P400
    M960 S1 P1
    M400 P50

    M969 S1 N3 A2000
    G0 F360.000 X181.000 Z0.000
    M980.3 A70.000 B12.0645 C5.000 D48.2581 E5.000 F175.000 H1.000 I0.000 J0.020 K0.040
    M400 P100
    G0 F20000
    G0 Z1 ; rise nozzle up
    T1000 ; change to nozzle space
    G0 X45.000 Y4.000 F30000 ; move to test line pos
    M969 S0 ; turn off scanning
    M960 S0 P0


    G1 Z2 F20000
    T1000
    G0 X45.000 Y4.000 F30000 E0
    M109 S220
    G0 Z0.3
    G1 F1500.000 E3.600
    G1 X65.000 E1.24726 F193.359
    G1 X70.000 E0.31181 F193.359
    G1 X75.000 E0.31181 F773.437
    G1 X80.000 E0.31181 F193.359
    G1 X85.000 E0.31181 F773.437
    G1 X90.000 E0.31181 F193.359
    G1 X95.000 E0.31181 F773.437
    G1 X100.000 E0.31181 F193.359
    G1 X105.000 E0.31181 F773.437
M73 P27 R19
    G1 X110.000 E0.31181 F193.359
    G1 X115.000 E0.31181 F773.437
    G1 X120.000 E0.31181 F193.359
    G1 X125.000 E0.31181 F773.437
M73 P28 R19
    G1 X130.000 E0.31181 F193.359
    G1 X135.000 E0.31181 F773.437

    ; see if extrude cali success, if not ,use default value
    M1002 judge_last_extrude_cali_success
    M622 J0
        M400
        M900 K0.02 M0.016086
    M623

    G1 X140.000 E0.31181 F193.359
    G1 X145.000 E0.31181 F773.437
    G1 X150.000 E0.31181 F193.359
    G1 X155.000 E0.31181 F773.437
    G1 X160.000 E0.31181 F193.359
    G1 X165.000 E0.31181 F773.437
    G1 X170.000 E0.31181 F193.359
    G1 X175.000 E0.31181 F773.437
    G1 X180.000 E0.31181 F193.359
    G1 X185.000 E0.31181 F773.437
    G1 X190.000 E0.31181 F193.359
    G1 X195.000 E0.31181 F773.437
    G1 X200.000 E0.31181 F193.359
    G1 X205.000 E0.31181 F773.437
    G1 X210.000 E0.31181 F193.359
M73 P29 R19
    G1 X215.000 E0.31181 F773.437
    G1 X220.000 E0.31181 F193.359
    G1 X225.000 E0.31181 F773.437
    M973 S4

M623

;========turn off light and wait extrude temperature =============
M1002 gcode_claim_action : 0
M973 S4 ; turn off scanner
M400 ; wait all motion done before implement the emprical L parameters
;M900 L500.0 ; Empirical parameters
M109 S220
M960 S1 P0 ; turn off laser
M960 S2 P0 ; turn off laser
M106 S0 ; turn off fan
M106 P2 S0 ; turn off big fan
M106 P3 S0 ; turn off chamber fan

M975 S1 ; turn on mech mode supression
G90
M83
T1000
;===== purge line to wipe the nozzle ============================
G1 E-0.8 F1800
G1 X18.0 Y2.5 Z0.8 F18000.0;Move to start position
G1 E0.8 F1800
M109 S220
G1 Z0.2
G0 X239 E15 F773.437
G0 Y12 E0.7 F193.359
; MACHINE_START_GCODE_END
; filament start gcode
M106 P3 S150

M142 P1 R35 S40
;VT0 H-1
G90
G21
M83 ; use relative distances for extrusion
M981 S1 P20000 ;open spaghetti detector
; CHANGE_LAYER
; Z_HEIGHT: 0.2
; LAYER_HEIGHT: 0.2
G1 E-.4 F1800
; layer num/total_layer_count: 1/105
; update layer progress
M73 L1
M991 S0 P0 ;notify layer change
M106 S0
M106 P2 S0
; OBJECT_ID: 80
G1 X124.641 Y137.868 F30000
M204 S6000
G1 Z.6
G1 Z.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.5
G1 F3000
M204 S500
G1 X124.652 Y137.805 E.00238
G3 X128.393 Y134.177 I4.299 J.691 E.20809
G3 X129.506 Y134.177 I.558 J4.458 E.04156
G3 X124.599 Y138.36 I-.555 J4.319 E.74857
G1 X124.636 Y137.928 E.01618
M204 S6000
G1 X125.096 Y137.912 F30000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X125.103 Y137.878 E.00128
G3 X128.452 Y134.631 I3.848 J.618 E.18623
M73 P30 R19
G3 X129.448 Y134.631 I.499 J3.994 E.03722
G3 X125.056 Y138.375 I-.498 J3.865 E.66988
G1 X125.091 Y137.972 E.01509
; WIPE_START
G1 X125.103 Y137.878 E-.01792
G1 X125.211 Y137.39 E-.09494
G1 X125.383 Y136.921 E-.09496
G1 X125.615 Y136.478 E-.09496
G1 X125.847 Y136.145 E-.07722
; WIPE_END
G1 E-.02 F1800
M204 S6000
G1 X125.226 Y124.713 Z.8 F30000
G1 X124.603 Y113.264 Z.8
G1 Z.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F3000
M204 S500
G1 X124.652 Y112.805 E.01718
G3 X128.393 Y109.177 I4.299 J.691 E.20809
G3 X129.506 Y109.177 I.558 J4.458 E.04156
G3 X124.599 Y113.36 I-.555 J4.319 E.74857
G1 X124.6 Y113.324 E.00137
M204 S6000
G1 X125.058 Y113.308 F30000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X125.103 Y112.878 E.01609
G3 X128.452 Y109.631 I3.848 J.618 E.18623
M73 P31 R18
G3 X129.448 Y109.631 I.499 J3.994 E.03722
G3 X125.056 Y113.375 I-.498 J3.865 E.66988
G1 X125.056 Y113.368 E.00028
; WIPE_START
M73 P32 R18
G1 X125.103 Y112.878 E-.09346
G1 X125.211 Y112.39 E-.09494
G1 X125.383 Y111.921 E-.09496
G1 X125.615 Y111.478 E-.09496
G1 X125.62 Y111.471 E-.00168
; WIPE_END
G1 E-.02 F1800
M204 S6000
G1 X135.143 Y109.287 Z.8 F30000
G1 Z.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F3000
M204 S500
M73 P33 R18
G1 X135.143 Y147.647 E1.42875
G3 X120.857 Y133.486 I-.117 J-14.168 E.83305
G1 X120.857 Y104.357 E1.08494
G1 X130.213 Y104.357 E.34846
G1 X130.27 Y104.718 E.01361
G2 X135.084 Y109.278 I5.74 J-1.238 E.26244
M204 S6000
G1 X135.436 Y108.865 F30000
; FEATURE: Outer wall
G1 F3000
M204 S500
M73 P34 R18
G2 X135.6 Y108.88 I.572 J-5.38 E.00613
G1 X135.6 Y148.1 E1.46081
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X127.966 Y146.294 I-.471 J-15.044 E.29559
G3 X120.4 Y133.493 I7.079 J-12.821 E.5809
G1 X120.4 Y103.9 E1.10224
G1 X130.62 Y103.9 E.38067
G1 X130.629 Y104.065 E.00614
G2 X135.377 Y108.858 I5.379 J-.58 E.27132
; WIPE_START
G1 X135.6 Y108.88 E-.04264
G1 X135.6 Y110.655 E-.33736
; WIPE_END
G1 E-.02 F1800
M204 S6000
G1 X129.118 Y104.54 Z.8 F30000
G1 Z.2
M73 P34 R17
G1 E.4 F1800
; FEATURE: Bottom surface
; LINE_WIDTH: 0.50542
G1 F6300
M204 S500
G1 X130.447 Y105.87 E.07087
; WIPE_START
G1 X129.118 Y104.54 E-.38
; WIPE_END
M73 P35 R17
G1 E-.02 F1800
M204 S6000
G1 X133.63 Y109.053 Z.8 F30000
G1 Z.2
G1 E.4 F1800
G1 F6300
M204 S500
G1 X134.754 Y110.177 E.05991
G1 X134.754 Y110.831 E.02465
G1 X128.669 Y104.746 E.32433
G1 X128.015 Y104.746 E.02465
G1 X134.754 Y111.485 E.35919
G1 X134.754 Y112.139 E.02465
G1 X127.361 Y104.746 E.39405
G1 X126.707 Y104.746 E.02465
G1 X134.754 Y112.793 E.42892
G1 X134.754 Y113.447 E.02465
G1 X133.516 Y112.208 E.06602
G3 X133.663 Y113.01 I-3.035 J.973 E.03081
G1 X134.754 Y114.101 E.05815
G1 X134.754 Y114.755 E.02465
G1 X133.685 Y113.686 E.05699
M73 P37 R17
G3 X133.624 Y114.279 I-2.333 J.06 E.02253
G1 X134.754 Y115.409 E.06023
G1 X134.754 Y116.063 E.02465
G1 X133.504 Y114.812 E.06667
G3 X133.336 Y115.299 I-1.97 J-.406 E.01945
G1 X134.754 Y116.717 E.0756
G1 X134.754 Y117.371 E.02465
G1 X133.13 Y115.747 E.08661
G1 X132.883 Y116.154 E.01795
G1 X134.754 Y118.026 E.09976
G1 X134.754 Y118.68 E.02465
G1 X132.599 Y116.524 E.11488
G3 X132.286 Y116.866 I-1.48 J-1.043 E.01749
G1 X134.754 Y119.334 E.13155
G1 X134.754 Y119.988 E.02465
G1 X131.945 Y117.178 E.14976
G1 X131.57 Y117.457 E.01761
G1 X134.754 Y120.642 E.16973
G1 X134.754 Y121.296 E.02465
G1 X131.155 Y117.697 E.19184
G3 X130.706 Y117.901 I-1.019 J-1.64 E.01866
G1 X134.754 Y121.95 E.21579
G1 X134.754 Y122.604 E.02465
G1 X130.217 Y118.066 E.24185
G3 X129.68 Y118.184 I-.722 J-2.022 E.02077
G1 X134.754 Y123.258 E.27047
G1 X134.754 Y123.912 E.02465
G1 X129.081 Y118.238 E.30241
G3 X128.394 Y118.206 I-.217 J-2.68 E.02598
G1 X134.754 Y124.566 E.339
G1 X134.754 Y125.22 E.02465
G1 X127.226 Y117.692 E.40125
; WIPE_START
G1 X128.64 Y119.106 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S6000
G1 X130.569 Y109.261 Z.8 F30000
G1 Z.2
G1 E.4 F1800
G1 F6300
M204 S500
G1 X126.053 Y104.746 E.24068
G1 X125.399 Y104.746 E.02465
G1 X129.437 Y108.783 E.2152
G2 X128.763 Y108.764 I-.414 J2.688 E.02546
G1 X124.745 Y104.746 E.21417
G1 X124.091 Y104.746 E.02465
G1 X128.17 Y108.825 E.21741
G2 X127.635 Y108.944 I.195 J2.133 E.02071
G1 X123.437 Y104.746 E.22377
G1 X122.783 Y104.746 E.02465
G1 X127.146 Y109.109 E.23259
G1 X126.705 Y109.322 E.01847
G1 X122.129 Y104.746 E.24392
G1 X121.474 Y104.746 E.02465
G1 X126.3 Y109.571 E.2572
G2 X125.926 Y109.852 I.9 J1.59 E.01766
G1 X121.246 Y105.171 E.24948
G1 X121.246 Y105.825 E.02465
G1 X125.582 Y110.161 E.23112
G1 X125.271 Y110.504 E.01745
G1 X121.246 Y106.479 E.21452
G1 X121.246 Y107.133 E.02465
G1 X124.997 Y110.885 E.19996
G2 X124.755 Y111.297 I1.476 J1.144 E.01806
G1 X121.246 Y107.787 E.18706
G1 X121.246 Y108.441 E.02465
G1 X124.548 Y111.743 E.176
G2 X124.38 Y112.23 I1.802 J.894 E.01944
G1 X121.246 Y109.095 E.16706
G1 X121.246 Y109.749 E.02465
G1 X124.261 Y112.765 E.16071
G1 X124.205 Y113.363 E.02265
G1 X121.246 Y110.403 E.15774
G1 X121.246 Y111.057 E.02465
G1 X124.24 Y114.051 E.15958
G2 X124.419 Y114.885 I3.32 J-.278 E.0322
G1 X121.246 Y111.712 E.16912
G1 X121.246 Y112.366 E.02465
G1 X134.754 Y125.874 E.72
G1 X134.754 Y126.529 E.02465
G1 X121.246 Y113.02 E.72
G1 X121.246 Y113.674 E.02465
G1 X134.754 Y127.183 E.72
G1 X134.754 Y127.837 E.02465
G1 X121.246 Y114.328 E.72
G1 X121.246 Y114.982 E.02465
G1 X134.754 Y128.491 E.72
G1 X134.754 Y129.145 E.02465
G1 X121.246 Y115.636 E.72001
G1 X121.246 Y116.29 E.02465
G1 X134.754 Y129.799 E.72
G1 X134.754 Y130.453 E.02465
G1 X121.246 Y116.944 E.72
G1 X121.246 Y117.598 E.02465
G1 X134.754 Y131.107 E.72
G1 X134.754 Y131.761 E.02465
G1 X121.246 Y118.252 E.72
G1 X121.246 Y118.906 E.02465
G1 X134.754 Y132.415 E.72
G1 X134.754 Y133.069 E.02465
G1 X121.246 Y119.56 E.72
G1 X121.246 Y120.214 E.02465
G1 X134.754 Y133.723 E.72
G1 X134.754 Y134.377 E.02465
G1 X121.246 Y120.869 E.72001
G1 X121.246 Y121.523 E.02465
G1 X134.754 Y135.031 E.72
G1 X134.754 Y135.686 E.02465
G1 X121.246 Y122.177 E.72
G1 X121.246 Y122.831 E.02465
G1 X134.754 Y136.34 E.72
G1 X134.754 Y136.994 E.02465
G1 X121.246 Y123.485 E.72
G1 X121.246 Y124.139 E.02465
G1 X134.754 Y137.648 E.72
G1 X134.754 Y138.302 E.02465
G1 X133.444 Y136.992 E.06982
G1 X133.502 Y137.149 E.00632
G1 X133.648 Y137.849 E.02696
G1 X134.754 Y138.956 E.05897
G1 X134.754 Y139.61 E.02465
G1 X133.69 Y138.545 E.05675
G3 X133.645 Y139.154 I-2.386 J.129 E.02307
G1 X134.754 Y140.264 E.05916
G1 X134.754 Y140.918 E.02465
G1 X133.537 Y139.7 E.0649
G1 X133.38 Y140.198 E.01966
G1 X134.754 Y141.572 E.07323
G1 X134.754 Y142.226 E.02465
G1 X133.18 Y140.652 E.08393
G1 X132.937 Y141.063 E.01801
M73 P38 R17
G1 X134.754 Y142.88 E.09684
G1 X134.754 Y143.534 E.02465
G1 X132.664 Y141.444 E.11144
G3 X132.36 Y141.794 I-1.513 J-1.003 E.01752
G1 X134.754 Y144.189 E.12762
G1 X134.754 Y144.843 E.02465
G1 X132.028 Y142.116 E.14533
G1 X131.653 Y142.395 E.01761
G1 X134.754 Y145.497 E.16529
G1 X134.754 Y146.151 E.02465
G1 X131.248 Y142.644 E.18689
G3 X130.809 Y142.859 I-1.054 J-1.593 E.01847
G1 X134.754 Y146.805 E.21028
G1 X134.754 Y147.246 E.01663
G1 X134.535 Y147.239 E.00828
G1 X130.332 Y143.036 E.22401
G1 X129.808 Y143.167 E.02033
G1 X133.84 Y147.199 E.21488
G3 X133.106 Y147.118 I.271 J-5.874 E.02786
G1 X129.226 Y143.238 E.2068
G1 X128.561 Y143.227 E.02507
G1 X132.321 Y146.987 E.2004
G3 X131.469 Y146.79 I1.148 J-6.878 E.03298
G1 X127.47 Y142.791 E.21313
; WIPE_START
G1 X128.884 Y144.205 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S6000
G1 X130.824 Y134.371 Z.8 F30000
G1 Z.2
G1 E.4 F1800
G1 F6300
M204 S500
G1 X121.246 Y124.793 E.51051
G1 X121.246 Y125.447 E.02465
G1 X129.597 Y133.799 E.44512
G1 X128.9 Y133.755 E.02634
G1 X121.246 Y126.101 E.40795
G1 X121.246 Y126.755 E.02465
G1 X128.291 Y133.801 E.37553
G1 X127.744 Y133.908 E.02101
G1 X121.246 Y127.409 E.34636
G1 X121.246 Y128.063 E.02465
G1 X127.253 Y134.071 E.32019
G2 X126.803 Y134.275 I.566 J1.845 E.01867
G1 X121.246 Y128.717 E.29621
G1 X121.246 Y129.372 E.02465
G1 X126.388 Y134.514 E.27409
G2 X126.005 Y134.785 I.858 J1.621 E.01774
G1 X121.246 Y130.026 E.25366
G1 X121.246 Y130.68 E.02465
G1 X125.651 Y135.086 E.23483
G1 X125.34 Y135.428 E.01745
G1 X121.246 Y131.334 E.21821
G1 X121.246 Y131.988 E.02465
G1 X125.057 Y135.799 E.20314
G2 X124.805 Y136.201 I1.432 J1.177 E.01793
G1 X121.246 Y132.642 E.18972
G1 X121.246 Y133.296 E.02465
G1 X124.587 Y136.637 E.17808
G1 X124.411 Y137.115 E.0192
G1 X121.261 Y133.965 E.16789
M73 P38 R16
G2 X121.301 Y134.66 I5.538 J.025 E.02624
G1 X124.285 Y137.644 E.15905
G1 X124.216 Y138.229 E.02219
G1 X121.382 Y135.394 E.15107
G2 X121.513 Y136.179 I6.305 J-.648 E.03002
G1 X124.222 Y138.889 E.14441
G1 X124.321 Y139.557 E.02545
G1 X124.357 Y139.678 E.00478
G1 X121.71 Y137.031 E.14107
G2 X122 Y137.975 I7.645 J-1.831 E.03724
G1 X130.525 Y146.5 E.45434
G3 X129.447 Y146.076 I2.828 J-8.778 E.04367
G1 X122.424 Y139.053 E.37433
G2 X123.099 Y140.382 I13.227 J-5.88 E.05619
G1 X128.118 Y145.401 E.26755
G3 X125.62 Y143.557 I6.561 J-11.503 E.11728
G1 X123.576 Y141.513 E.10899
; CHANGE_LAYER
; Z_HEIGHT: 0.28
; LAYER_HEIGHT: 0.08
; WIPE_START
G1 F6300
G1 X124.99 Y142.927 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 2/105
; update layer progress
M73 L2
M991 S0 P1 ;notify layer change
M106 S255
M106 P2 S178
; open powerlost recovery
M1003 S1
M976 S1 P1 ; scan model before printing 2nd layer
M400 P100
G1 E.4
; OBJECT_ID: 80
G1 E-.4
M204 S10000
G1 X124.87 Y137.887 Z.8 F30000
G1 Z.28
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.878 Y137.842 E.00065
G3 X128.874 Y134.376 I4.072 J.658 E.08101
G3 X131.356 Y135.149 I.102 J4.042 E.03734
G3 X124.828 Y138.368 I-2.406 J3.351 E.23986
G1 X124.864 Y137.947 E.00596
M204 S250
G1 X125.286 Y137.927 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.298 Y137.91 E.00028
G3 X128.901 Y134.793 I3.66 J.59 E.06793
G3 X130.343 Y135.061 I.066 J3.657 E.01938
G3 X125.253 Y138.381 I-1.385 J3.439 E.21228
G1 X125.281 Y137.987 E.00519
; WIPE_START
M204 S4000
G1 X125.298 Y137.91 E-.01508
G1 X125.393 Y137.444 E-.09023
G1 X125.557 Y136.998 E-.09033
G1 X125.777 Y136.577 E-.09033
G1 X126.049 Y136.187 E-.09035
G1 X126.062 Y136.172 E-.00368
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.447 Y124.74 Z.88 F30000
G1 X124.831 Y113.288 Z.88
G1 Z.28
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.878 Y112.842 E.00634
G3 X128.874 Y109.376 I4.072 J.658 E.08101
G3 X131.356 Y110.149 I.102 J4.042 E.03734
G3 X124.828 Y113.368 I-2.406 J3.351 E.23986
G1 X124.828 Y113.348 E.00028
M204 S250
G1 X125.247 Y113.328 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.298 Y112.91 E.00554
G3 X128.901 Y109.793 I3.66 J.59 E.06793
G3 X130.343 Y110.061 I.066 J3.657 E.01939
G3 X125.253 Y113.388 I-1.385 J3.439 E.21219
; WIPE_START
M204 S4000
G1 X125.298 Y112.91 E-.09134
G1 X125.393 Y112.444 E-.09023
G1 X125.557 Y111.998 E-.09033
G1 X125.777 Y111.577 E-.09033
G1 X125.831 Y111.5 E-.01777
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z.88 F30000
G1 Z.28
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
M73 P39 R16
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.536 J-5.174 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.818 Y104.045 E.0044
G2 X135.396 Y108.669 I5.173 J-.543 E.09231
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X127.264 Y109.546 Z.88 F30000
G1 Z.28
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.422318
G1 F9000
M204 S4000
G1 X130.649 Y106.161 E.06322
G2 X130.846 Y106.536 I1.885 J-.752 E.00561
G1 X128.319 Y109.063 E.04719
G1 X128.932 Y109.023 E.00811
G1 X131.072 Y106.884 E.03995
G2 X131.316 Y107.212 I1.684 J-.998 E.00542
G1 X129.479 Y109.049 E.03431
G1 X129.964 Y109.137 E.00651
G1 X131.575 Y107.526 E.03009
G1 X131.861 Y107.813 E.00535
G1 X130.407 Y109.268 E.02717
G3 X130.816 Y109.431 I-.428 J1.669 E.00584
G1 X132.164 Y108.083 E.02517
G1 X132.48 Y108.34 E.00538
G1 X131.198 Y109.622 E.02396
G1 X131.545 Y109.848 E.00547
G1 X132.828 Y108.566 E.02396
G2 X133.19 Y108.776 I1.182 J-1.622 E.00555
G1 X131.864 Y110.102 E.02478
G3 X132.161 Y110.378 I-.92 J1.29 E.00537
G1 X133.57 Y108.969 E.02632
G1 X133.984 Y109.128 E.00586
G1 X132.434 Y110.678 E.02896
G3 X132.672 Y111.013 I-1.178 J1.093 E.00544
G1 X134.421 Y109.264 E.03266
G2 X134.884 Y109.374 I.755 J-2.149 E.0063
G1 X132.888 Y111.37 E.03729
G3 X133.077 Y111.754 I-1.394 J.927 E.00566
G1 X135.017 Y109.814 E.03623
G1 X135.017 Y110.387 E.00757
G1 X133.231 Y112.173 E.03335
G3 X133.343 Y112.633 I-1.732 J.666 E.00628
G1 X135.017 Y110.96 E.03126
G1 X135.017 Y111.533 E.00757
G1 X133.412 Y113.138 E.02998
G3 X133.422 Y113.701 I-2.177 J.32 E.00746
G1 X135.017 Y112.106 E.02979
G1 X135.017 Y112.679 E.00757
G1 X133.347 Y114.349 E.03119
G1 X133.323 Y114.498 E.002
G1 X133.159 Y115.049 E.00759
G1 X133.111 Y115.157 E.00157
G1 X135.017 Y113.252 E.03559
G1 X135.017 Y113.825 E.00757
G1 X120.983 Y127.859 E.2621
G1 X120.983 Y128.432 E.00757
G1 X135.017 Y114.398 E.2621
G1 X135.017 Y114.971 E.00757
G1 X120.983 Y129.005 E.2621
G1 X120.983 Y129.578 E.00757
G1 X135.017 Y115.544 E.2621
G1 X135.017 Y116.117 E.00757
G1 X120.983 Y130.151 E.2621
G1 X120.983 Y130.724 E.00757
G1 X135.017 Y116.69 E.2621
G1 X135.017 Y117.262 E.00757
G1 X120.983 Y131.297 E.2621
G1 X120.983 Y131.87 E.00757
G1 X135.017 Y117.835 E.2621
G1 X135.017 Y118.408 E.00757
G1 X120.983 Y132.443 E.2621
G1 X120.983 Y133.015 E.00757
G1 X135.017 Y118.981 E.2621
G1 X135.017 Y119.554 E.00757
G1 X120.986 Y133.585 E.26204
G1 X121.004 Y134.141 E.00734
G1 X135.017 Y120.127 E.26171
G1 X135.017 Y120.7 E.00757
G1 X121.039 Y134.678 E.26105
G1 X121.089 Y135.202 E.00694
G1 X135.017 Y121.273 E.26012
G1 X135.017 Y121.846 E.00757
G1 X121.164 Y135.699 E.25872
G2 X121.246 Y136.19 I3.942 J-.405 E.00658
G1 X135.017 Y122.419 E.25719
G1 X135.017 Y122.992 E.00757
G1 X121.351 Y136.659 E.25523
G2 X121.463 Y137.12 I3.717 J-.659 E.00627
G1 X135.017 Y123.565 E.25314
G1 X135.017 Y124.138 E.00757
G1 X121.592 Y137.563 E.25073
G2 X121.73 Y137.998 I3.525 J-.879 E.00603
G1 X135.017 Y124.711 E.24815
G1 X135.017 Y125.284 E.00757
G1 X121.74 Y138.561 E.24797
M204 S10000
G1 X127.769 Y145.71 F30000
G1 F9000
M204 S4000
G1 X130.993 Y142.486 E.06021
G1 X130.364 Y142.757 E.00904
G1 X130.074 Y142.832 E.00396
G1 X127.541 Y145.365 E.0473
G3 X127.197 Y145.136 I1.651 J-2.85 E.00546
G1 X129.375 Y142.958 E.04068
G3 X128.785 Y142.976 I-.364 J-2.282 E.00783
G1 X126.856 Y144.904 E.03601
G3 X126.528 Y144.659 I1.782 J-2.725 E.00541
G1 X128.263 Y142.924 E.0324
G3 X127.791 Y142.823 I.156 J-1.88 E.00639
G1 X126.206 Y144.409 E.02961
G3 X125.893 Y144.148 I1.916 J-2.614 E.00538
G1 X127.358 Y142.684 E.02735
G3 X126.955 Y142.513 I.46 J-1.645 E.00579
G1 X125.589 Y143.88 E.02552
G3 X125.292 Y143.604 I2.041 J-2.501 E.00536
G1 X126.589 Y142.307 E.02423
G3 X126.252 Y142.071 I.747 J-1.426 E.00545
G1 X125.005 Y143.318 E.02328
G3 X124.723 Y143.027 I2.164 J-2.386 E.00535
G1 X125.937 Y141.813 E.02268
G1 X125.646 Y141.531 E.00535
G1 X124.454 Y142.723 E.02226
G3 X124.187 Y142.417 I2.298 J-2.282 E.00537
G1 X125.39 Y141.214 E.02247
G3 X125.156 Y140.875 I1.198 J-1.076 E.00545
G1 X123.936 Y142.094 E.02278
G1 X123.686 Y141.772 E.00539
G1 X124.946 Y140.512 E.02353
G1 X124.77 Y140.114 E.00574
G1 X123.452 Y141.433 E.02462
G1 X123.22 Y141.091 E.00545
G1 X124.632 Y139.68 E.02636
G3 X124.531 Y139.208 I1.78 J-.627 E.00639
G1 X123.003 Y140.736 E.02853
G1 X122.79 Y140.376 E.00552
G1 X124.478 Y138.688 E.03153
G3 X124.492 Y138.101 I2.283 J-.239 E.00778
G1 X122.59 Y140.003 E.03553
G1 X122.397 Y139.623 E.00563
G1 X124.608 Y137.412 E.04129
G1 X124.651 Y137.224 E.00255
G1 X124.849 Y136.684 E.00759
G1 X124.944 Y136.503 E.0027
G1 X122.215 Y139.232 E.05096
G1 X122.042 Y138.832 E.00575
G1 X135.017 Y125.857 E.24232
G1 X135.017 Y126.43 E.00757
G1 X126.953 Y134.494 E.15061
G3 X127.813 Y134.162 I1.72 J3.169 E.01221
G1 X127.869 Y134.151 E.00076
G1 X135.017 Y127.003 E.13349
G1 X135.017 Y127.576 E.00757
G1 X128.552 Y134.041 E.12073
G3 X129.133 Y134.033 I.326 J2.576 E.00769
G1 X135.017 Y128.149 E.10988
G1 X135.017 Y128.722 E.00757
G1 X129.66 Y134.078 E.10004
G1 X130.135 Y134.177 E.0064
G1 X135.017 Y129.295 E.09118
G1 X135.017 Y129.868 E.00757
G1 X130.565 Y134.32 E.08315
G3 X130.958 Y134.499 I-.499 J1.617 E.00573
G1 X135.017 Y130.441 E.0758
G1 X135.017 Y131.014 E.00757
G1 X131.325 Y134.705 E.06895
G3 X131.668 Y134.936 I-.72 J1.443 E.00547
G1 X135.017 Y131.587 E.06254
G1 X135.017 Y132.16 E.00757
G1 X131.978 Y135.199 E.05676
G3 X132.261 Y135.488 I-.98 J1.246 E.00537
G1 X135.017 Y132.733 E.05147
G1 X135.017 Y133.306 E.00757
G1 X132.523 Y135.799 E.04657
G1 X132.759 Y136.137 E.00543
G1 X135.017 Y133.879 E.04217
G1 X135.017 Y134.452 E.00757
G1 X132.96 Y136.509 E.03842
G3 X133.134 Y136.908 I-1.46 J.873 E.00576
G1 X135.017 Y135.024 E.03517
G1 X135.017 Y135.597 E.00757
G1 X133.276 Y137.338 E.03251
G1 X133.38 Y137.807 E.00634
G1 X135.017 Y136.17 E.03057
G1 X135.017 Y136.743 E.00757
G1 X133.431 Y138.33 E.02963
G1 X133.415 Y138.918 E.00777
G1 X135.017 Y137.316 E.02992
G1 X135.017 Y137.889 E.00757
G1 X133.287 Y139.62 E.03231
G3 X132.944 Y140.535 I-3.721 J-.871 E.01295
G1 X135.017 Y138.462 E.03871
G1 X135.017 Y139.035 E.00757
G1 X128.262 Y145.79 E.12615
G1 X128.642 Y145.984 E.00563
G1 X135.017 Y139.608 E.11907
G1 X135.017 Y140.181 E.00757
G1 X129.021 Y146.177 E.11198
G2 X129.421 Y146.351 I1.577 J-3.081 E.00575
G1 X135.017 Y140.754 E.10452
G1 X135.017 Y141.327 E.00757
G1 X129.821 Y146.523 E.09704
G1 X130.242 Y146.676 E.00591
G1 X135.017 Y141.9 E.08919
G1 X135.017 Y142.473 E.00757
G1 X130.662 Y146.828 E.08133
G2 X131.106 Y146.957 I1.226 J-3.377 E.00611
G1 X135.017 Y143.046 E.07305
G1 X135.017 Y143.619 E.00757
G1 X131.552 Y147.085 E.06472
G1 X132.02 Y147.189 E.00634
G1 X135.017 Y144.192 E.05598
G1 X135.017 Y144.765 E.00757
G1 X132.495 Y147.287 E.04711
G1 X132.989 Y147.366 E.00661
G1 X135.017 Y145.338 E.03787
G1 X135.017 Y145.911 E.00757
G1 X133.498 Y147.43 E.02837
G1 X134.021 Y147.48 E.00694
G1 X135.017 Y146.484 E.0186
G1 X135.017 Y147.057 E.00757
G1 X134.398 Y147.676 E.01157
; WIPE_START
G1 X135.017 Y147.057 E-.16646
G1 X135.017 Y146.484 E-.10886
G1 X134.627 Y146.873 E-.10468
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X127.984 Y137.549 Z.88 F30000
G1 X120.802 Y127.467 Z.88
G1 Z.28
G1 E.4 F1800
G1 F9000
M204 S4000
G1 X130.613 Y117.655 E.18324
G1 X130.364 Y117.757 E.00356
G1 X129.791 Y117.904 E.00781
G1 X120.983 Y126.713 E.16451
G1 X120.983 Y126.14 E.00757
G1 X129.147 Y117.976 E.15247
G1 X128.584 Y117.966 E.00743
G1 X120.983 Y125.567 E.14196
G1 X120.983 Y124.994 E.00757
G1 X128.078 Y117.898 E.13251
G1 X127.624 Y117.779 E.0062
G1 X120.983 Y124.421 E.12404
G1 X120.983 Y123.848 E.00757
G1 X127.208 Y117.623 E.11625
G3 X126.821 Y117.437 I.527 J-1.594 E.00569
G1 X120.983 Y123.275 E.10902
G1 X120.983 Y122.702 E.00757
G1 X126.459 Y117.226 E.10228
G1 X126.131 Y116.981 E.00541
G1 X120.983 Y122.129 E.09615
G1 X120.983 Y121.556 E.00757
G1 X125.83 Y116.709 E.09053
G3 X125.551 Y116.415 I.998 J-1.23 E.00537
G1 X120.983 Y120.983 E.08531
M73 P40 R16
G1 X120.983 Y120.41 E.00757
G1 X125.296 Y116.097 E.08056
G3 X125.076 Y115.744 I1.257 J-1.028 E.00551
G1 X120.983 Y119.837 E.07645
G1 X120.983 Y119.264 E.00757
G1 X124.882 Y115.366 E.07281
G3 X124.715 Y114.959 I1.492 J-.85 E.00581
G1 X120.983 Y118.691 E.06969
G1 X120.983 Y118.118 E.00757
G1 X124.584 Y114.518 E.06725
G1 X124.502 Y114.027 E.00657
G1 X120.983 Y117.545 E.06571
G1 X120.983 Y116.972 E.00757
G1 X124.472 Y113.484 E.06516
G1 X124.468 Y113.356 E.00168
G1 X124.515 Y112.868 E.00649
G1 X120.983 Y116.399 E.06596
G1 X120.983 Y115.826 E.00757
G1 X124.994 Y111.815 E.07492
M204 S10000
G1 X120.802 Y115.435 F30000
G1 F9000
M204 S4000
G1 X130.469 Y105.767 E.18055
G1 X130.31 Y105.353 E.00586
G1 X120.983 Y114.68 E.17419
G1 X120.983 Y114.108 E.00757
G1 X130.189 Y104.902 E.17193
G3 X130.105 Y104.483 I1.952 J-.607 E.00565
G1 X130.035 Y104.483 E.00093
G1 X120.983 Y113.535 E.16905
G1 X120.983 Y112.962 E.00757
G1 X129.462 Y104.483 E.15835
G1 X128.889 Y104.483 E.00757
G1 X120.983 Y112.389 E.14765
G1 X120.983 Y111.816 E.00757
G1 X128.316 Y104.483 E.13694
G1 X127.743 Y104.483 E.00757
G1 X120.983 Y111.243 E.12624
G1 X120.983 Y110.67 E.00757
G1 X127.17 Y104.483 E.11554
G1 X126.597 Y104.483 E.00757
G1 X120.983 Y110.097 E.10484
G1 X120.983 Y109.524 E.00757
G1 X126.024 Y104.483 E.09414
G1 X125.451 Y104.483 E.00757
G1 X120.983 Y108.951 E.08344
G1 X120.983 Y108.378 E.00757
G1 X124.878 Y104.483 E.07274
G1 X124.305 Y104.483 E.00757
G1 X120.983 Y107.805 E.06204
G1 X120.983 Y107.232 E.00757
G1 X123.732 Y104.483 E.05134
G1 X123.159 Y104.483 E.00757
G1 X120.983 Y106.659 E.04064
G1 X120.983 Y106.086 E.00757
G1 X122.586 Y104.483 E.02994
G1 X122.013 Y104.483 E.00757
G1 X120.983 Y105.513 E.01924
G1 X120.983 Y104.94 E.00757
G1 X121.621 Y104.302 E.01192
; CHANGE_LAYER
; Z_HEIGHT: 0.36
; LAYER_HEIGHT: 0.08
; WIPE_START
G1 F9000
G1 X120.983 Y104.94 E-.17152
G1 X120.983 Y105.513 E-.10886
G1 X121.354 Y105.142 E-.09961
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 3/105
; update layer progress
M73 L3
M991 S0 P2 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z.88 I-1.815 J.195 P1  F30000
G1 X124.87 Y137.885 Z.88
G1 Z.36
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.885 Y137.843 E.00064
G3 X128.862 Y134.377 I4.072 J.658 E.08075
G3 X131.42 Y135.191 I.103 J4.101 E.03858
G3 X124.835 Y138.368 I-2.462 J3.31 E.2389
G1 X124.866 Y137.945 E.00598
M204 S250
G1 X125.286 Y137.926 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.297 Y137.909 E.00026
G3 X128.889 Y134.794 I3.66 J.591 E.06778
G3 X130.771 Y135.267 I.025 J3.877 E.02576
G3 X125.252 Y138.381 I-1.814 J3.233 E.20606
G1 X125.281 Y137.985 E.00521
; WIPE_START
M204 S4000
G1 X125.297 Y137.909 E-.01476
G1 X125.393 Y137.444 E-.09024
G1 X125.557 Y136.998 E-.09033
G1 X125.777 Y136.577 E-.09033
G1 X126.049 Y136.187 E-.09035
G1 X126.064 Y136.171 E-.00399
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.448 Y124.739 Z.96 F30000
G1 X124.831 Y113.29 Z.96
G1 Z.36
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.885 Y112.843 E.00635
G3 X128.862 Y109.377 I4.072 J.658 E.08075
G3 X131.42 Y110.191 I.103 J4.101 E.03858
G3 X124.835 Y113.368 I-2.462 J3.31 E.23889
G1 X124.834 Y113.35 E.00026
M204 S250
G1 X125.247 Y113.33 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.297 Y112.909 E.00556
G3 X128.889 Y109.794 I3.66 J.591 E.06778
G3 X130.771 Y110.267 I.025 J3.877 E.02575
G3 X125.251 Y113.39 I-1.814 J3.233 E.20595
; WIPE_START
M204 S4000
G1 X125.297 Y112.909 E-.09166
G1 X125.393 Y112.444 E-.09024
G1 X125.557 Y111.998 E-.09033
G1 X125.777 Y111.577 E-.09033
G1 X125.83 Y111.501 E-.01744
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z.96 F30000
G1 Z.36
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.084 I5.528 J-1.198 E.09828
M204 S250
G1 X135.456 Y108.675 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.55 J-5.188 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.818 Y104.045 E.0044
G2 X135.397 Y108.668 I5.188 J-.558 E.09225
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07498
G1 X135.79 Y110.305 E-.30502
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.198 Y110.06 Z.96 F30000
G1 Z.36
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.421418
G1 F9000
M204 S4000
G1 X134.395 Y109.257 E.01497
G3 X133.499 Y108.933 I1.967 J-6.841 E.01256
G1 X135.017 Y110.451 E.02828
G1 X135.017 Y111.022 E.00753
G1 X128.478 Y104.483 E.12186
G1 X129.049 Y104.483 E.00753
G1 X130.567 Y106.001 E.02828
G1 X130.533 Y105.934 E.00098
G3 X130.243 Y105.105 I3.798 J-1.794 E.01159
G1 X129.44 Y104.302 E.01497
; WIPE_START
G1 X130.243 Y105.105 E-.21592
G1 X130.309 Y105.349 E-.04798
G1 X130.528 Y105.92 E-.1161
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X127.223 Y116.881 Z.96 F30000
G1 X127.074 Y117.372 Z.96
G1 Z.36
G1 E.4 F1800
G1 F9000
M204 S4000
G1 X135.017 Y125.315 E.14801
G1 X135.017 Y124.743 E.00753
G1 X128.188 Y117.915 E.12725
G2 X128.821 Y117.976 I.554 J-2.425 E.0084
G1 X135.017 Y124.171 E.11545
G1 X135.017 Y123.6 E.00753
G1 X129.375 Y117.958 E.10513
G1 X129.874 Y117.885 E.00664
G1 X135.017 Y123.028 E.09584
G1 X135.017 Y122.456 E.00753
G1 X130.327 Y117.766 E.0874
G2 X130.737 Y117.605 I-.419 J-1.671 E.00583
G1 X135.017 Y121.885 E.07975
G1 X135.017 Y121.313 E.00753
G1 X131.116 Y117.412 E.07269
G2 X131.476 Y117.2 I-.788 J-1.747 E.00551
G1 X135.017 Y120.741 E.06599
G1 X135.017 Y120.17 E.00753
G1 X131.803 Y116.956 E.05989
G2 X132.1 Y116.681 I-.918 J-1.287 E.00534
G1 X135.017 Y119.598 E.05436
G1 X135.017 Y119.026 E.00753
G1 X132.375 Y116.384 E.04923
G1 X132.629 Y116.066 E.00536
G1 X135.017 Y118.455 E.04451
G1 X135.017 Y117.883 E.00753
G1 X132.844 Y115.71 E.04048
G2 X133.035 Y115.329 I-1.382 J-.93 E.00563
G1 X135.017 Y117.311 E.03693
G1 X135.017 Y116.739 E.00753
G1 X133.198 Y114.92 E.0339
G1 X133.326 Y114.477 E.00608
G1 X135.017 Y116.168 E.03151
G1 X135.017 Y115.596 E.00753
G1 X133.406 Y113.985 E.03002
G1 X133.43 Y113.438 E.00722
G1 X135.017 Y115.024 E.02957
G1 X135.017 Y114.453 E.00753
G1 X133.381 Y112.817 E.03049
G1 X133.25 Y112.224 E.008
G1 X133.186 Y112.05 E.00244
G1 X135.017 Y113.881 E.03412
G1 X135.017 Y113.309 E.00753
G1 X126.191 Y104.483 E.16447
G1 X126.762 Y104.483 E.00753
G1 X135.017 Y112.738 E.15382
G1 X135.017 Y112.166 E.00753
G1 X127.334 Y104.483 E.14317
G1 X127.906 Y104.483 E.00753
G1 X135.198 Y111.775 E.13589
M204 S10000
G1 X130.723 Y109.587 F30000
G1 F9000
M204 S4000
G1 X125.619 Y104.483 E.09512
G1 X125.047 Y104.483 E.00753
G1 X129.639 Y109.074 E.08555
G1 X129.521 Y109.051 E.00158
G1 X129.021 Y109.028 E.00659
G1 X124.476 Y104.483 E.0847
G1 X123.904 Y104.483 E.00753
G1 X128.467 Y109.046 E.08503
G2 X127.979 Y109.129 I.079 J1.934 E.00655
G1 X123.332 Y104.483 E.08658
G1 X122.761 Y104.483 E.00753
G1 X127.532 Y109.255 E.08892
G2 X127.12 Y109.414 I.411 J1.681 E.00584
G1 X122.189 Y104.483 E.09188
G1 X121.617 Y104.483 E.00753
G1 X126.735 Y109.601 E.09538
G1 X126.389 Y109.827 E.00544
G1 X121.045 Y104.483 E.09958
G1 X120.983 Y104.483 E.00082
G1 X120.983 Y104.992 E.00671
G1 X126.067 Y110.076 E.09474
G2 X125.767 Y110.348 I.903 J1.301 E.00535
G1 X120.983 Y105.564 E.08915
G1 X120.983 Y106.136 E.00753
G1 X125.495 Y110.647 E.08408
G2 X125.253 Y110.977 I1.16 J1.104 E.0054
G1 X120.983 Y106.707 E.07957
G1 X120.983 Y107.279 E.00753
G1 X125.034 Y111.33 E.07549
G1 X124.841 Y111.708 E.0056
G1 X120.983 Y107.851 E.07188
G1 X120.983 Y108.422 E.00753
G1 X124.687 Y112.126 E.06902
G2 X124.569 Y112.58 I1.703 J.682 E.0062
G1 X120.983 Y108.994 E.06683
G1 X120.983 Y109.566 E.00753
G1 X124.495 Y113.077 E.06544
G2 X124.476 Y113.631 I2.137 J.347 E.00732
G1 X120.983 Y110.137 E.0651
G1 X120.983 Y110.709 E.00753
G1 X124.54 Y114.267 E.06629
G1 X124.578 Y114.498 E.00309
G1 X124.737 Y115.035 E.00738
G1 X120.983 Y111.281 E.06996
G1 X120.983 Y111.852 E.00753
G1 X135.017 Y125.887 E.26152
G1 X135.017 Y126.458 E.00753
G1 X120.983 Y112.424 E.26152
G1 X120.983 Y112.996 E.00753
G1 X135.017 Y127.03 E.26152
G1 X135.017 Y127.602 E.00753
G1 X120.983 Y113.568 E.26152
G1 X120.983 Y114.139 E.00753
G1 X135.017 Y128.173 E.26152
G1 X135.017 Y128.745 E.00753
G1 X120.983 Y114.711 E.26152
G1 X120.983 Y115.283 E.00753
G1 X135.017 Y129.317 E.26152
G1 X135.017 Y129.888 E.00753
G1 X120.983 Y115.854 E.26152
G1 X120.983 Y116.426 E.00753
G1 X135.017 Y130.46 E.26152
G1 X135.017 Y131.032 E.00753
G1 X120.983 Y116.998 E.26152
G1 X120.983 Y117.569 E.00753
G1 X135.017 Y131.604 E.26152
G1 X135.017 Y132.175 E.00753
G1 X120.983 Y118.141 E.26152
G1 X120.983 Y118.713 E.00753
G1 X135.017 Y132.747 E.26152
G1 X135.017 Y133.319 E.00753
G1 X120.983 Y119.285 E.26152
G1 X120.983 Y119.856 E.00753
G1 X135.017 Y133.89 E.26152
G1 X135.017 Y134.462 E.00753
G1 X120.983 Y120.428 E.26152
G1 X120.983 Y121 E.00753
G1 X135.017 Y135.034 E.26152
G1 X135.017 Y135.605 E.00753
G1 X120.983 Y121.571 E.26152
G1 X120.983 Y122.143 E.00753
G1 X135.017 Y136.177 E.26152
G1 X135.017 Y136.749 E.00753
G1 X120.983 Y122.715 E.26152
G1 X120.983 Y123.286 E.00753
G1 X135.017 Y137.32 E.26152
G1 X135.017 Y137.892 E.00753
G1 X120.983 Y123.858 E.26152
G1 X120.983 Y124.43 E.00753
G1 X135.017 Y138.464 E.26152
G1 X135.017 Y139.036 E.00753
G1 X133.263 Y137.282 E.03268
G3 X133.397 Y137.988 I-2.672 J.874 E.0095
G1 X135.017 Y139.607 E.03018
G1 X135.017 Y140.179 E.00753
G1 X133.426 Y138.588 E.02966
G3 X133.384 Y139.118 I-2.079 J.105 E.00703
G1 X135.017 Y140.751 E.03042
G1 X135.017 Y141.322 E.00753
G1 X133.293 Y139.598 E.03212
G1 X133.162 Y140.039 E.00606
G1 X135.017 Y141.894 E.03456
G1 X135.017 Y142.466 E.00753
G1 X132.988 Y140.437 E.03781
G3 X132.786 Y140.806 I-1.536 J-.597 E.00557
G1 X135.017 Y143.037 E.04157
G1 X135.017 Y143.609 E.00753
G1 X132.56 Y141.152 E.04578
G1 X132.306 Y141.47 E.00536
G1 X135.017 Y144.181 E.05051
G1 X135.017 Y144.753 E.00753
G1 X132.021 Y141.757 E.05583
G3 X131.715 Y142.022 I-1.181 J-1.056 E.00536
G1 X135.017 Y145.324 E.06154
G1 X135.017 Y145.896 E.00753
G1 X131.386 Y142.265 E.06766
G1 X131.02 Y142.471 E.00553
G1 X135.017 Y146.468 E.07448
G1 X135.017 Y147.039 E.00753
G1 X130.627 Y142.65 E.0818
G3 X130.204 Y142.798 I-.787 J-1.566 E.00593
G1 X134.913 Y147.507 E.08774
G1 X134.328 Y147.493 E.00771
G1 X129.745 Y142.91 E.0854
G1 X129.238 Y142.976 E.00673
G1 X133.713 Y147.45 E.08338
G3 X133.069 Y147.378 I.251 J-5.157 E.00854
G1 X128.667 Y142.976 E.08204
G1 X127.996 Y142.877 E.00893
G1 X132.39 Y147.271 E.08188
G3 X131.655 Y147.108 I.932 J-5.934 E.00993
G1 X127.146 Y142.598 E.08404
G1 X127.004 Y142.541 E.00201
G3 X124.856 Y140.309 I1.923 J-4.001 E.04169
G1 X121.392 Y136.845 E.06455
G3 X121.229 Y136.11 I5.741 J-1.66 E.00993
G1 X124.57 Y139.451 E.06226
M73 P41 R16
G1 X124.486 Y138.931 E.00695
G1 X124.482 Y138.791 E.00184
G1 X121.122 Y135.431 E.06261
G3 X121.05 Y134.787 I5.084 J-.894 E.00854
G1 X124.481 Y138.218 E.06394
G3 X124.541 Y137.706 I2.015 J-.025 E.00681
G1 X121.005 Y134.17 E.06589
G1 X120.986 Y133.58 E.00778
G1 X124.647 Y137.241 E.06822
G1 X124.799 Y136.821 E.00588
G1 X120.983 Y133.005 E.07111
G1 X120.983 Y132.434 E.00753
G1 X124.981 Y136.432 E.0745
G3 X125.189 Y136.068 I1.513 J.626 E.00553
G1 X120.983 Y131.862 E.07839
G1 X120.983 Y131.29 E.00753
G1 X125.424 Y135.732 E.08276
G3 X125.693 Y135.429 I1.309 J.893 E.00535
G1 X120.983 Y130.718 E.08778
G1 X120.983 Y130.147 E.00753
G1 X125.984 Y135.148 E.09319
G3 X126.296 Y134.888 I1.162 J1.077 E.00536
G1 X120.983 Y129.575 E.099
G1 X120.983 Y129.003 E.00753
G1 X126.642 Y134.662 E.10545
G3 X127.015 Y134.464 I.955 J1.35 E.00559
G1 X120.983 Y128.432 E.11241
G1 X120.983 Y127.86 E.00753
G1 X127.416 Y134.293 E.11988
G1 X127.849 Y134.155 E.00599
G1 X120.983 Y127.288 E.12795
G1 X120.983 Y126.717 E.00753
G1 X128.328 Y134.061 E.13687
G1 X128.859 Y134.021 E.00702
G1 X120.983 Y126.145 E.14676
G1 X120.983 Y125.573 E.00753
G1 X129.458 Y134.048 E.15793
G1 X130.171 Y134.189 E.00957
G1 X120.802 Y124.82 E.17458
M204 S10000
G1 X123.47 Y141.781 F30000
G1 F9000
M204 S4000
G1 X125.419 Y143.73 E.03633
G2 X127.748 Y145.488 I9.27 J-9.864 E.03852
G1 X123.012 Y140.752 E.08825
G3 X122.335 Y139.503 I9.587 J-6.007 E.01873
G1 X128.997 Y146.165 E.12415
G2 X129.991 Y146.586 I10.138 J-22.507 E.01422
G1 X121.914 Y138.509 E.15051
G3 X121.613 Y137.637 I6.779 J-2.824 E.01216
G1 X131.129 Y147.153 E.17732
; CHANGE_LAYER
; Z_HEIGHT: 0.44
; LAYER_HEIGHT: 0.08
; WIPE_START
G1 F9000
G1 X129.715 Y145.739 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 4/105
; update layer progress
M73 L4
M991 S0 P3 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z.96 I1.554 J-.958 P1  F30000
G1 X124.87 Y137.884 Z.96
G1 Z.44
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.884 Y137.843 E.00062
G3 X128.85 Y134.377 I4.073 J.659 E.08059
G3 X131.823 Y135.534 I.08 J4.194 E.04616
G3 X124.834 Y138.368 I-2.866 J2.968 E.23147
G1 X124.866 Y137.944 E.006
M204 S250
G1 X125.286 Y137.924 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.299 Y137.91 E.00025
G3 X128.877 Y134.794 I3.659 J.591 E.0676
G3 X130.771 Y135.267 I.041 J3.864 E.02591
G3 X125.253 Y138.381 I-1.813 J3.233 E.20605
G1 X125.282 Y137.984 E.00524
; WIPE_START
M204 S4000
G1 X125.299 Y137.91 E-.01445
G1 X125.393 Y137.444 E-.09023
G1 X125.557 Y136.998 E-.09033
G1 X125.777 Y136.577 E-.09033
G1 X126.049 Y136.187 E-.09035
G1 X126.065 Y136.17 E-.00431
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.448 Y124.738 Z1.04 F30000
G1 X124.831 Y113.291 Z1.04
G1 Z.44
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.884 Y112.843 E.00637
G3 X128.85 Y109.377 I4.073 J.659 E.08059
G3 X131.823 Y110.534 I.079 J4.194 E.04616
G3 X124.834 Y113.368 I-2.866 J2.968 E.23147
G1 X124.833 Y113.351 E.00024
M204 S250
G1 X125.247 Y113.331 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.299 Y112.91 E.00558
G3 X128.877 Y109.794 I3.659 J.591 E.0676
G3 X130.771 Y110.267 I.041 J3.864 E.02591
G3 X125.253 Y113.391 I-1.813 J3.233 E.20592
; WIPE_START
M204 S4000
G1 X125.299 Y112.91 E-.09187
G1 X125.393 Y112.444 E-.09023
G1 X125.557 Y111.998 E-.09033
G1 X125.777 Y111.577 E-.09033
G1 X125.829 Y111.502 E-.01724
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z1.04 F30000
G1 Z.44
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.536 J-5.174 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.505 E.03477
G1 X132.174 Y148.016 E.01294
G3 X120.21 Y133.496 I2.848 J-14.535 E.26765
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.818 Y104.045 E.0044
G2 X135.396 Y108.669 I5.174 J-.543 E.09231
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X127.264 Y109.546 Z1.04 F30000
G1 Z.44
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.422318
G1 F9000
M204 S4000
G1 X130.649 Y106.161 E.06322
G2 X130.846 Y106.536 I1.884 J-.751 E.00561
G1 X128.319 Y109.063 E.04719
G3 X128.93 Y109.025 I.657 J5.667 E.00808
G1 X131.072 Y106.884 E.04
G2 X131.316 Y107.212 I1.685 J-.999 E.00542
G1 X129.479 Y109.049 E.03431
G1 X129.964 Y109.137 E.00651
G1 X131.575 Y107.526 E.03009
G1 X131.861 Y107.813 E.00535
G1 X130.407 Y109.268 E.02717
G3 X130.816 Y109.431 I-.429 J1.671 E.00584
G1 X132.164 Y108.083 E.02517
G1 X132.48 Y108.34 E.00538
G1 X131.198 Y109.622 E.02395
G1 X131.545 Y109.848 E.00547
G1 X132.828 Y108.566 E.02396
G2 X133.19 Y108.776 I1.182 J-1.622 E.00555
G1 X131.864 Y110.102 E.02478
G3 X132.161 Y110.378 I-.921 J1.291 E.00537
G1 X133.57 Y108.969 E.02632
G1 X133.984 Y109.128 E.00586
G1 X132.434 Y110.678 E.02896
G3 X132.672 Y111.013 I-1.178 J1.093 E.00544
G1 X134.421 Y109.264 E.03266
G2 X134.884 Y109.374 I.755 J-2.148 E.0063
G1 X132.883 Y111.375 E.03738
G3 X133.077 Y111.754 I-1.167 J.838 E.00564
G1 X135.017 Y109.814 E.03623
G1 X135.017 Y110.387 E.00757
G1 X133.231 Y112.173 E.03335
G3 X133.343 Y112.633 I-1.732 J.666 E.00628
G1 X135.017 Y110.96 E.03126
G1 X135.017 Y111.533 E.00757
G1 X133.412 Y113.138 E.02998
G3 X133.422 Y113.701 I-2.177 J.32 E.00746
G1 X135.017 Y112.106 E.02979
G1 X135.017 Y112.679 E.00757
G1 X133.347 Y114.349 E.03119
G1 X133.323 Y114.498 E.002
G1 X133.159 Y115.049 E.00759
G1 X133.111 Y115.157 E.00157
G1 X135.017 Y113.252 E.03559
G1 X135.017 Y113.825 E.00757
G1 X120.983 Y127.859 E.2621
G1 X120.983 Y128.432 E.00757
G1 X135.017 Y114.398 E.2621
G1 X135.017 Y114.971 E.00757
G1 X120.983 Y129.005 E.2621
G1 X120.983 Y129.578 E.00757
G1 X135.017 Y115.544 E.2621
G1 X135.017 Y116.117 E.00757
G1 X120.983 Y130.151 E.2621
G1 X120.983 Y130.724 E.00757
G1 X135.017 Y116.69 E.2621
G1 X135.017 Y117.262 E.00757
G1 X120.983 Y131.297 E.2621
G1 X120.983 Y131.87 E.00757
G1 X135.017 Y117.835 E.2621
G1 X135.017 Y118.408 E.00757
G1 X120.983 Y132.443 E.2621
G1 X120.983 Y133.015 E.00757
G1 X135.017 Y118.981 E.2621
G1 X135.017 Y119.554 E.00757
G1 X120.986 Y133.585 E.26204
G1 X121.004 Y134.141 E.00734
G1 X135.017 Y120.127 E.26171
G1 X135.017 Y120.7 E.00757
G1 X121.039 Y134.678 E.26105
G1 X121.089 Y135.202 E.00694
G1 X135.017 Y121.273 E.26012
G1 X135.017 Y121.846 E.00757
G1 X121.164 Y135.699 E.25872
G2 X121.246 Y136.19 I3.935 J-.404 E.00658
G1 X135.017 Y122.419 E.25719
G1 X135.017 Y122.992 E.00757
G1 X121.351 Y136.659 E.25523
G2 X121.463 Y137.12 I3.718 J-.659 E.00627
G1 X135.017 Y123.565 E.25314
G1 X135.017 Y124.138 E.00757
G1 X121.592 Y137.563 E.25073
G2 X121.73 Y137.998 I3.526 J-.879 E.00603
G1 X135.017 Y124.711 E.24815
G1 X135.017 Y125.284 E.00757
G1 X121.74 Y138.561 E.24797
M204 S10000
G1 X127.769 Y145.71 F30000
G1 F9000
M204 S4000
G1 X130.993 Y142.486 E.06021
G1 X130.364 Y142.757 E.00904
G1 X130.074 Y142.832 E.00395
G1 X127.541 Y145.365 E.0473
G3 X127.197 Y145.136 I1.651 J-2.85 E.00546
G1 X129.375 Y142.958 E.04068
G3 X128.785 Y142.976 I-.364 J-2.282 E.00783
G1 X126.856 Y144.904 E.03601
G3 X126.528 Y144.659 I1.783 J-2.727 E.00541
G1 X128.263 Y142.924 E.0324
G3 X127.791 Y142.823 I.156 J-1.88 E.00639
G1 X126.206 Y144.409 E.02961
G3 X125.893 Y144.148 I1.913 J-2.611 E.00538
G1 X127.358 Y142.684 E.02735
G3 X126.955 Y142.513 I.459 J-1.643 E.00579
G1 X125.589 Y143.88 E.02552
G3 X125.291 Y143.604 I2.043 J-2.503 E.00536
G1 X126.589 Y142.307 E.02423
G3 X126.252 Y142.071 I.747 J-1.426 E.00545
G1 X125.005 Y143.318 E.02328
G3 X124.723 Y143.027 I2.163 J-2.386 E.00535
G1 X125.937 Y141.813 E.02268
G1 X125.646 Y141.531 E.00535
G1 X124.454 Y142.723 E.02226
G3 X124.187 Y142.417 I2.291 J-2.276 E.00537
G1 X125.39 Y141.214 E.02247
G3 X125.156 Y140.875 I1.198 J-1.076 E.00545
G1 X123.936 Y142.094 E.02278
G1 X123.686 Y141.772 E.00539
G1 X124.946 Y140.512 E.02353
G1 X124.77 Y140.114 E.00574
G1 X123.452 Y141.433 E.02462
G1 X123.22 Y141.091 E.00545
G1 X124.632 Y139.68 E.02636
G3 X124.531 Y139.208 I1.78 J-.627 E.00639
G1 X123.003 Y140.736 E.02853
G1 X122.79 Y140.376 E.00552
G1 X124.478 Y138.688 E.03153
G3 X124.492 Y138.101 I2.283 J-.239 E.00778
G1 X122.591 Y140.002 E.03552
G1 X122.398 Y139.622 E.00563
G1 X124.608 Y137.412 E.04127
G1 X124.651 Y137.224 E.00255
G1 X124.849 Y136.684 E.00759
G1 X124.944 Y136.503 E.0027
G1 X122.215 Y139.232 E.05096
G1 X122.042 Y138.832 E.00575
G1 X135.017 Y125.857 E.24232
G1 X135.017 Y126.43 E.00757
G1 X126.953 Y134.494 E.15061
G3 X127.813 Y134.162 I1.72 J3.17 E.01221
G1 X127.869 Y134.151 E.00076
G1 X135.017 Y127.003 E.13349
G1 X135.017 Y127.576 E.00757
G1 X128.552 Y134.041 E.12073
G3 X129.132 Y134.034 I.319 J2.671 E.00767
G1 X135.017 Y128.149 E.10991
G1 X135.017 Y128.722 E.00757
G1 X129.66 Y134.078 E.10004
G1 X130.135 Y134.177 E.0064
G1 X135.017 Y129.295 E.09118
G1 X135.017 Y129.868 E.00757
G1 X130.565 Y134.32 E.08315
G3 X130.958 Y134.499 I-.499 J1.618 E.00573
G1 X135.017 Y130.441 E.0758
G1 X135.017 Y131.014 E.00757
G1 X131.325 Y134.705 E.06895
G3 X131.668 Y134.936 I-.722 J1.446 E.00547
G1 X135.017 Y131.587 E.06254
M73 P42 R16
G1 X135.017 Y132.16 E.00757
G1 X131.978 Y135.199 E.05676
G3 X132.261 Y135.488 I-.98 J1.245 E.00537
G1 X135.017 Y132.733 E.05147
G1 X135.017 Y133.306 E.00757
G1 X132.523 Y135.799 E.04657
G3 X132.754 Y136.141 I-1.463 J1.237 E.00546
G1 X135.017 Y133.879 E.04226
G1 X135.017 Y134.452 E.00757
G1 X132.957 Y136.511 E.03847
G3 X133.134 Y136.908 I-1.236 J.788 E.00575
G1 X135.017 Y135.024 E.03517
G1 X135.017 Y135.597 E.00757
G1 X133.276 Y137.338 E.03251
M73 P42 R15
G1 X133.38 Y137.807 E.00634
G1 X135.017 Y136.17 E.03057
G1 X135.017 Y136.743 E.00757
G1 X133.431 Y138.33 E.02963
G1 X133.415 Y138.918 E.00777
G1 X135.017 Y137.316 E.02992
G1 X135.017 Y137.889 E.00757
G1 X133.287 Y139.62 E.03231
G3 X132.944 Y140.535 I-3.721 J-.871 E.01295
G1 X135.017 Y138.462 E.03871
G1 X135.017 Y139.035 E.00757
G1 X128.262 Y145.79 E.12615
G1 X128.642 Y145.984 E.00563
G1 X135.017 Y139.608 E.11907
G1 X135.017 Y140.181 E.00757
G1 X129.021 Y146.177 E.11198
G2 X129.421 Y146.351 I1.577 J-3.081 E.00575
G1 X135.017 Y140.754 E.10452
G1 X135.017 Y141.327 E.00757
G1 X129.82 Y146.524 E.09705
G2 X130.241 Y146.676 I1.42 J-3.252 E.00591
G1 X135.017 Y141.9 E.0892
G1 X135.017 Y142.473 E.00757
G1 X130.662 Y146.828 E.08133
G2 X131.106 Y146.957 I1.242 J-3.433 E.00611
G1 X135.017 Y143.046 E.07305
G1 X135.017 Y143.619 E.00757
G1 X131.552 Y147.085 E.06472
G1 X132.02 Y147.189 E.00634
G1 X135.017 Y144.192 E.05598
G1 X135.017 Y144.765 E.00757
G1 X132.495 Y147.287 E.04711
G1 X132.989 Y147.366 E.00661
G1 X135.017 Y145.338 E.03787
G1 X135.017 Y145.911 E.00757
G1 X133.498 Y147.43 E.02837
G1 X134.021 Y147.48 E.00694
G1 X135.017 Y146.484 E.0186
G1 X135.017 Y147.057 E.00757
G1 X134.398 Y147.676 E.01157
; WIPE_START
G1 X135.017 Y147.057 E-.16646
G1 X135.017 Y146.484 E-.10886
G1 X134.627 Y146.873 E-.10468
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X127.984 Y137.549 Z1.04 F30000
G1 X120.802 Y127.467 Z1.04
G1 Z.44
G1 E.4 F1800
G1 F9000
M204 S4000
G1 X130.613 Y117.655 E.18324
G1 X130.364 Y117.757 E.00356
G1 X129.791 Y117.904 E.0078
G1 X120.983 Y126.713 E.16451
G1 X120.983 Y126.14 E.00757
G1 X129.147 Y117.976 E.15247
G1 X128.584 Y117.966 E.00743
G1 X120.983 Y125.567 E.14196
G1 X120.983 Y124.994 E.00757
G1 X128.078 Y117.898 E.13251
G1 X127.624 Y117.779 E.0062
G1 X120.983 Y124.421 E.12404
G1 X120.983 Y123.848 E.00757
G1 X127.208 Y117.623 E.11625
G3 X126.821 Y117.437 I.527 J-1.593 E.00569
G1 X120.983 Y123.275 E.10902
G1 X120.983 Y122.702 E.00757
G1 X126.459 Y117.226 E.10228
G1 X126.131 Y116.981 E.00541
G1 X120.983 Y122.129 E.09615
G1 X120.983 Y121.556 E.00757
G1 X125.83 Y116.709 E.09053
G3 X125.551 Y116.415 I.998 J-1.231 E.00537
G1 X120.983 Y120.983 E.08531
G1 X120.983 Y120.41 E.00757
G1 X125.296 Y116.097 E.08056
G3 X125.076 Y115.744 I1.257 J-1.028 E.00551
G1 X120.983 Y119.837 E.07645
G1 X120.983 Y119.264 E.00757
G1 X124.882 Y115.366 E.07281
G3 X124.715 Y114.959 I1.491 J-.849 E.00581
G1 X120.983 Y118.691 E.06969
G1 X120.983 Y118.118 E.00757
G1 X124.584 Y114.518 E.06725
G1 X124.502 Y114.027 E.00657
G1 X120.983 Y117.545 E.06571
G1 X120.983 Y116.972 E.00757
G1 X124.472 Y113.484 E.06516
G1 X124.468 Y113.356 E.00168
G1 X124.515 Y112.868 E.00649
G1 X120.983 Y116.399 E.06596
G1 X120.983 Y115.826 E.00757
G1 X124.994 Y111.815 E.07492
M204 S10000
G1 X120.802 Y115.435 F30000
G1 F9000
M204 S4000
G1 X130.469 Y105.767 E.18055
G1 X130.31 Y105.353 E.00586
G1 X120.983 Y114.68 E.17419
G1 X120.983 Y114.108 E.00757
G1 X130.189 Y104.902 E.17193
G3 X130.105 Y104.483 I1.952 J-.607 E.00565
G1 X130.035 Y104.483 E.00093
G1 X120.983 Y113.535 E.16905
G1 X120.983 Y112.962 E.00757
G1 X129.462 Y104.483 E.15835
G1 X128.889 Y104.483 E.00757
G1 X120.983 Y112.389 E.14765
G1 X120.983 Y111.816 E.00757
G1 X128.316 Y104.483 E.13694
G1 X127.743 Y104.483 E.00757
G1 X120.983 Y111.243 E.12624
G1 X120.983 Y110.67 E.00757
G1 X127.17 Y104.483 E.11554
G1 X126.597 Y104.483 E.00757
G1 X120.983 Y110.097 E.10484
G1 X120.983 Y109.524 E.00757
G1 X126.024 Y104.483 E.09414
G1 X125.451 Y104.483 E.00757
G1 X120.983 Y108.951 E.08344
G1 X120.983 Y108.378 E.00757
G1 X124.878 Y104.483 E.07274
G1 X124.305 Y104.483 E.00757
G1 X120.983 Y107.805 E.06204
G1 X120.983 Y107.232 E.00757
G1 X123.732 Y104.483 E.05134
G1 X123.159 Y104.483 E.00757
G1 X120.983 Y106.659 E.04064
G1 X120.983 Y106.086 E.00757
G1 X122.586 Y104.483 E.02994
G1 X122.013 Y104.483 E.00757
G1 X120.983 Y105.513 E.01924
G1 X120.983 Y104.94 E.00757
G1 X121.621 Y104.302 E.01192
; CHANGE_LAYER
; Z_HEIGHT: 0.52
; LAYER_HEIGHT: 0.08
; WIPE_START
G1 F9000
G1 X120.983 Y104.94 E-.17152
G1 X120.983 Y105.513 E-.10886
G1 X121.354 Y105.142 E-.09961
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 5/105
; update layer progress
M73 L5
M991 S0 P4 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z1.04 I-1.815 J.195 P1  F30000
G1 X124.87 Y137.882 Z1.04
G1 Z.52
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.886 Y137.843 E.0006
G3 X128.838 Y134.378 I4.072 J.658 E.0804
G3 X131.823 Y135.534 I.094 J4.19 E.04633
G3 X124.835 Y138.368 I-2.865 J2.967 E.23142
G1 X124.866 Y137.942 E.00603
M204 S250
G1 X125.286 Y137.922 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.298 Y137.909 E.00022
G3 X128.865 Y134.795 I3.66 J.592 E.06745
G3 X131.17 Y135.526 I.099 J3.684 E.03234
G3 X125.252 Y138.381 I-2.212 J2.975 E.19983
G1 X125.282 Y137.982 E.00526
; WIPE_START
M204 S4000
G1 X125.298 Y137.909 E-.01411
G1 X125.393 Y137.444 E-.09024
G1 X125.557 Y136.998 E-.09033
G1 X125.777 Y136.577 E-.09033
G1 X126.049 Y136.187 E-.09035
G1 X126.066 Y136.168 E-.00464
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.449 Y124.736 Z1.12 F30000
G1 X124.831 Y113.293 Z1.12
G1 Z.52
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.886 Y112.843 E.0064
G3 X128.838 Y109.378 I4.072 J.658 E.0804
G3 X131.823 Y110.534 I.094 J4.19 E.04633
G3 X124.835 Y113.368 I-2.865 J2.967 E.23142
G1 X124.834 Y113.353 E.00022
M204 S250
G1 X125.246 Y113.333 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.298 Y112.909 E.0056
G3 X128.865 Y109.795 I3.66 J.592 E.06745
G3 X131.17 Y110.526 I.099 J3.684 E.03234
G3 X125.252 Y113.393 I-2.212 J2.975 E.19968
; WIPE_START
M204 S4000
G1 X125.298 Y112.909 E-.09221
G1 X125.393 Y112.444 E-.09024
G1 X125.557 Y111.998 E-.09033
G1 X125.777 Y111.577 E-.09033
G1 X125.828 Y111.504 E-.01689
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z1.12 F30000
G1 Z.52
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.347 J-14.393 E.3238
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.17 E.09837
M204 S250
G1 X135.456 Y108.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.536 J-5.174 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.86 J-14.679 E.28066
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.818 Y104.045 E.0044
G2 X135.396 Y108.669 I5.173 J-.543 E.09231
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.075
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.198 Y110.06 Z1.12 F30000
G1 Z.52
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.421418
G1 F9000
M204 S4000
G1 X134.395 Y109.257 E.01497
G3 X133.499 Y108.933 I1.966 J-6.838 E.01256
G1 X135.017 Y110.451 E.02828
G1 X135.017 Y111.022 E.00753
G1 X128.478 Y104.483 E.12186
G1 X129.049 Y104.483 E.00753
G1 X130.567 Y106.001 E.02828
G1 X130.533 Y105.934 E.00099
G3 X130.243 Y105.105 I3.798 J-1.793 E.01159
G1 X129.44 Y104.302 E.01497
; WIPE_START
G1 X130.243 Y105.105 E-.21592
G1 X130.309 Y105.349 E-.048
G1 X130.528 Y105.92 E-.11608
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X127.223 Y116.881 Z1.12 F30000
G1 X127.074 Y117.372 Z1.12
G1 Z.52
G1 E.4 F1800
G1 F9000
M204 S4000
G1 X135.017 Y125.315 E.14801
G1 X135.017 Y124.743 E.00753
G1 X128.188 Y117.915 E.12725
G2 X128.821 Y117.976 I.554 J-2.424 E.0084
G1 X135.017 Y124.171 E.11545
G1 X135.017 Y123.6 E.00753
G1 X129.375 Y117.958 E.10513
G1 X129.874 Y117.885 E.00664
G1 X135.017 Y123.028 E.09584
G1 X135.017 Y122.456 E.00753
G1 X130.327 Y117.766 E.0874
G2 X130.737 Y117.605 I-.417 J-1.668 E.00583
G1 X135.017 Y121.885 E.07975
G1 X135.017 Y121.313 E.00753
G1 X131.119 Y117.415 E.07263
G2 X131.476 Y117.2 I-.656 J-1.49 E.0055
G1 X135.017 Y120.741 E.06599
G1 X135.017 Y120.17 E.00753
G1 X131.803 Y116.956 E.05989
G2 X132.1 Y116.681 I-.918 J-1.287 E.00534
G1 X135.017 Y119.598 E.05436
G1 X135.017 Y119.026 E.00753
G1 X132.375 Y116.384 E.04923
G1 X132.629 Y116.066 E.00536
G1 X135.017 Y118.455 E.04451
G1 X135.017 Y117.883 E.00753
G1 X132.844 Y115.71 E.04048
G2 X133.035 Y115.329 I-1.382 J-.93 E.00563
G1 X135.017 Y117.311 E.03693
G1 X135.017 Y116.739 E.00753
G1 X133.198 Y114.92 E.0339
G1 X133.326 Y114.477 E.00608
G1 X135.017 Y116.168 E.03151
G1 X135.017 Y115.596 E.00753
G1 X133.406 Y113.985 E.03002
G1 X133.43 Y113.438 E.00722
G1 X135.017 Y115.024 E.02957
G1 X135.017 Y114.453 E.00753
G1 X133.381 Y112.817 E.03049
G1 X133.25 Y112.224 E.008
G1 X133.186 Y112.05 E.00244
G1 X135.017 Y113.881 E.03412
G1 X135.017 Y113.309 E.00753
G1 X126.191 Y104.483 E.16447
G1 X126.762 Y104.483 E.00753
G1 X135.017 Y112.738 E.15382
G1 X135.017 Y112.166 E.00753
G1 X127.334 Y104.483 E.14317
G1 X127.906 Y104.483 E.00753
G1 X135.198 Y111.775 E.13589
M204 S10000
G1 X130.723 Y109.587 F30000
G1 F9000
M204 S4000
G1 X125.619 Y104.483 E.09512
G1 X125.047 Y104.483 E.00753
G1 X129.639 Y109.074 E.08555
G1 X129.52 Y109.051 E.00159
G1 X129.023 Y109.03 E.00655
G1 X124.476 Y104.483 E.08474
G1 X123.904 Y104.483 E.00753
G1 X128.467 Y109.046 E.08503
G2 X127.979 Y109.129 I.079 J1.936 E.00655
G1 X123.332 Y104.483 E.08658
G1 X122.761 Y104.483 E.00753
G1 X127.532 Y109.255 E.08892
G2 X127.12 Y109.414 I.411 J1.68 E.00584
G1 X122.189 Y104.483 E.09188
G1 X121.617 Y104.483 E.00753
G1 X126.735 Y109.601 E.09538
G1 X126.389 Y109.827 E.00544
G1 X121.045 Y104.483 E.09958
G1 X120.983 Y104.483 E.00082
G1 X120.983 Y104.992 E.00671
G1 X126.067 Y110.076 E.09474
G2 X125.767 Y110.348 I.903 J1.301 E.00535
G1 X120.983 Y105.564 E.08915
G1 X120.983 Y106.136 E.00753
M73 P43 R15
G1 X125.495 Y110.647 E.08408
G2 X125.253 Y110.977 I1.16 J1.104 E.0054
G1 X120.983 Y106.707 E.07957
G1 X120.983 Y107.279 E.00753
G1 X125.034 Y111.33 E.07549
G1 X124.841 Y111.708 E.0056
G1 X120.983 Y107.851 E.07188
G1 X120.983 Y108.422 E.00753
G1 X124.687 Y112.126 E.06902
G2 X124.569 Y112.58 I1.703 J.682 E.0062
G1 X120.983 Y108.994 E.06683
G1 X120.983 Y109.566 E.00753
G1 X124.495 Y113.077 E.06544
G2 X124.476 Y113.631 I2.137 J.347 E.00732
G1 X120.983 Y110.137 E.0651
G1 X120.983 Y110.709 E.00753
G1 X124.54 Y114.267 E.06629
G1 X124.578 Y114.498 E.00309
G1 X124.737 Y115.035 E.00738
G1 X120.983 Y111.281 E.06996
G1 X120.983 Y111.852 E.00753
G1 X135.017 Y125.887 E.26152
G1 X135.017 Y126.458 E.00753
G1 X120.983 Y112.424 E.26152
G1 X120.983 Y112.996 E.00753
G1 X135.017 Y127.03 E.26152
G1 X135.017 Y127.602 E.00753
G1 X120.983 Y113.568 E.26152
G1 X120.983 Y114.139 E.00753
G1 X135.017 Y128.173 E.26152
G1 X135.017 Y128.745 E.00753
G1 X120.983 Y114.711 E.26152
G1 X120.983 Y115.283 E.00753
G1 X135.017 Y129.317 E.26152
G1 X135.017 Y129.888 E.00753
G1 X120.983 Y115.854 E.26152
G1 X120.983 Y116.426 E.00753
G1 X135.017 Y130.46 E.26152
G1 X135.017 Y131.032 E.00753
G1 X120.983 Y116.998 E.26152
G1 X120.983 Y117.569 E.00753
G1 X135.017 Y131.604 E.26152
G1 X135.017 Y132.175 E.00753
G1 X120.983 Y118.141 E.26152
G1 X120.983 Y118.713 E.00753
G1 X135.017 Y132.747 E.26152
G1 X135.017 Y133.319 E.00753
G1 X120.983 Y119.285 E.26152
G1 X120.983 Y119.856 E.00753
G1 X135.017 Y133.89 E.26152
G1 X135.017 Y134.462 E.00753
G1 X120.983 Y120.428 E.26152
G1 X120.983 Y121 E.00753
G1 X135.017 Y135.034 E.26152
G1 X135.017 Y135.605 E.00753
G1 X120.983 Y121.571 E.26152
G1 X120.983 Y122.143 E.00753
G1 X135.017 Y136.177 E.26152
G1 X135.017 Y136.749 E.00753
G1 X120.983 Y122.715 E.26152
G1 X120.983 Y123.286 E.00753
G1 X135.017 Y137.32 E.26152
G1 X135.017 Y137.892 E.00753
G1 X120.983 Y123.858 E.26152
G1 X120.983 Y124.43 E.00753
G1 X135.017 Y138.464 E.26152
G1 X135.017 Y139.036 E.00753
G1 X133.263 Y137.282 E.03268
G3 X133.397 Y137.988 I-2.67 J.874 E.0095
G1 X135.017 Y139.607 E.03018
G1 X135.017 Y140.179 E.00753
G1 X133.426 Y138.588 E.02966
G3 X133.384 Y139.118 I-2.079 J.105 E.00703
G1 X135.017 Y140.751 E.03042
G1 X135.017 Y141.322 E.00753
G1 X133.293 Y139.598 E.03212
G1 X133.162 Y140.039 E.00606
G1 X135.017 Y141.894 E.03456
G1 X135.017 Y142.466 E.00753
G1 X132.988 Y140.437 E.03781
G3 X132.786 Y140.806 I-1.536 J-.597 E.00557
G1 X135.017 Y143.037 E.04157
G1 X135.017 Y143.609 E.00753
G1 X132.56 Y141.152 E.04578
G1 X132.306 Y141.47 E.00536
G1 X135.017 Y144.181 E.05051
G1 X135.017 Y144.753 E.00753
G1 X132.021 Y141.757 E.05583
G3 X131.715 Y142.022 I-1.181 J-1.056 E.00536
G1 X135.017 Y145.324 E.06154
G1 X135.017 Y145.896 E.00753
G1 X131.386 Y142.265 E.06766
G1 X131.02 Y142.471 E.00553
G1 X135.017 Y146.468 E.07448
G1 X135.017 Y147.039 E.00753
G1 X130.627 Y142.65 E.0818
G3 X130.204 Y142.798 I-.787 J-1.566 E.00593
G1 X134.913 Y147.507 E.08774
G1 X134.328 Y147.493 E.00771
G1 X129.745 Y142.91 E.0854
G1 X129.238 Y142.976 E.00673
G1 X133.713 Y147.45 E.08338
G3 X133.069 Y147.378 I.251 J-5.156 E.00854
G1 X128.667 Y142.976 E.08204
G1 X127.996 Y142.877 E.00893
G1 X132.39 Y147.271 E.08188
G3 X131.655 Y147.108 I.926 J-5.906 E.00993
G1 X127.146 Y142.598 E.08404
G1 X127.004 Y142.541 E.00201
G3 X124.856 Y140.309 I1.924 J-4.001 E.04169
G1 X121.392 Y136.845 E.06455
G3 X121.229 Y136.11 I5.742 J-1.66 E.00993
G1 X124.57 Y139.451 E.06226
G1 X124.486 Y138.931 E.00695
G1 X124.482 Y138.791 E.00184
G1 X121.122 Y135.431 E.06261
G3 X121.05 Y134.787 I5.084 J-.894 E.00854
G1 X124.481 Y138.218 E.06394
G3 X124.541 Y137.706 I2.015 J-.025 E.00681
G1 X121.005 Y134.17 E.06589
G1 X120.986 Y133.58 E.00778
G1 X124.647 Y137.241 E.06822
G1 X124.799 Y136.821 E.00588
G1 X120.983 Y133.005 E.07111
G1 X120.983 Y132.434 E.00753
G1 X124.981 Y136.432 E.0745
G3 X125.189 Y136.068 I1.513 J.626 E.00553
G1 X120.983 Y131.862 E.07839
G1 X120.983 Y131.29 E.00753
G1 X125.424 Y135.732 E.08276
G3 X125.693 Y135.429 I1.309 J.893 E.00535
G1 X120.983 Y130.718 E.08778
G1 X120.983 Y130.147 E.00753
G1 X125.984 Y135.148 E.09319
G3 X126.296 Y134.888 I1.162 J1.077 E.00536
G1 X120.983 Y129.575 E.099
G1 X120.983 Y129.003 E.00753
G1 X126.642 Y134.662 E.10545
G3 X127.015 Y134.464 I.955 J1.35 E.00559
G1 X120.983 Y128.432 E.11241
G1 X120.983 Y127.86 E.00753
G1 X127.416 Y134.293 E.11988
G1 X127.849 Y134.155 E.00599
G1 X120.983 Y127.288 E.12795
G1 X120.983 Y126.717 E.00753
G1 X128.328 Y134.061 E.13687
G1 X128.377 Y134.052 E.00066
G3 X128.862 Y134.024 I.376 J2.271 E.00641
G1 X120.983 Y126.145 E.14681
G1 X120.983 Y125.573 E.00753
G1 X129.458 Y134.048 E.15793
G1 X130.171 Y134.189 E.00957
G1 X120.802 Y124.82 E.17458
M204 S10000
G1 X123.47 Y141.781 F30000
G1 F9000
M204 S4000
G1 X125.419 Y143.73 E.03633
G2 X127.748 Y145.488 I9.269 J-9.861 E.03852
G1 X123.012 Y140.752 E.08825
G3 X122.335 Y139.503 I9.586 J-6.006 E.01873
G1 X128.997 Y146.165 E.12415
G2 X129.991 Y146.586 I10.138 J-22.507 E.01422
G1 X121.914 Y138.509 E.15051
G3 X121.613 Y137.637 I6.784 J-2.825 E.01216
G1 X131.129 Y147.153 E.17732
; CHANGE_LAYER
; Z_HEIGHT: 0.6
; LAYER_HEIGHT: 0.08
; WIPE_START
G1 F9000
G1 X129.715 Y145.739 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 6/105
; update layer progress
M73 L6
M991 S0 P5 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z1.12 I1.554 J-.958 P1  F30000
G1 X124.87 Y137.88 Z1.12
G1 Z.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.885 Y137.843 E.00057
G3 X128.827 Y134.379 I4.072 J.659 E.08024
G3 X132.179 Y135.925 I.137 J4.109 E.05401
G3 X124.834 Y138.368 I-3.222 J2.576 E.22399
G1 X124.866 Y137.94 E.00605
M204 S250
G1 X125.286 Y137.92 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.299 Y137.91 E.00021
G3 X128.853 Y134.796 I3.659 J.592 E.06728
G3 X131.17 Y135.526 I.112 J3.681 E.0325
G3 X125.253 Y138.381 I-2.212 J2.975 E.19982
G1 X125.282 Y137.98 E.00528
; WIPE_START
M204 S4000
G1 X125.299 Y137.91 E-.01379
G1 X125.393 Y137.444 E-.09023
G1 X125.557 Y136.998 E-.09033
G1 X125.777 Y136.577 E-.09033
G1 X126.049 Y136.187 E-.09035
G1 X126.067 Y136.167 E-.00497
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.449 Y124.735 Z1.2 F30000
G1 X124.83 Y113.294 Z1.2
G1 Z.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.885 Y112.843 E.00642
G3 X128.826 Y109.379 I4.072 J.659 E.08024
G3 X132.179 Y110.925 I.137 J4.109 E.05401
G3 X124.834 Y113.368 I-3.222 J2.576 E.22399
G1 X124.833 Y113.354 E.00019
M204 S250
G1 X125.246 Y113.334 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.299 Y112.91 E.00562
G3 X128.853 Y109.796 I3.659 J.592 E.06728
G3 X131.17 Y110.526 I.112 J3.681 E.0325
G3 X125.253 Y113.394 I-2.212 J2.975 E.19965
; WIPE_START
M204 S4000
G1 X125.299 Y112.91 E-.09245
G1 X125.393 Y112.444 E-.09023
G1 X125.557 Y111.998 E-.09033
G1 X125.777 Y111.577 E-.09033
G1 X125.828 Y111.505 E-.01666
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z1.2 F30000
G1 Z.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.17 E.09837
M204 S250
G1 X135.456 Y108.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.536 J-5.174 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.818 Y104.045 E.0044
G2 X135.396 Y108.669 I5.173 J-.543 E.09231
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.075
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X127.264 Y109.546 Z1.2 F30000
G1 Z.6
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.422318
G1 F9000
M204 S4000
G1 X130.649 Y106.161 E.06322
G2 X130.846 Y106.536 I1.889 J-.754 E.00561
G1 X128.319 Y109.063 E.04719
G1 X128.94 Y109.016 E.00822
G1 X131.072 Y106.884 E.03982
G2 X131.316 Y107.212 I1.685 J-.999 E.00542
G1 X129.479 Y109.049 E.0343
G1 X129.964 Y109.137 E.0065
G1 X131.575 Y107.526 E.03009
G1 X131.861 Y107.813 E.00535
G1 X130.407 Y109.268 E.02717
G3 X130.816 Y109.431 I-.429 J1.671 E.00584
G1 X132.164 Y108.083 E.02517
G1 X132.48 Y108.34 E.00538
G1 X131.198 Y109.622 E.02395
G1 X131.545 Y109.848 E.00547
G1 X132.828 Y108.566 E.02396
G2 X133.19 Y108.776 I1.182 J-1.622 E.00555
G1 X131.864 Y110.102 E.02478
G3 X132.161 Y110.378 I-.921 J1.291 E.00537
G1 X133.57 Y108.969 E.02632
G1 X133.984 Y109.128 E.00586
G1 X132.434 Y110.678 E.02896
G3 X132.672 Y111.013 I-1.178 J1.093 E.00544
G1 X134.421 Y109.264 E.03266
G2 X134.884 Y109.374 I.755 J-2.148 E.0063
G1 X132.888 Y111.37 E.03729
G3 X133.077 Y111.754 I-1.391 J.926 E.00566
G1 X135.017 Y109.814 E.03623
G1 X135.017 Y110.387 E.00757
G1 X133.231 Y112.173 E.03335
G3 X133.343 Y112.633 I-1.729 J.665 E.00628
G1 X135.017 Y110.96 E.03126
G1 X135.017 Y111.533 E.00757
G1 X133.412 Y113.138 E.02998
G3 X133.422 Y113.701 I-2.178 J.32 E.00746
G1 X135.017 Y112.106 E.02979
G1 X135.017 Y112.679 E.00757
G1 X133.347 Y114.349 E.03119
G1 X133.323 Y114.498 E.002
G1 X133.159 Y115.049 E.00759
G1 X133.111 Y115.157 E.00157
G1 X135.017 Y113.252 E.03559
G1 X135.017 Y113.825 E.00757
G1 X120.983 Y127.859 E.2621
G1 X120.983 Y128.432 E.00757
G1 X135.017 Y114.398 E.2621
G1 X135.017 Y114.971 E.00757
G1 X120.983 Y129.005 E.2621
G1 X120.983 Y129.578 E.00757
G1 X135.017 Y115.544 E.2621
G1 X135.017 Y116.117 E.00757
G1 X120.983 Y130.151 E.2621
G1 X120.983 Y130.724 E.00757
G1 X135.017 Y116.69 E.2621
G1 X135.017 Y117.262 E.00757
G1 X120.983 Y131.297 E.2621
G1 X120.983 Y131.87 E.00757
G1 X135.017 Y117.835 E.2621
G1 X135.017 Y118.408 E.00757
G1 X120.983 Y132.443 E.2621
G1 X120.983 Y133.015 E.00757
G1 X135.017 Y118.981 E.2621
G1 X135.017 Y119.554 E.00757
G1 X120.986 Y133.585 E.26204
G1 X121.004 Y134.141 E.00734
G1 X135.017 Y120.127 E.26171
G1 X135.017 Y120.7 E.00757
G1 X121.039 Y134.678 E.26105
G1 X121.089 Y135.202 E.00694
G1 X135.017 Y121.273 E.26012
G1 X135.017 Y121.846 E.00757
G1 X121.164 Y135.699 E.25872
G2 X121.246 Y136.19 I3.945 J-.406 E.00658
G1 X135.017 Y122.419 E.25719
G1 X135.017 Y122.992 E.00757
G1 X121.351 Y136.659 E.25523
G2 X121.463 Y137.12 I3.721 J-.66 E.00627
G1 X135.017 Y123.565 E.25314
G1 X135.017 Y124.138 E.00757
G1 X121.592 Y137.563 E.25073
G2 X121.73 Y137.998 I3.526 J-.879 E.00603
G1 X135.017 Y124.711 E.24815
G1 X135.017 Y125.284 E.00757
M73 P44 R15
G1 X121.74 Y138.561 E.24797
M204 S10000
G1 X127.769 Y145.71 F30000
G1 F9000
M204 S4000
G1 X130.993 Y142.486 E.06021
G1 X130.364 Y142.757 E.00904
G1 X130.074 Y142.832 E.00396
G1 X127.541 Y145.365 E.0473
G3 X127.197 Y145.136 I1.651 J-2.85 E.00546
G1 X129.375 Y142.958 E.04068
G3 X128.785 Y142.976 I-.364 J-2.282 E.00783
G1 X126.856 Y144.904 E.03601
G3 X126.528 Y144.659 I1.783 J-2.727 E.00541
G1 X128.263 Y142.924 E.0324
G3 X127.791 Y142.823 I.156 J-1.88 E.00639
G1 X126.206 Y144.409 E.02961
G3 X125.893 Y144.148 I1.913 J-2.611 E.00538
G1 X127.358 Y142.684 E.02735
G3 X126.955 Y142.513 I.46 J-1.645 E.00579
G1 X125.589 Y143.88 E.02552
G3 X125.291 Y143.604 I2.043 J-2.503 E.00536
G1 X126.589 Y142.307 E.02423
G3 X126.252 Y142.071 I.747 J-1.425 E.00545
G1 X125.005 Y143.318 E.02328
G3 X124.723 Y143.027 I2.167 J-2.39 E.00535
G1 X125.937 Y141.813 E.02268
G1 X125.646 Y141.531 E.00535
G1 X124.454 Y142.723 E.02226
G3 X124.187 Y142.417 I2.285 J-2.271 E.00537
G1 X125.39 Y141.214 E.02247
G3 X125.156 Y140.875 I1.198 J-1.076 E.00545
G1 X123.936 Y142.094 E.02278
G1 X123.686 Y141.772 E.00539
G1 X124.946 Y140.512 E.02353
G1 X124.77 Y140.114 E.00574
G1 X123.452 Y141.433 E.02462
G1 X123.22 Y141.091 E.00545
G1 X124.632 Y139.68 E.02636
G3 X124.531 Y139.208 I1.78 J-.627 E.00639
G1 X123.003 Y140.736 E.02853
G1 X122.79 Y140.376 E.00552
G1 X124.478 Y138.688 E.03153
G3 X124.492 Y138.101 I2.283 J-.239 E.00778
G1 X122.59 Y140.003 E.03553
G1 X122.397 Y139.623 E.00563
G1 X124.608 Y137.412 E.04129
G1 X124.651 Y137.224 E.00255
G1 X124.849 Y136.684 E.00759
G1 X124.944 Y136.503 E.0027
G1 X122.215 Y139.232 E.05096
G1 X122.042 Y138.832 E.00575
G1 X135.017 Y125.857 E.24232
G1 X135.017 Y126.43 E.00757
G1 X126.953 Y134.494 E.15061
G3 X127.813 Y134.162 I1.72 J3.17 E.01221
G1 X127.869 Y134.151 E.00076
G1 X135.017 Y127.003 E.13349
G1 X135.017 Y127.576 E.00757
G1 X128.552 Y134.041 E.12073
G3 X129.139 Y134.027 I.366 J3.158 E.00776
G1 X135.017 Y128.149 E.10978
G1 X135.017 Y128.722 E.00757
G1 X129.66 Y134.078 E.10004
G1 X130.135 Y134.177 E.0064
G1 X135.017 Y129.295 E.09118
G1 X135.017 Y129.868 E.00757
G1 X130.565 Y134.32 E.08315
G3 X130.958 Y134.499 I-.499 J1.618 E.00573
G1 X135.017 Y130.441 E.0758
G1 X135.017 Y131.014 E.00757
G1 X131.325 Y134.705 E.06895
G3 X131.668 Y134.936 I-.722 J1.446 E.00547
G1 X135.017 Y131.587 E.06254
G1 X135.017 Y132.16 E.00757
G1 X131.978 Y135.199 E.05676
G3 X132.261 Y135.488 I-.98 J1.245 E.00537
G1 X135.017 Y132.733 E.05147
G1 X135.017 Y133.306 E.00757
G1 X132.523 Y135.799 E.04657
G1 X132.759 Y136.137 E.00543
G1 X135.017 Y133.879 E.04217
G1 X135.017 Y134.452 E.00757
G1 X132.96 Y136.509 E.03842
G3 X133.134 Y136.908 I-1.459 J.873 E.00576
G1 X135.017 Y135.024 E.03517
G1 X135.017 Y135.597 E.00757
G1 X133.276 Y137.338 E.03251
G1 X133.38 Y137.807 E.00634
G1 X135.017 Y136.17 E.03057
G1 X135.017 Y136.743 E.00757
G1 X133.431 Y138.33 E.02963
G1 X133.415 Y138.918 E.00777
G1 X135.017 Y137.316 E.02992
G1 X135.017 Y137.889 E.00757
G1 X133.287 Y139.62 E.03231
G3 X132.944 Y140.535 I-3.722 J-.871 E.01295
G1 X135.017 Y138.462 E.03871
G1 X135.017 Y139.035 E.00757
G1 X128.262 Y145.79 E.12615
G1 X128.642 Y145.984 E.00563
G1 X135.017 Y139.608 E.11907
G1 X135.017 Y140.181 E.00757
G1 X129.021 Y146.177 E.11198
G2 X129.421 Y146.351 I1.579 J-3.086 E.00575
G1 X135.017 Y140.754 E.10452
G1 X135.017 Y141.327 E.00757
G1 X129.82 Y146.524 E.09705
G2 X130.241 Y146.676 I1.432 J-3.285 E.00591
G1 X135.017 Y141.9 E.0892
G1 X135.017 Y142.473 E.00757
G1 X130.662 Y146.828 E.08133
G2 X131.106 Y146.957 I1.22 J-3.359 E.00611
G1 X135.017 Y143.046 E.07305
G1 X135.017 Y143.619 E.00757
G1 X131.552 Y147.085 E.06472
G1 X132.02 Y147.189 E.00634
G1 X135.017 Y144.192 E.05598
G1 X135.017 Y144.765 E.00757
G1 X132.495 Y147.287 E.04711
G1 X132.989 Y147.366 E.00661
G1 X135.017 Y145.338 E.03787
G1 X135.017 Y145.911 E.00757
G1 X133.498 Y147.43 E.02837
G1 X134.021 Y147.48 E.00694
G1 X135.017 Y146.484 E.0186
G1 X135.017 Y147.057 E.00757
G1 X134.398 Y147.676 E.01157
; WIPE_START
G1 X135.017 Y147.057 E-.16646
G1 X135.017 Y146.484 E-.10886
G1 X134.627 Y146.873 E-.10468
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X127.984 Y137.549 Z1.2 F30000
G1 X120.802 Y127.467 Z1.2
G1 Z.6
G1 E.4 F1800
G1 F9000
M204 S4000
G1 X130.613 Y117.655 E.18324
G1 X130.364 Y117.757 E.00356
G1 X129.791 Y117.904 E.0078
G1 X120.983 Y126.713 E.16451
G1 X120.983 Y126.14 E.00757
G1 X129.147 Y117.976 E.15247
G1 X128.584 Y117.966 E.00743
G1 X120.983 Y125.567 E.14196
G1 X120.983 Y124.994 E.00757
G1 X128.078 Y117.898 E.13251
G1 X127.624 Y117.779 E.0062
G1 X120.983 Y124.421 E.12404
G1 X120.983 Y123.848 E.00757
G1 X127.208 Y117.623 E.11625
G3 X126.821 Y117.437 I.527 J-1.594 E.00569
G1 X120.983 Y123.275 E.10902
G1 X120.983 Y122.702 E.00757
G1 X126.459 Y117.226 E.10228
G1 X126.131 Y116.981 E.00541
G1 X120.983 Y122.129 E.09615
G1 X120.983 Y121.556 E.00757
G1 X125.83 Y116.709 E.09053
G3 X125.551 Y116.415 I.998 J-1.23 E.00537
G1 X120.983 Y120.983 E.08531
G1 X120.983 Y120.41 E.00757
G1 X125.296 Y116.097 E.08056
G3 X125.076 Y115.744 I1.257 J-1.028 E.00551
G1 X120.983 Y119.837 E.07645
G1 X120.983 Y119.264 E.00757
G1 X124.882 Y115.366 E.07281
G3 X124.715 Y114.959 I1.491 J-.849 E.00581
G1 X120.983 Y118.691 E.06969
G1 X120.983 Y118.118 E.00757
G1 X124.584 Y114.518 E.06725
G1 X124.502 Y114.027 E.00657
G1 X120.983 Y117.545 E.06571
G1 X120.983 Y116.972 E.00757
G1 X124.472 Y113.484 E.06516
G1 X124.468 Y113.356 E.00168
G1 X124.515 Y112.868 E.00649
G1 X120.983 Y116.399 E.06596
G1 X120.983 Y115.826 E.00757
G1 X124.994 Y111.815 E.07492
M204 S10000
G1 X120.802 Y115.435 F30000
G1 F9000
M204 S4000
G1 X130.469 Y105.767 E.18055
G1 X130.31 Y105.353 E.00586
G1 X120.983 Y114.68 E.17419
G1 X120.983 Y114.108 E.00757
G1 X130.189 Y104.902 E.17193
G3 X130.105 Y104.483 I1.951 J-.607 E.00565
G1 X130.035 Y104.483 E.00093
G1 X120.983 Y113.535 E.16905
G1 X120.983 Y112.962 E.00757
G1 X129.462 Y104.483 E.15835
G1 X128.889 Y104.483 E.00757
G1 X120.983 Y112.389 E.14765
G1 X120.983 Y111.816 E.00757
G1 X128.316 Y104.483 E.13694
G1 X127.743 Y104.483 E.00757
G1 X120.983 Y111.243 E.12624
G1 X120.983 Y110.67 E.00757
G1 X127.17 Y104.483 E.11554
G1 X126.597 Y104.483 E.00757
G1 X120.983 Y110.097 E.10484
G1 X120.983 Y109.524 E.00757
G1 X126.024 Y104.483 E.09414
G1 X125.451 Y104.483 E.00757
G1 X120.983 Y108.951 E.08344
G1 X120.983 Y108.378 E.00757
G1 X124.878 Y104.483 E.07274
G1 X124.305 Y104.483 E.00757
G1 X120.983 Y107.805 E.06204
G1 X120.983 Y107.232 E.00757
G1 X123.732 Y104.483 E.05134
G1 X123.159 Y104.483 E.00757
G1 X120.983 Y106.659 E.04064
G1 X120.983 Y106.086 E.00757
G1 X122.586 Y104.483 E.02994
G1 X122.013 Y104.483 E.00757
G1 X120.983 Y105.513 E.01924
G1 X120.983 Y104.94 E.00757
G1 X121.621 Y104.302 E.01192
; CHANGE_LAYER
; Z_HEIGHT: 0.68
; LAYER_HEIGHT: 0.08
; WIPE_START
G1 F9000
G1 X120.983 Y104.94 E-.17152
G1 X120.983 Y105.513 E-.10886
G1 X121.354 Y105.142 E-.09961
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 7/105
; update layer progress
M73 L7
M991 S0 P6 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z1.2 I-1.815 J.195 P1  F30000
G1 X124.871 Y137.879 Z1.2
G1 Z.68
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.885 Y137.843 E.00054
G3 X128.815 Y134.38 I4.072 J.66 E.08006
G3 X132.179 Y135.925 I.149 J4.108 E.05418
G3 X124.834 Y138.368 I-3.221 J2.577 E.22401
G1 X124.866 Y137.938 E.00608
M204 S250
G1 X125.286 Y137.919 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.297 Y137.909 E.00019
G3 X128.841 Y134.797 I3.66 J.593 E.06713
G3 X131.532 Y135.835 I.094 J3.762 E.03886
G3 X125.252 Y138.381 I-2.575 J2.667 E.1936
G1 X125.282 Y137.978 E.00531
; WIPE_START
M204 S4000
G1 X125.297 Y137.909 E-.01344
G1 X125.393 Y137.444 E-.09024
G1 X125.557 Y136.998 E-.09033
G1 X125.777 Y136.577 E-.09033
G1 X126.049 Y136.187 E-.09035
G1 X126.068 Y136.166 E-.00531
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.449 Y124.734 Z1.28 F30000
G1 X124.83 Y113.296 Z1.28
G1 Z.68
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.885 Y112.843 E.00644
G3 X128.815 Y109.38 I4.072 J.66 E.08006
G3 X132.179 Y110.925 I.149 J4.108 E.05418
G3 X124.834 Y113.368 I-3.221 J2.577 E.22401
G1 X124.833 Y113.356 E.00017
M204 S250
G1 X125.246 Y113.336 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.297 Y112.909 E.00564
G3 X128.841 Y109.797 I3.66 J.593 E.06713
G3 X131.532 Y110.835 I.094 J3.762 E.03886
G3 X125.251 Y113.396 I-2.575 J2.667 E.19341
; WIPE_START
M204 S4000
G1 X125.297 Y112.909 E-.09281
G1 X125.393 Y112.444 E-.09024
G1 X125.557 Y111.998 E-.09033
G1 X125.777 Y111.577 E-.09033
G1 X125.826 Y111.506 E-.0163
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z1.28 F30000
G1 Z.68
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.17 E.09837
M204 S250
G1 X135.456 Y108.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.536 J-5.174 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.818 Y104.045 E.0044
G2 X135.396 Y108.669 I5.173 J-.543 E.09231
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.198 Y110.06 Z1.28 F30000
G1 Z.68
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.421418
G1 F9000
M204 S4000
G1 X134.395 Y109.257 E.01497
G3 X133.499 Y108.933 I1.968 J-6.841 E.01256
G1 X135.017 Y110.451 E.02828
G1 X135.017 Y111.022 E.00753
G1 X128.478 Y104.483 E.12186
G1 X129.049 Y104.483 E.00753
G1 X130.567 Y106.001 E.02828
G1 X130.533 Y105.934 E.00099
G3 X130.243 Y105.105 I3.797 J-1.793 E.01159
G1 X129.44 Y104.302 E.01497
; WIPE_START
G1 X130.243 Y105.105 E-.21592
G1 X130.309 Y105.349 E-.04799
G1 X130.528 Y105.92 E-.11609
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X127.223 Y116.881 Z1.28 F30000
G1 X127.074 Y117.372 Z1.28
G1 Z.68
G1 E.4 F1800
G1 F9000
M204 S4000
G1 X135.017 Y125.315 E.14801
G1 X135.017 Y124.743 E.00753
G1 X128.188 Y117.915 E.12725
G2 X128.821 Y117.976 I.554 J-2.424 E.0084
G1 X135.017 Y124.171 E.11545
G1 X135.017 Y123.6 E.00753
G1 X129.375 Y117.958 E.10513
G1 X129.874 Y117.885 E.00664
G1 X135.017 Y123.028 E.09584
G1 X135.017 Y122.456 E.00753
G1 X130.327 Y117.766 E.0874
G2 X130.737 Y117.605 I-.419 J-1.673 E.00583
G1 X135.017 Y121.885 E.07975
G1 X135.017 Y121.313 E.00753
G1 X131.119 Y117.415 E.07263
G2 X131.476 Y117.2 I-.656 J-1.49 E.0055
M73 P45 R15
G1 X135.017 Y120.741 E.06599
G1 X135.017 Y120.17 E.00753
G1 X131.803 Y116.956 E.05989
G2 X132.1 Y116.681 I-.918 J-1.287 E.00534
G1 X135.017 Y119.598 E.05436
G1 X135.017 Y119.026 E.00753
G1 X132.375 Y116.384 E.04923
G1 X132.629 Y116.066 E.00536
G1 X135.017 Y118.455 E.04451
G1 X135.017 Y117.883 E.00753
G1 X132.844 Y115.71 E.04049
G2 X133.035 Y115.329 I-1.382 J-.93 E.00563
G1 X135.017 Y117.311 E.03693
G1 X135.017 Y116.739 E.00753
G1 X133.198 Y114.92 E.0339
G1 X133.326 Y114.477 E.00608
G1 X135.017 Y116.168 E.03151
G1 X135.017 Y115.596 E.00753
G1 X133.406 Y113.985 E.03002
G1 X133.43 Y113.438 E.00722
G1 X135.017 Y115.024 E.02957
G1 X135.017 Y114.453 E.00753
G1 X133.381 Y112.817 E.03049
G1 X133.25 Y112.224 E.008
G1 X133.186 Y112.05 E.00244
G1 X135.017 Y113.881 E.03412
G1 X135.017 Y113.309 E.00753
G1 X126.191 Y104.483 E.16447
G1 X126.762 Y104.483 E.00753
G1 X135.017 Y112.738 E.15382
G1 X135.017 Y112.166 E.00753
G1 X127.334 Y104.483 E.14317
G1 X127.906 Y104.483 E.00753
G1 X135.198 Y111.775 E.13589
M204 S10000
G1 X130.723 Y109.587 F30000
G1 F9000
M204 S4000
G1 X125.619 Y104.483 E.09512
G1 X125.047 Y104.483 E.00753
G1 X129.639 Y109.074 E.08555
G1 X129.524 Y109.052 E.00154
G1 X129.012 Y109.019 E.00676
G1 X124.476 Y104.483 E.08453
G1 X123.904 Y104.483 E.00753
G1 X128.467 Y109.046 E.08503
G2 X127.979 Y109.129 I.079 J1.936 E.00655
G1 X123.332 Y104.483 E.08658
G1 X122.761 Y104.483 E.00753
G1 X127.532 Y109.255 E.08892
G2 X127.12 Y109.414 I.411 J1.68 E.00584
G1 X122.189 Y104.483 E.09188
G1 X121.617 Y104.483 E.00753
G1 X126.735 Y109.601 E.09538
G1 X126.389 Y109.827 E.00544
G1 X121.045 Y104.483 E.09958
G1 X120.983 Y104.483 E.00082
G1 X120.983 Y104.992 E.00671
G1 X126.067 Y110.076 E.09474
G2 X125.767 Y110.348 I.903 J1.301 E.00535
G1 X120.983 Y105.564 E.08915
G1 X120.983 Y106.136 E.00753
G1 X125.495 Y110.647 E.08408
G2 X125.253 Y110.977 I1.16 J1.104 E.0054
G1 X120.983 Y106.707 E.07957
G1 X120.983 Y107.279 E.00753
G1 X125.034 Y111.33 E.07549
G1 X124.841 Y111.708 E.0056
G1 X120.983 Y107.851 E.07188
G1 X120.983 Y108.422 E.00753
G1 X124.687 Y112.126 E.06902
G2 X124.569 Y112.58 I1.703 J.682 E.0062
G1 X120.983 Y108.994 E.06683
G1 X120.983 Y109.566 E.00753
G1 X124.495 Y113.077 E.06544
G2 X124.476 Y113.631 I2.137 J.347 E.00732
G1 X120.983 Y110.137 E.0651
G1 X120.983 Y110.709 E.00753
G1 X124.54 Y114.267 E.06629
G1 X124.578 Y114.498 E.00309
G1 X124.737 Y115.035 E.00738
G1 X120.983 Y111.281 E.06996
G1 X120.983 Y111.852 E.00753
G1 X135.017 Y125.887 E.26152
G1 X135.017 Y126.458 E.00753
G1 X120.983 Y112.424 E.26152
G1 X120.983 Y112.996 E.00753
G1 X135.017 Y127.03 E.26152
G1 X135.017 Y127.602 E.00753
G1 X120.983 Y113.568 E.26152
G1 X120.983 Y114.139 E.00753
G1 X135.017 Y128.173 E.26152
G1 X135.017 Y128.745 E.00753
G1 X120.983 Y114.711 E.26152
G1 X120.983 Y115.283 E.00753
G1 X135.017 Y129.317 E.26152
G1 X135.017 Y129.888 E.00753
G1 X120.983 Y115.854 E.26152
G1 X120.983 Y116.426 E.00753
G1 X135.017 Y130.46 E.26152
G1 X135.017 Y131.032 E.00753
G1 X120.983 Y116.998 E.26152
G1 X120.983 Y117.569 E.00753
G1 X135.017 Y131.604 E.26152
G1 X135.017 Y132.175 E.00753
G1 X120.983 Y118.141 E.26152
G1 X120.983 Y118.713 E.00753
G1 X135.017 Y132.747 E.26152
G1 X135.017 Y133.319 E.00753
G1 X120.983 Y119.285 E.26152
G1 X120.983 Y119.856 E.00753
G1 X135.017 Y133.89 E.26152
G1 X135.017 Y134.462 E.00753
G1 X120.983 Y120.428 E.26152
G1 X120.983 Y121 E.00753
G1 X135.017 Y135.034 E.26152
G1 X135.017 Y135.605 E.00753
G1 X120.983 Y121.571 E.26152
G1 X120.983 Y122.143 E.00753
G1 X135.017 Y136.177 E.26152
G1 X135.017 Y136.749 E.00753
G1 X120.983 Y122.715 E.26152
G1 X120.983 Y123.286 E.00753
G1 X135.017 Y137.32 E.26152
G1 X135.017 Y137.892 E.00753
G1 X120.983 Y123.858 E.26152
G1 X120.983 Y124.43 E.00753
G1 X135.017 Y138.464 E.26152
G1 X135.017 Y139.036 E.00753
G1 X133.263 Y137.282 E.03268
G3 X133.397 Y137.988 I-2.67 J.874 E.0095
G1 X135.017 Y139.607 E.03018
G1 X135.017 Y140.179 E.00753
G1 X133.426 Y138.588 E.02966
G3 X133.384 Y139.118 I-2.079 J.105 E.00703
G1 X135.017 Y140.751 E.03042
G1 X135.017 Y141.322 E.00753
G1 X133.293 Y139.598 E.03212
G1 X133.162 Y140.039 E.00606
G1 X135.017 Y141.894 E.03456
G1 X135.017 Y142.466 E.00753
G1 X132.988 Y140.437 E.03781
G3 X132.786 Y140.806 I-1.536 J-.597 E.00557
G1 X135.017 Y143.037 E.04157
G1 X135.017 Y143.609 E.00753
G1 X132.56 Y141.152 E.04578
G1 X132.306 Y141.47 E.00536
G1 X135.017 Y144.181 E.05051
G1 X135.017 Y144.753 E.00753
G1 X132.021 Y141.757 E.05583
G3 X131.715 Y142.022 I-1.181 J-1.056 E.00536
G1 X135.017 Y145.324 E.06154
G1 X135.017 Y145.896 E.00753
G1 X131.386 Y142.265 E.06766
G1 X131.02 Y142.471 E.00553
G1 X135.017 Y146.468 E.07448
G1 X135.017 Y147.039 E.00753
G1 X130.627 Y142.65 E.0818
G3 X130.204 Y142.798 I-.788 J-1.566 E.00593
G1 X134.913 Y147.507 E.08774
G1 X134.328 Y147.493 E.00771
G1 X129.745 Y142.91 E.0854
G1 X129.238 Y142.976 E.00673
G1 X133.713 Y147.45 E.08338
G3 X133.069 Y147.378 I.251 J-5.156 E.00854
G1 X128.667 Y142.976 E.08204
G1 X127.996 Y142.877 E.00893
G1 X132.39 Y147.271 E.08188
G3 X131.655 Y147.108 I.926 J-5.906 E.00993
G1 X127.146 Y142.598 E.08404
G1 X127.004 Y142.541 E.00201
G3 X124.856 Y140.309 I1.924 J-4.001 E.04169
G1 X121.392 Y136.845 E.06455
G3 X121.229 Y136.11 I5.779 J-1.669 E.00993
G1 X124.57 Y139.451 E.06226
G1 X124.486 Y138.931 E.00695
G1 X124.482 Y138.791 E.00184
G1 X121.122 Y135.431 E.06261
G3 X121.05 Y134.787 I5.084 J-.894 E.00854
G1 X124.481 Y138.218 E.06394
G3 X124.541 Y137.706 I2.017 J-.025 E.00681
G1 X121.005 Y134.17 E.06589
G1 X120.986 Y133.58 E.00778
G1 X124.647 Y137.241 E.06822
G1 X124.799 Y136.821 E.00588
G1 X120.983 Y133.005 E.07111
G1 X120.983 Y132.434 E.00753
G1 X124.981 Y136.432 E.0745
G3 X125.189 Y136.068 I1.513 J.626 E.00553
G1 X120.983 Y131.862 E.07839
G1 X120.983 Y131.29 E.00753
G1 X125.424 Y135.732 E.08276
G3 X125.693 Y135.429 I1.309 J.893 E.00535
G1 X120.983 Y130.718 E.08778
G1 X120.983 Y130.147 E.00753
G1 X125.984 Y135.148 E.09319
G3 X126.296 Y134.888 I1.161 J1.075 E.00536
G1 X120.983 Y129.575 E.099
G1 X120.983 Y129.003 E.00753
G1 X126.642 Y134.662 E.10545
G3 X127.015 Y134.464 I.955 J1.349 E.00559
G1 X120.983 Y128.432 E.11241
G1 X120.983 Y127.86 E.00753
G1 X127.416 Y134.293 E.11988
G1 X127.849 Y134.155 E.00599
M73 P45 R14
G1 X120.983 Y127.288 E.12795
G1 X120.983 Y126.717 E.00753
G1 X128.328 Y134.061 E.13687
G3 X128.859 Y134.021 I1.08 J10.661 E.00702
G1 X120.983 Y126.145 E.14676
G1 X120.983 Y125.573 E.00753
G1 X129.457 Y134.048 E.15791
G1 X130.171 Y134.189 E.00958
G1 X120.802 Y124.82 E.17458
M204 S10000
G1 X123.47 Y141.781 F30000
G1 F9000
M204 S4000
G1 X125.419 Y143.73 E.03633
G2 X127.748 Y145.488 I9.271 J-9.864 E.03852
G1 X123.012 Y140.752 E.08825
G3 X122.335 Y139.503 I9.591 J-6.009 E.01873
G1 X128.997 Y146.165 E.12415
G2 X129.991 Y146.586 I10.144 J-22.52 E.01422
G1 X121.914 Y138.509 E.15051
G3 X121.613 Y137.637 I6.78 J-2.824 E.01216
G1 X131.129 Y147.153 E.17732
; CHANGE_LAYER
; Z_HEIGHT: 0.76
; LAYER_HEIGHT: 0.08
; WIPE_START
G1 F9000
G1 X129.715 Y145.739 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 8/105
; update layer progress
M73 L8
M991 S0 P7 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z1.28 I1.554 J-.958 P1  F30000
G1 X124.871 Y137.877 Z1.28
G1 Z.76
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.882 Y137.842 E.00051
G3 X128.803 Y134.38 I4.069 J.657 E.07994
G3 X132.397 Y136.238 I.142 J4.131 E.05964
G3 X124.831 Y138.368 I-3.446 J2.261 E.21829
G1 X124.866 Y137.936 E.00611
M204 S250
G1 X125.287 Y137.917 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.298 Y137.91 E.00018
G3 X128.829 Y134.797 I3.659 J.593 E.06696
G3 X131.532 Y135.835 I.108 J3.758 E.03901
G3 X125.252 Y138.381 I-2.574 J2.667 E.19359
G1 X125.282 Y137.977 E.00533
; WIPE_START
M204 S4000
G1 X125.298 Y137.91 E-.0131
G1 X125.393 Y137.444 E-.09023
G1 X125.557 Y136.998 E-.09033
G1 X125.777 Y136.577 E-.09033
G1 X126.049 Y136.187 E-.09035
G1 X126.069 Y136.165 E-.00566
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.45 Y124.733 Z1.36 F30000
G1 X124.83 Y113.298 Z1.36
G1 Z.76
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.884 Y112.843 E.00646
G3 X128.803 Y109.38 I4.072 J.66 E.07989
G3 X132.481 Y111.36 I.139 J4.151 E.06175
G3 X124.834 Y113.368 I-3.525 J2.143 E.21653
G1 X124.833 Y113.357 E.00015
M204 S250
G1 X125.246 Y113.338 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.298 Y112.91 E.00566
G3 X128.829 Y109.797 I3.659 J.593 E.06696
G3 X131.068 Y110.46 I.155 J3.587 E.03122
G1 X131.17 Y110.526 E.00159
G1 X131.532 Y110.835 E.00624
G3 X125.252 Y113.397 I-2.574 J2.667 E.19339
; WIPE_START
M204 S4000
G1 X125.298 Y112.91 E-.09307
G1 X125.393 Y112.444 E-.09023
G1 X125.557 Y111.998 E-.09033
G1 X125.777 Y111.577 E-.09033
G1 X125.826 Y111.507 E-.01604
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z1.36 F30000
G1 Z.76
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.17 E.09837
M204 S250
G1 X135.456 Y108.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.536 J-5.174 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.818 Y104.045 E.0044
G2 X135.396 Y108.669 I5.173 J-.543 E.09231
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.075
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X134.645 Y109.34 Z1.36 F30000
M73 P46 R14
G1 Z.76
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X135.002 Y109.408 I.503 J-1.664 E.00513
G1 X135.002 Y110.776 E.0193
G2 X134.106 Y111.603 I.542 J1.485 E.01767
G1 X134.092 Y112.068 E.00655
G2 X135.002 Y113.864 I3.153 J-.469 E.0289
G1 X135.002 Y118.206 E.06126
G2 X134.106 Y119.034 I.542 J1.485 E.01767
G1 X134.092 Y119.498 E.00655
G2 X135.002 Y121.294 I3.153 J-.469 E.0289
G1 X135.002 Y125.637 E.06126
G2 X134.106 Y126.464 I.542 J1.485 E.01767
G1 X134.092 Y126.929 E.00655
G2 X135.002 Y128.725 I3.153 J-.469 E.0289
G1 X135.002 Y133.067 E.06126
G2 X134.106 Y133.895 I.542 J1.485 E.01767
G1 X134.092 Y134.359 E.00655
G2 X135.002 Y136.155 I3.153 J-.469 E.0289
G1 X135.002 Y140.498 E.06126
G2 X134.106 Y141.325 I.542 J1.485 E.01767
G1 X134.092 Y141.79 E.00655
G2 X135.002 Y143.586 I3.153 J-.469 E.0289
G1 X135.002 Y145.317 E.02443
; WIPE_START
G1 X135.002 Y143.586 E-.32895
G1 X134.823 Y143.386 E-.05105
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X133.386 Y132.028 Z1.36 F30000
G1 X129.903 Y104.498 Z1.36
G1 Z.76
G1 E.4 F1800
G1 F9000
M204 S4000
G1 X130.092 Y104.498 E.00267
G2 X130.519 Y105.94 I6.376 J-1.104 E.02127
G2 X130.391 Y106.959 I1.703 J.732 E.01468
G1 X130.715 Y107.424 E.00799
G1 X131.446 Y107.888 E.01222
G3 X133.053 Y110.21 I-1.505 J2.759 E.04132
G3 X132.747 Y111.094 I-.829 J.208 E.01396
G2 X129.14 Y109.012 I-3.935 J2.653 E.06083
G2 X129.324 Y107.888 I-1.596 J-.839 E.01635
G1 X129.001 Y107.424 E.00799
G1 X128.27 Y106.959 E.01222
G3 X126.662 Y104.637 I1.505 J-2.759 E.04132
G1 X126.666 Y104.498 E.00197
G1 X124.105 Y104.498 E.03614
G2 X122.947 Y106.495 I1.803 J2.38 E.03344
G1 X122.96 Y106.959 E.00655
G1 X123.284 Y107.424 E.00799
G1 X124.015 Y107.888 E.01222
G3 X125.623 Y110.21 I-1.505 J2.759 E.04133
G1 X125.614 Y110.493 E.004
G2 X125.033 Y111.299 I3.505 J3.141 E.01404
G1 X124.554 Y111.603 E.00801
G2 X122.947 Y113.925 I1.505 J2.759 E.04132
G1 X122.96 Y114.39 E.00655
G1 X123.284 Y114.854 E.00799
G1 X124.015 Y115.319 E.01222
G3 X125.623 Y117.641 I-1.505 J2.759 E.04133
G1 X125.609 Y118.105 E.00655
G1 X125.285 Y118.57 E.00799
G1 X124.554 Y119.034 E.01222
G2 X122.947 Y121.356 I1.505 J2.759 E.04132
G1 X122.96 Y121.82 E.00655
G1 X123.284 Y122.285 E.00799
G1 X124.015 Y122.749 E.01222
G3 X125.623 Y125.071 I-1.505 J2.759 E.04133
G1 X125.609 Y125.536 E.00655
G1 X125.285 Y126 E.00799
G1 X124.554 Y126.464 E.01222
G2 X122.947 Y128.786 I1.505 J2.759 E.04132
G1 X122.96 Y129.251 E.00655
G1 X123.284 Y129.715 E.00799
G1 X124.015 Y130.18 E.01222
G3 X125.623 Y132.502 I-1.505 J2.759 E.04133
G1 X125.609 Y132.966 E.00655
G1 X125.285 Y133.431 E.00799
G1 X124.554 Y133.895 E.01222
G2 X122.947 Y136.217 I1.505 J2.759 E.04132
G1 X122.96 Y136.681 E.00655
G1 X123.284 Y137.146 E.00799
G3 X124.491 Y137.954 I-6.164 J10.508 E.02051
G3 X126.73 Y134.587 I4.735 J.72 E.0589
G3 X126.676 Y133.895 I1.012 J-.428 E.00996
G1 X126.999 Y133.431 E.00799
G1 X127.73 Y132.966 E.01222
G2 X129.338 Y130.644 I-1.505 J-2.759 E.04133
G1 X129.324 Y130.18 E.00655
G1 X129.001 Y129.715 E.00799
G1 X128.27 Y129.251 E.01222
G3 X126.662 Y126.929 I1.505 J-2.759 E.04133
G1 X126.676 Y126.464 E.00655
G1 X126.999 Y126 E.00799
G1 X127.73 Y125.536 E.01222
G2 X129.338 Y123.214 I-1.505 J-2.759 E.04133
G1 X129.324 Y122.749 E.00655
G1 X129.001 Y122.285 E.00799
G1 X128.27 Y121.82 E.01222
G3 X126.662 Y119.498 I1.505 J-2.759 E.04132
G1 X126.676 Y119.034 E.00655
G1 X126.999 Y118.57 E.00799
G2 X128.017 Y117.898 I-5.11 J-8.851 E.01721
G2 X132.504 Y116.246 I.857 J-4.593 E.07081
G3 X133.053 Y117.641 I-3.461 J2.169 E.02126
G1 X133.04 Y118.105 E.00655
G1 X132.716 Y118.57 E.00799
G1 X131.985 Y119.034 E.01222
G2 X130.377 Y121.356 I1.505 J2.759 E.04132
G1 X130.391 Y121.82 E.00655
G1 X130.715 Y122.285 E.00799
G1 X131.446 Y122.749 E.01222
G3 X133.053 Y125.071 I-1.504 J2.759 E.04133
G1 X133.04 Y125.536 E.00655
G1 X132.716 Y126 E.00799
G1 X131.985 Y126.464 E.01222
G2 X130.377 Y128.786 I1.505 J2.759 E.04132
G1 X130.391 Y129.251 E.00655
G1 X130.715 Y129.715 E.00799
G1 X131.446 Y130.18 E.01222
G3 X133.053 Y132.502 I-1.504 J2.759 E.04133
G1 X133.04 Y132.966 E.00655
G1 X132.716 Y133.431 E.00799
G2 X131.149 Y134.574 I3.561 J6.522 E.02745
G3 X131.405 Y142.271 I-2.277 J3.929 E.12969
G2 X130.656 Y142.719 I.696 J2.018 E.0124
G1 X130.377 Y143.647 E.01368
G1 X130.391 Y144.112 E.00655
G1 X130.715 Y144.576 E.00799
G1 X131.446 Y145.041 E.01222
G3 X133.053 Y147.361 I-1.504 J2.758 E.04129
G3 X129.127 Y146.207 I2.025 J-14.149 E.05792
G2 X129.324 Y145.041 I-1.654 J-.879 E.01698
G1 X129.001 Y144.576 E.00799
G1 X128.27 Y144.112 E.01222
G3 X126.87 Y142.482 I1.408 J-2.625 E.03101
G3 X125.173 Y140.932 I2.121 J-4.025 E.03277
G2 X123.808 Y141.905 I4.238 J7.391 E.02368
G3 X121.846 Y138.279 I13.232 J-9.502 E.05833
G2 X121.894 Y137.61 I-.98 J-.405 E.00962
G1 X121.467 Y137.08 E.0096
G3 X120.998 Y132.44 I17.557 J-4.118 E.06598
G2 X121.908 Y130.644 I-2.244 J-2.265 E.0289
G1 X121.894 Y130.18 E.00655
G2 X120.998 Y129.352 I-1.438 J.658 E.01767
G1 X120.998 Y125.01 E.06126
G2 X121.908 Y123.214 I-2.244 J-2.265 E.0289
G1 X121.894 Y122.749 E.00655
G2 X120.998 Y121.921 I-1.438 J.658 E.01767
G1 X120.998 Y117.579 E.06126
G2 X121.908 Y115.783 I-2.244 J-2.265 E.0289
G1 X121.894 Y115.319 E.00655
G2 X120.998 Y114.491 I-1.438 J.658 E.01767
G1 X120.998 Y110.149 E.06126
G2 X121.908 Y108.353 I-2.244 J-2.265 E.0289
G1 X121.894 Y107.888 E.00655
G2 X120.998 Y107.06 I-1.438 J.658 E.01767
G1 X120.998 Y105.329 E.02443
; CHANGE_LAYER
; Z_HEIGHT: 0.84
; LAYER_HEIGHT: 0.08
; WIPE_START
G1 F9000
G1 X120.998 Y107.06 E-.32895
G1 X121.225 Y107.204 E-.05105
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 9/105
; update layer progress
M73 L9
M991 S0 P8 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z1.36 I-1.813 J.215 P1  F30000
G1 X124.871 Y137.875 Z1.36
G1 Z.84
G1 E.4 F1800
; FEATURE: Inner wall
G1 F7200
M204 S4000
G1 X124.882 Y137.842 E.00049
G3 X128.791 Y134.381 I4.069 J.657 E.07977
G3 X132.39 Y136.228 I.155 J4.128 E.05964
G3 X124.831 Y138.368 I-3.439 J2.271 E.21845
G1 X124.866 Y137.935 E.00613
M204 S250
G1 X125.287 Y137.915 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.299 Y137.91 E.00017
G3 X128.818 Y134.798 I3.659 J.593 E.0668
G3 X131.532 Y135.835 I.121 J3.755 E.03917
G3 X125.253 Y138.381 I-2.574 J2.668 E.19359
G1 X125.282 Y137.975 E.00535
; WIPE_START
M204 S4000
G1 X125.299 Y137.91 E-.01275
G1 X125.393 Y137.444 E-.09023
G1 X125.557 Y136.998 E-.09033
G1 X125.777 Y136.577 E-.09033
G1 X126.049 Y136.187 E-.09035
G1 X126.071 Y136.163 E-.00601
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.45 Y124.731 Z1.44 F30000
G1 X124.83 Y113.299 Z1.44
G1 Z.84
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.877 Y112.841 E.00649
G3 X128.791 Y109.381 I4.072 J.662 E.07981
G3 X132.39 Y111.228 I.155 J4.128 E.05964
G3 X124.826 Y113.368 I-3.441 J2.275 E.21875
G1 X124.826 Y113.359 E.00012
M204 S250
G1 X125.246 Y113.339 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.299 Y112.91 E.00568
G3 X128.818 Y109.798 I3.659 J.593 E.0668
G3 X131.532 Y110.835 I.121 J3.755 E.03917
G3 X125.253 Y113.399 I-2.574 J2.668 E.19336
; WIPE_START
M204 S4000
G1 X125.299 Y112.91 E-.09333
G1 X125.393 Y112.444 E-.09023
G1 X125.557 Y111.998 E-.09033
G1 X125.777 Y111.577 E-.09033
G1 X125.825 Y111.508 E-.01578
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z1.44 F30000
G1 Z.84
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.347 J-14.394 E.3238
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.084 I5.528 J-1.198 E.09828
M204 S250
G1 X135.456 Y108.675 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.55 J-5.188 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.871 J-14.688 E.28062
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.818 Y104.045 E.0044
G2 X135.397 Y108.668 I5.188 J-.558 E.09225
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07498
G1 X135.79 Y110.305 E-.30502
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X134.574 Y109.32 Z1.44 F30000
G1 Z.84
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X135.002 Y109.408 I.63 J-1.993 E.00618
G1 X135.002 Y110.701 E.01825
G1 X134.206 Y111.139 E.01281
G1 X133.945 Y111.603 E.00752
G1 X133.998 Y112.068 E.00659
G2 X135.002 Y113.838 I3.33 J-.72 E.02915
G1 X135.002 Y118.132 E.06059
G1 X134.206 Y118.57 E.01281
G1 X133.945 Y119.034 E.00752
G1 X133.998 Y119.498 E.00659
G2 X135.002 Y121.268 I3.33 J-.72 E.02915
G1 X135.002 Y125.562 E.06059
G1 X134.206 Y126 E.01281
G1 X133.945 Y126.464 E.00752
G1 X133.998 Y126.929 E.00659
G2 X135.002 Y128.699 I3.33 J-.72 E.02915
G1 X135.002 Y132.993 E.06059
G1 X134.206 Y133.431 E.01281
G1 X133.945 Y133.895 E.00752
G1 X133.998 Y134.359 E.00659
G2 X135.002 Y136.129 I3.33 J-.72 E.02915
G1 X135.002 Y140.423 E.06059
G1 X134.206 Y140.861 E.01281
G1 X133.945 Y141.325 E.00752
G1 X133.998 Y141.79 E.00659
G2 X135.002 Y143.56 I3.33 J-.72 E.02915
G1 X135.002 Y145.291 E.02443
; WIPE_START
G1 X135.002 Y143.56 E-.32895
G1 X134.814 Y143.367 E-.05105
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X133.356 Y132.012 Z1.44 F30000
G1 X129.823 Y104.498 Z1.44
G1 Z.84
G1 E.4 F1800
G1 F9000
M204 S4000
G1 X130.092 Y104.498 E.00379
G2 X130.503 Y105.897 I6.277 J-1.082 E.02062
G2 X130.23 Y106.959 I2.034 J1.089 E.01562
G1 X130.491 Y107.424 E.00752
G1 X131.335 Y107.888 E.0136
G3 X133.148 Y110.21 I-1.441 J2.993 E.04306
G1 X133.201 Y110.675 E.00659
G1 X132.94 Y111.139 E.00752
G1 X132.819 Y111.206 E.00195
G2 X129.189 Y109.015 I-4.016 J2.553 E.06199
G2 X129.485 Y107.888 I-2.154 J-1.17 E.0166
G1 X129.224 Y107.424 E.00752
G1 X128.38 Y106.959 E.0136
G3 X126.567 Y104.637 I1.441 J-2.993 E.04306
G1 X126.552 Y104.498 E.00198
G1 X124.159 Y104.498 E.03375
G2 X122.852 Y106.495 I1.835 J2.627 E.0345
G1 X122.799 Y106.959 E.00659
G1 X123.06 Y107.424 E.00752
G1 X123.905 Y107.888 E.0136
G3 X125.717 Y110.21 I-1.441 J2.993 E.04306
G1 X125.735 Y110.361 E.00214
G2 X124.959 Y111.441 I3.324 J3.204 E.01883
G2 X122.852 Y113.925 I1.342 J3.274 E.04775
G1 X122.799 Y114.39 E.00659
G1 X123.06 Y114.854 E.00752
G1 X123.905 Y115.319 E.0136
G3 X125.717 Y117.641 I-1.441 J2.993 E.04306
G1 X125.77 Y118.105 E.00659
G1 X125.509 Y118.57 E.00752
G1 X124.665 Y119.034 E.0136
G2 X122.852 Y121.356 I1.441 J2.993 E.04306
G1 X122.799 Y121.82 E.00659
G1 X123.06 Y122.285 E.00752
G1 X123.905 Y122.749 E.0136
G3 X125.717 Y125.071 I-1.441 J2.993 E.04306
G1 X125.77 Y125.536 E.00659
G1 X125.509 Y126 E.00752
G1 X124.665 Y126.464 E.0136
G2 X122.852 Y128.786 I1.441 J2.993 E.04306
G1 X122.799 Y129.251 E.00659
G1 X123.06 Y129.715 E.00752
G1 X123.905 Y130.18 E.0136
G3 X125.717 Y132.502 I-1.441 J2.993 E.04306
G1 X125.77 Y132.966 E.00659
G1 X125.509 Y133.431 E.00752
G1 X124.665 Y133.895 E.0136
G2 X122.852 Y136.217 I1.441 J2.993 E.04306
G1 X122.799 Y136.681 E.00659
G1 X123.06 Y137.146 E.00752
G3 X124.488 Y137.985 I-5.389 J10.801 E.02339
G3 X126.666 Y134.628 I4.723 J.679 E.05826
G3 X126.515 Y133.895 I1.422 J-.677 E.01067
G1 X126.776 Y133.431 E.00752
G1 X127.62 Y132.966 E.0136
G2 X129.433 Y130.644 I-1.441 J-2.993 E.04306
G1 X129.485 Y130.18 E.00659
G1 X129.224 Y129.715 E.00752
G1 X128.38 Y129.251 E.0136
G3 X126.567 Y126.929 I1.441 J-2.993 E.04306
G1 X126.515 Y126.464 E.00659
G1 X126.776 Y126 E.00752
G1 X127.62 Y125.536 E.0136
G2 X129.433 Y123.214 I-1.441 J-2.993 E.04306
G1 X129.485 Y122.749 E.00659
G1 X129.224 Y122.285 E.00752
G1 X128.38 Y121.82 E.0136
G3 X126.567 Y119.498 I1.441 J-2.993 E.04306
G1 X126.515 Y119.034 E.00659
G1 X126.776 Y118.57 E.00752
G2 X127.964 Y117.884 I-4.388 J-8.981 E.01937
G2 X132.507 Y116.243 I.918 J-4.567 E.07164
G3 X133.148 Y117.641 I-3.735 J2.558 E.0218
G1 X133.201 Y118.105 E.00659
G1 X132.94 Y118.57 E.00752
G1 X132.095 Y119.034 E.0136
G2 X130.283 Y121.356 I1.441 J2.993 E.04306
G1 X130.23 Y121.82 E.00659
G1 X130.491 Y122.285 E.00752
G1 X131.335 Y122.749 E.0136
G3 X133.148 Y125.071 I-1.441 J2.993 E.04306
G1 X133.201 Y125.536 E.00659
G1 X132.94 Y126 E.00752
G1 X132.095 Y126.464 E.0136
G2 X130.283 Y128.786 I1.441 J2.993 E.04306
G1 X130.23 Y129.251 E.00659
G1 X130.491 Y129.715 E.00752
G1 X131.335 Y130.18 E.0136
G3 X133.148 Y132.502 I-1.441 J2.993 E.04306
G1 X133.201 Y132.966 E.00659
G1 X132.94 Y133.431 E.00752
G2 X131.158 Y134.579 I3.139 J6.825 E.03
G3 X133.164 Y140.075 I-2.356 J3.974 E.08939
G1 X133.201 Y140.397 E.00456
G1 X132.94 Y140.861 E.00752
G2 X132.282 Y141.525 I.617 J1.269 E.01345
G3 X130.625 Y142.719 I-6.35 J-7.071 E.02886
G1 X130.283 Y143.647 E.01396
G1 X130.23 Y144.112 E.00659
M73 P47 R14
G1 X130.491 Y144.576 E.00752
G1 X131.335 Y145.041 E.0136
G3 X133.148 Y147.363 I-1.441 J2.993 E.04306
G1 X133.149 Y147.376 E.00019
G3 X129.167 Y146.225 I1.949 J-14.204 E.05868
G2 X129.485 Y145.041 I-2.261 J-1.242 E.01746
G1 X129.224 Y144.576 E.00752
G1 X128.38 Y144.112 E.0136
G3 X126.81 Y142.449 I1.273 J-2.773 E.03307
G3 X125.225 Y141.017 I2.215 J-4.047 E.03041
G2 X123.942 Y141.79 I4.975 J9.712 E.02114
G1 X123.818 Y141.917 E.00251
G3 X121.886 Y138.389 I13.366 J-9.611 E.05689
G2 X122.055 Y137.61 I-1.508 J-.734 E.01135
G1 X121.794 Y137.146 E.00752
G1 X121.43 Y136.946 E.00585
G3 X120.998 Y132.414 I15.879 J-3.801 E.06444
G2 X122.002 Y130.644 I-2.326 J-2.49 E.02915
G1 X122.055 Y130.18 E.00659
G1 X121.794 Y129.715 E.00752
G1 X120.998 Y129.278 E.01282
G1 X120.998 Y124.983 E.06059
G2 X122.002 Y123.214 I-2.326 J-2.49 E.02915
G1 X122.055 Y122.749 E.00659
G1 X121.794 Y122.285 E.00752
G1 X120.998 Y121.847 E.01282
G1 X120.998 Y117.553 E.06059
G2 X122.002 Y115.783 I-2.326 J-2.49 E.02915
G1 X122.055 Y115.319 E.00659
G1 X121.794 Y114.854 E.00752
G1 X120.998 Y114.417 E.01282
G1 X120.998 Y110.122 E.06059
G2 X122.002 Y108.353 I-2.326 J-2.49 E.02915
G1 X122.055 Y107.888 E.00659
G1 X121.794 Y107.424 E.00752
G1 X120.998 Y106.986 E.01282
G1 X120.998 Y105.255 E.02443
; CHANGE_LAYER
; Z_HEIGHT: 0.92
; LAYER_HEIGHT: 0.08
; WIPE_START
G1 F9000
G1 X120.998 Y106.986 E-.32895
G1 X121.233 Y107.116 E-.05105
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 10/105
; update layer progress
M73 L10
M991 S0 P9 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z1.44 I-1.813 J.214 P1  F30000
G1 X124.871 Y137.873 Z1.44
G1 Z.92
G1 E.4 F1800
; FEATURE: Inner wall
G1 F7200
M204 S4000
G1 X124.885 Y137.843 E.00047
G3 X128.779 Y134.382 I4.072 J.66 E.07954
G3 X132.481 Y136.36 I.163 J4.15 E.06208
G3 X124.834 Y138.368 I-3.524 J2.144 E.21654
G1 X124.867 Y137.933 E.00616
M204 S250
G1 X125.287 Y137.913 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.298 Y137.91 E.00015
G3 X128.806 Y134.799 I3.659 J.593 E.06664
G3 X131.851 Y136.187 I.158 J3.689 E.04561
G3 X125.252 Y138.381 I-2.894 J2.316 E.18734
G1 X125.283 Y137.973 E.00538
; WIPE_START
M204 S4000
G1 X125.298 Y137.91 E-.01239
G1 X125.393 Y137.444 E-.09024
G1 X125.557 Y136.998 E-.09033
G1 X125.777 Y136.577 E-.09033
G1 X126.049 Y136.187 E-.09035
G1 X126.072 Y136.162 E-.00637
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.451 Y124.73 Z1.52 F30000
G1 X124.83 Y113.301 Z1.52
G1 Z.92
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.885 Y112.843 E.00651
G3 X128.779 Y109.382 I4.072 J.66 E.07954
G3 X132.481 Y111.36 I.163 J4.15 E.06208
G3 X124.834 Y113.368 I-3.524 J2.143 E.21653
G1 X124.834 Y113.361 E.0001
M204 S250
G1 X125.246 Y113.341 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.298 Y112.91 E.00571
G3 X128.806 Y109.799 I3.659 J.593 E.06664
G3 X131.851 Y111.187 I.158 J3.689 E.04561
G3 X125.252 Y113.4 I-2.894 J2.316 E.18709
; WIPE_START
M204 S4000
G1 X125.298 Y112.91 E-.09367
G1 X125.393 Y112.444 E-.09024
G1 X125.557 Y111.998 E-.09033
G1 X125.777 Y111.577 E-.09033
G1 X125.824 Y111.51 E-.01543
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z1.52 F30000
G1 Z.92
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.084 I5.528 J-1.198 E.09828
M204 S250
G1 X135.456 Y108.675 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.55 J-5.189 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.818 Y104.045 E.0044
G2 X135.397 Y108.668 I5.188 J-.558 E.09225
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X134.5 Y109.301 Z1.52 F30000
G1 Z.92
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X135.002 Y109.408 I.761 J-2.336 E.00726
G1 X135.002 Y110.625 E.01717
G3 X133.777 Y111.139 I-2.705 J-4.732 E.0188
G2 X133.894 Y112.068 I1.257 J.312 E.01352
G2 X135.002 Y113.817 I3.547 J-1.021 E.0296
G1 X135.002 Y118.055 E.0598
G3 X133.777 Y118.57 I-2.705 J-4.732 E.0188
G2 X133.894 Y119.498 I1.257 J.312 E.01352
G2 X135.002 Y121.247 I3.547 J-1.021 E.0296
G1 X135.002 Y125.486 E.0598
G3 X133.777 Y126 I-2.705 J-4.732 E.0188
G2 X133.894 Y126.929 I1.257 J.312 E.01352
G2 X135.002 Y128.678 I3.547 J-1.021 E.0296
G1 X135.002 Y132.916 E.0598
G3 X133.777 Y133.431 I-2.706 J-4.732 E.0188
G2 X133.894 Y134.359 I1.257 J.312 E.01352
G2 X135.002 Y136.108 I3.547 J-1.021 E.0296
G1 X135.002 Y140.347 E.0598
G3 X133.777 Y140.861 I-2.706 J-4.732 E.0188
G2 X133.894 Y141.79 I1.257 J.312 E.01352
G2 X135.002 Y143.539 I3.547 J-1.022 E.0296
G1 X135.002 Y145.27 E.02443
; WIPE_START
G1 X135.002 Y143.539 E-.32895
G1 X134.806 Y143.354 E-.05105
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X133.328 Y132.002 Z1.52 F30000
G1 X129.746 Y104.498 Z1.52
G1 Z.92
G1 E.4 F1800
G1 F9000
M204 S4000
G1 X130.092 Y104.498 E.00488
G2 X130.475 Y105.825 I6.131 J-1.05 E.01953
G2 X130.061 Y107.424 I2.163 J1.413 E.02371
G1 X131.198 Y107.888 E.01732
G3 X133.251 Y110.21 I-1.368 J3.279 E.04525
G3 X133.369 Y111.139 I-1.139 J.616 E.01351
G1 X132.887 Y111.336 E.00735
G2 X129.242 Y109.019 I-3.938 J2.168 E.06356
G2 X129.654 Y107.424 I-2.159 J-1.409 E.02366
G1 X128.517 Y106.959 E.01732
G3 X126.42 Y104.498 I1.403 J-3.32 E.04731
G1 X124.221 Y104.498 E.03102
G2 X122.749 Y106.495 I1.866 J2.917 E.0358
G2 X122.631 Y107.424 I1.139 J.616 E.01351
G1 X123.767 Y107.888 E.01732
G3 X125.821 Y110.21 I-1.368 J3.279 E.04525
G2 X124.894 Y111.566 I4.991 J4.406 E.02322
G2 X122.749 Y113.925 I1.256 J3.297 E.04669
G2 X122.631 Y114.854 I1.139 J.616 E.01351
G1 X123.767 Y115.319 E.01732
G3 X125.821 Y117.641 I-1.368 J3.279 E.04525
G3 X125.939 Y118.57 I-1.139 J.616 E.01351
G1 X124.802 Y119.034 E.01732
G2 X122.749 Y121.356 I1.368 J3.279 E.04525
G2 X122.631 Y122.285 I1.139 J.616 E.01351
G1 X123.767 Y122.749 E.01732
G3 X125.821 Y125.071 I-1.368 J3.279 E.04525
G3 X125.939 Y126 I-1.139 J.616 E.01351
G1 X124.802 Y126.464 E.01732
G2 X122.749 Y128.786 I1.368 J3.279 E.04525
G2 X122.631 Y129.715 I1.139 J.616 E.01351
G1 X123.767 Y130.18 E.01732
G3 X125.821 Y132.502 I-1.368 J3.279 E.04525
G3 X125.939 Y133.431 I-1.139 J.616 E.01351
G1 X124.802 Y133.895 E.01732
G2 X122.749 Y136.217 I1.368 J3.279 E.04525
G2 X122.631 Y137.146 I1.139 J.616 E.01351
G3 X124.486 Y138.012 I-2.599 J7.985 E.02896
G3 X126.601 Y134.671 I4.718 J.647 E.05754
G3 X126.346 Y133.431 I1.828 J-1.023 E.01815
G1 X127.483 Y132.966 E.01732
G2 X129.536 Y130.644 I-1.368 J-3.279 E.04525
G2 X129.654 Y129.715 I-1.139 J-.616 E.01351
G1 X128.517 Y129.251 E.01732
G3 X126.464 Y126.929 I1.368 J-3.279 E.04525
G3 X126.346 Y126 I1.139 J-.616 E.01352
G1 X127.483 Y125.536 E.01732
G2 X129.536 Y123.214 I-1.368 J-3.279 E.04525
G2 X129.654 Y122.285 I-1.139 J-.616 E.01351
G1 X128.517 Y121.82 E.01732
G3 X126.464 Y119.498 I1.368 J-3.279 E.04525
G3 X126.346 Y118.57 I1.139 J-.616 E.01352
G2 X127.905 Y117.869 I-2.073 J-6.697 E.02418
G2 X132.511 Y116.238 I.983 J-4.543 E.07258
G3 X133.251 Y117.641 I-4.083 J3.051 E.02247
G3 X133.369 Y118.57 I-1.139 J.616 E.01351
G1 X132.233 Y119.034 E.01732
G2 X130.179 Y121.356 I1.368 J3.279 E.04525
G2 X130.061 Y122.285 I1.139 J.616 E.01351
G1 X131.198 Y122.749 E.01732
G3 X133.251 Y125.071 I-1.368 J3.279 E.04525
G3 X133.369 Y126 I-1.139 J.616 E.01351
G1 X132.233 Y126.464 E.01732
G2 X130.179 Y128.786 I1.368 J3.279 E.04525
G2 X130.061 Y129.715 I1.139 J.616 E.01351
G1 X131.198 Y130.18 E.01732
G3 X133.251 Y132.502 I-1.368 J3.279 E.04525
G3 X133.369 Y133.431 I-1.139 J.616 E.01351
G2 X131.402 Y134.359 I2.798 J8.471 E.03076
G1 X131.165 Y134.583 E.0046
G3 X133.226 Y139.876 I-2.237 J3.919 E.08668
G3 X133.369 Y140.861 I-1.741 J.755 E.01421
G1 X132.542 Y141.199 E.01261
G3 X130.59 Y142.719 I-3.74 J-2.791 E.03533
G1 X130.179 Y143.647 E.01433
G2 X130.061 Y144.576 I1.139 J.616 E.01352
G1 X131.198 Y145.041 E.01732
G3 X133.261 Y147.393 I-1.38 J3.291 E.04569
G3 X129.21 Y146.243 I2.5 J-16.522 E.05956
G2 X129.654 Y144.576 I-2.233 J-1.488 E.02478
G1 X128.517 Y144.112 E.01732
G3 X126.737 Y142.407 I1.088 J-2.918 E.03575
G3 X125.382 Y141.227 I3.54 J-5.435 E.02543
G1 X125.298 Y141.123 E.00189
G2 X123.972 Y141.79 I2.052 J5.732 E.02099
G1 X123.826 Y141.927 E.00283
G3 X121.922 Y138.489 I13.563 J-9.755 E.05557
G2 X122.223 Y137.146 I-1.915 J-1.135 E.01975
G1 X121.4 Y136.809 E.01255
G3 X120.998 Y132.393 I15.868 J-3.67 E.06276
G2 X122.106 Y130.644 I-2.44 J-2.77 E.0296
G2 X122.223 Y129.715 I-1.139 J-.616 E.01351
G1 X120.998 Y129.171 E.01892
G1 X120.998 Y124.962 E.05938
G2 X122.106 Y123.214 I-2.44 J-2.77 E.0296
G2 X122.223 Y122.285 I-1.139 J-.616 E.01351
G1 X120.998 Y121.741 E.01892
G1 X120.998 Y117.532 E.05938
G2 X122.106 Y115.783 I-2.44 J-2.77 E.0296
G2 X122.223 Y114.854 I-1.139 J-.616 E.01352
G1 X120.998 Y114.31 E.01892
G1 X120.998 Y110.101 E.05938
G2 X122.106 Y108.353 I-2.439 J-2.77 E.0296
G2 X122.223 Y107.424 I-1.139 J-.616 E.01352
G1 X120.998 Y106.88 E.01892
G1 X120.998 Y105.148 E.02443
; CHANGE_LAYER
; Z_HEIGHT: 1
; LAYER_HEIGHT: 0.08
; WIPE_START
G1 F9000
G1 X120.998 Y106.88 E-.32895
G1 X121.244 Y106.989 E-.05105
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 11/105
; update layer progress
M73 L11
M991 S0 P10 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z1.52 I-1.813 J.213 P1  F30000
G1 X124.871 Y137.871 Z1.52
G1 Z1
G1 E.4 F1800
; FEATURE: Inner wall
G1 F7200
M204 S4000
G1 X124.885 Y137.843 E.00045
G3 X128.767 Y134.383 I4.072 J.66 E.07937
G3 X132.481 Y136.36 I.175 J4.149 E.06225
G3 X124.834 Y138.368 I-3.524 J2.144 E.21653
G1 X124.867 Y137.931 E.00619
M204 S250
G1 X125.287 Y137.911 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.299 Y137.91 E.00015
G3 X128.794 Y134.8 I3.659 J.593 E.06648
G3 X131.851 Y136.187 I.171 J3.688 E.04577
G3 X125.253 Y138.381 I-2.894 J2.316 E.18733
G1 X125.283 Y137.971 E.0054
; WIPE_START
M204 S4000
G1 X125.299 Y137.91 E-.01203
G1 X125.393 Y137.444 E-.09023
G1 X125.557 Y136.998 E-.09033
G1 X125.777 Y136.577 E-.09033
G1 X126.049 Y136.187 E-.09035
G1 X126.073 Y136.16 E-.00673
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.451 Y124.729 Z1.6 F30000
G1 X124.83 Y113.303 Z1.6
G1 Z1
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.885 Y112.843 E.00653
G3 X128.767 Y109.383 I4.072 J.661 E.07937
G3 X132.481 Y111.36 I.175 J4.149 E.06225
G3 X124.834 Y113.368 I-3.524 J2.144 E.21654
G1 X124.834 Y113.362 E.00008
M204 S250
G1 X125.246 Y113.343 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.298 Y112.91 E.00573
G3 X128.794 Y109.8 I3.659 J.593 E.06648
G3 X131.851 Y111.187 I.171 J3.688 E.04577
G3 X125.252 Y113.402 I-2.894 J2.316 E.18709
; WIPE_START
M204 S4000
G1 X125.298 Y112.91 E-.09399
G1 X125.393 Y112.444 E-.09024
G1 X125.557 Y111.998 E-.09033
G1 X125.777 Y111.577 E-.09033
G1 X125.823 Y111.511 E-.01511
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z1.6 F30000
G1 Z1
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.347 J-14.394 E.3238
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.536 J-5.174 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.873 J-14.691 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.818 Y104.045 E.0044
G2 X135.396 Y108.669 I5.173 J-.543 E.09231
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X130.957 Y109.482 Z1.6 F30000
G1 Z1
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X129.301 Y109.022 I-2.626 J6.252 E.02431
G2 X129.858 Y107.993 I-6.71 J-4.297 E.01653
G1 X130.322 Y107.756 E.00735
G3 X132.18 Y108.483 I-.747 J4.645 E.02836
G3 X133.573 Y110.57 I-4.769 J4.693 E.0356
G1 X134.037 Y110.807 E.00735
G2 X135.002 Y110.544 I-.116 J-2.328 E.01422
G1 X135.002 Y113.818 E.04619
G1 X134.966 Y113.795 E.0006
G3 X133.573 Y111.708 I4.769 J-4.693 E.0356
G1 X133.108 Y111.472 E.00736
G1 X132.968 Y111.493 E.002
G3 X132.508 Y116.241 I-4.21 J1.989 E.07066
G3 X133.573 Y118 I-6.726 J5.271 E.02908
G1 X134.037 Y118.237 E.00735
G2 X135.002 Y117.974 I-.116 J-2.328 E.01422
G1 X135.002 Y121.248 E.04619
G1 X134.966 Y121.225 E.0006
G3 X133.573 Y119.139 I4.769 J-4.693 E.0356
G1 X133.108 Y118.902 E.00736
G2 X131.251 Y119.629 I.747 J4.644 E.02836
G2 X129.858 Y121.715 I4.769 J4.693 E.0356
G1 X129.393 Y121.952 E.00736
G3 X127.536 Y121.225 I.747 J-4.644 E.02836
G3 X126.142 Y119.139 I4.769 J-4.693 E.0356
G1 X125.678 Y118.902 E.00736
G2 X123.82 Y119.629 I.747 J4.644 E.02836
G2 X122.427 Y121.715 I4.769 J4.693 E.0356
G1 X121.963 Y121.952 E.00736
G3 X120.998 Y121.69 I.116 J-2.328 E.01422
G1 X120.998 Y124.964 E.04619
G1 X121.034 Y124.94 E.0006
G2 X122.427 Y122.854 I-4.769 J-4.693 E.0356
G1 X122.892 Y122.617 E.00736
G3 X124.749 Y123.344 I-.747 J4.644 E.02836
G3 X126.142 Y125.431 I-4.769 J4.693 E.0356
G1 X126.607 Y125.668 E.00736
G2 X128.464 Y124.94 I-.747 J-4.644 E.02836
G2 X129.858 Y122.854 I-4.769 J-4.693 E.0356
G1 X130.322 Y122.617 E.00735
G3 X132.18 Y123.344 I-.747 J4.645 E.02836
G3 X133.573 Y125.431 I-4.769 J4.693 E.0356
G1 X134.037 Y125.668 E.00735
G2 X135.002 Y125.405 I-.116 J-2.328 E.01422
G1 X135.002 Y128.679 E.04619
G1 X134.966 Y128.656 E.0006
G3 X133.573 Y126.569 I4.769 J-4.693 E.0356
G1 X133.108 Y126.333 E.00736
G2 X131.251 Y127.06 I.747 J4.644 E.02836
G2 X129.858 Y129.146 I4.769 J4.693 E.0356
G1 X129.393 Y129.383 E.00736
G3 X127.536 Y128.656 I.747 J-4.645 E.02836
G3 X126.142 Y126.569 I4.769 J-4.693 E.0356
G1 X125.678 Y126.333 E.00736
G2 X123.82 Y127.06 I.747 J4.644 E.02836
G2 X122.427 Y129.146 I4.769 J4.693 E.0356
G1 X121.963 Y129.383 E.00736
G3 X120.998 Y129.12 I.116 J-2.329 E.01422
G1 X120.998 Y132.394 E.04619
G1 X121.034 Y132.371 E.0006
G2 X122.427 Y130.285 I-4.769 J-4.693 E.0356
G1 X122.892 Y130.048 E.00736
G3 X124.749 Y130.775 I-.747 J4.644 E.02836
G3 X126.142 Y132.861 I-4.769 J4.693 E.0356
G1 X126.607 Y133.098 E.00736
G2 X128.464 Y132.371 I-.747 J-4.645 E.02836
G2 X129.858 Y130.285 I-4.769 J-4.693 E.0356
G1 X130.322 Y130.048 E.00735
G3 X132.18 Y130.775 I-.747 J4.645 E.02836
G3 X133.573 Y132.861 I-4.769 J4.693 E.0356
G1 X134.037 Y133.098 E.00735
G2 X135.002 Y132.835 I-.116 J-2.329 E.01422
G1 X135.002 Y136.109 E.04619
G1 X134.966 Y136.086 E.0006
G3 X133.573 Y134 I4.769 J-4.693 E.0356
G1 X133.108 Y133.763 E.00736
G2 X131.16 Y134.58 I.277 J3.392 E.03031
G2 X126.523 Y134.722 I-2.201 J3.926 E.06877
G1 X126.142 Y134 E.01151
G1 X125.678 Y133.763 E.00736
G2 X123.82 Y134.49 I.747 J4.644 E.02836
G2 X122.427 Y136.576 I4.769 J4.693 E.0356
G3 X121.374 Y136.695 I-.625 J-.811 E.01571
G2 X121.961 Y138.598 I14.674 J-3.486 E.02812
G2 X122.427 Y137.715 I-5.723 J-3.582 E.0141
G1 X122.892 Y137.478 E.00736
M73 P48 R14
G3 X124.285 Y137.906 I-.277 J3.387 E.02072
G1 X124.484 Y138.034 E.00334
G3 X124.986 Y136.391 I6.636 J1.128 E.02431
; WIPE_START
G1 X124.636 Y137.22 E-.17095
G1 X124.484 Y138.034 E-.15741
G1 X124.285 Y137.906 E-.04499
G1 X124.252 Y137.893 E-.00666
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X128.914 Y142.991 Z1.6 F30000
G1 Z1
G1 E.4 F1800
G1 F9000
M204 S4000
G2 X130.603 Y142.676 I.072 J-4.3 E.02441
G2 X129.858 Y144.007 I8.661 J5.726 E.02155
G1 X129.393 Y144.244 E.00736
G3 X126.629 Y142.346 I.284 J-3.376 E.04949
G3 X125.389 Y141.237 I4.171 J-5.908 E.02351
G2 X123.82 Y141.921 I1.261 J5.04 E.02425
G2 X129.248 Y146.26 I11.211 J-8.459 E.09906
G2 X129.858 Y145.146 I-7.256 J-4.697 E.01793
G1 X130.322 Y144.909 E.00735
G3 X132.18 Y145.636 I-.747 J4.645 E.02836
G3 X133.406 Y147.406 I-4.22 J4.235 E.03056
G2 X135.002 Y147.494 I1.405 J-11.054 E.02256
G1 X134.966 Y143.517 E.05611
G3 X133.573 Y141.43 I4.769 J-4.693 E.0356
G1 X133.108 Y141.194 E.00736
G2 X132.422 Y141.349 I.012 J1.641 E.01001
G2 X133.272 Y139.721 I-5.143 J-3.722 E.026
G1 X133.573 Y140.292 E.0091
G1 X134.037 Y140.529 E.00735
G2 X135.002 Y140.266 I-.116 J-2.329 E.01422
G1 X135.002 Y138.534 E.02443
M204 S10000
G1 X129.587 Y117.946 F30000
G1 F9000
M204 S4000
G3 X127.871 Y117.859 I-.52 J-6.759 E.02431
G3 X126.607 Y118.237 I-1.492 J-2.689 E.01875
G1 X126.142 Y118 E.00736
G2 X124.749 Y115.914 I-6.163 J2.607 E.0356
G2 X122.892 Y115.187 I-2.604 J3.917 E.02836
G1 X122.427 Y115.424 E.00736
G3 X121.034 Y117.51 I-6.162 J-2.607 E.0356
G1 X120.998 Y117.533 E.0006
G1 X120.998 Y114.259 E.04619
G2 X121.963 Y114.522 I1.081 J-2.066 E.01422
G1 X122.427 Y114.285 E.00736
G3 X123.82 Y112.199 I6.163 J2.607 E.0356
G3 X124.835 Y111.678 I2.915 J4.439 E.01612
G3 X125.932 Y110.171 I6.076 J3.27 E.02638
G2 X124.749 Y108.483 I-5.275 J2.439 E.02924
G2 X122.892 Y107.756 I-2.604 J3.917 E.02836
G1 X122.427 Y107.993 E.00736
G3 X121.034 Y110.079 I-6.162 J-2.607 E.0356
G1 X120.998 Y110.103 E.0006
G1 X120.998 Y106.829 E.04619
G2 X121.963 Y107.091 I1.081 J-2.066 E.01422
G1 X122.427 Y106.854 E.00736
G3 X123.82 Y104.768 I6.163 J2.607 E.0356
G1 X124.239 Y104.498 E.00703
G1 X126.258 Y104.498 E.02849
G2 X127.536 Y106.364 I5.656 J-2.501 E.03209
G2 X129.393 Y107.091 I2.604 J-3.917 E.02836
G1 X129.858 Y106.854 E.00736
G3 X130.452 Y105.765 I7.691 J3.49 E.01752
G3 X130.092 Y104.498 I5.674 J-2.296 E.01862
G1 X129.682 Y104.498 E.00579
; CHANGE_LAYER
; Z_HEIGHT: 1.08
; LAYER_HEIGHT: 0.08
; WIPE_START
G1 F9000
G1 X130.092 Y104.498 E-.07798
G1 X130.452 Y105.765 E-.25028
G1 X130.322 Y106.004 E-.05174
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 12/105
; update layer progress
M73 L12
M991 S0 P11 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z1.6 I-1.799 J-.308 P1  F30000
G1 X124.871 Y137.869 Z1.6
G1 Z1.08
G1 E.4 F1800
; FEATURE: Inner wall
G1 F7200
M204 S4000
G1 X124.885 Y137.843 E.00042
G3 X128.755 Y134.383 I4.072 J.661 E.07921
G3 X132.726 Y136.829 I.208 J4.11 E.06995
G3 X124.833 Y138.368 I-3.77 J1.675 E.20908
G1 X124.867 Y137.929 E.00621
M204 S250
G1 X125.287 Y137.909 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.298 Y137.91 E.00014
G3 X128.782 Y134.8 I3.659 J.594 E.06632
G3 X131.851 Y136.187 I.183 J3.687 E.04592
G3 X125.252 Y138.381 I-2.894 J2.317 E.18736
G1 X125.283 Y137.969 E.00543
; WIPE_START
M204 S4000
G1 X125.298 Y137.91 E-.01166
G1 X125.393 Y137.444 E-.09023
G1 X125.557 Y136.998 E-.09033
G1 X125.777 Y136.577 E-.09033
G1 X126.049 Y136.187 E-.09035
G1 X126.075 Y136.159 E-.0071
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.452 Y124.727 Z1.68 F30000
G1 X124.829 Y113.304 Z1.68
G1 Z1.08
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.885 Y112.843 E.00656
G3 X128.755 Y109.383 I4.072 J.661 E.07921
G3 X132.726 Y111.829 I.208 J4.11 E.06995
G3 X124.833 Y113.368 I-3.77 J1.675 E.20908
G1 X124.833 Y113.364 E.00006
M204 S250
G1 X125.245 Y113.344 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.298 Y112.91 E.00575
G3 X128.782 Y109.8 I3.659 J.594 E.06632
G3 X131.851 Y111.187 I.183 J3.687 E.04592
G3 X125.252 Y113.404 I-2.894 J2.317 E.18707
; WIPE_START
M204 S4000
G1 X125.298 Y112.91 E-.09428
G1 X125.393 Y112.444 E-.09024
G1 X125.557 Y111.998 E-.09033
G1 X125.777 Y111.577 E-.09033
G1 X125.822 Y111.513 E-.01482
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z1.68 F30000
G1 Z1.08
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.536 J-5.174 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.818 Y104.045 E.0044
G2 X135.396 Y108.669 I5.174 J-.543 E.09231
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.075
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X131.016 Y109.511 Z1.68 F30000
G1 Z1.08
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X129.367 Y109.027 I-2.788 J6.453 E.02431
G2 X129.858 Y108.238 I-6.274 J-4.452 E.01311
G1 X130.322 Y107.924 E.00791
G1 X130.786 Y107.923 E.00655
G3 X133.108 Y109.574 I-.479 J3.133 E.04169
G1 X133.573 Y110.325 E.01246
G1 X134.037 Y110.639 E.00791
G2 X135.002 Y110.482 I.235 J-1.601 E.01401
G1 X135.002 Y113.809 E.04694
G3 X134.037 Y112.704 I2.563 J-3.212 E.0208
G1 X133.573 Y111.953 E.01246
G1 X133.045 Y111.639 E.00867
G3 X132.517 Y116.23 I-4.325 J1.829 E.06816
G3 X133.573 Y117.755 I-6.654 J5.731 E.02622
G1 X134.037 Y118.069 E.00791
G2 X135.002 Y117.913 I.235 J-1.601 E.01401
G1 X135.002 Y121.24 E.04694
G3 X134.037 Y120.135 I2.563 J-3.212 E.0208
G1 X133.573 Y119.384 E.01246
G1 X133.108 Y119.07 E.00791
G1 X132.644 Y119.069 E.00655
G2 X130.322 Y120.719 I.479 J3.133 E.04169
G1 X129.858 Y121.471 E.01246
G1 X129.393 Y121.785 E.00791
G1 X128.929 Y121.785 E.00655
G3 X126.607 Y120.135 I.479 J-3.133 E.04169
G1 X126.142 Y119.384 E.01246
G1 X125.678 Y119.07 E.00791
G1 X125.214 Y119.069 E.00655
G2 X122.892 Y120.719 I.479 J3.133 E.04169
G1 X122.427 Y121.471 E.01246
G1 X121.963 Y121.785 E.00791
G3 X120.998 Y121.628 I-.235 J-1.601 E.01401
G1 X120.998 Y124.955 E.04694
G2 X121.963 Y123.85 I-2.563 J-3.212 E.0208
G1 X122.427 Y123.099 E.01246
G1 X122.892 Y122.785 E.00791
G1 X123.356 Y122.784 E.00655
G3 X125.678 Y124.435 I-.479 J3.133 E.04169
G1 X126.142 Y125.186 E.01246
G1 X126.607 Y125.5 E.00791
G1 X127.071 Y125.501 E.00655
G2 X129.393 Y123.85 I-.479 J-3.133 E.04169
G1 X129.858 Y123.099 E.01246
G1 X130.322 Y122.785 E.00791
G1 X130.786 Y122.784 E.00655
G3 X133.108 Y124.435 I-.479 J3.133 E.04169
G1 X133.573 Y125.186 E.01246
G1 X134.037 Y125.5 E.00791
G2 X135.002 Y125.343 I.235 J-1.601 E.01401
G1 X135.002 Y128.67 E.04694
G3 X134.037 Y127.565 I2.563 J-3.212 E.0208
G1 X133.573 Y126.814 E.01246
G1 X133.108 Y126.5 E.00791
G1 X132.644 Y126.499 E.00655
G2 X130.322 Y128.15 I.479 J3.133 E.04169
G1 X129.858 Y128.901 E.01246
G1 X129.393 Y129.215 E.00791
G1 X128.929 Y129.216 E.00655
G3 X126.607 Y127.565 I.479 J-3.133 E.04169
G1 X126.142 Y126.814 E.01246
G1 X125.678 Y126.5 E.00791
G1 X125.214 Y126.499 E.00655
G2 X122.892 Y128.15 I.479 J3.133 E.04169
G1 X122.427 Y128.901 E.01246
G1 X121.963 Y129.215 E.00791
G3 X120.998 Y129.058 I-.235 J-1.601 E.01401
G1 X120.998 Y132.385 E.04694
G2 X121.963 Y131.281 I-2.563 J-3.212 E.0208
G1 X122.427 Y130.529 E.01246
G1 X122.892 Y130.215 E.00791
G1 X123.356 Y130.215 E.00655
G3 X125.678 Y131.865 I-.479 J3.133 E.04169
G1 X126.142 Y132.616 E.01246
G1 X126.607 Y132.93 E.00791
G1 X127.071 Y132.931 E.00655
G2 X129.393 Y131.281 I-.479 J-3.133 E.04169
G1 X129.858 Y130.529 E.01246
G1 X130.322 Y130.215 E.00791
G1 X130.786 Y130.215 E.00655
G3 X133.108 Y131.865 I-.479 J3.133 E.04169
G1 X133.573 Y132.616 E.01246
G1 X134.037 Y132.93 E.00791
G2 X135.002 Y132.774 I.235 J-1.601 E.01401
G1 X135.002 Y136.101 E.04694
G3 X134.037 Y134.996 I2.563 J-3.212 E.0208
G1 X133.573 Y134.245 E.01246
G1 X133.108 Y133.931 E.00791
G1 X132.644 Y133.93 E.00655
G2 X131.159 Y134.579 I.899 J4.082 E.02302
G2 X126.462 Y134.761 I-2.198 J3.951 E.06973
G2 X125.678 Y133.931 I-1.316 J.456 E.0166
G1 X125.214 Y133.93 E.00655
G2 X122.892 Y135.58 I.479 J3.133 E.04169
G1 X122.427 Y136.332 E.01246
G1 X121.963 Y136.646 E.00791
G3 X121.353 Y136.601 I-.234 J-.985 E.00876
G2 X121.988 Y138.67 I33.947 J-9.291 E.03054
G1 X122.427 Y137.96 E.01177
G1 X122.892 Y137.646 E.00791
G1 X123.356 Y137.645 E.00655
G1 X124.285 Y137.938 E.01374
G1 X124.482 Y138.054 E.00323
G3 X124.976 Y136.408 I6.623 J1.093 E.02431
; WIPE_START
G1 X124.636 Y137.22 E-.16712
G1 X124.482 Y138.054 E-.16123
G1 X124.285 Y137.938 E-.04348
G1 X124.244 Y137.925 E-.00816
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X128.846 Y142.991 Z1.68 F30000
G1 Z1.08
G1 E.4 F1800
G1 F9000
M204 S4000
G2 X130.54 Y142.701 I-.308 J-6.9 E.02431
G2 X129.858 Y143.762 I8.42 J6.17 E.01781
G1 X129.393 Y144.076 E.00791
G3 X126.519 Y142.285 I-.02 J-3.17 E.0504
G3 X125.488 Y141.361 I7.167 J-9.038 E.01955
G2 X123.824 Y141.925 I.372 J3.831 E.02501
G2 X129.296 Y146.28 I11.197 J-8.454 E.09971
G2 X129.858 Y145.39 I-7.072 J-5.091 E.01486
G1 X130.322 Y145.076 E.00791
G3 X132.18 Y145.643 I.096 J3.014 E.0279
G3 X133.537 Y147.419 I-4.431 J4.792 E.03169
G2 X135.002 Y147.494 I1.254 J-10.155 E.02072
G1 X134.966 Y143.51 E.05621
G3 X133.573 Y141.675 I4.548 J-4.9 E.03266
G2 X132.336 Y141.457 I-.767 J.736 E.01896
G2 X133.305 Y139.613 I-4.767 J-3.68 E.02954
G2 X134.037 Y140.361 I1.198 J-.441 E.01522
G2 X135.002 Y140.204 I.235 J-1.601 E.01401
G1 X135.002 Y138.473 E.02443
M204 S10000
G1 X129.514 Y117.955 F30000
G1 F9000
M204 S4000
G3 X127.8 Y117.841 I-.414 J-6.698 E.02431
G3 X126.607 Y118.069 I-.957 J-1.768 E.0174
G1 X126.142 Y117.755 E.00791
G2 X124.749 Y115.921 I-5.941 J3.066 E.03266
G2 X122.892 Y115.354 I-1.761 J2.448 E.0279
G1 X122.427 Y115.668 E.00791
G3 X121.034 Y117.503 I-5.941 J-3.066 E.03266
G1 X120.998 Y117.524 E.00059
G1 X120.998 Y114.197 E.04694
G2 X121.963 Y114.354 I.73 J-1.444 E.01401
G1 X122.427 Y114.04 E.00791
G3 X123.82 Y112.206 I5.941 J3.066 E.03266
G3 X124.803 Y111.768 I1.429 J1.886 E.01531
G3 X126.008 Y110.107 I4.216 J1.792 E.0292
G2 X124.749 Y108.49 I-5.384 J2.893 E.02905
G2 X122.892 Y107.924 I-1.761 J2.447 E.0279
G1 X122.427 Y108.238 E.00791
G3 X121.034 Y110.073 I-5.941 J-3.066 E.03266
G1 X120.998 Y110.094 E.00059
G1 X120.998 Y106.767 E.04694
G2 X121.963 Y106.924 I.73 J-1.444 E.01401
G1 X122.427 Y106.61 E.00791
G3 X123.82 Y104.775 I5.941 J3.066 E.03266
G3 X124.292 Y104.498 I.83 J.874 E.00779
G1 X126.142 Y104.523 E.0261
G2 X127.536 Y106.357 I5.941 J-3.066 E.03266
G2 X129.393 Y106.924 I1.761 J-2.447 E.0279
G1 X129.858 Y106.61 E.00791
G3 X130.429 Y105.706 I7.746 J4.27 E.01509
G3 X130.092 Y104.498 I5.626 J-2.221 E.01773
G1 X129.619 Y104.498 E.00668
; CHANGE_LAYER
; Z_HEIGHT: 1.16
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X130.092 Y104.498 E-.09
G1 X130.429 Y105.706 E-.23831
G1 X130.284 Y105.936 E-.05169
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 13/105
; update layer progress
M73 L13
M991 S0 P12 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z1.68 I-1.8 J-.305 P1  F30000
G1 X124.872 Y137.867 Z1.68
G1 Z1.16
G1 E.4 F1800
; FEATURE: Inner wall
G1 F7200
M204 S4000
G1 X124.885 Y137.843 E.00039
G3 X128.743 Y134.384 I4.072 J.661 E.07904
G3 X132.362 Y136.189 I.206 J4.119 E.05964
G1 X132.481 Y136.36 E.00293
G1 X132.726 Y136.829 E.00746
G3 X124.834 Y138.368 I-3.77 J1.675 E.20908
G1 X124.867 Y137.927 E.00624
M204 S250
G1 X125.299 Y137.91 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.77 Y134.801 I3.659 J.594 E.06616
G3 X131.851 Y136.187 I.195 J3.686 E.04608
G3 X125.289 Y137.969 I-2.894 J2.317 E.1928
; WIPE_START
M204 S4000
G1 X125.393 Y137.444 E-.10162
G1 X125.557 Y136.998 E-.09033
G1 X125.777 Y136.577 E-.09033
G1 X126.049 Y136.187 E-.09035
G1 X126.076 Y136.158 E-.00738
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.452 Y124.726 Z1.76 F30000
G1 X124.829 Y113.306 Z1.76
G1 Z1.16
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.885 Y112.843 E.00658
G3 X128.743 Y109.384 I4.072 J.661 E.07904
G3 X132.362 Y111.189 I.206 J4.119 E.05964
G1 X132.481 Y111.36 E.00293
G1 X132.726 Y111.829 E.00746
G3 X124.834 Y113.368 I-3.77 J1.675 E.20908
G1 X124.834 Y113.366 E.00003
M204 S250
G1 X125.245 Y113.346 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.299 Y112.91 E.00577
G3 X128.77 Y109.801 I3.659 J.594 E.06616
G3 X131.851 Y111.187 I.195 J3.686 E.04608
G3 X125.252 Y113.405 I-2.894 J2.317 E.18705
; WIPE_START
M204 S4000
G1 X125.299 Y112.91 E-.09458
G1 X125.393 Y112.444 E-.09023
G1 X125.557 Y111.998 E-.09033
G1 X125.777 Y111.577 E-.09033
G1 X125.821 Y111.514 E-.01453
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z1.76 F30000
G1 Z1.16
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.536 J-5.174 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.818 Y104.045 E.0044
G2 X135.396 Y108.669 I5.174 J-.543 E.09231
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.075
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X131.052 Y109.528 Z1.76 F30000
G1 Z1.16
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X129.406 Y109.029 I-2.919 J6.674 E.02432
G3 X130.322 Y108.066 I2.051 J1.032 E.01903
G1 X130.786 Y108.011 E.0066
G3 X132.644 Y108.884 I-.311 J3.077 E.02951
G1 X133.573 Y110.149 E.02214
G1 X134.037 Y110.497 E.00819
G2 X135.002 Y110.426 I.388 J-1.313 E.01395
G1 X135.002 Y113.804 E.04765
G3 X134.502 Y113.394 I.734 J-1.408 E.00919
G1 X133.573 Y112.129 E.02214
G1 X133.103 Y111.78 E.00826
G3 X132.528 Y116.217 I-4.17 J1.715 E.06604
G1 X133.573 Y117.579 E.02423
G1 X134.037 Y117.928 E.00819
G2 X135.002 Y117.857 I.388 J-1.313 E.01395
G1 X135.002 Y121.234 E.04765
G3 X134.502 Y120.825 I.734 J-1.408 E.00919
G1 X133.573 Y119.56 E.02214
G1 X133.108 Y119.211 E.00819
G1 X132.644 Y119.157 E.0066
G2 X130.786 Y120.03 I.311 J3.077 E.02951
G1 X129.858 Y121.294 E.02214
G1 X129.393 Y121.643 E.00819
G1 X128.929 Y121.697 E.0066
G3 X127.071 Y120.825 I.311 J-3.077 E.02951
G1 X126.142 Y119.56 E.02214
G1 X125.678 Y119.211 E.00819
G1 X125.214 Y119.157 E.0066
G2 X123.356 Y120.03 I.311 J3.077 E.02951
G1 X122.427 Y121.294 E.02214
G1 X121.963 Y121.643 E.00819
G3 X120.998 Y121.572 I-.388 J-1.313 E.01395
G1 X120.998 Y124.949 E.04765
G2 X121.498 Y124.54 I-.735 J-1.408 E.00919
G1 X122.427 Y123.275 E.02214
G1 X122.892 Y122.927 E.00819
G1 X123.356 Y122.872 E.0066
G3 X125.214 Y123.745 I-.311 J3.077 E.02951
G1 X126.142 Y125.01 E.02214
G1 X126.607 Y125.358 E.00819
G1 X127.071 Y125.412 E.0066
G2 X128.929 Y124.54 I-.311 J-3.077 E.02951
G1 X129.858 Y123.275 E.02214
G1 X130.322 Y122.927 E.00819
G1 X130.786 Y122.872 E.0066
G3 X132.644 Y123.745 I-.311 J3.077 E.02951
G1 X133.573 Y125.01 E.02214
G1 X134.037 Y125.358 E.00819
G2 X135.002 Y125.287 I.388 J-1.313 E.01395
G1 X135.002 Y128.665 E.04765
G3 X134.502 Y128.255 I.734 J-1.408 E.00919
G1 X133.573 Y126.99 E.02214
G1 X133.108 Y126.642 E.00819
G1 X132.644 Y126.588 E.0066
G2 X130.786 Y127.46 I.311 J3.077 E.02951
G1 X129.858 Y128.725 E.02214
G1 X129.393 Y129.073 E.00819
G1 X128.929 Y129.128 E.0066
G3 X127.071 Y128.255 I.311 J-3.077 E.02951
G1 X126.142 Y126.99 E.02214
G1 X125.678 Y126.642 E.00819
G1 X125.214 Y126.588 E.0066
G2 X123.356 Y127.46 I.311 J3.077 E.02951
G1 X122.427 Y128.725 E.02214
M73 P49 R14
G1 X121.963 Y129.073 E.00819
G3 X120.998 Y129.002 I-.388 J-1.313 E.01395
G1 X120.998 Y132.38 E.04765
G2 X121.498 Y131.971 I-.735 J-1.408 E.00919
G1 X122.427 Y130.706 E.02214
G1 X122.892 Y130.357 E.00819
G1 X123.356 Y130.303 E.0066
G3 X125.214 Y131.175 I-.311 J3.077 E.02951
G1 X126.142 Y132.44 E.02214
G1 X126.607 Y132.789 E.00819
G1 X127.071 Y132.843 E.0066
G2 X128.929 Y131.971 I-.311 J-3.077 E.02951
G1 X129.858 Y130.706 E.02214
G1 X130.322 Y130.357 E.00819
G1 X130.786 Y130.303 E.0066
G3 X132.644 Y131.175 I-.311 J3.077 E.02951
G1 X133.573 Y132.44 E.02214
G1 X134.037 Y132.789 E.00819
G2 X135.002 Y132.718 I.388 J-1.313 E.01395
G1 X135.002 Y136.095 E.04765
G3 X134.502 Y135.686 I.734 J-1.408 E.00919
G1 X133.573 Y134.421 E.02214
G1 X133.108 Y134.072 E.00819
G1 X132.644 Y134.018 E.0066
G2 X131.158 Y134.579 I.311 J3.076 E.02266
G2 X126.415 Y134.792 I-2.198 J3.955 E.07051
G2 X125.678 Y134.072 I-1.558 J.858 E.01474
G1 X125.214 Y134.018 E.0066
G2 X123.356 Y134.891 I.311 J3.077 E.02951
G1 X122.427 Y136.155 E.02214
G1 X121.963 Y136.504 E.00819
G3 X121.334 Y136.517 I-.332 J-.826 E.00906
G2 X122.006 Y138.71 I28.302 J-7.466 E.03236
G3 X122.892 Y137.788 I1.967 J1.003 E.0183
G1 X123.356 Y137.733 E.0066
G1 X124.285 Y137.966 E.01351
G1 X124.48 Y138.071 E.00313
G3 X124.969 Y136.423 I6.622 J1.067 E.02431
; WIPE_START
G1 X124.636 Y137.22 E-.16392
G1 X124.48 Y138.071 E-.16443
G1 X124.285 Y137.966 E-.04215
G1 X124.236 Y137.954 E-.0095
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X133.396 Y137.817 Z1.76 F30000
G1 Z1.16
G1 E.4 F1800
G1 F9000
M204 S4000
G3 X133.338 Y139.501 I-4.959 J.671 E.0239
G2 X135.002 Y140.148 I1.128 J-.437 E.02834
G1 X135.002 Y143.526 E.04765
G3 X134.502 Y143.116 I.734 J-1.408 E.00919
G1 X133.573 Y141.851 E.02214
G2 X132.262 Y141.544 I-.877 J.793 E.0202
G3 X130.493 Y142.72 I-4.164 J-4.345 E.03012
G1 X129.858 Y143.586 E.01515
G1 X129.393 Y143.934 E.00819
G3 X127.071 Y143.116 I-.36 J-2.682 E.03606
G1 X126.397 Y142.198 E.01607
G3 X125.593 Y141.493 I3.318 J-4.594 E.0151
G2 X123.826 Y141.928 I-.29 J2.631 E.02621
G2 X129.324 Y146.293 I11.191 J-8.452 E.10011
G1 X129.858 Y145.567 E.01271
G1 X130.322 Y145.218 E.00819
G3 X132.644 Y146.036 I.36 J2.682 E.03606
G1 X133.573 Y147.301 E.02214
G1 X133.757 Y147.44 E.00325
G2 X135.002 Y147.494 I.999 J-8.632 E.01759
G1 X135.002 Y147.009 E.00684
M204 S10000
G1 X129.432 Y117.966 F30000
G1 F9000
M204 S4000
G3 X127.719 Y117.82 I-.276 J-6.868 E.02431
G3 X126.607 Y117.928 I-.699 J-1.419 E.01612
G1 X126.142 Y117.579 E.00819
G1 X125.214 Y116.314 E.02214
G2 X122.892 Y115.496 I-1.962 J1.864 E.03606
G1 X122.427 Y115.845 E.00819
G1 X121.498 Y117.11 E.02214
G3 X120.998 Y117.519 I-1.235 J-.999 E.00919
G1 X120.998 Y114.141 E.04765
G2 X122.427 Y113.864 I.523 J-1.124 E.02195
G1 X123.356 Y112.599 E.02214
G3 X124.778 Y111.836 I1.915 J1.862 E.02313
G3 X126.072 Y110.053 I4.197 J1.686 E.0314
G1 X125.214 Y108.884 E.02046
G2 X122.892 Y108.066 I-1.962 J1.864 E.03606
G1 X122.427 Y108.414 E.00819
G1 X121.498 Y109.679 E.02214
G3 X120.998 Y110.088 I-1.235 J-.999 E.00919
G1 X120.998 Y106.711 E.04765
G2 X122.427 Y106.433 I.523 J-1.124 E.02195
G1 X123.356 Y105.169 E.02214
G3 X124.407 Y104.498 I2.003 J1.98 E.01773
G1 X125.875 Y104.498 E.02071
G1 X126.142 Y104.699 E.00472
G1 X127.071 Y105.964 E.02214
G2 X129.393 Y106.782 I1.962 J-1.864 E.03606
G1 X129.858 Y106.433 E.00819
G1 X130.417 Y105.672 E.01332
G3 X130.092 Y104.498 I5.62 J-2.184 E.01722
G1 X129.582 Y104.498 E.00719
; CHANGE_LAYER
; Z_HEIGHT: 1.24
; LAYER_HEIGHT: 0.08
; WIPE_START
G1 F9000
G1 X130.092 Y104.498 E-.09686
G1 X130.417 Y105.672 E-.23148
G1 X130.256 Y105.891 E-.05166
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 14/105
; update layer progress
M73 L14
M991 S0 P13 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z1.76 I-1.8 J-.303 P1  F30000
G1 X124.88 Y137.817 Z1.76
G1 Z1.24
G1 E.4 F1800
; FEATURE: Inner wall
G1 F7200
M204 S4000
G1 X125.003 Y137.328 E.00711
G3 X128.731 Y134.385 I3.954 J1.175 E.07141
G3 X132.726 Y136.829 I.232 J4.109 E.07028
G3 X124.88 Y137.876 I-3.769 J1.675 E.21606
M204 S250
G1 X125.299 Y137.91 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.758 Y134.802 I3.659 J.594 E.066
G3 X131.851 Y136.187 I.207 J3.685 E.04623
G3 X125.29 Y137.969 I-2.894 J2.317 E.1928
; WIPE_START
M204 S4000
G1 X125.393 Y137.444 E-.10162
G1 X125.557 Y136.998 E-.09033
G1 X125.777 Y136.577 E-.09033
G1 X126.049 Y136.187 E-.09035
G1 X126.076 Y136.158 E-.00738
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.452 Y124.726 Z1.84 F30000
M73 P49 R13
G1 X124.829 Y113.308 Z1.84
G1 Z1.24
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.885 Y112.843 E.00661
G3 X128.731 Y109.385 I4.072 J.661 E.07886
G3 X132.726 Y111.829 I.232 J4.109 E.07028
G3 X124.834 Y113.368 I-3.769 J1.675 E.20908
G1 X124.834 Y113.367 E.00001
M204 S250
G1 X125.245 Y113.348 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.299 Y112.91 E.0058
G3 X128.758 Y109.802 I3.659 J.594 E.066
G3 X131.851 Y111.187 I.207 J3.685 E.04623
G3 X125.252 Y113.407 I-2.894 J2.317 E.18703
; WIPE_START
M204 S4000
G1 X125.299 Y112.91 E-.09488
G1 X125.393 Y112.444 E-.09023
G1 X125.557 Y111.998 E-.09033
G1 X125.777 Y111.577 E-.09033
G1 X125.82 Y111.515 E-.01424
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z1.84 F30000
G1 Z1.24
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.347 J-14.394 E.3238
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.536 J-5.174 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.87 J-14.688 E.28062
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.818 Y104.045 E.0044
G2 X135.396 Y108.669 I5.174 J-.543 E.09231
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.075
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X131.113 Y109.557 Z1.84 F30000
G1 Z1.24
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X129.474 Y109.034 I-3.239 J7.315 E.02432
G3 X130.322 Y108.189 I2.273 J1.435 E.01703
G3 X132.644 Y108.851 I.553 J2.464 E.03552
G1 X133.573 Y110.007 E.02091
G2 X135.002 Y110.417 I1.034 J-.909 E.02216
G1 X135.002 Y113.802 E.04776
G3 X134.502 Y113.427 I.655 J-1.394 E.00889
G1 X133.573 Y112.271 E.02091
G1 X133.165 Y111.949 E.00734
G3 X132.54 Y116.202 I-4.222 J1.552 E.06323
G1 X133.573 Y117.437 E.02272
G2 X135.002 Y117.847 I1.034 J-.909 E.02216
G1 X135.002 Y121.232 E.04776
G3 X134.502 Y120.857 I.655 J-1.394 E.00889
G1 X133.573 Y119.702 E.02091
G2 X132.18 Y119.282 I-1.055 J.977 E.02153
G2 X130.786 Y119.997 I.672 J3.022 E.02234
G1 X129.858 Y121.152 E.02091
G3 X128.464 Y121.573 I-1.055 J-.977 E.02153
G3 X127.071 Y120.857 I.672 J-3.022 E.02234
G1 X126.142 Y119.702 E.02091
G2 X124.749 Y119.282 I-1.055 J.977 E.02153
G2 X123.356 Y119.997 I.672 J3.022 E.02234
G1 X122.427 Y121.152 E.02091
G3 X120.998 Y121.562 I-1.034 J-.909 E.02216
G1 X120.998 Y124.948 E.04776
G2 X121.498 Y124.572 I-.654 J-1.394 E.00889
G1 X122.427 Y123.417 E.02091
G3 X123.82 Y122.997 I1.055 J.977 E.02153
G3 X125.214 Y123.712 I-.672 J3.022 E.02234
G1 X126.142 Y124.868 E.02091
G2 X127.536 Y125.288 I1.055 J-.977 E.02153
G2 X128.929 Y124.572 I-.672 J-3.022 E.02234
G1 X129.858 Y123.417 E.02091
G3 X131.251 Y122.997 I1.055 J.977 E.02153
G3 X132.644 Y123.712 I-.672 J3.022 E.02234
G1 X133.573 Y124.868 E.02091
G2 X135.002 Y125.278 I1.034 J-.909 E.02216
G1 X135.002 Y128.663 E.04776
G3 X134.502 Y128.288 I.655 J-1.394 E.00889
G1 X133.573 Y127.132 E.02091
G2 X132.18 Y126.712 I-1.055 J.977 E.02153
G2 X130.786 Y127.428 I.672 J3.022 E.02234
G1 X129.858 Y128.583 E.02091
G3 X128.464 Y129.003 I-1.055 J-.977 E.02153
G3 X127.071 Y128.288 I.672 J-3.022 E.02234
G1 X126.142 Y127.132 E.02091
G2 X124.749 Y126.712 I-1.055 J.977 E.02153
G2 X123.356 Y127.428 I.672 J3.022 E.02234
G1 X122.427 Y128.583 E.02091
G3 X120.998 Y128.993 I-1.034 J-.909 E.02216
G1 X120.998 Y132.378 E.04776
G2 X121.498 Y132.003 I-.654 J-1.394 E.00889
G1 X122.427 Y130.848 E.02091
G3 X123.82 Y130.427 I1.055 J.977 E.02153
G3 X125.214 Y131.143 I-.672 J3.022 E.02234
G1 X126.142 Y132.298 E.02091
G2 X127.536 Y132.718 I1.055 J-.977 E.02153
G2 X128.929 Y132.003 I-.672 J-3.022 E.02234
G1 X129.858 Y130.848 E.02091
G3 X131.251 Y130.427 I1.055 J.977 E.02153
G3 X132.644 Y131.143 I-.672 J3.022 E.02234
G1 X133.573 Y132.298 E.02091
G2 X135.002 Y132.708 I1.034 J-.909 E.02216
G1 X135.002 Y136.093 E.04776
G3 X134.502 Y135.718 I.655 J-1.394 E.00889
G1 X133.573 Y134.563 E.02091
G2 X132.18 Y134.143 I-1.055 J.977 E.02153
G2 X131.153 Y134.576 I.678 J3.04 E.01581
G2 X126.357 Y134.83 I-2.195 J3.963 E.07141
G2 X124.285 Y134.275 I-1.333 J.83 E.03332
G2 X123.356 Y134.858 I.942 J2.531 E.01558
G1 X122.427 Y136.013 E.02091
G3 X121.322 Y136.46 I-1.003 J-.891 E.01743
G2 X122.032 Y138.77 I24.687 J-6.325 E.0341
G3 X122.892 Y137.911 I2.31 J1.453 E.01729
G3 X124.479 Y138.084 I.585 J1.99 E.02312
G3 X124.962 Y136.436 I6.629 J1.048 E.02431
; WIPE_START
G1 X124.636 Y137.22 E-.16134
G1 X124.479 Y138.084 E-.16702
G1 X124.222 Y137.996 E-.05165
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X133.38 Y137.727 Z1.84 F30000
G1 Z1.24
G1 E.4 F1800
G1 F9000
M204 S4000
G3 X133.346 Y139.447 I-7.911 J.705 E.02432
G2 X135.002 Y140.139 I1.279 J-.734 E.02721
G1 X135.002 Y143.524 E.04776
G3 X134.502 Y143.149 I.655 J-1.394 E.00889
G1 X133.573 Y141.993 E.02091
G2 X132.238 Y141.568 I-1.038 J.949 E.02069
G3 X130.414 Y142.752 I-4.115 J-4.339 E.03086
G3 X129.393 Y143.811 I-2.828 J-1.704 E.02092
G3 X127.071 Y143.149 I-.553 J-2.464 E.03552
G1 X126.172 Y142.03 E.02025
G3 X125.678 Y141.626 I24.198 J-30.099 E.009
G2 X123.826 Y141.928 I-.564 J2.371 E.02717
G2 X129.372 Y146.313 I11.186 J-8.447 E.10083
G3 X130.322 Y145.341 I2.603 J1.595 E.01934
G3 X132.644 Y146.004 I.553 J2.464 E.03552
G1 X133.573 Y147.159 E.02091
G1 X133.951 Y147.458 E.00679
G2 X135.002 Y147.494 I.775 J-7.295 E.01486
G1 X135.002 Y146.815 E.00958
M204 S10000
G1 X129.404 Y117.969 F30000
G1 F9000
M204 S4000
G3 X127.692 Y117.813 I-.223 J-6.99 E.02431
G3 X126.142 Y117.437 I-.482 J-1.395 E.02377
G1 X125.214 Y116.282 E.02091
G2 X122.892 Y115.619 I-1.77 J1.801 E.03552
G1 X122.427 Y115.987 E.00835
G1 X121.498 Y117.142 E.02091
G3 X120.998 Y117.517 I-1.155 J-1.018 E.00889
G1 X120.998 Y114.132 E.04776
G2 X122.427 Y113.722 I.395 J-1.319 E.02216
G1 X123.356 Y112.567 E.02091
G3 X124.773 Y111.849 I1.889 J1.972 E.02273
G3 X126.136 Y109.998 I4.216 J1.678 E.03278
G1 X125.214 Y108.851 E.02076
G2 X122.892 Y108.189 I-1.77 J1.801 E.03552
G1 X122.427 Y108.556 E.00835
G1 X121.498 Y109.711 E.02091
G3 X120.998 Y110.087 I-1.155 J-1.019 E.00889
G1 X120.998 Y106.701 E.04776
G2 X122.427 Y106.291 I.395 J-1.319 E.02216
G1 X123.356 Y105.136 E.02091
G3 X124.478 Y104.498 I1.999 J2.209 E.01836
G1 X125.709 Y104.498 E.01736
G1 X126.142 Y104.841 E.0078
G1 X127.071 Y105.996 E.02091
G2 X129.393 Y106.659 I1.77 J-1.801 E.03552
G2 X130.397 Y105.621 I-1.77 J-2.716 E.02054
G3 X130.092 Y104.498 I5.64 J-2.132 E.01644
G1 X129.527 Y104.498 E.00797
; CHANGE_LAYER
; Z_HEIGHT: 1.32
; LAYER_HEIGHT: 0.08
; WIPE_START
G1 F9000
G1 X130.092 Y104.498 E-.10733
G1 X130.397 Y105.621 E-.22106
G1 X130.227 Y105.833 E-.05161
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 15/105
; update layer progress
M73 L15
M991 S0 P14 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z1.84 I-1.8 J-.301 P1  F30000
G1 X124.879 Y137.819 Z1.84
G1 Z1.32
G1 E.4 F1800
; FEATURE: Inner wall
G1 F7200
M204 S4000
G1 X125.003 Y137.328 E.00713
G3 X128.719 Y134.386 I3.954 J1.175 E.07124
G3 X132.726 Y136.829 I.244 J4.108 E.07045
G3 X124.88 Y137.877 I-3.769 J1.675 E.21603
M204 S250
G1 X125.298 Y137.91 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.746 Y134.803 I3.659 J.594 E.06585
G3 X132.123 Y136.577 I.199 J3.723 E.05258
G3 X125.289 Y137.969 I-3.167 J1.927 E.18655
; WIPE_START
M204 S4000
G1 X125.393 Y137.444 E-.10162
G1 X125.557 Y136.998 E-.09033
G1 X125.777 Y136.577 E-.09033
G1 X126.049 Y136.187 E-.09035
G1 X126.076 Y136.158 E-.00737
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.452 Y124.726 Z1.92 F30000
G1 X124.829 Y113.309 Z1.92
G1 Z1.32
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.885 Y112.843 E.00663
G3 X128.719 Y109.386 I4.072 J.661 E.07869
G3 X132.726 Y111.829 I.244 J4.108 E.07045
G3 X124.834 Y113.369 I-3.769 J1.675 E.20906
M204 S250
G1 X125.245 Y113.35 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.299 Y112.91 E.00582
G3 X128.746 Y109.803 I3.658 J.593 E.06584
G3 X132.123 Y111.577 I.199 J3.723 E.05258
G3 X125.252 Y113.409 I-3.166 J1.926 E.18072
; WIPE_START
M204 S4000
G1 X125.299 Y112.91 E-.09521
G1 X125.393 Y112.444 E-.09023
G1 X125.557 Y111.998 E-.09033
G1 X125.777 Y111.577 E-.09033
G1 X125.819 Y111.517 E-.0139
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z1.92 F30000
G1 Z1.32
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.536 J-5.174 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.505 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.818 Y104.045 E.0044
G2 X135.396 Y108.669 I5.174 J-.543 E.09231
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X131.174 Y109.589 Z1.92 F30000
G1 Z1.32
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X129.542 Y109.04 I-3.532 J7.8 E.02433
G3 X130.322 Y108.299 I2.547 J1.898 E.01526
G3 X132.644 Y108.818 I.707 J2.29 E.03513
G1 X133.573 Y109.885 E.01996
G2 X135.002 Y110.373 I1.095 J-.87 E.0225
G1 X135.002 Y113.803 E.04839
G3 X134.502 Y113.46 I.575 J-1.375 E.00862
G1 X133.573 Y112.393 E.01996
G1 X133.223 Y112.107 E.00637
G3 X132.553 Y116.185 I-4.297 J1.388 E.06055
G1 X133.573 Y117.316 E.02148
G2 X135.002 Y117.804 I1.095 J-.87 E.0225
G1 X135.002 Y121.233 E.04839
G3 X134.502 Y120.89 I.575 J-1.375 E.00862
G1 X133.573 Y119.823 E.01996
G2 X132.18 Y119.327 I-1.157 J1.046 E.02174
G2 X130.786 Y119.964 I.5 J2.937 E.02186
G1 X129.858 Y121.031 E.01996
G3 X128.464 Y121.527 I-1.157 J-1.046 E.02174
G3 X127.071 Y120.89 I.5 J-2.937 E.02186
G1 X126.142 Y119.823 E.01996
G2 X124.749 Y119.327 I-1.157 J1.046 E.02174
G2 X123.356 Y119.964 I.5 J2.937 E.02186
G1 X122.427 Y121.031 E.01996
G3 X120.998 Y121.519 I-1.095 J-.87 E.02251
G1 X120.998 Y124.949 E.04839
G2 X121.498 Y124.606 I-.575 J-1.376 E.00862
G1 X122.427 Y123.538 E.01996
G3 X123.82 Y123.042 I1.157 J1.046 E.02174
G3 X125.214 Y123.679 I-.5 J2.937 E.02186
G1 X126.142 Y124.746 E.01996
G2 X127.536 Y125.242 I1.157 J-1.046 E.02174
G2 X128.929 Y124.606 I-.5 J-2.937 E.02186
G1 X129.858 Y123.538 E.01996
G3 X131.251 Y123.042 I1.157 J1.046 E.02174
G3 X132.644 Y123.679 I-.5 J2.937 E.02186
G1 X133.573 Y124.746 E.01996
G2 X135.002 Y125.234 I1.095 J-.87 E.0225
G1 X135.002 Y128.664 E.04839
G3 X134.502 Y128.321 I.575 J-1.375 E.00862
G1 X133.573 Y127.254 E.01996
G2 X132.18 Y126.758 I-1.157 J1.046 E.02174
G2 X130.786 Y127.394 I.5 J2.937 E.02186
M73 P50 R13
G1 X129.858 Y128.462 E.01996
G3 X128.464 Y128.958 I-1.157 J-1.046 E.02174
G3 X127.071 Y128.321 I.5 J-2.937 E.02186
G1 X126.142 Y127.254 E.01996
G2 X124.749 Y126.758 I-1.157 J1.046 E.02174
G2 X123.356 Y127.394 I.5 J2.937 E.02186
G1 X122.427 Y128.462 E.01996
G3 X120.998 Y128.949 I-1.095 J-.87 E.02251
G1 X120.998 Y132.379 E.04839
G2 X121.498 Y132.036 I-.575 J-1.376 E.00862
G1 X122.427 Y130.969 E.01996
G3 X123.82 Y130.473 I1.157 J1.046 E.02174
G3 X125.214 Y131.11 I-.5 J2.937 E.02186
G1 X126.142 Y132.177 E.01996
G2 X127.536 Y132.673 I1.157 J-1.046 E.02174
G2 X128.929 Y132.036 I-.5 J-2.937 E.02186
G1 X129.858 Y130.969 E.01996
G3 X131.251 Y130.473 I1.157 J1.046 E.02174
G3 X132.644 Y131.11 I-.5 J2.937 E.02186
G1 X133.573 Y132.177 E.01996
G2 X135.002 Y132.665 I1.095 J-.87 E.0225
G1 X135.002 Y136.094 E.04839
G3 X134.502 Y135.751 I.575 J-1.375 E.00862
G1 X133.573 Y134.684 E.01996
G2 X132.18 Y134.188 I-1.157 J1.046 E.02174
G2 X131.145 Y134.572 I.495 J2.919 E.01567
G2 X126.301 Y134.866 I-2.19 J3.974 E.07224
G2 X124.285 Y134.296 I-1.36 J.959 E.03197
G2 X123.356 Y134.825 I.808 J2.499 E.01518
G1 X122.427 Y135.892 E.01996
G3 X121.307 Y136.396 I-1.113 J-.977 E.01786
G2 X122.056 Y138.826 I22.543 J-5.615 E.03589
G3 X122.892 Y138.021 I2.761 J2.028 E.01645
G3 X124.478 Y138.095 I.709 J1.834 E.02306
G3 X124.957 Y136.445 I6.639 J1.034 E.02431
; WIPE_START
G1 X124.636 Y137.22 E-.15933
G1 X124.478 Y138.095 E-.16903
G1 X124.217 Y138.019 E-.05164
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X133.361 Y137.643 Z1.92 F30000
G1 Z1.32
G1 E.4 F1800
G1 F9000
M204 S4000
G3 X133.36 Y139.363 I-7.082 J.855 E.02431
G2 X135.002 Y140.095 I1.369 J-.862 E.0269
G1 X135.002 Y143.525 E.04839
G3 X134.502 Y143.182 I.575 J-1.375 E.00862
G1 X133.573 Y142.115 E.01996
G2 X132.185 Y141.618 I-1.156 J1.043 E.02165
G3 X130.368 Y142.771 I-3.295 J-3.187 E.03064
G3 X129.393 Y143.701 I-10.173 J-9.682 E.01902
G3 X127.071 Y143.182 I-.707 J-2.29 E.03513
G1 X126.142 Y142.115 E.01996
G1 X125.678 Y141.736 E.00846
G2 X123.825 Y141.926 I-.711 J2.194 E.02706
G2 X129.419 Y146.334 I11.186 J-8.443 E.10159
G3 X130.322 Y145.451 I3.019 J2.185 E.0179
G3 X132.644 Y145.971 I.707 J2.29 E.03513
G1 X133.573 Y147.038 E.01996
G1 X134.037 Y147.417 E.00846
G2 X135.002 Y147.494 I.631 J-1.833 E.0138
G1 X135.002 Y146.515 E.01381
M204 S10000
G1 X129.327 Y117.979 F30000
G1 F9000
M204 S4000
G3 X127.536 Y117.812 I-.304 J-6.411 E.02546
G3 X126.142 Y117.316 I-.236 J-1.542 E.02174
G1 X125.214 Y116.249 E.01996
G2 X122.892 Y115.729 I-1.615 J1.77 E.03513
G1 X122.427 Y116.108 E.00846
G1 X121.498 Y117.175 E.01996
G3 X120.998 Y117.518 I-1.076 J-1.033 E.00862
G1 X120.998 Y114.088 E.04839
G2 X122.427 Y113.601 I.335 J-1.357 E.02251
G1 X123.356 Y112.533 E.01996
G3 X124.755 Y111.896 I1.75 J1.989 E.02201
G3 X126.207 Y109.938 I4.258 J1.638 E.03482
G1 X125.214 Y108.818 E.02112
G2 X122.892 Y108.299 I-1.615 J1.77 E.03513
G1 X122.427 Y108.677 E.00846
G1 X121.498 Y109.745 E.01996
G3 X120.998 Y110.088 I-1.076 J-1.033 E.00862
G1 X120.998 Y106.658 E.04839
G2 X122.427 Y106.17 I.335 J-1.357 E.02251
G1 X123.356 Y105.103 E.01996
G3 X125.678 Y104.583 I1.618 J1.782 E.03511
G1 X126.142 Y104.962 E.00846
G1 X127.071 Y106.029 E.01996
G2 X129.393 Y106.549 I1.615 J-1.77 E.03513
G2 X130.378 Y105.572 I-2.349 J-3.353 E.01967
G3 X130.092 Y104.498 I5.718 J-2.096 E.0157
G1 X129.475 Y104.498 E.00871
; CHANGE_LAYER
; Z_HEIGHT: 1.4
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X130.092 Y104.498 E-.11726
G1 X130.378 Y105.572 E-.21119
G1 X130.2 Y105.777 E-.05155
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 16/105
; update layer progress
M73 L16
M991 S0 P15 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z1.92 I-1.801 J-.299 P1  F30000
G1 X124.879 Y137.82 Z1.92
G1 Z1.4
G1 E.4 F1800
; FEATURE: Inner wall
G1 F7200
M204 S4000
G1 X125.003 Y137.328 E.00715
G3 X128.707 Y134.386 I3.954 J1.175 E.07107
G3 X132.726 Y136.829 I.236 J4.139 E.07054
G3 X124.879 Y137.879 I-3.769 J1.675 E.21601
M204 S250
G1 X125.29 Y137.908 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.734 Y134.803 I3.658 J.595 E.06577
G3 X131.999 Y136.399 I.216 J3.697 E.04987
G3 X125.281 Y137.968 I-3.051 J2.105 E.18935
; WIPE_START
M204 S4000
G1 X125.393 Y137.444 E-.10168
G1 X125.557 Y136.998 E-.09033
G1 X125.777 Y136.577 E-.09033
G1 X126.049 Y136.187 E-.09035
G1 X126.075 Y136.158 E-.00731
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.452 Y124.726 Z2 F30000
G1 X124.829 Y113.311 Z2
G1 Z1.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.885 Y112.843 E.00666
G3 X128.707 Y109.386 I4.072 J.661 E.07852
G3 X132.726 Y111.829 I.236 J4.139 E.07054
G3 X124.834 Y113.371 I-3.769 J1.675 E.20904
M204 S250
G1 X125.245 Y113.351 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.29 Y112.908 E.00585
G3 X128.734 Y109.803 I3.658 J.595 E.06577
G3 X131.999 Y111.399 I.216 J3.697 E.04987
G3 X125.243 Y113.411 I-3.051 J2.105 E.1835
; WIPE_START
M204 S4000
G1 X125.29 Y112.908 E-.09598
G1 X125.393 Y112.444 E-.09031
G1 X125.557 Y111.998 E-.09033
G1 X125.777 Y111.577 E-.09033
G1 X125.817 Y111.52 E-.01305
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z2 F30000
G1 Z1.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.17 E.09837
M204 S250
G1 X135.456 Y108.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.536 J-5.174 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.818 Y104.045 E.0044
G2 X135.396 Y108.669 I5.173 J-.543 E.09231
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X131.23 Y109.625 Z2 F30000
G1 Z1.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X129.607 Y109.053 I-3.325 J6.837 E.02432
G3 X130.786 Y108.237 I1.944 J1.549 E.02052
G3 X132.644 Y108.783 I.274 J2.499 E.02804
G2 X134.037 Y110.165 I6.226 J-4.885 E.02775
G2 X135.002 Y110.333 I.834 J-1.933 E.01394
G1 X135.002 Y113.807 E.04901
G3 X134.502 Y113.495 I.496 J-1.351 E.00838
G2 X133.271 Y112.248 I-5.602 J4.302 E.02477
G3 X132.569 Y116.165 I-4.66 J1.186 E.05788
G1 X132.644 Y116.214 E.00127
G2 X134.037 Y117.596 I6.226 J-4.885 E.02775
G2 X135.002 Y117.764 I.834 J-1.933 E.01394
G1 X135.002 Y121.237 E.04901
G3 X134.502 Y120.925 I.496 J-1.351 E.00838
G2 X133.108 Y119.543 I-6.226 J4.885 E.02775
G2 X130.786 Y119.929 I-.834 J2.159 E.03484
G3 X129.393 Y121.311 I-6.226 J-4.885 E.02775
G3 X127.071 Y120.925 I-.834 J-2.159 E.03484
G2 X125.678 Y119.543 I-6.226 J4.885 E.02775
G2 X123.356 Y119.929 I-.834 J2.159 E.03484
G3 X121.963 Y121.311 I-6.226 J-4.885 E.02775
G3 X120.998 Y121.479 I-.834 J-1.932 E.01394
G1 X120.998 Y124.953 E.04901
G2 X121.498 Y124.64 I-.497 J-1.352 E.00838
G3 X122.892 Y123.259 I6.226 J4.885 E.02775
G3 X125.214 Y123.644 I.834 J2.159 E.03484
G2 X126.607 Y125.026 I6.226 J-4.885 E.02775
G2 X128.929 Y124.64 I.834 J-2.159 E.03484
G3 X130.322 Y123.259 I6.226 J4.885 E.02775
G3 X132.644 Y123.644 I.834 J2.159 E.03484
G2 X134.037 Y125.026 I6.226 J-4.885 E.02775
G2 X135.002 Y125.194 I.834 J-1.933 E.01394
G1 X135.002 Y128.668 E.04901
G3 X134.502 Y128.356 I.496 J-1.351 E.00838
G2 X133.108 Y126.974 I-6.227 J4.885 E.02775
G2 X130.786 Y127.36 I-.834 J2.159 E.03484
G3 X129.393 Y128.741 I-6.226 J-4.885 E.02775
G3 X127.071 Y128.356 I-.834 J-2.159 E.03484
G2 X125.678 Y126.974 I-6.227 J4.885 E.02775
G2 X123.356 Y127.36 I-.834 J2.159 E.03484
G3 X121.963 Y128.741 I-6.226 J-4.885 E.02775
G3 X120.998 Y128.909 I-.834 J-1.933 E.01394
G1 X120.998 Y132.383 E.04901
G2 X121.498 Y132.071 I-.497 J-1.352 E.00838
G3 X122.892 Y130.689 I6.227 J4.885 E.02775
G3 X125.214 Y131.075 I.834 J2.159 E.03484
G2 X126.607 Y132.457 I6.226 J-4.885 E.02775
G2 X128.929 Y132.071 I.834 J-2.159 E.03484
G3 X130.322 Y130.689 I6.227 J4.886 E.02775
G3 X132.644 Y131.075 I.834 J2.159 E.03484
G2 X134.037 Y132.457 I6.226 J-4.885 E.02775
G2 X135.002 Y132.625 I.834 J-1.933 E.01394
G1 X135.002 Y136.098 E.04901
G3 X134.502 Y135.786 I.496 J-1.351 E.00838
G2 X133.108 Y134.404 I-6.227 J4.885 E.02775
G2 X131.134 Y134.567 I-.824 J2.067 E.02897
G2 X126.247 Y134.904 I-2.181 J3.97 E.07301
G2 X123.82 Y134.492 I-1.459 J1.242 E.03771
G1 X123.356 Y134.79 E.00779
G3 X121.963 Y136.172 I-6.226 J-4.885 E.02775
G3 X121.295 Y136.339 I-.6 J-.983 E.00987
G2 X122.079 Y138.88 I21.217 J-5.16 E.03754
G3 X123.356 Y137.959 I2.113 J1.585 E.02255
G3 X124.477 Y138.103 I.247 J2.518 E.01608
G3 X124.954 Y136.452 I6.649 J1.025 E.02431
; WIPE_START
G1 X124.636 Y137.22 E-.15786
G1 X124.477 Y138.103 E-.17049
G1 X124.213 Y138.039 E-.05164
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X133.344 Y137.567 Z2 F30000
G1 Z1.4
G1 E.4 F1800
G1 F9000
M204 S4000
G3 X133.372 Y139.285 I-6.723 J.972 E.02431
G2 X135.002 Y140.055 I1.47 J-1.002 E.02666
G1 X135.002 Y143.529 E.04901
G3 X134.502 Y143.217 I.496 J-1.351 E.00838
G1 X133.573 Y142.222 E.0192
G2 X132.18 Y141.66 I-1.268 J1.136 E.02195
G3 X130.242 Y142.804 I-4.247 J-4.984 E.03191
G3 X129.393 Y143.602 I-3.619 J-2.996 E.01648
G3 X127.071 Y143.217 I-.834 J-2.159 E.03484
G1 X126.142 Y142.222 E.0192
G2 X123.821 Y141.922 I-1.353 J1.339 E.03556
G2 X129.468 Y146.355 I11.19 J-8.44 E.10242
G3 X130.322 Y145.55 I3.647 J3.016 E.0166
G3 X132.644 Y145.936 I.834 J2.159 E.03484
G1 X133.573 Y146.93 E.0192
G2 X135.002 Y147.486 I1.197 J-.962 E.02265
G1 X135.002 Y145.754 E.02443
M204 S10000
G1 X129.238 Y117.991 F30000
G1 F9000
M204 S4000
G3 X127.53 Y117.77 I-.237 J-4.881 E.02442
G3 X126.142 Y117.208 I-.122 J-1.695 E.02188
G1 X125.214 Y116.214 E.0192
G2 X122.892 Y115.828 I-1.488 J1.773 E.03484
G2 X121.498 Y117.21 I4.833 J6.266 E.02775
G3 X120.998 Y117.522 I-.997 J-1.04 E.00838
G1 X120.998 Y114.048 E.04901
G2 X122.427 Y113.493 I.233 J-1.518 E.02265
G1 X123.356 Y112.499 E.0192
G3 X124.739 Y111.94 I1.727 J2.285 E.02129
G3 X126.271 Y109.885 I4.981 J2.115 E.03651
G3 X125.214 Y108.783 I3.88 J-4.784 E.02161
G2 X122.892 Y108.398 I-1.488 J1.773 E.03484
G2 X121.498 Y109.779 I4.833 J6.266 E.02775
G3 X120.998 Y110.092 I-.997 J-1.04 E.00838
G1 X120.998 Y106.618 E.04901
G2 X122.427 Y106.063 I.233 J-1.518 E.02265
G1 X123.356 Y105.068 E.0192
G3 X125.678 Y104.682 I1.488 J1.773 E.03484
G3 X127.071 Y106.064 I-4.833 J6.266 E.02775
G2 X129.393 Y106.45 I1.488 J-1.773 E.03484
G2 X130.36 Y105.525 I-3.218 J-4.331 E.01892
G3 X130.092 Y104.498 I5.876 J-2.08 E.01499
G1 X129.424 Y104.498 E.00942
; CHANGE_LAYER
; Z_HEIGHT: 1.48
; LAYER_HEIGHT: 0.08
; WIPE_START
G1 F9000
G1 X130.092 Y104.498 E-.12688
G1 X130.36 Y105.525 E-.20162
G1 X130.175 Y105.723 E-.0515
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 17/105
; update layer progress
M73 L17
M991 S0 P16 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z2 I-1.801 J-.297 P1  F30000
G1 X124.879 Y137.822 Z2
G1 Z1.48
G1 E.4 F1800
; FEATURE: Inner wall
G1 F7200
M204 S4000
G1 X125.003 Y137.328 E.00718
G3 X128.695 Y134.387 I3.954 J1.175 E.0709
G3 X132.726 Y136.829 I.248 J4.138 E.07071
G3 X124.879 Y137.88 I-3.769 J1.675 E.21599
M204 S250
G1 X125.29 Y137.908 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.722 Y134.804 I3.658 J.595 E.06562
G3 X130.978 Y135.402 I.272 J3.532 E.03122
G1 X131.17 Y135.526 E.003
G3 X131.992 Y136.389 I-2.427 J3.139 E.01571
G3 X125.281 Y137.968 I-3.044 J2.115 E.1895
; WIPE_START
M204 S4000
G1 X125.393 Y137.444 E-.10168
G1 X125.557 Y136.998 E-.09033
G1 X125.777 Y136.577 E-.09033
G1 X126.049 Y136.187 E-.09035
G1 X126.075 Y136.158 E-.00731
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.451 Y124.726 Z2.08 F30000
G1 X124.829 Y113.313 Z2.08
G1 Z1.48
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.885 Y112.843 E.00668
G3 X128.695 Y109.387 I4.072 J.661 E.07835
G3 X132.726 Y111.829 I.248 J4.138 E.07071
G3 X124.834 Y113.373 I-3.769 J1.675 E.20901
M204 S250
G1 X125.245 Y113.353 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.29 Y112.908 E.00587
G3 X128.722 Y109.804 I3.658 J.595 E.06562
G3 X130.978 Y110.402 I.272 J3.532 E.03122
G1 X131.17 Y110.526 E.003
G3 X131.992 Y111.389 I-2.427 J3.139 E.01571
G3 X125.243 Y113.413 I-3.044 J2.115 E.18363
; WIPE_START
M204 S4000
G1 X125.29 Y112.908 E-.09632
G1 X125.393 Y112.444 E-.09031
G1 X125.557 Y111.998 E-.09033
G1 X125.777 Y111.577 E-.09033
G1 X125.816 Y111.522 E-.01271
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z2.08 F30000
G1 Z1.48
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.536 J-5.174 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.505 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.818 Y104.045 E.0044
G2 X135.396 Y108.669 I5.174 J-.543 E.09231
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X131.299 Y109.671 Z2.08 F30000
G1 Z1.48
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X129.689 Y109.069 I-3.233 J6.194 E.02431
G3 X130.786 Y108.301 I2 J1.692 E.0191
G3 X133.108 Y109.168 I.37 J2.553 E.03647
G2 X134.502 Y110.261 I2.529 J-1.788 E.02534
G2 X135.002 Y110.297 I.331 J-1.125 E.00713
G1 X135.002 Y113.814 E.04962
G3 X133.573 Y112.598 I2.227 J-4.066 E.02666
G1 X133.297 Y112.364 E.0051
G3 X132.586 Y116.144 I-4.692 J1.074 E.05582
G2 X134.037 Y117.505 I42.553 J-43.934 E.02807
G2 X135.002 Y117.727 I.953 J-1.928 E.01409
G1 X135.002 Y121.244 E.04962
G3 X133.573 Y120.029 I2.227 J-4.066 E.02666
G2 X131.251 Y119.622 I-1.432 J1.342 E.03568
G2 X129.858 Y120.826 I2.295 J4.065 E.02615
G3 X127.536 Y121.232 I-1.432 J-1.342 E.03568
G3 X126.142 Y120.029 I2.295 J-4.065 E.02615
G2 X123.82 Y119.622 I-1.432 J1.342 E.03568
G2 X122.427 Y120.826 I2.295 J4.065 E.02615
G3 X120.998 Y121.443 I-1.311 J-1.074 E.02282
G1 X120.998 Y124.96 E.04962
G2 X122.427 Y123.744 I-2.228 J-4.067 E.02666
G3 X124.749 Y123.337 I1.432 J1.342 E.03568
G3 X126.142 Y124.541 I-2.295 J4.065 E.02615
G2 X128.464 Y124.948 I1.432 J-1.342 E.03568
G2 X129.858 Y123.744 I-2.295 J-4.065 E.02615
G3 X132.18 Y123.337 I1.432 J1.342 E.03568
G3 X133.573 Y124.541 I-2.295 J4.065 E.02615
G2 X135.002 Y125.158 I1.311 J-1.074 E.02282
G1 X135.002 Y128.675 E.04962
G3 X133.573 Y127.459 I2.227 J-4.066 E.02666
G2 X131.251 Y127.052 I-1.432 J1.342 E.03568
M73 P51 R13
G2 X129.858 Y128.256 I2.295 J4.065 E.02615
G3 X127.536 Y128.663 I-1.432 J-1.342 E.03568
G3 X126.142 Y127.459 I2.295 J-4.065 E.02615
G2 X123.82 Y127.052 I-1.432 J1.342 E.03568
G2 X122.427 Y128.256 I2.295 J4.065 E.02615
G3 X120.998 Y128.873 I-1.311 J-1.074 E.02282
G1 X120.998 Y132.39 E.04962
G2 X122.427 Y131.174 I-2.228 J-4.067 E.02666
G3 X124.749 Y130.768 I1.432 J1.342 E.03568
G3 X126.142 Y131.971 I-2.295 J4.065 E.02615
G2 X128.464 Y132.378 I1.432 J-1.342 E.03568
G2 X129.858 Y131.174 I-2.295 J-4.065 E.02615
G3 X132.18 Y130.768 I1.432 J1.342 E.03568
G3 X133.573 Y131.971 I-2.295 J4.065 E.02615
G2 X135.002 Y132.588 I1.311 J-1.074 E.02282
G1 X135.002 Y136.105 E.04962
G3 X133.573 Y134.89 I2.227 J-4.066 E.02666
G2 X131.119 Y134.56 I-1.422 J1.286 E.03798
G2 X126.195 Y134.948 I-2.165 J3.961 E.07373
G2 X123.82 Y134.483 I-1.483 J1.277 E.03681
G2 X122.427 Y135.687 I2.295 J4.065 E.02615
G3 X121.283 Y136.287 I-1.356 J-1.195 E.01864
G2 X122.111 Y138.953 I20.096 J-4.779 E.03942
G3 X123.356 Y138.023 I2.248 J1.711 E.02221
G3 X124.477 Y138.108 I.382 J2.414 E.016
G2 X124.657 Y139.816 I6.734 J.154 E.02431
; WIPE_START
G1 X124.471 Y138.932 E-.17171
G1 X124.477 Y138.108 E-.15665
G1 X124.209 Y138.057 E-.05165
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X133.324 Y137.48 Z2.08 F30000
G1 Z1.48
G1 E.4 F1800
G1 F9000
M204 S4000
G3 X133.387 Y139.197 I-6.625 J1.103 E.02431
G2 X135.002 Y140.019 I1.575 J-1.098 E.02663
G1 X135.002 Y143.536 E.04962
G3 X133.573 Y142.32 I2.227 J-4.066 E.02666
G2 X132.091 Y141.71 I-1.306 J1.067 E.02356
G3 X130.111 Y142.838 I-3.142 J-3.212 E.03251
G3 X129.393 Y143.511 I-2.931 J-2.405 E.01392
G3 X127.071 Y143.253 I-.946 J-2.057 E.03463
G2 X125.678 Y141.926 I-34.21 J34.529 E.02714
G2 X123.817 Y141.916 I-.942 J2.032 E.02708
G2 X129.54 Y146.386 I11.199 J-8.439 E.10363
G3 X132.18 Y145.629 I1.754 J1.135 E.04228
G3 X133.573 Y146.832 I-2.295 J4.065 E.02615
G2 X135.002 Y147.449 I1.311 J-1.074 E.02282
G1 X135.002 Y145.718 E.02443
M204 S10000
G1 X129.108 Y117.991 F30000
G1 F9000
M204 S4000
G3 X127.41 Y117.721 I.271 J-7.189 E.02431
G3 X126.142 Y117.11 I.09 J-1.808 E.02038
G2 X124.749 Y115.907 I-3.689 J2.861 E.02615
G2 X122.427 Y116.313 I-.89 J1.749 E.03568
G3 X120.998 Y117.529 I-3.657 J-2.851 E.02666
G1 X120.998 Y114.012 E.04962
G2 X122.427 Y113.395 I.118 J-1.69 E.02282
G3 X123.82 Y112.191 I3.689 J2.861 E.02615
G3 X124.725 Y111.98 I1 J2.235 E.01318
G3 X126.335 Y109.844 I4.855 J1.986 E.03817
G2 X125.214 Y108.747 I-66.839 J67.27 E.02213
G2 X122.892 Y108.489 I-1.376 J1.798 E.03463
G2 X121.498 Y109.815 I32.854 J35.894 E.02714
G3 X120.998 Y110.099 I-.921 J-1.043 E.00817
G1 X120.998 Y106.582 E.04962
G2 X122.427 Y105.965 I.118 J-1.69 E.02282
G3 X123.82 Y104.761 I3.689 J2.861 E.02615
G3 X126.142 Y105.168 I.89 J1.749 E.03568
G2 X127.536 Y106.371 I3.689 J-2.861 E.02615
G2 X129.858 Y105.965 I.89 J-1.749 E.03568
G3 X130.33 Y105.446 I2.861 J2.129 E.00991
G3 X130.092 Y104.498 I6.479 J-2.126 E.0138
G1 X129.34 Y104.498 E.01061
; CHANGE_LAYER
; Z_HEIGHT: 1.56
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X130.092 Y104.498 E-.14294
G1 X130.33 Y105.446 E-.18567
G1 X130.148 Y105.646 E-.05139
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 18/105
; update layer progress
M73 L18
M991 S0 P17 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z2.08 I-1.801 J-.295 P1  F30000
G1 X124.878 Y137.823 Z2.08
G1 Z1.56
G1 E.4 F1800
; FEATURE: Inner wall
G1 F7200
M204 S4000
G1 X125.003 Y137.328 E.0072
G3 X128.683 Y134.388 I3.954 J1.175 E.07074
G3 X132.726 Y136.829 I.28 J4.105 E.07096
G3 X124.879 Y137.882 I-3.769 J1.675 E.21597
M204 S250
G1 X125.298 Y137.91 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.71 Y134.805 I3.659 J.594 E.06538
G3 X132.123 Y136.577 I.235 J3.72 E.05305
G3 X125.289 Y137.969 I-3.166 J1.927 E.18655
; WIPE_START
M204 S4000
G1 X125.393 Y137.444 E-.10162
G1 X125.557 Y136.998 E-.09033
G1 X125.777 Y136.577 E-.09033
G1 X126.049 Y136.187 E-.09035
G1 X126.076 Y136.158 E-.00737
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.451 Y124.726 Z2.16 F30000
G1 X124.828 Y113.315 Z2.16
G1 Z1.56
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.885 Y112.843 E.00671
G3 X128.683 Y109.388 I4.072 J.661 E.07818
G3 X132.726 Y111.829 I.28 J4.105 E.07096
G3 X124.834 Y113.375 I-3.769 J1.675 E.20899
M204 S250
G1 X125.244 Y113.355 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.298 Y112.91 E.00589
G3 X128.71 Y109.805 I3.659 J.594 E.06538
G3 X132.123 Y111.577 I.235 J3.72 E.05305
G3 X125.251 Y113.414 I-3.166 J1.927 E.18068
; WIPE_START
M204 S4000
G1 X125.298 Y112.91 E-.09621
G1 X125.393 Y112.444 E-.09024
G1 X125.557 Y111.998 E-.09033
G1 X125.777 Y111.577 E-.09033
G1 X125.816 Y111.521 E-.0129
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z2.16 F30000
G1 Z1.56
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.536 J-5.174 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.818 Y104.045 E.0044
G2 X135.396 Y108.669 I5.174 J-.543 E.09231
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X131.356 Y109.707 Z2.16 F30000
G1 Z1.56
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X129.755 Y109.082 I-3.242 J5.931 E.02431
G3 X132.644 Y108.71 I1.637 J1.31 E.04542
G3 X134.037 Y109.99 I-74.238 J82.203 E.02669
G2 X135.002 Y110.264 I1.075 J-1.951 E.01427
G1 X135.002 Y113.823 E.05022
G3 X133.573 Y112.689 I1.8 J-3.736 E.02595
G1 X133.322 Y112.473 E.00467
G3 X132.605 Y116.12 I-4.741 J.962 E.05382
G2 X134.037 Y117.42 I130.899 J-142.709 E.02729
G2 X135.002 Y117.694 I1.075 J-1.951 E.01427
G1 X135.002 Y121.254 E.05022
G3 X133.573 Y120.12 I1.8 J-3.736 E.02595
G2 X130.786 Y119.856 I-1.545 J1.467 E.04308
G2 X129.393 Y121.136 I74.175 J82.136 E.02669
G3 X126.607 Y120.609 I-1.052 J-2.066 E.04305
G2 X125.214 Y119.507 I-2.889 J2.222 E.02531
G2 X122.892 Y120.246 I-.501 J2.443 E.03592
G3 X121.498 Y121.347 I-2.889 J-2.222 E.02531
G3 X120.998 Y121.409 I-.389 J-1.089 E.00717
G1 X120.998 Y124.969 E.05022
G2 X122.427 Y123.835 I-1.8 J-3.736 E.02595
G3 X125.214 Y123.571 I1.545 J1.467 E.04308
G3 X126.607 Y124.851 I-74.242 J82.209 E.02669
G2 X129.393 Y124.324 I1.052 J-2.066 E.04305
G3 X130.786 Y123.222 I2.889 J2.222 E.02531
G3 X133.108 Y123.961 I.501 J2.443 E.03592
G2 X134.502 Y125.062 I2.889 J-2.222 E.02531
G2 X135.002 Y125.125 I.389 J-1.089 E.00717
G1 X135.002 Y128.684 E.05022
G3 X133.573 Y127.55 I1.8 J-3.736 E.02595
G2 X130.786 Y127.286 I-1.545 J1.467 E.04308
G2 X129.393 Y128.566 I74.106 J82.061 E.02669
G3 X126.607 Y128.039 I-1.052 J-2.066 E.04305
G2 X125.214 Y126.938 I-2.889 J2.222 E.02531
G2 X122.892 Y127.676 I-.501 J2.443 E.03592
G3 X121.498 Y128.778 I-2.889 J-2.222 E.02531
G3 X120.998 Y128.84 I-.389 J-1.089 E.00717
G1 X120.998 Y132.4 E.05022
G2 X122.427 Y131.265 I-1.8 J-3.736 E.02595
G3 X125.214 Y131.001 I1.545 J1.467 E.04308
G3 X126.607 Y132.281 I-74.106 J82.061 E.02669
G2 X129.393 Y131.754 I1.052 J-2.066 E.04305
G3 X130.786 Y130.653 I2.889 J2.222 E.02531
G3 X133.108 Y131.391 I.501 J2.443 E.03592
G2 X134.502 Y132.493 I2.889 J-2.222 E.02531
G2 X135.002 Y132.555 I.389 J-1.089 E.00717
G1 X135.002 Y136.115 E.05022
G3 X133.573 Y134.981 I1.8 J-3.736 E.02595
G2 X131.1 Y134.551 I-1.512 J1.372 E.03813
G2 X126.142 Y134.981 I-2.142 J4.106 E.07412
G2 X123.356 Y134.717 I-1.545 J1.467 E.04308
G2 X121.963 Y135.997 I74.301 J82.272 E.02669
G3 X121.272 Y136.24 I-.755 J-1.042 E.01047
G2 X122.133 Y139.005 I19.533 J-4.566 E.0409
G3 X123.356 Y138.083 I2.531 J2.085 E.0218
G3 X124.476 Y138.11 I.505 J2.336 E.01596
G2 X124.657 Y139.819 I6.738 J.151 E.02431
; WIPE_START
G1 X124.471 Y138.932 E-.17211
G1 X124.476 Y138.11 E-.15624
G1 X124.207 Y138.072 E-.05165
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X133.308 Y137.411 Z2.16 F30000
G1 Z1.56
G1 E.4 F1800
G1 F9000
M204 S4000
G3 X133.398 Y139.127 I-6.756 J1.215 E.02431
G2 X135.002 Y139.986 I1.703 J-1.253 E.02653
G1 X135.002 Y143.545 E.05022
G3 X133.573 Y142.411 I1.8 J-3.736 E.02595
G2 X132.057 Y141.743 I-1.426 J1.182 E.02423
G3 X130.368 Y142.771 I-4.099 J-4.835 E.028
G2 X129.858 Y143.026 I-.049 J.54 E.00848
G3 X128.464 Y143.704 I-1.525 J-1.364 E.02242
G3 X126.142 Y142.411 I.124 J-2.954 E.03889
G2 X123.81 Y141.907 I-1.525 J1.41 E.03586
G2 X129.59 Y146.408 I11.212 J-8.438 E.10456
G1 X129.858 Y146.126 E.00548
G3 X131.251 Y145.449 I1.525 J1.364 E.02242
G3 X133.573 Y146.741 I-.124 J2.954 E.03889
G2 X135.002 Y147.416 I1.439 J-1.198 E.02302
G1 X135.002 Y145.685 E.02443
M204 S10000
G1 X128.938 Y117.991 F30000
G1 F9000
M204 S4000
G3 X126.607 Y117.42 I.471 J-6.972 E.03403
G3 X125.214 Y116.14 I24.018 J-27.541 E.02669
G2 X122.427 Y116.404 I-1.242 J1.731 E.04308
G3 X120.998 Y117.539 I-3.23 J-2.602 E.02595
G1 X120.998 Y113.979 E.05022
G2 X122.427 Y113.304 I-.01 J-1.873 E.02302
G3 X124.712 Y112.014 I2.441 J1.656 E.03836
G3 X126.394 Y109.806 I4.782 J1.897 E.03966
G2 X125.214 Y108.71 I-24.045 J24.707 E.02272
G2 X122.427 Y108.974 I-1.242 J1.731 E.04308
G3 X120.998 Y110.108 I-3.23 J-2.602 E.02595
G1 X120.998 Y106.548 E.05022
G2 X122.427 Y105.874 I-.01 J-1.873 E.02302
G3 X124.749 Y104.581 I2.446 J1.661 E.03889
G3 X126.142 Y105.259 I-.132 J2.042 E.02242
G2 X128.464 Y106.551 I2.446 J-1.661 E.03889
G2 X129.858 Y105.874 I-.132 J-2.042 E.02242
G1 X130.311 Y105.397 E.00928
G3 X130.092 Y104.498 I7.373 J-2.268 E.01305
G1 X129.287 Y104.498 E.01136
; CHANGE_LAYER
; Z_HEIGHT: 1.64
; LAYER_HEIGHT: 0.08
; WIPE_START
G1 F9000
G1 X130.092 Y104.498 E-.15299
G1 X130.311 Y105.397 E-.1757
G1 X130.125 Y105.592 E-.05131
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 19/105
; update layer progress
M73 L19
M991 S0 P18 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z2.16 I-1.802 J-.293 P1  F30000
G1 X124.878 Y137.825 Z2.16
G1 Z1.64
G1 E.4 F1800
; FEATURE: Inner wall
G1 F7200
M204 S4000
G1 X125.003 Y137.329 E.00722
G3 X128.671 Y134.389 I3.954 J1.175 E.07056
G3 X132.726 Y136.829 I.292 J4.105 E.07113
G3 X124.879 Y137.883 I-3.769 J1.675 E.21593
M204 S250
G1 X125.299 Y137.91 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.698 Y134.806 I3.658 J.593 E.06521
G3 X132.123 Y136.577 I.247 J3.72 E.05321
G3 X125.29 Y137.969 I-3.166 J1.926 E.18649
; WIPE_START
M204 S4000
G1 X125.393 Y137.444 E-.10162
G1 X125.557 Y136.998 E-.09033
G1 X125.777 Y136.577 E-.09033
G1 X126.049 Y136.187 E-.09035
G1 X126.076 Y136.158 E-.00737
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.451 Y124.726 Z2.24 F30000
G1 X124.828 Y113.317 Z2.24
G1 Z1.64
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.885 Y112.843 E.00673
G3 X128.671 Y109.389 I4.072 J.661 E.07802
G3 X132.726 Y111.829 I.292 J4.105 E.07113
G3 X124.834 Y113.376 I-3.769 J1.675 E.20896
M204 S250
G1 X125.244 Y113.357 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.298 Y112.91 E.00591
G3 X128.698 Y109.806 I3.659 J.594 E.06522
G3 X132.123 Y111.577 I.247 J3.72 E.05321
G3 X125.251 Y113.415 I-3.166 J1.927 E.18066
; WIPE_START
M204 S4000
G1 X125.298 Y112.91 E-.09653
G1 X125.393 Y112.444 E-.09024
G1 X125.557 Y111.998 E-.09033
G1 X125.777 Y111.577 E-.09033
G1 X125.815 Y111.522 E-.01257
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z2.24 F30000
G1 Z1.64
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.17 E.09837
M204 S250
G1 X135.456 Y108.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.536 J-5.174 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.28059
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.818 Y104.045 E.0044
G2 X135.396 Y108.669 I5.173 J-.543 E.09231
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.075
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X131.414 Y109.745 Z2.24 F30000
G1 Z1.64
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X129.823 Y109.095 I-3.314 J5.836 E.02431
G3 X133.108 Y109.033 I1.671 J1.446 E.05227
G2 X134.502 Y110.145 I3.346 J-2.761 E.02534
G2 X135.002 Y110.234 I.446 J-1.065 E.00723
G1 X135.002 Y113.836 E.05082
G3 X133.573 Y112.775 I1.431 J-3.421 E.02535
G1 X133.346 Y112.576 E.00427
G3 X132.627 Y116.093 I-4.811 J.849 E.05186
G3 X133.573 Y116.933 I-3.597 J5.003 E.01789
G2 X135.002 Y117.664 I1.585 J-1.336 E.02325
G1 X135.002 Y121.266 E.05082
G3 X133.573 Y120.206 I1.431 J-3.421 E.02535
G2 X130.322 Y120.178 I-1.638 J1.488 E.05151
G3 X128.929 Y121.291 I-3.346 J-2.761 E.02534
G3 X126.607 Y120.676 I-.623 J-2.339 E.03546
G2 X125.214 Y119.563 I-3.346 J2.761 E.02534
G2 X122.892 Y120.178 I-.623 J2.34 E.03546
G3 X121.498 Y121.291 I-3.346 J-2.761 E.02534
G3 X120.998 Y121.38 I-.446 J-1.065 E.00723
G1 X120.998 Y124.981 E.05082
G2 X122.427 Y123.921 I-1.431 J-3.422 E.02535
G3 X125.678 Y123.894 I1.638 J1.488 E.05151
G2 X127.071 Y125.006 I3.346 J-2.761 E.02534
G2 X129.393 Y124.391 I.623 J-2.339 E.03546
G3 X130.786 Y123.278 I3.346 J2.761 E.02534
G3 X133.108 Y123.894 I.623 J2.34 E.03546
G2 X134.502 Y125.006 I3.346 J-2.761 E.02534
G2 X135.002 Y125.095 I.446 J-1.065 E.00723
G1 X135.002 Y128.697 E.05082
G3 X133.573 Y127.636 I1.431 J-3.421 E.02535
G2 X130.322 Y127.609 I-1.638 J1.488 E.05151
M73 P52 R13
G3 X128.929 Y128.722 I-3.346 J-2.761 E.02534
G3 X126.607 Y128.106 I-.623 J-2.339 E.03546
G2 X125.214 Y126.994 I-3.346 J2.761 E.02534
G2 X122.892 Y127.609 I-.623 J2.34 E.03546
G3 X121.498 Y128.722 I-3.346 J-2.761 E.02534
G3 X120.998 Y128.81 I-.446 J-1.065 E.00723
G1 X120.998 Y132.412 E.05082
G2 X122.427 Y131.351 I-1.431 J-3.422 E.02535
G3 X125.678 Y131.324 I1.638 J1.488 E.05151
G2 X127.071 Y132.437 I3.346 J-2.761 E.02534
G2 X129.393 Y131.822 I.623 J-2.339 E.03546
G3 X130.786 Y130.709 I3.346 J2.761 E.02534
G3 X133.108 Y131.324 I.623 J2.34 E.03546
G2 X134.502 Y132.437 I3.346 J-2.761 E.02534
G2 X135.002 Y132.525 I.446 J-1.065 E.00723
G1 X135.002 Y136.127 E.05082
G3 X133.573 Y135.067 I1.431 J-3.421 E.02535
G2 X131.077 Y134.54 I-1.588 J1.349 E.03873
G2 X126.1 Y135.029 I-2.123 J3.96 E.07483
G2 X122.892 Y135.039 I-1.599 J1.517 E.05069
G3 X121.498 Y136.152 I-3.346 J-2.761 E.02534
G1 X121.263 Y136.197 E.00338
G2 X122.156 Y139.057 I19.13 J-4.405 E.0423
G3 X123.356 Y138.139 I2.885 J2.531 E.02145
G3 X124.476 Y138.109 I.622 J2.279 E.01597
G2 X124.657 Y139.818 I6.737 J.152 E.02431
; WIPE_START
G1 X124.471 Y138.932 E-.172
G1 X124.476 Y138.109 E-.15635
G1 X124.206 Y138.085 E-.05165
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X133.293 Y137.344 Z2.24 F30000
G1 Z1.64
G1 E.4 F1800
G1 F9000
M204 S4000
G3 X133.409 Y139.059 I-7.096 J1.343 E.02432
G2 X135.002 Y139.956 I1.849 J-1.42 E.0265
G1 X135.002 Y143.558 E.05082
G3 X133.573 Y142.497 I1.431 J-3.421 E.02535
G2 X132.029 Y141.77 I-1.559 J1.306 E.02484
G3 X129.905 Y142.892 I-3.112 J-3.318 E.0343
G3 X128.464 Y143.672 I-1.581 J-1.201 E.02382
G3 X126.142 Y142.497 I-.043 J-2.797 E.03819
G2 X123.802 Y141.897 I-1.603 J1.388 E.03627
G2 X129.642 Y146.43 I11.229 J-8.437 E.10555
G1 X129.858 Y146.212 E.00432
G3 X131.251 Y145.48 I1.677 J1.499 E.02268
G3 X133.573 Y146.655 I.043 J2.797 E.03819
G2 X135.002 Y147.386 I1.585 J-1.336 E.02325
G1 X135.002 Y145.655 E.02443
; WIPE_START
G1 X135.002 Y147.386 E-.32895
G1 X134.737 Y147.34 E-.05105
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X131.765 Y136.284 Z2.24 F30000
G1 X126.681 Y117.376 Z2.24
G1 Z1.64
G1 E.4 F1800
G1 F9000
M204 S4000
G3 X125.214 Y116.101 I5.717 J-8.061 E.02746
G2 X122.427 Y116.49 I-1.166 J1.822 E.04322
G3 X120.998 Y117.551 I-2.86 J-2.361 E.02535
G1 X120.998 Y113.949 E.05082
G2 X122.427 Y113.218 I-.156 J-2.067 E.02326
G3 X124.701 Y112.045 I2.273 J1.614 E.0375
G3 X126.447 Y109.771 I4.74 J1.834 E.04101
G2 X125.214 Y108.671 I-13.18 J13.539 E.02333
G2 X122.427 Y109.06 I-1.166 J1.822 E.04322
G3 X120.998 Y110.12 I-2.86 J-2.361 E.02535
G1 X120.998 Y106.519 E.05082
G2 X122.427 Y105.788 I-.156 J-2.067 E.02325
G3 X124.749 Y104.613 I2.279 J1.622 E.03819
G3 X126.142 Y105.345 I-.284 J2.231 E.02268
G2 X128.464 Y106.52 I2.279 J-1.622 E.03819
G2 X129.858 Y105.788 I-.284 J-2.231 E.02268
G1 X130.293 Y105.347 E.00873
G3 X130.092 Y104.498 I3.941 J-1.377 E.01233
G1 X129.235 Y104.498 E.0121
; CHANGE_LAYER
; Z_HEIGHT: 1.72
; LAYER_HEIGHT: 0.08
; WIPE_START
G1 F9000
G1 X130.092 Y104.498 E-.16296
G1 X130.293 Y105.347 E-.16581
G1 X130.103 Y105.539 E-.05124
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 20/105
; update layer progress
M73 L20
M991 S0 P19 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z2.24 I-1.802 J-.292 P1  F30000
G1 X124.877 Y137.827 Z2.24
G1 Z1.72
G1 E.4 F1800
; FEATURE: Inner wall
G1 F7200
M204 S4000
G1 X125.003 Y137.328 E.00725
G3 X128.659 Y134.39 I3.954 J1.175 E.0704
G3 X132.726 Y136.829 I.303 J4.104 E.0713
G3 X124.878 Y137.884 I-3.769 J1.675 E.21593
M204 S250
G1 X125.299 Y137.91 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.686 Y134.807 I3.659 J.594 E.06506
G3 X131.851 Y136.187 I.279 J3.68 E.04718
G3 X125.29 Y137.969 I-2.894 J2.317 E.1928
; WIPE_START
M204 S4000
G1 X125.393 Y137.444 E-.10162
G1 X125.557 Y136.998 E-.09033
G1 X125.777 Y136.577 E-.09033
G1 X126.049 Y136.187 E-.09035
G1 X126.076 Y136.158 E-.00737
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.451 Y124.726 Z2.32 F30000
G1 X124.828 Y113.318 Z2.32
G1 Z1.72
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.885 Y112.843 E.00676
G3 X128.659 Y109.39 I4.072 J.661 E.07785
G3 X132.726 Y111.829 I.303 J4.104 E.0713
G3 X124.834 Y113.378 I-3.769 J1.675 E.20894
M204 S250
G1 X125.244 Y113.359 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.299 Y112.91 E.00594
G3 X128.686 Y109.807 I3.659 J.594 E.06506
G3 X131.851 Y111.187 I.279 J3.68 E.04718
G3 X125.252 Y113.417 I-2.894 J2.317 E.18689
; WIPE_START
M204 S4000
G1 X125.299 Y112.91 E-.09677
G1 X125.393 Y112.444 E-.09024
G1 X125.557 Y111.998 E-.09033
G1 X125.777 Y111.577 E-.09033
G1 X125.815 Y111.523 E-.01233
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z2.32 F30000
G1 Z1.72
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.17 E.09837
M204 S250
G1 X135.456 Y108.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.536 J-5.174 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.818 Y104.045 E.0044
G2 X135.396 Y108.669 I5.173 J-.543 E.09231
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.075
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X131.475 Y109.785 Z2.32 F30000
G1 Z1.72
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X129.896 Y109.109 I-3.466 J5.913 E.02431
G3 X133.108 Y108.966 I1.675 J1.472 E.05068
G2 X134.502 Y110.093 I3.952 J-3.461 E.0254
G2 X135.002 Y110.207 I.502 J-1.05 E.0073
G1 X135.002 Y113.851 E.05141
G3 X133.368 Y112.675 I1.38 J-3.641 E.02872
G3 X132.648 Y116.063 I-4.494 J.815 E.05012
G3 X134.037 Y117.266 I-8.58 J11.308 E.02595
G2 X135.002 Y117.637 I1.342 J-2.05 E.01469
G1 X135.002 Y121.281 E.05141
G3 X133.573 Y120.289 I1.113 J-3.128 E.02484
G2 X130.322 Y120.112 I-1.709 J1.449 E.05142
G3 X128.929 Y121.238 I-3.952 J-3.461 E.0254
G3 X126.142 Y120.289 I-.727 J-2.428 E.04431
G2 X122.892 Y120.112 I-1.709 J1.449 E.05142
G3 X121.498 Y121.238 I-3.952 J-3.461 E.0254
G3 X120.998 Y121.353 I-.502 J-1.05 E.0073
G1 X120.998 Y124.996 E.05141
G2 X122.427 Y124.004 I-1.113 J-3.128 E.02484
G3 X125.678 Y123.827 I1.709 J1.449 E.05142
G2 X127.071 Y124.954 I3.952 J-3.462 E.0254
G2 X129.858 Y124.004 I.727 J-2.428 E.04431
G3 X133.108 Y123.827 I1.709 J1.449 E.05142
G2 X134.502 Y124.954 I3.952 J-3.461 E.0254
G2 X135.002 Y125.068 I.502 J-1.05 E.0073
G1 X135.002 Y128.712 E.05141
G3 X133.573 Y127.719 I1.113 J-3.128 E.02484
G2 X130.322 Y127.542 I-1.709 J1.449 E.05142
G3 X128.929 Y128.669 I-3.952 J-3.461 E.0254
G3 X126.142 Y127.719 I-.727 J-2.428 E.04431
G2 X122.892 Y127.542 I-1.709 J1.449 E.05142
G3 X121.498 Y128.669 I-3.952 J-3.461 E.0254
G3 X120.998 Y128.783 I-.502 J-1.05 E.0073
G1 X120.998 Y132.427 E.05141
G2 X122.427 Y131.434 I-1.113 J-3.128 E.02484
G3 X125.678 Y131.257 I1.709 J1.449 E.05142
G2 X127.071 Y132.384 I3.952 J-3.462 E.0254
G2 X129.858 Y131.434 I.727 J-2.428 E.04431
G3 X133.108 Y131.257 I1.709 J1.449 E.05142
G2 X134.502 Y132.384 I3.952 J-3.461 E.0254
G2 X135.002 Y132.498 I.502 J-1.05 E.0073
G1 X135.002 Y136.142 E.05141
G3 X133.573 Y135.15 I1.113 J-3.128 E.02484
G2 X131.048 Y134.526 I-1.69 J1.421 E.03923
G2 X126.053 Y135.069 I-2.096 J3.967 E.07525
G2 X122.892 Y134.973 I-1.628 J1.506 E.04967
G3 X121.498 Y136.099 I-3.952 J-3.461 E.0254
G1 X121.254 Y136.159 E.00354
G2 X122.178 Y139.108 I18.84 J-4.282 E.04365
G3 X123.356 Y138.192 I3.343 J3.082 E.02115
G3 X124.477 Y138.106 I.736 J2.239 E.01601
G2 X124.656 Y139.815 I6.732 J.157 E.02431
; WIPE_START
G1 X124.471 Y138.932 E-.17139
G1 X124.477 Y138.106 E-.15697
G1 X124.205 Y138.095 E-.05165
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X133.278 Y137.278 Z2.32 F30000
G1 Z1.72
G1 E.4 F1800
G1 F9000
M204 S4000
G3 X133.43 Y138.932 I-4.806 J1.276 E.02355
G2 X135.002 Y139.929 I1.78 J-1.07 E.02724
G1 X135.002 Y143.573 E.05141
G3 X133.573 Y142.58 I1.113 J-3.128 E.02484
G2 X132.007 Y141.791 I-1.708 J1.441 E.02542
G3 X129.811 Y142.917 I-3.126 J-3.393 E.03526
G3 X128.929 Y143.53 I-3.39 J-3.936 E.01518
G3 X126.142 Y142.58 I-.727 J-2.428 E.04431
G2 X123.792 Y141.883 I-1.704 J1.437 E.03663
G2 X129.696 Y146.453 I11.251 J-8.437 E.10661
G3 X130.786 Y145.623 I3.117 J2.96 E.01943
G3 X133.573 Y146.572 I.727 J2.428 E.04431
G2 X135.002 Y147.359 I1.751 J-1.488 E.02353
G1 X135.002 Y145.628 E.02443
; WIPE_START
G1 X135.002 Y147.359 E-.32895
G1 X134.74 Y147.3 E-.05105
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X131.724 Y136.255 Z2.32 F30000
G1 X126.546 Y117.3 Z2.32
G1 Z1.72
G1 E.4 F1800
G1 F9000
M204 S4000
G3 X125.214 Y116.06 I3.327 J-4.911 E.02578
G2 X122.427 Y116.573 I-1.085 J1.93 E.04338
G3 X120.998 Y117.566 I-2.542 J-2.135 E.02484
G1 X120.998 Y113.922 E.05141
G2 X122.427 Y113.135 I-.321 J-2.275 E.02353
G3 X124.691 Y112.071 I2.119 J1.566 E.03677
G3 X126.498 Y109.738 I4.717 J1.788 E.04224
G2 X125.214 Y108.629 I-8.8 J8.895 E.02395
G2 X122.427 Y109.143 I-1.085 J1.93 E.04338
G3 X120.998 Y110.135 I-2.542 J-2.135 E.02484
G1 X120.998 Y106.492 E.05141
G2 X122.427 Y105.705 I-.321 J-2.275 E.02353
G3 X125.214 Y104.755 I2.059 J1.478 E.04431
G3 X126.607 Y105.882 I-2.559 J4.588 E.0254
G2 X129.858 Y105.705 I1.542 J-1.626 E.05142
G1 X130.278 Y105.294 E.0083
G3 X130.092 Y104.498 I3.692 J-1.282 E.01155
G1 X129.179 Y104.498 E.01289
; CHANGE_LAYER
; Z_HEIGHT: 1.8
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X130.092 Y104.498 E-.17354
G1 X130.278 Y105.294 E-.15524
G1 X130.085 Y105.482 E-.05123
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 21/105
; update layer progress
M73 L21
M991 S0 P20 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z2.32 I-1.802 J-.29 P1  F30000
G1 X124.877 Y137.828 Z2.32
G1 Z1.8
G1 E.4 F1800
; FEATURE: Inner wall
G1 F7200
M204 S4000
G1 X125.003 Y137.328 E.00727
G3 X128.648 Y134.39 I3.954 J1.175 E.07023
G3 X132.726 Y136.829 I.315 J4.103 E.07147
G3 X124.878 Y137.886 I-3.77 J1.675 E.21592
M204 S250
G1 X125.299 Y137.91 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.674 Y134.807 I3.659 J.594 E.0649
G3 X131.851 Y136.187 I.29 J3.68 E.04733
G3 X125.29 Y137.969 I-2.894 J2.317 E.1928
; WIPE_START
M204 S4000
G1 X125.393 Y137.444 E-.10161
G1 X125.557 Y136.998 E-.09033
G1 X125.777 Y136.577 E-.09033
G1 X126.049 Y136.187 E-.09035
G1 X126.076 Y136.158 E-.00738
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.451 Y124.726 Z2.4 F30000
G1 X124.828 Y113.32 Z2.4
G1 Z1.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.885 Y112.843 E.00679
G3 X128.648 Y109.39 I4.072 J.661 E.07768
G3 X132.726 Y111.829 I.315 J4.103 E.07147
G3 X124.833 Y113.38 I-3.77 J1.675 E.20891
M204 S250
G1 X125.244 Y113.36 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.299 Y112.91 E.00596
G3 X128.674 Y109.807 I3.659 J.594 E.0649
G3 X131.851 Y111.187 I.29 J3.68 E.04733
G3 X125.252 Y113.419 I-2.894 J2.317 E.18687
; WIPE_START
M204 S4000
G1 X125.299 Y112.91 E-.09711
G1 X125.393 Y112.444 E-.09023
G1 X125.557 Y111.998 E-.09033
G1 X125.777 Y111.577 E-.09033
G1 X125.814 Y111.525 E-.012
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z2.4 F30000
G1 Z1.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.536 J-5.174 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.818 Y104.045 E.0044
M73 P52 R12
G2 X135.396 Y108.669 I5.174 J-.543 E.09231
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X131.537 Y109.825 Z2.4 F30000
G1 Z1.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X129.968 Y109.123 I-3.721 J6.209 E.02432
G3 X133.573 Y109.339 I1.713 J1.601 E.05816
G2 X135.002 Y110.183 I1.941 J-1.656 E.02385
G1 X135.002 Y113.868 E.05199
G3 X134.502 Y113.692 I.146 J-1.214 E.00754
G3 X133.391 Y112.772 I4.103 J-6.088 E.02038
G3 X132.667 Y116.032 I-4.549 J.7 E.04821
G3 X133.573 Y116.77 I-1.733 J3.054 E.01656
G2 X135.002 Y117.613 I1.941 J-1.656 E.02385
G1 X135.002 Y121.299 E.05199
G3 X133.573 Y120.369 I.84 J-2.855 E.02439
G2 X129.858 Y120.485 I-1.812 J1.513 E.06037
G3 X126.142 Y120.369 I-1.812 J-1.513 E.06037
G2 X122.427 Y120.485 I-1.812 J1.513 E.06037
G3 X120.998 Y121.328 I-1.941 J-1.656 E.02385
G1 X120.998 Y125.014 E.05199
G2 X122.427 Y124.085 I-.84 J-2.855 E.02439
M73 P53 R12
G3 X126.142 Y124.2 I1.812 J1.513 E.06037
G2 X129.858 Y124.085 I1.812 J-1.513 E.06037
G3 X133.573 Y124.2 I1.812 J1.513 E.06037
G2 X135.002 Y125.044 I1.941 J-1.656 E.02385
G1 X135.002 Y128.729 E.05199
G3 X133.573 Y127.8 I.84 J-2.855 E.02439
G2 X129.858 Y127.915 I-1.812 J1.513 E.06037
G3 X126.142 Y127.8 I-1.812 J-1.513 E.06037
G2 X122.427 Y127.915 I-1.812 J1.513 E.06037
G3 X120.998 Y128.759 I-1.941 J-1.656 E.02385
G1 X120.998 Y132.444 E.05199
G2 X122.427 Y131.515 I-.84 J-2.855 E.02439
G3 X126.142 Y131.631 I1.812 J1.513 E.06037
G2 X129.858 Y131.515 I1.812 J-1.513 E.06037
G3 X133.573 Y131.631 I1.812 J1.513 E.06037
G2 X135.002 Y132.474 I1.941 J-1.656 E.02385
G1 X135.002 Y136.16 E.05199
G3 X133.573 Y135.23 I.84 J-2.855 E.02439
G2 X131.013 Y134.509 I-1.766 J1.365 E.04019
G3 X133.43 Y138.925 I-2.236 J4.092 E.07502
G2 X135.002 Y139.905 I2.211 J-1.798 E.02662
G1 X135.002 Y143.59 E.05199
G3 X133.573 Y142.661 I.84 J-2.855 E.02439
G2 X131.991 Y141.807 I-1.877 J1.586 E.02597
G3 X129.686 Y142.933 I-3.066 J-3.354 E.03668
G3 X126.142 Y142.661 I-1.656 J-1.652 E.05696
G2 X123.779 Y141.867 I-1.779 J1.382 E.03727
G3 X122.201 Y139.16 I11.445 J-8.487 E.0443
G1 X122.427 Y138.946 E.0044
G3 X124.477 Y138.1 I1.79 J1.43 E.03266
G3 X126.008 Y135.107 I4.475 J.401 E.0486
G2 X122.427 Y135.346 I-1.69 J1.621 E.05768
G3 X121.247 Y136.124 I-2.027 J-1.789 E.02018
G3 X121.029 Y134.408 I20.58 J-3.484 E.02442
M204 S10000
G1 X128.19 Y145.731 F30000
G1 F9000
M204 S4000
G2 X129.751 Y146.477 I8.342 J-15.449 E.02442
G3 X133.573 Y146.492 I1.906 J1.429 E.06258
G2 X135.002 Y147.335 I1.941 J-1.656 E.02385
G1 X135.002 Y147.494 E.00223
G3 X133.432 Y147.409 I-.195 J-10.959 E.0222
; WIPE_START
G1 X135.002 Y147.494 E-.29867
G1 X135.002 Y147.335 E-.0301
G1 X134.742 Y147.263 E-.05124
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X131.696 Y136.227 Z2.4 F30000
G1 X126.454 Y117.24 Z2.4
G1 Z1.8
G1 E.4 F1800
G1 F9000
M204 S4000
G3 X125.214 Y116.017 I3.415 J-4.702 E.02468
G2 X122.427 Y116.654 I-1.003 J2.026 E.04366
G3 X120.998 Y117.583 I-2.269 J-1.926 E.02439
G1 X120.998 Y113.898 E.05199
G2 X122.427 Y113.054 I-.512 J-2.5 E.02385
G3 X124.683 Y112.093 I1.979 J1.516 E.03616
G3 X126.545 Y109.707 I4.707 J1.754 E.04337
G2 X125.214 Y108.586 I-6.559 J6.438 E.02459
G2 X122.427 Y109.224 I-1.003 J2.026 E.04366
G3 X120.998 Y110.153 I-2.269 J-1.926 E.02439
G1 X120.998 Y106.467 E.05199
G2 X122.427 Y105.624 I-.512 J-2.499 E.02385
G3 X126.142 Y105.508 I1.903 J1.398 E.06037
G2 X129.858 Y105.624 I1.903 J-1.398 E.06037
G1 X130.263 Y105.239 E.00789
G3 X130.092 Y104.498 I3.439 J-1.185 E.01075
G1 X129.122 Y104.498 E.01369
; CHANGE_LAYER
; Z_HEIGHT: 1.88
; LAYER_HEIGHT: 0.08
; WIPE_START
G1 F9000
G1 X130.092 Y104.498 E-.18431
G1 X130.263 Y105.239 E-.14447
G1 X130.068 Y105.424 E-.05122
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 22/105
; update layer progress
M73 L22
M991 S0 P21 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z2.4 I-1.802 J-.289 P1  F30000
G1 X124.877 Y137.83 Z2.4
G1 Z1.88
G1 E.4 F1800
; FEATURE: Inner wall
G1 F7200
M204 S4000
G1 X124.996 Y137.326 E.0073
G3 X128.422 Y134.405 I3.956 J1.169 E.06719
G1 X128.636 Y134.391 E.00302
G3 X132.179 Y135.925 I.33 J4.095 E.05671
G1 X132.481 Y136.36 E.00747
G3 X124.872 Y137.889 I-3.529 J2.136 E.22311
M204 S250
G1 X125.299 Y137.91 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.662 Y134.808 I3.659 J.593 E.06475
G3 X131.851 Y136.187 I.302 J3.679 E.04749
G3 X125.289 Y137.969 I-2.894 J2.316 E.1928
; WIPE_START
M204 S4000
G1 X125.393 Y137.444 E-.10162
G1 X125.557 Y136.998 E-.09033
G1 X125.777 Y136.577 E-.09033
G1 X126.049 Y136.187 E-.09035
G1 X126.076 Y136.158 E-.00737
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.451 Y124.726 Z2.48 F30000
G1 X124.828 Y113.322 Z2.48
G1 Z1.88
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.879 Y112.842 E.00682
G3 X128.422 Y109.405 I4.073 J.654 E.07465
G1 X128.636 Y109.391 E.00301
G3 X132.179 Y110.925 I.33 J4.095 E.05671
G1 X132.481 Y111.36 E.00747
G3 X124.829 Y113.382 I-3.529 J2.136 E.21612
M204 S250
G1 X125.244 Y113.362 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.299 Y112.91 E.00599
G3 X128.662 Y109.808 I3.659 J.593 E.06475
G3 X131.851 Y111.187 I.302 J3.679 E.04749
G3 X125.252 Y113.42 I-2.894 J2.316 E.18685
; WIPE_START
M204 S4000
G1 X125.299 Y112.91 E-.09743
G1 X125.393 Y112.444 E-.09023
G1 X125.557 Y111.998 E-.09033
G1 X125.777 Y111.577 E-.09033
G1 X125.813 Y111.526 E-.01168
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z2.48 F30000
G1 Z1.88
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.536 J-5.174 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.818 Y104.045 E.0044
G2 X135.396 Y108.669 I5.174 J-.543 E.09231
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X131.596 Y109.863 Z2.48 F30000
G1 Z1.88
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X130.036 Y109.136 I-4.116 J6.791 E.02432
G3 X133.573 Y109.259 I1.718 J1.514 E.05706
G2 X135.002 Y110.161 I2.161 J-1.84 E.02421
G1 X135.002 Y113.888 E.05258
G3 X133.4 Y112.857 I.759 J-2.939 E.02734
G3 X132.688 Y115.998 I-4.982 J.521 E.04626
G3 X134.037 Y117.125 I-3.991 J6.152 E.02487
G2 X135.002 Y117.592 I1.653 J-2.186 E.01522
G1 X135.002 Y119.323 E.02443
M204 S10000
G1 X129.316 Y134.023 F30000
G1 F9000
M204 S4000
G3 X130.971 Y134.489 I-1.004 J6.747 E.02431
G3 X133.573 Y135.311 I.726 J2.231 E.04108
G2 X135.002 Y136.18 I2.034 J-1.735 E.024
G1 X135.002 Y139.883 E.05225
G3 X133.432 Y138.851 I.88 J-3.049 E.02691
G2 X133.236 Y137.142 I-7.628 J.011 E.02432
; WIPE_START
G1 X133.393 Y137.782 E-.12514
G1 X133.432 Y138.851 E-.20329
G1 X133.631 Y139.036 E-.05157
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X128.243 Y145.763 Z2.48 F30000
G1 Z1.88
G1 E.4 F1800
G1 F9000
M204 S4000
G2 X129.808 Y146.502 I9.373 J-17.817 E.02442
G1 X129.858 Y146.456 E.00095
G3 X133.573 Y146.412 I1.875 J1.408 E.06051
G2 X135.002 Y147.314 I2.161 J-1.84 E.02421
G1 X135.002 Y143.61 E.05225
G3 X133.573 Y142.741 I.605 J-2.604 E.024
G2 X131.978 Y141.82 I-2.07 J1.743 E.02652
G3 X129.592 Y142.945 I-3.353 J-4.016 E.03762
G3 X126.142 Y142.741 I-1.637 J-1.588 E.05532
G2 X123.764 Y141.848 I-1.895 J1.433 E.03781
G3 X122.224 Y139.214 I11.55 J-8.521 E.04313
G1 X122.427 Y139.026 E.00391
G3 X124.478 Y138.091 I1.916 J1.486 E.03307
G3 X125.965 Y135.144 I4.48 J.411 E.04768
G2 X122.427 Y135.266 I-1.719 J1.513 E.05708
G3 X121.241 Y136.092 I-2.256 J-1.973 E.02059
G3 X120.998 Y132.464 I22.608 J-3.34 E.05135
G2 X122.427 Y131.595 I-.605 J-2.604 E.024
G3 X126.142 Y131.551 I1.875 J1.408 E.06051
G2 X129.858 Y131.595 I1.875 J-1.408 E.06051
G3 X133.573 Y131.551 I1.875 J1.408 E.06051
G2 X135.002 Y132.453 I2.161 J-1.84 E.02421
G1 X135.002 Y128.749 E.05225
G3 X133.573 Y127.88 I.605 J-2.604 E.024
G2 X129.858 Y127.835 I-1.875 J1.408 E.06051
G3 X126.142 Y127.88 I-1.875 J-1.408 E.06051
G2 X122.427 Y127.835 I-1.875 J1.408 E.06051
G3 X120.998 Y128.738 I-2.161 J-1.84 E.02421
G1 X120.998 Y125.034 E.05225
G2 X122.427 Y124.165 I-.605 J-2.604 E.024
G3 X126.142 Y124.12 I1.875 J1.408 E.06051
G2 X129.858 Y124.165 I1.875 J-1.408 E.06051
G3 X133.573 Y124.12 I1.875 J1.408 E.06051
G2 X135.002 Y125.022 I2.161 J-1.84 E.02421
G1 X135.002 Y121.319 E.05225
G3 X133.573 Y120.45 I.605 J-2.604 E.024
G2 X129.858 Y120.405 I-1.875 J1.408 E.06051
G3 X126.142 Y120.45 I-1.875 J-1.408 E.06051
G2 X122.427 Y120.405 I-1.875 J1.408 E.06051
G3 X120.998 Y121.307 I-2.161 J-1.84 E.02421
G1 X120.998 Y117.603 E.05225
G2 X122.427 Y116.734 I-.605 J-2.604 E.024
G3 X125.193 Y115.964 I1.886 J1.421 E.04353
G2 X126.393 Y117.195 I3.742 J-2.449 E.02441
M204 S10000
G1 X120.998 Y115.608 F30000
G1 F9000
M204 S4000
G1 X120.998 Y113.877 E.02443
G2 X122.427 Y112.974 I-.732 J-2.742 E.02421
G3 X124.676 Y112.112 I1.852 J1.467 E.03565
G3 X126.59 Y109.678 I4.704 J1.729 E.04441
G2 X125.214 Y108.541 I-5.234 J4.929 E.02526
G2 X122.427 Y109.304 I-.899 J2.187 E.04385
G3 X120.998 Y110.173 I-2.034 J-1.735 E.024
G1 X120.998 Y106.446 E.05258
G2 X122.427 Y105.544 I-.732 J-2.742 E.02421
G3 X126.142 Y105.589 I1.84 J1.453 E.06051
G2 X129.858 Y105.544 I1.84 J-1.453 E.06051
G1 X130.248 Y105.183 E.00751
G3 X130.092 Y104.498 I3.179 J-1.085 E.00993
G1 X129.064 Y104.498 E.01451
; CHANGE_LAYER
; Z_HEIGHT: 1.96
; LAYER_HEIGHT: 0.08
; WIPE_START
G1 F9000
G1 X130.092 Y104.498 E-.19536
G1 X130.248 Y105.183 E-.13342
G1 X130.05 Y105.366 E-.05122
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 23/105
; update layer progress
M73 L23
M991 S0 P22 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z2.48 I-1.803 J-.287 P1  F30000
G1 X124.876 Y137.832 Z2.48
G1 Z1.96
G1 E.4 F1800
; FEATURE: Inner wall
G1 F7200
M204 S4000
G1 X124.995 Y137.326 E.00733
G3 X128.422 Y134.405 I3.956 J1.17 E.06721
G1 X128.624 Y134.392 E.00285
G1 X128.95 Y134.371 E.00462
G3 X124.87 Y137.891 I0 J4.125 E.28279
M204 S250
G1 X125.299 Y137.91 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.65 Y134.809 I3.659 J.593 E.06459
G3 X131.851 Y136.187 I.313 J3.679 E.04765
G3 X125.29 Y137.969 I-2.894 J2.316 E.19277
; WIPE_START
M204 S4000
G1 X125.393 Y137.444 E-.1016
G1 X125.558 Y136.998 E-.09036
G1 X125.777 Y136.577 E-.09031
G1 X126.049 Y136.187 E-.09035
G1 X126.076 Y136.158 E-.00738
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.451 Y124.726 Z2.56 F30000
G1 X124.828 Y113.324 Z2.56
G1 Z1.96
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.878 Y112.841 E.00685
G3 X128.422 Y109.405 I4.073 J.654 E.07467
G1 X128.624 Y109.392 E.00285
G1 X128.95 Y109.371 E.00462
G3 X124.827 Y113.384 I0 J4.125 E.27581
M204 S250
G1 X125.243 Y113.364 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.299 Y112.91 E.00601
G3 X128.65 Y109.809 I3.659 J.593 E.06459
G3 X131.851 Y111.187 I.313 J3.679 E.04765
G3 X125.252 Y113.422 I-2.894 J2.316 E.1868
; WIPE_START
M204 S4000
G1 X125.299 Y112.91 E-.09772
G1 X125.393 Y112.444 E-.09022
G1 X125.558 Y111.998 E-.09036
G1 X125.777 Y111.577 E-.09032
G1 X125.812 Y111.527 E-.01139
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z2.56 F30000
G1 Z1.96
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.536 J-5.174 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.818 Y104.045 E.0044
G2 X135.396 Y108.669 I5.174 J-.543 E.09231
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X131.65 Y109.9 Z2.56 F30000
G1 Z1.96
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X130.1 Y109.15 I-4.556 J7.433 E.02433
G3 X133.573 Y109.179 I1.724 J1.487 E.05572
G2 X135.002 Y110.143 I2.417 J-2.041 E.02463
G1 X135.002 Y113.911 E.05316
G3 X133.408 Y112.94 I.528 J-2.661 E.02688
G3 X132.71 Y115.961 I-4.99 J.438 E.04446
G3 X134.037 Y117.057 I-2.993 J4.975 E.02438
G2 X135.002 Y117.573 I1.829 J-2.258 E.01553
G1 X135.002 Y119.305 E.02443
M204 S10000
G1 X129.259 Y134.02 F30000
G1 F9000
M204 S4000
G3 X130.919 Y134.464 I-.89 J6.656 E.02431
G3 X133.573 Y135.391 I.657 J2.38 E.04219
G2 X135.002 Y136.203 I1.831 J-1.56 E.02366
G1 X135.002 Y139.865 E.05167
G3 X133.435 Y138.776 I1.162 J-3.345 E.02726
M73 P54 R12
G2 X133.21 Y137.071 I-7.04 J.061 E.02431
; WIPE_START
G1 X133.393 Y137.782 E-.13936
G1 X133.435 Y138.776 E-.18902
G1 X133.632 Y138.963 E-.05162
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X128.301 Y145.793 Z2.56 F30000
G1 Z1.96
G1 E.4 F1800
G1 F9000
M204 S4000
G2 X129.868 Y146.526 I9.054 J-17.31 E.02442
G1 X130.322 Y146.089 E.00889
G3 X133.573 Y146.331 I1.51 J1.675 E.0514
G2 X135.002 Y147.295 I2.416 J-2.041 E.02463
G1 X135.002 Y143.633 E.05167
G3 X133.573 Y142.821 I.402 J-2.372 E.02366
G2 X131.968 Y141.829 I-2.292 J1.912 E.02708
G3 X129.504 Y142.957 I-3.316 J-3.989 E.03868
G3 X126.142 Y142.821 I-1.621 J-1.569 E.05358
G2 X123.747 Y141.825 I-2.022 J1.483 E.03847
G3 X122.247 Y139.268 I11.705 J-8.58 E.04189
G1 X122.427 Y139.106 E.00342
G3 X124.479 Y138.08 I2.055 J1.544 E.03355
G3 X125.923 Y135.179 I4.491 J.426 E.04675
G2 X122.427 Y135.185 I-1.745 J1.475 E.05616
G3 X121.237 Y136.063 I-2.519 J-2.17 E.02104
G3 X120.998 Y132.487 I22.625 J-3.307 E.05061
G2 X121.498 Y132.362 I-.027 J-1.171 E.00734
G2 X122.892 Y131.228 I-2.896 J-4.979 E.02545
G3 X126.142 Y131.47 I1.51 J1.675 E.0514
G2 X128.929 Y132.362 I2.004 J-1.462 E.04415
G2 X130.322 Y131.228 I-2.896 J-4.98 E.02545
G3 X133.573 Y131.47 I1.51 J1.675 E.0514
G2 X135.002 Y132.434 I2.417 J-2.041 E.02463
G1 X135.002 Y128.772 E.05167
G3 X134.502 Y128.647 I.027 J-1.171 E.00734
G3 X133.108 Y127.513 I2.896 J-4.979 E.02545
G2 X129.858 Y127.755 I-1.51 J1.675 E.0514
G3 X127.071 Y128.647 I-2.004 J-1.462 E.04415
G3 X125.678 Y127.513 I2.896 J-4.98 E.02545
G2 X122.427 Y127.755 I-1.51 J1.675 E.0514
G3 X120.998 Y128.719 I-2.417 J-2.041 E.02463
G1 X120.998 Y125.057 E.05167
G2 X121.498 Y124.932 I-.027 J-1.171 E.00734
G2 X122.892 Y123.797 I-2.895 J-4.979 E.02545
G3 X126.142 Y124.04 I1.51 J1.675 E.0514
G2 X128.929 Y124.932 I2.004 J-1.462 E.04415
G2 X130.322 Y123.797 I-2.895 J-4.979 E.02545
G3 X133.573 Y124.04 I1.51 J1.675 E.0514
G2 X135.002 Y125.004 I2.417 J-2.041 E.02463
G1 X135.002 Y121.342 E.05167
G3 X134.502 Y121.216 I.027 J-1.171 E.00734
G3 X133.108 Y120.082 I2.895 J-4.979 E.02545
G2 X129.858 Y120.324 I-1.51 J1.675 E.0514
G3 X127.071 Y121.216 I-2.004 J-1.462 E.04415
G3 X125.678 Y120.082 I2.896 J-4.979 E.02545
G2 X122.427 Y120.324 I-1.51 J1.675 E.0514
G3 X120.998 Y121.288 I-2.417 J-2.041 E.02463
G1 X120.998 Y117.626 E.05167
G2 X122.427 Y116.815 I-.402 J-2.372 E.02366
G3 X125.159 Y115.908 I2 J1.457 E.04333
G2 X126.341 Y117.156 I5.541 J-4.065 E.02431
M204 S10000
G1 X120.998 Y115.589 F30000
G1 F9000
M204 S4000
G1 X120.998 Y113.858 E.02443
G2 X122.427 Y112.894 I-.988 J-3.005 E.02463
G3 X124.67 Y112.128 I1.737 J1.419 E.03523
G3 X126.637 Y109.648 I4.706 J1.711 E.04544
G2 X125.678 Y108.759 I-79.135 J84.441 E.01844
G2 X122.892 Y108.936 I-1.283 J1.828 E.04255
G3 X121.498 Y110.071 I-4.288 J-3.845 E.02545
G3 X120.998 Y110.196 I-.528 J-1.045 E.00734
G1 X120.998 Y106.427 E.05316
G2 X122.427 Y105.463 I-.988 J-3.005 E.02463
G3 X125.678 Y105.221 I1.741 J1.433 E.0514
G2 X127.071 Y106.355 I4.289 J-3.845 E.02545
G2 X129.858 Y105.463 I.783 J-2.354 E.04415
G1 X130.233 Y105.124 E.00713
G3 X130.092 Y104.498 I2.91 J-.982 E.00907
G1 X129.004 Y104.498 E.01536
; CHANGE_LAYER
; Z_HEIGHT: 2.04
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X130.092 Y104.498 E-.2068
G1 X130.233 Y105.124 E-.12199
G1 X130.033 Y105.305 E-.05121
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 24/105
; update layer progress
M73 L24
M991 S0 P23 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z2.56 I-1.803 J-.286 P1  F30000
G1 X124.876 Y137.833 Z2.56
G1 Z2.04
G1 E.4 F1800
; FEATURE: Inner wall
G1 F7200
M204 S4000
G1 X124.995 Y137.326 E.00735
G3 X128.422 Y134.405 I3.955 J1.169 E.06721
G1 X128.95 Y134.371 E.00746
G3 X124.87 Y137.893 I0 J4.125 E.28275
M204 S250
G1 X125.291 Y137.908 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.476 Y134.82 I3.66 J.588 E.06245
G1 X128.95 Y134.79 E.00624
G3 X125.282 Y137.968 I0 J3.706 E.2363
; WIPE_START
M204 S4000
G1 X125.393 Y137.444 E-.10168
G1 X125.557 Y136.998 E-.09033
G1 X125.777 Y136.577 E-.09033
G1 X126.049 Y136.187 E-.09035
G1 X126.075 Y136.158 E-.00732
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.45 Y124.726 Z2.64 F30000
G1 X124.827 Y113.326 Z2.64
G1 Z2.04
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.878 Y112.842 E.00687
G3 X128.422 Y109.405 I4.073 J.654 E.07467
G1 X128.95 Y109.371 E.00746
G3 X124.827 Y113.386 I0 J4.125 E.27578
M204 S250
G1 X125.243 Y113.366 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.29 Y112.908 E.00604
G3 X128.476 Y109.82 I3.66 J.588 E.06245
G1 X128.95 Y109.79 E.00624
G3 X125.244 Y113.426 I0 J3.707 E.23027
; WIPE_START
M204 S4000
G1 X125.29 Y112.908 E-.09875
G1 X125.393 Y112.444 E-.09031
G1 X125.557 Y111.998 E-.09033
G1 X125.777 Y111.577 E-.09033
G1 X125.808 Y111.532 E-.01028
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z2.64 F30000
G1 Z2.04
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.084 I5.528 J-1.198 E.09828
M204 S250
G1 X135.456 Y108.675 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.55 J-5.188 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.818 Y104.045 E.0044
G2 X135.397 Y108.668 I5.188 J-.558 E.09225
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X131.695 Y109.939 Z2.64 F30000
G1 Z2.04
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X130.156 Y109.169 I-4.23 J6.53 E.02432
G3 X132.591 Y108.429 I1.803 J1.56 E.03786
G3 X134.037 Y109.56 I-2.265 J4.392 E.02605
G2 X135.002 Y110.127 I2.017 J-2.327 E.01588
G1 X135.002 Y113.937 E.05375
G3 X133.416 Y113.025 I.331 J-2.41 E.02646
G3 X132.735 Y115.919 I-5.018 J.347 E.04259
G3 X134.037 Y116.99 I-2.319 J4.148 E.02391
G2 X135.002 Y117.557 I2.017 J-2.327 E.01588
G1 X135.002 Y119.289 E.02443
M204 S10000
G1 X129.188 Y134.015 F30000
G1 F9000
M204 S4000
G3 X130.855 Y134.433 I-.794 J6.703 E.02431
G3 X133.573 Y135.473 I.588 J2.535 E.04356
G2 X135.002 Y136.228 I1.655 J-1.401 E.02337
G1 X135.002 Y139.849 E.05108
G3 X133.437 Y138.699 I1.493 J-3.671 E.02768
G2 X133.183 Y136.999 I-6.761 J.141 E.02431
; WIPE_START
G1 X133.393 Y137.782 E-.15398
G1 X133.437 Y138.699 E-.17438
G1 X133.632 Y138.888 E-.05164
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X128.358 Y145.822 Z2.64 F30000
G1 Z2.04
G1 E.4 F1800
G1 F9000
M204 S4000
G2 X129.928 Y146.548 I7.988 J-15.221 E.02442
G1 X130.322 Y146.156 E.00784
G3 X133.573 Y146.249 I1.582 J1.564 E.05146
G2 X135.002 Y147.279 I2.714 J-2.259 E.02512
G1 X135.002 Y143.659 E.05108
G3 X133.573 Y142.903 I.226 J-2.157 E.02337
G2 X131.962 Y141.835 I-2.547 J2.092 E.02768
G3 X129.423 Y142.967 I-3.296 J-3.979 E.03971
G3 X126.142 Y142.903 I-1.611 J-1.546 E.052
G2 X123.726 Y141.799 I-2.16 J1.53 E.03927
G3 X122.272 Y139.325 I11.93 J-8.676 E.04054
G1 X122.427 Y139.188 E.00292
G3 X124.481 Y138.066 I2.208 J1.6 E.03412
G3 X125.883 Y135.214 I4.508 J.446 E.0458
G2 X122.427 Y135.104 I-1.775 J1.411 E.05547
G3 X121.233 Y136.036 I-2.82 J-2.38 E.02153
G3 X120.998 Y132.513 I22.642 J-3.278 E.04987
G2 X121.498 Y132.413 I.03 J-1.157 E.00726
G2 X122.892 Y131.295 I-2.197 J-4.164 E.02536
G3 X126.142 Y131.388 I1.582 J1.564 E.05146
G2 X128.929 Y132.413 I2.133 J-1.499 E.04456
G2 X130.322 Y131.295 I-2.197 J-4.164 E.02536
G3 X133.573 Y131.388 I1.582 J1.564 E.05146
G2 X135.002 Y132.418 I2.714 J-2.259 E.02512
G1 X135.002 Y128.798 E.05108
G3 X134.502 Y128.698 I-.03 J-1.157 E.00726
G3 X133.108 Y127.58 I2.197 J-4.163 E.02536
G2 X129.858 Y127.673 I-1.582 J1.564 E.05146
G3 X127.071 Y128.698 I-2.133 J-1.499 E.04456
G3 X125.678 Y127.58 I2.197 J-4.164 E.02536
G2 X122.427 Y127.673 I-1.582 J1.564 E.05146
G3 X120.998 Y128.703 I-2.714 J-2.26 E.02512
G1 X120.998 Y125.083 E.05108
G2 X121.498 Y124.983 I.03 J-1.157 E.00726
G2 X122.892 Y123.864 I-2.197 J-4.163 E.02536
G3 X126.142 Y123.958 I1.582 J1.564 E.05146
G2 X128.929 Y124.983 I2.133 J-1.499 E.04456
G2 X130.322 Y123.864 I-2.197 J-4.163 E.02536
G3 X133.573 Y123.958 I1.582 J1.564 E.05146
G2 X135.002 Y124.988 I2.714 J-2.259 E.02512
G1 X135.002 Y121.367 E.05108
G3 X134.502 Y121.268 I-.03 J-1.157 E.00726
G3 X133.108 Y120.149 I2.197 J-4.163 E.02536
G2 X129.858 Y120.243 I-1.582 J1.564 E.05146
G3 X127.071 Y121.268 I-2.133 J-1.499 E.04456
G3 X125.678 Y120.149 I2.197 J-4.164 E.02536
G2 X122.427 Y120.243 I-1.582 J1.564 E.05146
G3 X120.998 Y121.272 I-2.714 J-2.26 E.02512
G1 X120.998 Y117.652 E.05108
G2 X122.427 Y116.896 I-.226 J-2.157 E.02337
G3 X125.125 Y115.852 I2.13 J1.495 E.04327
G2 X126.288 Y117.117 I5.489 J-3.883 E.02431
M204 S10000
G1 X120.998 Y115.573 F30000
G1 F9000
M204 S4000
G1 X120.998 Y113.842 E.02443
G2 X122.427 Y112.812 I-1.285 J-3.29 E.02512
G3 X124.665 Y112.141 I1.632 J1.377 E.03488
G3 X126.683 Y109.617 I4.713 J1.7 E.04642
G2 X125.678 Y108.686 I-62.462 J66.391 E.01934
G2 X122.892 Y109.003 I-1.193 J1.911 E.04271
G3 X121.498 Y110.122 I-3.59 J-3.045 E.02536
G3 X120.998 Y110.222 I-.471 J-1.057 E.00726
G1 X120.998 Y106.411 E.05375
G2 X122.427 Y105.382 I-1.285 J-3.289 E.02512
G3 X125.678 Y105.288 I1.669 J1.47 E.05146
G2 X127.071 Y106.407 I3.59 J-3.045 E.02536
G2 X129.858 Y105.382 I.653 J-2.524 E.04456
G1 X130.217 Y105.064 E.00676
G3 X130.092 Y104.498 I2.629 J-.874 E.00819
G1 X128.941 Y104.498 E.01624
; CHANGE_LAYER
; Z_HEIGHT: 2.12
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X130.092 Y104.498 E-.21874
G1 X130.217 Y105.064 E-.11006
G1 X130.015 Y105.242 E-.0512
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 25/105
; update layer progress
M73 L25
M991 S0 P24 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z2.64 I-1.803 J-.284 P1  F30000
G1 X124.876 Y137.835 Z2.64
G1 Z2.12
G1 E.4 F1800
; FEATURE: Inner wall
G1 F7200
M204 S4000
G1 X124.995 Y137.326 E.00738
G3 X128.422 Y134.405 I3.956 J1.17 E.06721
G1 X128.6 Y134.393 E.00251
G1 X128.95 Y134.371 E.00496
G3 X124.869 Y137.894 I0 J4.125 E.28275
M204 S250
G1 X125.299 Y137.91 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.627 Y134.81 I3.659 J.593 E.06428
G3 X131.532 Y135.835 I.316 J3.736 E.04168
G3 X125.29 Y137.969 I-2.574 J2.668 E.19903
; WIPE_START
M204 S4000
G1 X125.393 Y137.444 E-.10162
G1 X125.557 Y136.998 E-.09033
G1 X125.777 Y136.577 E-.09033
G1 X126.049 Y136.187 E-.09035
G1 X126.076 Y136.158 E-.00737
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.45 Y124.726 Z2.72 F30000
G1 X124.827 Y113.328 Z2.72
G1 Z2.12
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.877 Y112.842 E.0069
G3 X128.422 Y109.405 I4.073 J.654 E.07468
G1 X128.6 Y109.393 E.00251
G1 X128.95 Y109.371 E.00496
G3 X124.827 Y113.388 I0 J4.125 E.27575
M204 S250
G1 X125.243 Y113.368 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.299 Y112.91 E.00606
G3 X128.627 Y109.81 I3.659 J.593 E.06428
G3 X131.532 Y110.835 I.316 J3.736 E.04168
G3 X125.252 Y113.425 I-2.574 J2.668 E.19302
; WIPE_START
M204 S4000
G1 X125.299 Y112.91 E-.09825
G1 X125.393 Y112.444 E-.09024
G1 X125.557 Y111.998 E-.09033
G1 X125.777 Y111.577 E-.09033
G1 X125.81 Y111.53 E-.01085
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z2.72 F30000
G1 Z2.12
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.17 E.09837
M204 S250
G1 X135.456 Y108.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.536 J-5.174 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.818 Y104.045 E.0044
G2 X135.396 Y108.669 I5.173 J-.543 E.09231
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.075
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X131.738 Y109.975 Z2.72 F30000
G1 Z2.12
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X130.21 Y109.186 I-4.062 J5.994 E.02432
G3 X132.484 Y108.36 I1.868 J1.599 E.03569
G2 X133.573 Y109.012 I27.794 J-45.181 E.01791
G2 X135.002 Y110.113 I3.06 J-2.494 E.02568
G1 X135.002 Y113.965 E.05435
G3 X133.425 Y113.112 I.161 J-2.183 E.02607
G3 X132.763 Y115.874 I-5.077 J.243 E.0406
G3 X134.037 Y116.923 I-1.837 J3.529 E.02346
G2 X135.002 Y117.544 I2.218 J-2.388 E.01627
G1 X135.002 Y119.275 E.02443
M204 S10000
G1 X129.105 Y134.01 F30000
G1 F9000
M204 S4000
G3 X130.786 Y134.393 I-.248 J4.967 E.02446
G3 X133.108 Y135.077 I.556 J2.397 E.0357
G2 X134.502 Y136.183 I3.076 J-2.444 E.02532
M73 P55 R12
G2 X135.002 Y136.257 I.414 J-1.077 E.00719
G1 X135.002 Y139.835 E.05048
G3 X133.44 Y138.618 I1.88 J-4.025 E.02818
G2 X133.155 Y136.924 I-6.716 J.255 E.02431
; WIPE_START
G1 X133.393 Y137.782 E-.16915
G1 X133.44 Y138.618 E-.1592
G1 X133.64 Y138.802 E-.05165
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X128.413 Y145.85 Z2.72 F30000
G1 Z2.12
G1 E.4 F1800
G1 F9000
M204 S4000
G2 X129.987 Y146.569 I7.356 J-14.023 E.02442
G3 X132.644 Y145.539 I2.128 J1.547 E.04249
G3 X134.037 Y146.645 I-1.683 J3.55 E.02532
G2 X135.002 Y147.266 I2.218 J-2.388 E.01627
G1 X135.002 Y143.687 E.05048
G3 X133.573 Y142.988 I.072 J-1.957 E.02312
G2 X131.958 Y141.838 I-2.841 J2.282 E.02832
G3 X129.333 Y142.979 I-3.289 J-3.98 E.04091
G3 X126.142 Y142.988 I-1.6 J-1.486 E.05048
G2 X123.82 Y141.748 I-2.37 J1.645 E.03856
G1 X123.701 Y141.767 E.0017
G3 X122.298 Y139.385 I12.262 J-8.829 E.03906
G3 X123.356 Y138.415 I10.703 J10.612 E.02026
G3 X124.482 Y138.048 I1.333 J2.184 E.01686
G3 X125.843 Y135.248 I4.532 J.471 E.04483
G2 X122.892 Y134.615 I-1.855 J1.456 E.04621
G3 X121.498 Y135.877 I-30.825 J-32.64 E.02652
G1 X121.229 Y136.012 E.00426
G3 X121.034 Y132.544 I14.335 J-2.546 E.04913
G2 X122.427 Y131.842 I-.196 J-2.124 E.02253
G3 X124.749 Y130.602 I2.37 J1.645 E.03856
G3 X126.142 Y131.304 I-.196 J2.124 E.02253
G2 X128.464 Y132.544 I2.37 J-1.645 E.03856
G2 X129.858 Y131.842 I-.196 J-2.124 E.02253
G3 X132.18 Y130.602 I2.37 J1.645 E.03856
G3 X133.573 Y131.304 I-.196 J2.124 E.02253
G2 X135.002 Y132.405 I3.06 J-2.494 E.02568
G1 X135.002 Y128.826 E.05048
G3 X133.573 Y128.127 I.072 J-1.957 E.02312
G2 X131.251 Y126.887 I-2.37 J1.645 E.03856
G2 X129.858 Y127.589 I.196 J2.124 E.02253
G3 X127.536 Y128.828 I-2.37 J-1.645 E.03856
G3 X126.142 Y128.127 I.196 J-2.124 E.02253
G2 X123.82 Y126.887 I-2.37 J1.645 E.03856
G2 X122.427 Y127.589 I.196 J2.124 E.02253
G3 X120.998 Y128.69 I-3.06 J-2.494 E.02568
G1 X120.998 Y125.111 E.05048
G2 X122.427 Y124.411 I-.072 J-1.957 E.02312
G3 X124.749 Y123.172 I2.37 J1.645 E.03856
G3 X126.142 Y123.873 I-.196 J2.124 E.02253
G2 X128.464 Y125.113 I2.37 J-1.645 E.03856
G2 X129.858 Y124.411 I-.196 J-2.124 E.02253
G3 X132.18 Y123.172 I2.37 J1.645 E.03856
G3 X133.573 Y123.873 I-.196 J2.124 E.02253
G2 X135.002 Y124.974 I3.06 J-2.494 E.02568
G1 X135.002 Y121.396 E.05048
G3 X133.573 Y120.696 I.072 J-1.957 E.02312
G2 X131.251 Y119.456 I-2.37 J1.645 E.03856
G2 X129.858 Y120.158 I.196 J2.124 E.02253
G3 X127.536 Y121.398 I-2.37 J-1.645 E.03856
G3 X126.142 Y120.696 I.196 J-2.124 E.02253
G2 X123.82 Y119.456 I-2.37 J1.645 E.03856
G2 X122.427 Y120.158 I.196 J2.124 E.02253
G3 X120.998 Y121.259 I-3.06 J-2.494 E.02568
G1 X120.998 Y117.681 E.05048
G2 X122.427 Y116.981 I-.072 J-1.957 E.02312
G3 X124.749 Y115.741 I2.37 J1.645 E.03856
G3 X125.26 Y116.075 I.113 J.385 E.00977
G1 X125.493 Y116.368 E.00529
G2 X126.236 Y117.078 I3.511 J-2.928 E.01453
M204 S10000
G1 X120.998 Y115.56 F30000
G1 F9000
M204 S4000
G1 X120.998 Y113.829 E.02443
G2 X122.427 Y112.728 I-1.631 J-3.595 E.02568
G3 X124.661 Y112.151 I1.538 J1.342 E.0346
G3 X126.726 Y109.59 I4.723 J1.693 E.04729
G2 X125.678 Y108.608 I-27.404 J28.223 E.02026
G2 X122.892 Y109.07 I-1.097 J2.017 E.04292
G3 X121.498 Y110.176 I-3.076 J-2.444 E.02532
G3 X120.998 Y110.25 I-.414 J-1.077 E.00719
G1 X120.998 Y106.398 E.05435
G2 X122.427 Y105.297 I-1.631 J-3.595 E.02568
G3 X125.214 Y104.978 I1.578 J1.451 E.04313
G3 X126.607 Y106.239 I-29.432 J33.902 E.02652
G2 X129.393 Y105.777 I1.097 J-2.017 E.04292
G3 X130.199 Y105 I4.895 J4.269 E.01582
G3 X130.092 Y104.498 I2.333 J-.76 E.00725
G1 X128.875 Y104.498 E.01718
; CHANGE_LAYER
; Z_HEIGHT: 2.2
; LAYER_HEIGHT: 0.0800002
; WIPE_START
G1 F9000
G1 X130.092 Y104.498 E-.23132
G1 X130.199 Y105 E-.0975
G1 X130.006 Y105.187 E-.05118
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 26/105
; update layer progress
M73 L26
M991 S0 P25 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z2.72 I-1.803 J-.283 P1  F30000
G1 X124.875 Y137.837 Z2.72
G1 Z2.2
G1 E.4 F1800
; FEATURE: Inner wall
G1 F7200
M204 S4000
G1 X124.993 Y137.325 E.0074
G3 X128.422 Y134.405 I3.958 J1.173 E.06722
G1 X128.588 Y134.394 E.00234
G1 X128.95 Y134.371 E.00512
G3 X124.867 Y137.896 I0 J4.128 E.28297
M204 S250
G1 X125.298 Y137.91 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.615 Y134.811 I3.659 J.593 E.06413
G3 X131.532 Y135.835 I.327 J3.737 E.04184
G3 X125.289 Y137.969 I-2.574 J2.668 E.19903
; WIPE_START
M204 S4000
G1 X125.393 Y137.444 E-.10162
G1 X125.557 Y136.998 E-.09033
G1 X125.777 Y136.577 E-.09033
G1 X126.049 Y136.187 E-.09035
G1 X126.076 Y136.158 E-.00737
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.45 Y124.726 Z2.8 F30000
G1 X124.827 Y113.33 Z2.8
G1 Z2.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.875 Y112.841 E.00693
G3 X128.422 Y109.405 I4.075 J.658 E.07469
G1 X128.588 Y109.394 E.00234
G1 X128.95 Y109.371 E.00512
G3 X124.824 Y113.39 I0 J4.128 E.27597
M204 S250
G1 X125.243 Y113.37 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.298 Y112.91 E.00609
G3 X128.615 Y109.811 I3.659 J.593 E.06413
G3 X131.532 Y110.835 I.327 J3.737 E.04184
G3 X125.251 Y113.426 I-2.574 J2.668 E.193
; WIPE_START
M204 S4000
G1 X125.298 Y112.91 E-.0986
G1 X125.393 Y112.444 E-.09024
G1 X125.557 Y111.998 E-.09033
G1 X125.777 Y111.577 E-.09033
G1 X125.809 Y111.531 E-.0105
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z2.8 F30000
G1 Z2.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.17 E.09837
M204 S250
G1 X135.456 Y108.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.536 J-5.174 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.505 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.818 Y104.045 E.0044
G2 X135.396 Y108.669 I5.173 J-.543 E.09231
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.075
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X130.229 Y105.174 Z2.8 F30000
G1 Z2.2
G1 E.4 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.358084
G1 F7200
M204 S4000
G1 X130.501 Y105.939 E.00902
G2 X134.742 Y109.378 I5.53 J-2.485 E.06294
G1 X134.962 Y109.442 E.00255
G1 X134.986 Y109.567 E.00142
G1 X134.986 Y116.999 E.08259
M204 S10000
G1 X135.002 Y118.508 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G1 X135.002 Y117.708 E.01129
G1 X134.901 Y117.851 E.00247
G1 X134.599 Y117.756 E.00447
G1 X134.599 Y117.317 E.0062
G3 X133.158 Y115.999 I80.337 J-89.332 E.02755
G2 X133.801 Y114.159 I-3.674 J-2.317 E.02775
G1 X133.639 Y114.093 E.00246
G1 X133.828 Y114.078 E.00267
G1 X133.844 Y113.586 E.00695
G2 X134.599 Y113.961 I1.161 J-1.394 E.012
G1 X134.599 Y109.886 E.05748
G2 X134.021 Y109.589 I-.931 J1.102 E.00924
G3 X131.791 Y108.319 I3.057 J-7.961 E.03635
G2 X130.603 Y108.892 I.242 J2.02 E.01896
G2 X126.469 Y109.276 I-1.658 J4.598 E.06049
G2 X125.214 Y108.328 I-2.404 J1.879 E.02244
G2 X122.892 Y109.138 I-.429 J2.504 E.03621
G3 X121.498 Y110.235 I-2.678 J-1.969 E.02532
G3 X120.998 Y110.282 I-.357 J-1.107 E.00715
G1 X120.998 Y113.818 E.04989
G2 X122.427 Y112.639 I-2.032 J-3.919 E.02633
G3 X124.273 Y112.041 I1.418 J1.232 E.02876
G2 X124.584 Y115.726 I4.772 J1.452 E.05344
G2 X122.892 Y116.568 I.215 J2.552 E.02732
G3 X121.498 Y117.665 I-2.678 J-1.969 E.02532
G1 X121.401 Y117.676 E.00138
G1 X121.401 Y118.175 E.00704
G1 X121.324 Y118.211 E.0012
G1 X121.401 Y118.227 E.0011
G1 X121.401 Y121.032 E.03958
G2 X122.892 Y119.672 I-107.733 J-119.606 E.02847
G3 X125.678 Y120.284 I.993 J2.131 E.04325
G2 X127.071 Y121.38 I2.678 J-1.969 E.02532
G2 X129.393 Y120.571 I.429 J-2.504 E.03621
G3 X130.786 Y119.474 I2.678 J1.969 E.02532
G3 X133.108 Y120.284 I.429 J2.504 E.03621
G2 X134.502 Y121.38 I2.678 J-1.969 E.02532
G2 X135.002 Y121.428 I.357 J-1.107 E.00715
G1 X135.002 Y124.964 E.04989
G3 X133.573 Y123.785 I2.032 J-3.919 E.02633
G2 X131.251 Y123.332 I-1.468 J1.348 E.03573
G2 X129.858 Y124.5 I2.118 J3.942 E.02583
G3 X127.536 Y124.952 I-1.468 J-1.348 E.03573
G3 X126.142 Y123.785 I2.118 J-3.942 E.02583
G2 X123.82 Y123.332 I-1.468 J1.348 E.03573
G2 X122.427 Y124.5 I2.118 J3.942 E.02583
G3 X120.998 Y125.143 I-1.366 J-1.127 E.0229
G1 X120.998 Y128.679 E.04989
G2 X122.427 Y127.5 I-2.032 J-3.919 E.02633
G3 X124.749 Y127.048 I1.468 J1.348 E.03573
G3 X126.142 Y128.215 I-2.118 J3.942 E.02583
G2 X128.464 Y128.668 I1.468 J-1.348 E.03573
G2 X129.858 Y127.5 I-2.118 J-3.942 E.02583
G3 X132.18 Y127.048 I1.468 J1.348 E.03573
G3 X133.573 Y128.215 I-2.118 J3.942 E.02583
G2 X135.002 Y128.858 I1.366 J-1.127 E.0229
G1 X135.002 Y131.02 E.03051
G1 X134.599 Y131.361 E.00745
G1 X134.599 Y132.178 E.01152
G3 X133.108 Y130.818 I108.159 J-120.071 E.02847
G2 X130.322 Y131.429 I-.993 J2.131 E.04325
G3 X128.929 Y132.526 I-2.678 J-1.969 E.02532
G3 X126.607 Y131.717 I-.429 J-2.504 E.03621
G2 X125.214 Y130.62 I-2.678 J1.969 E.02532
G2 X122.892 Y131.429 I-.429 J2.504 E.03621
G3 X121.498 Y132.526 I-2.678 J-1.969 E.02532
G3 X120.998 Y132.573 I-.357 J-1.107 E.00715
G2 X121.225 Y135.991 I22.905 J.192 E.04837
G2 X122.427 Y134.93 I-2.359 J-3.883 E.02273
G3 X124.749 Y134.478 I1.468 J1.348 E.03573
G3 X125.516 Y135.003 I-.85 J2.066 E.0132
G1 X125.157 Y135.398 E.00754
G1 X125.319 Y135.856 E.00686
G2 X124.591 Y137.418 I5.777 J3.644 E.02437
G1 X124.147 Y137.555 E.00656
G2 X124.071 Y138.116 I2.13 J.573 E.008
G2 X122.631 Y139.141 I1.2 J3.21 E.02522
G2 X124.203 Y141.756 I12.577 J-5.778 E.04313
G3 X126.142 Y143.076 I-.677 J3.08 E.03392
G2 X128.706 Y143.394 I1.469 J-1.356 E.03961
G2 X132.361 Y142.01 I.225 J-4.924 E.05669
G3 X133.573 Y143.076 I-2.336 J3.877 E.0229
G2 X135.002 Y143.719 I1.366 J-1.127 E.0229
G1 X135.002 Y147.255 E.04989
G3 X133.573 Y146.076 I2.032 J-3.919 E.02633
G2 X131.251 Y145.624 I-1.468 J1.348 E.03573
G2 X130.345 Y146.27 I1.067 J2.454 E.01581
G3 X128.761 Y145.575 I4.686 J-12.843 E.02442
M204 S10000
G1 X129.129 Y143.004 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.358125
G1 F7200
M204 S4000
G1 X129.798 Y142.935 E.00747
G2 X132.138 Y141.684 I-.901 J-4.5 E.02992
M204 S10000
G1 X134.986 Y142.104 F30000
; Slow Down Start
; LINE_WIDTH: 0.357508
G1 F3000;_EXTRUDE_SET_SPEED
M204 S4000
G1 X134.986 Y131.601 E.11651
; Slow Down End
M204 S10000
G1 X129.875 Y133.694 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G3 X131.482 Y134.309 I-.618 J4.025 E.02445
G3 X133.108 Y135.145 I-.278 J2.542 E.02638
G2 X134.502 Y136.241 I2.678 J-1.969 E.02532
G1 X134.599 Y136.252 E.00138
G1 X134.599 Y139.608 E.04735
G3 X133.833 Y138.926 I2.79 J-3.907 E.0145
G2 X133.676 Y137.211 I-5.285 J-.381 E.02441
M204 S10000
G1 X133.139 Y136.832 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.360486
G1 F7200
M204 S4000
G3 X133.437 Y138.864 I-3.746 J1.587 E.02323
; WIPE_START
G1 X133.463 Y138.344 E-.09887
G1 X133.407 Y137.768 E-.10995
G1 X133.283 Y137.226 E-.1058
G1 X133.165 Y136.902 E-.06538
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X127.982 Y142.9 Z2.8 F30000
G1 Z2.2
G1 E.4 F1800
; LINE_WIDTH: 0.360209
G1 F7200
M204 S4000
G3 X127.008 Y142.564 I.583 J-3.273 E.01156
; WIPE_START
G1 X127.512 Y142.78 E-.20193
G1 X127.982 Y142.9 E-.17807
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X124.494 Y137.859 Z2.8 F30000
G1 Z2.2
G1 E.4 F1800
; LINE_WIDTH: 0.358751
G1 F7200
M204 S4000
G2 X124.942 Y140.579 I4.376 J.676 E.03121
M204 S10000
G1 X121.924 Y138.445 F30000
; LINE_WIDTH: 0.357493
G1 F7200
M204 S4000
G2 X130.085 Y146.583 I13.058 J-4.934 E.13178
; WIPE_START
G1 X129.041 Y146.152 E-.21458
G1 X128.265 Y145.756 E-.16542
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.595 Y135.486 Z2.8 F30000
G1 Z2.2
G1 E.4 F1800
; LINE_WIDTH: 0.357496
G1 F7200
M204 S4000
G1 X126.241 Y134.888 E.00977
G3 X131.027 Y134.498 I2.707 J3.651 E.05613
M204 S10000
G1 X121.014 Y121.278 F30000
; Slow Down Start
; LINE_WIDTH: 0.357528
G1 F3000;_EXTRUDE_SET_SPEED
M204 S4000
G1 X121.014 Y119.305 E.02189
; Slow Down End
M204 S10000
G1 X121.014 Y117.931 F30000
; Slow Down Start
G1 F3000;_EXTRUDE_SET_SPEED
M204 S4000
G1 X121.014 Y115.293 E.02926
; Slow Down End
M204 S10000
G1 X124.723 Y111.937 F30000
; LINE_WIDTH: 0.357514
G1 F7200
M204 S4000
G1 X124.494 Y112.769 E.00957
G2 X133.094 Y115.273 I4.454 J.725 E.14504
; WIPE_START
G1 X132.949 Y115.598 E-.06765
G1 X132.648 Y116.092 E-.10991
G1 X132.286 Y116.544 E-.10996
G1 X131.936 Y116.882 E-.09247
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.872 Y110.214 Z2.8 F30000
G1 Z2.2
G1 E.4 F1800
; LINE_WIDTH: 0.357514
G1 F7200
M204 S4000
G3 X133.407 Y112.768 I3.089 J3.276 E.1082
G3 X133.455 Y113.66 I-3.47 J.634 E.00993
; WIPE_START
G1 X133.463 Y113.344 E-.05994
G1 X133.407 Y112.768 E-.10995
G1 X133.276 Y112.205 E-.10993
G1 X133.093 Y111.71 E-.10018
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X129.302 Y104.498 Z2.8 F30000
G1 Z2.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G1 X130.092 Y104.498 E.01115
G2 X130.139 Y104.776 I1.348 J-.086 E.00399
G1 X129.781 Y104.994 E.00592
G1 X129.843 Y105.225 E.00337
G3 X127.536 Y106.57 I-2.526 J-1.68 E.03902
G3 X126.142 Y105.924 I.054 J-1.941 E.02228
G2 X124.285 Y104.612 I-3.073 J2.381 E.03256
G2 X122.427 Y105.208 I-.434 J1.839 E.02892
G3 X120.998 Y106.387 I-3.461 J-2.74 E.02633
G1 X120.998 Y108.119 E.02443
; CHANGE_LAYER
; Z_HEIGHT: 2.28
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X120.998 Y106.387 E-.32895
G1 X121.234 Y106.259 E-.05105
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 27/105
; update layer progress
M73 L27
M991 S0 P26 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z2.8 I-1.813 J.209 P1  F30000
G1 X124.875 Y137.839 Z2.8
G1 Z2.28
G1 E.4 F1800
; FEATURE: Inner wall
G1 F7200
M204 S4000
G1 X124.994 Y137.326 E.00743
G3 X128.422 Y134.405 I3.956 J1.171 E.06721
G1 X128.576 Y134.395 E.00217
G1 X128.95 Y134.371 E.00529
G3 X124.868 Y137.897 I0 J4.126 E.28276
M204 S250
G1 X125.29 Y137.908 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
M73 P56 R12
G1 F3600
M204 S2000
G3 X128.476 Y134.82 I3.66 J.589 E.06246
G1 X128.603 Y134.812 E.00167
G1 X128.95 Y134.79 E.00457
G3 X125.281 Y137.967 I0 J3.707 E.23637
; WIPE_START
M204 S4000
G1 X125.393 Y137.444 E-.10169
G1 X125.557 Y136.998 E-.09033
G1 X125.777 Y136.577 E-.09033
G1 X126.049 Y136.187 E-.09035
G1 X126.075 Y136.158 E-.00731
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.45 Y124.726 Z2.88 F30000
G1 X124.827 Y113.332 Z2.88
G1 Z2.28
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.877 Y112.842 E.00695
G3 X128.422 Y109.405 I4.073 J.655 E.07468
G1 X128.576 Y109.395 E.00217
G1 X128.95 Y109.371 E.00529
G3 X124.826 Y113.392 I0 J4.126 E.27575
M204 S250
G1 X125.243 Y113.372 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.29 Y112.908 E.00612
G3 X128.476 Y109.82 I3.66 J.589 E.06246
G1 X128.603 Y109.812 E.00167
G1 X128.95 Y109.79 E.00457
G3 X125.243 Y113.432 I0 J3.707 E.23025
; WIPE_START
M204 S4000
G1 X125.29 Y112.908 E-.09986
G1 X125.393 Y112.444 E-.09032
G1 X125.557 Y111.998 E-.09033
G1 X125.777 Y111.577 E-.09033
G1 X125.805 Y111.537 E-.00916
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z2.88 F30000
G1 Z2.28
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.536 J-5.174 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.818 Y104.045 E.0044
G2 X135.396 Y108.669 I5.174 J-.543 E.09231
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.075
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X133.82 Y113.839 Z2.88 F30000
G1 Z2.28
G1 E.4 F1800
; FEATURE: Bridge
; LINE_WIDTH: 0.4075
; LAYER_HEIGHT: 0.4
G1 F3000
M204 S4000
G1 X134.993 Y112.166 E.10857
G1 X134.993 Y111.37 E.04232
G1 X133.45 Y113.57 E.14281
G2 X133.406 Y112.835 I-2.873 J-.199 E.03922
G1 X134.993 Y110.573 E.14682
G1 X134.993 Y109.777 E.04232
G1 X133.275 Y112.226 E.159
G2 X133.083 Y111.703 I-24.383 J8.618 E.02963
G1 X134.721 Y109.369 E.15151
G1 X134.251 Y109.243 E.02588
G1 X132.847 Y111.242 E.12981
G2 X132.576 Y110.833 I-2.493 J1.359 E.02614
G1 X133.803 Y109.083 E.11357
G1 X133.747 Y109.062 E.00322
G3 X133.376 Y108.896 I.601 J-1.851 E.02163
G1 X132.274 Y110.467 E.10194
G2 X131.944 Y110.14 I-1.434 J1.115 E.02473
G1 X132.966 Y108.684 E.09453
G1 X132.582 Y108.434 E.02433
G1 X131.589 Y109.849 E.09185
G1 X131.206 Y109.599 E.02433
G1 X132.218 Y108.157 E.09362
G3 X131.871 Y107.855 I1.263 J-1.802 E.02449
G1 X130.792 Y109.393 E.0998
G2 X130.351 Y109.224 I-.874 J1.623 E.02514
G1 X131.542 Y107.527 E.11017
G1 X131.242 Y107.158 E.02527
G1 X129.881 Y109.097 E.12589
G1 X129.843 Y109.09 E.00207
G2 X129.378 Y109.019 I-.509 J1.77 E.02509
G1 X130.963 Y106.76 E.14666
G3 X130.707 Y106.328 I1.928 J-1.434 E.02672
G1 X128.833 Y108.999 E.17341
G1 X128.552 Y109.017 E.01497
G2 X128.234 Y109.056 I-.009 J1.251 E.01705
G1 X130.478 Y105.857 E.20762
G1 X130.281 Y105.342 E.02931
G1 X127.559 Y109.221 E.25179
G1 X127.361 Y109.287 E.01106
G2 X126.763 Y109.56 I2.322 J5.886 E.03499
G1 X129.42 Y105.773 E.24583
G1 X128.701 Y106.285 E.04694
G1 X128.464 Y106.338 E.01288
G1 X125.688 Y110.295 E.25684
M204 S10000
G1 X124.808 Y111.528 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.511748
; LAYER_HEIGHT: 0.08
G1 F7200
M204 S4000
G1 X125.375 Y110.667 E.01663
; LINE_WIDTH: 0.449768
G1 X125.472 Y110.544 E.00221
M204 S10000
G1 X121.61 Y112.144 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G1 X121.035 Y112.964 E.01413
G1 X121.633 Y113.383 E.0103
G3 X120.998 Y113.81 I-2.283 J-2.712 E.01081
G1 X120.998 Y110.317 E.04928
G2 X122.427 Y109.734 I.184 J-1.593 E.02272
G3 X123.82 Y108.481 I3.926 J2.966 E.02659
G3 X124.3 Y108.312 I.684 J1.171 E.00721
G1 X126.012 Y105.871 E.04207
G2 X123.356 Y104.551 I-2.445 J1.588 E.0439
G2 X121.963 Y105.641 I.964 J2.667 E.02538
G3 X120.998 Y106.379 I-2.647 J-2.458 E.01722
G1 X120.998 Y108.111 E.02443
M204 S10000
G1 X121.537 Y113.024 F30000
; FEATURE: Bridge
; LINE_WIDTH: 0.4075
; LAYER_HEIGHT: 0.4
G1 F3000
M204 S4000
G1 X126.479 Y105.982 E.45715
G1 X126.854 Y106.243 E.02431
G1 X122.028 Y113.121 E.44649
G1 X122.387 Y113.373 E.02331
G1 X121.007 Y115.34 E.12771
G1 X121.007 Y115.373 E.00175
G1 X127.301 Y106.403 E.58233
G1 X127.376 Y106.428 E.0042
G1 X127.831 Y106.443 E.02422
G1 X121.007 Y116.17 E.63138
G1 X121.007 Y116.966 E.04232
G1 X124.519 Y111.96 E.32495
G1 X124.681 Y111.986 E.0087
G1 X124.499 Y112.786 E.04356
G1 X121.007 Y117.763 E.3231
G1 X121.007 Y117.873 E.00588
G1 X121.729 Y117.53 E.04252
G1 X124.453 Y113.647 E.25203
G2 X124.528 Y114.337 I2.713 J.056 E.03699
G1 X121.059 Y119.281 E.32093
G1 X121.007 Y119.406 E.00717
G1 X121.007 Y120.152 E.03968
G1 X124.678 Y114.92 E.33968
G1 X124.65 Y115.086 E.00896
G1 X124.868 Y115.445 E.02235
G1 X121.007 Y120.949 E.35725
G1 X121.007 Y121.211 E.01391
G1 X122.035 Y120.279 E.07374
G1 X125.127 Y115.873 E.28605
G2 X125.406 Y116.272 I1.686 J-.881 E.02594
G1 X123.039 Y119.645 E.21898
G1 X123.364 Y119.546 E.01806
G1 X123.662 Y119.555 E.01581
G1 X125.714 Y116.629 E.18989
G2 X126.049 Y116.949 I8.254 J-8.313 E.02459
G1 X124.176 Y119.618 E.17325
G3 X124.629 Y119.769 I-.146 J1.189 E.02554
G1 X126.416 Y117.223 E.1653
G2 X126.809 Y117.458 I1.11 J-1.409 E.02444
G1 X125.032 Y119.991 E.1644
G3 X125.396 Y120.269 I-1.041 J1.737 E.02438
G1 X127.229 Y117.657 E.16954
G2 X127.675 Y117.817 I.844 J-1.651 E.02528
G1 X125.732 Y120.586 E.17976
G2 X126.055 Y120.923 I2.213 J-1.801 E.0248
G1 X128.152 Y117.934 E.19403
G1 X128.665 Y117.999 E.02747
G1 X126.406 Y121.219 E.20898
G2 X126.815 Y121.432 I.581 J-.613 E.02483
G1 X129.224 Y117.999 E.22286
G1 X129.84 Y117.918 E.033
G1 X127.322 Y121.506 E.23292
G1 X127.491 Y121.511 E.00896
G1 X127.953 Y121.404 E.02521
G1 X130.546 Y117.708 E.23992
G2 X131.404 Y117.282 I-1.224 J-3.54 E.05104
G1 X128.62 Y121.25 E.25758
G1 X129.287 Y121.096 E.03638
G1 X134.993 Y112.963 E.52794
G1 X134.993 Y113.759 E.04232
G1 X127.151 Y124.936 E.7255
G2 X127.579 Y125.123 I.729 J-1.081 E.02493
G1 X134.993 Y114.556 E.68596
G1 X134.993 Y115.352 E.04232
G1 X131.953 Y119.686 E.28133
G1 X132.352 Y119.914 E.02442
G1 X134.993 Y116.149 E.2444
G1 X134.993 Y116.945 E.04232
G1 X132.634 Y120.308 E.21828
M204 S10000
G1 X131.803 Y120.309 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.08
G1 F9000
M204 S4000
G1 X131.903 Y120.166 E.00247
G1 X132.885 Y120.726 E.01594
G1 X133.13 Y120.377 E.00602
G2 X134.502 Y121.443 I2.318 J-1.567 E.02492
G2 X135.002 Y121.462 I.296 J-1.152 E.00712
G1 X135.002 Y124.955 E.04928
G3 X133.573 Y123.69 I2.492 J-4.255 E.0271
G2 X131.251 Y123.342 I-1.388 J1.339 E.03561
G2 X129.858 Y124.595 I2.532 J4.218 E.02659
G3 X128.391 Y125.172 I-1.243 J-1.007 E.02325
G1 X127.997 Y125.733 E.00967
G3 X126.341 Y124.988 I1.217 J-4.922 E.02576
G1 X126.773 Y124.374 E.0106
G2 X125.678 Y123.3 I-9.678 J8.769 E.02165
G2 X123.356 Y123.629 I-.885 J2.111 E.03474
G3 X121.963 Y124.985 I-19.569 J-18.707 E.02744
G3 X120.998 Y125.178 I-.886 J-1.927 E.01401
G1 X120.998 Y128.671 E.04928
M73 P56 R11
G2 X122.427 Y127.405 I-2.493 J-4.255 E.0271
G3 X124.749 Y127.058 I1.388 J1.339 E.03561
G3 X126.142 Y128.31 I-2.532 J4.219 E.02659
G2 X127.958 Y128.832 I1.326 J-1.196 E.02808
G1 X126.88 Y131.148 E.03604
G2 X125.455 Y129.942 I-4.747 J4.167 E.02642
G1 X125.17 Y130.555 E.00953
G2 X122.892 Y131.498 I-.253 J2.612 E.03622
G3 X121.498 Y132.588 I-2.357 J-1.577 E.02538
G3 X120.998 Y132.608 I-.296 J-1.152 E.00712
G2 X121.222 Y135.972 I22.92 J.16 E.0476
G2 X122.427 Y134.836 I-2.8 J-4.176 E.02347
G3 X123.442 Y134.268 I1.36 J1.239 E.0167
G1 X122.712 Y135.838 E.02443
M204 S10000
G1 X124.488 Y137.408 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.530048
G1 F7200
M204 S4000
G1 X124.78 Y136.669 E.01329
; LINE_WIDTH: 0.445059
G3 X125.218 Y135.829 I6.825 J3.029 E.01321
M204 S10000
G1 X125.417 Y135.417 F30000
; FEATURE: Bridge
; LINE_WIDTH: 0.4075
; LAYER_HEIGHT: 0.4
G1 F3000
M204 S4000
G1 X128.646 Y128.48 E.40657
G1 X128.733 Y128.521 E.00515
G1 X129.328 Y128.099 E.03872
G1 X126.113 Y135.007 E.40486
G1 X126.254 Y134.887 E.00985
G1 X126.738 Y134.572 E.03069
G1 X126.844 Y134.521 E.00624
G1 X130.19 Y127.331 E.42139
G1 X130.489 Y127.04 E.02221
G1 X130.931 Y126.822 E.02617
G1 X127.475 Y134.249 E.4353
G3 X128.053 Y134.091 I.919 J2.223 E.03194
G1 X131.479 Y126.729 E.43149
G1 X131.88 Y126.783 E.02149
G1 X129.721 Y131.423 E.27195
G1 X129.819 Y131.38 E.00571
G1 X128.593 Y134.014 E.1544
G3 X129.104 Y134.001 I.353 J3.787 E.02717
G1 X130.452 Y131.105 E.16975
G1 X131.084 Y130.83 E.03666
G1 X129.59 Y134.041 E.18818
G1 X130.053 Y134.131 E.02505
G1 X131.717 Y130.555 E.20958
G1 X131.795 Y130.521 E.0045
G1 X132.274 Y130.442 E.02584
G1 X130.492 Y134.271 E.22445
G3 X130.822 Y134.408 I-.365 J1.35 E.01905
G1 X130.913 Y134.451 E.00533
G1 X132.755 Y130.493 E.23199
G1 X133.062 Y130.609 E.01745
G1 X133.169 Y130.687 E.00705
G1 X131.411 Y134.465 E.2214
G3 X131.868 Y134.567 I-.047 J1.284 E.02503
G1 X133.535 Y130.985 E.20993
G3 X133.879 Y131.331 I-2.617 J2.949 E.02592
G1 X132.292 Y134.74 E.19984
G1 X132.606 Y134.916 E.01913
G1 X132.683 Y134.984 E.00545
G1 X134.226 Y131.67 E.19422
G1 X134.566 Y131.968 E.02403
G1 X134.608 Y131.932 E.00296
G1 X133.039 Y135.303 E.1976
G1 X133.382 Y135.65 E.02594
G1 X134.993 Y132.189 E.20288
G1 X134.993 Y133.273 E.05761
G1 X133.222 Y137.079 E.22309
G1 X133.273 Y137.217 E.0078
G1 X133.401 Y137.779 E.03062
G1 X134.993 Y134.357 E.20055
G1 X134.993 Y135.442 E.05761
G1 X133.443 Y138.772 E.19521
G1 X133.437 Y138.957 E.00979
G1 X133.65 Y138.944 E.01131
G1 X133.796 Y139.099 E.01134
G1 X134.993 Y136.526 E.15083
G1 X134.993 Y137.61 E.05761
G1 X134.041 Y139.657 E.11996
M204 S10000
G1 X133.724 Y139.625 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.394571
; LAYER_HEIGHT: 0.08
G1 F7200
M204 S4000
G1 X133.449 Y139.368 E.00463
G1 X133.392 Y139.372 E.0007
G1 X133.208 Y140.054 E.0087
G3 X132.441 Y141.38 I-4.421 J-1.671 E.01892
G1 X132.779 Y141.572 E.00477
G1 X133.284 Y140.816 E.01118
G2 X133.694 Y139.727 I-3.754 J-2.034 E.01436
G1 X133.707 Y139.682 E.00058
M204 S10000
G1 X134.083 Y143.903 F30000
; FEATURE: Bridge
; LINE_WIDTH: 0.4075
; LAYER_HEIGHT: 0.4
G1 F3000
M204 S4000
G1 X134.993 Y141.947 E.11466
G1 X134.993 Y140.863 E.05761
G1 X133.639 Y143.773 E.17059
G1 X132.333 Y145.604 E.1195
G1 X132.284 Y145.6 E.00261
G1 X134.993 Y139.779 E.34119
G1 X134.993 Y138.694 E.05761
G1 X131.78 Y145.598 E.40462
G1 X131.237 Y145.68 E.02919
G1 X132.896 Y142.116 E.20894
G1 X132.497 Y141.889 E.02439
G1 X130.536 Y146.103 E.247
G1 X130.074 Y146.591 E.03573
G1 X129.843 Y146.508 E.01305
G1 X132.054 Y141.758 E.27839
G1 X131.873 Y141.933 E.01336
G1 X131.41 Y142.279 E.0307
G1 X131.27 Y142.357 E.00853
G1 X129.423 Y146.326 E.23261
G3 X129.004 Y146.142 I1.248 J-3.407 E.02433
G1 X130.615 Y142.68 E.2029
G3 X130.022 Y142.87 I-1.035 J-2.206 E.0332
G1 X128.596 Y145.934 E.17956
G3 X128.19 Y145.722 I1.485 J-3.332 E.02435
G1 X129.471 Y142.969 E.16131
G1 X129.21 Y143.003 E.01402
G1 X128.779 Y143.374 E.0302
G1 X127.795 Y145.488 E.1239
G3 X127.402 Y145.247 I1.727 J-3.253 E.02449
G1 X127.952 Y144.066 E.06919
G1 X127.927 Y143.036 E.05476
G1 X127.019 Y144.986 E.11431
G3 X126.64 Y144.716 I1.953 J-3.138 E.02475
G1 X127.54 Y142.782 E.11335
G1 X127.115 Y142.611 E.02435
G1 X126.269 Y144.428 E.1065
G1 X126.202 Y144.376 E.00454
G3 X125.905 Y144.127 I1.834 J-2.489 E.0206
G1 X126.386 Y143.094 E.06055
G1 X126.043 Y142.746 E.02594
G1 X125.547 Y143.811 E.06243
G3 X125.198 Y143.477 I2.486 J-2.946 E.0257
G1 X125.7 Y142.399 E.06321
G2 X125.347 Y142.073 I-2.416 J2.268 E.02554
G1 X124.854 Y143.133 E.0621
G3 X124.521 Y142.763 I2.777 J-2.831 E.02644
G1 X124.957 Y141.826 E.05493
G1 X124.743 Y141.706 E.01304
G1 X124.867 Y140.937 E.0414
G1 X124.192 Y142.386 E.08494
G1 X123.877 Y141.979 E.02734
G1 X124.745 Y140.115 E.10929
G1 X124.547 Y139.455 E.03659
M73 P57 R11
G1 X123.567 Y141.56 E.12337
G1 X123.268 Y141.119 E.02832
G1 X124.451 Y138.577 E.14901
G3 X124.487 Y137.912 I2.593 J-.194 E.03547
G1 X124.217 Y137.995 E.015
G1 X122.981 Y140.652 E.15569
G3 X122.701 Y140.169 I3.697 J-2.463 E.02969
G1 X126.692 Y131.594 E.50256
G1 X126.356 Y131.232 E.02626
G1 X122.437 Y139.651 E.49347
G3 X122.186 Y139.106 I4.208 J-2.266 E.03192
G1 X126.008 Y130.894 E.48128
G2 X125.634 Y130.614 I-1.236 J1.26 E.02492
G1 X121.829 Y138.79 E.47917
M204 S10000
G1 X126.421 Y142.39 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.582668
; LAYER_HEIGHT: 0.08
G1 F7200
M204 S4000
G1 X126.413 Y142.383 E.0002
; LINE_WIDTH: 0.536588
G1 X126.405 Y142.376 E.00018
; LINE_WIDTH: 0.589965
G3 X125.378 Y141.461 I86.086 J-97.565 E.02569
M204 S10000
G1 X128.439 Y143.005 F30000
; LINE_WIDTH: 0.527028
G1 F7200
M204 S4000
G2 X128.441 Y143.112 I-.027 J.054 E.0041
M204 S10000
G1 X131.487 Y146.089 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G3 X132.546 Y146.066 I.576 J2.154 E.01509
G1 X132.932 Y145.525 E.00938
G1 X133.108 Y145.591 E.00266
G3 X134.334 Y146.807 I-4.16 J5.419 E.02443
G1 X135.002 Y147.232 E.01116
G1 X135.002 Y145.5 E.02443
; WIPE_START
G1 X135.002 Y147.232 E-.32895
G1 X134.775 Y147.087 E-.05105
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.425 Y135.883 Z2.88 F30000
G1 X132.308 Y135.329 Z2.88
G1 Z2.28
G1 E.4 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.578548
G1 F7200
M204 S4000
G1 X132.766 Y135.825 E.01235
M204 S10000
G1 X135.002 Y130.624 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G1 X135.002 Y128.893 E.02443
G3 X133.573 Y128.31 I-.184 J-1.593 E.02272
G2 X132.226 Y127.086 I-3.917 J2.958 E.02582
G1 X131.495 Y128.656 E.02443
M204 S10000
G1 X133.478 Y114.05 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.423468
G1 F7200
M204 S4000
G2 X133.468 Y114.138 I-.025 J.042 E.00261
; CHANGE_LAYER
; Z_HEIGHT: 2.36
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F7200
G1 X133.427 Y114.138 E-.08145
G1 X133.401 Y114.094 E-.09952
G1 X133.427 Y114.05 E-.09952
G1 X133.478 Y114.05 E-.09951
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 28/105
; update layer progress
M73 L28
M991 S0 P27 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z2.88 I-1.717 J-.621 P1  F30000
G1 X124.878 Y137.842 Z2.88
G1 Z2.36
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G3 X128.422 Y134.405 I4.074 J.655 E.07467
G1 X128.564 Y134.396 E.002
G3 X130.976 Y134.902 I.374 J4.216 E.03529
G1 X131.42 Y135.191 E.00747
G3 X124.869 Y137.901 I-2.469 J3.306 E.2454
M204 S250
G1 X125.291 Y137.908 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.476 Y134.82 I3.66 J.588 E.06244
G1 X128.591 Y134.813 E.00151
G3 X130.771 Y135.267 I.347 J3.791 E.02968
G1 X131.17 Y135.526 E.00624
G3 X125.282 Y137.968 I-2.218 J2.97 E.20509
; WIPE_START
M204 S4000
G1 X125.393 Y137.444 E-.10168
G1 X125.557 Y136.998 E-.09033
G1 X125.777 Y136.577 E-.09033
G1 X126.049 Y136.187 E-.09035
G1 X126.075 Y136.158 E-.00732
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.45 Y124.726 Z2.96 F30000
G1 X124.827 Y113.334 Z2.96
G1 Z2.36
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.878 Y112.842 E.00698
G3 X128.422 Y109.405 I4.074 J.655 E.07467
G1 X128.564 Y109.396 E.002
G3 X130.976 Y109.902 I.374 J4.216 E.03529
G1 X131.42 Y110.191 E.00747
G3 X124.827 Y113.394 I-2.469 J3.306 E.23841
M204 S250
G1 X125.243 Y113.374 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.291 Y112.908 E.00615
G3 X128.476 Y109.82 I3.66 J.588 E.06244
G1 X128.591 Y109.813 E.00151
G3 X130.771 Y110.267 I.347 J3.792 E.02968
G1 X131.17 Y110.526 E.00624
G3 X125.245 Y113.433 I-2.218 J2.97 E.19896
; WIPE_START
M204 S4000
G1 X125.291 Y112.908 E-.10004
G1 X125.393 Y112.444 E-.09031
G1 X125.557 Y111.998 E-.09033
G1 X125.777 Y111.577 E-.09033
G1 X125.804 Y111.538 E-.009
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z2.96 F30000
G1 Z2.36
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.675 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.545 J-5.176 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.505 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.713 E.13906
G2 X135.397 Y108.668 I5.2 J-.214 E.09658
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X133.294 Y118.409 Z2.96 F30000
G1 Z2.36
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X134.428 Y117.108 I-3.902 J-4.545 E.02443
G2 X135.002 Y117.52 I2.482 J-2.857 E.00998
G1 X135.002 Y119.251 E.02443
M204 S10000
G1 X128.237 Y119.601 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G2 X134.323 Y116.472 I.689 J-6.143 E.09522
G1 X134.511 Y116.348 E.00295
G1 X134.626 Y116.334 E.00152
G1 X134.954 Y116.389 E.00437
G1 X134.954 Y109.448 E.09112
G1 X134.142 Y109.254 E.01097
G3 X131.293 Y107.284 I1.896 J-5.785 E.04611
G1 X131.1 Y107.556 E.00439
G1 X130.865 Y107.653 E.00334
G2 X127.036 Y107.664 I-1.897 J6.196 E.05104
G2 X123.461 Y116.248 I1.931 J5.841 E.13843
G1 X123.844 Y116.913 E.01007
G2 X128.178 Y119.591 I5.123 J-3.445 E.06895
M204 S10000
G1 X128.303 Y119.203 F30000
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G2 X133.978 Y116.264 I.625 J-5.742 E.08893
G1 X134.25 Y116.024 E.00475
G1 X134.552 Y115.954 E.00407
G1 X134.552 Y114.676 E.01679
; LINE_WIDTH: 0.439616
G1 X134.532 Y114.576 E.0014
; LINE_WIDTH: 0.478851
G1 X134.512 Y114.477 E.00153
; LINE_WIDTH: 0.518086
G1 X134.493 Y114.377 E.00166
; LINE_WIDTH: 0.560372
G1 X134.473 Y114.277 E.0018
G2 X134.474 Y112.714 I-20.028 J-.799 E.02768
; LINE_WIDTH: 0.554862
G1 X134.494 Y112.544 E.003
; LINE_WIDTH: 0.516329
G1 X134.513 Y112.374 E.00279
; LINE_WIDTH: 0.477797
G1 X134.532 Y112.204 E.00257
; LINE_WIDTH: 0.420125
G1 X134.552 Y112.034 E.00225
G1 X134.552 Y109.781 E.02959
G3 X131.291 Y107.9 I1.531 J-6.423 E.05014
G1 X131.033 Y108.029 E.00379
G1 X130.766 Y108.049 E.00351
G2 X123.22 Y113.163 I-1.793 J5.48 E.13807
G2 X128.244 Y119.193 I5.741 J.325 E.11346
M204 S10000
G1 X128.419 Y118.414 F30000
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G3 X125.177 Y110.305 I.535 J-4.916 E.14052
G3 X133.075 Y110.776 I3.772 J3.205 E.12037
G1 X133.46 Y111.461 E.01032
G1 X133.684 Y112.055 E.00833
; LINE_WIDTH: 0.440507
G1 X133.74 Y112.204 E.00221
; LINE_WIDTH: 0.481524
G1 X133.797 Y112.354 E.00242
; LINE_WIDTH: 0.522542
G1 X133.853 Y112.504 E.00264
; LINE_WIDTH: 0.560017
G1 X133.91 Y112.654 E.00283
G3 X133.917 Y114.233 I-7.57 J.824 E.02799
; LINE_WIDTH: 0.557321
G1 X133.84 Y114.468 E.00436
; LINE_WIDTH: 0.518086
G1 X133.763 Y114.703 E.00404
; LINE_WIDTH: 0.478851
G1 X133.685 Y114.938 E.00372
; LINE_WIDTH: 0.420714
G3 X128.479 Y118.417 I-4.736 J-1.453 E.08916
M204 S10000
G1 X128.672 Y118.038 F30000
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G3 X132.786 Y111.066 I.281 J-4.534 E.24357
G1 X133.103 Y111.648 E.0087
G3 X128.732 Y118.038 I-4.152 J1.85 E.12165
; WIPE_START
G1 X129.255 Y118.037 E-.09929
G1 X129.891 Y117.945 E-.12216
G1 X130.395 Y117.811 E-.09917
G1 X130.685 Y117.693 E-.05937
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X134.16 Y114.676 Z2.96 F30000
G1 Z2.36
G1 E.4 F1800
; LINE_WIDTH: 0.420316
G1 F9000
M204 S4000
G1 X134.137 Y114.834 E.0021
; LINE_WIDTH: 0.465251
G1 X134.115 Y114.993 E.00234
; LINE_WIDTH: 0.510186
G1 X134.092 Y115.151 E.00257
; LINE_WIDTH: 0.555121
G1 X134.07 Y115.31 E.00281
; LINE_WIDTH: 0.600343
G1 X134.047 Y115.429 E.0023
; LINE_WIDTH: 0.645853
G1 X134.024 Y115.547 E.00248
; LINE_WIDTH: 0.646715
G1 X133.963 Y115.627 E.00207
; LINE_WIDTH: 0.602928
G1 X133.902 Y115.708 E.00192
; LINE_WIDTH: 0.559141
G1 X133.842 Y115.788 E.00178
; LINE_WIDTH: 0.515355
G1 X133.781 Y115.868 E.00164
; LINE_WIDTH: 0.471568
G1 X133.72 Y115.948 E.00149
; LINE_WIDTH: 0.409356
G1 X133.659 Y116.029 E.00129
G3 X130.587 Y108.417 I-4.704 J-2.527 E.30924
; LINE_WIDTH: 0.433518
G1 X130.706 Y108.438 E.00164
; LINE_WIDTH: 0.479938
G1 X130.826 Y108.459 E.00183
; LINE_WIDTH: 0.526358
G1 X130.945 Y108.479 E.00201
; LINE_WIDTH: 0.572778
G1 X131.064 Y108.5 E.00219
; LINE_WIDTH: 0.619198
G1 X131.184 Y108.521 E.00238
; LINE_WIDTH: 0.618185
G1 X131.34 Y108.626 E.0037
; LINE_WIDTH: 0.569738
G1 X131.497 Y108.731 E.0034
; LINE_WIDTH: 0.521291
G1 X131.653 Y108.837 E.0031
; LINE_WIDTH: 0.482702
G3 X132.493 Y109.438 I-14.881 J21.68 E.01567
M204 S10000
G1 X134.149 Y112.259 F30000
; LINE_WIDTH: 0.422513
G1 F9000
M204 S4000
G1 X134.149 Y110.09 E.02866
G3 X132.818 Y109.575 I2.308 J-7.943 E.01887
; LINE_WIDTH: 0.464448
G1 X132.68 Y109.524 E.00215
; LINE_WIDTH: 0.501328
G1 X132.541 Y109.473 E.00233
; LINE_WIDTH: 0.494826
G1 X132.759 Y109.729 E.00522
; LINE_WIDTH: 0.422925
G3 X133.405 Y110.546 I-7.362 J6.489 E.01378
G1 X133.817 Y111.275 E.01108
G1 X134.062 Y111.916 E.00907
G1 X134.134 Y112.201 E.00389
M204 S10000
G1 X133.786 Y110.344 F30000
; LINE_WIDTH: 0.385908
G1 F9000
M204 S4000
G1 X133.717 Y110.384 E.00096
G1 X133.774 Y110.417 E.00079
; WIPE_START
G1 X133.717 Y110.384 E-.17188
G1 X133.786 Y110.344 E-.20812
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X122.509 Y108.37 Z2.96 F30000
G1 X120.998 Y108.105 Z2.96
G1 Z2.36
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G1 X120.998 Y106.374 E.02443
G2 X121.498 Y106.045 I-.54 J-1.365 E.00851
G3 X122.892 Y104.628 I5.408 J3.926 E.02813
G3 X125.214 Y105.088 I.764 J2.235 E.03498
G2 X126.607 Y106.504 I5.408 J-3.926 E.02813
G2 X128.929 Y106.045 I.766 J-2.228 E.03499
G1 X129.858 Y105.011 E.0196
G1 X130.14 Y104.778 E.00516
G2 X131.058 Y106.891 I7.769 J-2.121 E.03261
G1 X130.829 Y107.22 E.00566
G2 X125.09 Y108.199 I-1.877 J6.304 E.08508
G2 X123.356 Y108.803 I-.092 J2.529 E.02651
G3 X121.963 Y110.219 I-5.408 J-3.926 E.02813
G3 X120.998 Y110.355 I-.766 J-1.951 E.01387
G1 X120.998 Y113.804 E.04866
G2 X121.498 Y113.475 I-.54 J-1.365 E.00851
G1 X122.476 Y112.426 E.02023
G2 X123.117 Y116.499 I6.641 J1.042 E.05912
G3 X121.963 Y117.65 I-4.404 J-3.264 E.02308
G3 X120.998 Y117.785 I-.766 J-1.951 E.01387
G1 X120.998 Y121.235 E.04866
G2 X121.498 Y120.906 I-.54 J-1.365 E.00851
G3 X122.892 Y119.489 I5.408 J3.926 E.02813
G3 X125.214 Y119.949 I.766 J2.228 E.03499
G2 X126.607 Y121.365 I5.408 J-3.926 E.02813
G2 X128.929 Y120.906 I.766 J-2.228 E.03499
G1 X129.731 Y120.013 E.01693
G2 X131.724 Y119.447 I-.744 J-6.415 E.02936
G3 X132.644 Y119.949 I-.744 J2.458 E.01488
G2 X134.037 Y121.365 I5.409 J-3.927 E.02813
G2 X135.002 Y121.501 I.766 J-1.952 E.01387
G1 X135.002 Y124.95 E.04866
G3 X134.502 Y124.621 I.54 J-1.366 E.00851
G2 X133.108 Y123.204 I-5.408 J3.926 E.02813
G2 X130.786 Y123.664 I-.766 J2.228 E.03499
G3 X129.393 Y125.08 I-5.408 J-3.926 E.02813
G3 X127.071 Y124.621 I-.766 J-2.228 E.03499
G2 X125.678 Y123.204 I-5.408 J3.926 E.02813
G2 X123.356 Y123.664 I-.766 J2.228 E.03499
G3 X121.963 Y125.08 I-5.408 J-3.926 E.02813
G3 X120.998 Y125.216 I-.766 J-1.952 E.01387
G1 X120.998 Y128.665 E.04866
G2 X121.498 Y128.336 I-.54 J-1.365 E.00851
G3 X122.892 Y126.92 I5.408 J3.926 E.02813
G3 X125.214 Y127.379 I.766 J2.228 E.03499
G2 X126.607 Y128.796 I5.408 J-3.926 E.02813
G2 X128.929 Y128.336 I.766 J-2.228 E.03499
G3 X130.322 Y126.92 I5.409 J3.927 E.02813
G3 X132.644 Y127.379 I.766 J2.228 E.03499
G2 X134.037 Y128.796 I5.409 J-3.927 E.02813
G2 X135.002 Y128.931 I.766 J-1.952 E.01387
G1 X135.002 Y132.381 E.04866
G3 X134.502 Y132.051 I.54 J-1.365 E.00851
G2 X133.108 Y130.635 I-5.408 J3.926 E.02813
G2 X130.786 Y131.094 I-.766 J2.228 E.03499
G1 X129.952 Y132.023 E.01761
G2 X127.248 Y132.171 I-1.001 J6.488 E.03848
G1 X127.071 Y132.051 E.00301
G2 X125.678 Y130.635 I-5.408 J3.926 E.02813
G2 X123.356 Y131.094 I-.766 J2.228 E.03499
G3 X121.963 Y132.511 I-5.408 J-3.926 E.02813
G3 X120.998 Y132.646 I-.766 J-1.952 E.01387
G2 X121.22 Y135.955 I22.933 J.124 E.04682
G1 X121.498 Y135.767 E.00475
G3 X122.892 Y134.35 I5.408 J3.926 E.02813
G3 X123.962 Y134.237 I.729 J1.771 E.01539
G1 X123.956 Y134.242 E.00011
G2 X123.03 Y135.689 I5.471 J4.523 E.0243
; WIPE_START
G1 X123.512 Y134.827 E-.1877
G1 X123.956 Y134.242 E-.13954
G1 X123.962 Y134.237 E-.00147
G1 X123.692 Y134.223 E-.05129
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X128.108 Y144.786 Z2.96 F30000
G1 X128.591 Y145.941 Z2.96
G1 Z2.36
G1 E.4 F1800
G1 F9000
M204 S4000
G2 X130.174 Y146.637 I6.456 J-12.543 E.02442
G1 X130.786 Y145.955 E.01292
G3 X133.108 Y145.496 I1.556 J1.768 E.03499
G3 X134.502 Y146.912 I-4.015 J5.343 E.02813
G2 X135.002 Y147.242 I1.041 J-1.036 E.00851
G1 X135.002 Y143.792 E.04866
G3 X133.516 Y143.21 I-.231 J-1.599 E.02355
G3 X132.126 Y144.233 I-4.206 J-4.257 E.02443
M204 S10000
G1 X134.954 Y135.603 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G1 X134.631 Y135.665 E.00433
G1 X134.394 Y135.598 E.00323
G2 X132.159 Y133.262 I-6.046 J3.548 E.04284
G2 X125.36 Y133.521 I-3.204 J5.27 E.09463
G1 X124.762 Y134.007 E.01012
G2 X122.814 Y138.832 I4.258 J4.524 E.07049
G1 X122.708 Y139.042 E.00309
G3 X122.275 Y139.213 I-.688 J-1.11 E.00613
G2 X126.979 Y144.9 I12.63 J-5.656 E.0981
G1 X127.151 Y144.6 E.00455
G1 X127.385 Y144.46 E.00358
G1 X128.237 Y144.601 E.01134
G2 X134.323 Y141.472 I.689 J-6.143 E.09522
G1 X134.511 Y141.348 E.00295
G1 X134.626 Y141.334 E.00152
G1 X134.954 Y141.389 E.00437
G1 X134.954 Y135.663 E.07517
M204 S10000
G1 X134.552 Y136.043 F30000
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G1 X134.244 Y135.974 E.00414
G1 X134.016 Y135.792 E.00382
G2 X126.089 Y133.528 I-5.069 J2.737 E.12064
G2 X123.217 Y138.832 I2.891 J4.995 E.08333
G1 X123.199 Y138.979 E.00193
G1 X123.031 Y139.283 E.00457
G1 X122.82 Y139.43 E.00337
G2 X126.883 Y144.328 I11.773 J-5.632 E.08441
G1 X127.097 Y144.14 E.00373
G1 X127.366 Y144.055 E.0037
G2 X128.523 Y144.218 I4.252 J-26.054 E.01534
G2 X133.978 Y141.264 I.419 J-5.74 E.08603
G1 X134.25 Y141.024 E.00475
G1 X134.552 Y140.954 E.00407
G1 X134.552 Y136.103 E.0637
; WIPE_START
G1 X134.552 Y138.103 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.593 Y141.566 Z2.96 F30000
G1 Z2.36
G1 E.4 F1800
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G3 X129.891 Y142.945 I3.353 J-3.064 E.31267
G3 X125.636 Y141.608 I-.939 J-4.45 E.0612
M204 S10000
G1 X125.313 Y141.856 F30000
G1 F7200
M204 S4000
G3 X124.358 Y140.333 I4.085 J-3.622 E.0237
G1 X124.134 Y139.639 E.00958
G3 X133.529 Y136.635 I4.816 J-1.133 E.19387
G3 X125.356 Y141.897 I-4.582 J1.862 E.17984
M204 S10000
G1 X125.977 Y143.001 F30000
; LINE_WIDTH: 0.483388
G1 F7200
M204 S4000
G1 X125.754 Y142.809 E.00448
; LINE_WIDTH: 0.440708
G1 X125.531 Y142.616 E.00407
; LINE_WIDTH: 0.406358
G1 X125.291 Y142.371 E.00435
; LINE_WIDTH: 0.372306
G3 X124.618 Y141.598 I3.987 J-4.149 E.01187
; LINE_WIDTH: 0.383123
G1 X124.426 Y141.316 E.00408
; LINE_WIDTH: 0.410953
G1 X124.234 Y141.033 E.00439
; LINE_WIDTH: 0.449448
G1 X124.088 Y140.775 E.00418
; LINE_WIDTH: 0.498608
G1 X123.943 Y140.517 E.00465
; LINE_WIDTH: 0.528818
G1 X123.926 Y140.485 E.0006
M204 S10000
G1 X123.615 Y138.963 F30000
; LINE_WIDTH: 0.409367
G1 F7200
M204 S4000
G3 X124.234 Y135.994 I5.71 J-.359 E.03923
G3 X133.637 Y135.941 I4.716 J2.505 E.14702
; LINE_WIDTH: 0.431581
G1 X133.714 Y136.047 E.00177
; LINE_WIDTH: 0.475126
G1 X133.792 Y136.153 E.00196
; LINE_WIDTH: 0.518671
G1 X133.869 Y136.259 E.00214
; LINE_WIDTH: 0.562216
G1 X133.946 Y136.365 E.00233
; LINE_WIDTH: 0.605248
G1 X133.985 Y136.409 E.00113
; LINE_WIDTH: 0.647768
G1 X134.024 Y136.453 E.00121
; LINE_WIDTH: 0.644251
G1 X134.049 Y136.598 E.00301
; LINE_WIDTH: 0.594696
G1 X134.074 Y136.743 E.00277
; LINE_WIDTH: 0.545141
G1 X134.099 Y136.888 E.00253
; LINE_WIDTH: 0.495586
G1 X134.123 Y137.034 E.0023
; LINE_WIDTH: 0.449891
G1 X134.144 Y137.219 E.00263
; LINE_WIDTH: 0.408058
G1 X134.165 Y137.405 E.00238
; LINE_WIDTH: 0.366225
G1 X134.186 Y137.591 E.00213
; LINE_WIDTH: 0.326943
G1 X134.204 Y137.931 E.00344
; LINE_WIDTH: 0.282662
G3 X134.216 Y138.947 I-7.89 J.597 E.0088
; LINE_WIDTH: 0.302715
G1 X134.199 Y139.173 E.00211
; LINE_WIDTH: 0.336408
G1 X134.182 Y139.399 E.00236
; LINE_WIDTH: 0.370101
G1 X134.165 Y139.625 E.00261
; LINE_WIDTH: 0.410778
G1 X134.141 Y139.796 E.00222
; LINE_WIDTH: 0.458438
G1 X134.118 Y139.967 E.00249
; LINE_WIDTH: 0.506098
G1 X134.094 Y140.139 E.00275
; LINE_WIDTH: 0.553758
G1 X134.07 Y140.31 E.00302
; LINE_WIDTH: 0.600343
G1 X134.047 Y140.429 E.0023
; LINE_WIDTH: 0.645853
G1 X134.024 Y140.547 E.00248
; LINE_WIDTH: 0.646715
G1 X133.963 Y140.627 E.00207
; LINE_WIDTH: 0.602928
G1 X133.902 Y140.708 E.00192
; LINE_WIDTH: 0.559141
G1 X133.842 Y140.788 E.00178
; LINE_WIDTH: 0.515355
G1 X133.781 Y140.868 E.00164
; LINE_WIDTH: 0.471568
G1 X133.72 Y140.948 E.00149
; LINE_WIDTH: 0.409898
G1 X133.659 Y141.029 E.00129
G3 X127.745 Y143.702 I-4.716 J-2.554 E.08922
M204 S10000
G1 X125.977 Y143.001 F30000
; LINE_WIDTH: 0.485396
G1 F7200
M204 S4000
G1 X126.128 Y143.163 E.00338
; LINE_WIDTH: 0.446733
G1 X126.28 Y143.324 E.0031
; LINE_WIDTH: 0.393933
G1 X126.432 Y143.486 E.00272
G1 X126.88 Y143.843 E.00704
G3 X127.687 Y143.687 I.594 J.911 E.01034
G3 X126.578 Y143.28 I1.833 J-6.693 E.01452
; LINE_WIDTH: 0.410138
G1 X126.325 Y143.161 E.00358
; LINE_WIDTH: 0.452938
G1 X126.072 Y143.043 E.00397
; LINE_WIDTH: 0.489533
G1 X126.032 Y143.026 E.00068
M204 S10000
G1 X123.615 Y138.963 F30000
; LINE_WIDTH: 0.399296
G1 F7200
M204 S4000
G1 X123.409 Y139.425 E.0063
G1 X123.31 Y139.537 E.00185
G1 X123.483 Y139.871 E.00469
; LINE_WIDTH: 0.413978
G1 X123.645 Y140.099 E.00362
; LINE_WIDTH: 0.461198
G1 X123.807 Y140.326 E.00405
; LINE_WIDTH: 0.509628
G1 X123.899 Y140.432 E.00224
; LINE_WIDTH: 0.510435
G1 X123.853 Y140.204 E.00373
; LINE_WIDTH: 0.462408
G1 X123.808 Y139.977 E.00337
; LINE_WIDTH: 0.406886
G3 X123.624 Y139.022 I55.491 J-11.169 E.01235
; CHANGE_LAYER
; Z_HEIGHT: 2.44
; LAYER_HEIGHT: 0.0800002
; WIPE_START
G1 F7200
G1 X123.808 Y139.977 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 29/105
; update layer progress
M73 L29
M991 S0 P28 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z2.96 I1.632 J.818 P1  F30000
G1 X124.877 Y137.842 Z2.96
G1 Z2.44
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G3 X128.422 Y134.405 I4.073 J.654 E.07468
G1 X128.552 Y134.396 E.00183
G1 X128.95 Y134.371 E.00563
G3 X124.868 Y137.901 I0 J4.125 E.28265
M204 S250
G1 X125.29 Y137.908 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.476 Y134.82 I3.66 J.588 E.06245
G1 X128.579 Y134.813 E.00135
G1 X128.95 Y134.79 E.00489
G3 X125.281 Y137.968 I0 J3.707 E.23631
; WIPE_START
M204 S4000
G1 X125.393 Y137.444 E-.10167
G1 X125.557 Y136.998 E-.09034
G1 X125.777 Y136.577 E-.09032
G1 X126.049 Y136.187 E-.09035
M73 P58 R11
G1 X126.075 Y136.158 E-.00731
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.45 Y124.726 Z3.04 F30000
G1 X124.826 Y113.336 Z3.04
G1 Z2.44
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.877 Y112.841 E.00701
G3 X128.422 Y109.405 I4.073 J.655 E.07468
G1 X128.552 Y109.396 E.00183
G1 X128.95 Y109.371 E.00563
G3 X124.826 Y113.396 I0 J4.126 E.27571
M204 S250
G1 X125.242 Y113.376 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.29 Y112.908 E.00617
G3 X128.476 Y109.82 I3.661 J.589 E.06246
G1 X128.579 Y109.813 E.00135
G1 X128.95 Y109.79 E.00489
G3 X125.243 Y113.436 I0 J3.708 E.23022
; WIPE_START
M204 S4000
G1 X125.29 Y112.908 E-.10058
G1 X125.393 Y112.444 E-.09031
G1 X125.557 Y111.998 E-.09034
G1 X125.777 Y111.577 E-.09032
G1 X125.803 Y111.54 E-.00844
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z3.04 F30000
G1 Z2.44
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.675 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.545 J-5.176 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.72 E.13907
G2 X135.397 Y108.668 I5.2 J-.221 E.09649
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X134.954 Y109.652 Z3.04 F30000
G1 Z2.44
G1 E.4 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G1 X134.954 Y109.448 E.00268
G1 X134.142 Y109.254 E.01097
G3 X131.293 Y107.284 I1.896 J-5.785 E.04611
G1 X131.1 Y107.556 E.00439
G1 X130.865 Y107.653 E.00334
G2 X127.036 Y107.664 I-1.897 J6.196 E.05104
G2 X123.461 Y116.248 I1.931 J5.841 E.13843
G1 X123.844 Y116.913 E.01007
G2 X134.323 Y116.472 I5.105 J-3.429 E.16494
G1 X134.511 Y116.348 E.00295
G1 X134.626 Y116.334 E.00152
G1 X134.954 Y116.389 E.00437
G1 X134.954 Y109.712 E.08766
M204 S10000
G1 X134.552 Y109.781 F30000
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G3 X131.291 Y107.9 I1.531 J-6.423 E.05012
G1 X131.033 Y108.029 E.00379
G1 X130.766 Y108.049 E.00351
G2 X123.22 Y113.163 I-1.793 J5.479 E.13803
G2 X133.978 Y116.264 I5.732 J.326 E.20308
G1 X134.25 Y116.024 E.00475
G1 X134.552 Y115.954 E.00407
G1 X134.552 Y114.676 E.01679
; LINE_WIDTH: 0.439616
G1 X134.532 Y114.576 E.0014
; LINE_WIDTH: 0.478851
G1 X134.512 Y114.477 E.00153
; LINE_WIDTH: 0.518086
G1 X134.493 Y114.377 E.00166
; LINE_WIDTH: 0.560372
G1 X134.473 Y114.277 E.0018
G2 X134.474 Y112.714 I-20.026 J-.799 E.02768
; LINE_WIDTH: 0.554862
G1 X134.494 Y112.544 E.003
; LINE_WIDTH: 0.516329
G1 X134.513 Y112.374 E.00279
; LINE_WIDTH: 0.477797
G1 X134.532 Y112.204 E.00257
; LINE_WIDTH: 0.421394
G1 X134.552 Y112.034 E.00226
G1 X134.552 Y109.841 E.02889
M204 S10000
G1 X129.539 Y108.991 F30000
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G3 X129.891 Y117.945 I-.594 J4.507 E.16721
G3 X124.717 Y115.149 I-.927 J-4.47 E.08391
G1 X124.52 Y114.524 E.0086
G3 X129.479 Y108.986 I4.444 J-1.01 E.11414
M204 S10000
G1 X129.604 Y108.594 F30000
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G3 X133.075 Y110.776 I-.701 J4.965 E.05546
G1 X133.46 Y111.461 E.01032
G1 X133.684 Y112.055 E.00833
; LINE_WIDTH: 0.440507
G1 X133.74 Y112.205 E.00221
; LINE_WIDTH: 0.481524
G1 X133.797 Y112.354 E.00242
; LINE_WIDTH: 0.522542
G1 X133.853 Y112.504 E.00264
; LINE_WIDTH: 0.560017
G1 X133.91 Y112.654 E.00283
G3 X133.917 Y114.233 I-7.569 J.824 E.02799
; LINE_WIDTH: 0.557321
G1 X133.84 Y114.468 E.00436
; LINE_WIDTH: 0.518086
G1 X133.763 Y114.703 E.00404
; LINE_WIDTH: 0.478851
G1 X133.685 Y114.938 E.00372
; LINE_WIDTH: 0.420215
G3 X125.177 Y110.305 I-4.73 J-1.442 E.23043
G3 X129.545 Y108.588 I3.79 J3.227 E.06421
M204 S10000
G1 X134.149 Y110.09 F30000
; LINE_WIDTH: 0.42633
G1 F7200
M204 S4000
G3 X132.818 Y109.575 I2.307 J-7.94 E.01905
; LINE_WIDTH: 0.464428
G1 X132.68 Y109.524 E.00215
; LINE_WIDTH: 0.501308
G1 X132.541 Y109.473 E.00233
; LINE_WIDTH: 0.494811
G1 X132.759 Y109.729 E.00522
; LINE_WIDTH: 0.421662
G3 X133.405 Y110.546 I-7.371 J6.497 E.01374
G1 X133.817 Y111.275 E.01104
G1 X134.062 Y111.916 E.00904
G1 X134.149 Y112.259 E.00467
G1 X134.149 Y110.15 E.02781
M204 S10000
G1 X133.786 Y110.344 F30000
; LINE_WIDTH: 0.385928
G1 F7200
M204 S4000
G1 X133.717 Y110.384 E.00096
G1 X133.774 Y110.417 E.00079
M204 S10000
G1 X134.16 Y114.676 F30000
; LINE_WIDTH: 0.420316
G1 F7200
M204 S4000
G1 X134.137 Y114.834 E.0021
; LINE_WIDTH: 0.465251
G1 X134.115 Y114.993 E.00234
; LINE_WIDTH: 0.510186
G1 X134.092 Y115.151 E.00257
; LINE_WIDTH: 0.555121
G1 X134.07 Y115.31 E.00281
; LINE_WIDTH: 0.600343
G1 X134.047 Y115.429 E.0023
; LINE_WIDTH: 0.645853
G1 X134.024 Y115.547 E.00248
; LINE_WIDTH: 0.646715
G1 X133.963 Y115.627 E.00207
; LINE_WIDTH: 0.602928
G1 X133.902 Y115.708 E.00192
; LINE_WIDTH: 0.559141
G1 X133.842 Y115.788 E.00178
; LINE_WIDTH: 0.515355
G1 X133.781 Y115.868 E.00164
; LINE_WIDTH: 0.471568
G1 X133.72 Y115.948 E.00149
; LINE_WIDTH: 0.409358
G1 X133.659 Y116.029 E.00129
G3 X130.587 Y108.417 I-4.704 J-2.527 E.30925
; LINE_WIDTH: 0.433518
G1 X130.706 Y108.438 E.00164
; LINE_WIDTH: 0.479938
G1 X130.826 Y108.459 E.00183
; LINE_WIDTH: 0.526358
G1 X130.945 Y108.479 E.00201
; LINE_WIDTH: 0.572778
G1 X131.064 Y108.5 E.00219
; LINE_WIDTH: 0.619198
G1 X131.184 Y108.521 E.00238
; LINE_WIDTH: 0.618178
G1 X131.34 Y108.626 E.0037
; LINE_WIDTH: 0.569718
G1 X131.497 Y108.731 E.0034
; LINE_WIDTH: 0.521258
G1 X131.653 Y108.837 E.0031
; LINE_WIDTH: 0.482687
G3 X132.493 Y109.438 I-14.861 J21.653 E.01567
; WIPE_START
G1 X131.653 Y108.837 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X133.315 Y118.391 Z3.04 F30000
G1 Z2.44
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X134.442 Y117.085 I-3.903 J-4.505 E.02443
G2 X135.002 Y117.517 I2.896 J-3.172 E.00999
G1 X135.002 Y119.248 E.02443
M204 S10000
G1 X134.954 Y135.603 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G1 X134.631 Y135.665 E.00433
G1 X134.394 Y135.598 E.00323
G2 X132.159 Y133.262 I-6.046 J3.548 E.04284
G2 X125.36 Y133.521 I-3.204 J5.27 E.09463
G1 X124.762 Y134.007 E.01012
G2 X122.814 Y138.832 I4.258 J4.524 E.07049
G1 X122.708 Y139.042 E.00309
G3 X122.275 Y139.213 I-.688 J-1.11 E.00613
G2 X126.979 Y144.9 I12.63 J-5.656 E.0981
G1 X127.151 Y144.6 E.00455
G1 X127.385 Y144.46 E.00358
G1 X128.237 Y144.601 E.01134
G2 X134.323 Y141.472 I.689 J-6.143 E.09522
G1 X134.511 Y141.348 E.00295
G1 X134.626 Y141.334 E.00152
G1 X134.954 Y141.389 E.00437
G1 X134.954 Y135.663 E.07517
M204 S10000
G1 X134.552 Y136.043 F30000
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G1 X134.244 Y135.974 E.00414
G1 X134.016 Y135.792 E.00382
G2 X126.089 Y133.528 I-5.069 J2.737 E.12064
G2 X123.217 Y138.832 I2.891 J4.995 E.08333
G1 X123.199 Y138.979 E.00193
G1 X123.031 Y139.283 E.00457
G1 X122.82 Y139.43 E.00337
G2 X126.883 Y144.328 I11.773 J-5.632 E.08441
G1 X127.097 Y144.14 E.00373
G1 X127.366 Y144.055 E.0037
G2 X128.523 Y144.218 I4.253 J-26.057 E.01534
G2 X133.978 Y141.264 I.419 J-5.74 E.08603
G1 X134.25 Y141.024 E.00475
G1 X134.552 Y140.954 E.00407
G1 X134.552 Y136.103 E.0637
; WIPE_START
G1 X134.552 Y138.103 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.593 Y141.566 Z3.04 F30000
G1 Z2.44
G1 E.4 F1800
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G3 X129.891 Y142.945 I3.353 J-3.064 E.31267
G3 X125.636 Y141.608 I-.939 J-4.45 E.0612
M204 S10000
G1 X125.313 Y141.856 F30000
G1 F7200
M204 S4000
G3 X124.358 Y140.333 I4.084 J-3.621 E.0237
G1 X124.134 Y139.639 E.00958
G3 X133.529 Y136.635 I4.816 J-1.133 E.19387
G3 X125.356 Y141.897 I-4.582 J1.862 E.17984
M204 S10000
G1 X125.977 Y143.001 F30000
; LINE_WIDTH: 0.483408
G1 F7200
M204 S4000
G1 X125.754 Y142.809 E.00448
; LINE_WIDTH: 0.440728
G1 X125.531 Y142.616 E.00407
; LINE_WIDTH: 0.406368
G1 X125.291 Y142.371 E.00435
; LINE_WIDTH: 0.372295
G3 X124.618 Y141.598 I3.987 J-4.149 E.01187
; LINE_WIDTH: 0.383118
G1 X124.426 Y141.316 E.00407
; LINE_WIDTH: 0.410938
G1 X124.234 Y141.034 E.00438
; LINE_WIDTH: 0.449438
G1 X124.088 Y140.775 E.00418
; LINE_WIDTH: 0.498618
G1 X123.943 Y140.517 E.00465
; LINE_WIDTH: 0.528838
G1 X123.926 Y140.485 E.0006
M204 S10000
G1 X123.615 Y138.963 F30000
; LINE_WIDTH: 0.409364
G1 F7200
M204 S4000
G3 X124.234 Y135.994 I5.71 J-.359 E.03923
G3 X133.637 Y135.941 I4.716 J2.505 E.14702
; LINE_WIDTH: 0.431563
G1 X133.714 Y136.047 E.00177
; LINE_WIDTH: 0.475113
G1 X133.792 Y136.153 E.00196
; LINE_WIDTH: 0.518663
G1 X133.869 Y136.259 E.00214
; LINE_WIDTH: 0.562213
G1 X133.946 Y136.365 E.00233
; LINE_WIDTH: 0.605248
G1 X133.985 Y136.409 E.00113
; LINE_WIDTH: 0.647768
G1 X134.024 Y136.453 E.00121
; LINE_WIDTH: 0.644248
G1 X134.049 Y136.598 E.00301
; LINE_WIDTH: 0.594688
G1 X134.074 Y136.743 E.00277
; LINE_WIDTH: 0.545128
G1 X134.099 Y136.888 E.00253
; LINE_WIDTH: 0.495568
G1 X134.123 Y137.034 E.0023
; LINE_WIDTH: 0.449875
G1 X134.144 Y137.219 E.00263
; LINE_WIDTH: 0.408048
G1 X134.165 Y137.405 E.00238
; LINE_WIDTH: 0.366221
G1 X134.186 Y137.591 E.00213
; LINE_WIDTH: 0.326938
G1 X134.204 Y137.931 E.00344
; LINE_WIDTH: 0.282651
G3 X134.216 Y138.947 I-7.888 J.596 E.0088
; LINE_WIDTH: 0.302715
G1 X134.199 Y139.173 E.00211
; LINE_WIDTH: 0.336408
G1 X134.182 Y139.399 E.00236
; LINE_WIDTH: 0.370101
G1 X134.165 Y139.625 E.00261
; LINE_WIDTH: 0.410778
G1 X134.141 Y139.796 E.00222
; LINE_WIDTH: 0.458438
G1 X134.118 Y139.967 E.00249
; LINE_WIDTH: 0.506098
G1 X134.094 Y140.139 E.00275
; LINE_WIDTH: 0.553758
G1 X134.07 Y140.31 E.00302
; LINE_WIDTH: 0.600343
G1 X134.047 Y140.429 E.0023
; LINE_WIDTH: 0.645853
G1 X134.024 Y140.547 E.00248
; LINE_WIDTH: 0.646715
G1 X133.963 Y140.627 E.00207
; LINE_WIDTH: 0.602928
G1 X133.902 Y140.708 E.00192
; LINE_WIDTH: 0.559141
G1 X133.842 Y140.788 E.00178
; LINE_WIDTH: 0.515355
G1 X133.781 Y140.868 E.00164
; LINE_WIDTH: 0.471568
G1 X133.72 Y140.948 E.00149
; LINE_WIDTH: 0.409894
G1 X133.659 Y141.029 E.00129
G3 X127.745 Y143.702 I-4.716 J-2.554 E.08922
M204 S10000
G1 X125.977 Y143.001 F30000
; LINE_WIDTH: 0.485413
G1 F7200
M204 S4000
G1 X126.128 Y143.163 E.00338
; LINE_WIDTH: 0.446743
G1 X126.28 Y143.324 E.0031
; LINE_WIDTH: 0.393933
G1 X126.432 Y143.486 E.00272
G1 X126.88 Y143.843 E.00704
G3 X127.687 Y143.687 I.594 J.911 E.01034
G3 X126.578 Y143.28 I1.833 J-6.694 E.01452
; LINE_WIDTH: 0.410141
G1 X126.325 Y143.162 E.00358
; LINE_WIDTH: 0.452946
G1 X126.072 Y143.043 E.00397
; LINE_WIDTH: 0.489548
G1 X126.032 Y143.026 E.00068
M204 S10000
G1 X123.615 Y138.963 F30000
; LINE_WIDTH: 0.399296
G1 F7200
M204 S4000
G1 X123.409 Y139.425 E.0063
G1 X123.31 Y139.537 E.00185
G1 X123.483 Y139.871 E.00469
; LINE_WIDTH: 0.413981
G1 X123.645 Y140.099 E.00362
; LINE_WIDTH: 0.461206
G1 X123.807 Y140.326 E.00405
; LINE_WIDTH: 0.509643
G1 X123.899 Y140.432 E.00224
; LINE_WIDTH: 0.510451
G1 X123.853 Y140.204 E.00373
; LINE_WIDTH: 0.462418
G1 X123.808 Y139.977 E.00337
; LINE_WIDTH: 0.406886
G3 X123.624 Y139.022 I55.492 J-11.168 E.01235
M204 S10000
G1 X123.047 Y135.653 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G3 X123.956 Y134.242 I6.443 J3.156 E.02373
G1 X123.989 Y134.207 E.00068
G2 X122.427 Y134.618 I-.462 J1.42 E.02408
G1 X121.498 Y135.733 E.02046
G1 X121.218 Y135.941 E.00493
G3 X120.998 Y132.688 I22.733 J-3.168 E.04603
G2 X122.427 Y132.243 I.368 J-1.333 E.02232
G1 X123.356 Y131.128 E.02046
G3 X124.749 Y130.448 I1.988 J2.304 E.02212
G3 X126.142 Y130.903 I.294 J1.459 E.02162
G1 X127.071 Y132.017 E.02046
G1 X127.27 Y132.165 E.0035
G3 X130.03 Y132.036 I1.68 J6.346 E.03927
G1 X130.786 Y131.128 E.01667
G3 X132.18 Y130.448 I1.988 J2.304 E.02212
G3 X133.573 Y130.903 I.294 J1.459 E.02162
G1 X134.502 Y132.017 E.02046
G2 X135.002 Y132.378 I1.119 J-1.025 E.00876
G1 X135.002 Y128.973 E.04804
G3 X133.573 Y128.527 I-.368 J-1.333 E.02232
G1 X132.644 Y127.413 E.02046
G2 X131.251 Y126.733 I-1.988 J2.304 E.02212
G2 X129.858 Y127.188 I-.294 J1.459 E.02162
G1 X128.929 Y128.302 E.02046
G3 X127.536 Y128.983 I-1.988 J-2.304 E.02212
G3 X126.142 Y128.527 I-.294 J-1.46 E.02162
G1 X125.214 Y127.413 E.02046
G2 X123.82 Y126.733 I-1.988 J2.304 E.02212
G2 X122.427 Y127.188 I-.294 J1.459 E.02162
G1 X121.498 Y128.302 E.02046
G3 X120.998 Y128.663 I-1.12 J-1.026 E.00876
G1 X120.998 Y125.258 E.04804
G2 X122.427 Y124.812 I.368 J-1.333 E.02232
G1 X123.356 Y123.698 E.02046
G3 X124.749 Y123.017 I1.988 J2.304 E.02212
G3 X126.142 Y123.473 I.294 J1.46 E.02162
G1 X127.071 Y124.587 E.02046
G2 X128.464 Y125.267 I1.988 J-2.304 E.02212
G2 X129.858 Y124.812 I.294 J-1.459 E.02162
G1 X130.786 Y123.698 E.02046
G3 X132.18 Y123.017 I1.988 J2.304 E.02212
G3 X133.573 Y123.473 I.294 J1.46 E.02162
G1 X134.502 Y124.587 E.02046
G2 X135.002 Y124.948 I1.119 J-1.025 E.00876
G1 X135.002 Y121.543 E.04804
G3 X133.573 Y121.097 I-.368 J-1.333 E.02232
G1 X132.644 Y119.983 E.02046
G2 X131.744 Y119.437 I-1.766 J1.897 E.01496
G3 X129.648 Y120.025 I-2.99 J-6.621 E.03082
G1 X128.929 Y120.872 E.01567
G3 X127.536 Y121.552 I-1.988 J-2.304 E.02212
G3 X126.142 Y121.097 I-.294 J-1.459 E.02162
G1 X125.214 Y119.983 E.02046
G2 X123.82 Y119.302 I-1.988 J2.304 E.02212
G2 X122.427 Y119.757 I-.294 J1.46 E.02162
G1 X121.498 Y120.872 E.02046
G3 X120.998 Y121.232 I-1.12 J-1.026 E.00876
G1 X120.998 Y117.827 E.04804
G2 X121.963 Y117.755 I.327 J-2.101 E.01377
G2 X123.133 Y116.535 I-2.435 J-3.508 E.02401
G3 X122.513 Y112.258 I5.9 J-3.039 E.0621
G1 X121.498 Y113.441 E.022
G3 X120.998 Y113.802 I-1.12 J-1.026 E.00876
G1 X120.998 Y110.397 E.04804
G2 X122.427 Y109.951 I.368 J-1.333 E.02232
G1 X123.356 Y108.837 E.02046
G3 X125.196 Y108.128 I1.813 J1.96 E.0285
G3 X130.829 Y107.22 I3.757 J5.382 E.08327
G1 X131.058 Y106.891 E.00566
G3 X130.122 Y104.684 I5.124 J-3.477 E.03403
G1 X129.858 Y104.896 E.00478
G1 X128.929 Y106.011 E.02046
G3 X127.536 Y106.691 I-1.988 J-2.304 E.02212
G3 X126.142 Y106.236 I-.294 J-1.459 E.02162
G1 X125.214 Y105.122 E.02046
G2 X124.037 Y104.498 I-1.917 J2.194 E.01895
G1 X122.892 Y104.523 E.01617
G1 X122.427 Y104.896 E.0084
G1 X121.498 Y106.011 E.02046
G3 X120.998 Y106.371 I-1.12 J-1.026 E.00876
G1 X120.998 Y108.103 E.02443
; WIPE_START
G1 X120.998 Y106.371 E-.32895
G1 X121.216 Y106.214 E-.05105
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X124.355 Y117.224 Z3.04 F30000
G1 X132.064 Y144.266 Z3.04
G1 Z2.44
G1 E.4 F1800
G1 F9000
M204 S4000
G2 X133.467 Y143.261 I-3.385 J-6.206 E.02441
G2 X135.002 Y143.834 I1.202 J-.877 E.02448
G1 X135.002 Y147.239 E.04804
G3 X134.502 Y146.878 I.619 J-1.386 E.00876
G1 X133.573 Y145.764 E.02046
G2 X132.18 Y145.309 I-1.099 J1.004 E.02162
G2 X130.23 Y146.657 I.528 J2.847 E.03445
G3 X128.644 Y145.968 I4.771 J-13.158 E.02442
; CHANGE_LAYER
; Z_HEIGHT: 2.52
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X130.23 Y146.657 E-.32863
G1 X130.403 Y146.449 E-.05137
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 30/105
; update layer progress
M73 L30
M991 S0 P29 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z3.04 I1.536 J-.986 P1  F30000
G1 X124.878 Y137.842 Z3.04
G1 Z2.52
G1 E.4 F1800
; FEATURE: Inner wall
G1 F7200
M204 S4000
G3 X128.422 Y134.405 I4.073 J.654 E.07468
G1 X128.54 Y134.397 E.00166
G1 X128.95 Y134.371 E.0058
G3 X124.868 Y137.901 I0 J4.125 E.28265
M204 S250
G1 X125.29 Y137.908 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.476 Y134.82 I3.66 J.588 E.06245
G1 X128.567 Y134.814 E.0012
G1 X128.95 Y134.79 E.00505
G3 X125.281 Y137.968 I0 J3.707 E.23631
; WIPE_START
M204 S4000
G1 X125.393 Y137.444 E-.10168
G1 X125.557 Y136.998 E-.09033
G1 X125.777 Y136.577 E-.09032
G1 X126.049 Y136.187 E-.09036
G1 X126.075 Y136.158 E-.00732
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.45 Y124.726 Z3.12 F30000
G1 X124.826 Y113.338 Z3.12
G1 Z2.52
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.877 Y112.841 E.00704
G3 X128.422 Y109.405 I4.074 J.656 E.07468
G1 X128.54 Y109.397 E.00166
G1 X128.95 Y109.371 E.0058
G3 X124.825 Y113.398 I0 J4.126 E.27572
M204 S250
G1 X125.242 Y113.378 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.29 Y112.908 E.0062
G3 X128.476 Y109.82 I3.661 J.589 E.06246
G1 X128.567 Y109.814 E.0012
G1 X128.95 Y109.79 E.00505
G3 X125.243 Y113.437 I0 J3.708 E.23021
; WIPE_START
M204 S4000
G1 X125.29 Y112.908 E-.10092
G1 X125.393 Y112.444 E-.09032
G1 X125.557 Y111.998 E-.09033
G1 X125.777 Y111.577 E-.09032
G1 X125.802 Y111.542 E-.00811
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z3.12 F30000
G1 Z2.52
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.675 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.545 J-5.176 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.802 Y103.727 E.00022
G2 X135.397 Y108.668 I5.199 J-.228 E.09639
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X134.954 Y109.652 Z3.12 F30000
G1 Z2.52
G1 E.4 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G1 X134.954 Y109.448 E.00268
G1 X134.142 Y109.254 E.01097
G3 X131.293 Y107.284 I1.896 J-5.785 E.04611
G1 X131.1 Y107.556 E.00439
G1 X130.865 Y107.653 E.00334
G2 X127.036 Y107.664 I-1.897 J6.196 E.05104
G2 X123.094 Y111.664 I1.959 J5.872 E.07654
G1 X122.907 Y112.412 E.01012
G2 X126.202 Y118.987 I6.053 J1.08 E.10352
G1 X126.91 Y119.292 E.01012
G2 X134.323 Y116.472 I2.034 J-5.806 E.11318
G1 X134.511 Y116.348 E.00295
G1 X134.626 Y116.334 E.00152
G1 X134.954 Y116.389 E.00437
G1 X134.954 Y109.712 E.08766
M204 S10000
G1 X134.552 Y109.781 F30000
G1 F7200
M204 S4000
G3 X131.291 Y107.9 I1.531 J-6.423 E.05012
G1 X131.033 Y108.029 E.00379
G1 X130.766 Y108.049 E.00351
G2 X123.22 Y113.163 I-1.793 J5.479 E.13803
G2 X133.978 Y116.264 I5.732 J.326 E.20308
G1 X134.25 Y116.024 E.00475
G1 X134.552 Y115.954 E.00407
G1 X134.552 Y114.676 E.01679
; LINE_WIDTH: 0.439616
G1 X134.532 Y114.576 E.0014
; LINE_WIDTH: 0.478851
G1 X134.512 Y114.477 E.00153
; LINE_WIDTH: 0.518086
G1 X134.493 Y114.377 E.00166
; LINE_WIDTH: 0.560372
G1 X134.473 Y114.277 E.0018
G2 X134.474 Y112.714 I-20.024 J-.799 E.02768
; LINE_WIDTH: 0.554862
G1 X134.494 Y112.544 E.003
; LINE_WIDTH: 0.516329
G1 X134.513 Y112.374 E.00279
; LINE_WIDTH: 0.477797
G1 X134.532 Y112.204 E.00257
; LINE_WIDTH: 0.421394
G1 X134.552 Y112.034 E.00226
G1 X134.552 Y109.841 E.02889
M204 S10000
G1 X129.519 Y108.989 F30000
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G3 X129.891 Y117.945 I-.574 J4.51 E.16747
G3 X124.717 Y115.149 I-.927 J-4.47 E.08391
G1 X124.52 Y114.524 E.0086
G3 X129.459 Y108.985 I4.442 J-1.011 E.11388
M204 S10000
G1 X129.545 Y108.587 F30000
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G3 X133.075 Y110.776 I-.636 J4.966 E.05624
G1 X133.46 Y111.461 E.01032
G1 X133.684 Y112.055 E.00833
; LINE_WIDTH: 0.440507
G1 X133.74 Y112.204 E.00221
; LINE_WIDTH: 0.481524
G1 X133.797 Y112.354 E.00242
; LINE_WIDTH: 0.522542
G1 X133.853 Y112.504 E.00264
; LINE_WIDTH: 0.560017
G1 X133.91 Y112.654 E.00283
G3 X133.917 Y114.233 I-7.569 J.824 E.02799
; LINE_WIDTH: 0.557321
G1 X133.84 Y114.468 E.00436
; LINE_WIDTH: 0.518086
G1 X133.763 Y114.703 E.00404
; LINE_WIDTH: 0.478851
G1 X133.685 Y114.938 E.00372
; LINE_WIDTH: 0.420215
G3 X125.177 Y110.305 I-4.73 J-1.442 E.23043
G3 X129.485 Y108.583 I3.809 J3.279 E.06335
M204 S10000
G1 X134.149 Y110.09 F30000
; LINE_WIDTH: 0.426338
G1 F7200
M204 S4000
G3 X132.818 Y109.575 I2.308 J-7.944 E.01905
; LINE_WIDTH: 0.464456
G1 X132.68 Y109.524 E.00215
; LINE_WIDTH: 0.501331
G1 X132.541 Y109.473 E.00233
; LINE_WIDTH: 0.494826
G1 X132.759 Y109.729 E.00522
; LINE_WIDTH: 0.421662
G3 X133.405 Y110.546 I-7.369 J6.495 E.01374
G1 X133.817 Y111.275 E.01104
G1 X134.062 Y111.916 E.00904
G1 X134.149 Y112.259 E.00467
G1 X134.149 Y110.15 E.02781
M204 S10000
G1 X133.786 Y110.344 F30000
; LINE_WIDTH: 0.385928
G1 F7200
M204 S4000
G1 X133.717 Y110.384 E.00096
G1 X133.774 Y110.417 E.00079
M204 S10000
G1 X134.16 Y114.676 F30000
; LINE_WIDTH: 0.420316
G1 F7200
M204 S4000
G1 X134.137 Y114.834 E.0021
; LINE_WIDTH: 0.465251
G1 X134.115 Y114.993 E.00234
; LINE_WIDTH: 0.510186
G1 X134.092 Y115.151 E.00257
; LINE_WIDTH: 0.555121
G1 X134.07 Y115.31 E.00281
; LINE_WIDTH: 0.600343
G1 X134.047 Y115.429 E.0023
; LINE_WIDTH: 0.645853
G1 X134.024 Y115.547 E.00248
; LINE_WIDTH: 0.646716
G1 X133.963 Y115.627 E.00207
; LINE_WIDTH: 0.602933
G1 X133.902 Y115.708 E.00192
; LINE_WIDTH: 0.55915
G1 X133.842 Y115.788 E.00178
; LINE_WIDTH: 0.515366
G1 X133.781 Y115.868 E.00164
; LINE_WIDTH: 0.471583
G1 X133.72 Y115.948 E.00149
; LINE_WIDTH: 0.409352
M73 P59 R11
G1 X133.659 Y116.029 E.00129
G3 X130.587 Y108.417 I-4.704 J-2.527 E.30924
; LINE_WIDTH: 0.433522
G1 X130.706 Y108.438 E.00164
; LINE_WIDTH: 0.47995
G1 X130.826 Y108.459 E.00183
; LINE_WIDTH: 0.526378
G1 X130.945 Y108.479 E.00201
; LINE_WIDTH: 0.572806
G1 X131.064 Y108.5 E.00219
; LINE_WIDTH: 0.619234
G1 X131.184 Y108.521 E.00238
; LINE_WIDTH: 0.618211
G1 X131.34 Y108.626 E.0037
; LINE_WIDTH: 0.569738
G1 X131.497 Y108.731 E.0034
; LINE_WIDTH: 0.521265
G1 X131.653 Y108.837 E.0031
; LINE_WIDTH: 0.482691
G3 X132.493 Y109.438 I-14.863 J21.655 E.01567
; WIPE_START
G1 X131.653 Y108.837 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X133.335 Y118.375 Z3.12 F30000
G1 Z2.52
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X134.455 Y117.063 I-3.914 J-4.477 E.02443
G2 X135.002 Y117.518 I3.403 J-3.535 E.01004
G1 X135.002 Y119.249 E.02443
M204 S10000
G1 X134.954 Y135.603 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G1 X134.631 Y135.665 E.00433
G1 X134.394 Y135.598 E.00323
G2 X132.159 Y133.262 I-6.046 J3.548 E.04284
G2 X125.36 Y133.521 I-3.204 J5.27 E.09463
G1 X124.762 Y134.007 E.01012
G2 X122.814 Y138.832 I4.258 J4.524 E.07049
G1 X122.708 Y139.042 E.00309
G3 X122.275 Y139.213 I-.688 J-1.11 E.00613
G2 X126.979 Y144.9 I12.63 J-5.656 E.0981
G1 X127.151 Y144.6 E.00455
G1 X127.385 Y144.46 E.00358
G1 X128.237 Y144.601 E.01134
G2 X134.323 Y141.472 I.689 J-6.143 E.09522
G1 X134.511 Y141.348 E.00295
G1 X134.626 Y141.334 E.00152
G1 X134.954 Y141.389 E.00437
G1 X134.954 Y135.663 E.07517
M204 S10000
G1 X134.552 Y136.043 F30000
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G1 X134.244 Y135.974 E.00414
G1 X134.016 Y135.792 E.00382
G2 X126.089 Y133.528 I-5.069 J2.737 E.12064
G2 X123.217 Y138.832 I2.891 J4.995 E.08333
G1 X123.199 Y138.979 E.00193
G1 X123.031 Y139.283 E.00457
G1 X122.82 Y139.43 E.00337
G2 X126.883 Y144.328 I11.772 J-5.632 E.08441
G1 X127.097 Y144.14 E.00373
G1 X127.366 Y144.055 E.0037
G2 X128.523 Y144.218 I4.241 J-25.97 E.01534
G2 X133.978 Y141.264 I.419 J-5.74 E.08603
G1 X134.25 Y141.024 E.00475
G1 X134.552 Y140.954 E.00407
G1 X134.552 Y136.103 E.0637
; WIPE_START
G1 X134.552 Y138.103 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.593 Y141.566 Z3.12 F30000
G1 Z2.52
G1 E.4 F1800
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G3 X129.891 Y142.945 I3.353 J-3.064 E.31267
G3 X125.636 Y141.608 I-.939 J-4.45 E.0612
M204 S10000
G1 X125.313 Y141.856 F30000
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G3 X124.358 Y140.333 I4.083 J-3.621 E.0237
G1 X124.134 Y139.639 E.00958
G3 X133.529 Y136.635 I4.816 J-1.133 E.19387
G3 X125.356 Y141.897 I-4.582 J1.862 E.17984
M204 S10000
G1 X125.977 Y143.001 F30000
; LINE_WIDTH: 0.483403
G1 F7200
M204 S4000
G1 X125.754 Y142.809 E.00448
; LINE_WIDTH: 0.440713
G1 X125.531 Y142.616 E.00407
; LINE_WIDTH: 0.406348
G1 X125.291 Y142.371 E.00435
; LINE_WIDTH: 0.372275
G3 X124.618 Y141.598 I3.989 J-4.151 E.01187
; LINE_WIDTH: 0.383103
G1 X124.426 Y141.316 E.00407
; LINE_WIDTH: 0.410933
G1 X124.234 Y141.034 E.00438
; LINE_WIDTH: 0.449438
G1 X124.088 Y140.775 E.00418
; LINE_WIDTH: 0.498618
G1 X123.943 Y140.517 E.00465
; LINE_WIDTH: 0.528838
G1 X123.926 Y140.485 E.0006
M204 S10000
G1 X123.615 Y138.963 F30000
; LINE_WIDTH: 0.409368
G1 F7200
M204 S4000
G3 X124.234 Y135.994 I5.71 J-.359 E.03923
G3 X133.637 Y135.941 I4.716 J2.505 E.14702
; LINE_WIDTH: 0.431601
G1 X133.714 Y136.047 E.00177
; LINE_WIDTH: 0.475146
G1 X133.792 Y136.153 E.00196
; LINE_WIDTH: 0.518691
G1 X133.869 Y136.259 E.00214
; LINE_WIDTH: 0.562236
G1 X133.946 Y136.365 E.00233
; LINE_WIDTH: 0.605263
G1 X133.985 Y136.409 E.00113
; LINE_WIDTH: 0.647773
G1 X134.024 Y136.453 E.00121
; LINE_WIDTH: 0.644253
G1 X134.049 Y136.598 E.00301
; LINE_WIDTH: 0.594703
G1 X134.074 Y136.743 E.00277
; LINE_WIDTH: 0.545153
G1 X134.099 Y136.888 E.00253
; LINE_WIDTH: 0.495603
G1 X134.123 Y137.034 E.0023
; LINE_WIDTH: 0.449908
G1 X134.144 Y137.219 E.00264
; LINE_WIDTH: 0.408068
G1 X134.165 Y137.405 E.00238
; LINE_WIDTH: 0.366228
G1 X134.186 Y137.591 E.00213
; LINE_WIDTH: 0.326943
G1 X134.204 Y137.931 E.00344
; LINE_WIDTH: 0.282661
G3 X134.216 Y138.947 I-7.888 J.597 E.0088
; LINE_WIDTH: 0.302715
G1 X134.199 Y139.173 E.00211
; LINE_WIDTH: 0.336408
G1 X134.182 Y139.399 E.00236
; LINE_WIDTH: 0.370101
G1 X134.165 Y139.625 E.00261
; LINE_WIDTH: 0.410778
G1 X134.141 Y139.796 E.00222
; LINE_WIDTH: 0.458438
G1 X134.118 Y139.967 E.00249
; LINE_WIDTH: 0.506098
G1 X134.094 Y140.139 E.00275
; LINE_WIDTH: 0.553758
G1 X134.07 Y140.31 E.00302
; LINE_WIDTH: 0.600343
G1 X134.047 Y140.429 E.0023
; LINE_WIDTH: 0.645853
G1 X134.024 Y140.547 E.00248
; LINE_WIDTH: 0.646716
G1 X133.963 Y140.627 E.00207
; LINE_WIDTH: 0.602933
G1 X133.902 Y140.708 E.00192
; LINE_WIDTH: 0.55915
G1 X133.842 Y140.788 E.00178
; LINE_WIDTH: 0.515366
G1 X133.781 Y140.868 E.00164
; LINE_WIDTH: 0.471583
G1 X133.72 Y140.948 E.00149
; LINE_WIDTH: 0.409899
G1 X133.659 Y141.029 E.00129
G3 X127.745 Y143.702 I-4.716 J-2.554 E.08922
M204 S10000
G1 X125.977 Y143.001 F30000
; LINE_WIDTH: 0.485413
G1 F7200
M204 S4000
G1 X126.128 Y143.163 E.00338
; LINE_WIDTH: 0.446743
G1 X126.28 Y143.324 E.0031
; LINE_WIDTH: 0.39393
G1 X126.431 Y143.486 E.00272
G1 X126.88 Y143.843 E.00704
G3 X127.687 Y143.687 I.594 J.911 E.01034
G3 X126.578 Y143.279 I1.834 J-6.695 E.01453
; LINE_WIDTH: 0.410143
G1 X126.325 Y143.161 E.00358
; LINE_WIDTH: 0.452953
G1 X126.072 Y143.044 E.00397
; LINE_WIDTH: 0.489553
G1 X126.032 Y143.026 E.00068
M204 S10000
G1 X123.615 Y138.963 F30000
; LINE_WIDTH: 0.399296
G1 F7200
M204 S4000
G1 X123.409 Y139.425 E.0063
G1 X123.31 Y139.537 E.00185
G1 X123.483 Y139.871 E.00469
; LINE_WIDTH: 0.413981
G1 X123.645 Y140.099 E.00362
; LINE_WIDTH: 0.461206
G1 X123.807 Y140.326 E.00405
; LINE_WIDTH: 0.509643
G1 X123.899 Y140.432 E.00224
; LINE_WIDTH: 0.510451
G1 X123.853 Y140.204 E.00373
; LINE_WIDTH: 0.462418
G1 X123.808 Y139.977 E.00337
; LINE_WIDTH: 0.406886
G3 X123.624 Y139.022 I55.492 J-11.168 E.01235
M204 S10000
G1 X123.052 Y135.641 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G3 X123.956 Y134.242 I6.464 J3.187 E.02355
G1 X123.998 Y134.198 E.00086
G2 X122.892 Y134.129 I-.641 J1.364 E.01602
G1 X122.427 Y134.487 E.00827
G1 X121.498 Y135.7 E.02156
G1 X121.216 Y135.929 E.00513
G3 X120.998 Y132.695 I22.777 J-3.157 E.04576
G2 X121.963 Y132.732 I.53 J-1.201 E.01395
G1 X122.427 Y132.374 E.00827
G1 X123.356 Y131.161 E.02156
G3 X125.214 Y130.34 I2.076 J2.183 E.02923
G1 X125.678 Y130.413 E.00663
G1 X126.142 Y130.771 E.00827
G1 X127.071 Y131.985 E.02156
G1 X127.288 Y132.16 E.00393
G3 X130.107 Y132.049 I1.664 J6.371 E.04011
G1 X130.786 Y131.161 E.01577
G3 X132.644 Y130.34 I2.076 J2.183 E.02923
G1 X133.108 Y130.413 E.00663
G1 X133.573 Y130.771 E.00827
G1 X134.502 Y131.985 E.02156
G2 X135.002 Y132.379 I1.199 J-1.008 E.00905
G1 X135.002 Y128.979 E.04796
G3 X134.037 Y129.017 I-.53 J-1.201 E.01395
G1 X133.573 Y128.659 E.00827
G1 X132.644 Y127.446 E.02156
G2 X130.786 Y126.624 I-2.076 J2.183 E.02923
G1 X130.322 Y126.698 E.00663
G1 X129.858 Y127.056 E.00827
G1 X128.929 Y128.269 E.02156
G3 X127.071 Y129.091 I-2.076 J-2.183 E.02923
G1 X126.607 Y129.017 E.00663
G1 X126.142 Y128.659 E.00827
G1 X125.214 Y127.446 E.02156
G2 X123.356 Y126.624 I-2.076 J2.183 E.02923
G1 X122.892 Y126.698 E.00663
G1 X122.427 Y127.056 E.00827
G1 X121.498 Y128.269 E.02156
G3 X120.998 Y128.663 I-1.2 J-1.009 E.00905
G1 X120.998 Y125.264 E.04796
G2 X121.963 Y125.302 I.53 J-1.201 E.01395
G1 X122.427 Y124.944 E.00827
G1 X123.356 Y123.731 E.02156
G3 X125.214 Y122.909 I2.076 J2.183 E.02923
G1 X125.678 Y122.983 E.00663
G1 X126.142 Y123.341 E.00827
G1 X127.071 Y124.554 E.02156
G2 X128.929 Y125.376 I2.076 J-2.183 E.02923
G1 X129.393 Y125.302 E.00663
G1 X129.858 Y124.944 E.00827
G1 X130.786 Y123.731 E.02156
G3 X132.644 Y122.909 I2.076 J2.183 E.02923
G1 X133.108 Y122.983 E.00663
G1 X133.573 Y123.341 E.00827
G1 X134.502 Y124.554 E.02156
G2 X135.002 Y124.948 I1.199 J-1.008 E.00905
G1 X135.002 Y121.549 E.04796
G3 X134.037 Y121.587 I-.53 J-1.2 E.01395
G1 X133.573 Y121.229 E.00827
G1 X132.644 Y120.015 E.02156
G2 X131.764 Y119.426 I-1.86 J1.825 E.01505
G3 X129.547 Y120.031 I-2.907 J-6.289 E.03257
G1 X128.929 Y120.839 E.01436
G3 X127.071 Y121.66 I-2.076 J-2.183 E.02923
G1 X126.607 Y121.587 E.00663
G1 X126.142 Y121.229 E.00827
G1 X125.214 Y120.015 E.02156
G2 X123.356 Y119.194 I-2.076 J2.183 E.02923
G1 X122.892 Y119.268 E.00663
G1 X122.427 Y119.626 E.00827
G1 X121.498 Y120.839 E.02156
G3 X120.998 Y121.233 I-1.2 J-1.009 E.00905
G1 X120.998 Y117.834 E.04796
G2 X121.963 Y117.871 I.53 J-1.2 E.01395
G1 X122.427 Y117.513 E.00827
G1 X123.15 Y116.569 E.01677
G3 X122.547 Y112.102 I5.882 J-3.067 E.06489
G1 X121.498 Y113.408 E.02364
G3 X120.998 Y113.802 I-1.2 J-1.009 E.00905
G1 X120.998 Y110.403 E.04796
G2 X121.963 Y110.441 I.53 J-1.2 E.01395
G1 X122.427 Y110.083 E.00827
G1 X123.356 Y108.87 E.02156
G3 X125.214 Y108.048 I2.076 J2.183 E.02923
G1 X125.294 Y108.061 E.00115
G3 X130.829 Y107.22 I3.659 J5.446 E.08159
G1 X131.058 Y106.891 E.00566
G3 X130.104 Y104.574 I5.017 J-3.421 E.0356
G1 X129.858 Y104.765 E.0044
G1 X128.929 Y105.978 E.02156
G3 X127.071 Y106.799 I-2.076 J-2.183 E.02923
G1 X126.607 Y106.726 E.00663
G1 X126.142 Y106.368 E.00827
G1 X125.214 Y105.154 E.02156
G2 X124.097 Y104.498 I-1.838 J1.849 E.01846
G1 X122.773 Y104.498 E.01868
G1 X122.427 Y104.765 E.00616
G1 X121.498 Y105.978 E.02156
G3 X120.998 Y106.372 I-1.2 J-1.009 E.00905
G1 X120.998 Y108.103 E.02443
; WIPE_START
G1 X120.998 Y106.372 E-.32895
G1 X121.209 Y106.206 E-.05105
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X124.329 Y117.221 Z3.12 F30000
G1 X131.999 Y144.301 Z3.12
G1 Z2.52
G1 E.4 F1800
G1 F9000
M204 S4000
G2 X133.411 Y143.309 I-3.203 J-6.065 E.02441
G2 X135.002 Y143.84 I1.112 J-.684 E.02569
G1 X135.002 Y147.24 E.04796
G3 X134.502 Y146.846 I.699 J-1.402 E.00905
G1 X133.573 Y145.632 E.02156
G1 X133.108 Y145.274 E.00827
G1 X132.644 Y145.201 E.00663
G2 X130.285 Y146.677 I.168 J2.892 E.04095
G3 X128.696 Y145.994 I4.727 J-13.206 E.02442
; CHANGE_LAYER
; Z_HEIGHT: 2.6
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X130.285 Y146.677 E-.32864
G1 X130.45 Y146.462 E-.05136
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 31/105
; update layer progress
M73 L31
M991 S0 P30 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z3.12 I1.533 J-.991 P1  F30000
G1 X124.876 Y137.841 Z3.12
G1 Z2.6
G1 E.4 F1800
; FEATURE: Inner wall
G1 F7200
M204 S4000
G3 X128.422 Y134.405 I4.074 J.656 E.07468
G1 X128.528 Y134.398 E.0015
G1 X128.95 Y134.371 E.00597
G3 X124.867 Y137.901 I0 J4.126 E.28278
M204 S250
G1 X125.29 Y137.908 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.476 Y134.82 I3.661 J.589 E.06246
G1 X128.555 Y134.815 E.00104
G1 X128.95 Y134.79 E.0052
G3 X125.28 Y137.967 I0 J3.708 E.2364
; WIPE_START
M204 S4000
G1 X125.393 Y137.444 E-.1017
G1 X125.594 Y136.928 E-.10528
G1 X125.777 Y136.577 E-.07529
G1 X126.049 Y136.187 E-.09032
G1 X126.076 Y136.158 E-.00742
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.45 Y124.726 Z3.2 F30000
G1 X124.826 Y113.34 Z3.2
G1 Z2.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.878 Y112.842 E.00707
G3 X128.422 Y109.405 I4.073 J.654 E.07467
G1 X128.528 Y109.398 E.0015
G1 X128.95 Y109.371 E.00597
G3 X124.826 Y113.4 I0 J4.125 E.27558
M204 S250
G1 X125.242 Y113.38 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X125.29 Y112.908 E.00623
G3 X128.476 Y109.82 I3.66 J.588 E.06245
G1 X128.555 Y109.815 E.00104
G1 X128.95 Y109.79 E.0052
G3 X125.244 Y113.437 I0 J3.707 E.23011
; WIPE_START
M204 S4000
G1 X125.29 Y112.908 E-.10093
G1 X125.393 Y112.444 E-.09032
G1 X125.594 Y111.928 E-.10528
G1 X125.777 Y111.577 E-.07529
G1 X125.802 Y111.541 E-.00819
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z3.2 F30000
G1 Z2.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.675 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.545 J-5.176 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.802 Y103.734 E.00032
G2 X135.397 Y108.668 I5.199 J-.235 E.0963
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X134.954 Y109.652 Z3.2 F30000
G1 Z2.6
G1 E.4 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G1 X134.954 Y109.448 E.00267
G1 X134.142 Y109.254 E.01097
G3 X131.293 Y107.284 I1.896 J-5.785 E.04611
G1 X131.1 Y107.556 E.00439
G1 X130.865 Y107.653 E.00334
G2 X126.416 Y107.905 I-1.886 J6.109 E.05976
G2 X123.461 Y116.248 I2.555 J5.6 E.12969
G1 X123.844 Y116.913 E.01007
G2 X134.323 Y116.472 I5.105 J-3.429 E.16494
G1 X134.511 Y116.348 E.00295
G1 X134.626 Y116.334 E.00152
G1 X134.954 Y116.389 E.00437
G1 X134.954 Y109.712 E.08766
M204 S10000
G1 X134.552 Y109.781 F30000
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G3 X131.291 Y107.9 I1.531 J-6.423 E.05012
G1 X131.033 Y108.029 E.00379
G1 X130.766 Y108.049 E.00351
G2 X123.585 Y115.531 I-1.801 J5.459 E.16975
G2 X133.978 Y116.264 I5.366 J-2.04 E.17143
G1 X134.25 Y116.024 E.00475
G1 X134.552 Y115.954 E.00407
G1 X134.552 Y114.676 E.01679
; LINE_WIDTH: 0.439616
G1 X134.532 Y114.576 E.0014
; LINE_WIDTH: 0.478851
G1 X134.512 Y114.477 E.00153
; LINE_WIDTH: 0.518086
G1 X134.493 Y114.377 E.00166
; LINE_WIDTH: 0.560372
G1 X134.473 Y114.277 E.0018
G2 X134.474 Y112.714 I-20.025 J-.799 E.02768
; LINE_WIDTH: 0.554862
G1 X134.494 Y112.544 E.003
; LINE_WIDTH: 0.516329
G1 X134.513 Y112.374 E.00279
; LINE_WIDTH: 0.477797
G1 X134.532 Y112.204 E.00257
; LINE_WIDTH: 0.421393
G1 X134.552 Y112.034 E.00226
G1 X134.552 Y109.841 E.02889
M204 S10000
G1 X129.519 Y108.989 F30000
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G3 X129.891 Y117.945 I-.574 J4.51 E.16747
G3 X124.717 Y115.149 I-.927 J-4.469 E.08391
G1 X124.52 Y114.524 E.0086
G3 X124.839 Y111.571 I4.552 J-1.002 E.03969
G1 X125.19 Y110.957 E.00929
G3 X128.468 Y108.984 I3.774 J2.561 E.05184
G3 X129.459 Y108.985 I.493 J3.872 E.01304
M204 S10000
G1 X129.545 Y108.587 F30000
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G3 X133.075 Y110.776 I-.636 J4.967 E.05624
G1 X133.46 Y111.461 E.01032
G1 X133.684 Y112.055 E.00833
; LINE_WIDTH: 0.440507
G1 X133.74 Y112.205 E.00221
; LINE_WIDTH: 0.481524
G1 X133.797 Y112.354 E.00242
; LINE_WIDTH: 0.522542
G1 X133.853 Y112.504 E.00264
; LINE_WIDTH: 0.560017
G1 X133.91 Y112.654 E.00283
G3 X133.917 Y114.233 I-7.569 J.824 E.02799
; LINE_WIDTH: 0.557321
G1 X133.84 Y114.468 E.00436
; LINE_WIDTH: 0.518086
G1 X133.763 Y114.703 E.00404
; LINE_WIDTH: 0.478851
G1 X133.685 Y114.938 E.00372
; LINE_WIDTH: 0.420215
G3 X125.193 Y116.714 I-4.735 J-1.45 E.1389
G3 X125.177 Y110.305 I3.786 J-3.214 E.09151
G3 X129.485 Y108.583 I3.809 J3.279 E.06335
M204 S10000
G1 X134.149 Y110.09 F30000
; LINE_WIDTH: 0.426337
G1 F7200
M204 S4000
G3 X132.818 Y109.575 I2.307 J-7.941 E.01905
; LINE_WIDTH: 0.464456
G1 X132.68 Y109.524 E.00215
; LINE_WIDTH: 0.501331
G1 X132.542 Y109.473 E.00233
; LINE_WIDTH: 0.494826
G1 X132.759 Y109.729 E.00522
; LINE_WIDTH: 0.421662
G3 X133.405 Y110.546 I-7.372 J6.497 E.01374
G1 X133.817 Y111.275 E.01104
G1 X134.062 Y111.916 E.00904
G1 X134.149 Y112.259 E.00467
G1 X134.149 Y110.15 E.02781
M204 S10000
G1 X133.786 Y110.344 F30000
; LINE_WIDTH: 0.385928
G1 F7200
M204 S4000
G1 X133.717 Y110.384 E.00096
G1 X133.774 Y110.417 E.00079
M204 S10000
G1 X134.16 Y114.676 F30000
; LINE_WIDTH: 0.420316
G1 F7200
M204 S4000
G1 X134.137 Y114.834 E.0021
; LINE_WIDTH: 0.465251
G1 X134.115 Y114.993 E.00234
; LINE_WIDTH: 0.510186
G1 X134.092 Y115.151 E.00257
; LINE_WIDTH: 0.555121
G1 X134.07 Y115.31 E.00281
; LINE_WIDTH: 0.600343
G1 X134.047 Y115.429 E.0023
; LINE_WIDTH: 0.645853
G1 X134.024 Y115.547 E.00248
; LINE_WIDTH: 0.646715
G1 X133.963 Y115.627 E.00207
; LINE_WIDTH: 0.602928
G1 X133.902 Y115.708 E.00192
; LINE_WIDTH: 0.559141
G1 X133.842 Y115.788 E.00178
; LINE_WIDTH: 0.515355
G1 X133.781 Y115.868 E.00164
; LINE_WIDTH: 0.471568
G1 X133.72 Y115.948 E.00149
; LINE_WIDTH: 0.409822
G1 X133.659 Y116.029 E.00129
G3 X130.587 Y108.417 I-4.704 J-2.527 E.30961
; LINE_WIDTH: 0.433522
G1 X130.706 Y108.438 E.00164
; LINE_WIDTH: 0.47995
G1 X130.826 Y108.459 E.00183
; LINE_WIDTH: 0.526378
G1 X130.945 Y108.479 E.00201
; LINE_WIDTH: 0.572806
G1 X131.064 Y108.5 E.00219
; LINE_WIDTH: 0.619234
G1 X131.184 Y108.521 E.00238
; LINE_WIDTH: 0.618211
G1 X131.34 Y108.626 E.0037
; LINE_WIDTH: 0.569738
G1 X131.497 Y108.732 E.0034
; LINE_WIDTH: 0.521265
G1 X131.653 Y108.837 E.0031
; LINE_WIDTH: 0.482712
G3 X132.493 Y109.438 I-14.892 J21.695 E.01567
; WIPE_START
G1 X131.653 Y108.837 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X133.353 Y118.359 Z3.2 F30000
G1 Z2.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X134.467 Y117.042 I-3.932 J-4.459 E.02443
G2 X135.002 Y117.522 I4.038 J-3.969 E.01013
G1 X135.002 Y119.253 E.02443
; WIPE_START
G1 X135.002 Y117.522 E-.32895
G1 X134.802 Y117.342 E-.05105
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.286 Y110.976 Z3.2 F30000
G1 X120.998 Y108.107 Z3.2
G1 Z2.6
G1 E.4 F1800
G1 F9000
M204 S4000
G1 X120.998 Y106.376 E.02443
G2 X121.498 Y105.946 I-.779 J-1.414 E.00937
G1 X122.427 Y104.606 E.02301
G1 X122.578 Y104.498 E.00262
G1 X124.231 Y104.498 E.02333
G3 X125.214 Y105.186 I-1.352 J2.974 E.01702
G1 X126.142 Y106.526 E.02301
G1 X126.607 Y106.859 E.00805
G1 X127.071 Y106.885 E.00656
G2 X128.929 Y105.946 I-.438 J-3.175 E.0299
G1 X129.858 Y104.606 E.02301
G3 X130.092 Y104.498 I.193 J.11 E.00389
G2 X130.582 Y106.064 I10.88 J-2.546 E.02317
M204 S10000
G1 X126.985 Y107.244 F30000
G1 F9000
M204 S4000
G2 X125.421 Y107.975 I1.71 J5.698 E.02443
G1 X125.214 Y107.963 E.00294
G2 X123.356 Y108.901 I.438 J3.175 E.0299
G1 X122.427 Y110.242 E.02301
G1 X121.963 Y110.574 E.00805
G3 X120.998 Y110.457 I-.314 J-1.447 E.01397
G1 X120.998 Y113.806 E.04725
G2 X121.498 Y113.377 I-.779 J-1.414 E.00937
G1 X122.427 Y112.036 E.02301
G1 X122.587 Y111.922 E.00278
G2 X123.168 Y116.602 I6.312 J1.593 E.06809
G1 X122.427 Y117.672 E.01836
G1 X121.963 Y118.004 E.00805
G3 X120.998 Y117.887 I-.314 J-1.447 E.01397
G1 X120.998 Y121.237 E.04725
G2 X121.498 Y120.807 I-.779 J-1.414 E.00937
G1 X122.427 Y119.467 E.02301
G1 X122.892 Y119.135 E.00805
G1 X123.356 Y119.109 E.00656
G3 X125.214 Y120.047 I-.438 J3.175 E.0299
G1 X126.142 Y121.387 E.02301
G1 X126.607 Y121.72 E.00805
G1 X127.071 Y121.746 E.00656
G2 X129.464 Y120.035 I-.38 J-3.06 E.04325
G2 X131.786 Y119.414 I-.563 J-6.757 E.0341
G3 X132.644 Y120.047 I-1.087 J2.372 E.01515
G1 X133.573 Y121.387 E.02301
G1 X134.037 Y121.72 E.00805
G2 X135.002 Y121.603 I.314 J-1.447 E.01397
G1 X135.002 Y124.952 E.04725
G3 X134.502 Y124.522 I.779 J-1.413 E.00937
G1 X133.573 Y123.182 E.02301
G1 X133.108 Y122.85 E.00805
G1 X132.644 Y122.824 E.00656
G2 X130.786 Y123.762 I.438 J3.175 E.0299
G1 X129.858 Y125.103 E.02301
G1 X129.393 Y125.435 E.00805
G1 X128.929 Y125.461 E.00656
G3 X127.071 Y124.522 I.438 J-3.175 E.0299
G1 X126.142 Y123.182 E.02301
G1 X125.678 Y122.85 E.00805
G1 X125.214 Y122.824 E.00656
G2 X123.356 Y123.762 I.438 J3.175 E.0299
G1 X122.427 Y125.103 E.02301
G1 X121.963 Y125.435 E.00805
G3 X120.998 Y125.318 I-.314 J-1.447 E.01397
G1 X120.998 Y128.667 E.04725
G2 X121.498 Y128.238 I-.779 J-1.414 E.00937
G1 X122.427 Y126.897 E.02301
G1 X122.892 Y126.565 E.00805
G1 X123.356 Y126.539 E.00656
G3 X125.214 Y127.478 I-.438 J3.175 E.0299
G1 X126.142 Y128.818 E.02301
G1 X126.607 Y129.15 E.00805
G1 X127.071 Y129.176 E.00656
G2 X128.929 Y128.238 I-.438 J-3.175 E.0299
G1 X129.858 Y126.897 E.02301
G1 X130.322 Y126.565 E.00805
G1 X130.786 Y126.539 E.00656
G3 X132.644 Y127.478 I-.438 J3.175 E.0299
G1 X133.573 Y128.818 E.02301
G1 X134.037 Y129.15 E.00805
G2 X135.002 Y129.033 I.314 J-1.447 E.01397
G1 X135.002 Y132.383 E.04725
G3 X134.502 Y131.953 I.779 J-1.413 E.00937
G1 X133.573 Y130.613 E.02301
G1 X133.108 Y130.281 E.00805
G1 X132.644 Y130.254 E.00656
G2 X130.786 Y131.193 I.438 J3.175 E.0299
G1 X130.185 Y132.061 E.0149
G2 X127.302 Y132.156 I-1.229 J6.504 E.04102
G1 X127.071 Y131.953 E.00434
G1 X126.142 Y130.613 E.02301
G1 X125.678 Y130.281 E.00805
G1 X125.214 Y130.254 E.00656
G2 X123.356 Y131.193 I.438 J3.175 E.0299
G1 X122.427 Y132.533 E.02301
G1 X121.963 Y132.865 E.00805
G3 X120.998 Y132.748 I-.314 J-1.447 E.01397
G2 X121.214 Y135.919 I23.014 J.024 E.04487
M73 P60 R11
G1 X121.498 Y135.668 E.00535
G1 X122.427 Y134.328 E.02301
G1 X122.892 Y133.996 E.00805
G3 X124.032 Y134.163 I.33 J1.724 E.01656
G2 X123.073 Y135.597 I4.416 J3.991 E.02443
; WIPE_START
G1 X123.512 Y134.827 E-.16845
G1 X124.032 Y134.163 E-.16022
G1 X123.772 Y134.089 E-.05133
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X134.954 Y135.603 Z3.2 F30000
G1 Z2.6
G1 E.4 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G1 X134.631 Y135.665 E.00433
G1 X134.394 Y135.598 E.00323
G2 X132.159 Y133.262 I-6.046 J3.548 E.04284
G2 X125.36 Y133.521 I-3.203 J5.296 E.09458
G1 X124.762 Y134.007 E.01012
G2 X122.814 Y138.832 I4.252 J4.522 E.0705
G1 X122.708 Y139.042 E.00309
G3 X122.275 Y139.213 I-.688 J-1.11 E.00613
G2 X126.979 Y144.9 I12.63 J-5.656 E.0981
G1 X127.151 Y144.6 E.00455
G1 X127.385 Y144.46 E.00358
G1 X128.237 Y144.601 E.01134
G2 X134.323 Y141.472 I.689 J-6.143 E.09522
G1 X134.511 Y141.348 E.00295
G1 X134.626 Y141.334 E.00152
G1 X134.954 Y141.389 E.00437
G1 X134.954 Y135.663 E.07517
M204 S10000
G1 X134.552 Y136.043 F30000
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G1 X134.244 Y135.974 E.00414
G1 X134.016 Y135.792 E.00382
G2 X126.089 Y133.528 I-5.069 J2.737 E.12064
G2 X123.217 Y138.832 I2.891 J4.995 E.08333
G1 X123.199 Y138.979 E.00193
G1 X123.031 Y139.283 E.00457
G1 X122.82 Y139.43 E.00337
G2 X126.883 Y144.328 I11.773 J-5.632 E.08441
G1 X127.097 Y144.14 E.00373
G1 X127.366 Y144.055 E.0037
G2 X128.523 Y144.218 I4.248 J-26.018 E.01534
G2 X133.978 Y141.264 I.419 J-5.74 E.08603
G1 X134.25 Y141.024 E.00475
G1 X134.552 Y140.954 E.00407
G1 X134.552 Y136.103 E.0637
; WIPE_START
G1 X134.552 Y138.103 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X124.405 Y138.361 Z3.2 F30000
G1 Z2.6
G1 E.4 F1800
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G3 X124.839 Y136.571 I4.889 J.238 E.02432
G1 X125.19 Y135.957 E.00929
G3 X128.468 Y133.984 I3.774 J2.561 E.05184
G3 X129.891 Y142.945 I.487 J4.516 E.18139
G3 X124.407 Y138.42 I-.936 J-4.451 E.10716
M204 S10000
G1 X124.002 Y138.36 F30000
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G3 X124.366 Y136.674 I5.126 J.223 E.02276
G3 X131.492 Y134.258 I4.588 J1.817 E.11234
G3 X125.236 Y141.762 I-2.542 J4.24 E.22402
G3 X124.358 Y140.333 I4.033 J-3.462 E.02211
G1 X124.134 Y139.639 E.00958
G3 X124.004 Y138.42 I4.661 J-1.113 E.01614
M204 S10000
G1 X123.615 Y138.963 F30000
; LINE_WIDTH: 0.410018
G1 F7200
M204 S4000
G3 X123.803 Y137.066 I6.85 J-.281 E.02449
G3 X133.637 Y135.941 I5.147 J1.444 E.16201
; LINE_WIDTH: 0.431606
G1 X133.714 Y136.047 E.00177
; LINE_WIDTH: 0.475161
G1 X133.792 Y136.153 E.00196
; LINE_WIDTH: 0.518716
G1 X133.869 Y136.259 E.00214
; LINE_WIDTH: 0.562271
G1 X133.946 Y136.365 E.00233
; LINE_WIDTH: 0.605293
G1 X133.985 Y136.409 E.00113
; LINE_WIDTH: 0.647783
G1 X134.024 Y136.453 E.00121
; LINE_WIDTH: 0.644251
G1 X134.049 Y136.598 E.00301
; LINE_WIDTH: 0.594696
G1 X134.074 Y136.743 E.00277
; LINE_WIDTH: 0.545141
G1 X134.099 Y136.889 E.00253
; LINE_WIDTH: 0.495586
G1 X134.123 Y137.034 E.0023
; LINE_WIDTH: 0.449891
G1 X134.144 Y137.219 E.00263
; LINE_WIDTH: 0.408058
G1 X134.165 Y137.405 E.00238
; LINE_WIDTH: 0.366225
G1 X134.186 Y137.591 E.00213
; LINE_WIDTH: 0.326943
G1 X134.204 Y137.931 E.00344
; LINE_WIDTH: 0.282661
G3 X134.216 Y138.947 I-7.888 J.597 E.0088
; LINE_WIDTH: 0.302715
G1 X134.199 Y139.173 E.00211
; LINE_WIDTH: 0.336408
G1 X134.182 Y139.399 E.00236
; LINE_WIDTH: 0.370101
G1 X134.165 Y139.625 E.00261
; LINE_WIDTH: 0.410778
G1 X134.141 Y139.796 E.00222
; LINE_WIDTH: 0.458438
G1 X134.118 Y139.967 E.00249
; LINE_WIDTH: 0.506098
G1 X134.094 Y140.139 E.00275
; LINE_WIDTH: 0.553758
G1 X134.07 Y140.31 E.00302
; LINE_WIDTH: 0.600343
G1 X134.047 Y140.429 E.0023
; LINE_WIDTH: 0.645853
G1 X134.024 Y140.547 E.00248
; LINE_WIDTH: 0.646715
G1 X133.963 Y140.627 E.00207
; LINE_WIDTH: 0.602928
G1 X133.902 Y140.708 E.00192
; LINE_WIDTH: 0.559141
G1 X133.842 Y140.788 E.00178
; LINE_WIDTH: 0.515355
G1 X133.781 Y140.868 E.00164
; LINE_WIDTH: 0.471568
G1 X133.72 Y140.948 E.00149
; LINE_WIDTH: 0.409888
G1 X133.659 Y141.029 E.00129
G3 X127.745 Y143.702 I-4.716 J-2.554 E.08922
M204 S10000
G1 X125.977 Y143.001 F30000
; LINE_WIDTH: 0.483318
G1 F7200
M204 S4000
G1 X125.753 Y142.808 E.00449
; LINE_WIDTH: 0.440458
G1 X125.529 Y142.615 E.00408
; LINE_WIDTH: 0.385022
G3 X124.618 Y141.598 I5.655 J-5.986 E.01638
; LINE_WIDTH: 0.383108
G1 X124.426 Y141.316 E.00408
; LINE_WIDTH: 0.410948
G1 X124.234 Y141.033 E.00439
; LINE_WIDTH: 0.449453
G1 X124.088 Y140.775 E.00418
; LINE_WIDTH: 0.498623
G1 X123.943 Y140.517 E.00465
; LINE_WIDTH: 0.528848
G1 X123.926 Y140.485 E.0006
M204 S10000
G1 X123.615 Y138.963 F30000
; LINE_WIDTH: 0.399296
G1 F7200
M204 S4000
G1 X123.409 Y139.425 E.0063
G1 X123.31 Y139.537 E.00185
G1 X123.483 Y139.871 E.00469
; LINE_WIDTH: 0.413988
G1 X123.645 Y140.099 E.00362
; LINE_WIDTH: 0.461228
G1 X123.807 Y140.326 E.00405
; LINE_WIDTH: 0.509668
G1 X123.899 Y140.432 E.00224
; LINE_WIDTH: 0.510468
G1 X123.853 Y140.204 E.00373
; LINE_WIDTH: 0.462428
G1 X123.808 Y139.977 E.00337
; LINE_WIDTH: 0.406887
G3 X123.624 Y139.022 I55.374 J-11.147 E.01235
M204 S10000
G1 X125.977 Y143.001 F30000
; LINE_WIDTH: 0.485416
G1 F7200
M204 S4000
G1 X126.128 Y143.163 E.00338
; LINE_WIDTH: 0.446753
G1 X126.28 Y143.324 E.0031
; LINE_WIDTH: 0.393948
G1 X126.432 Y143.486 E.00272
G1 X126.88 Y143.843 E.00704
G3 X127.687 Y143.687 I.594 J.911 E.01034
G3 X126.578 Y143.279 I1.833 J-6.693 E.01453
; LINE_WIDTH: 0.410158
G1 X126.325 Y143.161 E.00358
; LINE_WIDTH: 0.452958
G1 X126.072 Y143.043 E.00397
; LINE_WIDTH: 0.489553
G1 X126.032 Y143.026 E.00068
M204 S10000
M73 P60 R10
G1 X128.749 Y146.021 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X130.341 Y146.697 I6.328 J-12.705 E.02442
G3 X132.644 Y145.115 I2.651 J1.393 E.041
G1 X133.108 Y145.141 E.00656
G1 X133.573 Y145.474 E.00805
G1 X134.502 Y146.814 E.02301
G2 X135.002 Y147.243 I1.279 J-.983 E.00937
G1 X135.002 Y143.894 E.04725
G3 X133.352 Y143.36 I-.571 J-1.052 E.02737
G3 X131.93 Y144.338 I-4.517 J-5.047 E.02441
; CHANGE_LAYER
; Z_HEIGHT: 2.68
; LAYER_HEIGHT: 0.0800002
; WIPE_START
G1 F9000
G1 X132.912 Y143.732 E-.21928
G1 X133.352 Y143.36 E-.10937
G1 X133.506 Y143.582 E-.05135
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 32/105
; update layer progress
M73 L32
M991 S0 P31 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z3.2 I1.011 J-1.52 P1  F30000
G1 X124.877 Y137.842 Z3.2
G1 Z2.68
G1 E.4 F1800
; FEATURE: Inner wall
G1 F7200
M204 S4000
G3 X128.422 Y134.405 I4.073 J.654 E.07468
G1 X128.516 Y134.399 E.00133
G1 X128.95 Y134.371 E.00614
G3 X124.868 Y137.901 I0 J4.125 E.28266
M204 S250
G1 X125.29 Y137.908 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.476 Y134.82 I3.66 J.588 E.06245
G1 X128.543 Y134.816 E.00088
G1 X128.95 Y134.79 E.00536
G3 X125.281 Y137.968 I0 J3.707 E.23631
; WIPE_START
M204 S4000
G1 X125.393 Y137.444 E-.10168
G1 X125.589 Y136.938 E-.10303
G1 X125.777 Y136.577 E-.07756
G1 X126.049 Y136.187 E-.09033
G1 X126.076 Y136.158 E-.0074
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.449 Y124.726 Z3.28 F30000
G1 X124.826 Y113.342 Z3.28
G1 Z2.68
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.877 Y112.842 E.0071
G3 X128.422 Y109.405 I4.073 J.654 E.07468
G1 X128.516 Y109.399 E.00133
G1 X128.95 Y109.371 E.00614
G3 X124.826 Y113.402 I0 J4.125 E.27557
M204 S250
G1 X125.245 Y113.381 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.476 Y109.82 I3.705 J.115 E.06869
G1 X128.543 Y109.816 E.00088
G1 X128.95 Y109.79 E.00536
G3 X125.244 Y113.441 I0 J3.707 E.23007
; WIPE_START
M204 S4000
G1 X125.287 Y112.908 E-.10167
G1 X125.393 Y112.444 E-.09034
G1 X125.589 Y111.938 E-.10303
G1 X125.777 Y111.577 E-.07756
G1 X125.8 Y111.545 E-.0074
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z3.28 F30000
G1 Z2.68
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.17 E.09837
M204 S250
G1 X135.456 Y108.675 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.545 J-5.175 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.802 Y103.741 E.00041
G2 X135.397 Y108.668 I5.198 J-.241 E.09621
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X134.954 Y109.652 Z3.28 F30000
G1 Z2.68
G1 E.4 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G1 X134.954 Y109.448 E.00267
G1 X134.142 Y109.254 E.01097
G3 X131.293 Y107.284 I1.896 J-5.785 E.04611
G1 X131.1 Y107.556 E.00439
G1 X130.865 Y107.653 E.00334
G2 X126.416 Y107.905 I-1.886 J6.111 E.05976
G2 X123.461 Y116.248 I2.555 J5.6 E.1297
G1 X123.844 Y116.913 E.01007
G2 X126.117 Y118.942 I5.214 J-3.552 E.04041
G1 X126.89 Y119.284 E.0111
G2 X134.323 Y116.472 I2.055 J-5.797 E.11346
G1 X134.511 Y116.348 E.00295
G1 X134.626 Y116.334 E.00152
G1 X134.954 Y116.389 E.00437
G1 X134.954 Y109.712 E.08766
M204 S10000
G1 X134.552 Y109.781 F30000
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G3 X131.291 Y107.9 I1.531 J-6.423 E.05012
G1 X131.033 Y108.029 E.00379
G1 X130.766 Y108.049 E.00351
G2 X123.827 Y116.079 I-1.799 J5.459 E.17757
G2 X126.306 Y118.587 I5.065 J-2.528 E.04708
G1 X127.039 Y118.91 E.01053
G2 X133.978 Y116.264 I1.906 J-5.424 E.10601
G1 X134.25 Y116.024 E.00475
G1 X134.552 Y115.954 E.00407
G1 X134.552 Y114.676 E.01679
; LINE_WIDTH: 0.439616
G1 X134.532 Y114.576 E.0014
; LINE_WIDTH: 0.478851
G1 X134.512 Y114.477 E.00153
; LINE_WIDTH: 0.518086
G1 X134.493 Y114.377 E.00166
; LINE_WIDTH: 0.560372
G1 X134.473 Y114.277 E.0018
G2 X134.474 Y112.714 I-20.025 J-.799 E.02768
; LINE_WIDTH: 0.554862
G1 X134.494 Y112.544 E.003
; LINE_WIDTH: 0.516329
G1 X134.513 Y112.374 E.00279
; LINE_WIDTH: 0.477797
G1 X134.532 Y112.204 E.00257
; LINE_WIDTH: 0.421393
G1 X134.552 Y112.034 E.00226
G1 X134.552 Y109.841 E.02889
M204 S10000
G1 X129.539 Y108.991 F30000
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G3 X129.891 Y117.945 I-.594 J4.507 E.16721
G1 X129.253 Y118.037 E.00847
G3 X127.525 Y117.818 I-.226 J-5.141 E.02298
G3 X126.481 Y117.318 I2.337 J-6.218 E.01522
G3 X124.46 Y112.787 I2.522 J-3.841 E.06881
G1 X124.582 Y112.243 E.00732
G1 X124.833 Y111.582 E.00928
G3 X129.479 Y108.986 I4.13 J1.935 E.07461
M204 S10000
G1 X129.604 Y108.594 F30000
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G3 X133.075 Y110.776 I-.701 J4.965 E.05546
G1 X133.46 Y111.461 E.01032
G1 X133.684 Y112.055 E.00833
; LINE_WIDTH: 0.440507
G1 X133.74 Y112.205 E.00221
; LINE_WIDTH: 0.481524
G1 X133.797 Y112.354 E.00242
; LINE_WIDTH: 0.522542
G1 X133.853 Y112.504 E.00264
; LINE_WIDTH: 0.560017
G1 X133.91 Y112.654 E.00283
G3 X133.917 Y114.233 I-7.569 J.824 E.02799
; LINE_WIDTH: 0.557321
G1 X133.84 Y114.468 E.00436
; LINE_WIDTH: 0.518086
G1 X133.763 Y114.703 E.00404
; LINE_WIDTH: 0.478851
G1 X133.685 Y114.938 E.00372
; LINE_WIDTH: 0.420215
G3 X127.898 Y118.332 I-4.746 J-1.46 E.09679
G3 X126.862 Y117.975 I.74 J-3.822 E.01445
G3 X124.86 Y110.727 I2.085 J-4.476 E.11228
G3 X129.545 Y108.588 I4.106 J2.793 E.07113
M204 S10000
G1 X134.149 Y110.09 F30000
; LINE_WIDTH: 0.426332
G1 F7200
M204 S4000
G3 X132.818 Y109.575 I2.307 J-7.941 E.01905
; LINE_WIDTH: 0.464436
G1 X132.68 Y109.524 E.00215
; LINE_WIDTH: 0.501311
G1 X132.542 Y109.473 E.00233
; LINE_WIDTH: 0.494811
G1 X132.759 Y109.729 E.00522
; LINE_WIDTH: 0.421662
G3 X133.405 Y110.546 I-7.371 J6.496 E.01374
G1 X133.817 Y111.275 E.01104
G1 X134.062 Y111.916 E.00904
G1 X134.149 Y112.259 E.00467
G1 X134.149 Y110.15 E.02781
M204 S10000
G1 X133.786 Y110.344 F30000
; LINE_WIDTH: 0.385928
G1 F7200
M204 S4000
G1 X133.717 Y110.384 E.00096
G1 X133.774 Y110.417 E.00079
M204 S10000
G1 X134.16 Y114.676 F30000
; LINE_WIDTH: 0.420321
G1 F7200
M204 S4000
G1 X134.137 Y114.834 E.0021
; LINE_WIDTH: 0.465266
G1 X134.115 Y114.993 E.00234
; LINE_WIDTH: 0.510211
G1 X134.092 Y115.151 E.00257
; LINE_WIDTH: 0.555156
G1 X134.07 Y115.31 E.00281
; LINE_WIDTH: 0.600373
G1 X134.047 Y115.429 E.0023
; LINE_WIDTH: 0.645863
G1 X134.024 Y115.547 E.00247
; LINE_WIDTH: 0.646715
G1 X133.963 Y115.627 E.00207
; LINE_WIDTH: 0.602928
G1 X133.902 Y115.708 E.00192
; LINE_WIDTH: 0.559141
G1 X133.842 Y115.788 E.00178
; LINE_WIDTH: 0.515355
G1 X133.781 Y115.868 E.00164
; LINE_WIDTH: 0.471568
G1 X133.72 Y115.948 E.00149
; LINE_WIDTH: 0.410066
G1 X133.659 Y116.029 E.00129
G3 X130.587 Y108.417 I-4.704 J-2.527 E.30981
; LINE_WIDTH: 0.433518
G1 X130.706 Y108.438 E.00164
; LINE_WIDTH: 0.479938
G1 X130.826 Y108.459 E.00183
; LINE_WIDTH: 0.526358
G1 X130.945 Y108.479 E.00201
; LINE_WIDTH: 0.572778
G1 X131.064 Y108.5 E.00219
; LINE_WIDTH: 0.619198
G1 X131.184 Y108.521 E.00238
; LINE_WIDTH: 0.618178
G1 X131.34 Y108.626 E.0037
; LINE_WIDTH: 0.569718
G1 X131.497 Y108.731 E.0034
; LINE_WIDTH: 0.521258
G1 X131.653 Y108.837 E.0031
; LINE_WIDTH: 0.482687
G3 X132.493 Y109.438 I-14.874 J21.671 E.01567
M204 S10000
G1 X130.495 Y105.876 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G3 X130.092 Y104.498 I5.83 J-2.451 E.0203
G1 X129.801 Y104.498 E.00411
G1 X129.393 Y105.212 E.01161
G3 X127.071 Y106.977 I-2.935 J-1.452 E.04265
G1 X126.607 Y107.013 E.00657
G1 X126.142 Y106.734 E.00765
G1 X125.678 Y105.92 E.01322
G2 X124.309 Y104.498 I-3.069 J1.585 E.02824
G1 X122.371 Y104.498 E.02735
G1 X121.963 Y105.212 E.01161
G3 X120.998 Y106.383 I-3.604 J-1.988 E.02152
G1 X120.998 Y108.114 E.02443
M204 S10000
G1 X123.335 Y110.12 F30000
G1 F9000
M204 S4000
G2 X122.641 Y111.7 I5.996 J3.577 E.02441
G1 X122.427 Y111.829 E.00353
G3 X121.034 Y113.791 I-6.1 J-2.856 E.03413
G1 X120.998 Y113.814 E.0006
G1 X120.998 Y110.516 E.04652
G2 X121.963 Y110.729 I.88 J-1.696 E.0141
G1 X122.427 Y110.449 E.00765
G3 X123.82 Y108.487 I6.1 J2.856 E.03413
G3 X125.641 Y107.837 I2.263 J3.464 E.02752
G3 X126.664 Y107.356 I2.77 J4.568 E.01598
; WIPE_START
G1 X125.641 Y107.837 E-.21481
G1 X125.214 Y107.87 E-.08139
G1 X124.798 Y108.017 E-.0838
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X124.202 Y118.017 Z3.28 F30000
G1 Z2.68
G1 E.4 F1800
G1 F9000
M204 S4000
G3 X123.182 Y116.625 I5.014 J-4.744 E.02441
G2 X122.427 Y117.879 I9.222 J6.409 E.02067
G1 X121.963 Y118.159 E.00765
G3 X120.998 Y117.946 I-.085 J-1.909 E.0141
G1 X120.998 Y121.244 E.04652
G1 X121.034 Y121.222 E.0006
G2 X122.427 Y119.26 I-4.707 J-4.818 E.03413
G1 X122.892 Y118.98 E.00765
G3 X124.749 Y119.633 I-.398 J4.102 E.02805
G3 X126.142 Y121.595 I-4.707 J4.818 E.03413
G1 X126.607 Y121.874 E.00765
G2 X129.393 Y120.073 I-.123 J-3.247 E.04913
G2 X131.809 Y119.402 I-.857 J-7.766 E.03553
G1 X132.18 Y119.633 E.00616
G3 X133.573 Y121.595 I-4.707 J4.818 E.03413
G1 X134.037 Y121.874 E.00765
G2 X135.002 Y121.662 I.085 J-1.909 E.0141
G1 X135.002 Y124.959 E.04652
G1 X134.966 Y124.937 E.0006
G3 X133.573 Y122.975 I4.706 J-4.818 E.03413
G1 X133.108 Y122.695 E.00765
G2 X131.251 Y123.348 I.398 J4.102 E.02805
G2 X129.858 Y125.31 I4.707 J4.818 E.03413
G1 X129.393 Y125.59 E.00765
G3 X127.536 Y124.937 I.398 J-4.101 E.02805
G3 X126.142 Y122.975 I4.707 J-4.818 E.03413
G1 X125.678 Y122.695 E.00765
G2 X123.82 Y123.348 I.398 J4.102 E.02805
G2 X122.427 Y125.31 I4.707 J4.818 E.03413
G1 X121.963 Y125.59 E.00765
G3 X120.998 Y125.377 I-.085 J-1.909 E.0141
G1 X120.998 Y128.675 E.04652
G1 X121.034 Y128.652 E.0006
G2 X122.427 Y126.69 I-4.707 J-4.818 E.03413
G1 X122.892 Y126.41 E.00765
G3 X124.749 Y127.063 I-.398 J4.101 E.02805
G3 X126.142 Y129.025 I-4.707 J4.818 E.03413
G1 X126.607 Y129.305 E.00765
G2 X128.464 Y128.652 I-.398 J-4.101 E.02805
G2 X129.858 Y126.69 I-4.707 J-4.818 E.03413
G1 X130.322 Y126.41 E.00765
G3 X132.18 Y127.063 I-.398 J4.101 E.02805
G3 X133.573 Y129.025 I-4.707 J4.818 E.03413
G1 X134.037 Y129.305 E.00765
G2 X135.002 Y129.092 I.085 J-1.909 E.0141
G1 X135.002 Y132.39 E.04652
G1 X134.966 Y132.367 E.0006
G3 X133.573 Y130.406 I4.707 J-4.818 E.03413
G1 X133.108 Y130.126 E.00765
G2 X131.251 Y130.778 I.398 J4.101 E.02805
G2 X130.24 Y132.07 I3.684 J3.924 E.02323
G2 X127.312 Y132.153 I-1.28 J6.528 E.04166
G3 X126.142 Y130.406 I5.469 J-4.926 E.02977
G1 X125.678 Y130.126 E.00765
G2 X123.82 Y130.778 I.398 J4.101 E.02805
G2 X122.427 Y132.74 I4.707 J4.818 E.03413
G1 X121.963 Y133.02 E.00765
G3 X120.998 Y132.807 I-.085 J-1.909 E.0141
G2 X121.213 Y135.911 I23.05 J-.036 E.04393
G2 X122.427 Y134.121 I-5.207 J-4.839 E.03064
G1 X122.892 Y133.841 E.00765
G3 X124.065 Y134.127 I.052 J2.336 E.01724
G2 X123.093 Y135.553 I4.374 J4.028 E.02443
; WIPE_START
G1 X123.525 Y134.807 E-.1637
G1 X124.065 Y134.127 E-.16497
G1 X123.81 Y134.037 E-.05133
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X134.954 Y135.603 Z3.28 F30000
G1 Z2.68
G1 E.4 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G1 X134.631 Y135.665 E.00433
G1 X134.394 Y135.598 E.00323
G2 X132.159 Y133.262 I-6.046 J3.548 E.04284
G2 X125.36 Y133.521 I-3.203 J5.297 E.09458
G1 X124.762 Y134.007 E.01012
G2 X122.814 Y138.832 I4.252 J4.522 E.0705
G1 X122.708 Y139.042 E.00309
G3 X122.275 Y139.213 I-.688 J-1.11 E.00613
G2 X126.979 Y144.9 I12.63 J-5.656 E.0981
G1 X127.151 Y144.6 E.00455
G1 X127.381 Y144.461 E.00353
G1 X128.237 Y144.601 E.01139
G2 X134.323 Y141.472 I.689 J-6.143 E.09522
G1 X134.511 Y141.348 E.00295
G1 X134.626 Y141.334 E.00152
G1 X134.954 Y141.389 E.00437
G1 X134.954 Y135.663 E.07517
M204 S10000
G1 X134.552 Y136.043 F30000
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G1 X134.244 Y135.974 E.00414
G1 X134.016 Y135.792 E.00382
G2 X126.089 Y133.528 I-5.069 J2.737 E.12064
G2 X123.217 Y138.832 I2.891 J4.995 E.08333
G1 X123.199 Y138.979 E.00193
G1 X123.031 Y139.283 E.00457
G1 X122.82 Y139.43 E.00337
G2 X126.883 Y144.328 I11.773 J-5.632 E.08441
G1 X127.098 Y144.14 E.00375
G1 X127.365 Y144.055 E.00367
G2 X128.523 Y144.218 I4.342 J-26.733 E.01535
G2 X133.978 Y141.264 I.419 J-5.74 E.08603
G1 X134.25 Y141.024 E.00475
G1 X134.552 Y140.954 E.00407
G1 X134.552 Y136.103 E.0637
; WIPE_START
G1 X134.552 Y138.103 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.593 Y141.567 Z3.28 F30000
G1 Z2.68
G1 E.4 F1800
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G3 X124.833 Y136.582 I3.398 J-3.068 E.0701
G3 X131.66 Y134.848 I4.123 J1.925 E.10576
G3 X129.891 Y142.945 I-2.708 J3.65 E.13696
G3 X125.636 Y141.608 I-.936 J-4.459 E.06119
M204 S10000
G1 X125.313 Y141.856 F30000
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G3 X124.358 Y140.333 I4.083 J-3.621 E.02371
G1 X124.134 Y139.639 E.00958
G3 X124.366 Y136.673 I4.881 J-1.111 E.03966
G3 X131.492 Y134.258 I4.591 J1.826 E.1123
G3 X126.743 Y142.924 I-2.546 J4.239 E.19881
G3 X125.356 Y141.897 I2.447 J-4.756 E.02276
M204 S10000
G1 X125.977 Y143.001 F30000
; LINE_WIDTH: 0.483403
G1 F7200
M204 S4000
G1 X125.754 Y142.809 E.00448
; LINE_WIDTH: 0.440713
G1 X125.531 Y142.616 E.00407
; LINE_WIDTH: 0.406358
G1 X125.291 Y142.371 E.00435
; LINE_WIDTH: 0.372297
G3 X124.618 Y141.598 I3.989 J-4.151 E.01188
; LINE_WIDTH: 0.383103
G1 X124.426 Y141.316 E.00407
; LINE_WIDTH: 0.410933
G1 X124.234 Y141.034 E.00438
; LINE_WIDTH: 0.449438
G1 X124.088 Y140.775 E.00418
; LINE_WIDTH: 0.498618
G1 X123.943 Y140.517 E.00465
; LINE_WIDTH: 0.528838
G1 X123.926 Y140.485 E.0006
M204 S10000
G1 X123.615 Y138.963 F30000
; LINE_WIDTH: 0.409929
G1 F7200
M204 S4000
G3 X123.803 Y137.066 I6.849 J-.281 E.02448
G3 X133.637 Y135.941 I5.147 J1.443 E.16197
; LINE_WIDTH: 0.431598
G1 X133.714 Y136.047 E.00177
; LINE_WIDTH: 0.475138
G1 X133.792 Y136.153 E.00196
; LINE_WIDTH: 0.518678
G1 X133.869 Y136.259 E.00214
; LINE_WIDTH: 0.562218
G1 X133.946 Y136.365 E.00233
; LINE_WIDTH: 0.605248
G1 X133.985 Y136.409 E.00113
; LINE_WIDTH: 0.647768
G1 X134.024 Y136.453 E.00121
; LINE_WIDTH: 0.644251
G1 X134.049 Y136.598 E.00301
; LINE_WIDTH: 0.594696
G1 X134.074 Y136.743 E.00277
; LINE_WIDTH: 0.545141
G1 X134.099 Y136.888 E.00253
; LINE_WIDTH: 0.495586
G1 X134.123 Y137.034 E.0023
; LINE_WIDTH: 0.449891
G1 X134.144 Y137.219 E.00263
; LINE_WIDTH: 0.408058
G1 X134.165 Y137.405 E.00238
; LINE_WIDTH: 0.366225
G1 X134.186 Y137.591 E.00213
; LINE_WIDTH: 0.326943
G1 X134.204 Y137.931 E.00344
; LINE_WIDTH: 0.282661
G3 X134.216 Y138.947 I-7.888 J.597 E.0088
; LINE_WIDTH: 0.302711
G1 X134.199 Y139.173 E.00211
; LINE_WIDTH: 0.336398
G1 X134.182 Y139.399 E.00236
; LINE_WIDTH: 0.370085
G1 X134.165 Y139.625 E.00261
; LINE_WIDTH: 0.410766
G1 X134.141 Y139.796 E.00222
; LINE_WIDTH: 0.458441
G1 X134.118 Y139.968 E.00249
; LINE_WIDTH: 0.506116
G1 X134.094 Y140.139 E.00276
; LINE_WIDTH: 0.553791
G1 X134.07 Y140.31 E.00302
; LINE_WIDTH: 0.600373
G1 X134.047 Y140.429 E.0023
; LINE_WIDTH: 0.645863
G1 X134.024 Y140.547 E.00247
; LINE_WIDTH: 0.646716
G1 X133.963 Y140.627 E.00207
; LINE_WIDTH: 0.602933
G1 X133.902 Y140.708 E.00192
; LINE_WIDTH: 0.55915
G1 X133.842 Y140.788 E.00178
; LINE_WIDTH: 0.515366
G1 X133.781 Y140.868 E.00164
; LINE_WIDTH: 0.471583
G1 X133.72 Y140.948 E.00149
; LINE_WIDTH: 0.409894
G1 X133.659 Y141.029 E.00129
G3 X127.745 Y143.702 I-4.716 J-2.554 E.08922
M204 S10000
G1 X125.977 Y143.001 F30000
; LINE_WIDTH: 0.485801
G1 F7200
M204 S4000
G1 X126.105 Y143.141 E.00289
; LINE_WIDTH: 0.447908
G1 X126.232 Y143.281 E.00266
; LINE_WIDTH: 0.395065
G1 X126.36 Y143.421 E.00233
G2 X126.88 Y143.841 I4.387 J-4.9 E.00824
G3 X127.321 Y143.669 I.519 J.676 E.00591
G1 X127.687 Y143.687 E.00451
G3 X126.591 Y143.281 I1.283 J-5.145 E.01443
; LINE_WIDTH: 0.412046
G1 X126.331 Y143.162 E.00367
; LINE_WIDTH: 0.454001
G1 X126.072 Y143.044 E.00406
; LINE_WIDTH: 0.489863
G1 X126.032 Y143.026 E.00068
M204 S10000
G1 X123.615 Y138.963 F30000
; LINE_WIDTH: 0.399296
G1 F7200
M204 S4000
G1 X123.409 Y139.425 E.0063
G1 X123.31 Y139.537 E.00185
G1 X123.483 Y139.871 E.00469
; LINE_WIDTH: 0.413981
G1 X123.645 Y140.099 E.00362
; LINE_WIDTH: 0.461206
G1 X123.807 Y140.326 E.00405
; LINE_WIDTH: 0.509643
G1 X123.899 Y140.432 E.00224
; LINE_WIDTH: 0.510451
G1 X123.853 Y140.204 E.00373
; LINE_WIDTH: 0.462418
G1 X123.808 Y139.977 E.00337
; LINE_WIDTH: 0.406886
G3 X123.624 Y139.022 I55.469 J-11.165 E.01235
M204 S10000
G1 X128.78 Y146.037 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X130.374 Y146.709 I6.363 J-12.882 E.02442
G3 X132.644 Y145.023 I2.87 J1.493 E.04128
G1 X133.108 Y144.987 E.00657
G1 X133.573 Y145.266 E.00765
G1 X134.037 Y146.08 E.01322
G2 X135.002 Y147.251 I3.604 J-1.988 E.02152
G1 X135.002 Y143.953 E.04652
G1 X134.502 Y144.13 E.00749
G3 X133.299 Y143.405 I-.247 J-.952 E.02207
G3 X131.868 Y144.371 I-4.468 J-5.078 E.02441
; WIPE_START
G1 X132.351 Y144.112 E-.10396
G1 X133.299 Y143.405 E-.22467
G1 X133.433 Y143.64 E-.05137
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X134.168 Y132.215 Z3.28 F30000
G1 X135.002 Y119.26 Z3.28
G1 Z2.68
G1 E.4 F1800
G1 F9000
M204 S4000
G1 X135.002 Y117.529 E.02443
G3 X134.478 Y117.025 I4.738 J-5.455 E.01026
G3 X133.368 Y118.346 I-5.065 J-3.128 E.02443
; CHANGE_LAYER
; Z_HEIGHT: 2.76
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X133.96 Y117.74 E-.161
G1 X134.478 Y117.025 E-.16768
M73 P61 R10
G1 X134.673 Y117.212 E-.05132
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 33/105
; update layer progress
M73 L33
M991 S0 P32 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z3.28 I-1.649 J-.783 P1  F30000
G1 X124.878 Y137.842 Z3.28
G1 Z2.76
G1 E.4 F1800
; FEATURE: Inner wall
G1 F7200
M204 S4000
G3 X128.422 Y134.405 I4.073 J.654 E.07467
G1 X128.504 Y134.4 E.00116
G1 X128.95 Y134.371 E.00631
G3 X124.868 Y137.901 I0 J4.125 E.28265
M204 S250
G1 X125.29 Y137.908 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.476 Y134.82 I3.66 J.588 E.06245
G1 X128.531 Y134.816 E.00073
G1 X128.95 Y134.79 E.00552
G3 X125.281 Y137.968 I0 J3.707 E.23631
; WIPE_START
M204 S4000
G1 X125.393 Y137.444 E-.10168
G1 X125.557 Y136.998 E-.09034
G1 X125.777 Y136.577 E-.09032
G1 X126.049 Y136.187 E-.09035
G1 X126.075 Y136.158 E-.00731
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.449 Y124.727 Z3.36 F30000
G1 X124.826 Y113.344 Z3.36
G1 Z2.76
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.876 Y112.841 E.00713
G3 X128.422 Y109.405 I4.074 J.656 E.07468
G1 X128.504 Y109.4 E.00116
G1 X128.95 Y109.371 E.00631
G3 X124.825 Y113.404 I0 J4.126 E.27565
M204 S250
G1 X125.244 Y113.381 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.476 Y109.82 I3.706 J.116 E.0687
G1 X128.531 Y109.816 E.00073
G1 X128.95 Y109.79 E.00552
G3 X125.243 Y113.441 I0 J3.708 E.23015
; WIPE_START
M204 S4000
G1 X125.287 Y112.908 E-.10168
G1 X125.393 Y112.444 E-.09034
G1 X125.557 Y111.998 E-.09034
G1 X125.777 Y111.577 E-.09032
G1 X125.799 Y111.545 E-.00732
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z3.36 F30000
G1 Z2.76
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.675 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.545 J-5.175 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.803 Y103.748 E.0005
G2 X135.397 Y108.668 I5.198 J-.248 E.09612
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X134.954 Y109.652 Z3.36 F30000
G1 Z2.76
G1 E.4 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G1 X134.954 Y109.448 E.00267
G1 X134.142 Y109.254 E.01097
G3 X131.293 Y107.284 I1.891 J-5.777 E.04611
G1 X131.1 Y107.556 E.00439
G1 X130.865 Y107.653 E.00334
G2 X126.416 Y107.905 I-1.886 J6.112 E.05976
G2 X123.461 Y116.248 I2.546 J5.597 E.12973
G1 X123.844 Y116.913 E.01007
G2 X134.323 Y116.472 I5.105 J-3.429 E.16494
G1 X134.511 Y116.348 E.00295
G1 X134.626 Y116.334 E.00152
G1 X134.954 Y116.389 E.00437
G1 X134.954 Y109.712 E.08766
M204 S10000
G1 X134.552 Y109.781 F30000
G1 F7200
M204 S4000
G3 X131.291 Y107.9 I1.596 J-6.536 E.05009
G1 X131.033 Y108.029 E.00379
G1 X130.766 Y108.049 E.00351
G2 X123.827 Y116.079 I-1.8 J5.458 E.17759
G2 X133.978 Y116.264 I5.124 J-2.583 E.16361
G1 X134.25 Y116.024 E.00475
G1 X134.552 Y115.954 E.00407
G1 X134.552 Y114.676 E.01679
; LINE_WIDTH: 0.444483
G1 X134.527 Y114.501 E.00245
; LINE_WIDTH: 0.493453
G1 X134.503 Y114.327 E.00274
; LINE_WIDTH: 0.553625
G1 X134.478 Y114.152 E.00308
G1 X134.489 Y113.408 E.01301
; LINE_WIDTH: 0.559888
G1 X134.474 Y112.714 E.01228
; LINE_WIDTH: 0.554862
G1 X134.494 Y112.544 E.003
; LINE_WIDTH: 0.516329
G1 X134.513 Y112.374 E.00279
; LINE_WIDTH: 0.477797
G1 X134.532 Y112.204 E.00257
; LINE_WIDTH: 0.421393
G1 X134.552 Y112.034 E.00226
G1 X134.552 Y109.841 E.02889
M204 S10000
G1 X129.519 Y108.989 F30000
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G3 X133.306 Y112.194 I-.606 J4.556 E.06881
G3 X133.384 Y114.509 I-4.573 J1.314 E.03073
G3 X128.585 Y118.028 I-4.448 J-1.035 E.08509
G3 X128.443 Y108.986 I.371 J-4.528 E.17578
G3 X129.459 Y108.985 I.512 J3.91 E.01337
M204 S10000
G1 X129.545 Y108.587 F30000
G1 F7200
M204 S4000
G3 X132.668 Y110.253 I-.585 J4.857 E.04756
G1 X133.075 Y110.776 E.0087
G1 X133.46 Y111.461 E.01032
G1 X133.684 Y112.055 E.00833
; LINE_WIDTH: 0.440507
G1 X133.74 Y112.204 E.00221
; LINE_WIDTH: 0.481524
G1 X133.797 Y112.354 E.00242
; LINE_WIDTH: 0.522542
G1 X133.853 Y112.504 E.00264
; LINE_WIDTH: 0.561075
G1 X133.91 Y112.654 E.00284
G3 X133.917 Y114.233 I-8.486 J.828 E.02803
; LINE_WIDTH: 0.557321
G1 X133.84 Y114.468 E.00436
; LINE_WIDTH: 0.518086
G1 X133.763 Y114.703 E.00404
; LINE_WIDTH: 0.478851
G1 X133.685 Y114.938 E.00372
; LINE_WIDTH: 0.420215
G3 X127.898 Y118.332 I-4.746 J-1.46 E.09679
G3 X128.381 Y108.588 I1.058 J-4.832 E.18256
G3 X129.485 Y108.583 I.571 J4.377 E.01454
M204 S10000
G1 X134.149 Y110.09 F30000
; LINE_WIDTH: 0.425597
G1 F7200
M204 S4000
G3 X132.838 Y109.582 I2.218 J-7.673 E.01874
; LINE_WIDTH: 0.460511
G1 X132.69 Y109.528 E.00228
; LINE_WIDTH: 0.500016
G1 X132.542 Y109.473 E.00249
; LINE_WIDTH: 0.494826
G1 X132.756 Y109.73 E.00521
; LINE_WIDTH: 0.421658
G3 X133.405 Y110.546 I-11.339 J9.694 E.01374
G1 X133.817 Y111.275 E.01104
G1 X134.062 Y111.916 E.00904
G1 X134.149 Y112.259 E.00467
G1 X134.149 Y110.15 E.02781
M204 S10000
G1 X133.786 Y110.344 F30000
; LINE_WIDTH: 0.385928
G1 F7200
M204 S4000
G1 X133.717 Y110.384 E.00096
G1 X133.774 Y110.417 E.00079
M204 S10000
G1 X134.16 Y114.676 F30000
; LINE_WIDTH: 0.420316
G1 F7200
M204 S4000
G1 X134.137 Y114.834 E.0021
; LINE_WIDTH: 0.465251
G1 X134.115 Y114.993 E.00234
; LINE_WIDTH: 0.510186
G1 X134.092 Y115.151 E.00257
; LINE_WIDTH: 0.555121
G1 X134.07 Y115.31 E.00281
; LINE_WIDTH: 0.600343
G1 X134.047 Y115.429 E.0023
; LINE_WIDTH: 0.645853
G1 X134.024 Y115.547 E.00248
; LINE_WIDTH: 0.646715
G1 X133.963 Y115.627 E.00207
; LINE_WIDTH: 0.602928
G1 X133.902 Y115.708 E.00192
; LINE_WIDTH: 0.559141
G1 X133.842 Y115.788 E.00178
; LINE_WIDTH: 0.515355
G1 X133.781 Y115.868 E.00164
; LINE_WIDTH: 0.471568
G1 X133.72 Y115.948 E.00149
; LINE_WIDTH: 0.409585
G1 X133.659 Y116.029 E.00129
G3 X130.587 Y108.417 I-4.704 J-2.527 E.30943
; LINE_WIDTH: 0.433522
G1 X130.706 Y108.438 E.00164
; LINE_WIDTH: 0.47995
G1 X130.826 Y108.459 E.00183
; LINE_WIDTH: 0.526378
G1 X130.945 Y108.479 E.00201
; LINE_WIDTH: 0.572806
G1 X131.064 Y108.5 E.00219
; LINE_WIDTH: 0.619234
G1 X131.184 Y108.521 E.00238
; LINE_WIDTH: 0.618211
G1 X131.34 Y108.626 E.0037
; LINE_WIDTH: 0.569738
G1 X131.497 Y108.731 E.0034
; LINE_WIDTH: 0.521265
G1 X131.653 Y108.837 E.0031
; LINE_WIDTH: 0.482692
G3 X132.493 Y109.438 I-14.866 J21.659 E.01567
M204 S10000
G1 X130.444 Y105.743 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G3 X130.092 Y104.498 I5.652 J-2.268 E.01829
G1 X129.659 Y104.498 E.00612
G1 X129.393 Y105.083 E.00906
G3 X127.071 Y107.079 I-3.213 J-1.389 E.04471
G3 X126.142 Y107.073 I-.459 J-.797 E.01374
G1 X125.678 Y106.05 E.01585
G2 X124.358 Y104.498 I-3.164 J1.354 E.02918
G1 X122.228 Y104.498 E.03005
G1 X121.963 Y105.083 E.00906
G3 X120.998 Y106.394 I-3.706 J-1.716 E.02312
G1 X120.998 Y108.125 E.02443
M204 S10000
G1 X123.497 Y109.851 F30000
G1 F9000
M204 S4000
G2 X122.741 Y111.403 I5.859 J3.814 E.02441
G1 X122.427 Y111.49 E.0046
G3 X121.498 Y113.316 I-9.731 J-3.801 E.02895
G3 X120.998 Y113.825 I-1.432 J-.908 E.01014
G1 X120.998 Y110.581 E.04576
G2 X121.963 Y110.917 I1.646 J-3.176 E.01446
G1 X122.427 Y110.788 E.0068
G3 X123.356 Y108.962 I9.731 J3.801 E.02895
G3 X125.678 Y107.646 I3.2 J2.94 E.03827
G2 X126.184 Y107.549 I.202 J-.316 E.00802
G3 X126.338 Y107.486 I.656 J1.39 E.00234
; WIPE_START
G1 X126.184 Y107.549 E-.03154
G1 X125.89 Y107.705 E-.06325
G1 X125.678 Y107.646 E-.0418
G1 X125.214 Y107.769 E-.09128
G1 X124.477 Y108.082 E-.15213
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.321 Y116.421 Z3.36 F30000
G1 X135.002 Y119.271 Z3.36
G1 Z2.76
G1 E.4 F1800
G1 F9000
M204 S4000
G1 X135.002 Y117.54 E.02443
G3 X134.488 Y117.008 I6.088 J-6.395 E.01044
G3 X133.383 Y118.333 I-5.089 J-3.119 E.02443
M204 S10000
G1 X124.229 Y118.045 F30000
G1 F9000
M204 S4000
G3 X123.202 Y116.658 I4.938 J-4.729 E.02441
G2 X122.427 Y118.218 I7.529 J4.713 E.02462
G1 X121.963 Y118.347 E.0068
G3 X120.998 Y118.012 I.681 J-3.512 E.01446
G1 X120.998 Y121.255 E.04576
G2 X121.498 Y120.746 I-.932 J-1.417 E.01014
G2 X122.427 Y118.921 I-8.803 J-5.627 E.02895
G1 X122.892 Y118.792 E.0068
G3 X125.214 Y120.108 I-.878 J4.256 E.03827
G3 X126.142 Y121.934 I-8.802 J5.627 E.02895
G2 X127.071 Y121.94 I.469 J-.791 E.01374
G2 X129.336 Y120.042 I-.873 J-3.342 E.04307
G2 X131.833 Y119.389 I-.402 J-6.636 E.03665
G3 X132.644 Y120.108 I-1.264 J2.244 E.0154
G3 X133.573 Y121.934 I-8.802 J5.627 E.02895
G1 X134.037 Y122.063 E.0068
G2 X135.002 Y121.727 I-.681 J-3.511 E.01446
G1 X135.002 Y124.97 E.04576
G3 X134.502 Y124.462 I.931 J-1.417 E.01014
G3 X133.573 Y122.636 I8.801 J-5.626 E.02895
G1 X133.108 Y122.507 E.0068
G2 X130.786 Y123.823 I.878 J4.256 E.03827
G2 X129.858 Y125.649 I8.8 J5.626 E.02895
G1 X129.393 Y125.778 E.0068
G3 X127.071 Y124.462 I.878 J-4.255 E.03827
G3 X126.142 Y122.636 I8.803 J-5.627 E.02895
G1 X125.678 Y122.507 E.0068
G2 X123.356 Y123.823 I.878 J4.256 E.03827
G2 X122.427 Y125.649 I8.802 J5.627 E.02895
G1 X121.963 Y125.778 E.0068
G3 X120.998 Y125.442 I.681 J-3.511 E.01446
G1 X120.998 Y128.686 E.04576
G2 X121.498 Y128.177 I-.932 J-1.417 E.01014
G2 X122.427 Y126.351 I-8.803 J-5.627 E.02895
G1 X122.892 Y126.222 E.0068
G3 X125.214 Y127.538 I-.878 J4.256 E.03827
G3 X126.142 Y129.364 I-8.802 J5.627 E.02895
G1 X126.607 Y129.493 E.0068
G2 X128.929 Y128.177 I-.878 J-4.255 E.03827
G2 X129.858 Y126.351 I-8.803 J-5.627 E.02895
G1 X130.322 Y126.222 E.0068
G3 X132.644 Y127.538 I-.878 J4.256 E.03827
G3 X133.573 Y129.364 I-8.802 J5.627 E.02895
G1 X134.037 Y129.493 E.0068
G2 X135.002 Y129.157 I-.681 J-3.511 E.01446
G1 X135.002 Y132.401 E.04576
G3 X134.502 Y131.892 I.931 J-1.417 E.01014
G3 X133.573 Y130.066 I8.801 J-5.626 E.02895
G2 X132.644 Y130.06 I-.469 J.791 E.01374
G2 X130.322 Y132.057 I.891 J3.385 E.04471
G2 X127.32 Y132.151 I-1.278 J7.122 E.04269
G3 X126.142 Y130.066 I5.335 J-4.387 E.03395
G1 X125.678 Y129.938 E.0068
G2 X123.356 Y131.254 I.878 J4.256 E.03827
G2 X122.427 Y133.079 I8.802 J5.627 E.02895
G1 X121.963 Y133.208 E.0068
G3 X120.998 Y132.873 I.681 J-3.511 E.01446
G2 X121.212 Y135.906 I23.119 J-.107 E.04293
G2 X122.427 Y133.782 I-5.143 J-4.351 E.03472
G1 X122.892 Y133.653 E.0068
G3 X124.099 Y134.092 I-.917 J4.404 E.01819
G2 X123.114 Y135.508 I4.372 J4.093 E.02443
; WIPE_START
G1 X123.525 Y134.807 E-.15439
G1 X124.099 Y134.092 E-.17429
G1 X123.85 Y133.986 E-.05132
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X134.954 Y135.603 Z3.36 F30000
G1 Z2.76
G1 E.4 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G1 X134.631 Y135.665 E.00433
G1 X134.394 Y135.598 E.00323
G2 X133.304 Y134.174 I-7.382 J4.521 E.02359
G1 X132.716 Y133.648 E.01037
G2 X125.36 Y133.521 I-3.763 J4.872 E.10352
G1 X124.762 Y134.007 E.01012
G2 X122.814 Y138.832 I4.258 J4.524 E.07049
G1 X122.708 Y139.042 E.00309
G3 X122.275 Y139.213 I-.688 J-1.11 E.00613
G2 X126.979 Y144.9 I12.63 J-5.656 E.0981
G1 X127.151 Y144.6 E.00455
G1 X127.385 Y144.46 E.00358
G1 X128.237 Y144.601 E.01134
G2 X130.704 Y144.381 I.692 J-6.177 E.03274
G1 X131.485 Y144.095 E.01091
G2 X134.323 Y141.472 I-2.599 J-5.66 E.0516
G1 X134.511 Y141.348 E.00295
G1 X134.626 Y141.334 E.00152
G1 X134.954 Y141.389 E.00437
G1 X134.954 Y135.663 E.07517
M204 S10000
G1 X134.552 Y136.043 F30000
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G1 X134.244 Y135.974 E.00414
G1 X134.016 Y135.792 E.00382
G2 X125.586 Y133.855 I-5.066 J2.733 E.12851
G1 X125.022 Y134.314 E.00955
G2 X123.217 Y138.832 I3.98 J4.21 E.06593
G1 X123.199 Y138.979 E.00193
G1 X123.031 Y139.283 E.00457
G1 X122.82 Y139.43 E.00337
G2 X126.883 Y144.328 I11.773 J-5.632 E.08441
G1 X127.097 Y144.14 E.00373
G1 X127.366 Y144.055 E.0037
G2 X128.523 Y144.218 I4.247 J-26.013 E.01534
G2 X130.597 Y143.992 I.337 J-6.559 E.02751
G1 X131.336 Y143.721 E.01034
G2 X133.978 Y141.264 I-2.455 J-5.289 E.04817
G1 X134.25 Y141.024 E.00475
G1 X134.552 Y140.954 E.00407
G1 X134.552 Y136.103 E.0637
; WIPE_START
G1 X134.552 Y138.103 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X124.405 Y138.36 Z3.36 F30000
G1 Z2.76
G1 E.4 F1800
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G3 X128.443 Y133.986 I4.564 J.163 E.08514
G3 X133.464 Y139.01 I.507 J4.514 E.10707
G3 X130.362 Y142.814 I-4.528 J-.526 E.06805
G3 X125.538 Y141.498 I-1.41 J-4.333 E.0695
G3 X124.407 Y138.42 I3.355 J-2.98 E.04408
M204 S10000
G1 X124.002 Y138.36 F30000
G1 F7200
M204 S4000
G3 X132.371 Y134.922 I4.955 J.158 E.14961
G3 X133.784 Y139.563 I-3.507 J3.604 E.06647
G3 X126.908 Y143.004 I-4.841 J-1.084 E.1155
G1 X126.283 Y142.669 E.00931
G1 X125.77 Y142.292 E.00835
G3 X124.581 Y140.823 I3.642 J-4.166 E.02494
G3 X124.004 Y138.42 I4.558 J-2.364 E.03277
M204 S10000
G1 X123.615 Y138.963 F30000
; LINE_WIDTH: 0.409869
G1 F7200
M204 S4000
G3 X124.234 Y135.994 I5.71 J-.359 E.03928
G3 X133.637 Y135.941 I4.716 J2.514 E.14713
; LINE_WIDTH: 0.431598
G1 X133.714 Y136.047 E.00177
; LINE_WIDTH: 0.475138
G1 X133.792 Y136.153 E.00196
; LINE_WIDTH: 0.518678
G1 X133.869 Y136.259 E.00214
; LINE_WIDTH: 0.562218
G1 X133.946 Y136.365 E.00233
; LINE_WIDTH: 0.605248
G1 X133.985 Y136.409 E.00113
; LINE_WIDTH: 0.647768
G1 X134.024 Y136.453 E.00121
; LINE_WIDTH: 0.644251
G1 X134.049 Y136.598 E.00301
; LINE_WIDTH: 0.594696
G1 X134.074 Y136.743 E.00277
; LINE_WIDTH: 0.545141
G1 X134.099 Y136.889 E.00253
; LINE_WIDTH: 0.495586
G1 X134.123 Y137.034 E.0023
; LINE_WIDTH: 0.449891
G1 X134.144 Y137.219 E.00263
; LINE_WIDTH: 0.408058
G1 X134.165 Y137.405 E.00238
; LINE_WIDTH: 0.366225
G1 X134.186 Y137.591 E.00213
; LINE_WIDTH: 0.326893
G1 X134.204 Y137.932 E.00345
; LINE_WIDTH: 0.287098
G3 X134.209 Y139.047 I-7.707 J.587 E.00982
; LINE_WIDTH: 0.321688
G1 X134.187 Y139.336 E.00288
; LINE_WIDTH: 0.365208
G1 X134.165 Y139.625 E.00329
; LINE_WIDTH: 0.410796
G1 X134.141 Y139.796 E.00222
; LINE_WIDTH: 0.458451
G1 X134.118 Y139.968 E.00249
; LINE_WIDTH: 0.506106
G1 X134.094 Y140.139 E.00275
; LINE_WIDTH: 0.553761
G1 X134.07 Y140.31 E.00302
; LINE_WIDTH: 0.600343
G1 X134.047 Y140.429 E.0023
; LINE_WIDTH: 0.645853
G1 X134.024 Y140.547 E.00248
; LINE_WIDTH: 0.646715
G1 X133.963 Y140.627 E.00207
; LINE_WIDTH: 0.602928
G1 X133.902 Y140.708 E.00192
; LINE_WIDTH: 0.559141
G1 X133.842 Y140.788 E.00178
; LINE_WIDTH: 0.515355
G1 X133.781 Y140.868 E.00164
; LINE_WIDTH: 0.471568
G1 X133.72 Y140.948 E.00149
; LINE_WIDTH: 0.410835
G1 X133.659 Y141.029 E.00129
G3 X127.745 Y143.702 I-4.719 J-2.563 E.08941
M204 S10000
G1 X125.977 Y143.001 F30000
; LINE_WIDTH: 0.483333
G1 F7200
M204 S4000
G1 X125.753 Y142.808 E.00449
; LINE_WIDTH: 0.440503
G1 X125.53 Y142.615 E.00408
; LINE_WIDTH: 0.384041
G3 X124.618 Y141.598 I5.586 J-5.925 E.01634
; LINE_WIDTH: 0.383103
G1 X124.426 Y141.316 E.00407
; LINE_WIDTH: 0.410933
G1 X124.234 Y141.034 E.00438
; LINE_WIDTH: 0.449433
G1 X124.088 Y140.775 E.00418
; LINE_WIDTH: 0.498603
G1 X123.943 Y140.517 E.00465
; LINE_WIDTH: 0.528828
G1 X123.926 Y140.485 E.0006
M204 S10000
G1 X123.615 Y138.963 F30000
; LINE_WIDTH: 0.399296
G1 F7200
M204 S4000
G1 X123.409 Y139.425 E.0063
G1 X123.31 Y139.537 E.00185
G1 X123.483 Y139.871 E.00469
; LINE_WIDTH: 0.413983
G1 X123.645 Y140.099 E.00362
; LINE_WIDTH: 0.461213
G1 X123.807 Y140.326 E.00405
; LINE_WIDTH: 0.509648
G1 X123.899 Y140.432 E.00224
; LINE_WIDTH: 0.510451
G1 X123.853 Y140.204 E.00373
; LINE_WIDTH: 0.462418
G1 X123.808 Y139.977 E.00337
; LINE_WIDTH: 0.406885
G3 X123.624 Y139.022 I55.667 J-11.202 E.01235
M204 S10000
G1 X125.977 Y143.001 F30000
; LINE_WIDTH: 0.485413
G1 F7200
M204 S4000
G1 X126.128 Y143.163 E.00338
; LINE_WIDTH: 0.446743
G1 X126.28 Y143.324 E.0031
; LINE_WIDTH: 0.393933
G1 X126.432 Y143.486 E.00272
G1 X126.88 Y143.843 E.00704
G3 X127.687 Y143.687 I.594 J.911 E.01034
G3 X126.578 Y143.28 I1.834 J-6.695 E.01452
; LINE_WIDTH: 0.410141
G1 X126.325 Y143.162 E.00358
; LINE_WIDTH: 0.452946
G1 X126.072 Y143.043 E.00397
; LINE_WIDTH: 0.489548
G1 X126.032 Y143.026 E.00068
M204 S10000
G1 X128.834 Y146.065 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X130.431 Y146.729 I6.48 J-13.328 E.02442
G3 X132.644 Y144.921 I3.072 J1.503 E.04159
G3 X133.573 Y144.927 I.459 J.797 E.01374
G1 X134.037 Y145.95 E.01585
G2 X135.002 Y147.262 I3.706 J-1.716 E.02312
G1 X135.002 Y144.018 E.04576
G1 X134.502 Y144.231 E.00767
G3 X133.573 Y144.225 I-.459 J-.797 E.01374
G1 X133.228 Y143.465 E.01177
G3 X131.786 Y144.414 I-4.455 J-5.199 E.02441
; CHANGE_LAYER
; Z_HEIGHT: 2.84
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X132.351 Y144.112 E-.12157
G1 X133.228 Y143.465 E-.2071
G1 X133.34 Y143.711 E-.05133
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 34/105
; update layer progress
M73 L34
M991 S0 P33 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z3.36 I1.04 J-1.5 P1  F30000
G1 X124.877 Y137.842 Z3.36
G1 Z2.84
G1 E.4 F1800
; FEATURE: Inner wall
G1 F7200
M204 S4000
G3 X128.422 Y134.405 I4.073 J.654 E.07467
G1 X128.492 Y134.4 E.00099
G1 X128.95 Y134.371 E.00647
G3 X124.868 Y137.901 I0 J4.125 E.28265
M204 S250
G1 X125.289 Y137.908 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.476 Y134.82 I3.661 J.59 E.06246
G1 X128.519 Y134.817 E.00057
G1 X128.95 Y134.79 E.00567
G3 X125.28 Y137.967 I0 J3.708 E.23643
; WIPE_START
M204 S4000
G1 X125.393 Y137.444 E-.10169
G1 X125.557 Y136.998 E-.09034
G1 X125.777 Y136.577 E-.09032
G1 X126.049 Y136.187 E-.09034
G1 X126.075 Y136.158 E-.00731
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.449 Y124.727 Z3.44 F30000
G1 X124.825 Y113.346 Z3.44
G1 Z2.84
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.876 Y112.841 E.00716
G3 X128.422 Y109.405 I4.074 J.656 E.07468
G1 X128.492 Y109.4 E.00099
G1 X128.95 Y109.371 E.00647
G3 X124.825 Y113.406 I0 J4.127 E.27565
M204 S250
G1 X125.244 Y113.381 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.476 Y109.82 I3.706 J.117 E.0687
G1 X128.519 Y109.817 E.00057
G1 X128.95 Y109.79 E.00567
G3 X125.242 Y113.441 I0 J3.708 E.23019
; WIPE_START
M204 S4000
G1 X125.287 Y112.908 E-.10168
G1 X125.393 Y112.444 E-.09034
G1 X125.557 Y111.998 E-.09034
G1 X125.777 Y111.577 E-.09032
G1 X125.799 Y111.545 E-.00731
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z3.44 F30000
G1 Z2.84
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.675 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.545 J-5.175 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.803 Y103.755 E.00059
G2 X135.397 Y108.668 I5.198 J-.255 E.09603
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X134.954 Y109.652 Z3.44 F30000
G1 Z2.84
G1 E.4 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G1 X134.954 Y109.448 E.00268
G1 X134.142 Y109.254 E.01097
G3 X131.293 Y107.284 I1.891 J-5.777 E.04611
G1 X131.1 Y107.556 E.00439
G1 X130.865 Y107.653 E.00334
G2 X126.416 Y107.905 I-1.886 J6.113 E.05976
G2 X123.461 Y116.248 I2.546 J5.597 E.12973
G1 X123.844 Y116.913 E.01007
G2 X134.323 Y116.472 I5.105 J-3.429 E.16494
G1 X134.511 Y116.348 E.00295
G1 X134.626 Y116.334 E.00152
G1 X134.954 Y116.389 E.00437
G1 X134.954 Y109.712 E.08766
M204 S10000
G1 X134.552 Y109.781 F30000
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G3 X131.291 Y107.9 I1.595 J-6.534 E.05009
G1 X131.033 Y108.029 E.00379
G1 X130.766 Y108.049 E.00351
G2 X123.827 Y116.079 I-1.802 J5.457 E.17761
G2 X133.978 Y116.264 I5.124 J-2.583 E.16361
G1 X134.25 Y116.024 E.00475
G1 X134.552 Y115.954 E.00407
G1 X134.552 Y114.676 E.01679
; LINE_WIDTH: 0.439616
G1 X134.532 Y114.576 E.0014
; LINE_WIDTH: 0.478851
G1 X134.512 Y114.476 E.00153
; LINE_WIDTH: 0.518086
G1 X134.493 Y114.377 E.00166
; LINE_WIDTH: 0.560448
G1 X134.473 Y114.277 E.0018
G2 X134.474 Y112.714 I-20.242 J-.8 E.02768
; LINE_WIDTH: 0.554862
G1 X134.494 Y112.544 E.003
; LINE_WIDTH: 0.516329
G1 X134.513 Y112.374 E.00279
; LINE_WIDTH: 0.477797
G1 X134.532 Y112.204 E.00257
; LINE_WIDTH: 0.421393
G1 X134.552 Y112.034 E.00226
G1 X134.552 Y109.841 E.02889
M204 S10000
G1 X129.519 Y108.989 F30000
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G3 X133.437 Y112.762 I-.607 J4.551 E.07644
G1 X133.495 Y113.343 E.00767
G3 X130.395 Y117.811 I-4.588 J.126 E.07642
G3 X124.717 Y115.149 I-1.436 J-4.323 E.09082
G1 X124.52 Y114.524 E.0086
G3 X128.431 Y108.987 I4.447 J-1.009 E.10035
G3 X129.459 Y108.985 I.522 J3.999 E.01354
M204 S10000
G1 X129.545 Y108.587 F30000
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G3 X132.669 Y110.253 I-.588 J4.865 E.04757
G1 X133.075 Y110.776 E.00869
G1 X133.46 Y111.461 E.01032
G1 X133.684 Y112.055 E.00833
; LINE_WIDTH: 0.440507
G1 X133.74 Y112.205 E.00221
; LINE_WIDTH: 0.481524
G1 X133.797 Y112.354 E.00242
; LINE_WIDTH: 0.522542
G1 X133.853 Y112.504 E.00264
; LINE_WIDTH: 0.560918
G1 X133.91 Y112.654 E.00284
G3 X133.917 Y114.232 I-8.337 J.827 E.02802
; LINE_WIDTH: 0.557321
G1 X133.84 Y114.468 E.00436
; LINE_WIDTH: 0.518086
G1 X133.763 Y114.703 E.00404
; LINE_WIDTH: 0.478851
G1 X133.685 Y114.938 E.00372
; LINE_WIDTH: 0.420215
G3 X127.898 Y118.332 I-4.745 J-1.458 E.09679
G3 X128.413 Y108.583 I1.059 J-4.832 E.18299
G3 X129.485 Y108.583 I.537 J4.388 E.01412
M204 S10000
G1 X134.149 Y110.09 F30000
; LINE_WIDTH: 0.425694
G1 F7200
M204 S4000
G3 X132.836 Y109.581 I2.233 J-7.715 E.01878
; LINE_WIDTH: 0.461013
G1 X132.689 Y109.527 E.00227
; LINE_WIDTH: 0.500183
G1 X132.541 Y109.473 E.00247
; LINE_WIDTH: 0.494826
G1 X132.757 Y109.73 E.00521
; LINE_WIDTH: 0.421659
G3 X133.405 Y110.546 I-10.636 J9.127 E.01374
G1 X133.817 Y111.275 E.01104
G1 X134.062 Y111.916 E.00904
G1 X134.149 Y112.259 E.00467
G1 X134.149 Y110.15 E.02781
M204 S10000
G1 X133.786 Y110.344 F30000
; LINE_WIDTH: 0.385928
G1 F7200
M204 S4000
G1 X133.717 Y110.384 E.00096
G1 X133.774 Y110.417 E.00079
M204 S10000
G1 X134.16 Y114.676 F30000
; LINE_WIDTH: 0.420301
G1 F7200
M204 S4000
M73 P62 R10
G1 X134.137 Y114.834 E.0021
; LINE_WIDTH: 0.465246
G1 X134.115 Y114.993 E.00234
; LINE_WIDTH: 0.510191
G1 X134.092 Y115.151 E.00257
; LINE_WIDTH: 0.555136
G1 X134.07 Y115.31 E.00281
; LINE_WIDTH: 0.600358
G1 X134.047 Y115.429 E.0023
; LINE_WIDTH: 0.645858
G1 X134.024 Y115.547 E.00247
; LINE_WIDTH: 0.646715
G1 X133.963 Y115.627 E.00207
; LINE_WIDTH: 0.602928
G1 X133.902 Y115.708 E.00192
; LINE_WIDTH: 0.559141
G1 X133.842 Y115.788 E.00178
; LINE_WIDTH: 0.515355
G1 X133.781 Y115.868 E.00164
; LINE_WIDTH: 0.471568
G1 X133.72 Y115.948 E.00149
; LINE_WIDTH: 0.409479
G1 X133.659 Y116.029 E.00129
G3 X130.587 Y108.417 I-4.704 J-2.527 E.30934
; LINE_WIDTH: 0.433522
G1 X130.706 Y108.438 E.00164
; LINE_WIDTH: 0.47995
G1 X130.826 Y108.459 E.00183
; LINE_WIDTH: 0.526378
G1 X130.945 Y108.479 E.00201
; LINE_WIDTH: 0.572806
G1 X131.064 Y108.5 E.00219
; LINE_WIDTH: 0.619234
G1 X131.184 Y108.521 E.00238
; LINE_WIDTH: 0.618211
G1 X131.34 Y108.626 E.0037
; LINE_WIDTH: 0.569738
G1 X131.497 Y108.732 E.0034
; LINE_WIDTH: 0.521265
G1 X131.653 Y108.837 E.0031
; LINE_WIDTH: 0.482692
G3 X132.493 Y109.438 I-14.868 J21.661 E.01567
M204 S10000
G1 X130.388 Y105.599 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G3 X130.092 Y104.498 I5.667 J-2.114 E.01611
G1 X129.504 Y104.498 E.0083
G1 X129.477 Y104.637 E.002
G3 X127.564 Y106.959 I-3.328 J-.793 E.04395
G2 X125.557 Y107.883 I9.876 J24.109 E.03118
G2 X122.874 Y111.028 I3.377 J5.597 E.05934
G1 X122.718 Y110.675 E.00545
G3 X124.721 Y107.888 I3.473 J.383 E.0506
G1 X125.646 Y107.424 E.01461
G1 X125.852 Y106.959 E.00716
G2 X124.384 Y104.498 I-3.543 J.444 E.0416
G1 X122.074 Y104.498 E.0326
G1 X122.047 Y104.637 E.002
G3 X120.998 Y106.397 I-3.42 J-.846 E.02933
G1 X120.998 Y110.667 E.06023
G1 X121.931 Y111.139 E.01475
G1 X122.136 Y111.603 E.00716
G3 X120.998 Y113.828 I-3.65 J-.465 E.03597
G1 X120.998 Y118.097 E.06023
G1 X121.931 Y118.57 E.01475
G1 X122.136 Y119.034 E.00716
G3 X120.998 Y121.258 I-3.65 J-.465 E.03597
G1 X120.998 Y125.528 E.06023
G1 X121.931 Y126 E.01475
G1 X122.136 Y126.464 E.00716
G3 X120.998 Y128.689 I-3.65 J-.465 E.03597
G1 X120.998 Y132.958 E.06023
G1 X121.931 Y133.431 E.01475
G1 X122.136 Y133.895 E.00716
G3 X121.212 Y135.908 I-3.679 J-.47 E.03173
G2 X121.615 Y137.59 I14.703 J-2.63 E.02442
; WIPE_START
G1 X121.212 Y135.908 E-.32867
G1 X121.374 Y135.691 E-.05133
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X130.097 Y143.106 Z3.44 F30000
G1 X131.692 Y144.462 Z3.44
G1 Z2.84
G1 E.4 F1800
G1 F9000
M204 S4000
G2 X133.147 Y143.534 I-2.568 J-5.63 E.02443
G3 X133.282 Y144.112 I-1.438 J.641 E.00842
G1 X133.077 Y144.576 E.00716
G1 X132.151 Y145.041 E.01461
G2 X130.478 Y146.746 I1.216 J2.866 E.03459
G2 X135.002 Y147.494 I4.812 J-15.054 E.06492
G1 X135.002 Y147.269 E.00317
G3 X133.864 Y145.041 I2.526 J-2.696 E.03601
G1 X134.069 Y144.576 E.00716
G2 X135.002 Y144.107 I-2.447 J-6.032 E.01475
G1 X135.002 Y142.376 E.02443
M204 S10000
G1 X134.954 Y135.603 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G1 X134.631 Y135.665 E.00433
G1 X134.394 Y135.598 E.00323
G2 X133.302 Y134.172 I-7.381 J4.521 E.02362
G1 X132.716 Y133.648 E.01033
G2 X125.36 Y133.521 I-3.763 J4.872 E.10352
G1 X124.762 Y134.007 E.01012
G2 X122.814 Y138.832 I4.258 J4.524 E.07049
G1 X122.708 Y139.042 E.00309
G3 X122.275 Y139.213 I-.688 J-1.11 E.00613
G2 X126.979 Y144.9 I12.63 J-5.656 E.0981
G1 X127.151 Y144.6 E.00455
G1 X127.385 Y144.46 E.00358
G1 X128.237 Y144.601 E.01134
G2 X134.323 Y141.472 I.689 J-6.143 E.09522
G1 X134.511 Y141.348 E.00295
G1 X134.626 Y141.334 E.00152
G1 X134.954 Y141.389 E.00437
G1 X134.954 Y135.663 E.07517
M204 S10000
G1 X134.552 Y136.043 F30000
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G1 X134.244 Y135.974 E.00414
G1 X134.016 Y135.792 E.00382
G2 X125.586 Y133.855 I-5.066 J2.733 E.12851
G1 X125.022 Y134.314 E.00955
G2 X123.217 Y138.832 I3.98 J4.21 E.06593
G1 X123.199 Y138.979 E.00193
G1 X123.031 Y139.283 E.00457
G1 X122.82 Y139.43 E.00337
G2 X126.883 Y144.328 I11.773 J-5.632 E.08441
G1 X127.097 Y144.14 E.00373
G1 X127.366 Y144.055 E.0037
G2 X128.523 Y144.218 I4.245 J-26 E.01534
G2 X133.978 Y141.264 I.419 J-5.74 E.08603
G1 X134.25 Y141.024 E.00475
G1 X134.552 Y140.954 E.00407
G1 X134.552 Y136.103 E.0637
; WIPE_START
G1 X134.552 Y138.103 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.546 Y141.508 Z3.44 F30000
G1 Z2.84
G1 E.4 F1800
G1 F7200
M204 S4000
G3 X128.431 Y133.987 I3.416 J-3.004 E.1299
G3 X133.466 Y138.998 I.52 J4.513 E.10708
G3 X127.059 Y142.631 I-4.522 J-.509 E.11268
G1 X126.481 Y142.318 E.00863
G3 X125.589 Y141.55 I2.22 J-3.482 E.0155
M204 S10000
G1 X125.261 Y141.793 F30000
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G3 X124.358 Y140.333 I4.047 J-3.514 E.02264
G1 X124.134 Y139.639 E.00958
G3 X133.529 Y136.635 I4.817 J-1.129 E.1938
G3 X133.896 Y138.304 I-4.944 J1.96 E.02254
G3 X133.608 Y140.173 I-5.538 J.104 E.02495
G3 X125.304 Y141.835 I-4.656 J-1.688 E.13337
M204 S10000
G1 X125.977 Y143.001 F30000
; LINE_WIDTH: 0.483343
G1 F7200
M204 S4000
G1 X125.753 Y142.808 E.00449
; LINE_WIDTH: 0.440533
G1 X125.53 Y142.615 E.00408
; LINE_WIDTH: 0.383581
G3 X124.618 Y141.598 I5.541 J-5.885 E.01633
; LINE_WIDTH: 0.383118
G1 X124.426 Y141.316 E.00407
; LINE_WIDTH: 0.410938
G1 X124.234 Y141.034 E.00438
; LINE_WIDTH: 0.449433
G1 X124.088 Y140.775 E.00418
; LINE_WIDTH: 0.498603
G1 X123.943 Y140.517 E.00465
; LINE_WIDTH: 0.528838
G1 X123.926 Y140.485 E.0006
M204 S10000
G1 X123.615 Y138.963 F30000
; LINE_WIDTH: 0.409773
G1 F7200
M204 S4000
G3 X124.234 Y135.994 I5.71 J-.359 E.03927
G3 X133.637 Y135.941 I4.716 J2.511 E.14712
; LINE_WIDTH: 0.431598
G1 X133.714 Y136.047 E.00177
; LINE_WIDTH: 0.475138
G1 X133.792 Y136.153 E.00196
; LINE_WIDTH: 0.518678
G1 X133.869 Y136.259 E.00214
; LINE_WIDTH: 0.562218
G1 X133.946 Y136.365 E.00233
; LINE_WIDTH: 0.605248
G1 X133.985 Y136.409 E.00113
; LINE_WIDTH: 0.647768
G1 X134.024 Y136.453 E.00121
; LINE_WIDTH: 0.644248
G1 X134.049 Y136.598 E.00301
; LINE_WIDTH: 0.594688
G1 X134.074 Y136.743 E.00277
; LINE_WIDTH: 0.545128
G1 X134.099 Y136.889 E.00254
; LINE_WIDTH: 0.495568
G1 X134.123 Y137.034 E.0023
; LINE_WIDTH: 0.449875
G1 X134.144 Y137.219 E.00263
; LINE_WIDTH: 0.408048
G1 X134.165 Y137.405 E.00238
; LINE_WIDTH: 0.366221
G1 X134.186 Y137.591 E.00213
; LINE_WIDTH: 0.326898
G1 X134.204 Y137.932 E.00345
; LINE_WIDTH: 0.286421
G3 X134.21 Y139.033 I-7.719 J.588 E.00967
; LINE_WIDTH: 0.320158
G1 X134.187 Y139.329 E.00293
; LINE_WIDTH: 0.364698
G1 X134.165 Y139.625 E.00336
; LINE_WIDTH: 0.410798
G1 X134.141 Y139.796 E.00222
; LINE_WIDTH: 0.458458
G1 X134.118 Y139.968 E.00249
; LINE_WIDTH: 0.506118
G1 X134.094 Y140.139 E.00275
; LINE_WIDTH: 0.553778
G1 X134.07 Y140.31 E.00302
; LINE_WIDTH: 0.600358
G1 X134.047 Y140.429 E.0023
; LINE_WIDTH: 0.645858
G1 X134.024 Y140.547 E.00247
; LINE_WIDTH: 0.646713
G1 X133.963 Y140.627 E.00207
; LINE_WIDTH: 0.602923
G1 X133.902 Y140.708 E.00192
; LINE_WIDTH: 0.559133
G1 X133.842 Y140.788 E.00178
; LINE_WIDTH: 0.515343
G1 X133.781 Y140.868 E.00164
; LINE_WIDTH: 0.471553
G1 X133.72 Y140.948 E.00149
; LINE_WIDTH: 0.410289
G1 X133.659 Y141.029 E.00129
G3 X127.745 Y143.702 I-4.716 J-2.554 E.08931
M204 S10000
G1 X125.977 Y143.001 F30000
; LINE_WIDTH: 0.485416
G1 F7200
M204 S4000
G1 X126.128 Y143.163 E.00338
; LINE_WIDTH: 0.446753
G1 X126.28 Y143.324 E.0031
; LINE_WIDTH: 0.393953
G1 X126.432 Y143.486 E.00272
G1 X126.88 Y143.843 E.00704
G3 X127.687 Y143.687 I.594 J.911 E.01034
G3 X126.578 Y143.28 I1.832 J-6.691 E.01452
; LINE_WIDTH: 0.410156
G1 X126.325 Y143.162 E.00358
; LINE_WIDTH: 0.452951
G1 X126.072 Y143.043 E.00397
; LINE_WIDTH: 0.489548
G1 X126.032 Y143.026 E.00068
M204 S10000
G1 X123.615 Y138.963 F30000
; LINE_WIDTH: 0.399296
G1 F7200
M204 S4000
G1 X123.409 Y139.425 E.0063
G1 X123.31 Y139.537 E.00185
G1 X123.483 Y139.871 E.00469
; LINE_WIDTH: 0.413988
G1 X123.645 Y140.099 E.00362
; LINE_WIDTH: 0.461228
G1 X123.807 Y140.326 E.00405
; LINE_WIDTH: 0.509668
G1 X123.899 Y140.432 E.00224
; LINE_WIDTH: 0.510468
G1 X123.853 Y140.204 E.00373
; LINE_WIDTH: 0.462428
G1 X123.808 Y139.977 E.00337
; LINE_WIDTH: 0.406887
G3 X123.624 Y139.022 I55.637 J-11.196 E.01235
M204 S10000
G1 X124.237 Y118.054 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G3 X123.208 Y116.668 I4.919 J-4.726 E.02441
G2 X122.718 Y118.105 I6.194 J2.915 E.02147
G1 X122.923 Y118.57 E.00716
G1 X123.849 Y119.034 E.01461
G3 X125.852 Y121.82 I-1.471 J3.17 E.0506
G1 X125.646 Y122.285 E.00716
G1 X124.721 Y122.749 E.01461
G2 X122.718 Y125.536 I1.471 J3.17 E.0506
G1 X122.923 Y126 E.00716
G1 X123.849 Y126.464 E.01461
G3 X125.852 Y129.251 I-1.47 J3.17 E.0506
G1 X125.646 Y129.715 E.00716
G1 X124.721 Y130.18 E.01461
G2 X122.718 Y132.966 I1.471 J3.17 E.0506
G1 X122.923 Y133.431 E.00716
G3 X124.126 Y134.063 I-3.325 J7.782 E.01919
G3 X127.316 Y132.152 I4.727 J4.273 E.05324
G3 X126.433 Y130.18 I2.824 J-2.448 E.03093
G1 X126.639 Y129.715 E.00716
G1 X127.564 Y129.251 E.01461
G2 X129.567 Y126.464 I-1.471 J-3.17 E.0506
G1 X129.361 Y126 E.00716
G1 X128.436 Y125.536 E.01461
G3 X126.433 Y122.749 I1.471 J-3.17 E.0506
G1 X126.639 Y122.285 E.00716
G1 X127.564 Y121.82 E.01461
G2 X129.258 Y120.047 I-1.201 J-2.843 E.03558
G2 X131.85 Y119.38 I-.32 J-6.622 E.03802
G3 X133.282 Y121.82 I-2.124 J2.887 E.04103
G1 X133.077 Y122.285 E.00716
G1 X132.151 Y122.749 E.01461
G2 X130.148 Y125.536 I1.471 J3.17 E.0506
G1 X130.354 Y126 E.00716
G1 X131.279 Y126.464 E.01461
G3 X133.282 Y129.251 I-1.471 J3.17 E.0506
G1 X133.077 Y129.715 E.00716
G1 X132.151 Y130.18 E.01461
G2 X130.399 Y132.101 I1.22 J2.873 E.03784
G3 X134.637 Y135.239 I-1.423 J6.352 E.0766
G1 X135.002 Y135.169 E.00525
G1 X135.002 Y132.404 E.03901
G3 X133.864 Y130.18 I2.512 J-2.689 E.03597
G1 X134.069 Y129.715 E.00716
G2 X135.002 Y129.246 I-2.447 J-6.032 E.01475
G1 X135.002 Y124.973 E.06028
G3 X133.864 Y122.749 I2.512 J-2.689 E.03597
G1 X134.069 Y122.285 E.00716
G2 X135.002 Y121.816 I-2.447 J-6.032 E.01475
G1 X135.002 Y117.543 E.06028
G3 X134.503 Y116.983 I1.062 J-1.448 E.01066
G3 X133.455 Y118.273 I-6.099 J-3.887 E.0235
G1 X133.406 Y118.314 E.00091
; CHANGE_LAYER
; Z_HEIGHT: 2.92
; LAYER_HEIGHT: 0.0800002
; WIPE_START
G1 F9000
G1 X133.455 Y118.273 E-.01224
G1 X133.96 Y117.74 E-.13952
G1 X134.503 Y116.983 E-.177
G1 X134.683 Y117.184 E-.05125
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 35/105
; update layer progress
M73 L35
M991 S0 P34 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z3.44 I-1.649 J-.782 P1  F30000
G1 X124.883 Y137.842 Z3.44
G1 Z2.92
G1 E.4 F1800
; FEATURE: Inner wall
G1 F7200
M204 S4000
G3 X128.442 Y134.404 I4.072 J.654 E.07488
G3 X129.478 Y134.405 I.514 J4.019 E.01467
G3 X124.874 Y137.902 I-.523 J4.091 E.27523
M204 S250
G1 X125.295 Y137.909 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.494 Y134.819 I3.659 J.587 E.06264
G3 X129.425 Y134.82 I.461 J3.608 E.01225
G3 X125.286 Y137.968 I-.47 J3.676 E.2301
; WIPE_START
M204 S4000
G1 X125.393 Y137.444 E-.10173
G1 X125.566 Y136.982 E-.09372
G1 X125.777 Y136.577 E-.08682
G1 X126.049 Y136.187 E-.09035
G1 X126.076 Y136.158 E-.00737
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.449 Y124.726 Z3.52 F30000
G1 X124.825 Y113.348 Z3.52
G1 Z2.92
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X124.883 Y112.842 E.00718
G3 X128.442 Y109.404 I4.072 J.654 E.07488
G3 X129.478 Y109.405 I.514 J4.019 E.01467
G3 X124.832 Y113.407 I-.523 J4.091 E.26807
M204 S250
G1 X125.25 Y113.381 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.494 Y109.819 I3.705 J.115 E.06887
G3 X129.425 Y109.82 I.461 J3.608 E.01225
G3 X125.249 Y113.441 I-.47 J3.676 E.22387
; WIPE_START
M204 S4000
G1 X125.287 Y112.908 E-.10162
G1 X125.393 Y112.444 E-.09044
G1 X125.566 Y111.982 E-.09372
G1 X125.777 Y111.577 E-.08682
G1 X125.8 Y111.545 E-.00739
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z3.52 F30000
G1 Z2.92
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.347 J-14.393 E.3238
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.675 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.545 J-5.175 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.505 E.03477
G3 X120.21 Y133.496 I1.855 J-14.675 E.28068
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.803 Y103.762 E.00068
G2 X135.397 Y108.668 I5.197 J-.262 E.09594
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X134.954 Y109.652 Z3.52 F30000
G1 Z2.92
G1 E.4 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G1 X134.954 Y109.448 E.00268
G1 X134.142 Y109.254 E.01097
G3 X131.293 Y107.284 I1.925 J-5.827 E.0461
G1 X131.1 Y107.556 E.00439
G1 X130.865 Y107.653 E.00334
G2 X127.036 Y107.664 I-1.897 J6.196 E.05104
G2 X123.097 Y111.658 I1.959 J5.872 E.07645
G1 X122.907 Y112.412 E.01021
G2 X126.202 Y118.988 I6.053 J1.081 E.10352
G1 X126.91 Y119.292 E.01012
G2 X134.323 Y116.472 I2.034 J-5.806 E.11318
G1 X134.511 Y116.348 E.00295
G1 X134.626 Y116.334 E.00152
G1 X134.954 Y116.389 E.00437
G1 X134.954 Y109.712 E.08766
M204 S10000
G1 X134.552 Y109.781 F30000
G1 F7200
M204 S4000
G3 X131.291 Y107.9 I1.591 J-6.527 E.0501
G1 X131.033 Y108.029 E.00379
G1 X130.766 Y108.049 E.0035
G2 X123.22 Y113.163 I-1.793 J5.479 E.13803
G2 X133.978 Y116.264 I5.732 J.326 E.20308
G1 X134.25 Y116.024 E.00475
G1 X134.552 Y115.954 E.00407
G1 X134.552 Y114.676 E.01679
; LINE_WIDTH: 0.439617
G1 X134.532 Y114.576 E.0014
; LINE_WIDTH: 0.478854
G1 X134.512 Y114.476 E.00153
; LINE_WIDTH: 0.518092
G1 X134.493 Y114.377 E.00166
; LINE_WIDTH: 0.560365
G1 X134.473 Y114.277 E.0018
G2 X134.474 Y112.714 I-20.055 J-.8 E.02768
; LINE_WIDTH: 0.554862
G1 X134.494 Y112.544 E.003
; LINE_WIDTH: 0.516329
G1 X134.513 Y112.374 E.00279
; LINE_WIDTH: 0.477797
G1 X134.532 Y112.204 E.00257
; LINE_WIDTH: 0.421393
G1 X134.552 Y112.034 E.00226
G1 X134.552 Y109.841 E.02889
M204 S10000
G1 X129.519 Y108.989 F30000
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G3 X129.891 Y117.945 I-.574 J4.51 E.16747
G3 X124.717 Y115.149 I-.927 J-4.47 E.08391
G1 X124.52 Y114.524 E.0086
G3 X129.459 Y108.985 I4.442 J-1.011 E.11388
M204 S10000
G1 X129.545 Y108.587 F30000
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G3 X133.075 Y110.776 I-.636 J4.967 E.05624
G1 X133.46 Y111.461 E.01032
G1 X133.684 Y112.055 E.00833
; LINE_WIDTH: 0.440507
G1 X133.74 Y112.205 E.00221
; LINE_WIDTH: 0.481524
G1 X133.797 Y112.354 E.00242
; LINE_WIDTH: 0.522542
G1 X133.853 Y112.504 E.00264
; LINE_WIDTH: 0.560254
G1 X133.91 Y112.654 E.00283
G3 X133.917 Y114.232 I-7.754 J.825 E.028
; LINE_WIDTH: 0.557329
G1 X133.84 Y114.468 E.00437
; LINE_WIDTH: 0.518092
G1 X133.762 Y114.704 E.00405
; LINE_WIDTH: 0.478854
G1 X133.685 Y114.939 E.00373
; LINE_WIDTH: 0.420216
G3 X125.177 Y110.305 I-4.73 J-1.444 E.23041
G3 X129.485 Y108.583 I3.809 J3.279 E.06335
M204 S10000
G1 X134.149 Y110.09 F30000
; LINE_WIDTH: 0.426
G1 F7200
M204 S4000
G3 X132.826 Y109.578 I2.279 J-7.854 E.01893
; LINE_WIDTH: 0.462996
G1 X132.684 Y109.526 E.0022
; LINE_WIDTH: 0.500831
G1 X132.541 Y109.473 E.00239
; LINE_WIDTH: 0.494811
G1 X132.758 Y109.729 E.00522
; LINE_WIDTH: 0.421661
G3 X133.405 Y110.546 I-8.111 J7.093 E.01374
G1 X133.817 Y111.275 E.01104
G1 X134.062 Y111.916 E.00904
G1 X134.149 Y112.259 E.00467
G1 X134.149 Y110.15 E.02781
M204 S10000
G1 X133.786 Y110.344 F30000
; LINE_WIDTH: 0.385928
G1 F7200
M204 S4000
G1 X133.717 Y110.384 E.00096
G1 X133.774 Y110.417 E.00079
M204 S10000
G1 X134.16 Y114.676 F30000
; LINE_WIDTH: 0.420371
G1 F7200
M204 S4000
G1 X134.137 Y114.835 E.00211
; LINE_WIDTH: 0.465456
G1 X134.115 Y114.994 E.00235
; LINE_WIDTH: 0.510541
G1 X134.092 Y115.153 E.00258
; LINE_WIDTH: 0.555626
G1 X134.07 Y115.312 E.00282
; LINE_WIDTH: 0.600823
G1 X134.047 Y115.43 E.00228
; LINE_WIDTH: 0.646133
G1 X134.024 Y115.547 E.00246
; LINE_WIDTH: 0.644154
G1 X133.962 Y115.626 E.00205
; LINE_WIDTH: 0.594886
G1 X133.9 Y115.704 E.00189
; LINE_WIDTH: 0.545618
G1 X133.838 Y115.783 E.00173
; LINE_WIDTH: 0.49635
G1 X133.775 Y115.861 E.00157
; LINE_WIDTH: 0.447082
G1 X133.713 Y115.94 E.0014
; LINE_WIDTH: 0.409606
G3 X125.274 Y117.374 I-4.762 J-2.478 E.12673
G3 X130.587 Y108.417 I3.684 J-3.869 E.18386
; LINE_WIDTH: 0.433522
G1 X130.706 Y108.438 E.00164
; LINE_WIDTH: 0.47995
G1 X130.826 Y108.459 E.00183
; LINE_WIDTH: 0.526378
G1 X130.945 Y108.479 E.00201
; LINE_WIDTH: 0.572806
G1 X131.064 Y108.5 E.00219
; LINE_WIDTH: 0.619234
G1 X131.184 Y108.521 E.00238
; LINE_WIDTH: 0.618211
G1 X131.34 Y108.626 E.0037
; LINE_WIDTH: 0.569738
G1 X131.497 Y108.732 E.0034
; LINE_WIDTH: 0.521265
G1 X131.653 Y108.837 E.0031
; LINE_WIDTH: 0.482687
G3 X132.493 Y109.438 I-14.876 J21.672 E.01567
M204 S10000
G1 X130.345 Y105.486 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G3 X130.092 Y104.498 I6.098 J-2.086 E.0144
G1 X129.383 Y104.498 E.01001
G1 X129.379 Y104.637 E.00197
G3 X126.844 Y107.285 I-3.25 J-.575 E.05482
G2 X122.977 Y110.804 I2.076 J6.165 E.07591
G1 X122.893 Y110.675 E.00218
G1 X122.906 Y110.21 E.00655
G3 X124.6 Y107.888 I3.16 J.527 E.04205
G1 X125.374 Y107.424 E.01273
G1 X125.677 Y106.959 E.00782
G1 X125.664 Y106.495 E.00655
G2 X124.442 Y104.498 I-3.039 J.487 E.03388
G1 X121.952 Y104.498 E.03512
G1 X121.948 Y104.637 E.00197
G3 X120.998 Y106.421 I-3.227 J-.574 E.02899
G1 X120.998 Y110.742 E.06097
G1 X121.659 Y111.139 E.01087
G1 X121.961 Y111.603 E.00782
G1 X121.948 Y112.068 E.00655
G3 X120.998 Y113.852 I-3.227 J-.574 E.02899
G1 X120.998 Y118.173 E.06097
G1 X121.659 Y118.57 E.01087
G1 X121.961 Y119.034 E.00782
G1 X121.948 Y119.498 E.00655
G3 X120.998 Y121.282 I-3.227 J-.574 E.02899
G1 X120.998 Y125.603 E.06097
G1 X121.659 Y126 E.01087
G1 X121.961 Y126.464 E.00782
G1 X121.948 Y126.929 E.00655
G3 X120.998 Y128.713 I-3.227 J-.574 E.02899
G1 X120.998 Y133.034 E.06096
G1 X121.659 Y133.431 E.01087
G1 X121.961 Y133.895 E.00782
G1 X121.948 Y134.359 E.00655
G3 X121.213 Y135.912 I-3.192 J-.561 E.02453
G2 X121.616 Y137.594 I14.747 J-2.646 E.02442
; WIPE_START
G1 X121.213 Y135.912 E-.32867
G1 X121.366 Y135.69 E-.05133
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X130.046 Y143.155 Z3.52 F30000
G1 X131.606 Y144.497 Z3.52
G1 Z2.92
G1 E.4 F1800
G1 F9000
M204 S4000
G2 X133.076 Y143.594 I-2.374 J-5.518 E.02443
G3 X133.107 Y144.112 I-.851 J.31 E.00742
G1 X132.805 Y144.576 E.00782
G1 X132.031 Y145.041 E.01273
G2 X130.525 Y146.763 I1.374 J2.721 E.03309
G2 X135.002 Y147.494 I4.776 J-15.18 E.06422
G1 X135.002 Y147.288 E.00291
G3 X134.052 Y145.505 I2.864 J-2.671 E.02882
G1 X134.039 Y145.041 E.00655
G1 X134.341 Y144.576 E.00782
G1 X135.002 Y144.18 E.01087
M73 P63 R10
G1 X135.002 Y142.448 E.02443
M204 S10000
G1 X134.954 Y135.603 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G1 X134.631 Y135.665 E.00433
G1 X134.394 Y135.598 E.00323
G2 X132.159 Y133.262 I-5.959 J3.465 E.04285
G2 X125.36 Y133.521 I-3.204 J5.27 E.09463
G1 X124.762 Y134.007 E.01012
G2 X123.097 Y136.658 I4.357 J4.586 E.04153
G1 X122.907 Y137.412 E.01021
G2 X122.814 Y138.832 I6.074 J1.11 E.01873
G1 X122.708 Y139.042 E.00309
G3 X122.275 Y139.213 I-.688 J-1.11 E.00613
G2 X126.979 Y144.9 I12.63 J-5.656 E.0981
G1 X127.151 Y144.6 E.00455
G1 X127.384 Y144.46 E.00356
G1 X128.237 Y144.601 E.01136
G2 X134.323 Y141.472 I.689 J-6.143 E.09522
G1 X134.511 Y141.348 E.00295
G1 X134.626 Y141.334 E.00152
G1 X134.954 Y141.389 E.00437
G1 X134.954 Y135.663 E.07517
M204 S10000
G1 X134.552 Y136.043 F30000
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G1 X134.244 Y135.974 E.00414
G1 X134.016 Y135.792 E.00382
G2 X126.565 Y133.279 I-5.079 J2.757 E.11355
G2 X123.217 Y138.832 I2.432 J5.252 E.09037
G1 X123.199 Y138.979 E.00193
G1 X123.031 Y139.283 E.00457
G1 X122.82 Y139.43 E.00337
G2 X126.883 Y144.328 I11.773 J-5.632 E.08441
G1 X127.098 Y144.14 E.00373
G1 X127.365 Y144.055 E.00368
G2 X128.523 Y144.218 I4.346 J-26.765 E.01535
G2 X133.978 Y141.264 I.419 J-5.74 E.08603
G1 X134.25 Y141.024 E.00475
G1 X134.552 Y140.954 E.00407
G1 X134.552 Y136.103 E.0637
; WIPE_START
G1 X134.552 Y138.103 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.58 Y141.55 Z3.52 F30000
G1 Z2.92
G1 E.4 F1800
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G3 X129.891 Y142.945 I3.367 J-3.047 E.31238
G3 X125.623 Y141.592 I-.934 J-4.461 E.06146
M204 S10000
G1 X125.298 Y141.838 F30000
; LINE_WIDTH: 0.419998
G1 F7200
M204 S4000
G3 X124.358 Y140.333 I4.073 J-3.59 E.0234
G1 X124.134 Y139.639 E.00958
G3 X133.529 Y136.635 I4.816 J-1.133 E.19387
G3 X125.341 Y141.88 I-4.581 J1.862 E.18014
M204 S10000
G1 X125.977 Y143.001 F30000
; LINE_WIDTH: 0.483313
G1 F7200
M204 S4000
G1 X125.753 Y142.808 E.00449
; LINE_WIDTH: 0.440483
G1 X125.529 Y142.615 E.00408
; LINE_WIDTH: 0.406283
G1 X125.282 Y142.361 E.00449
; LINE_WIDTH: 0.372814
G3 X124.618 Y141.598 I4.018 J-4.167 E.01173
; LINE_WIDTH: 0.383108
G1 X124.426 Y141.316 E.00408
; LINE_WIDTH: 0.410948
G1 X124.234 Y141.033 E.00439
; LINE_WIDTH: 0.449448
G1 X124.088 Y140.775 E.00418
; LINE_WIDTH: 0.498608
G1 X123.943 Y140.517 E.00465
; LINE_WIDTH: 0.528818
G1 X123.926 Y140.485 E.0006
M204 S10000
G1 X123.615 Y138.963 F30000
; LINE_WIDTH: 0.40961
G1 F7200
M204 S4000
G3 X124.234 Y135.994 I5.71 J-.359 E.03926
G3 X133.637 Y135.941 I4.716 J2.505 E.14711
; LINE_WIDTH: 0.431603
G1 X133.714 Y136.047 E.00177
; LINE_WIDTH: 0.475153
G1 X133.792 Y136.153 E.00196
; LINE_WIDTH: 0.518703
G1 X133.869 Y136.259 E.00214
; LINE_WIDTH: 0.562253
G1 X133.946 Y136.365 E.00233
; LINE_WIDTH: 0.605278
G1 X133.985 Y136.409 E.00113
; LINE_WIDTH: 0.647778
G1 X134.024 Y136.453 E.00121
; LINE_WIDTH: 0.644248
G1 X134.049 Y136.598 E.00301
; LINE_WIDTH: 0.594688
G1 X134.074 Y136.743 E.00277
; LINE_WIDTH: 0.545128
G1 X134.099 Y136.889 E.00254
; LINE_WIDTH: 0.495568
G1 X134.123 Y137.034 E.0023
; LINE_WIDTH: 0.449875
G1 X134.144 Y137.219 E.00263
; LINE_WIDTH: 0.408048
G1 X134.165 Y137.405 E.00238
; LINE_WIDTH: 0.366221
G1 X134.186 Y137.591 E.00213
; LINE_WIDTH: 0.326893
G1 X134.204 Y137.932 E.00345
; LINE_WIDTH: 0.283606
G3 X134.214 Y138.972 I-7.802 J.592 E.00904
; LINE_WIDTH: 0.313673
G1 X134.19 Y139.298 E.00316
; LINE_WIDTH: 0.362523
G1 X134.165 Y139.625 E.00369
; LINE_WIDTH: 0.410851
G1 X134.141 Y139.797 E.00222
; LINE_WIDTH: 0.458656
G1 X134.117 Y139.968 E.0025
; LINE_WIDTH: 0.506461
G1 X134.094 Y140.14 E.00277
; LINE_WIDTH: 0.554266
G1 X134.07 Y140.312 E.00304
; LINE_WIDTH: 0.600823
G1 X134.047 Y140.43 E.00228
; LINE_WIDTH: 0.646133
G1 X134.024 Y140.547 E.00246
; LINE_WIDTH: 0.644154
G1 X133.962 Y140.626 E.00205
; LINE_WIDTH: 0.594886
G1 X133.9 Y140.704 E.00189
; LINE_WIDTH: 0.545618
G1 X133.838 Y140.783 E.00173
; LINE_WIDTH: 0.49635
G1 X133.775 Y140.861 E.00157
; LINE_WIDTH: 0.447082
G1 X133.713 Y140.94 E.0014
; LINE_WIDTH: 0.410355
G3 X127.745 Y143.702 I-4.771 J-2.481 E.09068
M204 S10000
G1 X125.977 Y143.001 F30000
; LINE_WIDTH: 0.485483
G1 F7200
M204 S4000
G1 X126.123 Y143.158 E.00328
; LINE_WIDTH: 0.446993
G1 X126.27 Y143.315 E.00301
; LINE_WIDTH: 0.393909
G1 X126.417 Y143.472 E.00264
G1 X126.88 Y143.843 E.00729
G3 X127.321 Y143.67 I.519 J.676 E.00589
G1 X127.687 Y143.687 E.0045
G3 X126.671 Y143.323 I1.358 J-5.389 E.01328
; LINE_WIDTH: 0.410561
G1 X126.371 Y143.183 E.00424
; LINE_WIDTH: 0.453166
G1 X126.072 Y143.043 E.0047
; LINE_WIDTH: 0.489598
G1 X126.032 Y143.026 E.00068
M204 S10000
G1 X123.615 Y138.963 F30000
; LINE_WIDTH: 0.3993
G1 F7200
M204 S4000
G1 X123.409 Y139.425 E.0063
G1 X123.31 Y139.537 E.00185
G1 X123.483 Y139.871 E.00469
; LINE_WIDTH: 0.413986
G1 X123.645 Y140.099 E.00362
; LINE_WIDTH: 0.461221
G1 X123.807 Y140.326 E.00405
; LINE_WIDTH: 0.509643
G1 X123.899 Y140.432 E.00224
; LINE_WIDTH: 0.510435
G1 X123.853 Y140.204 E.00373
; LINE_WIDTH: 0.462408
G1 X123.808 Y139.977 E.00337
; LINE_WIDTH: 0.406891
G3 X123.624 Y139.022 I55.428 J-11.158 E.01235
M204 S10000
G1 X124.257 Y118.075 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G3 X123.223 Y116.693 I4.876 J-4.725 E.02441
G1 X122.906 Y117.641 E.0141
G1 X122.893 Y118.105 E.00655
G1 X123.195 Y118.57 E.00782
G1 X123.969 Y119.034 E.01273
G3 X125.664 Y121.356 I-1.466 J2.849 E.04205
G1 X125.677 Y121.82 E.00655
G1 X125.374 Y122.285 E.00782
G1 X124.6 Y122.749 E.01273
G2 X122.906 Y125.071 I1.466 J2.849 E.04205
G1 X122.893 Y125.536 E.00655
G1 X123.195 Y126 E.00782
G1 X123.969 Y126.464 E.01273
G3 X125.664 Y128.786 I-1.466 J2.849 E.04205
G1 X125.677 Y129.251 E.00655
G1 X125.374 Y129.715 E.00782
G1 X124.6 Y130.18 E.01273
G2 X122.906 Y132.502 I1.466 J2.849 E.04205
G1 X122.893 Y132.966 E.00655
G1 X123.195 Y133.431 E.00782
G3 X124.161 Y134.027 I-4.335 J8.097 E.01601
G3 X127.315 Y132.152 I4.688 J4.299 E.05251
G3 X126.621 Y130.644 I2.583 J-2.102 E.02367
G1 X126.608 Y130.18 E.00655
G1 X126.911 Y129.715 E.00782
G1 X127.684 Y129.251 E.01273
G2 X129.379 Y126.929 I-1.466 J-2.849 E.04205
G1 X129.392 Y126.464 E.00655
G1 X129.089 Y126 E.00782
G1 X128.316 Y125.536 E.01273
G3 X126.621 Y123.214 I1.466 J-2.849 E.04205
G1 X126.608 Y122.749 E.00655
G1 X126.911 Y122.285 E.00782
G1 X127.684 Y121.82 E.01273
G2 X129.197 Y120.05 I-1.348 J-2.683 E.03374
G2 X131.88 Y119.364 I-.26 J-6.611 E.03936
G3 X133.094 Y121.356 I-1.826 J2.479 E.03375
G1 X133.107 Y121.82 E.00655
G1 X132.805 Y122.285 E.00782
G1 X132.031 Y122.749 E.01273
G2 X130.336 Y125.071 I1.466 J2.849 E.04205
G1 X130.323 Y125.536 E.00655
G1 X130.626 Y126 E.00782
G1 X131.4 Y126.464 E.01273
G3 X133.094 Y128.786 I-1.466 J2.849 E.04205
G1 X133.107 Y129.251 E.00655
G1 X132.805 Y129.715 E.00782
G1 X132.031 Y130.18 E.01273
G2 X130.463 Y132.118 I1.364 J2.707 E.03625
G3 X134.637 Y135.239 I-1.473 J6.322 E.07565
G1 X135.002 Y135.169 E.00525
G1 X135.002 Y132.428 E.03867
G3 X134.052 Y130.644 I2.277 J-2.358 E.02899
G1 X134.039 Y130.18 E.00655
G1 X134.341 Y129.715 E.00782
G1 X135.002 Y129.319 E.01087
G1 X135.002 Y124.997 E.06097
G3 X134.052 Y123.214 I2.277 J-2.358 E.02899
G1 X134.039 Y122.749 E.00655
G1 X134.341 Y122.285 E.00782
G1 X135.002 Y121.888 E.01087
G1 X135.002 Y117.567 E.06097
G3 X134.512 Y116.968 I1.18 J-1.464 E.01099
G3 X133.455 Y118.273 I-6.075 J-3.843 E.02375
G1 X133.419 Y118.303 E.00066
; CHANGE_LAYER
; Z_HEIGHT: 3
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X133.455 Y118.273 E-.00888
G1 X133.96 Y117.74 E-.13952
G1 X134.512 Y116.968 E-.18034
G1 X134.683 Y117.177 E-.05126
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 36/105
; update layer progress
M73 L36
M991 S0 P35 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z3.52 I-1.582 J-.911 P1  F30000
G1 X122.913 Y137.606 Z3.52
G1 Z3
G1 E.4 F1800
; FEATURE: Inner wall
G1 F7200
M204 S4000
G1 X122.923 Y137.512 E.00134
G3 X128.29 Y132.428 I6.023 J.984 E.11203
G1 X128.942 Y132.393 E.00922
G3 X122.852 Y138.169 I.004 J6.103 E.41042
G1 X122.906 Y137.666 E.00714
; WIPE_START
G1 X122.923 Y137.512 E-.02943
G1 X123.065 Y136.866 E-.12563
G1 X123.274 Y136.247 E-.12417
G1 X123.496 Y135.765 E-.10077
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.292 Y137.909 Z3.6 F30000
G1 Z3
G1 E.4 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.482 Y134.82 I3.661 J.589 E.06251
G1 X128.95 Y134.79 E.00616
G3 X125.283 Y137.968 I.003 J3.708 E.23646
; WIPE_START
M204 S4000
G1 X125.393 Y137.444 E-.10169
G1 X125.56 Y136.993 E-.09145
G1 X125.777 Y136.577 E-.08917
G1 X126.049 Y136.187 E-.09033
G1 X126.075 Y136.158 E-.00737
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X124.475 Y124.822 Z3.6 F30000
G1 X122.852 Y113.32 Z3.6
G1 Z3
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X122.852 Y113.169 E.00212
G3 X128.29 Y107.428 I6.094 J.327 E.12137
G1 X128.942 Y107.393 E.00922
G3 X122.852 Y113.831 I.004 J6.103 E.40108
G1 X122.852 Y113.38 E.00636
; WIPE_START
G1 X122.852 Y113.169 E-.03999
G1 X122.923 Y112.512 E-.12565
G1 X123.065 Y111.866 E-.12563
G1 X123.214 Y111.424 E-.08874
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.247 Y113.381 Z3.6 F30000
G1 Z3
G1 E.4 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.482 Y109.82 I3.706 J.116 E.06875
G1 X128.95 Y109.79 E.00616
G3 X125.246 Y113.441 I.003 J3.708 E.23022
; WIPE_START
M204 S4000
G1 X125.287 Y112.908 E-.10168
G1 X125.393 Y112.444 E-.09037
G1 X125.56 Y111.993 E-.09145
G1 X125.777 Y111.577 E-.08917
G1 X125.799 Y111.545 E-.00734
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z3.6 F30000
G1 Z3
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.347 J-14.393 E.3238
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.084 I5.528 J-1.198 E.09828
M204 S250
G1 X135.456 Y108.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.525 J-5.157 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.855 J-14.675 E.28068
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.804 Y103.769 E.00077
G2 X135.396 Y108.67 I5.178 J-.25 E.09594
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.075
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X133.931 Y109.234 Z3.6 F30000
G1 Z3
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.309965
G1 F12600
M204 S4000
G1 X133.557 Y108.969 E.00438
; LINE_WIDTH: 0.287894
G1 X133.467 Y108.902 E.00099
; LINE_WIDTH: 0.247943
G1 X133.368 Y108.828 E.00093
; LINE_WIDTH: 0.20536
G1 X133.209 Y108.722 E.00117
; LINE_WIDTH: 0.160197
G1 X133.044 Y108.613 E.00092
; LINE_WIDTH: 0.10759
G1 X132.236 Y108.033 E.00293
; LINE_WIDTH: 0.14872
G1 X132.034 Y107.899 E.00104
; LINE_WIDTH: 0.194724
G1 X131.914 Y107.81 E.00086
; LINE_WIDTH: 0.239048
G1 X131.794 Y107.721 E.00108
; LINE_WIDTH: 0.302364
G2 X131.285 Y107.361 I-6.827 J9.112 E.0058
M204 S10000
G1 X130.307 Y105.386 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G3 X130.092 Y104.498 I7.677 J-2.323 E.01289
G1 X129.276 Y104.498 E.01152
G1 X129.289 Y104.637 E.00198
G3 X128.391 Y106.495 I-3.115 J-.36 E.02966
G1 X127.377 Y107.223 E.01761
G2 X123.095 Y110.75 I1.582 J6.282 E.08087
G1 X123.04 Y110.675 E.00132
G1 X122.996 Y110.21 E.00658
G3 X123.894 Y108.353 I3.115 J.36 E.02966
G1 X125.187 Y107.424 E.02246
G1 X125.53 Y106.959 E.00814
G1 X125.573 Y106.495 E.00658
G2 X124.675 Y104.637 I-3.115 J.36 E.02966
G1 X124.481 Y104.498 E.00337
G1 X121.845 Y104.498 E.03719
G1 X121.858 Y104.637 E.00198
G3 X120.998 Y106.451 I-3.07 J-.345 E.02884
G1 X120.998 Y110.651 E.05926
G3 X121.815 Y111.603 I-3.088 J3.475 E.01775
G1 X121.858 Y112.068 E.00658
G3 X120.998 Y113.881 I-3.07 J-.345 E.02884
G1 X120.998 Y118.082 E.05926
G3 X121.815 Y119.034 I-3.088 J3.475 E.01775
G1 X121.858 Y119.498 E.00658
G3 X120.998 Y121.312 I-3.07 J-.345 E.02884
G1 X120.998 Y125.512 E.05926
G3 X121.815 Y126.464 I-3.088 J3.475 E.01775
G1 X121.858 Y126.929 E.00658
G3 X120.998 Y128.742 I-3.07 J-.345 E.02884
G1 X120.998 Y132.943 E.05926
G3 X121.815 Y133.895 I-3.088 J3.475 E.01775
G1 X121.858 Y134.359 E.00658
G3 X121.214 Y135.92 I-2.984 J-.318 E.02415
G2 X121.618 Y137.602 I14.831 J-2.675 E.02442
M204 S10000
G1 X122.374 Y139.222 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.509668
G1 F12600
M204 S4000
G2 X122.48 Y139.574 I6.575 J-1.783 E.00589
; LINE_WIDTH: 0.465569
G1 X122.538 Y139.736 E.00252
; LINE_WIDTH: 0.42174
G1 X122.596 Y139.899 E.00228
; LINE_WIDTH: 0.377911
G1 X122.654 Y140.061 E.00203
; LINE_WIDTH: 0.334082
G1 X122.712 Y140.224 E.00178
; LINE_WIDTH: 0.310563
G1 X122.718 Y140.239 E.00015
; LINE_WIDTH: 0.284911
G1 X122.817 Y140.455 E.00207
; LINE_WIDTH: 0.236606
G1 X122.911 Y140.66 E.00161
; LINE_WIDTH: 0.189528
G1 X123.005 Y140.865 E.00127
; LINE_WIDTH: 0.154989
G1 X123.102 Y141.051 E.00094
; LINE_WIDTH: 0.126104
G1 X123.219 Y141.258 E.00084
; LINE_WIDTH: 0.0894793
G1 X123.336 Y141.464 E.00056
M204 S10000
G1 X124.949 Y143.421 F30000
; LINE_WIDTH: 0.0886795
G1 F12600
M204 S4000
G1 X125.229 Y143.667 E.00087
; LINE_WIDTH: 0.132566
G1 X125.355 Y143.771 E.00061
; LINE_WIDTH: 0.170849
G1 X125.64 Y143.992 E.00181
; LINE_WIDTH: 0.21451
G1 X125.79 Y144.096 E.00117
; LINE_WIDTH: 0.25598
G1 X125.931 Y144.194 E.00134
; LINE_WIDTH: 0.296332
G1 X126.073 Y144.292 E.00157
; LINE_WIDTH: 0.331382
G1 X126.218 Y144.385 E.00177
; LINE_WIDTH: 0.369817
G2 X126.42 Y144.502 I2.26 J-3.699 E.00268
; LINE_WIDTH: 0.414193
G1 X126.607 Y144.608 E.00279
; LINE_WIDTH: 0.456767
G1 X126.794 Y144.715 E.00309
; LINE_WIDTH: 0.499341
G1 X126.981 Y144.822 E.00338
M204 S10000
G1 X131.501 Y144.447 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X132.982 Y143.563 I-6.423 J-12.444 E.02435
G3 X132.96 Y144.112 I-.758 J.245 E.00791
G1 X132.618 Y144.576 E.00814
G1 X131.325 Y145.505 E.02246
G2 X130.569 Y146.779 I1.952 J2.018 E.02114
G2 X135.002 Y147.494 I4.744 J-15.316 E.06355
G1 X135.002 Y147.311 E.00257
G3 X134.142 Y145.505 I2.669 J-2.379 E.02861
G1 X134.185 Y145.041 E.00658
G3 X135.002 Y144.236 I1.655 J.863 E.01644
G1 X135.002 Y142.504 E.02443
M204 S10000
G1 X134.899 Y141.348 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.359753
G1 F12600
M204 S4000
G1 X134.986 Y140.895 E.00515
; LINE_WIDTH: 0.333737
G1 X135.009 Y140.758 E.00143
; LINE_WIDTH: 0.288828
G1 X135.031 Y140.621 E.00123
; LINE_WIDTH: 0.24392
G1 X135.054 Y140.484 E.00103
; LINE_WIDTH: 0.199011
G1 X135.076 Y140.347 E.00082
; LINE_WIDTH: 0.153105
G1 X135.099 Y140.204 E.00064
; LINE_WIDTH: 0.115268
G1 X135.116 Y140.055 E.00048
; LINE_WIDTH: 0.0858681
G1 X135.132 Y139.907 E.00033
M204 S10000
G1 X135.132 Y137.093 F30000
; LINE_WIDTH: 0.0858608
G1 F12600
M204 S4000
G1 X135.116 Y136.945 E.00033
; LINE_WIDTH: 0.115872
G1 X135.099 Y136.79 E.0005
; LINE_WIDTH: 0.154077
G1 X135.076 Y136.653 E.00062
; LINE_WIDTH: 0.198995
G1 X135.054 Y136.516 E.00082
; LINE_WIDTH: 0.243913
G1 X135.031 Y136.379 E.00103
; LINE_WIDTH: 0.288831
G1 X135.009 Y136.242 E.00123
; LINE_WIDTH: 0.333749
G1 X134.986 Y136.105 E.00143
; LINE_WIDTH: 0.359772
G1 X134.899 Y135.652 E.00515
; WIPE_START
G1 X134.986 Y136.105 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X131.727 Y143.637 Z3.6 F30000
G1 Z3
G1 E.4 F1800
; FEATURE: Top surface
; LINE_WIDTH: 0.42
G1 F9000
M204 S2000
G1 X134.105 Y141.259 E.04416
G1 X134.548 Y140.245
G1 X130.727 Y144.066 E.07095
G1 X129.975 Y144.249
G1 X134.735 Y139.489 E.08839
G1 X134.81 Y138.845
G1 X129.327 Y144.327 E.1018
G1 X128.748 Y144.336
G1 X134.812 Y138.272 E.11261
G1 X134.765 Y137.749
G1 X132.628 Y139.887 E.03968
G1 X132.825 Y139.12
G1 X134.681 Y137.264 E.03445
G1 X134.566 Y136.809
G1 X132.877 Y138.499 E.03138
G1 X132.841 Y137.964
G1 X134.404 Y136.401 E.02903
G1 X134.23 Y136.006
G1 X132.745 Y137.491 E.02757
G1 X132.603 Y137.063
G1 X134.037 Y135.629 E.02663
G1 X133.823 Y135.274
G1 X132.424 Y136.673 E.02599
G1 X132.211 Y136.316
G1 X133.582 Y134.945 E.02545
G1 X133.327 Y134.63
G1 X131.97 Y135.988 E.0252
G1 X131.699 Y135.689
G1 X133.05 Y134.338 E.02509
G1 X132.751 Y134.067
G1 X131.393 Y135.425 E.02522
G1 X131.058 Y135.19
G1 X132.438 Y133.81 E.02561
G1 X132.098 Y133.58
G1 X130.694 Y134.984 E.02607
G1 X130.297 Y134.812
G1 X131.739 Y133.37 E.02678
G1 X131.363 Y133.176
G1 X129.86 Y134.679 E.02791
G1 X129.375 Y134.595
G1 X130.956 Y133.014 E.02936
G1 X130.523 Y132.877
G1 X128.824 Y134.576 E.03154
G1 X128.177 Y134.653
G1 X130.064 Y132.766 E.03504
G1 X129.574 Y132.686
G1 X127.341 Y134.919 E.04146
; WIPE_START
M204 S4000
G1 X128.755 Y133.505 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X130.346 Y142.169 Z3.6 F30000
G1 Z3
G1 E.4 F1800
G1 F9000
M204 S2000
G1 X128.218 Y144.297 E.03951
G1 X127.729 Y144.216
G1 X129.568 Y142.377 E.03415
G1 X128.951 Y142.424
G1 X127.28 Y144.096 E.03103
G1 X126.855 Y143.95
G1 X128.418 Y142.388 E.02901
G1 X127.943 Y142.293
G1 X126.452 Y143.784 E.02769
G1 X126.066 Y143.6
G1 X127.514 Y142.152 E.02689
G1 X127.122 Y141.974
G1 X125.711 Y143.386 E.02621
G1 X125.374 Y143.153
G1 X126.763 Y141.764 E.0258
G1 X126.437 Y141.521
G1 X125.066 Y142.892 E.02546
G1 X124.773 Y142.614
G1 X126.143 Y141.244 E.02544
G1 X125.877 Y140.941
G1 X124.496 Y142.322 E.02565
G1 X124.248 Y142
G1 X125.64 Y140.609 E.02584
G1 X125.432 Y140.247
G1 X124.014 Y141.665 E.02633
G1 X123.799 Y141.309
G1 X125.258 Y139.851 E.02708
G1 X125.127 Y139.412
G1 X123.613 Y140.926 E.02811
G1 X123.446 Y140.523
G1 X125.044 Y138.926 E.02967
G1 X125.02 Y138.38
G1 X123.321 Y140.079 E.03155
G1 X123.217 Y139.613
G1 X125.101 Y137.729 E.03499
G1 X125.357 Y136.903
G1 X123.144 Y139.116 E.04109
G1 X123.112 Y138.579
G1 X129.033 Y132.657 E.10996
G1 X128.441 Y132.68
G1 X123.133 Y137.988 E.09856
G1 X123.232 Y137.32
G1 X127.775 Y132.776 E.08437
G1 X126.983 Y132.999
G1 X123.454 Y136.528 E.06554
; WIPE_START
M204 S4000
G1 X124.868 Y135.114 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X133.433 Y142.247 Z3.6 F30000
M73 P63 R9
G1 Z3
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.0760673
G1 F12600
M204 S4000
G3 X132.762 Y142.919 I-10.846 J-10.16 E.00183
; WIPE_START
G1 X133.433 Y142.247 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.695 Y139.953 Z3.6 F30000
G1 Z3
G1 E.4 F1800
; LINE_WIDTH: 0.176952
G1 F12600
M204 S4000
G1 X132.611 Y140.075 E.00077
; LINE_WIDTH: 0.133801
G1 X132.527 Y140.198 E.00056
; LINE_WIDTH: 0.0858042
G1 X132.419 Y140.35 E.00042
; WIPE_START
G1 X132.527 Y140.198 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X126.45 Y133.218 Z3.6 F30000
G1 Z3
G1 E.4 F1800
; LINE_WIDTH: 0.0863759
G1 F12600
M204 S4000
G1 X126.331 Y133.305 E.00033
; LINE_WIDTH: 0.128172
G1 X126.213 Y133.393 E.00053
; LINE_WIDTH: 0.169969
G1 X126.095 Y133.481 E.00073
; LINE_WIDTH: 0.211765
G1 X125.976 Y133.568 E.00093
; LINE_WIDTH: 0.252205
G1 X125.816 Y133.701 E.00159
; LINE_WIDTH: 0.291312
G1 X125.656 Y133.833 E.00186
; LINE_WIDTH: 0.330419
G1 X125.496 Y133.966 E.00212
; LINE_WIDTH: 0.382885
G2 X124.622 Y134.816 I7.481 J8.561 E.01454
; LINE_WIDTH: 0.362288
G1 X124.418 Y135.049 E.00348
; LINE_WIDTH: 0.3207
G1 X124.215 Y135.282 E.00306
; LINE_WIDTH: 0.280816
G1 X124.118 Y135.406 E.00135
; LINE_WIDTH: 0.242651
G1 X124.02 Y135.53 E.00116
; LINE_WIDTH: 0.204487
G1 X123.923 Y135.654 E.00096
; LINE_WIDTH: 0.166323
G1 X123.826 Y135.779 E.00077
; LINE_WIDTH: 0.126812
G1 X123.752 Y135.885 E.00046
; LINE_WIDTH: 0.0859124
G1 X123.678 Y135.991 E.00029
; WIPE_START
G1 X123.752 Y135.885 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X128.103 Y134.578 Z3.6 F30000
G1 Z3
G1 E.4 F1800
; LINE_WIDTH: 0.114846
G1 F12600
M204 S4000
G1 X127.833 Y134.734 E.00099
M204 S10000
G1 X127.275 Y134.853 F30000
; LINE_WIDTH: 0.18234
G1 F12600
M204 S4000
G1 X127.141 Y134.948 E.00088
; LINE_WIDTH: 0.14223
G1 X127.002 Y135.047 E.0007
; LINE_WIDTH: 0.107537
G1 X126.888 Y135.14 E.00043
; LINE_WIDTH: 0.0795162
G1 X126.774 Y135.232 E.0003
; WIPE_START
G1 X126.888 Y135.14 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.677 Y136.33 Z3.6 F30000
G1 Z3
G1 E.4 F1800
; LINE_WIDTH: 0.077691
G1 F12600
M204 S4000
G1 X125.572 Y136.455 E.00032
; LINE_WIDTH: 0.109482
G1 X125.479 Y136.583 E.00048
; LINE_WIDTH: 0.147849
G1 X125.385 Y136.71 E.00067
; LINE_WIDTH: 0.186216
G1 X125.292 Y136.838 E.00087
; WIPE_START
G1 X125.385 Y136.71 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X129.901 Y142.31 Z3.6 F30000
G1 Z3
G1 E.4 F1800
; LINE_WIDTH: 0.164948
G1 F12600
M204 S4000
G1 X129.71 Y142.414 E.00105
G1 X129.552 Y142.361 E.0008
; WIPE_START
G1 X129.71 Y142.414 E-.16511
G1 X129.901 Y142.31 E-.21489
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X130.816 Y141.954 Z3.6 F30000
G1 Z3
G1 E.4 F1800
; LINE_WIDTH: 0.101157
G1 F12600
M204 S4000
G3 X130.42 Y142.242 I-4.686 J-6.024 E.00134
; WIPE_START
G1 X130.816 Y141.954 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
M73 P64 R9
G1 X131.661 Y143.571 Z3.6 F30000
G1 Z3
G1 E.4 F1800
; LINE_WIDTH: 0.187493
G1 F12600
M204 S4000
G1 X131.447 Y143.729 E.00148
; LINE_WIDTH: 0.150496
G1 X131.232 Y143.887 E.00116
M204 S10000
G1 X126.015 Y143.578 F30000
; LINE_WIDTH: 0.0812331
G1 F12600
M204 S4000
G3 X125.895 Y143.487 I.783 J-1.147 E.00031
; WIPE_START
G1 X126.015 Y143.578 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.256 Y132.155 Z3.6 F30000
G1 X124.317 Y118.015 Z3.6
G1 Z3
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G3 X123.285 Y116.632 I4.843 J-4.688 E.02441
G1 X122.996 Y117.641 E.01481
G1 X123.04 Y118.105 E.00658
G1 X123.382 Y118.57 E.00814
G1 X124.675 Y119.498 E.02246
G3 X125.573 Y121.356 I-2.216 J2.217 E.02966
G1 X125.53 Y121.82 E.00658
G1 X125.187 Y122.285 E.00814
G1 X123.894 Y123.214 E.02246
G2 X122.996 Y125.071 I2.217 J2.218 E.02966
G1 X123.04 Y125.536 E.00658
G1 X123.382 Y126 E.00814
G1 X124.675 Y126.929 E.02246
G3 X125.573 Y128.786 I-2.216 J2.217 E.02966
G1 X125.53 Y129.251 E.00658
G1 X125.187 Y129.715 E.00814
G1 X123.894 Y130.644 E.02246
G2 X122.996 Y132.502 I2.216 J2.217 E.02966
G1 X123.04 Y132.966 E.00658
G1 X123.382 Y133.431 E.00814
G1 X124.251 Y134.054 E.01509
G3 X127.372 Y132.225 I5.123 J5.162 E.05159
G3 X126.711 Y130.644 I2.309 J-1.894 E.02451
G1 X126.755 Y130.18 E.00658
G1 X127.097 Y129.715 E.00814
G1 X128.391 Y128.786 E.02246
G2 X129.289 Y126.929 I-2.217 J-2.218 E.02966
G1 X129.245 Y126.464 E.00658
G1 X128.903 Y126 E.00814
G1 X127.609 Y125.071 E.02246
G3 X126.711 Y123.214 I2.216 J-2.217 E.02966
G1 X126.755 Y122.749 E.00658
G1 X127.097 Y122.285 E.00814
G1 X128.391 Y121.356 E.02246
G2 X129.165 Y119.967 I-1.853 J-1.944 E.02278
G2 X131.826 Y119.297 I-.233 J-6.549 E.039
G1 X132.106 Y119.498 E.00486
G3 X133.004 Y121.356 I-2.217 J2.218 E.02966
G1 X132.96 Y121.82 E.00658
G1 X132.618 Y122.285 E.00814
G1 X131.325 Y123.214 E.02246
G2 X130.427 Y125.071 I2.217 J2.218 E.02966
G1 X130.47 Y125.536 E.00658
G1 X130.813 Y126 E.00814
G1 X132.106 Y126.929 E.02246
G3 X133.004 Y128.786 I-2.217 J2.218 E.02966
G1 X132.96 Y129.251 E.00658
G1 X132.618 Y129.715 E.00814
G1 X131.325 Y130.644 E.02246
G2 X130.502 Y132.217 I1.973 J2.034 E.02547
G3 X134.595 Y135.333 I-1.795 J6.604 E.0744
G1 X135.002 Y135.255 E.00585
G1 X135.002 Y132.458 E.03947
G3 X134.142 Y130.644 I2.209 J-2.159 E.02884
G1 X134.185 Y130.18 E.00658
G3 X135.002 Y129.375 I1.655 J.863 E.01644
G1 X135.002 Y125.027 E.06134
G3 X134.142 Y123.214 I2.209 J-2.159 E.02884
G1 X134.185 Y122.749 E.00658
G3 X135.002 Y121.944 I1.655 J.863 E.01644
G1 X135.002 Y117.597 E.06134
G3 X134.473 Y116.869 I1.484 J-1.634 E.01278
G3 X133.393 Y118.214 I-13.033 J-9.358 E.02436
; WIPE_START
G1 X133.888 Y117.694 E-.13645
G1 X134.473 Y116.869 E-.19224
G1 X134.603 Y117.105 E-.05131
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X134.167 Y116.13 Z3.6 F30000
G1 Z3
G1 E.4 F1800
; FEATURE: Top surface
; LINE_WIDTH: 0.42
G1 F9000
M204 S2000
G1 X131.586 Y118.711 E.04793
G1 X130.636 Y119.092
G1 X134.582 Y115.145 E.07328
G1 X134.748 Y114.409
G1 X129.896 Y119.262 E.0901
G1 X129.257 Y119.331
G1 X134.812 Y113.775 E.10315
G1 X134.812 Y113.206
G1 X128.685 Y119.333 E.11378
G1 X128.161 Y119.287
G1 X130.235 Y117.214 E.0385
G1 X129.492 Y117.387
G1 X127.674 Y119.205 E.03376
G1 X127.228 Y119.081
G1 X128.885 Y117.424 E.03077
G1 X128.359 Y117.381
G1 X126.808 Y118.931 E.0288
G1 X126.409 Y118.761
G1 X127.891 Y117.279 E.02752
G1 X127.467 Y117.133
G1 X126.036 Y118.564 E.02656
G1 X125.688 Y118.342
G1 X127.08 Y116.951 E.02584
G1 X126.725 Y116.736
G1 X125.354 Y118.106 E.02545
G1 X125.046 Y117.845
G1 X126.399 Y116.492 E.02512
G1 X126.11 Y116.212
G1 X124.758 Y117.564 E.0251
G1 X124.482 Y117.27
G1 X125.848 Y115.904 E.02536
G1 X125.615 Y115.567
G1 X124.236 Y116.946 E.0256
G1 X124.006 Y116.607
G1 X125.412 Y115.201 E.02611
G1 X125.243 Y114.8
G1 X123.791 Y116.251 E.02695
G1 X123.61 Y115.863
G1 X125.114 Y114.359 E.02792
G1 X125.036 Y113.867
G1 X123.448 Y115.455 E.02948
G1 X123.308 Y115.026
G1 X125.026 Y113.307 E.03191
G1 X125.121 Y112.643
G1 X123.205 Y114.559 E.03557
G1 X123.138 Y114.056
G1 X125.429 Y111.765 E.04255
; WIPE_START
M204 S4000
G1 X124.015 Y113.179 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.662 Y114.786 Z3.6 F30000
G1 Z3
G1 E.4 F1800
G1 F9000
M204 S2000
G1 X134.759 Y112.69 E.03894
G1 X134.669 Y112.21
G1 X132.838 Y114.041 E.03399
G1 X132.879 Y113.43
G1 X134.55 Y111.759 E.03103
G1 X134.388 Y111.352
G1 X132.835 Y112.904 E.02882
G1 X132.733 Y112.437
G1 X134.209 Y110.961 E.02741
G1 X134.029 Y110.571
G1 X132.585 Y112.015 E.02681
G1 X132.401 Y111.63
G1 X133.815 Y110.215 E.02627
G1 X133.553 Y109.907
G1 X132.184 Y111.277 E.02543
G1 X131.938 Y110.953
G1 X133.295 Y109.596 E.02519
G1 X133.018 Y109.304
G1 X131.665 Y110.657 E.02513
G1 X131.357 Y110.395
G1 X132.731 Y109.02 E.02552
G1 X132.415 Y108.767
G1 X131.018 Y110.164 E.02594
G1 X130.65 Y109.963
G1 X132.076 Y108.537 E.02648
G1 X131.713 Y108.33
G1 X130.247 Y109.796 E.02722
G1 X129.805 Y109.668
G1 X131.316 Y108.157 E.02806
G1 X130.908 Y107.995
G1 X129.312 Y109.591 E.02963
G1 X128.753 Y109.58
G1 X130.471 Y107.863 E.03189
G1 X130.007 Y107.757
G1 X128.095 Y109.669 E.0355
G1 X127.213 Y109.981
G1 X129.511 Y107.683 E.04266
G1 X128.971 Y107.654
G1 X123.112 Y113.513 E.1088
G1 X123.141 Y112.914
G1 X128.371 Y107.684 E.09711
G1 X127.696 Y107.789
G1 X123.25 Y112.235 E.08255
G1 X123.487 Y111.428
G1 X126.873 Y108.043 E.06287
; WIPE_START
M204 S4000
G1 X125.458 Y109.457 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X133.643 Y116.97 Z3.6 F30000
G1 Z3
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.0779928
G1 F12600
M204 S4000
G1 X133.512 Y117.121 E.0004
; LINE_WIDTH: 0.11885
G3 X132.95 Y117.713 I-5.832 J-4.967 E.00271
; LINE_WIDTH: 0.119679
G1 X132.718 Y117.927 E.00105
; LINE_WIDTH: 0.0888762
G3 X132.399 Y118.214 I-2.922 J-2.934 E.001
M204 S10000
G1 X134.388 Y115.652 F30000
; LINE_WIDTH: 0.0879777
G1 F12600
M204 S4000
G1 X134.292 Y115.79 E.00039
; LINE_WIDTH: 0.13291
G1 X134.196 Y115.927 E.00063
; LINE_WIDTH: 0.177843
G1 X134.101 Y116.064 E.00088
; WIPE_START
G1 X134.196 Y115.927 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.732 Y114.856 Z3.6 F30000
G1 Z3
G1 E.4 F1800
; LINE_WIDTH: 0.169392
G1 F12600
M204 S4000
G1 X132.647 Y114.981 E.00075
; LINE_WIDTH: 0.127838
G1 X132.561 Y115.105 E.00054
; LINE_WIDTH: 0.0862842
G1 X132.476 Y115.229 E.00034
; WIPE_START
G1 X132.561 Y115.105 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.212 Y112.289 Z3.6 F30000
G1 Z3
G1 E.4 F1800
; LINE_WIDTH: 0.0979657
G1 F12600
M204 S4000
G1 X125.046 Y112.569 E.00086
; WIPE_START
G1 X125.212 Y112.289 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.83 Y111.111 Z3.6 F30000
G1 Z3
G1 E.4 F1800
; LINE_WIDTH: 0.0832285
G1 F12600
M204 S4000
G1 X125.693 Y111.274 E.00046
; LINE_WIDTH: 0.11933
G1 X125.551 Y111.444 E.00074
; LINE_WIDTH: 0.155059
G1 X125.457 Y111.572 E.00071
; LINE_WIDTH: 0.188667
G1 X125.364 Y111.699 E.00089
; WIPE_START
G1 X125.457 Y111.572 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X127.147 Y109.915 Z3.6 F30000
G1 Z3
G1 E.4 F1800
; LINE_WIDTH: 0.18596
G1 F12600
M204 S4000
G1 X126.989 Y110.028 E.00107
; LINE_WIDTH: 0.151681
G1 X126.854 Y110.137 E.00076
; LINE_WIDTH: 0.117211
G1 X126.719 Y110.246 E.00057
; LINE_WIDTH: 0.0827405
G1 X126.584 Y110.356 E.00037
; WIPE_START
G1 X126.719 Y110.246 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X131.49 Y108.267 Z3.6 F30000
G1 Z3
G1 E.4 F1800
; LINE_WIDTH: 0.0808517
G1 F12600
M204 S4000
G2 X131.359 Y108.174 I-.967 J1.217 E.00033
M204 S10000
G1 X126.309 Y108.292 F30000
; LINE_WIDTH: 0.085405
G1 F12600
M204 S4000
G1 X126.194 Y108.378 E.00032
; LINE_WIDTH: 0.125288
G1 X126.079 Y108.463 E.0005
; LINE_WIDTH: 0.165171
G1 X125.964 Y108.548 E.00069
; LINE_WIDTH: 0.20476
G1 X125.803 Y108.681 E.00128
; LINE_WIDTH: 0.244042
G1 X125.642 Y108.814 E.00154
; LINE_WIDTH: 0.283323
G1 X125.482 Y108.947 E.00181
; LINE_WIDTH: 0.335999
G2 X124.604 Y109.801 I7.513 J8.597 E.01273
; LINE_WIDTH: 0.315314
G1 X124.4 Y110.035 E.00302
; LINE_WIDTH: 0.273558
G1 X124.195 Y110.269 E.0026
; LINE_WIDTH: 0.233508
G1 X124.098 Y110.393 E.00112
; LINE_WIDTH: 0.195193
G1 X124 Y110.518 E.00092
; LINE_WIDTH: 0.156878
G1 X123.903 Y110.643 E.00072
; LINE_WIDTH: 0.118563
G1 X123.805 Y110.767 E.00052
; LINE_WIDTH: 0.0823972
G1 X123.735 Y110.867 E.00026
; WIPE_START
G1 X123.805 Y110.767 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X134.646 Y110.218 Z3.6 F30000
G1 Z3
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.531498
G1 F9000
M204 S4000
G1 X134.899 Y110.169 E.00431
G1 X134.899 Y109.496 E.01129
G1 X134.406 Y109.382 E.00847
G1 X134.247 Y109.607 E.00462
G3 X134.615 Y110.167 I-6.125 J4.431 E.01122
M204 S10000
G1 X134.899 Y110.652 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.359772
G1 F12600
M204 S4000
G1 X134.986 Y111.105 E.00515
; LINE_WIDTH: 0.333749
G1 X135.009 Y111.242 E.00143
; LINE_WIDTH: 0.288831
G1 X135.031 Y111.379 E.00123
; LINE_WIDTH: 0.243913
G1 X135.054 Y111.516 E.00103
; LINE_WIDTH: 0.198995
G1 X135.076 Y111.653 E.00082
; LINE_WIDTH: 0.154077
G1 X135.099 Y111.79 E.00062
; LINE_WIDTH: 0.115872
G1 X135.116 Y111.945 E.0005
; LINE_WIDTH: 0.0858608
G1 X135.132 Y112.093 E.00033
M204 S10000
G1 X135.132 Y114.907 F30000
; LINE_WIDTH: 0.0858681
G1 F12600
M204 S4000
G1 X135.116 Y115.055 E.00033
; LINE_WIDTH: 0.115268
G1 X135.099 Y115.204 E.00048
; LINE_WIDTH: 0.153108
G1 X135.076 Y115.347 E.00064
; LINE_WIDTH: 0.199019
G1 X135.054 Y115.484 E.00082
; LINE_WIDTH: 0.243932
G1 X135.031 Y115.621 E.00103
; LINE_WIDTH: 0.288846
G1 X135.009 Y115.758 E.00123
; LINE_WIDTH: 0.33376
G1 X134.986 Y115.895 E.00143
; LINE_WIDTH: 0.359787
G1 X134.899 Y116.348 E.00515
; CHANGE_LAYER
; Z_HEIGHT: 3.08
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F12600
G1 X134.986 Y115.895 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 37/105
; update layer progress
M73 L37
M991 S0 P36 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z3.6 I-1.611 J-.859 P1  F30000
G1 X123.389 Y137.656 Z3.6
G1 Z3.08
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.396 Y137.589 E.00094
G3 X128.342 Y132.904 I5.551 J.907 E.10325
G1 X128.943 Y132.872 E.00849
G3 X123.33 Y138.195 I.004 J5.625 E.37824
G1 X123.382 Y137.715 E.00681
M204 S250
G1 X123.804 Y137.701 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.808 Y137.657 E.00058
G3 X128.387 Y133.32 I5.138 J.84 E.08895
G1 X128.943 Y133.29 E.00731
G3 X123.748 Y138.218 I.004 J5.206 E.32585
G1 X123.797 Y137.761 E.00604
; WIPE_START
M204 S4000
G1 X123.808 Y137.657 E-.01981
G1 X123.93 Y137.106 E-.10717
G1 X124.108 Y136.578 E-.10581
G1 X124.347 Y136.06 E-.10854
G1 X124.452 Y135.885 E-.03867
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.883 Y124.451 Z3.68 F30000
G1 X123.33 Y113.319 Z3.68
G1 Z3.08
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.33 Y113.195 E.00174
G3 X128.342 Y107.904 I5.616 J.301 E.11185
G1 X128.943 Y107.872 E.00849
G3 X123.33 Y113.805 I.004 J5.625 E.36963
G1 X123.33 Y113.379 E.00601
M204 S250
G1 X123.748 Y113.319 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.748 Y113.218 E.00132
G3 X128.387 Y108.32 I5.199 J.279 E.09636
G1 X128.943 Y108.29 E.00731
G3 X123.748 Y113.782 I.004 J5.206 E.31844
G1 X123.748 Y113.379 E.0053
; WIPE_START
M204 S4000
G1 X123.748 Y113.218 E-.03052
G1 X123.809 Y112.657 E-.10719
G1 X123.93 Y112.106 E-.10717
G1 X124.108 Y111.578 E-.10581
G1 X124.172 Y111.438 E-.02931
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z3.68 F30000
G1 Z3.08
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.084 I5.528 J-1.198 E.09828
M204 S250
G1 X135.456 Y108.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.525 J-5.157 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.505 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.804 Y103.776 E.00087
G2 X135.396 Y108.67 I5.177 J-.257 E.09584
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.075
G1 X135.79 Y110.305 E-.305
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.945 Y108.837 Z3.68 F30000
G1 Z3.08
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.578811
G1 F12600
M204 S4000
G3 X132.018 Y108.169 I200.207 J-278.617 E.02092
M204 S10000
G1 X130.83 Y107.703 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.517583
G1 F7200
M204 S4000
G2 X134.25 Y116.498 I-1.881 J5.794 E.4482
M204 S10000
G1 X134.925 Y115.731 F30000
; LINE_WIDTH: 0.485294
G1 F7200
M204 S4000
G1 X134.925 Y115.589 E.00216
G1 X134.659 Y115.56 E.00409
G3 X134.282 Y116.446 I-14.148 J-5.499 E.0147
G1 X134.397 Y116.354 E.00225
G3 X134.925 Y116.354 I.264 J.755 E.00821
G1 X134.925 Y115.791 E.0086
; WIPE_START
G1 X134.925 Y116.354 E-.10703
G1 X134.657 Y116.309 E-.05169
G1 X134.397 Y116.354 E-.05011
G1 X134.282 Y116.446 E-.02807
G1 X134.576 Y115.753 E-.14309
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X130.83 Y107.703 Z3.68 F30000
G1 Z3.08
G1 E.4 F1800
; LINE_WIDTH: 0.506658
G1 F7200
M204 S4000
G1 X131.133 Y107.845 E.00534
; LINE_WIDTH: 0.467856
G2 X131.565 Y108.044 I3.683 J-7.438 E.00698
G1 X131.739 Y107.809 E.00429
G1 X131.295 Y107.319 E.00971
G1 X131.036 Y107.636 E.00602
; LINE_WIDTH: 0.504063
G1 X130.887 Y107.684 E.00247
M204 S10000
G1 X130.278 Y105.294 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G3 X130.092 Y104.498 I3.695 J-1.283 E.01156
G1 X129.18 Y104.498 E.01287
G3 X126.844 Y107.285 I-2.672 J.133 E.05641
G2 X123.129 Y110.475 I2.098 J6.201 E.07081
G3 X123.862 Y108.353 I2.574 J-.299 E.03277
G1 X125.039 Y107.424 E.02115
G2 X125.441 Y106.031 I-.966 J-1.033 E.02148
G2 X124.531 Y104.498 I-2.639 J.53 E.02563
G1 X121.749 Y104.498 E.03924
G3 X120.998 Y106.488 I-2.674 J.127 E.03086
G1 X120.998 Y110.738 E.05996
G3 X121.688 Y111.603 I-24.268 J20.047 E.01562
G3 X120.998 Y113.918 I-2.505 J.514 E.03549
G1 X120.998 Y118.168 E.05996
G3 X121.688 Y119.034 I-24.268 J20.047 E.01562
G3 X120.998 Y121.349 I-2.505 J.514 E.03549
G1 X120.998 Y125.599 E.05996
G3 X121.688 Y126.464 I-24.268 J20.047 E.01562
G3 X120.998 Y128.779 I-2.505 J.514 E.03549
G1 X120.998 Y133.029 E.05996
G3 X121.688 Y133.895 I-24.268 J20.047 E.01562
G3 X121.216 Y135.932 I-2.404 J.516 E.03047
G2 X121.622 Y137.613 I14.965 J-2.721 E.02442
M204 S10000
G1 X122.864 Y138.848 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.517012
G1 F7200
M204 S4000
G3 X134.273 Y135.539 I6.086 J-.338 E.26696
M204 S10000
G1 X134.925 Y135.638 F30000
; LINE_WIDTH: 0.486838
G1 F7200
M204 S4000
G1 X134.495 Y135.686 E.00663
G1 X134.329 Y135.633 E.00268
G3 X134.659 Y136.44 I-5.166 J2.586 E.01335
G1 X134.925 Y136.411 E.00411
G1 X134.925 Y135.698 E.0109
; WIPE_START
G1 X134.925 Y136.411 E-.1353
G1 X134.659 Y136.44 E-.05095
G1 X134.59 Y136.239 E-.04019
G1 X134.329 Y135.633 E-.12542
G1 X134.47 Y135.678 E-.02813
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.426 Y138.695 Z3.68 F30000
G1 X122.864 Y138.848 Z3.68
G1 Z3.08
G1 E.4 F1800
; LINE_WIDTH: 0.512028
G1 F7200
M204 S4000
G1 X122.745 Y139.07 E.00406
G3 X122.337 Y139.242 I-.65 J-.976 E.00718
G1 X122.81 Y140.197 E.01719
G1 X122.946 Y140.427 E.00431
G1 X123.142 Y140.316 E.00364
G1 X122.941 Y139.499 E.01357
G2 X122.871 Y138.908 I-90.636 J10.377 E.00959
M204 S10000
G1 X123.234 Y140.796 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.586459
G1 F12600
M204 S4000
G1 X123.39 Y141.073 E.0059
; LINE_WIDTH: 0.558449
G1 X123.547 Y141.349 E.00561
; LINE_WIDTH: 0.53264
G2 X123.753 Y141.672 I5.983 J-3.59 E.00643
; LINE_WIDTH: 0.49116
G2 X124.774 Y142.928 I6.785 J-4.47 E.02506
G1 X124.865 Y143.018 E.00197
; LINE_WIDTH: 0.54059
G1 X125.237 Y143.361 E.00864
; LINE_WIDTH: 0.581717
G2 X125.629 Y143.686 I6.208 J-7.09 E.00937
M204 S10000
G1 X127.457 Y144.405 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.51774
G1 F7200
M204 S4000
G1 X128.278 Y144.558 E.01362
G2 X134.25 Y141.498 I.65 J-6.089 E.11588
M204 S10000
G1 X134.925 Y140.731 F30000
; LINE_WIDTH: 0.485299
G1 F7200
M204 S4000
G1 X134.925 Y140.589 E.00216
G1 X134.659 Y140.56 E.00409
G3 X134.282 Y141.446 I-14.151 J-5.5 E.0147
G1 X134.397 Y141.354 E.00225
G3 X134.925 Y141.354 I.264 J.755 E.00821
G1 X134.925 Y140.791 E.0086
; WIPE_START
G1 X134.925 Y141.354 E-.10704
G1 X134.657 Y141.309 E-.05169
G1 X134.397 Y141.354 E-.05011
G1 X134.282 Y141.446 E-.02807
G1 X134.576 Y140.754 E-.14308
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X127.457 Y144.405 Z3.68 F30000
G1 Z3.08
G1 E.4 F1800
; LINE_WIDTH: 0.511203
G1 F7200
M204 S4000
G1 X126.981 Y144.259 E.00802
; LINE_WIDTH: 0.480791
G1 X126.701 Y144.126 E.00469
; LINE_WIDTH: 0.440336
G1 X126.421 Y143.992 E.00428
; LINE_WIDTH: 0.412381
G1 X126.069 Y143.8 E.00517
G1 X125.865 Y144.047 E.00413
G1 X126.227 Y144.341 E.00601
; LINE_WIDTH: 0.440336
G1 X126.487 Y144.51 E.00428
; LINE_WIDTH: 0.494065
G3 X126.967 Y144.841 I-2.293 J3.833 E.00906
G1 X127.126 Y144.564 E.00497
; LINE_WIDTH: 0.509838
G1 X127.338 Y144.426 E.00407
G1 X127.398 Y144.415 E.00098
M204 S10000
G1 X131.398 Y144.579 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X132.904 Y143.737 I-2.659 J-6.523 E.02441
G1 X132.834 Y144.112 E.00538
G1 X132.47 Y144.576 E.00832
G1 X131.293 Y145.505 E.02115
G2 X130.611 Y146.794 I1.935 J1.847 E.02083
G2 X135.002 Y147.494 I4.715 J-15.464 E.06293
G1 X135.002 Y147.341 E.00216
G3 X134.312 Y145.041 I1.773 J-1.785 E.03532
G3 X135.002 Y144.319 I1.831 J1.06 E.01422
G1 X135.002 Y142.588 E.02443
M204 S10000
G1 X134.865 Y140.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.52112
G1 F12600
M204 S4000
G1 X134.9 Y139.813 E.00529
; LINE_WIDTH: 0.478341
M73 P65 R9
G2 X134.937 Y139.469 I-6.323 J-.85 E.0052
; LINE_WIDTH: 0.438251
G1 X134.954 Y139.153 E.00435
; LINE_WIDTH: 0.391532
G2 X134.971 Y138.163 I-17.721 J-.802 E.01208
; LINE_WIDTH: 0.403915
G1 X134.954 Y137.847 E.00399
; LINE_WIDTH: 0.43957
G2 X134.935 Y137.507 I-6.289 J.182 E.00469
; LINE_WIDTH: 0.4799
G1 X134.9 Y137.187 E.00486
; LINE_WIDTH: 0.521132
G1 X134.865 Y136.867 E.00529
M204 S10000
G1 X133.441 Y118.284 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G1 X133.455 Y118.273 E.00025
G2 X134.527 Y116.943 I-4.977 J-5.112 E.02416
G2 X135.002 Y117.633 I1.901 J-.799 E.0119
G1 X135.002 Y122.028 E.06199
G2 X134.312 Y122.749 I1.141 J1.782 E.01422
G2 X135.002 Y125.064 I2.505 J.514 E.03549
G1 X135.002 Y129.458 E.06199
G2 X134.312 Y130.18 I1.141 J1.782 E.01422
G2 X135.002 Y132.494 I2.505 J.514 E.03549
G1 X135.002 Y135.169 E.03773
G1 X134.637 Y135.239 E.00525
G2 X130.548 Y132.142 I-5.633 J3.189 E.0744
G3 X131.293 Y130.644 I2.682 J.399 E.02399
G1 X132.47 Y129.715 E.02115
G2 X132.871 Y128.322 I-.966 J-1.033 E.02148
G2 X132.138 Y126.929 I-3.041 J.711 E.02245
G1 X130.961 Y126 E.02115
G3 X130.559 Y124.607 I.966 J-1.033 E.02148
G3 X131.293 Y123.214 I3.041 J.711 E.02245
G1 X132.47 Y122.285 E.02115
G2 X132.871 Y120.892 I-.966 J-1.033 E.02148
G2 X131.933 Y119.336 I-2.634 J.529 E.02614
G3 X129.129 Y120.054 I-3 J-5.89 E.04116
G3 X128.423 Y121.356 I-2.947 J-.755 E.02112
G1 X127.246 Y122.285 E.02115
G2 X126.844 Y123.678 I.966 J1.033 E.02148
G2 X127.577 Y125.071 I3.041 J-.711 E.02245
G1 X128.754 Y126 E.02115
G3 X129.156 Y127.393 I-.966 J1.033 E.02148
G3 X128.423 Y128.786 I-3.041 J-.711 E.02245
G1 X127.246 Y129.715 E.02115
G2 X126.844 Y131.108 I.966 J1.033 E.02148
G2 X127.305 Y132.155 I2.99 J-.692 E.01623
G2 X124.214 Y133.97 I1.537 J6.158 E.05127
G3 X123.166 Y132.966 I1.544 J-2.66 E.02067
G3 X123.862 Y130.644 I2.51 J-.513 E.03562
G1 X125.039 Y129.715 E.02115
G2 X125.441 Y128.322 I-.966 J-1.033 E.02148
G2 X124.707 Y126.929 I-3.041 J.711 E.02245
G1 X123.53 Y126 E.02115
G3 X123.129 Y124.607 I.966 J-1.033 E.02148
G3 X123.862 Y123.214 I3.041 J.711 E.02245
G1 X125.039 Y122.285 E.02115
G2 X125.441 Y120.892 I-.966 J-1.033 E.02148
G2 X124.707 Y119.498 I-3.041 J.711 E.02245
G1 X123.53 Y118.57 E.02115
G3 X123.129 Y117.176 I.966 J-1.033 E.02148
G1 X123.256 Y116.747 E.00631
G2 X124.3 Y118.121 I5.861 J-3.373 E.02441
; WIPE_START
G1 X123.941 Y117.739 E-.09962
G1 X123.256 Y116.747 E-.22901
G1 X123.179 Y117.007 E-.05137
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X134.483 Y115.195 Z3.68 F30000
G1 X134.865 Y115.133 Z3.68
G1 Z3.08
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.521128
G1 F12600
M204 S4000
G1 X134.9 Y114.813 E.00529
; LINE_WIDTH: 0.478344
G2 X134.937 Y114.469 I-6.325 J-.85 E.0052
; LINE_WIDTH: 0.438251
G1 X134.954 Y114.153 E.00435
; LINE_WIDTH: 0.391532
G2 X134.971 Y113.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.403915
G1 X134.954 Y112.847 E.00399
; LINE_WIDTH: 0.43957
G2 X134.935 Y112.507 I-6.289 J.182 E.00469
; LINE_WIDTH: 0.4799
G1 X134.9 Y112.187 E.00486
; LINE_WIDTH: 0.521132
G1 X134.865 Y111.867 E.00529
M204 S10000
G1 X134.639 Y111.471 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G1 X134.954 Y111.437 E.00417
G1 X134.954 Y109.448 E.0261
G3 X133.392 Y108.936 I1.342 J-6.732 E.02164
G1 X133.195 Y109.201 E.00433
G3 X134.619 Y111.414 I-4.363 J4.371 E.03482
M204 S10000
G1 X134.47 Y109.805 F30000
; LINE_WIDTH: 0.664848
G1 F9000
M204 S4000
G2 X134.48 Y109.927 I-.038 J.065 E.00693
; CHANGE_LAYER
; Z_HEIGHT: 3.16
; LAYER_HEIGHT: 0.0800002
; WIPE_START
G1 F9000
G1 X134.47 Y109.945 E-.02308
G1 X134.389 Y109.945 E-.08923
G1 X134.348 Y109.875 E-.08923
G1 X134.389 Y109.805 E-.08923
G1 X134.47 Y109.805 E-.08923
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 38/105
; update layer progress
M73 L38
M991 S0 P37 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z3.68 I-1.696 J-.675 P1  F30000
G1 X123.389 Y137.654 Z3.68
G1 Z3.16
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.398 Y137.59 E.00091
G3 X128.342 Y132.904 I5.552 J.907 E.10321
G3 X129.558 Y132.904 I.609 J5.813 E.01719
G3 X123.333 Y138.195 I-.607 J5.593 E.36972
G1 X123.383 Y137.714 E.00683
M204 S250
G1 X123.804 Y137.699 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.81 Y137.657 E.00055
G3 X128.387 Y133.32 I5.14 J.841 E.08892
G3 X129.513 Y133.32 I.564 J5.385 E.01482
G3 X123.75 Y138.218 I-.563 J5.178 E.31855
G1 X123.798 Y137.759 E.00606
; WIPE_START
M204 S4000
G1 X123.81 Y137.657 E-.01942
G1 X123.93 Y137.106 E-.10716
G1 X124.103 Y136.592 E-.103
G1 X124.347 Y136.06 E-.11127
G1 X124.453 Y135.883 E-.03915
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.884 Y124.449 Z3.76 F30000
G1 X123.33 Y113.318 Z3.76
G1 Z3.16
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.333 Y113.195 E.00172
G3 X128.342 Y107.904 I5.618 J.302 E.11181
G3 X129.558 Y107.904 I.609 J5.813 E.01719
G3 X123.333 Y113.805 I-.607 J5.593 E.36112
G1 X123.33 Y113.378 E.00602
M204 S250
G1 X123.748 Y113.318 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.75 Y113.218 E.00131
G3 X128.387 Y108.32 I5.201 J.28 E.09633
G3 X129.513 Y108.32 I.564 J5.385 E.01482
G3 X123.75 Y113.782 I-.563 J5.178 E.31114
G1 X123.748 Y113.378 E.00531
; WIPE_START
M204 S4000
G1 X123.75 Y113.218 E-.03032
G1 X123.809 Y112.657 E-.10717
G1 X123.93 Y112.106 E-.10718
G1 X124.103 Y111.592 E-.103
G1 X124.174 Y111.438 E-.03233
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z3.76 F30000
G1 Z3.16
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.17 E.09837
M204 S250
G1 X135.456 Y108.675 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.545 J-5.175 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.805 Y103.783 E.00096
G2 X135.397 Y108.668 I5.196 J-.283 E.09566
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.945 Y108.837 Z3.76 F30000
G1 Z3.16
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.578807
G1 F12600
M204 S4000
G3 X132.018 Y108.169 I192.28 J-267.635 E.02092
M204 S10000
G1 X130.83 Y107.703 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.517739
G1 F7200
M204 S4000
G2 X134.25 Y116.498 I-1.881 J5.794 E.44839
M204 S10000
G1 X134.925 Y115.731 F30000
; LINE_WIDTH: 0.485289
G1 F7200
M204 S4000
G1 X134.925 Y115.589 E.00216
G1 X134.659 Y115.56 E.00409
G3 X134.282 Y116.446 I-14.188 J-5.516 E.0147
G1 X134.397 Y116.354 E.00225
G3 X134.925 Y116.354 I.264 J.755 E.00821
G1 X134.925 Y115.791 E.0086
; WIPE_START
G1 X134.925 Y116.354 E-.10704
G1 X134.657 Y116.309 E-.05169
G1 X134.397 Y116.354 E-.05011
G1 X134.282 Y116.446 E-.02807
G1 X134.576 Y115.753 E-.14309
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X130.83 Y107.703 Z3.76 F30000
G1 Z3.16
G1 E.4 F1800
; LINE_WIDTH: 0.506661
G1 F7200
M204 S4000
G1 X131.133 Y107.845 E.00534
; LINE_WIDTH: 0.467865
G2 X131.565 Y108.044 I3.688 J-7.449 E.00698
G1 X131.739 Y107.809 E.00429
G1 X131.295 Y107.319 E.00971
G1 X131.036 Y107.636 E.00602
; LINE_WIDTH: 0.504068
G1 X130.887 Y107.684 E.00247
M204 S10000
G1 X130.256 Y105.21 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G3 X130.092 Y104.498 I3.308 J-1.134 E.01033
G1 X129.093 Y104.498 E.0141
G3 X127.813 Y107.045 I-2.621 J.278 E.04249
G2 X123.194 Y110.356 I1.15 J6.482 E.0829
G3 X123.829 Y108.353 I2.501 J-.309 E.03058
G1 X124.914 Y107.424 E.02015
G2 X125.394 Y106.031 I-1.029 J-1.134 E.02169
G2 X124.578 Y104.498 I-2.554 J.377 E.02499
G1 X121.662 Y104.498 E.04113
G3 X120.998 Y106.551 I-2.681 J.266 E.03132
G1 X120.998 Y110.843 E.06055
G2 X121.576 Y111.603 I4.697 J-2.966 E.01349
G3 X121.025 Y113.925 I-2.324 J.676 E.03521
G1 X120.998 Y118.273 E.06134
G2 X121.576 Y119.034 I4.697 J-2.966 E.01349
G3 X121.025 Y121.356 I-2.324 J.676 E.03521
G1 X120.998 Y125.704 E.06134
G2 X121.576 Y126.464 I4.697 J-2.966 E.01349
G3 X121.025 Y128.786 I-2.324 J.676 E.03521
G1 X120.998 Y133.134 E.06134
G2 X121.576 Y133.895 I4.697 J-2.966 E.01349
G3 X121.219 Y135.948 I-2.222 J.671 E.03049
G2 X121.626 Y137.629 I15.167 J-2.788 E.02442
M204 S10000
G1 X122.864 Y138.848 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.516997
G1 F7200
M204 S4000
G3 X134.273 Y135.539 I6.086 J-.338 E.26695
M204 S10000
G1 X134.925 Y135.638 F30000
; LINE_WIDTH: 0.486838
G1 F7200
M204 S4000
G1 X134.495 Y135.686 E.00663
G1 X134.329 Y135.633 E.00268
G3 X134.659 Y136.44 I-5.164 J2.585 E.01335
G1 X134.925 Y136.411 E.00411
G1 X134.925 Y135.698 E.0109
; WIPE_START
G1 X134.925 Y136.411 E-.1353
G1 X134.659 Y136.44 E-.05095
G1 X134.59 Y136.24 E-.04019
G1 X134.329 Y135.633 E-.12542
G1 X134.47 Y135.678 E-.02814
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.426 Y138.695 Z3.76 F30000
G1 X122.864 Y138.848 Z3.76
G1 Z3.16
G1 E.4 F1800
; LINE_WIDTH: 0.512028
G1 F7200
M204 S4000
G1 X122.745 Y139.07 E.00406
G3 X122.337 Y139.242 I-.65 J-.975 E.00718
G1 X122.81 Y140.197 E.01719
G1 X122.946 Y140.427 E.00431
G1 X123.142 Y140.316 E.00364
G1 X122.941 Y139.499 E.01357
G2 X122.871 Y138.908 I-90.089 J10.311 E.00959
M204 S10000
G1 X123.234 Y140.796 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.58647
G1 F12600
M204 S4000
G1 X123.39 Y141.072 E.00589
; LINE_WIDTH: 0.558505
G1 X123.546 Y141.349 E.0056
; LINE_WIDTH: 0.53247
G2 X123.752 Y141.672 I6.072 J-3.641 E.00644
; LINE_WIDTH: 0.491038
G2 X124.774 Y142.928 I6.799 J-4.483 E.02505
G1 X124.865 Y143.018 E.00197
; LINE_WIDTH: 0.540609
G1 X125.237 Y143.361 E.00864
; LINE_WIDTH: 0.581573
G2 X125.627 Y143.685 I6.198 J-7.079 E.00934
M204 S10000
G1 X127.457 Y144.405 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.517662
G1 F7200
M204 S4000
G1 X128.278 Y144.558 E.01362
G2 X134.25 Y141.498 I.651 J-6.088 E.11587
M204 S10000
G1 X134.925 Y140.731 F30000
; LINE_WIDTH: 0.48529
G1 F7200
M204 S4000
G1 X134.925 Y140.589 E.00216
G1 X134.659 Y140.56 E.00409
G3 X134.282 Y141.446 I-14.172 J-5.508 E.0147
G1 X134.397 Y141.354 E.00225
G3 X134.925 Y141.354 I.264 J.755 E.00821
G1 X134.925 Y140.791 E.0086
; WIPE_START
G1 X134.925 Y141.354 E-.10704
G1 X134.657 Y141.309 E-.05169
G1 X134.397 Y141.354 E-.05011
G1 X134.282 Y141.446 E-.02807
G1 X134.576 Y140.754 E-.14309
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X127.457 Y144.405 Z3.76 F30000
G1 Z3.16
G1 E.4 F1800
; LINE_WIDTH: 0.511193
G1 F7200
M204 S4000
G1 X126.981 Y144.259 E.00802
; LINE_WIDTH: 0.481561
G1 X126.712 Y144.131 E.00452
; LINE_WIDTH: 0.442646
G1 X126.442 Y144.002 E.00414
; LINE_WIDTH: 0.414226
G1 X126.068 Y143.799 E.00552
G1 X125.864 Y144.046 E.00414
G1 X126.246 Y144.354 E.00636
; LINE_WIDTH: 0.442646
G1 X126.497 Y144.516 E.00414
; LINE_WIDTH: 0.494499
G3 X126.967 Y144.841 I-2.249 J3.755 E.00889
G1 X127.126 Y144.564 E.00497
; LINE_WIDTH: 0.509826
G1 X127.338 Y144.426 E.00407
G1 X127.398 Y144.415 E.00098
; WIPE_START
G1 X127.338 Y144.426 E-.07369
G1 X127.126 Y144.564 E-.30631
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X134.053 Y142.617 Z3.76 F30000
G1 Z3.16
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G3 X132.803 Y143.806 I-4.682 J-3.671 E.02443
G1 X132.721 Y144.112 E.00447
G1 X132.345 Y144.576 E.00844
G1 X131.259 Y145.505 E.02015
G2 X130.651 Y146.808 I1.92 J1.691 E.02057
G2 X135.002 Y147.494 I4.69 J-15.62 E.06234
G2 X134.836 Y147.195 I-.246 J-.059 E.00528
G1 X134.434 Y146.434 E.01215
G3 X135.002 Y144.404 I1.498 J-.675 E.03228
G1 X135.002 Y142.673 E.02443
M204 S10000
G1 X134.865 Y140.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521116
G1 F12600
M204 S4000
G1 X134.9 Y139.813 E.00529
; LINE_WIDTH: 0.478339
G2 X134.937 Y139.469 I-6.324 J-.85 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y139.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y138.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.403915
G1 X134.954 Y137.847 E.00399
; LINE_WIDTH: 0.43957
G2 X134.935 Y137.507 I-6.289 J.182 E.00469
; LINE_WIDTH: 0.4799
G1 X134.9 Y137.187 E.00486
; LINE_WIDTH: 0.521132
G1 X134.865 Y136.867 E.00529
M204 S10000
G1 X133.449 Y118.277 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G1 X133.455 Y118.273 E.0001
G2 X134.533 Y116.934 I-4.965 J-5.101 E.02431
G2 X135.002 Y117.667 I3.276 J-1.58 E.01231
G1 X135.002 Y122.113 E.06272
G2 X134.434 Y124.142 I.93 J1.355 E.03228
G2 X135.002 Y125.097 I3.391 J-1.37 E.01574
G1 X135.002 Y129.543 E.06272
G2 X134.434 Y131.573 I.93 J1.355 E.03228
G2 X135.002 Y132.528 I3.391 J-1.37 E.01574
G1 X135.002 Y135.169 E.03726
G1 X134.637 Y135.239 E.00525
G2 X130.6 Y132.157 I-5.626 J3.183 E.07363
G3 X131.259 Y130.644 I2.591 J.229 E.02369
G1 X132.345 Y129.715 E.02015
G2 X132.825 Y128.322 I-1.029 J-1.134 E.02169
G2 X132.171 Y126.929 I-2.956 J.537 E.02196
G1 X131.086 Y126 E.02015
G3 X130.606 Y124.607 I1.029 J-1.134 E.02169
G3 X131.259 Y123.214 I2.955 J.537 E.02196
G1 X132.345 Y122.285 E.02015
G2 X132.825 Y120.892 I-1.029 J-1.134 E.02169
G2 X131.963 Y119.32 I-2.548 J.375 E.02583
G3 X129.087 Y120.056 I-3.037 J-5.882 E.04224
G3 X128.456 Y121.356 I-2.865 J-.587 E.0206
G1 X127.371 Y122.285 E.02015
G2 X126.89 Y123.678 I1.029 J1.134 E.02169
G2 X127.544 Y125.071 I2.955 J-.537 E.02196
G1 X128.629 Y126 E.02015
G3 X129.11 Y127.393 I-1.029 J1.134 E.02169
G3 X128.456 Y128.786 I-2.955 J-.537 E.02196
G1 X127.371 Y129.715 E.02015
G2 X126.89 Y131.108 I1.029 J1.134 E.02169
G2 X127.297 Y132.158 I2.895 J-.518 E.01597
G2 X124.246 Y133.936 I1.544 J6.153 E.05048
G3 X123.279 Y132.966 I2.162 J-3.124 E.01944
G3 X123.829 Y130.644 I2.324 J-.676 E.03521
G1 X124.914 Y129.715 E.02015
G2 X125.394 Y128.322 I-1.029 J-1.134 E.02169
G2 X124.741 Y126.929 I-2.955 J.537 E.02196
G1 X123.655 Y126 E.02015
G3 X123.175 Y124.607 I1.029 J-1.134 E.02169
G3 X123.829 Y123.214 I2.955 J.537 E.02196
G1 X124.914 Y122.285 E.02015
G2 X125.394 Y120.892 I-1.029 J-1.134 E.02169
G2 X124.741 Y119.498 I-2.955 J.537 E.02196
G1 X123.655 Y118.57 E.02015
G3 X123.175 Y117.176 I1.029 J-1.134 E.02169
G1 X123.273 Y116.775 E.00582
G2 X124.323 Y118.145 I5.85 J-3.399 E.02441
; WIPE_START
G1 X123.941 Y117.739 E-.10583
G1 X123.273 Y116.775 E-.22282
G1 X123.209 Y117.038 E-.05136
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X134.508 Y115.192 Z3.76 F30000
G1 X134.865 Y115.133 Z3.76
G1 Z3.16
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.521117
G1 F12600
M204 S4000
G1 X134.9 Y114.813 E.00529
; LINE_WIDTH: 0.478339
G2 X134.937 Y114.469 I-6.325 J-.85 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y114.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y113.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.403915
G1 X134.954 Y112.847 E.00399
; LINE_WIDTH: 0.43957
G2 X134.935 Y112.507 I-6.289 J.182 E.00469
; LINE_WIDTH: 0.4799
G1 X134.9 Y112.187 E.00486
; LINE_WIDTH: 0.521132
G1 X134.865 Y111.867 E.00529
M204 S10000
G1 X134.639 Y111.471 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G1 X134.954 Y111.437 E.00417
G1 X134.954 Y109.448 E.0261
G3 X133.392 Y108.936 I1.342 J-6.732 E.02164
G1 X133.195 Y109.201 E.00433
G3 X134.619 Y111.414 I-4.363 J4.371 E.03482
M204 S10000
G1 X134.47 Y109.805 F30000
; LINE_WIDTH: 0.664848
G1 F9000
M204 S4000
G2 X134.48 Y109.927 I-.038 J.065 E.00693
; CHANGE_LAYER
; Z_HEIGHT: 3.24
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X134.47 Y109.945 E-.02308
G1 X134.389 Y109.945 E-.08923
G1 X134.348 Y109.875 E-.08923
G1 X134.389 Y109.805 E-.08923
G1 X134.47 Y109.805 E-.08923
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 39/105
; update layer progress
M73 L39
M991 S0 P38 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z3.76 I-1.696 J-.675 P1  F30000
G1 X123.389 Y137.652 Z3.76
G1 Z3.24
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.399 Y137.59 E.00089
G3 X123.699 Y136.483 I5.551 J.91 E.01621
G3 X128.88 Y132.875 I5.24 J2.001 E.09461
G3 X123.333 Y138.195 I.07 J5.625 E.37928
G1 X123.383 Y137.712 E.00686
M204 S250
G1 X123.804 Y137.697 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.819 Y137.659 E.00054
G3 X128.903 Y133.292 I5.139 J.841 E.0956
G3 X130.614 Y133.562 I.064 J5.148 E.02285
G3 X123.758 Y138.218 I-1.656 J4.937 E.30375
G1 X123.799 Y137.757 E.00608
; WIPE_START
M204 S4000
G1 X123.819 Y137.659 E-.01904
G1 X123.93 Y137.106 E-.10708
G1 X124.11 Y136.571 E-.10723
G1 X124.347 Y136.059 E-.10716
G1 X124.454 Y135.881 E-.0395
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.884 Y124.447 Z3.84 F30000
G1 X123.33 Y113.317 Z3.84
G1 Z3.24
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.333 Y113.195 E.00171
G3 X123.699 Y111.483 I5.617 J.305 E.02481
G3 X128.88 Y107.875 I5.24 J2.001 E.09461
G3 X123.333 Y113.805 I.07 J5.625 E.37068
G1 X123.33 Y113.377 E.00604
M204 S250
G1 X123.748 Y113.317 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.758 Y113.218 E.0013
G3 X128.903 Y108.292 I5.2 J.281 E.10299
G3 X130.614 Y108.562 I.064 J5.148 E.02285
G3 X123.758 Y113.782 I-1.656 J4.937 E.29636
G1 X123.749 Y113.377 E.00532
; WIPE_START
M204 S4000
G1 X123.758 Y113.218 E-.03009
G1 X123.809 Y112.657 E-.1071
G1 X123.93 Y112.106 E-.10716
G1 X124.11 Y111.571 E-.10723
G1 X124.173 Y111.436 E-.02841
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z3.84 F30000
G1 Z3.24
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.675 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.545 J-5.175 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.505 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.805 Y103.79 E.00105
G2 X135.397 Y108.668 I5.196 J-.29 E.09557
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.945 Y108.837 Z3.84 F30000
G1 Z3.24
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.578811
G1 F12600
M204 S4000
G3 X132.018 Y108.169 I187.834 J-261.481 E.02092
M204 S10000
G1 X130.83 Y107.703 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.517841
G1 F7200
M204 S4000
G2 X134.25 Y116.498 I-1.88 J5.794 E.44838
M204 S10000
G1 X134.925 Y115.731 F30000
; LINE_WIDTH: 0.485303
G1 F7200
M204 S4000
G1 X134.925 Y115.589 E.00216
G1 X134.659 Y115.56 E.00409
G3 X134.282 Y116.446 I-14.165 J-5.505 E.0147
G1 X134.397 Y116.354 E.00225
G3 X134.925 Y116.354 I.264 J.755 E.00821
G1 X134.925 Y115.791 E.0086
; WIPE_START
G1 X134.925 Y116.354 E-.10704
G1 X134.657 Y116.309 E-.05169
G1 X134.397 Y116.354 E-.05011
G1 X134.282 Y116.446 E-.02807
G1 X134.576 Y115.754 E-.14308
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X130.83 Y107.703 Z3.84 F30000
G1 Z3.24
G1 E.4 F1800
; LINE_WIDTH: 0.506658
G1 F7200
M204 S4000
G1 X131.133 Y107.845 E.00534
; LINE_WIDTH: 0.467856
G2 X131.565 Y108.044 I3.688 J-7.449 E.00698
G1 X131.739 Y107.809 E.00429
G1 X131.295 Y107.319 E.00971
G1 X131.036 Y107.636 E.00602
; LINE_WIDTH: 0.504063
G1 X130.887 Y107.684 E.00247
M204 S10000
G1 X130.235 Y105.133 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G3 X130.092 Y104.498 I2.952 J-.998 E.0092
G1 X129.013 Y104.498 E.01523
G3 X127.909 Y107.03 I-2.466 J.431 E.04127
G2 X123.245 Y110.27 I1.046 J6.481 E.08286
G3 X123.795 Y108.353 I2.496 J-.323 E.02893
G2 X125.19 Y106.959 I-4.474 J-5.875 E.0279
G2 X124.623 Y104.498 I-2.128 J-.806 E.03777
G1 X121.582 Y104.498 E.0429
G3 X120.998 Y106.612 I-2.65 J.405 E.03188
G1 X120.998 Y110.977 E.06158
G2 X121.474 Y111.603 I1.928 J-.971 E.01117
G3 X121.06 Y113.925 I-2.185 J.808 E.03489
G1 X120.998 Y114.042 E.00187
G1 X120.998 Y118.407 E.06158
G2 X121.474 Y119.034 I1.928 J-.971 E.01117
G3 X121.06 Y121.356 I-2.185 J.808 E.03489
G1 X120.998 Y121.473 E.00187
G1 X120.998 Y125.838 E.06158
G2 X121.474 Y126.464 I1.928 J-.971 E.01117
G3 X121.06 Y128.786 I-2.185 J.808 E.03489
G1 X120.998 Y128.903 E.00187
G1 X120.998 Y133.268 E.06158
G2 X121.474 Y133.895 I1.928 J-.971 E.01117
G3 X121.222 Y135.97 I-2.091 J.798 E.03068
G2 X121.632 Y137.65 I15.48 J-2.889 E.02442
M204 S10000
G1 X122.864 Y138.848 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.517012
G1 F7200
M204 S4000
G3 X134.273 Y135.539 I6.086 J-.338 E.26696
M204 S10000
G1 X134.925 Y135.638 F30000
; LINE_WIDTH: 0.486837
G1 F7200
M204 S4000
G1 X134.495 Y135.686 E.00663
G1 X134.329 Y135.633 E.00268
G3 X134.659 Y136.44 I-5.162 J2.584 E.01335
G1 X134.925 Y136.411 E.00411
G1 X134.925 Y135.698 E.0109
; WIPE_START
G1 X134.925 Y136.411 E-.13531
G1 X134.659 Y136.44 E-.05095
G1 X134.59 Y136.24 E-.04019
G1 X134.329 Y135.633 E-.12541
G1 X134.47 Y135.678 E-.02814
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.426 Y138.695 Z3.84 F30000
G1 X122.864 Y138.848 Z3.84
G1 Z3.24
G1 E.4 F1800
; LINE_WIDTH: 0.512026
M73 P66 R9
G1 F7200
M204 S4000
G1 X122.745 Y139.07 E.00406
G3 X122.337 Y139.242 I-.65 J-.975 E.00718
G1 X122.81 Y140.197 E.01719
G1 X122.946 Y140.427 E.00431
G1 X123.142 Y140.316 E.00364
G1 X122.941 Y139.499 E.01357
G2 X122.871 Y138.908 I-88.138 J10.084 E.0096
M204 S10000
G1 X123.234 Y140.796 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.586483
G1 F12600
M204 S4000
G1 X123.39 Y141.073 E.00589
; LINE_WIDTH: 0.55852
G1 X123.546 Y141.349 E.0056
; LINE_WIDTH: 0.532474
G2 X123.752 Y141.672 I6.092 J-3.654 E.00644
; LINE_WIDTH: 0.491039
G2 X124.774 Y142.928 I6.801 J-4.484 E.02505
G1 X124.865 Y143.018 E.00197
; LINE_WIDTH: 0.540603
G1 X125.237 Y143.361 E.00864
; LINE_WIDTH: 0.581732
G2 X125.629 Y143.686 I6.198 J-7.078 E.00937
M204 S10000
G1 X127.457 Y144.405 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.517662
G1 F7200
M204 S4000
G1 X128.278 Y144.558 E.01362
G2 X134.25 Y141.498 I.651 J-6.088 E.11587
M204 S10000
G1 X134.925 Y140.731 F30000
; LINE_WIDTH: 0.485299
G1 F7200
M204 S4000
G1 X134.925 Y140.589 E.00216
G1 X134.659 Y140.56 E.00409
G3 X134.282 Y141.446 I-14.129 J-5.49 E.0147
G1 X134.397 Y141.354 E.00225
G3 X134.925 Y141.354 I.264 J.755 E.00821
G1 X134.925 Y140.791 E.0086
; WIPE_START
G1 X134.925 Y141.354 E-.10705
G1 X134.657 Y141.309 E-.05169
G1 X134.397 Y141.354 E-.05011
G1 X134.282 Y141.446 E-.02807
G1 X134.576 Y140.754 E-.14308
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X127.457 Y144.405 Z3.84 F30000
G1 Z3.24
G1 E.4 F1800
; LINE_WIDTH: 0.511193
G1 F7200
M204 S4000
G1 X126.981 Y144.259 E.00802
; LINE_WIDTH: 0.480793
G1 X126.701 Y144.126 E.00469
; LINE_WIDTH: 0.440343
G1 X126.421 Y143.992 E.00428
; LINE_WIDTH: 0.412385
G1 X126.069 Y143.8 E.00517
G1 X125.865 Y144.047 E.00413
G1 X126.226 Y144.341 E.00601
; LINE_WIDTH: 0.440343
G1 X126.487 Y144.51 E.00428
; LINE_WIDTH: 0.494066
G3 X126.967 Y144.841 I-2.294 J3.834 E.00906
G1 X127.126 Y144.564 E.00497
; LINE_WIDTH: 0.509826
G1 X127.338 Y144.426 E.00407
G1 X127.398 Y144.415 E.00098
; WIPE_START
G1 X127.338 Y144.426 E-.07368
G1 X127.126 Y144.564 E-.30632
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X133.976 Y142.718 Z3.84 F30000
G1 Z3.24
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G3 X132.931 Y143.717 I-6.56 J-5.812 E.02043
G2 X132.62 Y144.112 I.281 J.542 E.00731
G3 X131.225 Y145.505 I-5.869 J-4.482 E.0279
G2 X130.688 Y146.821 I1.909 J1.547 E.02034
G2 X135.002 Y147.494 I4.324 J-13.551 E.06184
G2 X134.814 Y147.195 I-.247 J-.053 E.00551
G1 X134.453 Y146.434 E.01189
G3 X135.002 Y144.493 I1.632 J-.586 E.03037
G1 X135.002 Y142.761 E.02443
M204 S10000
G1 X134.865 Y140.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521116
G1 F12600
M204 S4000
G1 X134.9 Y139.813 E.00529
; LINE_WIDTH: 0.47834
G2 X134.937 Y139.469 I-6.322 J-.85 E.0052
; LINE_WIDTH: 0.438251
G1 X134.954 Y139.153 E.00435
; LINE_WIDTH: 0.391532
G2 X134.971 Y138.163 I-17.721 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y137.847 E.004
; LINE_WIDTH: 0.439585
G2 X134.935 Y137.507 I-6.296 J.183 E.00469
; LINE_WIDTH: 0.479903
G1 X134.9 Y137.187 E.00486
; LINE_WIDTH: 0.521133
G1 X134.865 Y136.867 E.00529
M204 S10000
G1 X133.456 Y118.272 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X134.537 Y116.927 I-4.959 J-5.094 E.02441
G2 X135.002 Y117.698 I2.662 J-1.078 E.01276
G1 X135.002 Y122.201 E.06354
G2 X134.635 Y124.607 I1.22 J1.417 E.03738
G2 X135.002 Y125.128 I1.236 J-.479 E.00908
G1 X135.002 Y129.632 E.06354
G2 X134.635 Y132.037 I1.22 J1.417 E.03738
G2 X135.002 Y132.559 I1.236 J-.479 E.00908
G1 X135.002 Y135.169 E.03682
G1 X134.637 Y135.239 E.00525
G2 X130.65 Y132.17 I-5.621 J3.179 E.0729
G3 X131.225 Y130.644 I2.501 J.07 E.02344
G2 X132.62 Y129.251 I-4.474 J-5.875 E.0279
G2 X132.205 Y126.929 I-2.185 J-.808 E.03489
G3 X130.81 Y125.536 I4.474 J-5.875 E.0279
G3 X131.225 Y123.214 I2.185 J-.808 E.03489
G2 X132.62 Y121.82 I-4.474 J-5.875 E.0279
G2 X131.994 Y119.304 I-2.13 J-.806 E.03892
G3 X129.049 Y120.058 I-3.075 J-5.879 E.04328
G3 X128.49 Y121.356 I-2.785 J-.429 E.02015
G2 X127.095 Y122.749 I4.474 J5.874 E.0279
G2 X127.51 Y125.071 I2.185 J.808 E.03489
G3 X128.905 Y126.464 I-4.474 J5.874 E.0279
G3 X128.49 Y128.786 I-2.185 J.808 E.03489
G2 X127.095 Y130.18 I4.474 J5.874 E.0279
G2 X127.286 Y132.161 I2.09 J.798 E.02909
G2 X124.278 Y133.902 I1.554 J6.151 E.04967
G3 X123.38 Y132.966 I3.026 J-3.803 E.01836
G3 X123.795 Y130.644 I2.185 J-.808 E.03489
G2 X125.19 Y129.251 I-4.474 J-5.875 E.0279
G2 X124.775 Y126.929 I-2.185 J-.808 E.03489
G3 X123.38 Y125.536 I4.474 J-5.875 E.0279
G3 X123.795 Y123.214 I2.185 J-.808 E.03489
G2 X125.19 Y121.82 I-4.474 J-5.875 E.0279
G2 X124.775 Y119.498 I-2.185 J-.808 E.03489
G3 X123.38 Y118.105 I4.474 J-5.875 E.0279
G3 X123.289 Y116.803 I1.824 J-.781 E.01877
G2 X124.345 Y118.168 I5.851 J-3.433 E.02441
; WIPE_START
G1 X123.941 Y117.739 E-.11191
G1 X123.289 Y116.803 E-.21674
G1 X123.238 Y117.068 E-.05134
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X134.532 Y115.189 Z3.84 F30000
G1 X134.865 Y115.133 Z3.84
G1 Z3.24
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.521115
G1 F12600
M204 S4000
G1 X134.9 Y114.813 E.00529
; LINE_WIDTH: 0.478339
G2 X134.937 Y114.469 I-6.314 J-.849 E.0052
; LINE_WIDTH: 0.438251
G1 X134.954 Y114.153 E.00435
; LINE_WIDTH: 0.391532
G2 X134.971 Y113.163 I-17.721 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y112.847 E.00399
; LINE_WIDTH: 0.439585
G2 X134.935 Y112.507 I-6.296 J.183 E.00469
; LINE_WIDTH: 0.479903
G1 X134.9 Y112.187 E.00486
; LINE_WIDTH: 0.521133
G1 X134.865 Y111.867 E.00529
M204 S10000
G1 X134.639 Y111.471 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G1 X134.954 Y111.437 E.00417
G1 X134.954 Y109.448 E.02611
G3 X133.392 Y108.936 I1.342 J-6.732 E.02164
G1 X133.195 Y109.201 E.00433
G3 X134.619 Y111.414 I-4.363 J4.371 E.03482
M204 S10000
G1 X134.47 Y109.805 F30000
; LINE_WIDTH: 0.664848
G1 F9000
M204 S4000
G2 X134.48 Y109.927 I-.038 J.065 E.00693
; CHANGE_LAYER
; Z_HEIGHT: 3.32
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X134.47 Y109.945 E-.02308
G1 X134.389 Y109.945 E-.08923
G1 X134.348 Y109.875 E-.08923
G1 X134.389 Y109.805 E-.08923
G1 X134.47 Y109.805 E-.08923
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 40/105
; update layer progress
M73 L40
M991 S0 P39 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z3.84 I-1.696 J-.675 P1  F30000
G1 X123.389 Y137.65 Z3.84
G1 Z3.32
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.407 Y137.591 E.00087
G3 X128.866 Y132.876 I5.551 J.909 E.11048
G3 X131.852 Y133.677 I.1 J5.596 E.0442
G3 X123.341 Y138.196 I-2.894 J4.823 E.33536
G1 X123.384 Y137.71 E.00688
M204 S250
G1 X123.805 Y137.695 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.82 Y137.659 E.00052
G3 X128.889 Y133.293 I5.138 J.84 E.09539
G3 X131.138 Y133.771 I.014 J5.463 E.03043
G3 X123.759 Y138.219 I-2.181 J4.727 E.29626
G1 X123.799 Y137.755 E.00611
; WIPE_START
M204 S4000
G1 X123.82 Y137.659 E-.01867
G1 X123.93 Y137.106 E-.10707
G1 X124.11 Y136.571 E-.10723
G1 X124.347 Y136.059 E-.10716
G1 X124.455 Y135.88 E-.03987
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.885 Y124.445 Z3.92 F30000
G1 X123.33 Y113.316 Z3.92
G1 Z3.32
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.341 Y113.196 E.0017
G3 X128.866 Y107.876 I5.617 J.304 E.11906
G3 X131.852 Y108.677 I.1 J5.595 E.0442
G3 X123.341 Y113.804 I-2.894 J4.823 E.32677
G1 X123.331 Y113.376 E.00605
M204 S250
G1 X123.748 Y113.316 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.759 Y113.219 E.00128
G3 X128.889 Y108.293 I5.198 J.28 E.10279
G3 X131.138 Y108.771 I.014 J5.463 E.03043
G3 X123.759 Y113.781 I-2.181 J4.727 E.28886
G1 X123.749 Y113.376 E.00533
; WIPE_START
M204 S4000
G1 X123.759 Y113.219 E-.02991
G1 X123.809 Y112.657 E-.1071
G1 X123.93 Y112.106 E-.10717
G1 X124.11 Y111.571 E-.10723
G1 X124.173 Y111.435 E-.0286
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z3.92 F30000
G1 Z3.32
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.675 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.545 J-5.175 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.805 Y103.797 E.00114
G2 X135.397 Y108.668 I5.196 J-.297 E.09548
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.945 Y108.837 Z3.92 F30000
G1 Z3.32
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.57881
G1 F12600
M204 S4000
G3 X132.018 Y108.169 I182.633 J-254.275 E.02092
M204 S10000
G1 X130.83 Y107.703 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.517906
G1 F7200
M204 S4000
G2 X134.25 Y116.498 I-1.881 J5.794 E.44854
M204 S10000
G1 X134.925 Y115.731 F30000
; LINE_WIDTH: 0.485294
G1 F7200
M204 S4000
G1 X134.925 Y115.589 E.00216
G1 X134.659 Y115.56 E.00409
G3 X134.282 Y116.446 I-14.124 J-5.488 E.0147
G1 X134.397 Y116.354 E.00225
G3 X134.925 Y116.354 I.264 J.755 E.00821
G1 X134.925 Y115.791 E.0086
; WIPE_START
G1 X134.925 Y116.354 E-.10704
G1 X134.657 Y116.309 E-.05169
G1 X134.397 Y116.354 E-.05011
G1 X134.282 Y116.446 E-.02807
G1 X134.576 Y115.754 E-.14309
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X130.83 Y107.703 Z3.92 F30000
G1 Z3.32
G1 E.4 F1800
; LINE_WIDTH: 0.506661
G1 F7200
M204 S4000
G1 X131.133 Y107.845 E.00534
; LINE_WIDTH: 0.467865
G2 X131.565 Y108.044 I3.688 J-7.449 E.00698
G1 X131.739 Y107.809 E.00429
G1 X131.295 Y107.319 E.00971
G1 X131.036 Y107.636 E.00602
; LINE_WIDTH: 0.504068
G1 X130.887 Y107.684 E.00247
M204 S10000
G1 X130.216 Y105.062 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G3 X130.092 Y104.498 I2.623 J-.871 E.00816
G1 X128.939 Y104.498 E.01627
G3 X128.045 Y107.007 I-2.437 J.545 E.03965
G2 X123.29 Y110.196 I.914 J6.502 E.08358
G3 X124.187 Y107.888 I2.576 J-.327 E.03641
G2 X125.279 Y106.495 I-1.702 J-2.459 E.02535
G2 X124.682 Y104.498 I-2.472 J-.349 E.03033
G1 X121.509 Y104.498 E.04477
G3 X120.998 Y106.601 I-2.214 J.576 E.0318
G1 X120.998 Y111.15 E.06418
G3 X121.373 Y113.461 I-1.346 J1.404 E.03545
G3 X120.998 Y114.031 I-1.551 J-.611 E.00969
G1 X120.998 Y118.58 E.06418
G3 X121.373 Y120.892 I-1.346 J1.404 E.03545
G3 X120.998 Y121.462 I-1.551 J-.611 E.00969
G1 X120.998 Y126.011 E.06418
G3 X121.373 Y128.322 I-1.346 J1.404 E.03545
G3 X120.998 Y128.892 I-1.551 J-.611 E.00969
G1 X120.998 Y133.441 E.06418
G3 X121.226 Y135.997 I-1.406 J1.414 E.03933
G2 X121.64 Y137.677 I15.971 J-3.044 E.02442
M204 S10000
G1 X122.864 Y138.848 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.517008
G1 F7200
M204 S4000
G3 X128.851 Y132.41 I6.102 J-.329 E.15987
G3 X134.273 Y135.539 I.114 J6.065 E.10717
M204 S10000
G1 X134.925 Y135.638 F30000
; LINE_WIDTH: 0.486834
G1 F7200
M204 S4000
G1 X134.495 Y135.686 E.00663
G1 X134.329 Y135.633 E.00268
G3 X134.659 Y136.44 I-5.165 J2.585 E.01335
G1 X134.925 Y136.411 E.00411
G1 X134.925 Y135.698 E.0109
; WIPE_START
G1 X134.925 Y136.411 E-.1353
G1 X134.659 Y136.44 E-.05095
G1 X134.59 Y136.24 E-.04017
G1 X134.329 Y135.633 E-.12542
G1 X134.47 Y135.678 E-.02815
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.426 Y138.695 Z3.92 F30000
G1 X122.864 Y138.848 Z3.92
G1 Z3.32
G1 E.4 F1800
; LINE_WIDTH: 0.512034
G1 F7200
M204 S4000
G1 X122.745 Y139.07 E.00406
G3 X122.337 Y139.242 I-.65 J-.975 E.00718
G1 X122.81 Y140.197 E.01719
G1 X122.946 Y140.427 E.00431
G1 X123.142 Y140.316 E.00364
G1 X122.941 Y139.499 E.01357
G2 X122.871 Y138.908 I-88.019 J10.07 E.0096
M204 S10000
G1 X123.234 Y140.796 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.586466
G1 F12600
M204 S4000
G1 X123.39 Y141.073 E.00589
; LINE_WIDTH: 0.558504
G1 X123.546 Y141.349 E.0056
; LINE_WIDTH: 0.53247
G2 X123.752 Y141.672 I6.072 J-3.641 E.00644
; LINE_WIDTH: 0.491036
G2 X124.774 Y142.928 I6.799 J-4.483 E.02505
G1 X124.865 Y143.018 E.00197
; LINE_WIDTH: 0.540595
G1 X125.237 Y143.361 E.00864
; LINE_WIDTH: 0.581717
G2 X125.629 Y143.686 I6.216 J-7.099 E.00938
M204 S10000
G1 X127.457 Y144.405 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.517667
G1 F7200
M204 S4000
G1 X128.278 Y144.558 E.01362
G2 X134.25 Y141.498 I.651 J-6.088 E.11587
M204 S10000
G1 X134.925 Y140.731 F30000
; LINE_WIDTH: 0.485299
G1 F7200
M204 S4000
G1 X134.925 Y140.589 E.00216
G1 X134.659 Y140.56 E.00409
G3 X134.282 Y141.446 I-14.129 J-5.49 E.0147
G1 X134.397 Y141.354 E.00225
G3 X134.925 Y141.354 I.264 J.755 E.00821
G1 X134.925 Y140.791 E.0086
; WIPE_START
G1 X134.925 Y141.354 E-.10704
G1 X134.657 Y141.309 E-.05169
G1 X134.397 Y141.354 E-.05011
G1 X134.282 Y141.446 E-.02807
G1 X134.576 Y140.754 E-.14308
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X127.457 Y144.405 Z3.92 F30000
G1 Z3.32
G1 E.4 F1800
; LINE_WIDTH: 0.511203
G1 F7200
M204 S4000
G1 X126.981 Y144.259 E.00802
; LINE_WIDTH: 0.480793
G1 X126.701 Y144.126 E.00469
; LINE_WIDTH: 0.440343
G1 X126.421 Y143.992 E.00428
; LINE_WIDTH: 0.412378
G1 X126.069 Y143.8 E.00517
G1 X125.865 Y144.047 E.00413
G1 X126.227 Y144.341 E.00601
; LINE_WIDTH: 0.440343
G1 X126.487 Y144.51 E.00428
; LINE_WIDTH: 0.494066
G3 X126.967 Y144.841 I-2.293 J3.833 E.00906
G1 X127.126 Y144.564 E.00497
; LINE_WIDTH: 0.509838
G1 X127.338 Y144.426 E.00407
G1 X127.398 Y144.415 E.00098
; WIPE_START
G1 X127.338 Y144.426 E-.07369
G1 X127.126 Y144.564 E-.30631
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X133.891 Y142.814 Z3.92 F30000
G1 Z3.32
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G3 X132.591 Y143.95 I-5.121 J-4.551 E.02441
G3 X131.617 Y145.041 I-2.984 J-1.683 E.02079
G2 X130.723 Y146.831 I1.635 J1.935 E.02902
G2 X135.002 Y147.494 I4.285 J-13.52 E.06133
G1 X134.789 Y147.195 E.00518
G1 X134.468 Y146.434 E.01165
G3 X135.002 Y144.587 I1.774 J-.488 E.02854
G1 X135.002 Y142.856 E.02443
M204 S10000
G1 X134.865 Y140.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521104
G1 F12600
M204 S4000
G1 X134.9 Y139.813 E.00529
; LINE_WIDTH: 0.478322
G2 X134.937 Y139.469 I-6.309 J-.848 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y139.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y138.164 I-17.73 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y137.847 E.004
; LINE_WIDTH: 0.439585
G2 X134.935 Y137.507 I-6.296 J.183 E.00469
; LINE_WIDTH: 0.479898
G1 X134.9 Y137.187 E.00486
; LINE_WIDTH: 0.521118
G1 X134.865 Y136.867 E.00529
M204 S10000
G1 X133.46 Y118.268 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X134.54 Y116.922 I-4.962 J-5.088 E.02441
G2 X135.002 Y117.746 I2.562 J-.893 E.01341
G1 X135.002 Y122.295 E.06418
G2 X134.627 Y124.607 I1.346 J1.404 E.03545
G2 X135.002 Y125.177 I1.551 J-.611 E.00969
G1 X135.002 Y129.726 E.06418
G2 X134.627 Y132.037 I1.346 J1.404 E.03545
G2 X135.002 Y132.607 I1.551 J-.611 E.00969
G1 X135.002 Y135.169 E.03613
G1 X134.637 Y135.239 E.00525
G2 X130.698 Y132.184 I-5.618 J3.177 E.0722
G3 X131.617 Y130.18 I2.61 J-.016 E.03211
G2 X132.709 Y128.786 I-1.703 J-2.459 E.02535
G2 X131.813 Y126.464 I-2.578 J-.339 E.03661
G3 X130.721 Y125.071 I1.702 J-2.459 E.02535
G3 X131.617 Y122.749 I2.578 J-.339 E.03661
G2 X132.709 Y121.356 I-1.703 J-2.459 E.02535
G2 X132.04 Y119.279 I-2.471 J-.349 E.03186
G3 X129.014 Y120.06 I-3.128 J-5.871 E.04449
G3 X128.098 Y121.82 I-2.637 J-.254 E.0287
G2 X127.006 Y123.214 I1.702 J2.459 E.02535
G2 X127.902 Y125.536 I2.578 J.339 E.03661
G3 X128.994 Y126.929 I-1.703 J2.459 E.02535
G3 X128.098 Y129.251 I-2.578 J.339 E.03661
G2 X127.006 Y130.644 I1.702 J2.459 E.02535
G2 X127.273 Y132.164 I2.207 J.396 E.02223
G2 X124.33 Y133.848 I1.572 J6.161 E.04841
G3 X123.291 Y132.502 I1.677 J-2.369 E.02435
G3 X124.187 Y130.18 I2.578 J-.339 E.03661
G2 X125.279 Y128.786 I-1.702 J-2.459 E.02535
G2 X124.383 Y126.464 I-2.578 J-.339 E.03661
G3 X123.291 Y125.071 I1.702 J-2.459 E.02535
G3 X124.187 Y122.749 I2.578 J-.339 E.03661
G2 X125.279 Y121.356 I-1.702 J-2.459 E.02535
G2 X124.383 Y119.034 I-2.578 J-.339 E.03661
G3 X123.291 Y117.641 I1.702 J-2.459 E.02535
G3 X123.306 Y116.83 I1.87 J-.372 E.01153
G3 X122.624 Y115.244 I5.251 J-3.198 E.02443
; WIPE_START
G1 X122.858 Y115.94 E-.13951
G1 X123.306 Y116.83 E-.1892
G1 X123.268 Y117.097 E-.05129
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X134.556 Y115.186 Z3.92 F30000
G1 X134.865 Y115.133 Z3.92
G1 Z3.32
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.521104
G1 F12600
M204 S4000
G1 X134.9 Y114.813 E.00529
; LINE_WIDTH: 0.478322
G2 X134.937 Y114.469 I-6.309 J-.849 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y114.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y113.164 I-17.73 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y112.847 E.004
; LINE_WIDTH: 0.439585
G2 X134.935 Y112.507 I-6.296 J.183 E.00469
; LINE_WIDTH: 0.479898
G1 X134.9 Y112.187 E.00486
; LINE_WIDTH: 0.521118
G1 X134.865 Y111.867 E.00529
M204 S10000
G1 X134.639 Y111.471 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G1 X134.954 Y111.437 E.00417
G1 X134.954 Y109.448 E.02611
G3 X133.392 Y108.936 I1.342 J-6.73 E.02164
G1 X133.195 Y109.201 E.00433
G3 X134.619 Y111.414 I-4.363 J4.371 E.03482
M204 S10000
G1 X134.47 Y109.805 F30000
; LINE_WIDTH: 0.664828
G1 F9000
M204 S4000
G2 X134.48 Y109.927 I-.038 J.065 E.00693
; CHANGE_LAYER
; Z_HEIGHT: 3.4
; LAYER_HEIGHT: 0.0800002
; WIPE_START
G1 F9000
G1 X134.47 Y109.945 E-.02309
G1 X134.389 Y109.945 E-.08923
G1 X134.348 Y109.875 E-.08923
G1 X134.389 Y109.805 E-.08923
G1 X134.47 Y109.805 E-.08922
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 41/105
; update layer progress
M73 L41
M991 S0 P40 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z3.92 I-1.696 J-.675 P1  F30000
G1 X123.389 Y137.648 Z3.92
G1 Z3.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.406 Y137.591 E.00084
G3 X128.851 Y132.877 I5.551 J.91 E.11028
G3 X132.357 Y134.019 I.072 J5.727 E.05295
G3 X123.34 Y138.196 I-3.4 J4.482 E.32681
M73 P67 R9
G1 X123.384 Y137.708 E.00691
M204 S250
G1 X123.805 Y137.693 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.82 Y137.659 E.00049
G3 X128.874 Y133.294 I5.138 J.84 E.0952
G3 X131.636 Y134.035 I.09 J5.18 E.03805
G3 X123.759 Y138.218 I-2.679 J4.464 E.28886
G1 X123.8 Y137.753 E.00613
; WIPE_START
M204 S4000
G1 X123.82 Y137.659 E-.0183
G1 X123.93 Y137.106 E-.10707
G1 X124.11 Y136.571 E-.10723
G1 X124.347 Y136.059 E-.10716
G1 X124.456 Y135.878 E-.04023
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.885 Y124.444 Z4 F30000
G1 X123.33 Y113.315 Z4
G1 Z3.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.34 Y113.196 E.00168
G3 X128.851 Y107.877 I5.617 J.305 E.11887
G3 X132.357 Y109.019 I.072 J5.727 E.05295
G3 X123.34 Y113.804 I-3.4 J4.482 E.31822
G1 X123.331 Y113.375 E.00606
M204 S250
G1 X123.748 Y113.315 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.759 Y113.218 E.00127
G3 X128.874 Y108.294 I5.198 J.281 E.10259
G3 X131.636 Y109.035 I.09 J5.18 E.03805
G3 X123.759 Y113.781 I-2.679 J4.464 E.28146
G1 X123.749 Y113.375 E.00534
; WIPE_START
M204 S4000
G1 X123.759 Y113.218 E-.02972
G1 X123.809 Y112.657 E-.1071
G1 X123.93 Y112.106 E-.10717
G1 X124.11 Y111.571 E-.10723
G1 X124.174 Y111.434 E-.02879
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z4 F30000
G1 Z3.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.675 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.545 J-5.175 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.505 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.806 Y103.804 E.00123
G2 X135.397 Y108.668 I5.195 J-.304 E.09539
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.945 Y108.837 Z4 F30000
G1 Z3.4
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.578809
G1 F12600
M204 S4000
G3 X132.018 Y108.169 I190.878 J-265.666 E.02092
M204 S10000
G1 X130.83 Y107.703 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.51796
G1 F7200
M204 S4000
G2 X134.25 Y116.498 I-1.881 J5.794 E.44859
M204 S10000
G1 X134.925 Y115.731 F30000
; LINE_WIDTH: 0.485287
G1 F7200
M204 S4000
G1 X134.925 Y115.589 E.00216
G1 X134.659 Y115.56 E.00409
G3 X134.282 Y116.446 I-14.1 J-5.477 E.0147
G1 X134.397 Y116.354 E.00225
G3 X134.925 Y116.354 I.264 J.755 E.00821
G1 X134.925 Y115.791 E.0086
; WIPE_START
G1 X134.925 Y116.354 E-.10704
G1 X134.657 Y116.309 E-.05169
G1 X134.397 Y116.354 E-.05011
G1 X134.282 Y116.446 E-.02807
G1 X134.576 Y115.753 E-.14309
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X130.83 Y107.703 Z4 F30000
G1 Z3.4
G1 E.4 F1800
; LINE_WIDTH: 0.506658
G1 F7200
M204 S4000
G1 X131.133 Y107.845 E.00534
; LINE_WIDTH: 0.467856
G2 X131.565 Y108.044 I3.689 J-7.45 E.00698
G1 X131.739 Y107.809 E.00429
G1 X131.295 Y107.319 E.00971
G1 X131.036 Y107.636 E.00602
; LINE_WIDTH: 0.504063
G1 X130.887 Y107.684 E.00247
M204 S10000
G1 X130.198 Y104.996 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G3 X130.092 Y104.498 I2.318 J-.754 E.0072
G1 X128.871 Y104.498 E.01723
G3 X128.131 Y106.993 I-2.318 J.67 E.03879
G2 X123.339 Y110.114 I.836 J6.522 E.08345
G3 X124.118 Y107.888 I2.462 J-.388 E.03465
G2 X125.218 Y106.495 I-2.119 J-2.803 E.02531
G2 X124.729 Y104.498 I-2.373 J-.477 E.02996
G1 X121.441 Y104.498 E.04639
G3 X120.998 Y106.653 I-2.114 J.689 E.03246
G1 X120.998 Y111.257 E.06496
G3 X121.383 Y113.461 I-1.415 J1.383 E.03355
G3 X120.998 Y114.083 I-1.642 J-.587 E.0104
G1 X120.998 Y118.687 E.06496
G3 X121.383 Y120.892 I-1.415 J1.383 E.03355
G3 X120.998 Y121.514 I-1.642 J-.587 E.0104
G1 X120.998 Y126.118 E.06496
G3 X121.383 Y128.322 I-1.415 J1.383 E.03355
G3 X120.998 Y128.944 I-1.642 J-.587 E.0104
G2 X121 Y133.551 I73.29 J2.27 E.065
G3 X121.232 Y136.033 I-1.458 J1.388 E.03792
G2 X121.65 Y137.712 I16.763 J-3.284 E.02442
M204 S10000
G1 X122.864 Y138.848 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.517005
G1 F7200
M204 S4000
G3 X124.296 Y134.565 I6.212 J-.304 E.07531
G3 X133.132 Y134.066 I4.656 J3.963 E.16121
G3 X134.273 Y135.539 I-4.68 J4.802 E.03046
M204 S10000
G1 X134.925 Y135.638 F30000
; LINE_WIDTH: 0.486831
G1 F7200
M204 S4000
G1 X134.495 Y135.686 E.00663
G1 X134.329 Y135.633 E.00267
G3 X134.659 Y136.44 I-5.166 J2.586 E.01335
G1 X134.925 Y136.411 E.00411
G1 X134.925 Y135.698 E.0109
; WIPE_START
G1 X134.925 Y136.411 E-.1353
G1 X134.659 Y136.44 E-.05096
G1 X134.59 Y136.24 E-.04019
G1 X134.329 Y135.633 E-.1254
G1 X134.47 Y135.678 E-.02815
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.426 Y138.695 Z4 F30000
G1 X122.864 Y138.848 Z4
G1 Z3.4
G1 E.4 F1800
; LINE_WIDTH: 0.512034
G1 F7200
M204 S4000
G1 X122.745 Y139.07 E.00406
G3 X122.337 Y139.242 I-.65 J-.975 E.00718
G1 X122.81 Y140.197 E.01719
G1 X122.946 Y140.427 E.00431
G1 X123.142 Y140.316 E.00364
G1 X122.941 Y139.499 E.01357
G2 X122.871 Y138.908 I-88.019 J10.07 E.0096
M204 S10000
G1 X123.234 Y140.796 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.586467
G1 F12600
M204 S4000
G1 X123.39 Y141.072 E.00589
; LINE_WIDTH: 0.558504
G1 X123.546 Y141.349 E.0056
; LINE_WIDTH: 0.532466
G2 X123.752 Y141.672 I6.115 J-3.669 E.00644
; LINE_WIDTH: 0.491034
G2 X124.774 Y142.928 I6.799 J-4.483 E.02505
G1 X124.865 Y143.018 E.00197
; LINE_WIDTH: 0.540587
G1 X125.237 Y143.361 E.00864
; LINE_WIDTH: 0.581704
G2 X125.629 Y143.686 I6.153 J-7.024 E.00937
M204 S10000
M73 P67 R8
G1 X127.457 Y144.405 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.51766
G1 F7200
M204 S4000
G1 X128.278 Y144.558 E.01362
G2 X134.25 Y141.498 I.651 J-6.088 E.11587
M204 S10000
G1 X134.925 Y140.731 F30000
; LINE_WIDTH: 0.485287
G1 F7200
M204 S4000
G1 X134.925 Y140.589 E.00216
G1 X134.659 Y140.56 E.00409
G3 X134.282 Y141.446 I-14.112 J-5.483 E.0147
G1 X134.397 Y141.354 E.00225
G3 X134.925 Y141.354 I.264 J.755 E.00821
G1 X134.925 Y140.791 E.0086
; WIPE_START
G1 X134.925 Y141.354 E-.10704
G1 X134.657 Y141.309 E-.05169
G1 X134.397 Y141.354 E-.05011
G1 X134.282 Y141.446 E-.02807
G1 X134.576 Y140.754 E-.14308
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X127.457 Y144.405 Z4 F30000
G1 Z3.4
G1 E.4 F1800
; LINE_WIDTH: 0.511193
G1 F7200
M204 S4000
G1 X126.981 Y144.259 E.00802
; LINE_WIDTH: 0.480793
G1 X126.701 Y144.126 E.00469
; LINE_WIDTH: 0.440343
G1 X126.421 Y143.992 E.00428
; LINE_WIDTH: 0.412385
G1 X126.069 Y143.8 E.00517
G1 X125.865 Y144.047 E.00413
G1 X126.227 Y144.341 E.00601
; LINE_WIDTH: 0.440343
G1 X126.487 Y144.51 E.00428
; LINE_WIDTH: 0.494066
G3 X126.967 Y144.841 I-2.293 J3.833 E.00906
G1 X127.126 Y144.564 E.00497
; LINE_WIDTH: 0.509826
G1 X127.338 Y144.426 E.00407
G1 X127.398 Y144.415 E.00098
; WIPE_START
G1 X127.338 Y144.426 E-.0737
G1 X127.126 Y144.564 E-.3063
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X133.799 Y142.911 Z4 F30000
G1 Z3.4
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G3 X132.481 Y144.024 I-4.995 J-4.579 E.02441
G3 X131.549 Y145.041 I-4.022 J-2.753 E.01952
G2 X130.755 Y146.84 I1.63 J1.793 E.02857
G2 X135.002 Y147.494 I4.25 J-13.496 E.06085
G1 X134.761 Y147.195 E.00541
G1 X134.48 Y146.434 E.01145
G3 X135.002 Y144.694 I1.824 J-.401 E.02676
G1 X135.002 Y142.963 E.02443
M204 S10000
G1 X134.865 Y140.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521117
G1 F12600
M204 S4000
G1 X134.9 Y139.813 E.00529
; LINE_WIDTH: 0.478339
G2 X134.937 Y139.469 I-6.323 J-.85 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y139.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y138.164 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y137.847 E.004
; LINE_WIDTH: 0.439585
G2 X134.935 Y137.507 I-6.296 J.183 E.00469
; LINE_WIDTH: 0.479898
G1 X134.9 Y137.187 E.00486
; LINE_WIDTH: 0.521118
G1 X134.865 Y136.867 E.00529
M204 S10000
G1 X133.462 Y118.266 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X134.541 Y116.92 I-4.963 J-5.086 E.02441
G2 X135.002 Y117.798 I2.412 J-.705 E.01409
G1 X135.002 Y122.403 E.06496
G2 X134.617 Y124.607 I1.415 J1.383 E.03355
G2 X135.002 Y125.229 I1.642 J-.587 E.0104
G1 X135.002 Y129.833 E.06496
G2 X134.617 Y132.037 I1.415 J1.383 E.03355
G2 X135.002 Y132.659 I1.642 J-.587 E.0104
G1 X135.002 Y135.169 E.0354
G1 X134.637 Y135.239 E.00525
G2 X130.743 Y132.196 I-5.617 J3.176 E.07154
G3 X131.549 Y130.18 I2.505 J-.168 E.03168
G2 X132.648 Y128.786 I-2.119 J-2.803 E.02531
G2 X131.882 Y126.464 I-2.467 J-.473 E.03603
G3 X130.782 Y125.071 I2.119 J-2.803 E.02531
G3 X131.549 Y122.749 I2.467 J-.473 E.03603
G2 X132.648 Y121.356 I-2.119 J-2.803 E.02531
G2 X132.075 Y119.26 I-2.372 J-.477 E.03178
G3 X128.984 Y120.061 I-3.171 J-5.874 E.0455
G3 X128.167 Y121.82 I-2.533 J-.107 E.02808
G2 X127.067 Y123.214 I2.119 J2.803 E.02531
G2 X127.833 Y125.536 I2.467 J.473 E.03603
G3 X128.933 Y126.929 I-2.119 J2.803 E.02531
G3 X128.167 Y129.251 I-2.467 J.473 E.03603
G2 X127.067 Y130.644 I2.119 J2.803 E.02531
G2 X127.257 Y132.169 I2.126 J.509 E.02215
G2 X124.364 Y133.812 I1.593 J6.173 E.0475
G3 X123.352 Y132.502 I2.053 J-2.631 E.02361
G3 X124.118 Y130.18 I2.467 J-.473 E.03603
G2 X125.218 Y128.786 I-2.119 J-2.803 E.02531
G2 X124.451 Y126.464 I-2.467 J-.473 E.03603
G3 X123.352 Y125.071 I2.119 J-2.803 E.02531
G3 X124.118 Y122.749 I2.467 J-.473 E.03603
G2 X125.218 Y121.356 I-2.119 J-2.803 E.02531
G2 X124.451 Y119.034 I-2.467 J-.473 E.03603
G3 X123.352 Y117.641 I2.119 J-2.803 E.02531
G3 X123.321 Y116.856 I1.747 J-.46 E.01117
G3 X122.632 Y115.274 I5.996 J-3.553 E.02441
; WIPE_START
G1 X122.858 Y115.94 E-.13369
G1 X123.321 Y116.856 E-.19501
G1 X123.297 Y117.125 E-.0513
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X134.58 Y115.182 Z4 F30000
G1 X134.865 Y115.133 Z4
G1 Z3.4
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.521117
G1 F12600
M204 S4000
G1 X134.9 Y114.813 E.00529
; LINE_WIDTH: 0.478339
G2 X134.937 Y114.469 I-6.324 J-.85 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y114.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y113.164 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y112.847 E.004
; LINE_WIDTH: 0.439585
G2 X134.935 Y112.507 I-6.296 J.183 E.00469
; LINE_WIDTH: 0.479898
G1 X134.9 Y112.187 E.00486
; LINE_WIDTH: 0.521118
G1 X134.865 Y111.867 E.00529
M204 S10000
G1 X134.639 Y111.471 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G1 X134.954 Y111.437 E.00417
G1 X134.954 Y109.448 E.02611
G3 X133.392 Y108.936 I1.342 J-6.731 E.02164
G1 X133.195 Y109.201 E.00433
G3 X134.619 Y111.414 I-4.362 J4.371 E.03482
M204 S10000
G1 X134.47 Y109.805 F30000
; LINE_WIDTH: 0.664828
G1 F9000
M204 S4000
G2 X134.48 Y109.927 I-.038 J.065 E.00693
; CHANGE_LAYER
; Z_HEIGHT: 3.48
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X134.47 Y109.945 E-.02309
G1 X134.389 Y109.945 E-.08923
G1 X134.348 Y109.875 E-.08923
G1 X134.389 Y109.805 E-.08923
G1 X134.47 Y109.805 E-.08922
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 42/105
; update layer progress
M73 L42
M991 S0 P41 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z4 I-1.696 J-.675 P1  F30000
G1 X123.39 Y137.646 Z4
G1 Z3.48
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.406 Y137.591 E.00081
G3 X128.837 Y132.877 I5.551 J.91 E.11007
G3 X132.821 Y134.414 I.126 J5.608 E.0618
G3 X123.34 Y138.196 I-3.864 J4.088 E.3182
G1 X123.384 Y137.706 E.00694
M204 S250
G1 X123.805 Y137.691 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.82 Y137.659 E.00047
G3 X128.86 Y133.295 I5.138 J.842 E.095
G3 X131.636 Y134.035 I.106 J5.176 E.03824
G3 X123.759 Y138.218 I-2.679 J4.465 E.28893
G1 X123.8 Y137.751 E.00616
; WIPE_START
M204 S4000
G1 X123.82 Y137.659 E-.01794
G1 X123.93 Y137.106 E-.10707
G1 X124.11 Y136.571 E-.10723
G1 X124.347 Y136.059 E-.10716
G1 X124.457 Y135.876 E-.0406
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.886 Y124.442 Z4.08 F30000
G1 X123.33 Y113.314 Z4.08
G1 Z3.48
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.34 Y113.196 E.00167
G3 X128.837 Y107.877 I5.617 J.306 E.11866
G3 X132.821 Y109.414 I.126 J5.608 E.0618
G3 X123.34 Y113.804 I-3.864 J4.088 E.30961
G1 X123.331 Y113.374 E.00608
M204 S250
G1 X123.748 Y113.314 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.759 Y113.218 E.00126
G3 X128.86 Y108.295 I5.199 J.282 E.10239
G3 X131.636 Y109.035 I.106 J5.175 E.03824
G3 X123.759 Y113.781 I-2.679 J4.465 E.28153
G1 X123.749 Y113.374 E.00536
; WIPE_START
M204 S4000
G1 X123.759 Y113.218 E-.02954
G1 X123.809 Y112.657 E-.1071
G1 X123.93 Y112.106 E-.10717
G1 X124.11 Y111.571 E-.10723
G1 X124.174 Y111.433 E-.02897
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z4.08 F30000
G1 Z3.48
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.17 E.09837
M204 S250
G1 X135.456 Y108.675 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.545 J-5.176 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.806 Y103.811 E.00132
G2 X135.397 Y108.668 I5.195 J-.311 E.09529
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.945 Y108.837 Z4.08 F30000
G1 Z3.48
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.578814
G1 F12600
M204 S4000
G3 X132.018 Y108.169 I186.778 J-260.004 E.02092
M204 S10000
G1 X130.83 Y107.703 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.518529
G1 F7200
M204 S4000
G2 X134.25 Y116.498 I-1.881 J5.794 E.4491
M204 S10000
G1 X134.925 Y115.731 F30000
; LINE_WIDTH: 0.485287
G1 F7200
M204 S4000
G1 X134.925 Y115.589 E.00216
G1 X134.659 Y115.56 E.00409
G3 X134.282 Y116.446 I-14.1 J-5.477 E.0147
G1 X134.397 Y116.354 E.00225
G3 X134.925 Y116.354 I.264 J.755 E.00821
G1 X134.925 Y115.791 E.0086
; WIPE_START
G1 X134.925 Y116.354 E-.10704
G1 X134.657 Y116.309 E-.05169
G1 X134.397 Y116.354 E-.05011
G1 X134.282 Y116.446 E-.02807
G1 X134.576 Y115.753 E-.14309
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X130.83 Y107.703 Z4.08 F30000
G1 Z3.48
G1 E.4 F1800
; LINE_WIDTH: 0.506643
G1 F7200
M204 S4000
G1 X131.133 Y107.845 E.00534
; LINE_WIDTH: 0.467854
G2 X131.565 Y108.044 I3.684 J-7.439 E.00698
G1 X131.739 Y107.809 E.00429
G1 X131.295 Y107.319 E.00971
G1 X131.036 Y107.636 E.00602
; LINE_WIDTH: 0.504048
G1 X130.887 Y107.684 E.00247
M204 S10000
G1 X130.182 Y104.934 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G3 X130.092 Y104.498 I2.032 J-.645 E.0063
G1 X128.807 Y104.498 E.01813
G3 X128.213 Y106.98 I-2.21 J.783 E.03807
G2 X123.379 Y110.047 I.767 J6.55 E.08355
G3 X124.051 Y107.888 I2.366 J-.448 E.03321
G2 X125.161 Y106.495 I-2.631 J-3.235 E.02533
G2 X124.776 Y104.498 I-2.282 J-.596 E.02966
G1 X121.377 Y104.498 E.04796
G3 X120.998 Y106.714 I-2.031 J.793 E.03332
G1 X120.998 Y111.354 E.06547
G3 X120.998 Y114.144 I-1.603 J1.395 E.04294
G1 X120.998 Y118.785 E.06547
G3 X120.998 Y121.575 I-1.603 J1.395 E.04294
G1 X120.998 Y126.215 E.06547
G3 X120.998 Y129.005 I-1.603 J1.395 E.04294
G2 X121.003 Y133.652 I73.884 J2.239 E.06556
G3 X121.246 Y136.124 I-1.55 J1.4 E.03753
G2 X121.663 Y137.755 I13.175 J-2.494 E.02377
M204 S10000
G1 X122.864 Y138.848 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.517005
G1 F7200
M204 S4000
G3 X124.296 Y134.565 I6.211 J-.305 E.07531
G3 X133.132 Y134.066 I4.656 J3.963 E.16121
G3 X134.273 Y135.539 I-4.68 J4.802 E.03046
M204 S10000
G1 X134.925 Y135.638 F30000
; LINE_WIDTH: 0.486831
G1 F7200
M204 S4000
G1 X134.495 Y135.686 E.00663
G1 X134.329 Y135.633 E.00267
G3 X134.659 Y136.44 I-5.164 J2.585 E.01335
G1 X134.925 Y136.411 E.00411
G1 X134.925 Y135.698 E.0109
; WIPE_START
G1 X134.925 Y136.411 E-.13531
G1 X134.659 Y136.44 E-.05095
G1 X134.59 Y136.24 E-.04017
G1 X134.329 Y135.633 E-.12542
G1 X134.47 Y135.678 E-.02815
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.426 Y138.695 Z4.08 F30000
G1 X122.864 Y138.848 Z4.08
G1 Z3.48
G1 E.4 F1800
; LINE_WIDTH: 0.512026
G1 F7200
M204 S4000
G1 X122.745 Y139.07 E.00406
G3 X122.337 Y139.242 I-.65 J-.975 E.00718
G1 X122.81 Y140.197 E.01719
G1 X122.946 Y140.427 E.00431
G1 X123.142 Y140.316 E.00364
G1 X122.941 Y139.499 E.01357
G2 X122.871 Y138.908 I-87.621 J10.022 E.0096
M204 S10000
G1 X123.234 Y140.796 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.586467
G1 F12600
M204 S4000
G1 X123.39 Y141.072 E.00589
; LINE_WIDTH: 0.558504
G1 X123.546 Y141.349 E.0056
; LINE_WIDTH: 0.532466
G2 X123.752 Y141.672 I6.115 J-3.669 E.00644
; LINE_WIDTH: 0.491034
G2 X124.774 Y142.928 I6.799 J-4.483 E.02505
G1 X124.865 Y143.018 E.00197
; LINE_WIDTH: 0.540614
G1 X125.237 Y143.361 E.00864
; LINE_WIDTH: 0.581749
M73 P68 R8
G2 X125.629 Y143.686 I6.177 J-7.052 E.00937
M204 S10000
G1 X127.457 Y144.405 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.518554
G1 F7200
M204 S4000
G1 X128.278 Y144.558 E.01364
G2 X134.25 Y141.498 I.644 J-6.102 E.11604
M204 S10000
G1 X134.925 Y140.731 F30000
; LINE_WIDTH: 0.485287
G1 F7200
M204 S4000
G1 X134.925 Y140.589 E.00216
G1 X134.659 Y140.56 E.00409
G3 X134.282 Y141.446 I-14.112 J-5.483 E.0147
G1 X134.397 Y141.354 E.00225
G3 X134.925 Y141.354 I.264 J.755 E.00821
G1 X134.925 Y140.791 E.0086
; WIPE_START
G1 X134.925 Y141.354 E-.10704
G1 X134.657 Y141.309 E-.05169
G1 X134.397 Y141.354 E-.05011
G1 X134.282 Y141.446 E-.02807
G1 X134.576 Y140.754 E-.14308
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X127.457 Y144.405 Z4.08 F30000
G1 Z3.48
G1 E.4 F1800
; LINE_WIDTH: 0.511193
G1 F7200
M204 S4000
G1 X126.981 Y144.259 E.00802
; LINE_WIDTH: 0.480793
G1 X126.701 Y144.126 E.00469
; LINE_WIDTH: 0.440343
G1 X126.421 Y143.992 E.00428
; LINE_WIDTH: 0.412378
G1 X126.069 Y143.8 E.00517
G1 X125.865 Y144.047 E.00413
G1 X126.227 Y144.341 E.00601
; LINE_WIDTH: 0.440343
G1 X126.487 Y144.51 E.00428
; LINE_WIDTH: 0.494066
G3 X126.967 Y144.841 I-2.293 J3.833 E.00906
G1 X127.126 Y144.564 E.00497
; LINE_WIDTH: 0.509826
G1 X127.338 Y144.426 E.00407
G1 X127.398 Y144.415 E.00098
; WIPE_START
G1 X127.338 Y144.426 E-.0737
G1 X127.126 Y144.564 E-.3063
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X133.704 Y143.011 Z4.08 F30000
G1 Z3.48
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G3 X132.367 Y144.102 I-5.024 J-4.797 E.02441
G3 X131.481 Y145.041 I-8.065 J-6.717 E.01822
G2 X130.786 Y146.849 I1.618 J1.66 E.0282
G2 X134.963 Y147.493 I4.21 J-13.44 E.05986
G3 X135.002 Y144.792 I1.551 J-1.329 E.04164
G1 X135.002 Y143.06 E.02443
M204 S10000
G1 X134.865 Y140.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521117
G1 F12600
M204 S4000
G1 X134.9 Y139.813 E.00529
; LINE_WIDTH: 0.478339
G2 X134.937 Y139.469 I-6.323 J-.85 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y139.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y138.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y137.847 E.00399
; LINE_WIDTH: 0.439585
G2 X134.935 Y137.507 I-6.296 J.183 E.00469
; LINE_WIDTH: 0.479898
G1 X134.9 Y137.187 E.00486
; LINE_WIDTH: 0.521118
G1 X134.865 Y136.867 E.00529
M204 S10000
G1 X133.461 Y118.267 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X134.541 Y116.92 I-4.963 J-5.087 E.02441
G2 X135.002 Y117.86 I2.322 J-.557 E.01488
G1 X135.002 Y122.5 E.06547
G2 X135.002 Y125.29 I1.603 J1.395 E.04294
G1 X135.002 Y129.931 E.06547
G2 X135.002 Y132.721 I1.603 J1.395 E.04294
G1 X135.002 Y135.169 E.03454
G1 X134.637 Y135.239 E.00525
G2 X130.786 Y132.208 I-5.618 J3.177 E.07091
G3 X131.481 Y130.18 I2.404 J-.309 E.03134
G2 X132.591 Y128.786 I-2.631 J-3.235 E.02533
G2 X131.949 Y126.464 I-2.362 J-.597 E.03555
G3 X130.839 Y125.071 I2.631 J-3.235 E.02533
G3 X131.481 Y122.749 I2.362 J-.597 E.03555
G2 X132.591 Y121.356 I-2.631 J-3.235 E.02533
G2 X132.113 Y119.24 I-2.28 J-.596 E.0318
G3 X128.956 Y120.063 I-3.221 J-5.895 E.04649
G3 X127.76 Y122.285 I-2.815 J-.082 E.03692
G2 X127.766 Y125.536 I1.498 J1.623 E.05154
G3 X128.876 Y126.929 I-2.631 J3.235 E.02533
G3 X128.234 Y129.251 I-2.362 J.597 E.03555
G2 X127.124 Y130.644 I2.631 J3.235 E.02533
G2 X127.239 Y132.174 I2.065 J.614 E.02213
G2 X124.398 Y133.776 I1.62 J6.192 E.04653
G3 X123.409 Y132.502 I2.494 J-2.956 E.02293
G3 X124.051 Y130.18 I2.362 J-.597 E.03555
G2 X125.161 Y128.786 I-2.631 J-3.235 E.02533
G2 X124.519 Y126.464 I-2.362 J-.597 E.03555
G3 X123.409 Y125.071 I2.631 J-3.235 E.02533
G3 X124.051 Y122.749 I2.362 J-.597 E.03555
G2 X125.161 Y121.356 I-2.631 J-3.235 E.02533
G2 X124.519 Y119.034 I-2.362 J-.597 E.03555
G3 X123.409 Y117.641 I2.631 J-3.235 E.02533
G3 X123.337 Y116.882 I1.649 J-.539 E.01085
G3 X122.642 Y115.302 I5.915 J-3.545 E.02441
; WIPE_START
G1 X122.858 Y115.94 E-.12799
G1 X123.337 Y116.882 E-.20069
G1 X123.326 Y117.151 E-.05132
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X134.603 Y115.179 Z4.08 F30000
G1 X134.865 Y115.133 Z4.08
G1 Z3.48
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.521117
G1 F12600
M204 S4000
G1 X134.9 Y114.813 E.00529
; LINE_WIDTH: 0.478339
G2 X134.937 Y114.469 I-6.324 J-.85 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y114.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y113.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y112.847 E.00399
; LINE_WIDTH: 0.439585
G2 X134.935 Y112.507 I-6.296 J.183 E.00469
; LINE_WIDTH: 0.479898
G1 X134.9 Y112.187 E.00486
; LINE_WIDTH: 0.521118
G1 X134.865 Y111.867 E.00529
M204 S10000
G1 X134.639 Y111.471 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G1 X134.954 Y111.437 E.00417
G1 X134.954 Y109.448 E.02611
G3 X133.392 Y108.936 I1.342 J-6.731 E.02164
G1 X133.195 Y109.201 E.00433
G3 X134.619 Y111.414 I-4.363 J4.371 E.03482
M204 S10000
G1 X134.47 Y109.805 F30000
; LINE_WIDTH: 0.664828
G1 F9000
M204 S4000
G2 X134.48 Y109.927 I-.038 J.065 E.00693
; CHANGE_LAYER
; Z_HEIGHT: 3.56
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X134.47 Y109.945 E-.02309
G1 X134.389 Y109.945 E-.08923
G1 X134.348 Y109.875 E-.08923
G1 X134.389 Y109.805 E-.08923
G1 X134.47 Y109.805 E-.08922
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 43/105
; update layer progress
M73 L43
M991 S0 P42 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z4.08 I-1.696 J-.675 P1  F30000
G1 X123.39 Y137.644 Z4.08
G1 Z3.56
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.407 Y137.591 E.00079
G3 X128.823 Y132.878 I5.551 J.91 E.10985
G3 X132.821 Y134.414 I.142 J5.606 E.062
G3 X123.341 Y138.196 I-3.864 J4.088 E.31819
G1 X123.384 Y137.704 E.00697
M204 S250
G1 X123.805 Y137.689 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.819 Y137.659 E.00044
G3 X128.845 Y133.295 I5.138 J.842 E.09481
G3 X132.103 Y134.352 I.083 J5.295 E.0458
G3 X123.758 Y138.218 I-3.146 J4.149 E.28154
G1 X123.8 Y137.749 E.00619
; WIPE_START
M204 S4000
G1 X123.819 Y137.659 E-.01757
G1 X123.93 Y137.106 E-.10708
G1 X124.076 Y136.671 E-.08722
G1 X124.347 Y136.059 E-.12707
G1 X124.458 Y135.874 E-.04106
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.886 Y124.44 Z4.16 F30000
G1 X123.33 Y113.313 Z4.16
G1 Z3.56
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.341 Y113.196 E.00166
G3 X128.823 Y107.878 I5.617 J.306 E.11844
G3 X132.821 Y109.414 I.142 J5.606 E.062
G3 X123.341 Y113.804 I-3.864 J4.088 E.3096
G1 X123.331 Y113.373 E.00609
M204 S250
G1 X123.748 Y113.313 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.758 Y113.218 E.00124
G3 X128.845 Y108.295 I5.199 J.283 E.10221
G3 X132.103 Y109.352 I.083 J5.296 E.0458
G3 X123.758 Y113.782 I-3.146 J4.149 E.27414
G1 X123.749 Y113.373 E.00537
; WIPE_START
M204 S4000
G1 X123.758 Y113.218 E-.02935
G1 X123.809 Y112.657 E-.1071
G1 X123.93 Y112.106 E-.10717
G1 X124.076 Y111.671 E-.08722
G1 X124.181 Y111.435 E-.04916
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z4.16 F30000
G1 Z3.56
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.347 J-14.394 E.3238
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.675 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.545 J-5.176 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.878 J-14.695 E.28059
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.806 Y103.818 E.00142
G2 X135.397 Y108.668 I5.195 J-.318 E.0952
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.945 Y108.837 Z4.16 F30000
G1 Z3.56
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.57881
G1 F12600
M204 S4000
G3 X132.018 Y108.169 I182.633 J-254.275 E.02092
M204 S10000
G1 X130.667 Y106.229 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X131.663 Y107.636 I8.765 J-5.153 E.02435
G2 X131.332 Y108 I1.099 J1.331 E.00697
G2 X127.646 Y107.645 I-2.416 J5.768 E.05303
G2 X128.643 Y106.495 I-7.973 J-7.915 E.02148
G2 X128.747 Y104.498 I-1.949 J-1.103 E.02924
G1 X127.016 Y104.498 E.02443
; WIPE_START
G1 X128.747 Y104.498 E-.32895
G1 X128.825 Y104.755 E-.05105
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X134.639 Y111.471 Z4.16 F30000
G1 Z3.56
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G1 X134.954 Y111.437 E.00417
G1 X134.954 Y109.448 E.02611
G3 X133.392 Y108.936 I1.342 J-6.73 E.02164
G1 X133.195 Y109.201 E.00433
G3 X134.619 Y111.414 I-4.363 J4.371 E.03482
M204 S10000
G1 X134.47 Y109.805 F30000
; LINE_WIDTH: 0.664828
G1 F9000
M204 S4000
G2 X134.48 Y109.927 I-.038 J.065 E.00693
M204 S10000
G1 X134.865 Y111.867 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521118
G1 F12600
M204 S4000
G1 X134.9 Y112.187 E.00529
; LINE_WIDTH: 0.479898
G1 X134.935 Y112.507 E.00486
; LINE_WIDTH: 0.439585
G3 X134.954 Y112.847 I-6.277 J.523 E.00469
; LINE_WIDTH: 0.40392
G1 X134.971 Y113.163 E.004
; LINE_WIDTH: 0.39153
G3 X134.954 Y114.153 I-17.738 J.187 E.01208
; LINE_WIDTH: 0.438236
G1 X134.937 Y114.469 E.00435
; LINE_WIDTH: 0.478339
G3 X134.9 Y114.813 I-6.361 J-.506 E.0052
; LINE_WIDTH: 0.521116
G1 X134.865 Y115.133 E.00529
M204 S10000
G1 X135.002 Y117.013 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G1 X135.002 Y115.521 E.02105
G1 X134.764 Y115.495 E.00337
G2 X135.002 Y117.932 I1.872 J1.048 E.03676
G1 X135.002 Y122.59 E.06572
G2 X135.002 Y125.362 I1.65 J1.386 E.04249
G1 X135.002 Y130.02 E.06572
G2 X135.002 Y132.793 I1.65 J1.386 E.04249
G1 X135.002 Y136.479 E.05201
G1 X134.606 Y136.523 E.00563
G2 X131.117 Y132.914 I-5.658 J1.98 E.07306
G3 X131.414 Y130.18 I1.898 J-1.177 E.04181
G2 X132.538 Y128.786 I-3.289 J-3.801 E.02539
G2 X131.559 Y126 I-2.466 J-.699 E.04441
G3 X131.414 Y122.749 I1.457 J-1.693 E.05143
G2 X132.538 Y121.356 I-3.289 J-3.801 E.02539
G2 X131.771 Y118.785 I-2.295 J-.715 E.04015
G3 X128.819 Y119.492 I-3.061 J-6.264 E.04317
G3 X127.843 Y122.285 I-2.46 J.707 E.04449
G2 X127.699 Y125.536 I1.457 J1.693 E.05143
G3 X128.823 Y126.929 I-3.289 J3.801 E.02539
G3 X127.843 Y129.715 I-2.466 J.699 E.04441
G2 X127.494 Y132.687 I1.414 J1.673 E.04647
G2 X124.793 Y134.177 I1.984 J6.787 E.04387
G2 X123.714 Y132.966 I-15.128 J12.394 E.02289
G3 X123.984 Y130.18 I1.877 J-1.225 E.04266
G2 X125.107 Y128.786 I-3.289 J-3.801 E.02539
G2 X124.128 Y126 I-2.466 J-.699 E.04441
G3 X123.984 Y122.749 I1.457 J-1.693 E.05143
G2 X125.107 Y121.356 I-3.289 J-3.801 E.02539
G2 X124.128 Y118.57 I-2.466 J-.699 E.04441
G3 X123.528 Y116.047 I1.402 J-1.666 E.03918
G3 X123.688 Y110.626 I5.705 J-2.544 E.07914
G3 X123.984 Y107.888 I1.897 J-1.18 E.04187
G2 X125.107 Y106.495 I-3.289 J-3.801 E.02539
G2 X124.825 Y104.498 I-2.199 J-.707 E.02945
G1 X121.316 Y104.498 E.0495
G3 X120.998 Y106.786 I-1.963 J.893 E.03439
G1 X120.998 Y111.444 E.06572
G3 X120.998 Y114.216 I-1.65 J1.386 E.04249
G1 X120.998 Y118.875 E.06572
G3 X120.998 Y121.647 I-1.65 J1.386 E.04249
G1 X120.998 Y126.305 E.06572
G3 X120.998 Y129.077 I-1.65 J1.386 E.04249
G2 X121.006 Y133.745 I74.208 J2.203 E.06586
G3 X121.249 Y136.133 I-1.595 J1.368 E.03604
G2 X121.679 Y137.809 I13.54 J-2.581 E.02443
M204 S10000
G1 X123.234 Y140.796 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.586467
G1 F12600
M204 S4000
G1 X123.39 Y141.072 E.00589
; LINE_WIDTH: 0.558504
G1 X123.546 Y141.349 E.0056
; LINE_WIDTH: 0.532466
G2 X123.752 Y141.672 I6.115 J-3.669 E.00644
; LINE_WIDTH: 0.491033
G2 X124.774 Y142.928 I6.799 J-4.483 E.02505
G1 X124.865 Y143.018 E.00197
; LINE_WIDTH: 0.540602
G1 X125.237 Y143.361 E.00864
; LINE_WIDTH: 0.581725
G2 X125.629 Y143.686 I6.271 J-7.166 E.00937
M204 S10000
G1 X129.726 Y144.443 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G3 X128.002 Y144.415 I-.682 J-10.969 E.02435
G2 X127.336 Y145.212 I3.282 J3.418 E.01468
G2 X130.784 Y146.848 I8.998 J-14.509 E.05395
G3 X131.872 Y144.576 I2.666 J-.12 E.03701
G2 X132.635 Y143.23 I-1.594 J-1.793 E.02223
G2 X134.606 Y140.477 I-4.353 J-5.198 E.04827
G1 X135.002 Y140.521 E.00563
G1 X135.002 Y144.881 E.06152
G2 X134.882 Y147.491 I1.642 J1.383 E.03962
G3 X133.156 Y147.377 I.148 J-15.375 E.02442
M204 S10000
G1 X134.865 Y140.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521117
G1 F12600
M204 S4000
G1 X134.9 Y139.813 E.00529
; LINE_WIDTH: 0.478339
G2 X134.937 Y139.469 I-6.323 J-.85 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y139.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y138.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y137.847 E.004
; LINE_WIDTH: 0.439585
G2 X134.935 Y137.507 I-6.296 J.183 E.00469
; LINE_WIDTH: 0.479898
G1 X134.9 Y137.187 E.00486
; LINE_WIDTH: 0.521118
G1 X134.865 Y136.867 E.00529
; CHANGE_LAYER
; Z_HEIGHT: 3.64
; LAYER_HEIGHT: 0.0800002
; WIPE_START
G1 F12600
G1 X134.9 Y137.187 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 44/105
; update layer progress
M73 L44
M991 S0 P43 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z4.16 I-.072 J-1.824 P1  F30000
G1 X123.39 Y137.642 Z4.16
G1 Z3.64
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.406 Y137.591 E.00076
G3 X128.808 Y132.879 I5.551 J.911 E.10965
G3 X133.24 Y134.856 I.127 J5.671 E.07075
G3 X123.34 Y138.196 I-4.284 J3.646 E.30961
G1 X123.385 Y137.702 E.00699
M204 S250
G1 X123.805 Y137.688 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.82 Y137.659 E.00042
G3 X128.831 Y133.296 I5.138 J.842 E.09461
G3 X132.103 Y134.352 I.1 J5.289 E.04599
G3 X123.759 Y138.219 I-3.145 J4.149 E.28153
G1 X123.8 Y137.747 E.00621
; WIPE_START
M204 S4000
G1 X123.82 Y137.659 E-.01721
G1 X123.93 Y137.106 E-.10707
G1 X124.072 Y136.685 E-.08447
G1 X124.347 Y136.059 E-.12981
G1 X124.459 Y135.873 E-.04144
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.887 Y124.438 Z4.24 F30000
G1 X123.33 Y113.312 Z4.24
G1 Z3.64
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.34 Y113.196 E.00164
G3 X128.808 Y107.879 I5.617 J.306 E.11824
G3 X133.24 Y109.856 I.127 J5.671 E.07075
G3 X123.34 Y113.804 I-4.284 J3.646 E.30102
G1 X123.331 Y113.372 E.0061
M204 S250
G1 X123.748 Y113.312 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.759 Y113.219 E.00123
G3 X128.831 Y108.296 I5.199 J.283 E.102
G3 X132.103 Y109.352 I.1 J5.29 E.04599
G3 X123.759 Y113.782 I-3.145 J4.149 E.27413
G1 X123.749 Y113.372 E.00538
; WIPE_START
M204 S4000
G1 X123.759 Y113.219 E-.02917
G1 X123.809 Y112.657 E-.1071
G1 X123.93 Y112.106 E-.10717
G1 X124.072 Y111.685 E-.08447
G1 X124.182 Y111.434 E-.0521
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z4.24 F30000
G1 Z3.64
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.347 J-14.393 E.3238
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.675 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.545 J-5.176 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.88 J-14.697 E.28058
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.807 Y103.825 E.00151
G2 X135.397 Y108.668 I5.194 J-.325 E.09511
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.945 Y108.837 Z4.24 F30000
G1 Z3.64
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.57881
G1 F12600
M204 S4000
G3 X132.018 Y108.169 I182.633 J-254.275 E.02092
M204 S10000
G1 X130.642 Y106.181 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X131.625 Y107.597 I9.134 J-5.288 E.02435
G2 X131.284 Y107.981 I.999 J1.232 E.00727
G2 X127.739 Y107.628 I-2.348 J5.597 E.05101
G2 X128.686 Y106.495 I-5.634 J-5.67 E.02086
G2 X128.69 Y104.498 I-2.002 J-1.003 E.0292
G1 X126.959 Y104.498 E.02443
; WIPE_START
G1 X128.69 Y104.498 E-.32895
G1 X128.78 Y104.751 E-.05105
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X134.639 Y111.471 Z4.24 F30000
G1 Z3.64
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G1 X134.954 Y111.437 E.00417
G1 X134.954 Y109.448 E.02611
G3 X133.392 Y108.936 I1.343 J-6.733 E.02164
G1 X133.195 Y109.201 E.00433
G3 X134.619 Y111.414 I-4.363 J4.371 E.03482
M204 S10000
G1 X134.47 Y109.805 F30000
; LINE_WIDTH: 0.664828
G1 F9000
M204 S4000
G2 X134.48 Y109.927 I-.038 J.065 E.00693
M204 S10000
G1 X134.865 Y111.867 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521118
G1 F12600
M204 S4000
G1 X134.9 Y112.187 E.00529
; LINE_WIDTH: 0.479898
G1 X134.935 Y112.507 E.00486
; LINE_WIDTH: 0.439585
G3 X134.954 Y112.847 I-6.277 J.523 E.00469
; LINE_WIDTH: 0.40392
G1 X134.971 Y113.163 E.004
; LINE_WIDTH: 0.39153
G3 X134.954 Y114.153 I-17.738 J.187 E.01208
; LINE_WIDTH: 0.438236
G1 X134.937 Y114.469 E.00435
; LINE_WIDTH: 0.478339
G3 X134.9 Y114.813 I-6.361 J-.506 E.0052
; LINE_WIDTH: 0.521116
G1 X134.865 Y115.133 E.00529
M204 S10000
G1 X135.002 Y117.073 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G1 X135.002 Y115.521 E.02191
G1 X134.825 Y115.501 E.00252
G2 X135.002 Y118.017 I1.821 J1.136 E.03803
G1 X135.002 Y122.673 E.06569
G2 X135.002 Y125.447 I1.701 J1.387 E.04237
G1 X135.002 Y130.103 E.06569
G2 X135.002 Y132.878 I1.701 J1.387 E.04237
G1 X135.002 Y136.479 E.05081
G1 X134.606 Y136.523 E.00563
G2 X131.208 Y132.951 I-5.657 J1.98 E.07167
G3 X131.791 Y129.715 I1.981 J-1.314 E.05122
G2 X131.64 Y126 I-1.544 J-1.798 E.06031
G3 X131.791 Y122.285 I1.544 J-1.798 E.06031
G2 X131.821 Y118.759 I-1.44 J-1.775 E.05681
G3 X128.767 Y119.49 I-3.084 J-6.141 E.04469
G3 X127.925 Y122.285 I-2.266 J.841 E.04422
G2 X128.075 Y126 I1.544 J1.798 E.06031
G3 X127.925 Y129.715 I-1.544 J1.798 E.06031
G2 X127.45 Y132.699 I1.391 J1.751 E.0468
G2 X124.824 Y134.145 I2.079 J6.884 E.0426
G2 X123.787 Y132.966 I-9.845 J7.615 E.02217
G3 X124.36 Y129.715 I1.973 J-1.328 E.05147
G2 X124.209 Y126 I-1.544 J-1.798 E.06031
G3 X124.36 Y122.285 I1.544 J-1.798 E.06031
G2 X124.209 Y118.57 I-1.544 J-1.798 E.06031
G3 X123.512 Y116.012 I1.355 J-1.743 E.04011
G3 X123.723 Y110.567 I5.453 J-2.515 E.07979
M73 P69 R8
G3 X124.36 Y107.424 I2.032 J-1.225 E.04969
G2 X124.875 Y104.498 I-1.396 J-1.754 E.04581
G1 X121.26 Y104.498 E.05101
G3 X120.998 Y106.871 I-1.91 J.99 E.0357
G1 X120.998 Y111.527 E.06569
G3 X120.998 Y114.301 I-1.701 J1.387 E.04237
G1 X120.998 Y118.957 E.06569
G3 X120.998 Y121.732 I-1.701 J1.387 E.04237
G1 X120.998 Y126.388 E.06569
G3 X120.998 Y129.162 I-1.701 J1.387 E.04237
G2 X121.009 Y133.83 I74.251 J2.161 E.06587
G3 X121.263 Y136.197 I-1.68 J1.377 E.03553
G2 X121.7 Y137.871 I18.135 J-3.838 E.02442
M204 S10000
G1 X123.234 Y140.796 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.586467
G1 F12600
M204 S4000
G1 X123.39 Y141.072 E.00589
; LINE_WIDTH: 0.558504
G1 X123.546 Y141.349 E.0056
; LINE_WIDTH: 0.532466
G2 X123.752 Y141.672 I6.115 J-3.669 E.00644
; LINE_WIDTH: 0.491034
G2 X124.774 Y142.928 I6.799 J-4.483 E.02505
G1 X124.865 Y143.018 E.00197
; LINE_WIDTH: 0.540587
G1 X125.237 Y143.361 E.00864
; LINE_WIDTH: 0.58171
G2 X125.629 Y143.686 I6.149 J-7.018 E.00937
M204 S10000
G1 X129.792 Y144.433 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G3 X128.068 Y144.426 I-.821 J-10.636 E.02435
G2 X127.382 Y145.243 I3.849 J3.926 E.01508
G2 X130.808 Y146.856 I8.979 J-14.636 E.05353
G3 X131.791 Y144.576 I2.513 J-.268 E.0366
G2 X132.597 Y143.263 I-1.744 J-1.975 E.02207
G2 X134.606 Y140.477 I-4.321 J-5.233 E.04898
G1 X135.002 Y140.521 E.00563
G1 X135.002 Y144.964 E.06269
G2 X134.832 Y147.49 I1.689 J1.382 E.0381
G3 X133.106 Y147.369 I.147 J-14.505 E.02442
M204 S10000
G1 X134.865 Y140.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521117
G1 F12600
M204 S4000
G1 X134.9 Y139.813 E.00529
; LINE_WIDTH: 0.478339
G2 X134.937 Y139.469 I-6.323 J-.85 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y139.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y138.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y137.847 E.004
; LINE_WIDTH: 0.439585
G2 X134.935 Y137.507 I-6.296 J.183 E.00469
; LINE_WIDTH: 0.479898
G1 X134.9 Y137.187 E.00486
; LINE_WIDTH: 0.521118
G1 X134.865 Y136.867 E.00529
; CHANGE_LAYER
; Z_HEIGHT: 3.72
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F12600
G1 X134.9 Y137.187 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 45/105
; update layer progress
M73 L45
M991 S0 P44 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z4.24 I-.072 J-1.824 P1  F30000
G1 X123.39 Y137.64 Z4.24
G1 Z3.72
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.407 Y137.591 E.00073
G3 X128.794 Y132.88 I5.551 J.911 E.10944
G3 X133.24 Y134.856 I.143 J5.669 E.07095
G3 X123.341 Y138.196 I-4.283 J3.646 E.30961
G1 X123.385 Y137.7 E.00702
M204 S250
G1 X123.806 Y137.686 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.819 Y137.659 E.0004
G3 X128.816 Y133.297 I5.138 J.843 E.09442
G3 X132.533 Y134.717 I.148 J5.187 E.05362
G3 X123.758 Y138.218 I-3.576 J3.785 E.27414
G1 X123.8 Y137.745 E.00624
; WIPE_START
M204 S4000
G1 X123.819 Y137.659 E-.01684
G1 X123.93 Y137.106 E-.10708
G1 X124.067 Y136.699 E-.08173
G1 X124.347 Y136.059 E-.13254
G1 X124.46 Y135.871 E-.04181
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.887 Y124.437 Z4.32 F30000
G1 X123.33 Y113.311 Z4.32
G1 Z3.72
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.341 Y113.196 E.00163
G3 X128.794 Y107.88 I5.617 J.306 E.11802
G3 X133.24 Y109.856 I.143 J5.669 E.07095
G3 X123.34 Y113.804 I-4.283 J3.646 E.30102
G1 X123.331 Y113.371 E.00612
M204 S250
G1 X123.748 Y113.311 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.758 Y113.218 E.00122
G3 X128.816 Y108.297 I5.199 J.283 E.10182
G3 X132.533 Y109.717 I.148 J5.187 E.05362
G3 X123.758 Y113.782 I-3.576 J3.785 E.26674
G1 X123.749 Y113.371 E.0054
; WIPE_START
M204 S4000
G1 X123.758 Y113.218 E-.02898
G1 X123.809 Y112.657 E-.1071
G1 X123.93 Y112.106 E-.10717
G1 X124.067 Y111.699 E-.08173
G1 X124.183 Y111.433 E-.05502
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z4.32 F30000
G1 Z3.72
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.347 J-14.393 E.3238
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.675 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.545 J-5.176 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.88 J-14.697 E.28058
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.807 Y103.832 E.0016
G2 X135.397 Y108.668 I5.194 J-.333 E.09502
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.945 Y108.837 Z4.32 F30000
G1 Z3.72
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.578812
G1 F12600
M204 S4000
G3 X132.018 Y108.169 I182.989 J-254.77 E.02092
M204 S10000
G1 X130.617 Y106.131 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X131.586 Y107.558 I9.794 J-5.608 E.02435
G2 X131.233 Y107.961 I.906 J1.149 E.00759
G2 X127.828 Y107.613 I-2.289 J5.573 E.04896
G1 X128.005 Y107.424 E.00366
G2 X128.636 Y104.498 I-1.383 J-1.829 E.04601
G1 X124.927 Y104.498 E.05233
G3 X124.28 Y107.424 I-2.028 J1.086 E.04604
G2 X123.755 Y110.515 I1.372 J1.824 E.04877
G2 X123.451 Y115.881 I5.21 J2.986 E.07861
G1 X123.493 Y115.97 E.00139
G2 X124.29 Y118.57 I2.196 J.748 E.04098
G3 X124.28 Y122.285 I-1.422 J1.854 E.06059
G2 X124.29 Y126 I1.422 J1.854 E.06059
G3 X124.28 Y129.715 I-1.422 J1.854 E.06059
G2 X123.857 Y132.966 I1.391 J1.834 E.05147
G3 X124.86 Y134.114 I-6.332 J6.546 E.02154
G3 X127.403 Y132.712 I4.131 J4.486 E.04136
G3 X128.005 Y129.715 I1.973 J-1.163 E.04722
G2 X127.995 Y126 I-1.422 J-1.854 E.06059
G3 X128.005 Y122.285 I1.422 J-1.854 E.06059
G2 X128.718 Y119.487 I-1.425 J-1.853 E.04391
G2 X131.871 Y118.732 I.038 J-6.803 E.04619
G3 X131.71 Y122.285 I-1.55 J1.71 E.05728
G2 X131.72 Y126 I1.422 J1.854 E.06059
G3 X131.71 Y129.715 I-1.422 J1.854 E.06059
G2 X131.287 Y132.966 I1.391 J1.834 E.05147
G3 X134.606 Y136.523 I-2.685 J5.832 E.07038
G1 X135.002 Y136.479 E.00563
G1 X135.002 Y132.975 E.04945
G3 X135.002 Y130.18 I1.75 J-1.397 E.04257
G1 X135.002 Y125.544 E.06541
G3 X135.002 Y122.75 I1.75 J-1.397 E.04257
G1 X135.002 Y118.114 E.06541
G3 X134.882 Y115.507 I1.722 J-1.385 E.03937
G1 X135.002 Y115.521 E.00171
G1 X135.002 Y117.131 E.02272
M204 S10000
G1 X134.865 Y115.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521116
G1 F12600
M204 S4000
G1 X134.9 Y114.813 E.00529
; LINE_WIDTH: 0.478339
G2 X134.937 Y114.469 I-6.324 J-.85 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y114.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y113.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y112.847 E.00399
; LINE_WIDTH: 0.439585
G2 X134.935 Y112.507 I-6.296 J.183 E.00469
; LINE_WIDTH: 0.479903
G1 X134.9 Y112.187 E.00486
; LINE_WIDTH: 0.521133
G1 X134.865 Y111.867 E.00529
M204 S10000
G1 X134.639 Y111.471 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G1 X134.954 Y111.437 E.00417
G1 X134.954 Y109.448 E.02611
G3 X133.392 Y108.936 I1.343 J-6.733 E.02164
G1 X133.195 Y109.201 E.00433
G3 X134.619 Y111.414 I-4.363 J4.371 E.03482
M204 S10000
G1 X134.47 Y109.805 F30000
; LINE_WIDTH: 0.664828
G1 F9000
M204 S4000
G2 X134.48 Y109.927 I-.038 J.065 E.00693
; WIPE_START
G1 X134.47 Y109.945 E-.02309
G1 X134.389 Y109.945 E-.08923
G1 X134.348 Y109.875 E-.08923
G1 X134.389 Y109.805 E-.08923
G1 X134.47 Y109.805 E-.08922
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X124.069 Y105.019 Z4.32 F30000
G1 X122.937 Y104.498 Z4.32
G1 Z3.72
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G1 X121.205 Y104.498 E.02443
G3 X120.998 Y106.968 I-1.938 J1.081 E.0371
G1 X120.998 Y111.604 E.06541
G3 X120.998 Y114.398 I-1.75 J1.397 E.04257
G1 X120.998 Y119.034 E.06541
G3 X120.998 Y121.829 I-1.75 J1.397 E.04257
G1 X120.998 Y126.465 E.06541
G3 X121.006 Y129.251 I-1.69 J1.398 E.04259
G2 X121.012 Y133.917 I257.513 J2.017 E.06583
G3 X121.3 Y136.217 I-1.798 J1.394 E.03432
G2 X121.72 Y137.927 I17.338 J-3.349 E.02486
M204 S10000
G1 X123.234 Y140.796 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.586468
G1 F12600
M204 S4000
G1 X123.39 Y141.072 E.00589
; LINE_WIDTH: 0.558508
G1 X123.546 Y141.349 E.0056
; LINE_WIDTH: 0.532465
G2 X123.752 Y141.672 I6.088 J-3.652 E.00644
; LINE_WIDTH: 0.491034
G2 X124.774 Y142.928 I6.799 J-4.483 E.02505
G1 X124.865 Y143.018 E.00197
; LINE_WIDTH: 0.540587
G1 X125.237 Y143.361 E.00864
; LINE_WIDTH: 0.58171
G2 X125.629 Y143.686 I6.142 J-7.011 E.00937
M204 S10000
G1 X129.858 Y144.422 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G3 X128.134 Y144.437 I-.955 J-10.7 E.02435
G2 X127.424 Y145.272 I4.633 J4.66 E.01548
G2 X130.831 Y146.862 I8.973 J-14.78 E.05315
G3 X131.71 Y144.576 I2.364 J-.402 E.03627
G2 X132.581 Y143.276 I-1.933 J-2.236 E.02234
G2 X134.606 Y140.477 I-4.31 J-5.249 E.04927
G1 X135.002 Y140.521 E.00563
G1 X135.002 Y145.041 E.06378
G2 X134.78 Y147.489 I1.664 J1.385 E.03687
G3 X133.055 Y147.361 I.161 J-13.892 E.02442
M204 S10000
G1 X134.865 Y140.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521117
G1 F12600
M204 S4000
G1 X134.9 Y139.813 E.00529
; LINE_WIDTH: 0.478339
G2 X134.937 Y139.469 I-6.323 J-.85 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y139.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y138.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y137.847 E.004
; LINE_WIDTH: 0.439585
G2 X134.935 Y137.507 I-6.296 J.183 E.00469
; LINE_WIDTH: 0.479903
G1 X134.9 Y137.187 E.00486
; LINE_WIDTH: 0.521133
G1 X134.865 Y136.867 E.00529
; CHANGE_LAYER
; Z_HEIGHT: 3.8
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F12600
G1 X134.9 Y137.187 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 46/105
; update layer progress
M73 L46
M991 S0 P45 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z4.32 I-.072 J-1.824 P1  F30000
G1 X123.39 Y137.639 Z4.32
G1 Z3.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.406 Y137.591 E.00071
G3 X128.779 Y132.881 I5.551 J.911 E.10923
G3 X133.609 Y135.341 I.184 J5.61 E.07981
G3 X123.34 Y138.196 I-4.652 J3.161 E.301
G1 X123.385 Y137.698 E.00705
M204 S250
G1 X123.806 Y137.684 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.82 Y137.659 E.00038
G3 X128.802 Y133.298 I5.138 J.843 E.09422
G3 X132.533 Y134.717 I.163 J5.185 E.05381
G3 X123.759 Y138.219 I-3.576 J3.785 E.27414
G1 X123.801 Y137.743 E.00626
; WIPE_START
M204 S4000
G1 X123.82 Y137.659 E-.01649
G1 X123.93 Y137.106 E-.10707
G1 X124.063 Y136.712 E-.07899
G1 X124.11 Y136.571 E-.02824
G1 X124.347 Y136.059 E-.10716
G1 X124.461 Y135.87 E-.04205
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.888 Y124.436 Z4.4 F30000
G1 X123.33 Y113.31 Z4.4
G1 Z3.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.34 Y113.196 E.00161
G3 X128.779 Y107.881 I5.616 J.307 E.11782
G3 X133.609 Y110.341 I.184 J5.61 E.07981
G3 X123.34 Y113.804 I-4.652 J3.161 E.29241
G1 X123.331 Y113.37 E.00613
M204 S250
G1 X123.748 Y113.31 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.759 Y113.219 E.00121
G3 X128.802 Y108.298 I5.199 J.284 E.10162
G3 X132.533 Y109.717 I.163 J5.185 E.05381
G3 X123.759 Y113.782 I-3.576 J3.785 E.26674
G1 X123.749 Y113.37 E.00541
; WIPE_START
M204 S4000
G1 X123.759 Y113.219 E-.02879
G1 X123.809 Y112.657 E-.1071
G1 X123.93 Y112.106 E-.10717
G1 X124.063 Y111.712 E-.07899
G1 X124.11 Y111.571 E-.02824
G1 X124.176 Y111.429 E-.02972
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z4.4 F30000
G1 Z3.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.347 J-14.393 E.3238
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.675 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.545 J-5.176 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.505 E.03477
G3 X120.21 Y133.496 I1.88 J-14.696 E.28058
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.807 Y103.839 E.00169
G2 X135.397 Y108.668 I5.194 J-.34 E.09493
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.945 Y108.837 Z4.4 F30000
G1 Z3.8
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.578811
G1 F12600
M204 S4000
G3 X132.018 Y108.169 I190.106 J-264.619 E.02092
M204 S10000
G1 X130.591 Y106.08 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X131.542 Y107.514 I5.849 J-2.846 E.02434
G2 X131.179 Y107.939 I10.298 J9.158 E.00788
G2 X127.917 Y107.599 I-2.23 J5.567 E.04686
G1 X128.085 Y107.424 E.00342
G2 X128.584 Y104.498 I-1.399 J-1.744 E.04579
G1 X124.981 Y104.498 E.05083
G3 X124.2 Y107.424 I-2.196 J.981 E.04622
G2 X123.783 Y110.469 I1.394 J1.742 E.04783
G2 X123.469 Y115.919 I5.173 J3.032 E.07996
G2 X123.604 Y117.641 I2.085 J.702 E.02504
G2 X124.791 Y119.034 I8.844 J-6.331 E.02585
G3 X124.2 Y122.285 I-1.993 J1.317 E.05148
G2 X123.604 Y125.071 I1.39 J1.754 E.04358
G2 X124.791 Y126.464 I8.844 J-6.331 E.02585
G3 X124.2 Y129.715 I-1.993 J1.317 E.05148
G2 X123.925 Y132.966 I1.425 J1.758 E.0514
G3 X124.9 Y134.08 I-4.931 J5.298 E.02093
G3 X127.353 Y132.726 I4.078 J4.488 E.03989
G3 X128.085 Y129.715 I2.135 J-1.076 E.04756
G2 X128.68 Y126.929 I-1.39 J-1.754 E.04358
G2 X127.493 Y125.536 I-8.842 J6.33 E.02585
G3 X128.085 Y122.285 I1.993 J-1.317 E.05148
G2 X128.671 Y119.484 I-1.431 J-1.761 E.04367
G2 X131.923 Y118.705 I.099 J-6.759 E.04768
G1 X132.222 Y119.034 E.00628
G3 X131.63 Y122.285 I-1.993 J1.317 E.05148
G2 X131.035 Y125.071 I1.39 J1.754 E.04358
G2 X132.222 Y126.464 I8.842 J-6.33 E.02585
G3 X131.63 Y129.715 I-1.993 J1.317 E.05148
G2 X131.355 Y132.966 I1.425 J1.758 E.0514
G3 X134.606 Y136.523 I-2.691 J5.723 E.06973
G1 X135.002 Y136.479 E.00563
G1 X135.002 Y133.052 E.04835
G3 X135.002 Y130.279 I1.695 J-1.387 E.04237
G1 X135.002 Y125.622 E.06571
M73 P70 R8
G3 X135.002 Y122.848 I1.695 J-1.387 E.04237
G1 X135.002 Y118.191 E.06571
G3 X134.936 Y115.513 I1.681 J-1.381 E.04071
G1 X135.002 Y115.521 E.00093
G1 X135.002 Y117.186 E.02349
M204 S10000
G1 X134.865 Y115.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521116
G1 F12600
M204 S4000
G1 X134.9 Y114.813 E.00529
; LINE_WIDTH: 0.478339
G2 X134.937 Y114.469 I-6.324 J-.85 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y114.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y113.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y112.847 E.004
; LINE_WIDTH: 0.439585
G2 X134.935 Y112.507 I-6.296 J.183 E.00469
; LINE_WIDTH: 0.479898
G1 X134.9 Y112.187 E.00486
; LINE_WIDTH: 0.521118
G1 X134.865 Y111.867 E.00529
M204 S10000
G1 X134.633 Y111.472 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G1 X134.954 Y111.437 E.00425
G1 X134.954 Y109.448 E.02611
G3 X133.392 Y108.936 I1.342 J-6.73 E.02164
G1 X133.195 Y109.201 E.00433
G3 X134.612 Y111.415 I-4.218 J4.257 E.0348
M204 S10000
G1 X134.47 Y109.805 F30000
; LINE_WIDTH: 0.664828
G1 F9000
M204 S4000
G2 X134.48 Y109.927 I-.038 J.065 E.00693
; WIPE_START
G1 X134.47 Y109.945 E-.02309
G1 X134.389 Y109.945 E-.08923
G1 X134.348 Y109.875 E-.08923
G1 X134.389 Y109.805 E-.08923
G1 X134.47 Y109.805 E-.08922
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X124.061 Y105.037 Z4.4 F30000
G1 X122.885 Y104.498 Z4.4
G1 Z3.8
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G1 X121.154 Y104.498 E.02443
G3 X120.998 Y107.045 I-1.837 J1.166 E.03847
G1 X120.998 Y111.703 E.06571
G3 X120.998 Y114.476 I-1.695 J1.387 E.04237
G1 X120.998 Y119.133 E.06571
G3 X120.998 Y121.906 I-1.695 J1.387 E.04237
G1 X120.998 Y126.564 E.06571
G3 X120.998 Y129.337 I-1.695 J1.387 E.04237
G2 X121.015 Y134.019 I74.497 J2.074 E.06606
G3 X121.29 Y136.316 I-1.66 J1.364 E.03448
G2 X121.741 Y137.986 I15.203 J-3.216 E.02442
M204 S10000
G1 X123.234 Y140.796 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.586467
G1 F12600
M204 S4000
G1 X123.39 Y141.072 E.00589
; LINE_WIDTH: 0.558504
G1 X123.546 Y141.349 E.0056
; LINE_WIDTH: 0.532466
G2 X123.752 Y141.672 I6.115 J-3.669 E.00644
; LINE_WIDTH: 0.491034
G2 X124.774 Y142.928 I6.799 J-4.483 E.02505
G1 X124.865 Y143.018 E.00197
; LINE_WIDTH: 0.540587
G1 X125.237 Y143.361 E.00864
; LINE_WIDTH: 0.58171
G2 X125.629 Y143.686 I6.149 J-7.018 E.00937
M204 S10000
G1 X126.539 Y143.988 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X128.201 Y144.448 I2.519 J-5.871 E.02441
G2 X127.463 Y145.298 I5.736 J5.732 E.0159
G2 X130.851 Y146.868 I8.98 J-14.942 E.05279
G3 X131.63 Y144.576 I2.22 J-.523 E.036
G2 X132.581 Y143.276 I-2.435 J-2.779 E.02291
G2 X134.606 Y140.477 I-4.31 J-5.249 E.04927
G1 X135.002 Y140.521 E.00563
G1 X135.002 Y145.14 E.06517
G2 X134.725 Y147.487 I1.65 J1.385 E.0353
G3 X133.001 Y147.352 I.186 J-13.464 E.02442
M204 S10000
G1 X134.865 Y140.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521117
G1 F12600
M204 S4000
G1 X134.9 Y139.813 E.00529
; LINE_WIDTH: 0.478339
G2 X134.937 Y139.469 I-6.323 J-.85 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y139.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y138.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y137.847 E.004
; LINE_WIDTH: 0.439585
G2 X134.935 Y137.507 I-6.296 J.183 E.00469
; LINE_WIDTH: 0.479898
G1 X134.9 Y137.187 E.00486
; LINE_WIDTH: 0.521118
G1 X134.865 Y136.867 E.00529
; CHANGE_LAYER
; Z_HEIGHT: 3.88
; LAYER_HEIGHT: 0.0800002
; WIPE_START
G1 F12600
G1 X134.9 Y137.187 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 47/105
; update layer progress
M73 L47
M991 S0 P46 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z4.4 I-.071 J-1.824 P1  F30000
G1 X123.391 Y137.637 Z4.4
G1 Z3.88
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.404 Y137.591 E.00067
G3 X128.765 Y132.881 I5.547 J.909 E.10907
G3 X132.006 Y143.219 I.184 J5.619 E.20618
G3 X123.338 Y138.196 I-3.055 J-4.719 E.17443
G1 X123.385 Y137.696 E.00708
M204 S250
G1 X123.806 Y137.682 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.819 Y137.659 E.00035
G3 X128.788 Y133.299 I5.138 J.844 E.09404
G3 X132.921 Y135.127 I.152 J5.244 E.06136
G3 X123.758 Y138.218 I-3.964 J3.376 E.26674
G1 X123.801 Y137.742 E.00629
; WIPE_START
M204 S4000
G1 X123.819 Y137.659 E-.01612
G1 X123.93 Y137.106 E-.10707
G1 X124.058 Y136.726 E-.07625
G1 X124.11 Y136.571 E-.03098
G1 X124.347 Y136.059 E-.10716
G1 X124.462 Y135.868 E-.04241
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.888 Y124.434 Z4.48 F30000
G1 X123.33 Y113.309 Z4.48
G1 Z3.88
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.338 Y113.196 E.0016
G3 X128.765 Y107.881 I5.613 J.304 E.11766
G3 X132.006 Y118.219 I.184 J5.619 E.20618
G3 X123.338 Y113.804 I-3.055 J-4.719 E.16584
G1 X123.331 Y113.369 E.00615
M204 S250
G1 X123.748 Y113.309 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.758 Y113.218 E.00119
G3 X128.788 Y108.299 I5.199 J.284 E.10143
G3 X132.921 Y110.127 I.152 J5.244 E.06136
G3 X123.758 Y113.782 I-3.964 J3.376 E.25934
G1 X123.749 Y113.369 E.00542
; WIPE_START
M204 S4000
G1 X123.758 Y113.218 E-.02861
G1 X123.809 Y112.657 E-.10711
G1 X123.93 Y112.106 E-.10716
G1 X124.058 Y111.726 E-.07625
G1 X124.11 Y111.571 E-.03098
G1 X124.176 Y111.429 E-.0299
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z4.48 F30000
G1 Z3.88
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.347 J-14.393 E.3238
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.17 E.09837
M204 S250
G1 X135.456 Y108.675 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.545 J-5.176 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.879 J-14.696 E.28058
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.808 Y103.845 E.00178
G2 X135.397 Y108.668 I5.193 J-.347 E.09484
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.945 Y108.837 Z4.48 F30000
G1 Z3.88
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.578813
G1 F12600
M204 S4000
G3 X132.018 Y108.169 I185.114 J-257.721 E.02092
M204 S10000
G1 X130.563 Y106.027 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X131.507 Y107.471 I5.852 J-2.791 E.02441
G1 X131.136 Y107.888 E.00787
G2 X128.008 Y107.584 I-2.273 J7.131 E.04467
G2 X128.534 Y104.498 I-1.363 J-1.82 E.04871
G1 X125.039 Y104.498 E.04932
G1 X125.114 Y104.637 E.00223
G3 X124.118 Y107.424 I-2.486 J.683 E.04446
G2 X123.808 Y110.427 I1.418 J1.664 E.04701
G2 X123.439 Y115.856 I5.153 J3.077 E.07967
G2 X123.992 Y118.105 I2.274 J.634 E.03416
G3 X125.114 Y119.498 I-3.201 J3.725 E.02538
G3 X124.118 Y122.285 I-2.486 J.683 E.04446
G2 X123.992 Y125.536 I1.462 J1.685 E.05144
G3 X125.114 Y126.929 I-3.2 J3.725 E.02538
G3 X124.118 Y129.715 I-2.486 J.683 E.04446
G2 X123.647 Y132.502 I1.432 J1.675 E.04328
G2 X124.944 Y134.043 I1453.126 J-1221.131 E.02842
G3 X127.3 Y132.741 I4.026 J4.501 E.0383
G1 X127.171 Y132.502 E.00383
G3 X128.166 Y129.715 I2.486 J-.683 E.04446
G2 X128.293 Y126.464 I-1.462 J-1.685 E.05144
G3 X127.171 Y125.071 I3.201 J-3.725 E.02538
G3 X128.166 Y122.285 I2.486 J-.683 E.04446
G2 X128.626 Y119.482 I-1.441 J-1.675 E.04352
G2 X131.976 Y118.676 I.153 J-6.734 E.04917
G3 X132.544 Y119.498 I-1.442 J1.603 E.01422
G3 X131.549 Y122.285 I-2.486 J.683 E.04446
G2 X131.422 Y125.536 I1.462 J1.685 E.05144
G3 X132.544 Y126.929 I-3.2 J3.725 E.02538
G3 X131.549 Y129.715 I-2.486 J.683 E.04446
G2 X131.555 Y133.101 I1.482 J1.69 E.05408
G3 X134.606 Y136.523 I-2.908 J5.663 E.06616
G1 X135.002 Y136.479 E.00563
G1 X135.002 Y133.136 E.04717
G3 X135.002 Y130.362 I1.644 J-1.387 E.04252
G1 X135.002 Y125.705 E.0657
G3 X135.002 Y122.932 I1.644 J-1.387 E.04252
G1 X135.002 Y118.275 E.0657
G3 X134.989 Y115.519 I1.642 J-1.386 E.04221
G1 X135.002 Y117.239 E.02426
M204 S10000
G1 X134.865 Y115.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521113
G1 F12600
M204 S4000
G1 X134.9 Y114.813 E.00529
; LINE_WIDTH: 0.478338
G2 X134.937 Y114.469 I-6.315 J-.849 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y114.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y113.163 I-17.721 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y112.847 E.004
; LINE_WIDTH: 0.439585
G2 X134.935 Y112.507 I-6.296 J.183 E.00469
; LINE_WIDTH: 0.479898
G1 X134.9 Y112.187 E.00486
; LINE_WIDTH: 0.521118
G1 X134.865 Y111.867 E.00529
M204 S10000
G1 X134.639 Y111.471 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G1 X134.954 Y111.437 E.00417
G1 X134.954 Y109.448 E.02611
G3 X133.392 Y108.936 I1.342 J-6.73 E.02164
G1 X133.195 Y109.201 E.00433
G3 X134.619 Y111.414 I-4.363 J4.371 E.03482
M204 S10000
G1 X134.47 Y109.805 F30000
; LINE_WIDTH: 0.664828
G1 F9000
M204 S4000
G2 X134.48 Y109.927 I-.038 J.065 E.00693
; WIPE_START
G1 X134.47 Y109.945 E-.02309
G1 X134.389 Y109.945 E-.08923
G1 X134.348 Y109.875 E-.08923
G1 X134.389 Y109.805 E-.08923
G1 X134.47 Y109.805 E-.08922
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X124.053 Y105.054 Z4.48 F30000
G1 X122.835 Y104.498 Z4.48
G1 Z3.88
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G1 X121.104 Y104.498 E.02443
G3 X120.998 Y107.129 I-1.742 J1.248 E.04001
G1 X120.998 Y111.786 E.0657
G3 X120.998 Y114.56 I-1.644 J1.387 E.04252
G1 X120.998 Y119.217 E.0657
G3 X120.998 Y121.99 I-1.644 J1.387 E.04252
G1 X120.998 Y126.647 E.0657
G3 X120.998 Y129.421 I-1.644 J1.387 E.04252
G2 X121.017 Y134.104 I74.508 J2.032 E.06608
G3 X121.306 Y136.389 I-1.65 J1.369 E.03431
G2 X121.766 Y138.056 I14.375 J-3.074 E.02442
M204 S10000
G1 X123.234 Y140.796 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.586467
G1 F12600
M204 S4000
G1 X123.39 Y141.072 E.00589
; LINE_WIDTH: 0.558504
G1 X123.546 Y141.349 E.0056
; LINE_WIDTH: 0.532466
G2 X123.752 Y141.672 I6.115 J-3.669 E.00644
; LINE_WIDTH: 0.491034
G2 X124.774 Y142.928 I6.799 J-4.483 E.02505
G1 X124.865 Y143.018 E.00197
; LINE_WIDTH: 0.540587
G1 X125.237 Y143.361 E.00864
; LINE_WIDTH: 0.58171
G2 X125.629 Y143.686 I6.142 J-7.011 E.00937
M204 S10000
G1 X126.604 Y144.014 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X128.27 Y144.459 I2.476 J-5.923 E.02441
G2 X127.498 Y145.322 I7.337 J7.344 E.01635
G2 X130.869 Y146.873 I7.687 J-12.268 E.05249
G3 X131.549 Y144.576 I2.082 J-.633 E.03579
G2 X132.488 Y143.339 I-2.308 J-2.728 E.02209
G2 X134.606 Y140.477 I-3.58 J-4.863 E.05098
G1 X135.002 Y140.521 E.00563
G1 X135.002 Y145.223 E.06635
G2 X134.668 Y147.486 I1.648 J1.399 E.034
G3 X132.944 Y147.343 I.223 J-13.187 E.02442
M204 S10000
G1 X134.865 Y140.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521115
G1 F12600
M204 S4000
G1 X134.9 Y139.813 E.00529
; LINE_WIDTH: 0.478338
G2 X134.937 Y139.469 I-6.314 J-.849 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y139.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y138.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y137.847 E.004
; LINE_WIDTH: 0.439585
G2 X134.935 Y137.507 I-6.296 J.183 E.00469
; LINE_WIDTH: 0.479898
G1 X134.9 Y137.187 E.00486
; LINE_WIDTH: 0.521118
G1 X134.865 Y136.867 E.00529
; CHANGE_LAYER
; Z_HEIGHT: 3.96
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F12600
G1 X134.9 Y137.187 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 48/105
; update layer progress
M73 L48
M991 S0 P47 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z4.48 I-.071 J-1.824 P1  F30000
G1 X123.391 Y137.635 Z4.48
G1 Z3.96
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.407 Y137.591 E.00065
G3 X128.751 Y132.882 I5.55 J.912 E.10881
G3 X133.609 Y135.341 I.213 J5.608 E.08021
G3 X123.341 Y138.196 I-4.652 J3.162 E.30102
G1 X123.385 Y137.694 E.0071
M204 S250
G1 X123.806 Y137.68 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.819 Y137.659 E.00033
G3 X128.773 Y133.299 I5.138 J.844 E.09384
G3 X132.921 Y135.127 I.167 J5.242 E.06155
G3 X123.758 Y138.218 I-3.964 J3.376 E.26674
G1 X123.801 Y137.74 E.00631
; WIPE_START
M204 S4000
G1 X123.819 Y137.659 E-.01577
G1 X123.93 Y137.106 E-.10707
G1 X124.053 Y136.74 E-.0735
G1 X124.11 Y136.571 E-.03373
G1 X124.347 Y136.059 E-.10717
G1 X124.463 Y135.867 E-.04277
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.889 Y124.432 Z4.56 F30000
G1 X123.33 Y113.308 Z4.56
G1 Z3.96
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.341 Y113.196 E.00159
G3 X128.751 Y107.882 I5.616 J.307 E.1174
G3 X133.609 Y110.341 I.213 J5.608 E.08021
G3 X123.34 Y113.804 I-4.652 J3.162 E.29243
G1 X123.331 Y113.368 E.00616
M204 S250
G1 X123.748 Y113.308 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.758 Y113.218 E.00118
G3 X128.773 Y108.299 I5.199 J.284 E.10124
G3 X132.921 Y110.127 I.167 J5.242 E.06155
G3 X123.758 Y113.782 I-3.964 J3.376 E.25934
G1 X123.749 Y113.368 E.00543
; WIPE_START
M204 S4000
G1 X123.758 Y113.218 E-.02842
G1 X123.809 Y112.657 E-.1071
G1 X123.93 Y112.106 E-.10716
G1 X124.053 Y111.74 E-.0735
G1 X124.11 Y111.571 E-.03373
G1 X124.177 Y111.428 E-.03009
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z4.56 F30000
G1 Z3.96
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.347 J-14.393 E.3238
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.675 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.545 J-5.176 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.505 E.03477
G3 X120.21 Y133.496 I1.879 J-14.696 E.28058
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.808 Y103.852 E.00187
G2 X135.397 Y108.668 I5.193 J-.354 E.09475
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.945 Y108.837 Z4.56 F30000
G1 Z3.96
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.57881
G1 F12600
M204 S4000
G3 X132.018 Y108.169 I182.633 J-254.275 E.02092
M204 S10000
G1 X130.535 Y105.97 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X131.467 Y107.422 I5.879 J-2.75 E.02441
G2 X131.06 Y107.888 I2.74 J2.805 E.00874
G2 X128.102 Y107.568 I-2.221 J6.71 E.04229
G2 X128.486 Y104.498 I-1.298 J-1.722 E.04869
G1 X125.099 Y104.498 E.04778
G3 X125.249 Y105.102 I-.97 J.561 E.00889
G3 X124.035 Y107.424 I-2.85 J-.012 E.03841
G2 X123.831 Y110.389 I1.445 J1.589 E.04631
G2 X123.404 Y115.779 I5.144 J3.119 E.07911
G2 X123.321 Y116.247 I.766 J.378 E.0068
G2 X124.535 Y118.57 I2.85 J-.012 E.03841
G3 X125.249 Y119.963 I-1.452 J1.623 E.02259
G3 X124.035 Y122.285 I-2.85 J-.012 E.03841
G2 X123.321 Y123.678 I1.452 J1.623 E.02259
G2 X124.535 Y126 I2.85 J-.012 E.03841
G3 X125.249 Y127.393 I-1.452 J1.623 E.02259
G3 X124.035 Y129.715 I-2.85 J-.012 E.03841
G2 X123.687 Y132.502 I1.443 J1.595 E.04316
G3 X124.993 Y134.002 I-116.483 J102.667 E.02805
G3 X127.242 Y132.757 I3.978 J4.535 E.03655
G3 X127.036 Y132.037 I1.143 J-.716 E.0107
G3 X128.25 Y129.715 I2.85 J.012 E.03841
G2 X128.964 Y128.322 I-1.452 J-1.623 E.02259
G2 X127.75 Y126 I-2.85 J.012 E.03841
G3 X127.036 Y124.607 I1.452 J-1.623 E.02259
G3 X128.25 Y122.285 I2.85 J.012 E.03841
G2 X128.582 Y119.479 I-1.458 J-1.595 E.04343
M73 P71 R8
G2 X132.033 Y118.646 I.202 J-6.723 E.05068
G3 X132.679 Y119.963 I-1.44 J1.524 E.02114
G3 X131.465 Y122.285 I-2.85 J-.012 E.03841
G2 X130.751 Y123.678 I1.452 J1.623 E.02259
G2 X131.965 Y126 I2.85 J-.012 E.03841
G3 X132.313 Y128.786 I-1.443 J1.595 E.04316
G3 X131.06 Y130.18 I-26.289 J-22.382 E.02644
G2 X131.713 Y133.184 I2.082 J1.121 E.04722
G3 X134.606 Y136.523 I-3.067 J5.58 E.06365
G1 X135.002 Y136.479 E.00563
G1 X135.002 Y133.226 E.0459
G3 X135.002 Y130.433 I1.598 J-1.397 E.04301
G1 X135.002 Y125.796 E.06542
G3 X135.002 Y123.002 I1.598 J-1.397 E.04301
G1 X135.002 Y118.365 E.06542
G3 X135.002 Y115.572 I1.598 J-1.397 E.04301
G1 X135.002 Y117.303 E.02443
M204 S10000
G1 X134.865 Y115.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521113
M73 P71 R7
G1 F12600
M204 S4000
G1 X134.9 Y114.813 E.00529
; LINE_WIDTH: 0.478338
G2 X134.937 Y114.469 I-6.315 J-.849 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y114.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y113.163 I-17.721 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y112.847 E.00399
; LINE_WIDTH: 0.439585
G2 X134.935 Y112.507 I-6.296 J.183 E.00469
; LINE_WIDTH: 0.479898
G1 X134.9 Y112.187 E.00486
; LINE_WIDTH: 0.521118
G1 X134.865 Y111.867 E.00529
M204 S10000
G1 X134.639 Y111.471 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G1 X134.954 Y111.437 E.00417
G1 X134.954 Y109.448 E.02611
G3 X133.392 Y108.936 I1.342 J-6.73 E.02164
G1 X133.195 Y109.201 E.00433
G3 X134.619 Y111.414 I-4.363 J4.371 E.03482
M204 S10000
G1 X134.47 Y109.805 F30000
; LINE_WIDTH: 0.664828
G1 F9000
M204 S4000
G2 X134.48 Y109.927 I-.038 J.065 E.00693
; WIPE_START
G1 X134.47 Y109.945 E-.02309
G1 X134.389 Y109.945 E-.08923
G1 X134.348 Y109.875 E-.08923
G1 X134.389 Y109.805 E-.08923
G1 X134.47 Y109.805 E-.08922
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X124.046 Y105.07 Z4.56 F30000
G1 X122.787 Y104.498 Z4.56
G1 Z3.96
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G1 X121.055 Y104.498 E.02443
G3 X120.998 Y107.22 I-1.651 J1.327 E.04171
G1 X120.998 Y111.857 E.06542
G3 X120.998 Y114.65 I-1.598 J1.397 E.04301
G1 X120.998 Y119.287 E.06542
G3 X120.998 Y122.081 I-1.598 J1.397 E.04301
G1 X120.998 Y126.718 E.06542
G3 X120.998 Y129.511 I-1.598 J1.397 E.04301
G2 X121.02 Y134.175 I74.211 J1.986 E.06582
G3 X121.325 Y136.476 I-1.654 J1.39 E.03457
G2 X121.797 Y138.141 I13.837 J-3.021 E.02442
M204 S10000
G1 X123.234 Y140.796 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.586473
G1 F12600
M204 S4000
G1 X123.39 Y141.072 E.00589
; LINE_WIDTH: 0.558513
G1 X123.546 Y141.349 E.0056
; LINE_WIDTH: 0.532473
G2 X123.752 Y141.672 I6.047 J-3.625 E.00644
; LINE_WIDTH: 0.491036
G2 X124.774 Y142.928 I6.799 J-4.483 E.02505
G1 X124.865 Y143.018 E.00197
; LINE_WIDTH: 0.540587
G1 X125.237 Y143.361 E.00864
; LINE_WIDTH: 0.581704
G2 X125.629 Y143.686 I6.153 J-7.023 E.00937
M204 S10000
G1 X126.674 Y144.042 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X128.346 Y144.467 I3.817 J-11.516 E.02435
G2 X127.533 Y145.343 I10.01 J10.109 E.01687
G2 X130.884 Y146.878 I7.624 J-12.22 E.05215
G3 X131.465 Y144.576 I1.95 J-.732 E.03563
G2 X132.452 Y143.364 I-2.538 J-3.074 E.0222
G2 X134.606 Y140.477 I-3.529 J-4.879 E.05159
G1 X135.002 Y140.521 E.00563
G1 X135.002 Y145.294 E.06734
G2 X134.608 Y147.485 I1.658 J1.43 E.03294
G3 X132.885 Y147.334 I.273 J-13.043 E.02442
M204 S10000
G1 X134.865 Y140.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521115
G1 F12600
M204 S4000
G1 X134.9 Y139.813 E.00529
; LINE_WIDTH: 0.478338
G2 X134.937 Y139.469 I-6.314 J-.849 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y139.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y138.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y137.847 E.00399
; LINE_WIDTH: 0.439585
G2 X134.935 Y137.507 I-6.296 J.183 E.00469
; LINE_WIDTH: 0.479898
G1 X134.9 Y137.187 E.00486
; LINE_WIDTH: 0.521118
G1 X134.865 Y136.867 E.00529
; CHANGE_LAYER
; Z_HEIGHT: 4.04
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F12600
G1 X134.9 Y137.187 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 49/105
; update layer progress
M73 L49
M991 S0 P48 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z4.56 I-.071 J-1.824 P1  F30000
G1 X123.391 Y137.633 Z4.56
G1 Z4.04
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.406 Y137.591 E.00063
G3 X128.736 Y132.883 I5.55 J.912 E.10861
G3 X133.923 Y135.863 I.206 J5.645 E.08895
G3 X123.34 Y138.196 I-4.967 J2.64 E.29241
G1 X123.386 Y137.693 E.00713
M204 S250
G1 X123.806 Y137.678 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.82 Y137.659 E.00031
G3 X128.759 Y133.3 I5.138 J.844 E.09364
G3 X132.921 Y135.127 I.183 J5.239 E.06174
G3 X123.759 Y138.218 I-3.964 J3.376 E.26674
G1 X123.801 Y137.738 E.00634
; WIPE_START
M204 S4000
G1 X123.82 Y137.659 E-.01541
G1 X123.93 Y137.106 E-.10707
G1 X124.049 Y136.753 E-.07076
G1 X124.11 Y136.571 E-.03647
G1 X124.347 Y136.059 E-.10717
G1 X124.464 Y135.865 E-.04312
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.889 Y124.431 Z4.64 F30000
G1 X123.33 Y113.307 Z4.64
G1 Z4.04
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.34 Y113.196 E.00157
G3 X128.736 Y107.883 I5.616 J.308 E.1172
G3 X133.923 Y110.863 I.206 J5.645 E.08895
G3 X123.34 Y113.804 I-4.967 J2.64 E.28382
G1 X123.331 Y113.367 E.00617
M204 S250
G1 X123.748 Y113.307 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.759 Y113.218 E.00117
G3 X128.759 Y108.3 I5.199 J.284 E.10104
G3 X132.921 Y110.127 I.183 J5.239 E.06174
G3 X123.758 Y113.782 I-3.964 J3.376 E.25934
G1 X123.749 Y113.367 E.00545
; WIPE_START
M204 S4000
G1 X123.759 Y113.218 E-.02823
G1 X123.809 Y112.657 E-.1071
G1 X123.93 Y112.106 E-.10716
G1 X124.049 Y111.753 E-.07076
G1 X124.11 Y111.571 E-.03647
G1 X124.177 Y111.427 E-.03028
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z4.64 F30000
G1 Z4.04
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.675 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.545 J-5.177 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.809 Y103.859 E.00196
G2 X135.397 Y108.668 I5.193 J-.361 E.09465
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.945 Y108.837 Z4.64 F30000
G1 Z4.04
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.578813
G1 F12600
M204 S4000
G3 X132.018 Y108.169 I185.114 J-257.721 E.02092
M204 S10000
G1 X130.51 Y105.916 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X131.429 Y107.375 I10.605 J-5.659 E.02436
G2 X130.997 Y107.867 I2.022 J2.214 E.00925
G2 X128.2 Y107.552 I-2.065 J5.773 E.04006
G2 X128.439 Y104.498 I-1.268 J-1.635 E.04866
G1 X125.164 Y104.498 E.0462
G3 X125.236 Y105.566 I-1.968 J.67 E.01528
G3 X123.947 Y107.424 I-3.633 J-1.145 E.03239
G2 X123.851 Y110.355 I1.404 J1.513 E.04602
G2 X123.375 Y115.714 I5.402 J3.181 E.07845
G2 X123.726 Y117.641 I2.291 J.577 E.02848
G3 X125.021 Y119.034 I-695.148 J647.45 E.02684
G3 X124.843 Y121.356 I-2.002 J1.015 E.03454
G2 X123.548 Y122.749 I695.148 J647.45 E.02684
G2 X123.726 Y125.071 I2.002 J1.015 E.03454
G3 X125.021 Y126.464 I-695.148 J647.45 E.02684
G3 X124.843 Y128.786 I-2.002 J1.015 E.03454
G2 X123.548 Y130.18 I695.148 J647.45 E.02684
G2 X123.726 Y132.502 I2.002 J1.015 E.03454
G3 X125.021 Y133.895 I-685.338 J638.331 E.02684
G1 X125.048 Y133.955 E.00093
G3 X127.18 Y132.774 I3.942 J4.603 E.03462
G3 X127.441 Y130.644 I2.077 J-.826 E.03158
G2 X128.736 Y129.251 I-700.154 J-652.107 E.02684
G2 X128.559 Y126.929 I-2.002 J-1.015 E.03454
G3 X127.264 Y125.536 I700.154 J-652.107 E.02684
G3 X127.441 Y123.214 I2.002 J-1.015 E.03454
G2 X128.736 Y121.82 I-690.203 J-642.858 E.02684
G2 X128.54 Y119.477 I-2.001 J-1.012 E.03492
G2 X132.088 Y118.61 I.4 J-6.055 E.05233
G1 X132.452 Y119.034 E.00788
G3 X132.274 Y121.356 I-2.002 J1.015 E.03454
G2 X130.979 Y122.749 I684.606 J637.65 E.02684
G2 X131.157 Y125.071 I2.002 J1.015 E.03454
G3 X132.452 Y126.464 I-695.148 J647.45 E.02684
G3 X131.874 Y129.251 I-2.105 J1.017 E.04316
G2 X130.775 Y130.644 I2.065 J2.758 E.02532
G2 X131.89 Y133.278 I2.684 J.417 E.04249
G3 X134.606 Y136.523 I-3.293 J5.515 E.06083
G1 X135.002 Y136.479 E.00563
G1 X135.002 Y133.325 E.04451
G3 X135.002 Y130.493 I1.491 J-1.416 E.04407
G1 X135.002 Y125.894 E.06488
G3 X135.002 Y123.062 I1.491 J-1.416 E.04407
G1 X135.002 Y118.464 E.06488
G3 X135.002 Y115.632 I1.491 J-1.416 E.04407
G1 X135.002 Y117.363 E.02443
M204 S10000
G1 X134.865 Y115.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521116
G1 F12600
M204 S4000
G1 X134.9 Y114.813 E.00529
; LINE_WIDTH: 0.478339
G2 X134.937 Y114.469 I-6.326 J-.85 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y114.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y113.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y112.847 E.00399
; LINE_WIDTH: 0.439585
G2 X134.935 Y112.507 I-6.288 J.182 E.00469
; LINE_WIDTH: 0.479895
G1 X134.9 Y112.187 E.00486
; LINE_WIDTH: 0.521117
G1 X134.865 Y111.867 E.00529
M204 S10000
G1 X134.639 Y111.471 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G1 X134.954 Y111.437 E.00417
G1 X134.954 Y109.448 E.02611
G3 X133.392 Y108.936 I1.341 J-6.729 E.02164
G1 X133.195 Y109.201 E.00433
G3 X134.619 Y111.414 I-4.363 J4.371 E.03482
M204 S10000
G1 X134.47 Y109.805 F30000
; LINE_WIDTH: 0.664828
G1 F9000
M204 S4000
G2 X134.48 Y109.927 I-.038 J.065 E.00693
; WIPE_START
G1 X134.47 Y109.945 E-.02309
G1 X134.389 Y109.945 E-.08923
G1 X134.348 Y109.875 E-.08923
G1 X134.389 Y109.805 E-.08923
G1 X134.47 Y109.805 E-.08922
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X124.039 Y105.086 Z4.64 F30000
G1 X122.739 Y104.498 Z4.64
G1 Z4.04
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G1 X121.008 Y104.498 E.02443
G3 X121.382 Y105.102 I-1.225 J1.176 E.01009
G3 X120.998 Y107.318 I-1.79 J.831 E.03377
G1 X120.998 Y111.917 E.06488
G3 X121.382 Y112.532 I-1.247 J1.206 E.01031
G3 X120.998 Y114.749 I-1.79 J.831 E.03377
G1 X120.998 Y119.347 E.06488
G3 X121.382 Y119.963 I-1.247 J1.206 E.01031
G3 X120.998 Y122.179 I-1.79 J.831 E.03377
G1 X120.998 Y126.778 E.06488
G3 X121.382 Y127.393 I-1.247 J1.206 E.01031
G3 X120.998 Y129.61 I-1.79 J.831 E.03377
G2 X121.022 Y134.236 I73.588 J1.937 E.06528
G3 X121.349 Y136.583 I-1.673 J1.43 E.03531
G2 X121.834 Y138.243 I13.662 J-3.086 E.02442
M204 S10000
G1 X123.234 Y140.796 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.586467
G1 F12600
M204 S4000
G1 X123.39 Y141.072 E.00589
; LINE_WIDTH: 0.558504
G1 X123.546 Y141.349 E.0056
; LINE_WIDTH: 0.532466
G2 X123.752 Y141.672 I6.115 J-3.669 E.00644
; LINE_WIDTH: 0.491034
G2 X124.774 Y142.928 I6.799 J-4.483 E.02505
G1 X124.865 Y143.018 E.00197
; LINE_WIDTH: 0.540587
G1 X125.237 Y143.361 E.00864
; LINE_WIDTH: 0.58171
G2 X125.629 Y143.686 I6.142 J-7.011 E.00937
M204 S10000
G1 X126.751 Y144.072 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X128.428 Y144.471 I3.375 J-10.465 E.02435
G2 X127.565 Y145.362 I15.392 J15.781 E.0175
G2 X130.898 Y146.881 I7.568 J-12.181 E.05182
G3 X131.378 Y144.576 I1.825 J-.823 E.03551
G2 X132.415 Y143.388 I-2.79 J-3.486 E.02237
G2 X134.606 Y140.477 I-3.481 J-4.898 E.05222
G1 X135.002 Y140.521 E.00563
G1 X135.002 Y145.354 E.06819
G2 X134.543 Y147.483 I1.68 J1.476 E.0321
G3 X132.821 Y147.324 I.338 J-13.042 E.02442
M204 S10000
G1 X134.865 Y140.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521118
G1 F12600
M204 S4000
G1 X134.9 Y139.813 E.00529
; LINE_WIDTH: 0.47834
G2 X134.937 Y139.469 I-6.324 J-.85 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y139.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y138.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y137.847 E.00399
; LINE_WIDTH: 0.439585
G2 X134.935 Y137.507 I-6.288 J.182 E.00469
; LINE_WIDTH: 0.479895
G1 X134.9 Y137.187 E.00486
; LINE_WIDTH: 0.521117
G1 X134.865 Y136.867 E.00529
; CHANGE_LAYER
; Z_HEIGHT: 4.12
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F12600
G1 X134.9 Y137.187 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 50/105
; update layer progress
M73 L50
M991 S0 P49 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z4.64 I-.07 J-1.824 P1  F30000
G1 X123.391 Y137.631 Z4.64
G1 Z4.12
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.407 Y137.591 E.0006
G3 X128.722 Y132.884 I5.55 J.912 E.1084
G3 X133.923 Y135.863 I.221 J5.643 E.08915
G3 X123.341 Y138.196 I-4.967 J2.64 E.29241
G1 X123.386 Y137.691 E.00715
M204 S250
G1 X123.807 Y137.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.82 Y137.659 E.00029
G3 X128.744 Y133.301 I5.138 J.844 E.09345
G3 X132.921 Y135.127 I.198 J5.237 E.06193
G3 X123.759 Y138.219 I-3.964 J3.376 E.26674
G1 X123.801 Y137.736 E.00636
; WIPE_START
M204 S4000
G1 X123.82 Y137.659 E-.01507
G1 X123.93 Y137.106 E-.10707
G1 X124.044 Y136.767 E-.06801
G1 X124.11 Y136.571 E-.03921
G1 X124.347 Y136.059 E-.10717
G1 X124.465 Y135.863 E-.04347
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.89 Y124.429 Z4.72 F30000
G1 X123.33 Y113.306 Z4.72
G1 Z4.12
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.341 Y113.196 E.00156
G3 X128.722 Y107.884 I5.616 J.308 E.11699
G3 X133.923 Y110.863 I.221 J5.644 E.08915
G3 X123.34 Y113.804 I-4.967 J2.64 E.28382
G1 X123.331 Y113.366 E.00619
M204 S250
G1 X123.748 Y113.306 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.759 Y113.219 E.00116
G3 X128.744 Y108.301 I5.199 J.284 E.10084
G3 X132.921 Y110.127 I.198 J5.237 E.06193
G3 X123.759 Y113.782 I-3.964 J3.376 E.25934
G1 X123.749 Y113.366 E.00546
; WIPE_START
M204 S4000
G1 X123.759 Y113.219 E-.02804
G1 X123.809 Y112.657 E-.1071
G1 X123.93 Y112.106 E-.10716
G1 X124.044 Y111.767 E-.06801
G1 X124.11 Y111.571 E-.03921
G1 X124.177 Y111.426 E-.03047
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z4.72 F30000
G1 Z4.12
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.17 E.09837
M204 S250
G1 X135.456 Y108.675 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.545 J-5.177 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.505 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.809 Y103.866 E.00206
G2 X135.397 Y108.668 I5.193 J-.368 E.09456
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.945 Y108.837 Z4.72 F30000
G1 Z4.12
M73 P72 R7
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.57881
G1 F12600
M204 S4000
G3 X132.018 Y108.169 I182.633 J-254.275 E.02092
M204 S10000
G1 X130.488 Y105.859 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X131.391 Y107.329 I9.716 J-4.959 E.02435
G2 X130.932 Y107.841 I1.57 J1.868 E.00974
G2 X128.702 Y107.514 I-1.995 J5.84 E.03199
G1 X128.306 Y107.536 E.0056
G2 X128.823 Y106.959 I-1.766 J-2.106 E.01096
G2 X128.392 Y104.498 I-2.072 J-.906 E.03735
G1 X125.233 Y104.498 E.04457
G3 X124.806 Y106.495 I-2.28 J.557 E.0298
G2 X123.462 Y107.888 I22.923 J23.465 E.02732
G2 X123.87 Y110.325 I2.072 J.906 E.03687
G2 X123.344 Y115.624 I5.373 J3.208 E.07761
G2 X123.763 Y117.641 I2.257 J.583 E.0301
G3 X125.108 Y119.034 I-22.923 J23.465 E.02732
G3 X124.806 Y121.356 I-2.089 J.91 E.03469
G2 X123.462 Y122.749 I22.923 J23.465 E.02732
G2 X123.763 Y125.071 I2.089 J.91 E.03469
G3 X125.108 Y126.464 I-22.923 J23.465 E.02732
G3 X124.806 Y128.786 I-2.089 J.91 E.03469
G2 X123.462 Y130.18 I22.923 J23.465 E.02732
G2 X123.763 Y132.502 I2.089 J.91 E.03469
G3 X125.108 Y133.895 I-22.911 J23.454 E.02732
G1 X125.11 Y133.902 E.0001
G3 X127.111 Y132.793 I3.929 J4.732 E.03246
G3 X127.478 Y130.644 I2.153 J-.738 E.03208
G2 X128.823 Y129.251 I-22.928 J-23.47 E.02732
G2 X128.522 Y126.929 I-2.089 J-.91 E.03469
G3 X127.177 Y125.536 I22.928 J-23.47 E.02732
G3 X127.478 Y123.214 I2.089 J-.91 E.03469
G2 X128.823 Y121.82 I-22.917 J-23.459 E.02732
G2 X128.5 Y119.475 I-2.103 J-.905 E.0351
G2 X132.147 Y118.571 I.442 J-6.023 E.05391
G3 X132.517 Y120.892 I-1.34 J1.404 E.03562
G3 X131.284 Y122.285 I-4.158 J-2.437 E.02641
G2 X130.913 Y124.607 I1.34 J1.405 E.03564
G2 X132.146 Y126 I4.158 J-2.437 E.02641
G3 X132.517 Y128.322 I-1.339 J1.405 E.03564
G3 X131.284 Y129.715 I-4.158 J-2.438 E.02641
G2 X130.913 Y132.037 I1.339 J1.405 E.03564
G2 X132.139 Y133.424 I4.143 J-2.427 E.02627
G3 X134.606 Y136.523 I-3.218 J5.094 E.05694
G1 X135.002 Y136.479 E.00563
G1 X135.002 Y133.433 E.04298
G3 X134.608 Y132.966 I1.447 J-1.623 E.00865
G3 X135.002 Y130.544 I2.073 J-.906 E.03659
G1 X135.002 Y126.002 E.06408
G3 X134.608 Y125.536 I1.447 J-1.623 E.00865
G3 X135.002 Y123.113 I2.073 J-.906 E.0366
G1 X135.002 Y118.572 E.06408
G3 X134.608 Y118.105 I1.447 J-1.623 E.00865
G3 X135.002 Y115.683 I2.073 J-.906 E.03659
G1 X135.002 Y117.414 E.02443
M204 S10000
G1 X134.865 Y115.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521117
G1 F12600
M204 S4000
G1 X134.9 Y114.813 E.00529
; LINE_WIDTH: 0.478339
G2 X134.937 Y114.469 I-6.325 J-.85 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y114.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y113.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y112.847 E.004
; LINE_WIDTH: 0.439585
G2 X134.935 Y112.507 I-6.296 J.183 E.00469
; LINE_WIDTH: 0.479898
G1 X134.9 Y112.187 E.00486
; LINE_WIDTH: 0.521118
G1 X134.865 Y111.867 E.00529
M204 S10000
G1 X134.639 Y111.471 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G1 X134.954 Y111.437 E.00417
G1 X134.954 Y109.448 E.02611
G3 X133.392 Y108.936 I1.342 J-6.73 E.02164
G1 X133.195 Y109.201 E.00433
G3 X134.619 Y111.414 I-4.362 J4.371 E.03482
M204 S10000
G1 X134.47 Y109.805 F30000
; LINE_WIDTH: 0.664828
G1 F9000
M204 S4000
G2 X134.48 Y109.927 I-.038 J.065 E.00693
; WIPE_START
G1 X134.47 Y109.945 E-.02309
G1 X134.389 Y109.945 E-.08923
G1 X134.348 Y109.875 E-.08923
G1 X134.389 Y109.805 E-.08923
G1 X134.47 Y109.805 E-.08922
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X124.031 Y105.102 Z4.72 F30000
G1 X122.69 Y104.498 Z4.72
G1 Z4.12
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G1 X120.998 Y104.498 E.02387
G2 X121.372 Y105.102 I3.712 J-1.879 E.01003
G3 X121 Y107.424 I-1.711 J.917 E.03564
G1 X120.998 Y111.968 E.06411
G3 X121.372 Y112.532 I-1.166 J1.178 E.00962
G3 X121 Y114.854 I-1.711 J.917 E.03564
G1 X120.998 Y119.398 E.06411
G3 X121.372 Y119.963 I-1.166 J1.178 E.00962
G3 X121 Y122.285 I-1.711 J.917 E.03564
G1 X120.998 Y126.829 E.06411
G3 X121.372 Y127.393 I-1.166 J1.178 E.00962
G3 X121 Y129.715 I-1.711 J.917 E.03564
G2 X121.023 Y134.286 I214.963 J1.21 E.06449
G3 X121.392 Y136.681 I-1.709 J1.489 E.03607
G2 X121.875 Y138.357 I11.51 J-2.406 E.02463
M204 S10000
G1 X123.234 Y140.796 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.586467
G1 F12600
M204 S4000
G1 X123.39 Y141.072 E.00589
; LINE_WIDTH: 0.558504
G1 X123.546 Y141.349 E.0056
; LINE_WIDTH: 0.532466
G2 X123.752 Y141.672 I6.115 J-3.669 E.00644
; LINE_WIDTH: 0.491034
G2 X124.774 Y142.928 I6.799 J-4.483 E.02505
G1 X124.865 Y143.018 E.00197
; LINE_WIDTH: 0.540587
G1 X125.237 Y143.361 E.00864
; LINE_WIDTH: 0.581704
G2 X125.629 Y143.686 I6.153 J-7.023 E.00937
M204 S10000
G1 X126.187 Y144.375 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X127.595 Y145.38 I10.311 J-12.966 E.02442
G3 X128.516 Y144.476 I31.214 J30.872 E.0182
G3 X126.832 Y144.105 I1.441 J-10.541 E.02435
; WIPE_START
G1 X127.661 Y144.359 E-.16467
G1 X128.516 Y144.476 E-.16392
G1 X128.322 Y144.665 E-.05141
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.002 Y143.674 Z4.72 F30000
G1 Z4.12
G1 E.4 F1800
G1 F9000
M204 S4000
G1 X135.002 Y145.405 E.02443
G2 X134.475 Y147.482 I1.715 J1.541 E.03144
G3 X130.908 Y146.885 I.489 J-13.87 E.05116
G3 X131.284 Y144.576 I1.71 J-.906 E.03543
G2 X132.378 Y143.414 I-3.069 J-3.982 E.02261
G2 X134.606 Y140.477 I-3.435 J-4.919 E.05286
G1 X134.683 Y140.486 E.0011
G2 X135.002 Y140.863 I1.489 J-.936 E.00699
G1 X135.002 Y142.594 E.02443
M204 S10000
G1 X134.865 Y140.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521117
G1 F12600
M204 S4000
G1 X134.9 Y139.813 E.00529
; LINE_WIDTH: 0.478339
G2 X134.937 Y139.469 I-6.323 J-.85 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y139.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y138.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y137.847 E.004
; LINE_WIDTH: 0.439585
G2 X134.935 Y137.507 I-6.296 J.183 E.00469
; LINE_WIDTH: 0.479898
G1 X134.9 Y137.187 E.00486
; LINE_WIDTH: 0.521118
G1 X134.865 Y136.867 E.00529
; CHANGE_LAYER
; Z_HEIGHT: 4.2
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F12600
G1 X134.9 Y137.187 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 51/105
; update layer progress
M73 L51
M991 S0 P50 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z4.72 I-.07 J-1.824 P1  F30000
G1 X123.391 Y137.629 Z4.72
G1 Z4.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.407 Y137.591 E.00058
G3 X128.707 Y132.884 I5.55 J.912 E.1082
G3 X133.923 Y135.863 I.236 J5.642 E.08936
G3 X123.341 Y138.196 I-4.967 J2.64 E.29241
G1 X123.386 Y137.689 E.00718
M204 S250
G1 X123.807 Y137.674 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.82 Y137.659 E.00026
G3 X128.73 Y133.302 I5.138 J.844 E.09326
G3 X133.263 Y135.576 I.234 J5.188 E.06957
G3 X123.758 Y138.218 I-4.306 J2.927 E.25932
G1 X123.802 Y137.734 E.00639
; WIPE_START
M204 S4000
G1 X123.82 Y137.659 E-.01471
G1 X123.93 Y137.106 E-.10709
G1 X124.11 Y136.571 E-.10719
G1 X124.347 Y136.059 E-.10718
G1 X124.466 Y135.862 E-.04383
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.89 Y124.428 Z4.8 F30000
G1 X123.33 Y113.305 Z4.8
G1 Z4.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.341 Y113.196 E.00154
G3 X128.707 Y107.884 I5.616 J.308 E.11678
G3 X133.923 Y110.863 I.236 J5.642 E.08936
G3 X123.34 Y113.804 I-4.967 J2.64 E.28382
G1 X123.331 Y113.365 E.0062
M204 S250
G1 X123.748 Y113.305 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.758 Y113.218 E.00114
G3 X128.73 Y108.302 I5.199 J.285 E.10066
G3 X133.263 Y110.576 I.234 J5.188 E.06957
G3 X123.758 Y113.782 I-4.306 J2.927 E.25192
G1 X123.749 Y113.365 E.00547
; WIPE_START
M204 S4000
G1 X123.758 Y113.218 E-.02786
G1 X123.809 Y112.657 E-.1071
G1 X123.93 Y112.106 E-.10718
G1 X124.11 Y111.571 E-.10719
G1 X124.178 Y111.425 E-.03067
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z4.8 F30000
G1 Z4.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.675 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.545 J-5.177 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.809 Y103.873 E.00215
G2 X135.397 Y108.668 I5.192 J-.376 E.09447
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.945 Y108.837 Z4.8 F30000
G1 Z4.2
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.578807
G1 F12600
M204 S4000
G3 X132.018 Y108.169 I195.57 J-272.187 E.02092
M204 S10000
G1 X130.463 Y105.794 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X131.347 Y107.274 I9.206 J-4.494 E.02435
G2 X130.861 Y107.813 I1.68 J2.005 E.01027
G2 X128.687 Y107.515 I-2.248 J8.306 E.03104
G1 X128.416 Y107.53 E.00384
G2 X128.916 Y106.959 I-1.785 J-2.072 E.01074
G2 X128.333 Y104.498 I-2.144 J-.792 E.03782
G1 X125.307 Y104.498 E.0427
G3 X124.771 Y106.495 I-2.389 J.429 E.03013
G2 X123.368 Y107.888 I4.272 J5.702 E.02798
G2 X123.889 Y110.292 I2.16 J.791 E.03662
G2 X123.306 Y115.51 I5.074 J3.208 E.07666
G2 X123.799 Y117.641 I2.272 J.597 E.03209
G3 X125.201 Y119.034 I-4.272 J5.702 E.02798
G3 X124.771 Y121.356 I-2.199 J.793 E.03493
G2 X123.368 Y122.749 I4.272 J5.702 E.02798
G2 X123.799 Y125.071 I2.199 J.793 E.03493
G3 X125.201 Y126.464 I-4.272 J5.702 E.02798
G3 X124.771 Y128.786 I-2.199 J.793 E.03493
G2 X123.368 Y130.18 I4.272 J5.702 E.02798
G2 X123.799 Y132.502 I2.199 J.793 E.03493
G3 X125.167 Y133.854 I-4.142 J5.559 E.02722
G3 X127.034 Y132.815 I5.257 J7.252 E.03022
G3 X127.514 Y130.644 I2.25 J-.641 E.03268
G2 X128.916 Y129.251 I-4.272 J-5.703 E.02798
G2 X128.486 Y126.929 I-2.199 J-.793 E.03493
G3 X127.084 Y125.536 I4.272 J-5.703 E.02798
G3 X127.514 Y123.214 I2.199 J-.793 E.03493
G2 X128.916 Y121.82 I-4.272 J-5.703 E.02798
G2 X128.458 Y119.473 I-2.206 J-.788 E.03542
G2 X132.205 Y118.531 I.482 J-6.006 E.05548
G3 X132.632 Y119.034 I-1.582 J1.775 E.00933
G3 X132.201 Y121.356 I-2.199 J.793 E.03493
G2 X130.799 Y122.749 I4.272 J5.702 E.02798
G2 X131.229 Y125.071 I2.199 J.793 E.03493
G3 X132.632 Y126.464 I-4.272 J5.702 E.02798
G3 X132.201 Y128.786 I-2.199 J.793 E.03493
G2 X130.799 Y130.18 I4.272 J5.702 E.02798
G2 X131.229 Y132.502 I2.199 J.793 E.03493
G1 X132.373 Y133.583 E.0222
G3 X134.606 Y136.523 I-3.43 J4.922 E.05294
G1 X135.002 Y136.479 E.00563
G1 X135.002 Y133.525 E.04169
G3 X134.514 Y132.966 I1.75 J-2.02 E.0105
G3 X135.002 Y130.591 I2.184 J-.789 E.036
G1 X135.002 Y126.094 E.06344
G3 X134.514 Y125.536 I1.75 J-2.021 E.0105
G3 X135.002 Y123.16 I2.184 J-.789 E.036
G1 X135.002 Y118.664 E.06344
G3 X134.514 Y118.105 I1.75 J-2.021 E.0105
G3 X135.002 Y115.73 I2.184 J-.789 E.036
G1 X135.002 Y117.461 E.02443
M204 S10000
G1 X134.865 Y115.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521116
G1 F12600
M204 S4000
G1 X134.9 Y114.813 E.00529
; LINE_WIDTH: 0.478339
G2 X134.937 Y114.469 I-6.324 J-.85 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y114.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y113.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y112.847 E.004
; LINE_WIDTH: 0.439585
G2 X134.935 Y112.507 I-6.296 J.183 E.00469
; LINE_WIDTH: 0.479898
G1 X134.9 Y112.187 E.00486
; LINE_WIDTH: 0.521118
G1 X134.865 Y111.867 E.00529
M204 S10000
G1 X134.639 Y111.471 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G1 X134.954 Y111.437 E.00417
G1 X134.954 Y109.448 E.0261
G3 X133.392 Y108.936 I1.343 J-6.734 E.02163
G1 X133.195 Y109.201 E.00433
G3 X134.619 Y111.414 I-4.362 J4.371 E.03482
M204 S10000
G1 X134.47 Y109.805 F30000
; LINE_WIDTH: 0.664828
G1 F9000
M204 S4000
G2 X134.48 Y109.927 I-.038 J.065 E.00693
; WIPE_START
G1 X134.47 Y109.945 E-.02309
G1 X134.389 Y109.945 E-.08923
G1 X134.348 Y109.875 E-.08923
G1 X134.389 Y109.805 E-.08923
G1 X134.47 Y109.805 E-.08922
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X124.033 Y105.099 Z4.8 F30000
G1 X122.7 Y104.498 Z4.8
G1 Z4.2
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G1 X120.998 Y104.498 E.02401
G2 X121.056 Y104.637 I.162 J.015 E.00221
G3 X121.486 Y106.959 I-1.769 J1.529 E.03493
G2 X120.998 Y107.604 I1.611 J1.726 E.01146
G1 X120.998 Y111.958 E.06142
G1 X121.056 Y112.068 E.00175
G3 X121.486 Y114.39 I-1.769 J1.529 E.03493
G2 X120.998 Y115.034 I1.611 J1.726 E.01146
G1 X120.998 Y119.388 E.06142
G1 X121.056 Y119.498 E.00175
G3 X121.486 Y121.82 I-1.769 J1.529 E.03493
G2 X120.998 Y122.465 I1.611 J1.726 E.01146
G1 X120.998 Y126.819 E.06142
G1 X121.056 Y126.929 E.00175
G3 X121.486 Y129.251 I-1.769 J1.529 E.03493
G2 X120.998 Y129.895 I1.611 J1.726 E.01146
G2 X121.024 Y134.298 I70.054 J1.794 E.06213
G2 X121.364 Y134.824 I2.694 J-1.371 E.00885
G3 X121.396 Y136.79 I-1.675 J1.011 E.02907
G2 X121.906 Y138.443 I14.741 J-3.645 E.02442
M204 S10000
G1 X123.234 Y140.796 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.586473
G1 F12600
M204 S4000
G1 X123.39 Y141.072 E.00589
; LINE_WIDTH: 0.558513
G1 X123.546 Y141.349 E.0056
; LINE_WIDTH: 0.532473
G2 X123.752 Y141.672 I6.047 J-3.625 E.00644
; LINE_WIDTH: 0.491036
G2 X124.774 Y142.928 I6.799 J-4.483 E.02505
G1 X124.865 Y143.018 E.00197
; LINE_WIDTH: 0.540587
G1 X125.237 Y143.361 E.00864
; LINE_WIDTH: 0.58171
G2 X125.629 Y143.686 I6.149 J-7.018 E.00937
M204 S10000
G1 X126.218 Y144.399 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X127.629 Y145.4 I9.83 J-12.37 E.02442
G2 X128.61 Y144.481 I-2.789 J-3.962 E.01902
G3 X126.921 Y144.14 I1.33 J-10.947 E.02435
; WIPE_START
G1 X127.661 Y144.359 E-.14667
G1 X128.61 Y144.481 E-.18193
G1 X128.413 Y144.666 E-.0514
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.002 Y143.72 Z4.8 F30000
G1 Z4.2
G1 E.4 F1800
G1 F9000
M204 S4000
G1 X135.002 Y145.452 E.02443
G2 X134.401 Y147.48 I1.743 J1.62 E.03093
G3 X130.916 Y146.887 I.579 J-13.936 E.05001
G3 X130.799 Y145.041 I1.976 J-1.053 E.02691
G3 X132.201 Y143.647 I5.674 J4.309 E.02798
G3 X133.076 Y142.856 I2.94 J2.369 E.01672
G2 X134.599 Y140.498 I-4.267 J-4.426 E.03994
G2 X135.002 Y140.955 I1.832 J-1.212 E.00863
G1 X135.002 Y142.686 E.02443
M204 S10000
G1 X134.865 Y140.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521117
G1 F12600
M204 S4000
G1 X134.9 Y139.813 E.00529
; LINE_WIDTH: 0.478339
G2 X134.937 Y139.469 I-6.323 J-.85 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y139.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y138.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y137.847 E.004
; LINE_WIDTH: 0.439585
G2 X134.935 Y137.507 I-6.296 J.183 E.00469
; LINE_WIDTH: 0.479898
G1 X134.9 Y137.187 E.00486
; LINE_WIDTH: 0.521118
G1 X134.865 Y136.867 E.00529
; CHANGE_LAYER
; Z_HEIGHT: 4.28
; LAYER_HEIGHT: 0.0800004
; WIPE_START
G1 F12600
G1 X134.9 Y137.187 E-.38
; WIPE_END
M73 P73 R7
G1 E-.02 F1800
; layer num/total_layer_count: 52/105
; update layer progress
M73 L52
M991 S0 P51 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z4.8 I-.07 J-1.824 P1  F30000
G1 X123.392 Y137.627 Z4.8
G1 Z4.28
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.407 Y137.591 E.00055
G3 X128.693 Y132.885 I5.55 J.912 E.10799
G3 X133.923 Y135.863 I.251 J5.641 E.08956
G3 X123.341 Y138.196 I-4.966 J2.64 E.2924
G1 X123.386 Y137.687 E.00721
M204 S250
G1 X123.807 Y137.672 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.82 Y137.659 E.00025
G3 X128.716 Y133.302 I5.137 J.844 E.09307
G3 X133.263 Y135.576 I.248 J5.187 E.06976
G3 X123.759 Y138.218 I-4.306 J2.927 E.25932
G1 X123.802 Y137.732 E.00641
; WIPE_START
M204 S4000
G1 X123.82 Y137.659 E-.01436
G1 X123.93 Y137.106 E-.10709
G1 X124.11 Y136.571 E-.10719
G1 X124.347 Y136.059 E-.10718
G1 X124.467 Y135.86 E-.04418
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.89 Y124.426 Z4.88 F30000
G1 X123.33 Y113.304 Z4.88
G1 Z4.28
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.341 Y113.196 E.00153
G3 X128.693 Y107.885 I5.616 J.308 E.11657
G3 X133.923 Y110.863 I.251 J5.641 E.08956
G3 X123.341 Y113.804 I-4.966 J2.64 E.28382
G1 X123.331 Y113.364 E.00621
M204 S250
G1 X123.748 Y113.304 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.759 Y113.218 E.00113
G3 X128.716 Y108.302 I5.199 J.285 E.10047
G3 X133.263 Y110.576 I.248 J5.187 E.06976
G3 X123.758 Y113.782 I-4.306 J2.927 E.25192
G1 X123.749 Y113.364 E.00549
; WIPE_START
M204 S4000
G1 X123.759 Y113.218 E-.02767
G1 X123.809 Y112.657 E-.1071
G1 X123.93 Y112.106 E-.10718
G1 X124.11 Y111.571 E-.10719
G1 X124.178 Y111.424 E-.03086
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z4.88 F30000
G1 Z4.28
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.347 J-14.393 E.3238
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.675 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.546 J-5.177 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.505 E.03477
G3 X120.21 Y133.496 I1.877 J-14.694 E.28059
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.81 Y103.88 E.00224
G2 X135.397 Y108.668 I5.192 J-.383 E.09438
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.945 Y108.837 Z4.88 F30000
G1 Z4.28
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.578805
G1 F12600
M204 S4000
G3 X132.018 Y108.169 I199.583 J-277.743 E.02092
M204 S10000
G1 X130.44 Y105.734 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X131.307 Y107.225 I9.058 J-4.271 E.02435
G2 X130.776 Y107.79 I1.224 J1.681 E.011
G2 X128.673 Y107.516 I-2.154 J8.322 E.03
G1 X128.526 Y107.524 E.00208
G2 X129.019 Y106.959 I-1.241 J-1.582 E.01063
G2 X128.288 Y104.498 I-2.283 J-.661 E.03827
G1 X125.387 Y104.498 E.04092
G3 X124.737 Y106.495 I-2.527 J.281 E.03055
G1 X123.642 Y107.424 E.02026
G1 X123.266 Y107.888 E.00843
G2 X123.903 Y110.269 I2.313 J.657 E.03651
G2 X123.255 Y115.36 I5.061 J3.23 E.0748
G2 X123.833 Y117.641 I2.352 J.618 E.03465
G1 X124.928 Y118.57 E.02026
G1 X125.303 Y119.034 E.00843
G3 X124.737 Y121.356 I-2.343 J.658 E.03525
G1 X123.642 Y122.285 E.02026
G1 X123.266 Y122.749 E.00843
G2 X123.833 Y125.071 I2.343 J.658 E.03525
G1 X124.928 Y126 E.02026
G1 X125.303 Y126.464 E.00843
G3 X124.737 Y128.786 I-2.343 J.658 E.03525
G1 X123.642 Y129.715 E.02026
G1 X123.266 Y130.18 E.00843
G2 X123.833 Y132.502 I2.343 J.658 E.03525
G1 X124.928 Y133.431 E.02026
G1 X125.228 Y133.802 E.00673
G3 X126.951 Y132.848 I5.588 J8.062 E.02783
G3 X127.548 Y130.644 I2.376 J-.539 E.03353
G1 X128.643 Y129.715 E.02026
G1 X129.019 Y129.251 E.00843
G2 X128.452 Y126.929 I-2.343 J-.658 E.03525
G1 X127.357 Y126 E.02026
G1 X126.981 Y125.536 E.00843
G3 X127.548 Y123.214 I2.343 J-.658 E.03525
G1 X128.643 Y122.285 E.02026
G1 X129.019 Y121.82 E.00843
G2 X128.419 Y119.471 I-2.342 J-.654 E.03582
G2 X132.265 Y118.49 I.518 J-6.001 E.05706
G3 X132.734 Y119.034 I-1.199 J1.508 E.01019
G3 X132.167 Y121.356 I-2.343 J.658 E.03525
G1 X131.072 Y122.285 E.02026
G1 X130.697 Y122.749 E.00843
G2 X131.263 Y125.071 I2.343 J.658 E.03525
G1 X132.358 Y126 E.02026
G1 X132.734 Y126.464 E.00843
G3 X132.167 Y128.786 I-2.343 J.658 E.03525
G1 X131.072 Y129.715 E.02026
G1 X130.697 Y130.18 E.00843
G2 X131.263 Y132.502 I2.343 J.658 E.03525
G1 X132.358 Y133.431 E.02026
G1 X132.628 Y133.764 E.00604
G3 X134.606 Y136.523 I-4.346 J5.204 E.04841
G1 X135.002 Y136.479 E.00563
G1 X135.002 Y133.613 E.04044
G3 X134.412 Y132.966 I1.409 J-1.879 E.01242
G3 X135.002 Y130.622 I2.367 J-.651 E.03566
G1 X135.002 Y126.182 E.06263
G3 X134.412 Y125.536 I1.409 J-1.879 E.01242
G3 X135.002 Y123.191 I2.367 J-.651 E.03566
G1 X135.002 Y118.752 E.06263
G3 X134.412 Y118.105 I1.409 J-1.879 E.01242
G3 X135.002 Y115.761 I2.367 J-.651 E.03566
G1 X135.002 Y117.492 E.02443
M204 S10000
G1 X134.865 Y115.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521116
G1 F12600
M204 S4000
G1 X134.9 Y114.813 E.00529
; LINE_WIDTH: 0.478339
G2 X134.937 Y114.469 I-6.324 J-.85 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y114.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y113.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y112.847 E.004
; LINE_WIDTH: 0.439585
G2 X134.935 Y112.507 I-6.296 J.183 E.00469
; LINE_WIDTH: 0.479898
G1 X134.9 Y112.187 E.00486
; LINE_WIDTH: 0.521118
G1 X134.865 Y111.867 E.00529
M204 S10000
G1 X134.639 Y111.471 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G1 X134.954 Y111.437 E.00417
G1 X134.954 Y109.448 E.0261
G3 X133.392 Y108.936 I1.343 J-6.733 E.02163
G1 X133.195 Y109.201 E.00433
G3 X134.619 Y111.414 I-4.363 J4.371 E.03482
M204 S10000
G1 X134.47 Y109.805 F30000
; LINE_WIDTH: 0.664848
G1 F9000
M204 S4000
G2 X134.48 Y109.927 I-.038 J.065 E.00693
; WIPE_START
G1 X134.47 Y109.945 E-.02308
G1 X134.389 Y109.945 E-.08923
G1 X134.348 Y109.875 E-.08923
G1 X134.389 Y109.805 E-.08923
G1 X134.47 Y109.805 E-.08923
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X124.023 Y105.119 Z4.88 F30000
G1 X122.638 Y104.498 Z4.88
G1 Z4.28
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G1 X120.998 Y104.498 E.02314
G2 X121.021 Y104.637 I.155 J.046 E.00206
G3 X121.588 Y106.959 I-1.776 J1.664 E.03525
G2 X120.998 Y107.734 I4.913 J4.356 E.01375
G1 X121.021 Y112.068 E.06114
G3 X121.588 Y114.39 I-1.776 J1.664 E.03525
G2 X120.998 Y115.164 I4.913 J4.356 E.01375
G1 X121.021 Y119.498 E.06114
G3 X121.588 Y121.82 I-1.776 J1.664 E.03525
G2 X120.998 Y122.595 I4.913 J4.356 E.01375
G1 X121.021 Y126.929 E.06114
G3 X121.588 Y129.251 I-1.776 J1.664 E.03525
G2 X120.998 Y130.025 I4.913 J4.356 E.01375
G2 X121.026 Y134.365 I69.051 J1.729 E.06124
G3 X121.684 Y135.753 I-2.299 J1.942 E.02191
G3 X121.418 Y136.892 I-1.384 J.277 E.01702
G2 X121.941 Y138.541 I16.499 J-4.322 E.02442
M204 S10000
G1 X123.234 Y140.796 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.586473
G1 F12600
M204 S4000
G1 X123.39 Y141.072 E.00589
; LINE_WIDTH: 0.558513
G1 X123.546 Y141.349 E.0056
; LINE_WIDTH: 0.532473
G2 X123.752 Y141.672 I6.047 J-3.625 E.00644
; LINE_WIDTH: 0.491036
G2 X124.774 Y142.928 I6.799 J-4.483 E.02505
G1 X124.865 Y143.018 E.00197
; LINE_WIDTH: 0.540587
G1 X125.237 Y143.361 E.00864
; LINE_WIDTH: 0.58171
G2 X125.629 Y143.686 I6.149 J-7.018 E.00937
M204 S10000
G1 X126.241 Y144.417 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X127.655 Y145.415 I9.55 J-12.032 E.02442
G1 X128.716 Y144.487 E.01989
G3 X127.018 Y144.179 I1.425 J-12.687 E.02435
; WIPE_START
G1 X127.661 Y144.359 E-.12675
G1 X128.716 Y144.487 E-.2019
G1 X128.512 Y144.665 E-.05135
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.002 Y143.751 Z4.88 F30000
G1 Z4.28
G1 E.4 F1800
G1 F9000
M204 S4000
G1 X135.002 Y145.483 E.02443
G2 X134.322 Y147.478 I1.84 J1.741 E.03068
G3 X130.921 Y146.888 I.688 J-14.059 E.04881
G3 X130.697 Y145.041 I2.016 J-1.183 E.02701
G1 X131.072 Y144.576 E.00843
G1 X132.167 Y143.647 E.02026
G3 X133.076 Y142.856 I4.055 J3.738 E.01704
G2 X134.568 Y140.59 I-4.316 J-4.465 E.03858
G2 X135.002 Y141.043 I1.413 J-.918 E.00891
G1 X135.002 Y142.774 E.02443
M204 S10000
G1 X134.865 Y140.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521117
G1 F12600
M204 S4000
G1 X134.9 Y139.813 E.00529
; LINE_WIDTH: 0.478339
G2 X134.937 Y139.469 I-6.323 J-.85 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y139.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y138.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y137.847 E.004
; LINE_WIDTH: 0.439585
G2 X134.935 Y137.507 I-6.296 J.183 E.00469
; LINE_WIDTH: 0.479898
G1 X134.9 Y137.187 E.00486
; LINE_WIDTH: 0.521118
G1 X134.865 Y136.867 E.00529
; CHANGE_LAYER
; Z_HEIGHT: 4.36
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F12600
G1 X134.9 Y137.187 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 53/105
; update layer progress
M73 L53
M991 S0 P52 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z4.88 I-.07 J-1.824 P1  F30000
G1 X123.392 Y137.625 Z4.88
G1 Z4.36
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.407 Y137.591 E.00053
G3 X128.678 Y132.886 I5.55 J.912 E.10778
G3 X133.923 Y135.863 I.266 J5.64 E.08976
G3 X123.341 Y138.196 I-4.966 J2.64 E.2924
G1 X123.387 Y137.685 E.00723
M204 S250
G1 X123.807 Y137.671 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.82 Y137.659 E.00023
G3 X128.701 Y133.303 I5.137 J.844 E.09288
G3 X133.263 Y135.576 I.263 J5.186 E.06995
G3 X123.759 Y138.219 I-4.305 J2.927 E.25932
G1 X123.802 Y137.73 E.00643
; WIPE_START
M204 S4000
G1 X123.82 Y137.659 E-.01401
G1 X123.93 Y137.106 E-.10709
G1 X124.11 Y136.571 E-.10719
G1 X124.347 Y136.059 E-.10718
G1 X124.468 Y135.859 E-.04452
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.891 Y124.425 Z4.96 F30000
G1 X123.33 Y113.303 Z4.96
G1 Z4.36
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.341 Y113.196 E.00152
G3 X128.678 Y107.886 I5.616 J.308 E.11637
G3 X133.923 Y110.863 I.266 J5.64 E.08976
G3 X123.341 Y113.804 I-4.966 J2.64 E.28382
G1 X123.331 Y113.363 E.00623
M204 S250
G1 X123.748 Y113.303 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.759 Y113.219 E.00112
G3 X128.701 Y108.303 I5.199 J.285 E.10027
G3 X133.263 Y110.576 I.263 J5.186 E.06995
G3 X123.758 Y113.782 I-4.305 J2.927 E.25192
G1 X123.749 Y113.363 E.0055
; WIPE_START
M204 S4000
G1 X123.759 Y113.219 E-.02748
G1 X123.809 Y112.657 E-.1071
G1 X123.93 Y112.106 E-.10718
G1 X124.11 Y111.571 E-.10719
G1 X124.179 Y111.423 E-.03105
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z4.96 F30000
G1 Z4.36
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.347 J-14.393 E.3238
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.675 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.546 J-5.178 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.28059
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.81 Y103.887 E.00233
G2 X135.397 Y108.668 I5.192 J-.39 E.09429
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.945 Y108.837 Z4.96 F30000
G1 Z4.36
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.578809
G1 F12600
M204 S4000
G3 X132.018 Y108.169 I192.01 J-267.258 E.02092
M204 S10000
G1 X130.417 Y105.673 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X131.265 Y107.173 I9.172 J-4.198 E.02435
G2 X130.68 Y107.763 I.883 J1.461 E.01184
G2 X128.658 Y107.516 I-2.055 J8.438 E.0288
G1 X128.652 Y107.517 E.0001
G2 X129.133 Y106.959 I-.87 J-1.237 E.01049
G2 X128.24 Y104.498 I-2.443 J-.507 E.03888
G1 X125.475 Y104.498 E.03901
G3 X124.704 Y106.495 I-2.703 J.103 E.03105
G1 X123.514 Y107.424 E.02129
G1 X123.152 Y107.888 E.00831
G2 X123.915 Y110.249 I2.494 J.497 E.03656
G2 X123.17 Y115.105 I5.419 J3.317 E.07117
G3 X123.152 Y115.319 I-.079 J.101 E.00358
G2 X123.866 Y117.641 I2.536 J.491 E.03568
G1 X125.055 Y118.57 E.02129
G1 X125.417 Y119.034 E.00831
G3 X124.704 Y121.356 I-2.536 J.491 E.03568
G1 X123.514 Y122.285 E.02129
G1 X123.152 Y122.749 E.00831
G2 X123.866 Y125.071 I2.536 J.491 E.03568
G1 X125.055 Y126 E.02129
G1 X125.417 Y126.464 E.00831
G3 X124.704 Y128.786 I-2.536 J.491 E.03568
G1 X123.514 Y129.715 E.02129
G1 X123.152 Y130.18 E.00831
G2 X123.866 Y132.502 I2.536 J.491 E.03568
G1 X125.055 Y133.431 E.02129
G1 X125.298 Y133.742 E.00557
G3 X126.853 Y132.887 I6.575 J10.115 E.02506
G3 X127.581 Y130.644 I2.55 J-.412 E.03455
G1 X128.771 Y129.715 E.02129
G1 X129.133 Y129.251 E.00831
G2 X128.419 Y126.929 I-2.536 J-.491 E.03568
G1 X127.229 Y126 E.02129
G1 X126.867 Y125.536 E.00831
G3 X127.581 Y123.214 I2.536 J-.491 E.03568
G1 X128.771 Y122.285 E.02129
G1 X129.133 Y121.82 E.00831
G2 X128.381 Y119.469 I-2.504 J-.495 E.03636
G2 X132.329 Y118.447 I.552 J-6.006 E.05869
G3 X132.848 Y119.034 I-.91 J1.327 E.01116
G3 X132.134 Y121.356 I-2.536 J.491 E.03568
G1 X130.945 Y122.285 E.02129
G1 X130.583 Y122.749 E.00831
G2 X131.296 Y125.071 I2.536 J.491 E.03568
G1 X132.486 Y126 E.02129
G1 X132.848 Y126.464 E.00831
G3 X132.134 Y128.786 I-2.536 J.491 E.03568
G1 X130.945 Y129.715 E.02129
G1 X130.583 Y130.18 E.00831
G2 X131.296 Y132.502 I2.536 J.491 E.03568
G1 X132.486 Y133.431 E.02129
G1 X132.848 Y133.895 E.00831
G3 X134.606 Y136.523 I-4.64 J5.006 E.04501
G1 X135.002 Y136.479 E.00563
G1 X135.002 Y133.698 E.03924
G3 X134.298 Y132.966 I1.106 J-1.769 E.01447
G3 X135.002 Y130.656 I2.528 J-.492 E.03546
G1 X135.002 Y126.267 E.06192
G3 X134.298 Y125.536 I1.106 J-1.769 E.01447
G3 X135.002 Y123.226 I2.528 J-.492 E.03546
G1 X135.002 Y118.837 E.06192
G3 X134.298 Y118.105 I1.106 J-1.769 E.01447
G3 X135.002 Y115.795 I2.528 J-.492 E.03546
G1 X135.002 Y117.527 E.02443
M204 S10000
G1 X134.865 Y115.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521116
G1 F12600
M204 S4000
G1 X134.9 Y114.813 E.00529
; LINE_WIDTH: 0.47834
G2 X134.937 Y114.469 I-6.344 J-.852 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y114.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y113.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y112.847 E.00399
; LINE_WIDTH: 0.439585
G2 X134.935 Y112.507 I-6.288 J.182 E.00469
; LINE_WIDTH: 0.479895
G1 X134.9 Y112.187 E.00486
; LINE_WIDTH: 0.521117
G1 X134.865 Y111.867 E.00529
M204 S10000
G1 X134.639 Y111.471 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G1 X134.954 Y111.437 E.00417
G1 X134.954 Y109.448 E.02611
G3 X133.392 Y108.936 I1.341 J-6.729 E.02164
G1 X133.195 Y109.201 E.00433
G3 X134.619 Y111.414 I-4.363 J4.371 E.03482
M204 S10000
G1 X134.47 Y109.805 F30000
; LINE_WIDTH: 0.664828
G1 F9000
M204 S4000
G2 X134.48 Y109.927 I-.038 J.065 E.00693
; WIPE_START
G1 X134.47 Y109.945 E-.02309
G1 X134.389 Y109.945 E-.08923
G1 X134.348 Y109.875 E-.08923
G1 X134.389 Y109.805 E-.08923
G1 X134.47 Y109.805 E-.08922
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X124.015 Y105.139 Z4.96 F30000
G1 X122.578 Y104.498 Z4.96
G1 Z4.36
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G1 X120.998 Y104.498 E.02229
G1 X120.998 Y104.649 E.00214
G3 X121.702 Y106.959 I-1.824 J1.818 E.03546
G3 X120.998 Y107.836 I-14.678 J-11.066 E.01587
M73 P74 R7
G1 X120.998 Y112.08 E.05987
G3 X121.702 Y114.39 I-1.824 J1.818 E.03546
G3 X120.998 Y115.267 I-14.678 J-11.066 E.01587
G1 X120.998 Y119.51 E.05987
G3 X121.702 Y121.82 I-1.824 J1.818 E.03546
G3 X120.998 Y122.697 I-14.678 J-11.066 E.01587
G1 X120.998 Y126.941 E.05987
G3 X121.702 Y129.251 I-1.824 J1.818 E.03546
G3 X120.998 Y130.128 I-14.678 J-11.066 E.01587
G2 X121.026 Y134.379 I67.639 J1.678 E.05999
G3 X121.731 Y135.753 I-2.214 J2.004 E.02203
G3 X121.446 Y137.01 I-1.279 J.371 E.01898
G2 X121.982 Y138.654 I13.341 J-3.433 E.02442
G1 X121.982 Y138.655 E.00001
M204 S10000
G1 X123.234 Y140.796 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.586467
G1 F12600
M204 S4000
G1 X123.39 Y141.072 E.00589
; LINE_WIDTH: 0.558504
G1 X123.546 Y141.349 E.0056
; LINE_WIDTH: 0.532466
G2 X123.752 Y141.672 I6.115 J-3.669 E.00644
; LINE_WIDTH: 0.491033
G2 X124.774 Y142.928 I6.799 J-4.483 E.02505
G1 X124.865 Y143.018 E.00197
; LINE_WIDTH: 0.540611
G1 X125.237 Y143.361 E.00864
; LINE_WIDTH: 0.581729
G2 X125.629 Y143.686 I6.167 J-7.04 E.00937
M204 S10000
G1 X126.263 Y144.434 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X127.679 Y145.429 I9.334 J-11.778 E.02442
G1 X128.835 Y144.493 E.02099
G3 X127.133 Y144.213 I.178 J-6.387 E.02441
; WIPE_START
G1 X127.661 Y144.359 E-.10399
G1 X128.835 Y144.493 E-.22464
G1 X128.625 Y144.663 E-.05137
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.002 Y143.786 Z4.96 F30000
G1 Z4.36
G1 E.4 F1800
G1 F9000
M204 S4000
G1 X135.002 Y145.517 E.02443
G2 X134.235 Y147.476 I1.96 J1.897 E.03047
G3 X130.923 Y146.889 I.821 J-14.261 E.04757
G3 X130.583 Y145.041 I2.102 J-1.343 E.02718
G1 X130.945 Y144.576 E.00831
G1 X132.134 Y143.647 E.02129
G2 X133.523 Y142.384 I-30.504 J-34.926 E.02649
G2 X134.532 Y140.697 I-9.127 J-6.602 E.02777
G2 X135.002 Y141.128 I1.095 J-.721 E.0091
G1 X135.002 Y142.86 E.02443
M204 S10000
G1 X134.865 Y140.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521118
G1 F12600
M204 S4000
G1 X134.9 Y139.813 E.00529
; LINE_WIDTH: 0.47834
G2 X134.937 Y139.469 I-6.343 J-.852 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y139.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y138.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y137.847 E.00399
; LINE_WIDTH: 0.439585
G2 X134.935 Y137.507 I-6.288 J.182 E.00469
; LINE_WIDTH: 0.479895
G1 X134.9 Y137.187 E.00486
; LINE_WIDTH: 0.521117
G1 X134.865 Y136.867 E.00529
; CHANGE_LAYER
; Z_HEIGHT: 4.44
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F12600
G1 X134.9 Y137.187 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 54/105
; update layer progress
M73 L54
M991 S0 P53 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z4.96 I-.069 J-1.824 P1  F30000
G1 X123.392 Y137.624 Z4.96
G1 Z4.44
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.407 Y137.591 E.0005
G3 X128.664 Y132.887 I5.55 J.912 E.10758
G3 X133.923 Y135.863 I.281 J5.639 E.08997
G3 X123.341 Y138.196 I-4.966 J2.64 E.2924
G1 X123.387 Y137.683 E.00726
M204 S250
G1 X123.807 Y137.669 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.82 Y137.659 E.00021
G3 X128.687 Y133.304 I5.138 J.845 E.09269
G3 X133.263 Y135.576 I.277 J5.186 E.07014
G3 X123.758 Y138.218 I-4.306 J2.928 E.25934
G1 X123.802 Y137.729 E.00646
; WIPE_START
M204 S4000
G1 X123.82 Y137.659 E-.01367
G1 X123.93 Y137.106 E-.10709
G1 X124.026 Y136.822 E-.05703
G1 X124.11 Y136.571 E-.05016
G1 X124.347 Y136.059 E-.10718
G1 X124.469 Y135.857 E-.04486
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.891 Y124.423 Z5.04 F30000
G1 X123.33 Y113.302 Z5.04
G1 Z4.44
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.341 Y113.196 E.0015
G3 X128.664 Y107.887 I5.616 J.308 E.11616
G3 X133.923 Y110.863 I.28 J5.639 E.08997
G3 X123.341 Y113.804 I-4.966 J2.64 E.28382
G1 X123.331 Y113.362 E.00624
M204 S250
G1 X123.748 Y113.302 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.758 Y113.218 E.0011
G3 X128.687 Y108.304 I5.199 J.285 E.10009
G3 X133.263 Y110.576 I.277 J5.186 E.07014
G3 X123.758 Y113.782 I-4.306 J2.928 E.25195
G1 X123.749 Y113.362 E.00551
; WIPE_START
M204 S4000
G1 X123.758 Y113.218 E-.02729
G1 X123.809 Y112.657 E-.1071
G1 X123.93 Y112.106 E-.10718
G1 X124.026 Y111.822 E-.05703
G1 X124.11 Y111.571 E-.05016
G1 X124.179 Y111.422 E-.03123
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z5.04 F30000
G1 Z4.44
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.347 J-14.393 E.3238
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.675 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.546 J-5.178 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.875 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.81 Y103.894 E.00242
G2 X135.397 Y108.668 I5.192 J-.397 E.0942
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30502
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.945 Y108.837 Z5.04 F30000
G1 Z4.44
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.57881
G1 F12600
M204 S4000
G3 X132.018 Y108.169 I188.292 J-262.111 E.02092
M204 S10000
G1 X130.392 Y105.608 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X131.222 Y107.12 I9.611 J-4.295 E.02435
G2 X130.568 Y107.732 I.588 J1.283 E.01286
G2 X128.803 Y107.509 I-2.179 J10.133 E.02513
G2 X129.261 Y106.959 I-.591 J-.96 E.01027
G1 X129.299 Y106.495 E.00657
G1 X129.047 Y105.566 E.01358
G2 X128.19 Y104.498 I-2.648 J1.246 E.0195
G1 X125.573 Y104.498 E.03693
G3 X124.672 Y106.495 I-2.825 J-.073 E.03174
G1 X123.363 Y107.424 E.02265
G1 X123.023 Y107.888 E.00811
G2 X123.898 Y110.21 I2.759 J.287 E.03629
G2 X123.173 Y115.114 I5.671 J3.344 E.07171
G1 X123.023 Y115.319 E.00357
G2 X123.898 Y117.641 I2.759 J.287 E.03629
G1 X125.207 Y118.57 E.02265
G1 X125.546 Y119.034 E.00811
G3 X124.672 Y121.356 I-2.759 J.287 E.03629
G1 X123.363 Y122.285 E.02265
G1 X123.023 Y122.749 E.00811
G2 X123.898 Y125.071 I2.759 J.287 E.03629
G1 X125.207 Y126 E.02265
G1 X125.546 Y126.464 E.00811
G3 X124.672 Y128.786 I-2.759 J.287 E.03629
G1 X123.363 Y129.715 E.02265
G1 X123.023 Y130.18 E.00811
G2 X123.898 Y132.502 I2.759 J.287 E.03629
G1 X125.207 Y133.431 E.02265
G1 X125.388 Y133.678 E.00432
G3 X126.736 Y132.934 I3.676 J5.067 E.02178
G3 X127.613 Y130.644 I2.76 J-.255 E.03583
G1 X128.922 Y129.715 E.02265
G1 X129.261 Y129.251 E.00811
G2 X128.387 Y126.929 I-2.759 J-.287 E.03629
G1 X127.078 Y126 E.02265
G1 X126.739 Y125.536 E.00811
G3 X127.613 Y123.214 I2.759 J-.287 E.03629
G1 X128.922 Y122.285 E.02265
G1 X129.261 Y121.82 E.00811
G2 X128.342 Y119.466 I-2.833 J-.25 E.03694
G2 X132.398 Y118.4 I.585 J-6.022 E.06043
G3 X132.977 Y119.034 I-.658 J1.181 E.01232
G3 X132.102 Y121.356 I-2.759 J.287 E.03629
G1 X130.793 Y122.285 E.02265
G1 X130.454 Y122.749 E.00811
G2 X131.328 Y125.071 I2.759 J.287 E.03629
G1 X132.637 Y126 E.02265
G1 X132.977 Y126.464 E.00811
G3 X132.102 Y128.786 I-2.759 J.287 E.03629
G1 X130.793 Y129.715 E.02265
G1 X130.454 Y130.18 E.00811
G2 X131.328 Y132.502 I2.759 J.287 E.03629
G1 X132.637 Y133.431 E.02265
G1 X132.977 Y133.895 E.00811
G1 X132.991 Y134.072 E.00251
G3 X134.606 Y136.523 I-4.974 J5.034 E.0417
G1 X135.002 Y136.479 E.00563
G1 X135.002 Y133.781 E.03807
G3 X134.169 Y132.966 I.801 J-1.652 E.01673
G3 X135.002 Y130.692 I2.69 J-.304 E.03542
G1 X135.002 Y126.35 E.06125
G3 X134.169 Y125.536 I.801 J-1.652 E.01673
G3 X135.002 Y123.262 I2.69 J-.304 E.03542
G1 X135.002 Y118.92 E.06125
G3 X134.169 Y118.105 I.801 J-1.652 E.01673
G3 X135.002 Y115.831 I2.69 J-.304 E.03542
G1 X135.002 Y117.562 E.02443
M204 S10000
G1 X134.865 Y115.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521125
G1 F12600
M204 S4000
G1 X134.9 Y114.813 E.00529
; LINE_WIDTH: 0.478341
G2 X134.937 Y114.469 I-6.318 J-.849 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y114.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y113.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y112.847 E.004
; LINE_WIDTH: 0.439585
G2 X134.935 Y112.507 I-6.296 J.183 E.00469
; LINE_WIDTH: 0.479898
G1 X134.9 Y112.187 E.00486
; LINE_WIDTH: 0.521118
G1 X134.865 Y111.867 E.00529
M204 S10000
G1 X134.639 Y111.471 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G1 X134.954 Y111.437 E.00417
G1 X134.954 Y109.448 E.02611
G3 X133.392 Y108.936 I1.342 J-6.73 E.02164
G1 X133.195 Y109.201 E.00433
G3 X134.619 Y111.414 I-4.363 J4.371 E.03482
M204 S10000
G1 X134.47 Y109.805 F30000
; LINE_WIDTH: 0.664828
G1 F9000
M204 S4000
G2 X134.48 Y109.927 I-.038 J.065 E.00693
; WIPE_START
G1 X134.47 Y109.945 E-.02309
G1 X134.389 Y109.945 E-.08923
G1 X134.348 Y109.875 E-.08923
G1 X134.389 Y109.805 E-.08923
G1 X134.47 Y109.805 E-.08922
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X124.009 Y105.151 Z5.04 F30000
G1 X122.542 Y104.498 Z5.04
G1 Z4.44
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G1 X120.998 Y104.498 E.02178
G1 X120.998 Y104.685 E.00264
G3 X121.869 Y106.495 I-2.216 J2.18 E.02885
G1 X121.831 Y106.959 E.00657
G3 X120.998 Y107.921 I-3.578 J-2.257 E.01802
G1 X120.998 Y112.116 E.05918
G3 X121.869 Y113.925 I-2.216 J2.18 E.02885
G1 X121.831 Y114.39 E.00657
G3 X120.998 Y115.352 I-3.578 J-2.257 E.01802
G1 X120.998 Y119.546 E.05918
G3 X121.869 Y121.356 I-2.216 J2.18 E.02885
G1 X121.831 Y121.82 E.00657
G3 X120.998 Y122.782 I-3.577 J-2.257 E.01802
G1 X120.998 Y126.977 E.05918
G3 X121.869 Y128.786 I-2.216 J2.18 E.02885
G1 X121.831 Y129.251 E.00657
G3 X120.998 Y130.213 I-3.577 J-2.257 E.01802
G2 X121.033 Y134.447 I58.841 J1.637 E.05976
G3 X121.869 Y136.217 I-2.215 J2.129 E.0281
G1 X121.831 Y136.681 E.00657
G1 X121.492 Y137.146 E.00811
G2 X122.04 Y138.79 I38.701 J-12 E.02445
M204 S10000
G1 X123.234 Y140.796 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.586467
G1 F12600
M204 S4000
G1 X123.39 Y141.072 E.00589
; LINE_WIDTH: 0.558504
G1 X123.546 Y141.349 E.0056
; LINE_WIDTH: 0.532466
G2 X123.752 Y141.672 I6.115 J-3.669 E.00644
; LINE_WIDTH: 0.491033
G2 X124.774 Y142.928 I6.799 J-4.483 E.02505
G1 X124.865 Y143.018 E.00197
; LINE_WIDTH: 0.540611
G1 X125.237 Y143.361 E.00864
; LINE_WIDTH: 0.581724
G2 X125.629 Y143.686 I6.23 J-7.116 E.00937
M204 S10000
G1 X126.284 Y144.451 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X127.701 Y145.442 I9.16 J-11.58 E.02442
G1 X128.979 Y144.498 E.02242
G3 X127.272 Y144.251 I.925 J-12.44 E.02435
M204 S10000
G1 X135.002 Y143.822 F30000
G1 F9000
M204 S4000
G1 X135.002 Y145.553 E.02443
G2 X134.14 Y147.474 I1.897 J2.005 E.03048
G3 X130.921 Y146.888 I.994 J-14.599 E.04626
G3 X130.454 Y145.041 I2.261 J-1.555 E.02746
G1 X130.793 Y144.576 E.00811
G1 X132.102 Y143.647 E.02265
G2 X134.478 Y140.819 I-3.694 J-5.515 E.0528
G1 X135.002 Y141.211 E.00923
G1 X135.002 Y142.943 E.02443
M204 S10000
G1 X134.865 Y140.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521125
G1 F12600
M204 S4000
G1 X134.9 Y139.813 E.00529
; LINE_WIDTH: 0.478342
G2 X134.937 Y139.469 I-6.317 J-.849 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y139.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y138.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y137.847 E.004
; LINE_WIDTH: 0.439585
G2 X134.935 Y137.507 I-6.296 J.183 E.00469
; LINE_WIDTH: 0.479898
G1 X134.9 Y137.187 E.00486
; LINE_WIDTH: 0.521118
G1 X134.865 Y136.867 E.00529
; CHANGE_LAYER
; Z_HEIGHT: 4.52
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F12600
G1 X134.9 Y137.187 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 55/105
; update layer progress
M73 L55
M991 S0 P54 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z5.04 I-.069 J-1.824 P1  F30000
G1 X123.392 Y137.622 Z5.04
G1 Z4.52
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.407 Y137.591 E.00048
G3 X128.65 Y132.888 I5.55 J.912 E.10737
G3 X133.923 Y135.863 I.295 J5.638 E.09017
G3 X123.341 Y138.196 I-4.966 J2.64 E.2924
G1 X123.387 Y137.682 E.00728
M204 S250
G1 X123.808 Y137.667 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.82 Y137.659 E.0002
G3 X128.672 Y133.305 I5.137 J.844 E.0925
G3 X133.263 Y135.576 I.292 J5.185 E.07033
G3 X123.759 Y138.219 I-4.305 J2.927 E.25932
G1 X123.802 Y137.727 E.00648
; WIPE_START
M204 S4000
G1 X123.82 Y137.659 E-.01334
G1 X123.93 Y137.106 E-.10709
G1 X124.11 Y136.571 E-.10719
G1 X124.347 Y136.059 E-.10718
G1 X124.47 Y135.856 E-.0452
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.892 Y124.422 Z5.12 F30000
M73 P74 R6
G1 X123.33 Y113.301 Z5.12
G1 Z4.52
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.341 Y113.196 E.00149
G3 X128.65 Y107.888 I5.616 J.308 E.11597
G3 X133.923 Y110.863 I.295 J5.638 E.09017
G3 X123.34 Y113.804 I-4.967 J2.64 E.28384
G1 X123.331 Y113.361 E.00626
M204 S250
G1 X123.748 Y113.301 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.759 Y113.219 E.00109
G3 X128.672 Y108.305 I5.198 J.285 E.09989
G3 X133.263 Y110.576 I.292 J5.185 E.07033
G3 X123.759 Y113.782 I-4.305 J2.927 E.25192
G1 X123.749 Y113.361 E.00553
; WIPE_START
M204 S4000
G1 X123.759 Y113.219 E-.02711
G1 X123.809 Y112.657 E-.1071
G1 X123.93 Y112.106 E-.10718
G1 X124.021 Y111.835 E-.05428
G1 X124.11 Y111.571 E-.05291
G1 X124.18 Y111.421 E-.03142
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z5.12 F30000
G1 Z4.52
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.347 J-14.393 E.3238
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.17 E.09837
M204 S250
G1 X135.456 Y108.675 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.546 J-5.178 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.505 E.03477
G3 X120.21 Y133.496 I1.875 J-14.692 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.811 Y103.901 E.00251
G2 X135.397 Y108.668 I5.191 J-.405 E.09411
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.945 Y108.838 Z5.12 F30000
G1 Z4.52
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.578807
G1 F12600
M204 S4000
G3 X132.018 Y108.169 I201.3 J-280.111 E.02092
M204 S10000
G1 X130.372 Y105.557 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X131.187 Y107.077 I10.278 J-4.534 E.02435
G1 X130.6 Y107.424 E.00963
G1 X130.428 Y107.693 E.0045
G2 X128.982 Y107.502 I-1.574 J6.351 E.02062
G1 X129.115 Y107.424 E.00218
G1 X129.411 Y106.959 E.00776
G2 X128.15 Y104.498 I-3.062 J.015 E.04048
G1 X125.681 Y104.498 E.03484
G3 X125.078 Y106.031 I-4.546 J-.904 E.02336
G3 X123.169 Y107.424 I-4.859 J-4.652 E.03351
G1 X122.874 Y107.888 E.00776
G2 X123.929 Y110.21 I3.032 J.023 E.03714
G2 X123.128 Y114.918 I5.118 J3.292 E.06924
G1 X122.874 Y115.319 E.00669
G2 X123.492 Y117.176 I3.895 J-.264 E.02792
G2 X125.4 Y118.57 I4.859 J-4.652 E.03351
G1 X125.696 Y119.034 E.00776
G3 X125.078 Y120.892 I-3.895 J-.264 E.02792
G3 X123.169 Y122.285 I-4.859 J-4.652 E.03351
G1 X122.874 Y122.749 E.00776
G2 X123.492 Y124.607 I3.895 J-.264 E.02792
G2 X125.4 Y126 I4.859 J-4.652 E.03351
G1 X125.696 Y126.464 E.00776
G3 X125.078 Y128.322 I-3.895 J-.264 E.02792
G3 X123.169 Y129.715 I-4.859 J-4.653 E.03351
G1 X122.874 Y130.18 E.00776
G2 X123.492 Y132.037 I3.895 J-.264 E.02792
G2 X125.4 Y133.431 I4.859 J-4.653 E.03351
G1 X125.506 Y133.597 E.00279
G3 X126.602 Y132.987 I3.574 J5.127 E.01773
G3 X127.207 Y131.108 I3.098 J-.039 E.02833
G3 X129.115 Y129.715 I4.859 J4.653 E.03351
G1 X129.411 Y129.251 E.00776
G2 X128.793 Y127.393 I-3.895 J.264 E.02792
G2 X126.885 Y126 I-4.859 J4.653 E.03351
G1 X126.589 Y125.536 E.00776
G3 X127.207 Y123.678 I3.896 J.264 E.02792
G3 X129.115 Y122.285 I4.859 J4.653 E.03351
G1 X129.411 Y121.82 E.00776
G2 X128.306 Y119.464 I-3.151 J.041 E.03784
G2 X132.466 Y118.354 I.615 J-6.045 E.06209
G3 X133.126 Y119.034 I-.337 J.988 E.01388
G3 X132.508 Y120.892 I-3.895 J-.264 E.02792
G3 X130.6 Y122.285 I-4.859 J-4.653 E.03351
G1 X130.304 Y122.749 E.00776
G2 X130.922 Y124.607 I3.895 J-.264 E.02792
G2 X132.831 Y126 I4.859 J-4.652 E.03351
G1 X133.126 Y126.464 E.00776
G3 X132.508 Y128.322 I-3.895 J-.264 E.02792
G3 X130.6 Y129.715 I-4.859 J-4.653 E.03351
G1 X130.304 Y130.18 E.00776
G2 X130.922 Y132.037 I3.895 J-.264 E.02792
G2 X132.831 Y133.431 I4.859 J-4.653 E.03351
G1 X133.126 Y133.895 E.00776
G1 X133.113 Y134.183 E.00407
G3 X134.606 Y136.522 I-4.263 J4.366 E.03949
G1 X135.002 Y136.479 E.00563
G1 X135.002 Y133.836 E.03729
G1 X134.315 Y133.431 E.01126
G1 X134.02 Y132.966 E.00776
G1 X134.041 Y132.502 E.00656
G3 X135.002 Y130.721 I3.248 J.604 E.02902
G1 X135.002 Y126.406 E.06088
G1 X134.315 Y126 E.01126
G1 X134.02 Y125.536 E.00776
G1 X134.041 Y125.071 E.00656
G3 X135.002 Y123.291 I3.248 J.604 E.02902
G1 X135.002 Y118.975 E.06088
G1 X134.315 Y118.57 E.01126
G1 X134.02 Y118.105 E.00776
G1 X134.041 Y117.641 E.00656
G3 X135.002 Y115.86 I3.248 J.604 E.02902
G1 X135.002 Y117.591 E.02443
M204 S10000
G1 X134.865 Y115.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521117
G1 F12600
M204 S4000
G1 X134.9 Y114.813 E.00529
; LINE_WIDTH: 0.478339
G2 X134.937 Y114.469 I-6.335 J-.851 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y114.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y113.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y112.847 E.004
; LINE_WIDTH: 0.439585
G2 X134.935 Y112.507 I-6.296 J.183 E.00469
; LINE_WIDTH: 0.479898
M73 P75 R6
G1 X134.9 Y112.187 E.00486
; LINE_WIDTH: 0.521118
G1 X134.865 Y111.867 E.00529
M204 S10000
G1 X134.631 Y111.472 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G1 X134.954 Y111.437 E.00428
G1 X134.954 Y109.448 E.02611
G3 X133.392 Y108.936 I1.342 J-6.73 E.02163
G1 X133.195 Y109.201 E.00433
G3 X133.949 Y110.098 I-3.817 J3.973 E.01541
G1 X134.426 Y110.955 E.01288
G1 X134.608 Y111.416 E.00651
M204 S10000
G1 X134.469 Y109.805 F30000
; LINE_WIDTH: 0.665528
G1 F9000
M204 S4000
G2 X134.48 Y109.927 I-.038 J.065 E.00694
; WIPE_START
G1 X134.469 Y109.945 E-.02315
G1 X134.388 Y109.945 E-.08921
G1 X134.348 Y109.875 E-.08921
G1 X134.388 Y109.805 E-.08921
G1 X134.469 Y109.805 E-.08921
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X124.005 Y105.16 Z5.12 F30000
G1 X122.513 Y104.498 Z5.12
G1 Z4.52
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G1 X120.998 Y104.498 E.02137
G1 X120.998 Y104.714 E.00305
G3 X121.959 Y106.495 I-2.286 J2.385 E.02902
G1 X121.98 Y106.959 E.00656
G1 X121.685 Y107.424 E.00776
G1 X120.998 Y107.829 E.01126
G1 X120.998 Y112.145 E.06088
G3 X121.959 Y113.925 I-2.286 J2.385 E.02902
G1 X121.98 Y114.39 E.00656
G1 X121.685 Y114.854 E.00776
G1 X120.998 Y115.26 E.01126
G1 X120.998 Y119.575 E.06088
G3 X121.959 Y121.356 I-2.286 J2.385 E.02902
G1 X121.98 Y121.82 E.00656
G1 X121.685 Y122.285 E.00776
G1 X120.998 Y122.69 E.01126
G1 X120.998 Y127.006 E.06088
G3 X121.959 Y128.786 I-2.286 J2.385 E.02902
G1 X121.98 Y129.251 E.00656
G1 X121.685 Y129.715 E.00776
G1 X120.998 Y130.121 E.01126
G2 X121.035 Y134.476 I55.92 J1.699 E.06146
G3 X121.959 Y136.217 I-2.292 J2.332 E.02825
G1 X121.98 Y136.681 E.00656
G1 X121.685 Y137.146 E.00776
G1 X121.515 Y137.246 E.00278
G2 X122.912 Y140.553 I13.548 J-3.776 E.05078
G1 X123.255 Y140.359 E.00556
G3 X123.03 Y139.471 I3.972 J-1.479 E.01295
G2 X122.895 Y138.075 I-11.486 J.408 E.0198
G3 X123.085 Y137.278 I.664 J-.262 E.01231
G3 X123.67 Y135.655 I11.762 J3.325 E.02435
; WIPE_START
G1 X123.377 Y136.279 E-.13104
G1 X123.085 Y137.278 E-.19761
G1 X122.94 Y137.506 E-.05136
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.234 Y140.796 Z5.12 F30000
G1 Z4.52
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.586467
G1 F12600
M204 S4000
G1 X123.39 Y141.072 E.00589
; LINE_WIDTH: 0.558504
G1 X123.546 Y141.349 E.0056
; LINE_WIDTH: 0.532466
G2 X123.752 Y141.672 I6.115 J-3.669 E.00644
; LINE_WIDTH: 0.491033
G2 X124.774 Y142.928 I6.799 J-4.483 E.02505
G1 X124.865 Y143.018 E.00197
; LINE_WIDTH: 0.540611
G1 X125.237 Y143.361 E.00864
; LINE_WIDTH: 0.581724
G2 X125.629 Y143.686 I6.227 J-7.112 E.00937
M204 S10000
G1 X126.301 Y144.464 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X127.72 Y145.453 I9.04 J-11.449 E.02442
G2 X129.172 Y144.487 I-9.369 J-15.655 E.02461
G3 X127.458 Y144.303 I.278 J-10.64 E.02435
M204 S10000
G1 X135.002 Y143.851 F30000
G1 F9000
M204 S4000
G1 X135.002 Y145.582 E.02443
G2 X134.041 Y147.363 I2.286 J2.384 E.02902
G1 X134.036 Y147.466 E.00146
G3 X130.915 Y146.886 I1.882 J-18.832 E.04483
G3 X130.304 Y145.041 I3.279 J-2.109 E.02772
G1 X130.6 Y144.576 E.00776
G2 X133.523 Y142.384 I-5.335 J-10.158 E.05177
G2 X134.428 Y140.928 I-4.971 J-4.099 E.02426
G1 X135.002 Y141.267 E.00941
G1 X135.002 Y142.998 E.02443
M204 S10000
G1 X134.865 Y140.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521115
G1 F12600
M204 S4000
G1 X134.9 Y139.813 E.00529
; LINE_WIDTH: 0.478339
G2 X134.937 Y139.469 I-6.334 J-.851 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y139.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y138.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y137.847 E.00399
; LINE_WIDTH: 0.439584
G2 X134.935 Y137.507 I-6.28 J.182 E.00469
; LINE_WIDTH: 0.479892
G1 X134.9 Y137.187 E.00486
; LINE_WIDTH: 0.521116
G1 X134.865 Y136.867 E.00529
; CHANGE_LAYER
; Z_HEIGHT: 4.6
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F12600
G1 X134.9 Y137.187 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 56/105
; update layer progress
M73 L56
M991 S0 P55 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z5.12 I-.069 J-1.824 P1  F30000
G1 X123.392 Y137.62 Z5.12
G1 Z4.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.407 Y137.591 E.00046
G3 X128.635 Y132.888 I5.55 J.912 E.10717
G3 X133.923 Y135.863 I.31 J5.637 E.09037
G3 X123.341 Y138.196 I-4.966 J2.64 E.2924
G1 X123.387 Y137.68 E.00731
M204 S250
G1 X123.808 Y137.665 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.82 Y137.659 E.00018
G3 X128.658 Y133.306 I5.137 J.844 E.09231
G3 X133.263 Y135.576 I.306 J5.184 E.07052
G3 X123.759 Y138.219 I-4.305 J2.927 E.25932
G1 X123.803 Y137.725 E.0065
; WIPE_START
M204 S4000
G1 X123.82 Y137.659 E-.013
G1 X123.93 Y137.106 E-.10709
G1 X124.11 Y136.571 E-.10719
G1 X124.347 Y136.059 E-.10718
G1 X124.471 Y135.854 E-.04554
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.892 Y124.42 Z5.2 F30000
G1 X123.33 Y113.3 Z5.2
G1 Z4.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.341 Y113.196 E.00148
G3 X128.635 Y107.888 I5.616 J.308 E.11576
G3 X133.923 Y110.863 I.309 J5.637 E.09037
G3 X123.341 Y113.804 I-4.966 J2.64 E.28382
G1 X123.331 Y113.36 E.00627
M204 S250
G1 X123.748 Y113.3 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.759 Y113.219 E.00108
G3 X128.658 Y108.306 I5.199 J.285 E.0997
G3 X133.263 Y110.576 I.306 J5.184 E.07052
G3 X123.759 Y113.782 I-4.305 J2.927 E.25192
G1 X123.749 Y113.36 E.00554
; WIPE_START
M204 S4000
G1 X123.759 Y113.219 E-.02692
G1 X123.809 Y112.657 E-.1071
G1 X123.93 Y112.106 E-.10718
G1 X124.11 Y111.571 E-.10719
G1 X124.18 Y111.42 E-.03161
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z5.2 F30000
G1 Z4.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.347 J-14.393 E.3238
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.17 E.09837
M204 S250
G1 X135.456 Y108.675 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.546 J-5.179 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.874 J-14.691 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.811 Y103.908 E.00261
G2 X135.397 Y108.668 I5.191 J-.412 E.09402
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.945 Y108.837 Z5.2 F30000
G1 Z4.6
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.578814
G1 F12600
M204 S4000
G3 X132.018 Y108.169 I186.778 J-260.004 E.02092
M204 S10000
G1 X130.346 Y105.488 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X131.141 Y107.019 I6.117 J-2.207 E.02441
G1 X130.309 Y107.424 E.01306
G1 X130.224 Y107.638 E.00325
G2 X129.219 Y107.515 I-1.068 J4.561 E.01431
G1 X129.407 Y107.424 E.00295
G2 X129.489 Y106.495 I-.651 J-.526 E.01395
G2 X128.092 Y104.498 I-3.251 J.787 E.03519
G1 X125.804 Y104.498 E.03228
G1 X125.774 Y104.637 E.00201
G3 X124.611 Y106.495 I-3.543 J-.926 E.0314
G3 X122.878 Y107.424 I-6.296 J-9.663 E.02777
G1 X122.695 Y107.888 E.00705
G2 X123.946 Y110.198 I3.852 J-.593 E.0378
G2 X123.092 Y114.75 I5.395 J3.369 E.06689
G1 X122.878 Y114.854 E.00335
G1 X122.695 Y115.319 E.00705
G2 X123.959 Y117.641 I3.856 J-.594 E.03805
G2 X125.691 Y118.57 I6.296 J-9.663 E.02777
G1 X125.875 Y119.034 E.00705
G3 X124.611 Y121.356 I-3.856 J-.594 E.03805
G3 X122.878 Y122.285 I-6.296 J-9.663 E.02777
G1 X122.695 Y122.749 E.00705
G2 X123.959 Y125.071 I3.856 J-.594 E.03805
G2 X125.691 Y126 I6.296 J-9.663 E.02777
G1 X125.875 Y126.464 E.00705
G3 X124.611 Y128.786 I-3.856 J-.594 E.03805
G3 X122.878 Y129.715 I-6.296 J-9.663 E.02777
G1 X122.695 Y130.18 E.00705
G2 X123.959 Y132.502 I3.856 J-.594 E.03805
G2 X125.691 Y133.431 I6.297 J-9.665 E.02777
G1 X125.704 Y133.463 E.0005
G3 X126.431 Y133.055 I2.24 J3.138 E.01179
G3 X127.674 Y130.644 I3.468 J.262 E.03931
G3 X129.407 Y129.715 I6.297 J9.665 E.02777
G1 X129.59 Y129.251 E.00705
G2 X128.326 Y126.929 I-3.856 J.594 E.03805
G2 X126.593 Y126 I-6.297 J9.665 E.02777
G1 X126.41 Y125.536 E.00705
G3 X127.674 Y123.214 I3.856 J.594 E.03805
G3 X129.407 Y122.285 I6.297 J9.665 E.02777
G1 X129.59 Y121.82 E.00705
G2 X128.256 Y119.457 I-3.575 J.46 E.03926
G2 X132.555 Y118.294 I.562 J-6.449 E.06414
G1 X133.122 Y118.57 E.00889
G1 X133.305 Y119.034 E.00705
G3 X132.041 Y121.356 I-3.856 J-.594 E.03805
G3 X130.309 Y122.285 I-6.296 J-9.663 E.02777
G1 X130.125 Y122.749 E.00705
G2 X131.389 Y125.071 I3.856 J-.594 E.03805
G2 X133.122 Y126 I6.296 J-9.663 E.02777
G1 X133.305 Y126.464 E.00705
G3 X132.041 Y128.786 I-3.856 J-.594 E.03805
G3 X130.309 Y129.715 I-6.296 J-9.663 E.02777
G1 X130.125 Y130.18 E.00705
G2 X131.389 Y132.502 I3.856 J-.594 E.03805
G2 X133.122 Y133.431 I6.297 J-9.665 E.02777
G1 X133.305 Y133.895 E.00705
G1 X133.219 Y134.295 E.00577
G3 X134.606 Y136.523 I-4.296 J4.22 E.03732
G1 X135.002 Y136.479 E.00563
G1 X135.002 Y133.909 E.03626
G2 X134.024 Y133.431 I-3.285 J5.475 E.01538
G1 X133.84 Y132.966 E.00705
G3 X135.002 Y130.744 I3.832 J.589 E.03602
G1 X135.002 Y126.479 E.06018
G2 X134.024 Y126 I-3.285 J5.475 E.01538
G1 X133.84 Y125.536 E.00705
G3 X135.002 Y123.314 I3.832 J.589 E.03602
G1 X135.002 Y119.048 E.06018
G2 X134.024 Y118.57 I-3.285 J5.475 E.01538
G1 X133.84 Y118.105 E.00705
G3 X135.002 Y115.883 I3.832 J.589 E.03602
G1 X135.002 Y117.615 E.02443
M204 S10000
G1 X134.865 Y115.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521132
G1 F12600
M204 S4000
G1 X134.9 Y114.813 E.00529
; LINE_WIDTH: 0.478344
G2 X134.937 Y114.469 I-6.318 J-.849 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y114.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y113.163 I-17.721 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y112.847 E.00399
; LINE_WIDTH: 0.439585
G2 X134.935 Y112.507 I-6.288 J.182 E.00469
; LINE_WIDTH: 0.479895
G1 X134.9 Y112.187 E.00486
; LINE_WIDTH: 0.521117
G1 X134.865 Y111.867 E.00529
M204 S10000
G1 X134.639 Y111.471 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G1 X134.954 Y111.437 E.00417
G1 X134.954 Y109.448 E.0261
G3 X133.392 Y108.936 I1.343 J-6.733 E.02163
G1 X133.195 Y109.201 E.00433
G3 X134.619 Y111.414 I-4.362 J4.371 E.03482
M204 S10000
G1 X134.47 Y109.805 F30000
; LINE_WIDTH: 0.664828
G1 F9000
M204 S4000
G2 X134.48 Y109.927 I-.038 J.065 E.00693
; WIPE_START
G1 X134.47 Y109.945 E-.02309
G1 X134.389 Y109.945 E-.08923
G1 X134.348 Y109.875 E-.08923
G1 X134.389 Y109.805 E-.08923
G1 X134.47 Y109.805 E-.08922
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X124.002 Y105.168 Z5.2 F30000
G1 X122.49 Y104.498 Z5.2
G1 Z4.6
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G1 X120.998 Y104.498 E.02105
G1 X120.998 Y104.738 E.00338
G3 X122.059 Y106.495 I-2.385 J2.639 E.02938
G3 X121.976 Y107.424 I-.734 J.403 E.01395
G1 X120.998 Y107.912 E.01543
G1 X120.998 Y112.168 E.06004
G3 X122.059 Y113.925 I-2.385 J2.639 E.02938
G3 X121.976 Y114.854 I-.734 J.403 E.01395
G1 X120.998 Y115.343 E.01543
G1 X120.998 Y119.599 E.06004
G3 X122.059 Y121.356 I-2.385 J2.639 E.02938
G3 X121.976 Y122.285 I-.734 J.403 E.01395
G1 X120.998 Y122.773 E.01543
G1 X120.998 Y127.029 E.06004
G3 X122.059 Y128.786 I-2.385 J2.639 E.02938
G3 X121.976 Y129.715 I-.734 J.403 E.01395
G1 X121.022 Y130.18 E.01497
G2 X121.037 Y134.498 I134.849 J1.668 E.06093
G3 X122.059 Y136.217 I-2.399 J2.588 E.0286
G3 X121.976 Y137.146 I-.734 J.403 E.01395
G1 X121.547 Y137.355 E.00674
G2 X122.912 Y140.553 I13.473 J-3.863 E.04919
G1 X123.255 Y140.359 E.00556
G3 X123.03 Y139.471 I3.971 J-1.479 E.01295
G2 X122.795 Y138.075 I-3.702 J-.096 E.0201
G3 X122.878 Y137.146 I.734 J-.403 E.01395
G1 X123.143 Y137.017 E.00415
G3 X123.808 Y135.427 I10.461 J3.442 E.02435
; WIPE_START
G1 X123.377 Y136.279 E-.18155
G1 X123.143 Y137.017 E-.14706
G1 X122.899 Y137.135 E-.0514
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.234 Y140.796 Z5.2 F30000
G1 Z4.6
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.586471
G1 F12600
M204 S4000
G1 X123.39 Y141.072 E.00589
; LINE_WIDTH: 0.558505
G1 X123.546 Y141.349 E.0056
; LINE_WIDTH: 0.532466
G2 X123.752 Y141.672 I6.115 J-3.669 E.00644
; LINE_WIDTH: 0.491034
G2 X124.774 Y142.928 I6.799 J-4.483 E.02505
G1 X124.865 Y143.018 E.00197
; LINE_WIDTH: 0.540611
G1 X125.237 Y143.361 E.00864
; LINE_WIDTH: 0.581724
G2 X125.629 Y143.686 I6.23 J-7.116 E.00937
M204 S10000
G1 X126.32 Y144.478 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X127.74 Y145.465 I8.929 J-11.332 E.02442
G3 X129.407 Y144.576 I6.032 J9.296 E.02668
G1 X129.448 Y144.472 E.00157
G3 X127.726 Y144.37 I-.484 J-6.382 E.02441
M204 S10000
G1 X135.002 Y143.874 F30000
G1 F9000
M204 S4000
G1 X135.002 Y145.605 E.02443
G2 X133.941 Y147.363 I2.385 J2.639 E.02938
G1 X133.921 Y147.455 E.00133
G3 X130.904 Y146.883 I2.026 J-18.937 E.04337
G3 X130.125 Y145.041 I4.47 J-2.976 E.02839
G1 X130.309 Y144.576 E.00705
G2 X133.916 Y141.867 I-3.034 J-7.795 E.06445
G2 X134.379 Y141.034 I-3.597 J-2.543 E.01347
G3 X135.002 Y141.34 I-1.475 J3.794 E.00981
G1 X135.002 Y143.071 E.02443
M204 S10000
G1 X134.865 Y140.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521121
G1 F12600
M204 S4000
G1 X134.9 Y139.813 E.00529
; LINE_WIDTH: 0.47834
G2 X134.937 Y139.469 I-6.318 J-.849 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y139.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y138.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y137.847 E.00399
; LINE_WIDTH: 0.439585
G2 X134.935 Y137.507 I-6.288 J.182 E.00469
; LINE_WIDTH: 0.479895
G1 X134.9 Y137.187 E.00486
; LINE_WIDTH: 0.521117
G1 X134.865 Y136.867 E.00529
; CHANGE_LAYER
; Z_HEIGHT: 4.68
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F12600
G1 X134.9 Y137.187 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 57/105
; update layer progress
M73 L57
M991 S0 P56 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z5.2 I-.068 J-1.824 P1  F30000
G1 X123.393 Y137.618 Z5.2
G1 Z4.68
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.407 Y137.591 E.00043
G3 X128.621 Y132.889 I5.55 J.912 E.10697
G3 X133.923 Y135.863 I.324 J5.636 E.09058
G3 X123.341 Y138.196 I-4.966 J2.64 E.2924
G1 X123.387 Y137.678 E.00733
M204 S250
G1 X123.808 Y137.664 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.82 Y137.659 E.00017
G3 X128.643 Y133.306 I5.137 J.844 E.09212
G3 X133.263 Y135.576 I.32 J5.183 E.07071
G3 X123.759 Y138.218 I-4.306 J2.927 E.25932
G1 X123.803 Y137.723 E.00653
; WIPE_START
M204 S4000
G1 X123.82 Y137.659 E-.01267
G1 X123.93 Y137.106 E-.10709
G1 X124.11 Y136.571 E-.10719
G1 X124.347 Y136.059 E-.10718
G1 X124.471 Y135.853 E-.04587
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.893 Y124.419 Z5.28 F30000
G1 X123.33 Y113.299 Z5.28
G1 Z4.68
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.341 Y113.196 E.00146
G3 X128.621 Y107.889 I5.616 J.308 E.11555
G3 X133.923 Y110.863 I.324 J5.637 E.09058
G3 X123.341 Y113.804 I-4.966 J2.64 E.28382
G1 X123.331 Y113.359 E.00628
M204 S250
G1 X123.748 Y113.299 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.759 Y113.218 E.00107
G3 X128.643 Y108.306 I5.199 J.285 E.09952
G3 X133.263 Y110.576 I.32 J5.183 E.07071
G3 X123.758 Y113.782 I-4.306 J2.927 E.25192
G1 X123.749 Y113.359 E.00555
; WIPE_START
M204 S4000
G1 X123.759 Y113.218 E-.02673
G1 X123.809 Y112.657 E-.1071
G1 X123.93 Y112.106 E-.10718
G1 X124.11 Y111.571 E-.10719
G1 X124.18 Y111.42 E-.0318
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z5.28 F30000
G1 Z4.68
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.347 J-14.393 E.3238
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.17 E.09837
M204 S250
G1 X135.456 Y108.675 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.546 J-5.179 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.505 E.03477
G3 X120.21 Y133.496 I1.873 J-14.691 E.28061
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.811 Y103.915 E.0027
G2 X135.397 Y108.668 I5.191 J-.419 E.09393
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.945 Y108.837 Z5.28 F30000
G1 Z4.68
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.578805
G1 F12600
M204 S4000
G3 X132.018 Y108.169 I200.337 J-278.799 E.02092
M204 S10000
G1 X131.417 Y108.034 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G3 X131.593 Y108.121 I-.309 J.851 E.00277
G1 X131.83 Y107.802 E.00559
G3 X131.09 Y106.94 I4.69 J-4.768 E.01605
G3 X130.322 Y107.177 I-1.117 J-2.256 E.01139
G1 X129.858 Y107.015 E.00694
G2 X128.929 Y105.243 I-10.229 J4.232 E.02827
G2 X128.067 Y104.498 I-2.167 J1.634 E.01619
G1 X125.962 Y104.498 E.0297
G3 X124.749 Y106.368 I-5.351 J-2.142 E.03165
G3 X122.892 Y107.177 I-3.138 J-4.672 E.02874
G1 X122.427 Y107.015 E.00694
G2 X121.498 Y105.243 I-10.229 J4.232 E.02827
G2 X120.998 Y104.74 I-1.423 J.914 E.01009
G1 X120.998 Y107.99 E.04585
G3 X121.963 Y107.671 I1.469 J2.824 E.0144
G1 X122.427 Y107.832 E.00694
G2 X123.356 Y109.604 I10.229 J-4.232 E.02827
G2 X123.959 Y110.176 I1.634 J-1.118 E.01181
G2 X123.052 Y114.569 I5.455 J3.416 E.06464
G1 X122.892 Y114.607 E.00232
G1 X122.427 Y114.446 E.00694
G2 X121.498 Y112.674 I-10.229 J4.232 E.02827
G2 X120.998 Y112.17 I-1.423 J.914 E.01009
G1 X120.998 Y115.42 E.04585
G3 X121.963 Y115.101 I1.469 J2.824 E.0144
G1 X122.427 Y115.263 E.00694
G2 X123.356 Y117.035 I10.229 J-4.232 E.02827
G2 X125.214 Y118.212 I2.816 J-2.39 E.0315
G2 X126.354 Y118.904 I10.7 J-16.344 E.01883
G1 X126.142 Y118.978 E.00317
G3 X125.214 Y120.75 I-10.229 J-4.232 E.02827
G3 X122.892 Y122.038 I-3.037 J-2.739 E.03815
G1 X122.427 Y121.876 E.00694
G2 X121.498 Y120.104 I-10.23 J4.232 E.02827
G2 X120.998 Y119.601 I-1.424 J.914 E.01009
G1 X120.998 Y122.851 E.04585
G3 X121.963 Y122.532 I1.469 J2.824 E.0144
M73 P76 R6
G1 X122.427 Y122.693 E.00694
G2 X123.356 Y124.465 I10.229 J-4.232 E.02827
G2 X125.678 Y125.753 I3.037 J-2.739 E.03815
G1 X126.142 Y125.592 E.00694
G3 X127.071 Y123.82 I10.23 J4.232 E.02827
G3 X129.393 Y122.532 I3.037 J2.739 E.03815
G1 X129.858 Y122.693 E.00694
G2 X130.786 Y124.465 I10.227 J-4.231 E.02827
G2 X133.108 Y125.753 I3.037 J-2.739 E.03815
G1 X133.573 Y125.592 E.00694
G3 X134.502 Y123.82 I10.228 J4.231 E.02827
G3 X135.002 Y123.316 I1.423 J.914 E.01009
G1 X135.002 Y126.566 E.04585
G2 X134.037 Y126.247 I-1.469 J2.824 E.0144
G1 X133.573 Y126.408 E.00694
G3 X132.644 Y128.18 I-10.229 J-4.232 E.02827
G3 X130.322 Y129.468 I-3.037 J-2.739 E.03815
G1 X129.858 Y129.307 E.00694
G2 X128.929 Y127.535 I-10.23 J4.232 E.02827
G2 X126.607 Y126.247 I-3.037 J2.739 E.03815
G1 X126.142 Y126.408 E.00694
G3 X125.214 Y128.18 I-10.229 J-4.232 E.02827
G3 X122.892 Y129.468 I-3.037 J-2.739 E.03815
G1 X122.427 Y129.307 E.00694
G2 X121.498 Y127.535 I-10.23 J4.232 E.02827
G2 X120.998 Y127.031 I-1.424 J.914 E.01009
G1 X120.998 Y130.281 E.04585
G3 X121.963 Y129.962 I1.469 J2.824 E.0144
G1 X122.427 Y130.124 E.00694
G2 X123.356 Y131.896 I10.229 J-4.232 E.02827
G2 X125.678 Y133.184 I3.037 J-2.739 E.03815
G1 X126.142 Y133.022 E.00694
G3 X127.071 Y131.25 I10.23 J4.232 E.02827
G3 X129.393 Y129.962 I3.037 J2.739 E.03815
G1 X129.858 Y130.124 E.00694
G2 X130.786 Y131.896 I10.227 J-4.231 E.02827
G2 X133.108 Y133.184 I3.037 J-2.739 E.03815
G1 X133.573 Y133.022 E.00694
G3 X134.502 Y131.25 I10.228 J4.231 E.02827
G3 X135.002 Y130.747 I1.423 J.914 E.01009
G1 X135.002 Y133.997 E.04585
G2 X134.037 Y133.677 I-1.469 J2.824 E.0144
G1 X133.573 Y133.839 E.00694
G1 X133.311 Y134.393 E.00864
G2 X131.964 Y133.317 I-7.751 J8.329 E.02435
; WIPE_START
G1 X132.581 Y133.724 E-.14048
G1 X133.311 Y134.393 E-.18813
G1 X133.427 Y134.148 E-.05139
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X134.865 Y136.867 Z5.28 F30000
G1 Z4.68
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.521117
G1 F12600
M204 S4000
G1 X134.9 Y137.187 E.00529
; LINE_WIDTH: 0.479895
G1 X134.935 Y137.507 E.00486
; LINE_WIDTH: 0.439585
G3 X134.954 Y137.847 I-6.269 J.523 E.00469
; LINE_WIDTH: 0.40392
G1 X134.971 Y138.163 E.00399
; LINE_WIDTH: 0.39153
G3 X134.954 Y139.153 I-17.738 J.187 E.01208
; LINE_WIDTH: 0.438236
G1 X134.937 Y139.469 E.00435
; LINE_WIDTH: 0.47834
G3 X134.9 Y139.813 I-6.354 J-.505 E.0052
; LINE_WIDTH: 0.521121
G1 X134.865 Y140.133 E.00529
; WIPE_START
G1 X134.9 Y139.813 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X128.792 Y144.491 Z5.28 F30000
G1 Z4.68
G1 E.4 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X134.314 Y141.174 I.057 J-6.159 E.09563
G3 X135.002 Y141.427 I-.438 J2.254 E.01039
G1 X135.002 Y145.607 E.05898
G2 X134.037 Y146.9 I2.732 J3.045 E.02291
G1 X133.694 Y147.434 E.00895
G3 X130.911 Y146.885 I2.446 J-19.752 E.04005
G1 X130.786 Y146.757 E.00253
G3 X129.858 Y144.985 I9.299 J-6.003 E.02827
G2 X128.929 Y144.934 I-.504 J.701 E.01386
G2 X127.763 Y145.479 I.794 J3.216 E.01827
G3 X126.341 Y144.495 I7.4 J-12.212 E.02442
M204 S10000
G1 X125.629 Y143.686 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.58171
G1 F12600
M204 S4000
G3 X125.237 Y143.361 I5.756 J-7.343 E.00937
; LINE_WIDTH: 0.540587
G1 X124.865 Y143.018 E.00864
; LINE_WIDTH: 0.491034
G1 X124.774 Y142.928 E.00197
G3 X123.752 Y141.672 I5.778 J-5.74 E.02505
; LINE_WIDTH: 0.532466
G3 X123.546 Y141.349 I5.909 J-3.992 E.00644
; LINE_WIDTH: 0.558504
G1 X123.39 Y141.072 E.0056
; LINE_WIDTH: 0.586467
G1 X123.234 Y140.796 E.00589
M204 S10000
G1 X123.253 Y140.351 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G3 X122.96 Y138.653 I10.389 J-2.666 E.02435
G3 X122.427 Y137.554 I5.787 J-3.483 E.01725
G2 X121.584 Y137.483 I-.477 J.624 E.01261
G3 X121.036 Y134.488 I18.626 J-4.953 E.04299
G3 X121.963 Y135.755 I-2.151 J2.546 E.02234
G1 X122.427 Y136.737 E.01534
G1 X122.892 Y136.899 E.00694
G1 X123.192 Y136.827 E.00436
G3 X123.909 Y135.258 I6.123 J1.85 E.02441
M204 S10000
G1 X129.923 Y119.411 F30000
G1 F9000
M204 S4000
G3 X128.2 Y119.448 I-1.098 J-11.178 E.02435
G3 X128.929 Y120.104 I-1.166 J2.027 E.01395
G3 X129.858 Y121.876 I-9.301 J6.004 E.02827
G1 X130.322 Y122.038 E.00694
G2 X132.644 Y120.75 I-.715 J-4.026 E.03815
G2 X133.573 Y118.978 I-9.301 J-6.004 E.02827
G1 X134.037 Y118.816 E.00694
G3 X135.002 Y119.136 I-.504 J3.143 E.0144
G1 X135.002 Y115.886 E.04585
G2 X134.502 Y116.389 I.923 J1.417 E.01009
G2 X133.573 Y118.161 I9.299 J6.003 E.02827
G3 X132.654 Y118.214 I-.501 J-.693 E.01371
G3 X131.157 Y119.069 I-6.345 J-9.368 E.02435
; WIPE_START
G1 X132.043 Y118.641 E-.18711
G1 X132.654 Y118.214 E-.14151
G1 X132.917 Y118.277 E-.05139
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X134.865 Y115.133 Z5.28 F30000
G1 Z4.68
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.521123
G1 F12600
M204 S4000
G1 X134.9 Y114.813 E.00529
; LINE_WIDTH: 0.478341
G2 X134.937 Y114.469 I-6.319 J-.849 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y114.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y113.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y112.847 E.00399
; LINE_WIDTH: 0.439585
G2 X134.935 Y112.507 I-6.296 J.183 E.00469
; LINE_WIDTH: 0.479898
G1 X134.9 Y112.187 E.00486
; LINE_WIDTH: 0.521118
G1 X134.865 Y111.867 E.00529
M204 S10000
G1 X134.639 Y111.471 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G1 X134.954 Y111.437 E.00417
G1 X134.954 Y109.448 E.02611
G3 X133.392 Y108.936 I1.343 J-6.734 E.02164
G1 X133.195 Y109.201 E.00433
G3 X134.619 Y111.414 I-4.363 J4.371 E.03482
M204 S10000
G1 X134.47 Y109.805 F30000
; LINE_WIDTH: 0.664828
G1 F9000
M204 S4000
G2 X134.48 Y109.927 I-.038 J.065 E.00693
; CHANGE_LAYER
; Z_HEIGHT: 4.76
; LAYER_HEIGHT: 0.0800004
; WIPE_START
G1 F9000
G1 X134.47 Y109.945 E-.02309
G1 X134.389 Y109.945 E-.08923
G1 X134.348 Y109.875 E-.08923
G1 X134.389 Y109.805 E-.08923
G1 X134.47 Y109.805 E-.08922
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 58/105
; update layer progress
M73 L58
M991 S0 P57 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z5.28 I-1.696 J-.675 P1  F30000
G1 X123.393 Y137.617 Z5.28
G1 Z4.76
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.407 Y137.591 E.00041
G3 X128.606 Y132.89 I5.55 J.912 E.10677
G3 X133.923 Y135.863 I.338 J5.636 E.09078
G3 X123.341 Y138.196 I-4.966 J2.64 E.2924
G1 X123.387 Y137.676 E.00736
M204 S250
G1 X123.808 Y137.662 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.82 Y137.659 E.00016
G3 X128.629 Y133.307 I5.137 J.844 E.09193
G3 X133.263 Y135.576 I.335 J5.183 E.0709
G3 X123.759 Y138.218 I-4.306 J2.927 E.25932
G1 X123.803 Y137.722 E.00655
; WIPE_START
M204 S4000
G1 X123.82 Y137.659 E-.01234
G1 X123.93 Y137.106 E-.10709
G1 X124.11 Y136.571 E-.10719
G1 X124.347 Y136.059 E-.10718
G1 X124.472 Y135.851 E-.0462
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.893 Y124.417 Z5.36 F30000
G1 X123.33 Y113.298 Z5.36
G1 Z4.76
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.341 Y113.196 E.00145
G3 X128.606 Y107.89 I5.616 J.308 E.11535
G3 X133.923 Y110.863 I.338 J5.636 E.09078
G3 X123.34 Y113.804 I-4.966 J2.64 E.28382
G1 X123.331 Y113.358 E.0063
M204 S250
G1 X123.748 Y113.298 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.759 Y113.218 E.00105
G3 X128.629 Y108.307 I5.199 J.285 E.09933
G3 X133.263 Y110.576 I.335 J5.183 E.0709
G3 X123.758 Y113.782 I-4.306 J2.927 E.25192
G1 X123.749 Y113.358 E.00556
; WIPE_START
M204 S4000
G1 X123.759 Y113.218 E-.02654
G1 X123.809 Y112.657 E-.1071
G1 X123.93 Y112.106 E-.10718
G1 X124.11 Y111.571 E-.10719
G1 X124.181 Y111.419 E-.03198
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z5.36 F30000
G1 Z4.76
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.347 J-14.393 E.3238
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.675 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.546 J-5.18 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.872 J-14.69 E.28061
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.812 Y103.922 E.00279
G2 X135.397 Y108.668 I5.191 J-.427 E.09383
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.945 Y108.837 Z5.36 F30000
G1 Z4.76
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.578813
G1 F12600
M204 S4000
G3 X132.018 Y108.169 I189.76 J-264.143 E.02092
M204 S10000
G1 X131.487 Y108.065 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G1 X131.593 Y108.121 E.00169
G1 X131.83 Y107.802 E.00559
G3 X131.048 Y106.875 I4.359 J-4.467 E.01713
G3 X129.858 Y106.705 I-.472 J-.945 E.01806
G2 X128.464 Y104.772 I-6.073 J2.909 E.03379
G1 X128.018 Y104.498 E.00739
G1 X126.101 Y104.498 E.02705
G3 X124.749 Y106.36 I-5.894 J-2.858 E.03263
G3 X122.892 Y106.994 I-2.181 J-3.352 E.02798
G1 X122.427 Y106.705 E.00771
G2 X121.034 Y104.772 I-6.073 J2.909 E.03379
G1 X120.998 Y104.75 E.0006
G1 X120.998 Y108.054 E.04661
G3 X121.963 Y107.854 I.841 J1.628 E.01407
G1 X122.427 Y108.143 E.00771
G2 X123.82 Y110.075 I6.072 J-2.909 E.03379
G1 X123.966 Y110.165 E.00241
G2 X123.024 Y114.416 I5.079 J3.355 E.06283
G1 X122.892 Y114.424 E.00187
G1 X122.427 Y114.135 E.00771
G2 X121.034 Y112.203 I-6.073 J2.909 E.03379
G1 X120.998 Y112.181 E.0006
G1 X120.998 Y115.485 E.04661
G3 X121.963 Y115.284 I.841 J1.628 E.01407
G1 X122.427 Y115.573 E.00771
G2 X123.82 Y117.506 I6.072 J-2.909 E.03379
G2 X125.066 Y118.061 I1.866 J-2.513 E.0194
G2 X126.393 Y118.925 I4.091 J-4.832 E.0224
; WIPE_START
G1 X125.857 Y118.641 E-.11517
G1 X125.066 Y118.061 E-.18641
G1 X124.676 Y117.926 E-.07843
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X131.294 Y119.015 Z5.36 F30000
G1 Z4.76
G1 E.4 F1800
G1 F9000
M204 S4000
G2 X132.581 Y118.276 I-2.639 J-6.088 E.02099
G3 X133.108 Y118.139 I.335 J.207 E.00849
G1 X133.573 Y117.851 E.00771
G1 X134.037 Y117.052 E.01303
G3 X135.002 Y115.896 I3.589 J2.015 E.02136
G1 X135.002 Y119.2 E.04661
G2 X134.037 Y119 I-.841 J1.628 E.01407
G1 X133.573 Y119.288 E.00771
G1 X133.108 Y120.087 E.01304
G3 X130.786 Y121.827 I-2.905 J-1.457 E.04243
G1 X130.322 Y121.855 E.00656
G1 X129.858 Y121.566 E.00771
G1 X129.393 Y120.767 E.01304
G2 X128.149 Y119.439 I-3.009 J1.573 E.02599
G3 X126.592 Y119.009 I.869 J-6.176 E.02285
G1 X126.142 Y119.288 E.00747
G1 X125.678 Y120.087 E.01304
G3 X123.356 Y121.827 I-2.905 J-1.457 E.04243
G1 X122.892 Y121.855 E.00656
G1 X122.427 Y121.566 E.00771
G1 X121.963 Y120.767 E.01304
G2 X120.998 Y119.611 I-3.589 J2.015 E.02136
G1 X120.998 Y122.915 E.04661
G3 X121.963 Y122.715 I.841 J1.628 E.01407
G1 X122.427 Y123.004 E.00771
G1 X122.892 Y123.802 E.01304
G2 X125.214 Y125.542 I2.905 J-1.457 E.04243
G1 X125.678 Y125.57 E.00656
G1 X126.142 Y125.281 E.00771
G1 X126.607 Y124.482 E.01304
G3 X128.929 Y122.743 I2.905 J1.457 E.04243
G1 X129.393 Y122.715 E.00656
G1 X129.858 Y123.004 E.00771
G1 X130.322 Y123.802 E.01303
G2 X132.644 Y125.542 I2.905 J-1.457 E.04243
G1 X133.108 Y125.57 E.00656
G1 X133.573 Y125.281 E.00771
G1 X134.037 Y124.482 E.01304
G3 X135.002 Y123.327 I3.589 J2.015 E.02136
G1 X135.002 Y126.63 E.04661
G2 X134.037 Y126.43 I-.841 J1.628 E.01407
G1 X133.573 Y126.719 E.00771
G1 X133.108 Y127.518 E.01304
G3 X130.786 Y129.257 I-2.905 J-1.457 E.04243
G1 X130.322 Y129.285 E.00656
G1 X129.858 Y128.996 E.00771
G1 X129.393 Y128.198 E.01304
G2 X127.071 Y126.458 I-2.905 J1.457 E.04243
G1 X126.607 Y126.43 E.00656
G1 X126.142 Y126.719 E.00771
G1 X125.678 Y127.518 E.01304
G3 X123.356 Y129.257 I-2.905 J-1.457 E.04243
G1 X122.892 Y129.285 E.00656
G1 X122.427 Y128.996 E.00771
G1 X121.963 Y128.198 E.01304
G2 X120.998 Y127.042 I-3.589 J2.015 E.02136
G1 X120.998 Y130.346 E.04661
G3 X121.963 Y130.145 I.841 J1.628 E.01407
G1 X122.427 Y130.434 E.00771
G1 X122.892 Y131.233 E.01304
G2 X125.214 Y132.973 I2.905 J-1.457 E.04243
G1 X125.678 Y133 E.00656
G1 X126.142 Y132.712 E.00771
G1 X126.607 Y131.913 E.01304
G3 X128.929 Y130.173 I2.905 J1.457 E.04243
G1 X129.393 Y130.145 E.00656
G1 X129.858 Y130.434 E.00771
G1 X130.322 Y131.233 E.01303
G2 X132.644 Y132.973 I2.905 J-1.457 E.04243
G1 X133.108 Y133 E.00656
G1 X133.573 Y132.712 E.00771
G1 X134.037 Y131.913 E.01303
G3 X135.002 Y130.757 I3.589 J2.015 E.02136
G1 X135.002 Y134.061 E.04661
G2 X134.037 Y133.861 I-.841 J1.628 E.01407
G1 X133.573 Y134.149 E.00771
G1 X133.386 Y134.471 E.00525
G2 X132.058 Y133.369 I-4.735 J4.354 E.02441
M204 S10000
G1 X134.865 Y136.867 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521116
G1 F12600
M204 S4000
G1 X134.9 Y137.187 E.00529
; LINE_WIDTH: 0.479892
G1 X134.935 Y137.507 E.00486
; LINE_WIDTH: 0.439584
G3 X134.954 Y137.847 I-6.262 J.522 E.00469
; LINE_WIDTH: 0.40392
G1 X134.971 Y138.163 E.00399
; LINE_WIDTH: 0.39153
G3 X134.954 Y139.153 I-17.737 J.187 E.01208
; LINE_WIDTH: 0.438236
G1 X134.937 Y139.469 E.00435
; LINE_WIDTH: 0.478339
G3 X134.9 Y139.813 I-6.37 J-.507 E.0052
; LINE_WIDTH: 0.521115
G1 X134.865 Y140.133 E.00529
M204 S10000
G1 X133.23 Y142.693 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X134.254 Y141.304 I-10.005 J-8.444 E.02435
G3 X135.002 Y141.491 I.039 J1.434 E.01102
G1 X135.002 Y145.618 E.05822
G2 X134.037 Y146.774 I2.624 J3.171 E.02136
G1 X133.656 Y147.43 E.01071
G3 X130.881 Y146.877 I2.526 J-19.902 E.03995
G3 X129.858 Y145.295 I7.658 J-6.078 E.02662
G1 X129.393 Y145.006 E.00771
G1 X128.929 Y145.034 E.00656
G1 X128 Y145.354 E.01386
G1 X127.781 Y145.489 E.00363
G3 X126.357 Y144.507 I7.33 J-12.147 E.02442
M204 S10000
G1 X125.629 Y143.686 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.581724
G1 F12600
M204 S4000
G3 X125.237 Y143.361 I5.762 J-7.351 E.00937
; LINE_WIDTH: 0.540596
G1 X124.865 Y143.018 E.00864
; LINE_WIDTH: 0.491036
G1 X124.774 Y142.928 E.00197
G3 X123.752 Y141.672 I5.778 J-5.74 E.02505
; LINE_WIDTH: 0.532473
G3 X123.546 Y141.349 I5.881 J-3.974 E.00644
; LINE_WIDTH: 0.558507
G1 X123.39 Y141.072 E.0056
; LINE_WIDTH: 0.586477
G1 X123.234 Y140.796 E.00589
M204 S10000
G1 X122.225 Y139.216 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G3 X121.617 Y137.597 I13.469 J-5.98 E.02442
G1 X121.963 Y137.576 E.00489
G1 X122.427 Y137.865 E.00771
G2 X122.96 Y138.765 I7.316 J-3.719 E.01477
G3 X123.237 Y136.695 I8.929 J.143 E.02953
G1 X122.892 Y136.716 E.00488
G1 X122.427 Y136.427 E.00771
G2 X121.037 Y134.498 I-6.074 J2.91 E.03372
G3 X120.998 Y132.767 I26.569 J-1.47 E.02442
M204 S10000
G1 X134.865 Y115.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521117
G1 F12600
M204 S4000
G1 X134.9 Y114.813 E.00529
; LINE_WIDTH: 0.478339
G2 X134.937 Y114.469 I-6.335 J-.851 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y114.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y113.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y112.847 E.00399
; LINE_WIDTH: 0.439584
G2 X134.935 Y112.507 I-6.28 J.182 E.00469
; LINE_WIDTH: 0.479892
G1 X134.9 Y112.187 E.00486
; LINE_WIDTH: 0.521116
G1 X134.865 Y111.867 E.00529
M204 S10000
G1 X134.639 Y111.471 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G1 X134.954 Y111.437 E.00417
G1 X134.954 Y109.448 E.0261
G3 X133.392 Y108.936 I1.343 J-6.733 E.02164
G1 X133.195 Y109.201 E.00433
G3 X134.619 Y111.414 I-4.362 J4.371 E.03482
M204 S10000
G1 X134.47 Y109.805 F30000
; LINE_WIDTH: 0.664828
G1 F9000
M204 S4000
G2 X134.48 Y109.927 I-.038 J.065 E.00693
; CHANGE_LAYER
; Z_HEIGHT: 4.84
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X134.47 Y109.945 E-.02309
G1 X134.389 Y109.945 E-.08923
G1 X134.348 Y109.875 E-.08923
G1 X134.389 Y109.805 E-.08923
G1 X134.47 Y109.805 E-.08922
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 59/105
; update layer progress
M73 L59
M991 S0 P58 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z5.36 I-1.696 J-.675 P1  F30000
G1 X123.393 Y137.615 Z5.36
G1 Z4.84
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.407 Y137.591 E.00039
G3 X128.592 Y132.891 I5.55 J.912 E.10657
G3 X133.923 Y135.863 I.352 J5.635 E.09099
G3 X123.341 Y138.196 I-4.967 J2.64 E.29241
G1 X123.388 Y137.675 E.00738
M204 S250
G1 X123.808 Y137.66 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.82 Y137.659 E.00015
G3 X128.615 Y133.308 I5.138 J.844 E.09175
M73 P77 R6
G3 X133.263 Y135.576 I.349 J5.182 E.07109
G3 X123.758 Y138.218 I-4.306 J2.927 E.25932
G1 X123.803 Y137.72 E.00657
; WIPE_START
M204 S4000
G1 X123.82 Y137.659 E-.01201
G1 X123.93 Y137.106 E-.10709
G1 X124.11 Y136.571 E-.10719
G1 X124.347 Y136.059 E-.10718
G1 X124.473 Y135.85 E-.04652
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.894 Y124.416 Z5.44 F30000
G1 X123.33 Y113.297 Z5.44
G1 Z4.84
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.341 Y113.196 E.00143
G3 X128.592 Y107.891 I5.616 J.308 E.11515
G3 X133.923 Y110.863 I.352 J5.635 E.09098
G3 X123.34 Y113.804 I-4.967 J2.64 E.28382
G1 X123.331 Y113.357 E.00631
M204 S250
G1 X123.748 Y113.297 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.758 Y113.218 E.00104
G3 X128.615 Y108.308 I5.199 J.285 E.09914
G3 X133.263 Y110.576 I.349 J5.182 E.07109
G3 X123.758 Y113.782 I-4.306 J2.927 E.25193
G1 X123.749 Y113.357 E.00558
; WIPE_START
M204 S4000
G1 X123.758 Y113.218 E-.02636
G1 X123.809 Y112.657 E-.1071
G1 X123.93 Y112.106 E-.10718
G1 X124.11 Y111.571 E-.10719
G1 X124.181 Y111.418 E-.03217
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z5.44 F30000
G1 Z4.84
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.347 J-14.394 E.3238
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.675 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.547 J-5.18 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.505 E.03477
G3 X120.21 Y133.496 I1.875 J-14.692 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.812 Y103.929 E.00288
G2 X135.397 Y108.668 I5.191 J-.434 E.09374
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.945 Y108.837 Z5.44 F30000
G1 Z4.84
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.57881
G1 F12600
M204 S4000
G3 X132.018 Y108.169 I201.501 J-280.398 E.02092
M204 S10000
G1 X131.554 Y108.1 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G1 X131.593 Y108.121 E.00063
G1 X131.83 Y107.802 E.00559
G3 X131.008 Y106.813 I4.238 J-4.356 E.01818
G3 X129.858 Y106.506 I-.334 J-1.055 E.01773
G1 X128.929 Y105.182 E.02281
G2 X127.933 Y104.498 I-2.248 J2.204 E.01715
G1 X126.32 Y104.498 E.02276
G1 X126.142 Y104.627 E.0031
G1 X125.214 Y105.95 E.02281
G3 X122.892 Y106.842 I-2.059 J-1.892 E.03637
G1 X122.427 Y106.506 E.00809
G1 X121.498 Y105.182 E.02281
G2 X120.998 Y104.757 I-1.27 J.987 E.00933
G1 X120.998 Y108.113 E.04734
G3 X122.427 Y108.342 I.559 J1.086 E.02186
G1 X123.356 Y109.665 E.02281
G2 X123.971 Y110.155 I1.483 J-1.231 E.01118
G2 X123.009 Y114.28 I5.047 J3.352 E.06105
G1 X122.892 Y114.272 E.00166
G1 X122.427 Y113.936 E.00809
G1 X121.498 Y112.613 E.02281
G2 X120.998 Y112.188 I-1.27 J.987 E.00933
G1 X120.998 Y115.543 E.04734
G3 X122.427 Y115.772 I.559 J1.086 E.02186
G1 X123.356 Y117.096 E.02281
G2 X124.923 Y117.939 I2.076 J-1.979 E.02552
G3 X123.828 Y116.607 I7.909 J-7.613 E.02435
; WIPE_START
G1 X124.378 Y117.384 E-.18083
G1 X124.923 Y117.939 E-.14777
G1 X124.662 Y117.866 E-.0514
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X131.462 Y118.948 Z5.44 F30000
G1 Z4.84
G1 E.4 F1800
G1 F9000
M204 S4000
G2 X132.904 Y118.002 I-6.416 J-11.351 E.02436
G1 X133.108 Y117.987 E.00289
G1 X133.573 Y117.651 E.00809
G1 X134.502 Y116.328 E.02281
G3 X135.002 Y115.903 I1.269 J.987 E.00933
G1 X135.002 Y119.258 E.04734
G2 X134.037 Y119.152 I-.633 J1.307 E.01396
G1 X133.573 Y119.488 E.00809
G1 X132.644 Y120.811 E.02281
G3 X130.786 Y121.735 I-2.268 J-2.229 E.02982
G1 X130.322 Y121.703 E.00657
G1 X129.858 Y121.367 E.00809
G1 X128.929 Y120.043 E.02281
G2 X127.661 Y119.359 I-1.469 J1.206 E.02085
G2 X126.607 Y119.152 I-.913 J1.854 E.01533
G1 X126.142 Y119.488 E.00809
G1 X125.214 Y120.811 E.02281
G3 X123.356 Y121.735 I-2.268 J-2.229 E.02982
G1 X122.892 Y121.703 E.00657
G1 X122.427 Y121.367 E.00809
G1 X121.498 Y120.043 E.02281
G2 X120.998 Y119.618 I-1.27 J.987 E.00933
G1 X120.998 Y122.974 E.04734
G3 X121.963 Y122.867 I.633 J1.307 E.01396
G1 X122.427 Y123.203 E.00809
G1 X123.356 Y124.526 E.02281
G2 X125.214 Y125.45 I2.268 J-2.229 E.02982
G1 X125.678 Y125.418 E.00657
G1 X126.142 Y125.082 E.00809
G1 X127.071 Y123.759 E.02281
G3 X128.929 Y122.834 I2.268 J2.229 E.02982
G1 X129.393 Y122.867 E.00657
G1 X129.858 Y123.203 E.00809
G1 X130.786 Y124.526 E.02281
G2 X132.644 Y125.45 I2.268 J-2.229 E.02982
G1 X133.108 Y125.418 E.00657
G1 X133.573 Y125.082 E.00809
G1 X134.502 Y123.759 E.02281
G3 X135.002 Y123.333 I1.269 J.987 E.00933
G1 X135.002 Y126.689 E.04734
G2 X134.037 Y126.582 I-.633 J1.307 E.01396
G1 X133.573 Y126.918 E.00809
G1 X132.644 Y128.241 E.02281
G3 X130.786 Y129.166 I-2.268 J-2.229 E.02982
G1 X130.322 Y129.133 E.00657
G1 X129.858 Y128.797 E.00809
G1 X128.929 Y127.474 E.02281
G2 X127.071 Y126.55 I-2.268 J2.229 E.02982
G1 X126.607 Y126.582 E.00657
G1 X126.142 Y126.918 E.00809
G1 X125.214 Y128.241 E.02281
G3 X123.356 Y129.166 I-2.268 J-2.229 E.02982
G1 X122.892 Y129.133 E.00657
G1 X122.427 Y128.797 E.00809
G1 X121.498 Y127.474 E.02281
G2 X120.998 Y127.049 I-1.27 J.987 E.00933
G1 X120.998 Y130.404 E.04734
G3 X121.963 Y130.297 I.633 J1.307 E.01396
G1 X122.427 Y130.633 E.00809
G1 X123.356 Y131.957 E.02281
G2 X125.214 Y132.881 I2.268 J-2.229 E.02982
G1 X125.678 Y132.848 E.00657
G1 X126.142 Y132.512 E.00809
G1 X127.071 Y131.189 E.02281
G3 X128.929 Y130.265 I2.268 J2.229 E.02982
G1 X129.393 Y130.297 E.00657
G1 X129.858 Y130.633 E.00809
G1 X130.786 Y131.957 E.02281
G2 X132.644 Y132.881 I2.268 J-2.229 E.02982
G1 X133.108 Y132.848 E.00657
G1 X133.573 Y132.512 E.00809
G1 X134.502 Y131.189 E.02281
G3 X135.002 Y130.764 I1.269 J.987 E.00933
G1 X135.002 Y134.119 E.04734
G2 X133.444 Y134.533 I-.558 J1.039 E.02504
G2 X132.128 Y133.417 I-4.753 J4.271 E.02441
M204 S10000
G1 X134.865 Y136.867 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521117
G1 F12600
M204 S4000
G1 X134.9 Y137.187 E.00529
; LINE_WIDTH: 0.479895
G1 X134.935 Y137.507 E.00486
; LINE_WIDTH: 0.439585
G3 X134.954 Y137.847 I-6.269 J.523 E.00469
; LINE_WIDTH: 0.40392
G1 X134.971 Y138.163 E.00399
; LINE_WIDTH: 0.39153
G3 X134.954 Y139.153 I-17.737 J.187 E.01208
; LINE_WIDTH: 0.438236
G1 X134.937 Y139.469 E.00435
; LINE_WIDTH: 0.478338
G3 X134.9 Y139.813 I-6.37 J-.507 E.0052
; LINE_WIDTH: 0.521114
G1 X134.865 Y140.133 E.00529
M204 S10000
G1 X133.127 Y142.802 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X134.177 Y141.433 I-4.505 J-4.543 E.02441
G3 X135.002 Y141.55 I.248 J1.222 E.01199
G1 X135.002 Y145.625 E.05749
G2 X134.502 Y146.05 I.769 J1.412 E.00933
G1 X133.573 Y147.373 E.02281
G3 X133.245 Y147.391 I-.177 J-.238 E.0049
G3 X130.786 Y146.818 I2.104 J-14.579 E.03566
G1 X129.858 Y145.494 E.02281
G1 X129.393 Y145.158 E.00809
G1 X128.929 Y145.126 E.00657
G1 X128 Y145.384 E.0136
G1 X127.796 Y145.499 E.00329
G3 X126.371 Y144.518 I7.278 J-12.105 E.02442
M204 S10000
G1 X125.629 Y143.686 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.581724
G1 F12600
M204 S4000
G3 X125.237 Y143.361 I5.838 J-7.441 E.00937
; LINE_WIDTH: 0.540611
G1 X124.865 Y143.018 E.00864
; LINE_WIDTH: 0.491035
G1 X124.774 Y142.928 E.00197
G3 X123.752 Y141.672 I5.778 J-5.739 E.02505
; LINE_WIDTH: 0.532473
G3 X123.546 Y141.349 I5.841 J-3.949 E.00644
; LINE_WIDTH: 0.558513
G1 X123.39 Y141.072 E.0056
; LINE_WIDTH: 0.586473
G1 X123.234 Y140.796 E.00589
M204 S10000
G1 X122.27 Y139.321 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G3 X121.649 Y137.706 I14.879 J-6.653 E.02442
G1 X121.963 Y137.728 E.00444
G1 X122.427 Y138.064 E.00809
G1 X122.96 Y138.823 E.01308
G3 X123.272 Y136.59 I8.376 J.035 E.0319
G1 X122.892 Y136.564 E.00538
G1 X122.427 Y136.228 E.00809
G1 X121.498 Y134.904 E.02281
G1 X121.038 Y134.503 E.00862
G3 X120.998 Y132.772 I26.251 J-1.47 E.02442
M204 S10000
G1 X134.865 Y115.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521117
G1 F12600
M204 S4000
G1 X134.9 Y114.813 E.00529
; LINE_WIDTH: 0.478339
G2 X134.937 Y114.469 I-6.335 J-.851 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y114.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y113.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y112.847 E.00399
; LINE_WIDTH: 0.439585
G2 X134.935 Y112.507 I-6.288 J.182 E.00469
; LINE_WIDTH: 0.479895
G1 X134.9 Y112.187 E.00486
; LINE_WIDTH: 0.521117
G1 X134.865 Y111.867 E.00529
M204 S10000
G1 X134.639 Y111.471 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G1 X134.954 Y111.437 E.00417
G1 X134.954 Y109.448 E.02611
G3 X133.392 Y108.936 I1.341 J-6.729 E.02163
G1 X133.195 Y109.201 E.00433
G3 X134.619 Y111.414 I-4.363 J4.371 E.03482
M204 S10000
G1 X134.47 Y109.805 F30000
; LINE_WIDTH: 0.664828
G1 F9000
M204 S4000
G2 X134.48 Y109.927 I-.038 J.065 E.00693
; CHANGE_LAYER
; Z_HEIGHT: 4.92
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X134.47 Y109.945 E-.02309
G1 X134.389 Y109.945 E-.08923
G1 X134.348 Y109.875 E-.08923
G1 X134.389 Y109.805 E-.08923
G1 X134.47 Y109.805 E-.08922
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 60/105
; update layer progress
M73 L60
M991 S0 P59 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z5.44 I-1.696 J-.675 P1  F30000
G1 X123.393 Y137.613 Z5.44
G1 Z4.92
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.406 Y137.591 E.00036
G3 X128.578 Y132.891 I5.55 J.912 E.10637
G3 X133.923 Y135.863 I.366 J5.635 E.09119
G3 X123.34 Y138.196 I-4.967 J2.64 E.29241
G1 X123.388 Y137.673 E.00741
M204 S250
G1 X123.809 Y137.658 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.82 Y137.659 E.00015
G3 X128.6 Y133.309 I5.138 J.844 E.09156
G3 X132.921 Y135.127 I.343 J5.228 E.06382
G3 X123.759 Y138.219 I-3.964 J3.376 E.26674
G1 X123.803 Y137.718 E.0066
; WIPE_START
M204 S4000
G1 X123.82 Y137.659 E-.0117
G1 X123.93 Y137.106 E-.10709
G1 X124.11 Y136.571 E-.10719
G1 X124.347 Y136.059 E-.10718
G1 X124.474 Y135.848 E-.04684
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.894 Y124.414 Z5.52 F30000
G1 X123.33 Y113.296 Z5.52
G1 Z4.92
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.34 Y113.196 E.00142
G3 X128.578 Y107.891 I5.616 J.308 E.11495
G3 X133.923 Y110.863 I.366 J5.635 E.09119
G3 X123.34 Y113.804 I-4.967 J2.64 E.28382
G1 X123.331 Y113.356 E.00633
M204 S250
G1 X123.748 Y113.296 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.759 Y113.219 E.00103
G3 X128.6 Y108.309 I5.199 J.284 E.09895
G3 X132.921 Y110.127 I.343 J5.228 E.06382
G3 X123.759 Y113.782 I-3.964 J3.376 E.25934
G1 X123.749 Y113.356 E.00559
; WIPE_START
M204 S4000
G1 X123.759 Y113.219 E-.02617
G1 X123.809 Y112.657 E-.1071
G1 X123.93 Y112.106 E-.10718
G1 X124.11 Y111.571 E-.10719
G1 X124.182 Y111.417 E-.03236
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z5.52 F30000
G1 Z4.92
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.17 E.09837
M204 S250
G1 X135.456 Y108.675 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.547 J-5.18 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.813 Y103.936 E.00297
G2 X135.397 Y108.668 I5.19 J-.442 E.09365
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.945 Y108.837 Z5.52 F30000
G1 Z4.92
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.578813
G1 F12600
M204 S4000
G3 X132.018 Y108.169 I185.114 J-257.721 E.02092
M204 S10000
G1 X131.599 Y108.112 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G1 X131.83 Y107.802 E.00545
G3 X130.978 Y106.766 I4.214 J-4.334 E.01896
G3 X129.858 Y106.351 I-.164 J-1.275 E.01753
G1 X128.929 Y105.151 E.02141
G2 X127.855 Y104.498 I-2.104 J2.252 E.01785
G1 X126.508 Y104.498 E.01901
G1 X126.142 Y104.781 E.00652
G1 X125.214 Y105.982 E.02141
G3 X122.892 Y106.711 I-1.85 J-1.829 E.03573
G1 X122.427 Y106.351 E.00829
G1 X121.498 Y105.151 E.02141
G2 X120.998 Y104.761 I-1.19 J1.01 E.00901
G1 X120.998 Y108.126 E.04748
G3 X122.427 Y108.497 I.423 J1.308 E.02199
G1 X123.356 Y109.697 E.02141
G2 X123.976 Y110.148 I1.397 J-1.269 E.01089
G2 X122.996 Y114.159 I5.036 J3.356 E.05945
G1 X122.892 Y114.142 E.0015
G1 X122.427 Y113.781 E.00829
G1 X121.498 Y112.581 E.02141
G2 X120.998 Y112.191 I-1.19 J1.01 E.00901
G1 X120.998 Y115.556 E.04748
G3 X122.427 Y115.927 I.423 J1.308 E.02199
G1 X123.356 Y117.127 E.02141
G2 X124.869 Y117.893 I1.93 J-1.935 E.02433
G3 X123.792 Y116.547 I8.706 J-8.066 E.02435
; WIPE_START
G1 X124.378 Y117.384 E-.19418
G1 X124.869 Y117.893 E-.13444
G1 X124.608 Y117.823 E-.05137
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X131.65 Y118.849 Z5.52 F30000
G1 Z4.92
G1 E.4 F1800
G1 F9000
M204 S4000
G2 X133.573 Y117.497 I-9.092 J-14.969 E.03319
G1 X134.502 Y116.296 E.02141
G3 X135.002 Y115.906 I1.19 J1.011 E.00901
G1 X135.002 Y119.271 E.04748
G2 X133.573 Y119.642 I-.423 J1.308 E.02199
G1 X132.644 Y120.843 E.02141
G3 X130.322 Y121.572 I-1.85 J-1.829 E.03573
G1 X129.858 Y121.212 E.00829
G1 X128.929 Y120.012 E.02141
G2 X127.661 Y119.359 I-1.577 J1.506 E.0205
G2 X126.142 Y119.642 I-.57 J1.154 E.02337
G1 X125.214 Y120.843 E.02141
G3 X122.892 Y121.572 I-1.85 J-1.829 E.03573
G1 X122.427 Y121.212 E.00829
G1 X121.498 Y120.012 E.02141
G2 X120.998 Y119.622 I-1.19 J1.01 E.00901
G1 X120.998 Y122.987 E.04748
G3 X122.427 Y123.358 I.423 J1.308 E.02199
G1 X123.356 Y124.558 E.02141
G2 X125.678 Y125.287 I1.85 J-1.829 E.03573
G1 X126.142 Y124.927 E.00829
G1 X127.071 Y123.727 E.02141
G3 X129.393 Y122.997 I1.85 J1.829 E.03573
G1 X129.858 Y123.358 E.00829
G1 X130.786 Y124.558 E.02141
G2 X133.108 Y125.287 I1.85 J-1.829 E.03573
G1 X133.573 Y124.927 E.00829
G1 X134.502 Y123.727 E.02141
G3 X135.002 Y123.337 I1.19 J1.011 E.00901
G1 X135.002 Y126.702 E.04748
G2 X133.573 Y127.073 I-.423 J1.308 E.02199
G1 X132.644 Y128.273 E.02141
G3 X130.322 Y129.003 I-1.85 J-1.829 E.03573
G1 X129.858 Y128.642 E.00829
G1 X128.929 Y127.442 E.02141
G2 X126.607 Y126.713 I-1.85 J1.829 E.03573
G1 X126.142 Y127.073 E.00829
G1 X125.214 Y128.273 E.02141
G3 X122.892 Y129.003 I-1.85 J-1.829 E.03573
G1 X122.427 Y128.642 E.00829
G1 X121.498 Y127.442 E.02141
G2 X120.998 Y127.052 I-1.19 J1.01 E.00901
G1 X120.998 Y130.417 E.04748
G3 X122.427 Y130.788 I.423 J1.308 E.02199
G1 X123.356 Y131.988 E.02141
G2 X125.678 Y132.718 I1.85 J-1.829 E.03573
G1 X126.142 Y132.358 E.00829
G1 X127.071 Y131.157 E.02141
G3 X129.393 Y130.428 I1.85 J1.829 E.03573
G1 X129.858 Y130.788 E.00829
G1 X130.786 Y131.988 E.02141
G2 X133.108 Y132.718 I1.85 J-1.829 E.03573
G1 X133.573 Y132.358 E.00829
G1 X134.502 Y131.157 E.02141
G3 X135.002 Y130.767 I1.19 J1.011 E.00901
G1 X135.002 Y134.132 E.04748
G2 X133.502 Y134.594 I-.418 J1.308 E.02356
G2 X132.199 Y133.465 I-4.819 J4.244 E.02441
M204 S10000
G1 X134.865 Y136.867 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521118
G1 F12600
M204 S4000
G1 X134.9 Y137.187 E.00529
; LINE_WIDTH: 0.479898
G1 X134.935 Y137.507 E.00486
; LINE_WIDTH: 0.439585
G3 X134.954 Y137.847 I-6.277 J.523 E.00469
; LINE_WIDTH: 0.40392
G1 X134.971 Y138.163 E.00399
; LINE_WIDTH: 0.39153
G3 X134.954 Y139.153 I-17.738 J.187 E.01208
; LINE_WIDTH: 0.438236
G1 X134.937 Y139.469 E.00435
; LINE_WIDTH: 0.47834
G3 X134.9 Y139.813 I-6.354 J-.505 E.0052
; LINE_WIDTH: 0.521121
G1 X134.865 Y140.133 E.00529
M204 S10000
G1 X133.017 Y142.906 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X134.099 Y141.563 I-8.43 J-7.899 E.02435
G3 X135.002 Y141.563 I.452 J2.128 E.01284
G1 X135.002 Y145.628 E.05735
G2 X134.502 Y146.018 I.69 J1.401 E.00901
G1 X133.573 Y147.219 E.02141
G1 X133.339 Y147.4 E.00418
G3 X130.786 Y146.849 I3.931 J-24.405 E.03686
G1 X129.858 Y145.649 E.02141
G1 X129.393 Y145.289 E.00829
G2 X127.81 Y145.507 I-.521 J2.07 E.0231
M73 P78 R6
G3 X126.384 Y144.528 I7.238 J-12.075 E.02442
M204 S10000
G1 X125.629 Y143.686 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.581704
G1 F12600
M204 S4000
G3 X125.237 Y143.361 I5.761 J-7.348 E.00937
; LINE_WIDTH: 0.540587
G1 X124.865 Y143.018 E.00864
; LINE_WIDTH: 0.491034
G1 X124.774 Y142.928 E.00197
G3 X123.752 Y141.672 I5.778 J-5.74 E.02505
; LINE_WIDTH: 0.532466
G3 X123.546 Y141.349 I5.909 J-3.992 E.00644
; LINE_WIDTH: 0.558504
G1 X123.39 Y141.072 E.0056
; LINE_WIDTH: 0.586467
G1 X123.234 Y140.796 E.00589
M204 S10000
G1 X122.313 Y139.42 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G3 X121.679 Y137.81 I18.185 J-8.094 E.02442
G1 X121.963 Y137.858 E.00406
G3 X122.97 Y138.92 I-1.553 J2.482 E.02087
G3 X123.302 Y136.503 I6.115 J-.393 E.03466
G1 X122.892 Y136.433 E.00587
G1 X122.427 Y136.073 E.00829
G1 X121.498 Y134.873 E.02141
G1 X121.038 Y134.504 E.00832
G3 X120.998 Y132.774 I26.179 J-1.47 E.02442
M204 S10000
G1 X134.865 Y115.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521123
G1 F12600
M204 S4000
G1 X134.9 Y114.813 E.00529
; LINE_WIDTH: 0.478341
G2 X134.937 Y114.469 I-6.319 J-.849 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y114.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y113.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y112.847 E.00399
; LINE_WIDTH: 0.439585
G2 X134.935 Y112.507 I-6.296 J.183 E.00469
; LINE_WIDTH: 0.479898
G1 X134.9 Y112.187 E.00486
; LINE_WIDTH: 0.521118
G1 X134.865 Y111.867 E.00529
M204 S10000
G1 X134.639 Y111.471 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G1 X134.954 Y111.437 E.00417
G1 X134.954 Y109.448 E.02611
G3 X133.392 Y108.936 I1.342 J-6.73 E.02164
G1 X133.195 Y109.201 E.00433
G3 X134.619 Y111.414 I-4.363 J4.371 E.03482
M204 S10000
G1 X134.47 Y109.805 F30000
; LINE_WIDTH: 0.664828
G1 F9000
M204 S4000
G2 X134.48 Y109.927 I-.038 J.065 E.00693
; CHANGE_LAYER
; Z_HEIGHT: 5
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X134.47 Y109.945 E-.02309
G1 X134.389 Y109.945 E-.08923
G1 X134.348 Y109.875 E-.08923
G1 X134.389 Y109.805 E-.08923
G1 X134.47 Y109.805 E-.08922
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 61/105
; update layer progress
M73 L61
M991 S0 P60 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z5.52 I-1.696 J-.676 P1  F30000
G1 X123.401 Y137.567 Z5.52
G1 Z5
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.527 Y136.994 E.00828
G3 X128.342 Y132.904 I5.423 J1.505 E.09462
G1 X128.563 Y132.892 E.00313
G1 X128.95 Y132.871 E.00547
G3 X123.391 Y137.627 I0 J5.628 E.38651
M204 S250
G1 X123.82 Y137.659 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.586 Y133.309 I5.138 J.844 E.09137
G3 X132.921 Y135.127 I.357 J5.228 E.06401
G3 X123.81 Y137.718 I-3.964 J3.376 E.27335
; WIPE_START
M204 S4000
G1 X123.93 Y137.106 E-.11848
G1 X124.11 Y136.571 E-.10719
G1 X124.347 Y136.059 E-.10718
G1 X124.475 Y135.847 E-.04715
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.894 Y124.413 Z5.6 F30000
G1 X123.33 Y113.295 Z5.6
G1 Z5
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.331 Y113.195 E.00141
G3 X128.342 Y107.904 I5.62 J.304 E.11183
G1 X128.563 Y107.892 E.00313
G1 X128.95 Y107.871 E.00547
G3 X123.331 Y113.805 I0 J5.628 E.36983
G1 X123.33 Y113.355 E.00635
M204 S250
G1 X123.748 Y113.295 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.759 Y113.218 E.00101
G3 X128.586 Y108.309 I5.199 J.284 E.09877
G3 X132.921 Y110.127 I.357 J5.228 E.06401
G3 X123.758 Y113.782 I-3.964 J3.376 E.25934
G1 X123.749 Y113.355 E.0056
; WIPE_START
M204 S4000
G1 X123.759 Y113.218 E-.02598
G1 X123.809 Y112.657 E-.1071
G1 X123.93 Y112.106 E-.10718
G1 X124.11 Y111.571 E-.10719
G1 X124.182 Y111.416 E-.03254
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z5.6 F30000
G1 Z5
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.347 J-14.393 E.3238
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.536 J-5.174 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.505 E.03477
G3 X120.21 Y133.496 I1.87 J-14.688 E.28062
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.813 Y103.943 E.00306
G1 X130.818 Y104.045 E.00133
G2 X135.396 Y108.669 I5.174 J-.543 E.09231
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.945 Y108.837 Z5.6 F30000
G1 Z5
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.578809
G1 F12600
M204 S4000
G3 X132.018 Y108.169 I199.014 J-276.973 E.02092
M204 S10000
G1 X131.644 Y108.052 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G1 X131.83 Y107.802 E.00439
G3 X130.937 Y106.704 I4.235 J-4.353 E.02002
G3 X129.858 Y106.222 I-.01 J-1.428 E.01719
G1 X128.929 Y105.118 E.02035
G2 X126.76 Y104.498 I-1.775 J2.108 E.03278
G1 X126.607 Y104.536 E.00223
G1 X126.142 Y104.911 E.00842
G1 X125.214 Y106.015 E.02035
G3 X122.892 Y106.596 I-1.679 J-1.779 E.03529
G1 X122.427 Y106.222 E.00842
G1 X121.498 Y105.118 E.02035
G2 X120.998 Y104.761 I-1.111 J1.028 E.00873
G1 X120.998 Y108.171 E.04811
G3 X122.427 Y108.626 I.361 J1.338 E.02236
G1 X123.356 Y109.73 E.02035
G2 X123.979 Y110.143 I1.306 J-1.294 E.01062
G2 X122.984 Y114.05 I5.045 J3.365 E.05798
G1 X122.427 Y113.652 E.00965
G1 X121.498 Y112.548 E.02035
G2 X120.998 Y112.191 I-1.111 J1.028 E.00873
G1 X120.998 Y115.602 E.04811
G3 X122.427 Y116.057 I.361 J1.338 E.02236
G1 X123.356 Y117.16 E.02035
G2 X124.805 Y117.835 I1.792 J-1.957 E.0229
G3 X123.747 Y116.472 I4.5 J-4.584 E.02441
; WIPE_START
G1 X124.378 Y117.384 E-.2107
G1 X124.805 Y117.835 E-.11795
G1 X124.542 Y117.773 E-.05135
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.11 Y118.596 Z5.6 F30000
G1 Z5
G1 E.4 F1800
G1 F9000
M204 S4000
G2 X133.573 Y117.367 I-9.574 J-12.889 E.02697
G1 X134.502 Y116.263 E.02035
G3 X135.002 Y115.907 I1.11 J1.027 E.00873
G1 X135.002 Y119.317 E.04811
G2 X133.573 Y119.772 I-.361 J1.338 E.02236
G1 X132.644 Y120.876 E.02035
G3 X131.251 Y121.547 I-1.968 J-2.303 E.02206
G3 X129.858 Y121.083 I-.282 J-1.477 E.02165
G1 X128.929 Y119.979 E.02035
G2 X127.875 Y119.394 I-1.957 J2.287 E.01711
G2 X126.142 Y119.772 I-.605 J1.387 E.02673
G1 X125.214 Y120.876 E.02035
G3 X123.82 Y121.547 I-1.968 J-2.303 E.02206
G3 X122.427 Y121.083 I-.282 J-1.477 E.02165
G1 X121.498 Y119.979 E.02035
G2 X120.998 Y119.622 I-1.111 J1.028 E.00873
G1 X120.998 Y123.032 E.04811
G3 X122.427 Y123.487 I.361 J1.338 E.02236
G1 X123.356 Y124.591 E.02035
G2 X124.749 Y125.262 I1.968 J-2.303 E.02206
G2 X126.142 Y124.798 I.282 J-1.477 E.02165
G1 X127.071 Y123.694 E.02035
G3 X128.464 Y123.023 I1.968 J2.303 E.02206
G3 X129.858 Y123.487 I.282 J1.477 E.02165
G1 X130.786 Y124.591 E.02035
G2 X132.18 Y125.262 I1.968 J-2.303 E.02206
M73 P78 R5
G2 X133.573 Y124.798 I.282 J-1.477 E.02165
G1 X134.502 Y123.694 E.02035
G3 X135.002 Y123.337 I1.11 J1.027 E.00873
G1 X135.002 Y126.747 E.04811
G2 X133.573 Y127.202 I-.361 J1.338 E.02236
G1 X132.644 Y128.306 E.02035
G3 X131.251 Y128.977 I-1.968 J-2.303 E.02206
G3 X129.858 Y128.513 I-.282 J-1.477 E.02165
G1 X128.929 Y127.409 E.02035
G2 X127.536 Y126.738 I-1.968 J2.303 E.02206
G2 X126.142 Y127.202 I-.282 J1.477 E.02165
G1 X125.214 Y128.306 E.02035
G3 X123.82 Y128.977 I-1.968 J-2.303 E.02206
G3 X122.427 Y128.513 I-.282 J-1.477 E.02165
G1 X121.498 Y127.409 E.02035
G2 X120.998 Y127.052 I-1.111 J1.028 E.00873
G1 X120.998 Y130.463 E.04811
G3 X122.427 Y130.918 I.361 J1.338 E.02236
G1 X123.356 Y132.021 E.02035
G2 X124.749 Y132.692 I1.968 J-2.303 E.02206
G2 X126.142 Y132.228 I.282 J-1.477 E.02165
G1 X127.071 Y131.124 E.02035
G3 X128.464 Y130.453 I1.968 J2.303 E.02206
G3 X129.858 Y130.918 I.282 J1.477 E.02165
G1 X130.786 Y132.021 E.02035
G2 X132.18 Y132.692 I1.968 J-2.303 E.02206
G2 X133.573 Y132.228 I.282 J-1.477 E.02165
G1 X134.502 Y131.124 E.02035
G3 X135.002 Y130.768 I1.11 J1.027 E.00873
G1 X135.002 Y134.178 E.04811
G2 X133.553 Y134.656 I-.322 J1.458 E.02259
G2 X132.265 Y133.51 I-8.615 J8.384 E.02435
M204 S10000
G1 X134.865 Y136.867 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521116
G1 F12600
M204 S4000
G1 X134.9 Y137.187 E.00529
; LINE_WIDTH: 0.479892
G1 X134.935 Y137.507 E.00486
; LINE_WIDTH: 0.439584
G3 X134.954 Y137.847 I-6.262 J.522 E.00469
; LINE_WIDTH: 0.40392
G1 X134.971 Y138.163 E.00399
; LINE_WIDTH: 0.39153
G3 X134.954 Y139.153 I-17.737 J.187 E.01208
; LINE_WIDTH: 0.438236
G1 X134.937 Y139.469 E.00435
; LINE_WIDTH: 0.478339
G3 X134.9 Y139.813 I-6.37 J-.507 E.0052
; LINE_WIDTH: 0.521115
G1 X134.865 Y140.133 E.00529
M204 S10000
G1 X132.885 Y143.018 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X134.037 Y141.689 I-4.828 J-5.349 E.02487
G3 X135.002 Y141.608 I.654 J2.016 E.01378
G1 X135.002 Y145.628 E.05672
G2 X134.502 Y145.985 I.61 J1.384 E.00873
G1 X133.573 Y147.089 E.02035
G1 X133.206 Y147.385 E.00665
G3 X130.75 Y146.838 I2.105 J-15.256 E.03554
G1 X129.858 Y145.778 E.01954
G2 X128.464 Y145.314 I-1.111 J1.013 E.02165
G2 X127.822 Y145.514 I.234 J1.884 E.00954
G3 X126.395 Y144.537 I7.208 J-12.057 E.02442
M204 S10000
G1 X125.629 Y143.686 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.581724
G1 F12600
M204 S4000
G3 X125.237 Y143.361 I5.762 J-7.351 E.00937
; LINE_WIDTH: 0.540596
G1 X124.865 Y143.018 E.00864
; LINE_WIDTH: 0.491036
G1 X124.774 Y142.928 E.00197
G3 X123.752 Y141.672 I5.778 J-5.74 E.02505
; LINE_WIDTH: 0.532466
G3 X123.546 Y141.349 I5.909 J-3.992 E.00644
; LINE_WIDTH: 0.558509
G1 X123.39 Y141.072 E.0056
; LINE_WIDTH: 0.586484
G1 X123.234 Y140.796 E.00589
M204 S10000
G1 X122.36 Y139.518 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G3 X121.715 Y137.912 I16.391 J-7.509 E.02442
G1 X121.963 Y137.974 E.0036
G3 X122.979 Y139.004 I-2.13 J3.118 E.02055
G3 X123.327 Y136.427 I6.058 J-.494 E.03697
G3 X122.427 Y135.944 I.073 J-1.216 E.01488
G1 X121.498 Y134.84 E.02035
G1 X121.038 Y134.502 E.00806
G3 X120.998 Y132.772 I26.295 J-1.47 E.02442
M204 S10000
G1 X134.865 Y115.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521117
G1 F12600
M204 S4000
G1 X134.9 Y114.813 E.00529
; LINE_WIDTH: 0.478339
G2 X134.937 Y114.469 I-6.335 J-.851 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y114.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y113.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y112.847 E.00399
; LINE_WIDTH: 0.439584
G2 X134.935 Y112.507 I-6.28 J.182 E.00469
; LINE_WIDTH: 0.479892
G1 X134.9 Y112.187 E.00486
; LINE_WIDTH: 0.521116
G1 X134.865 Y111.867 E.00529
M204 S10000
G1 X134.639 Y111.471 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G1 X134.954 Y111.437 E.00417
G1 X134.954 Y109.448 E.0261
G3 X133.392 Y108.936 I1.342 J-6.73 E.02164
G1 X133.195 Y109.201 E.00433
G3 X134.619 Y111.414 I-4.362 J4.371 E.03482
M204 S10000
G1 X134.47 Y109.805 F30000
; LINE_WIDTH: 0.664828
G1 F9000
M204 S4000
G2 X134.48 Y109.927 I-.038 J.065 E.00693
; CHANGE_LAYER
; Z_HEIGHT: 5.08
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X134.47 Y109.945 E-.02309
G1 X134.389 Y109.945 E-.08923
G1 X134.348 Y109.875 E-.08923
G1 X134.389 Y109.805 E-.08923
G1 X134.47 Y109.805 E-.08922
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 62/105
; update layer progress
M73 L62
M991 S0 P61 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z5.6 I-1.696 J-.676 P1  F30000
G1 X123.4 Y137.569 Z5.6
G1 Z5.08
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.53 Y136.995 E.0083
G3 X128.342 Y132.904 I5.421 J1.501 E.09461
G1 X128.549 Y132.893 E.00293
G1 X128.95 Y132.871 E.00567
G3 X123.393 Y137.628 I0 J5.625 E.38623
M204 S250
G1 X123.82 Y137.659 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.571 Y133.31 I5.138 J.844 E.09119
G3 X132.921 Y135.127 I.371 J5.228 E.0642
G3 X123.81 Y137.718 I-3.964 J3.375 E.27332
; WIPE_START
M204 S4000
G1 X123.93 Y137.106 E-.11848
G1 X124.11 Y136.571 E-.10719
G1 X124.347 Y136.059 E-.10718
G1 X124.475 Y135.847 E-.04715
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.894 Y124.413 Z5.68 F30000
G1 X123.33 Y113.294 Z5.68
G1 Z5.08
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.334 Y113.195 E.00139
G3 X128.342 Y107.904 I5.617 J.3 E.11181
G1 X128.549 Y107.893 E.00293
G1 X128.95 Y107.871 E.00567
G3 X123.334 Y113.805 I0 J5.625 E.36958
G1 X123.33 Y113.354 E.00636
M204 S250
G1 X123.748 Y113.294 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.759 Y113.218 E.001
G3 X128.571 Y108.31 I5.199 J.284 E.09858
G3 X132.921 Y110.127 I.371 J5.228 E.0642
G3 X123.758 Y113.782 I-3.964 J3.375 E.25932
G1 X123.749 Y113.354 E.00562
; WIPE_START
M204 S4000
G1 X123.759 Y113.218 E-.0258
G1 X123.809 Y112.657 E-.1071
G1 X123.93 Y112.106 E-.10718
G1 X123.989 Y111.931 E-.03508
G1 X124.11 Y111.571 E-.07211
G1 X124.182 Y111.415 E-.03273
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z5.68 F30000
G1 Z5.08
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.347 J-14.393 E.3238
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.17 E.09837
M204 S250
G1 X135.456 Y108.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.536 J-5.174 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.869 J-14.687 E.28062
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.813 Y103.95 E.00316
G1 X130.818 Y104.045 E.00124
G2 X135.396 Y108.669 I5.173 J-.543 E.09231
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.945 Y108.837 Z5.68 F30000
G1 Z5.08
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.578811
G1 F12600
M204 S4000
G3 X132.018 Y108.169 I189.245 J-263.446 E.02092
M204 S10000
G1 X131.689 Y107.992 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G1 X131.83 Y107.802 E.00334
G3 X130.896 Y106.641 I4.294 J-4.407 E.02107
G3 X129.858 Y106.109 I.173 J-1.617 E.01684
G1 X128.929 Y105.084 E.01951
G2 X126.607 Y104.64 I-1.542 J1.773 E.03495
G2 X125.214 Y106.049 I4.169 J5.516 E.02805
G3 X122.892 Y106.492 I-1.541 J-1.768 E.03495
G3 X121.498 Y105.084 I4.169 J-5.516 E.02805
G2 X120.998 Y104.758 I-1.031 J1.036 E.00848
G1 X120.998 Y108.213 E.04874
G3 X122.427 Y108.739 I.279 J1.445 E.02259
G1 X123.356 Y109.764 E.01951
G2 X123.981 Y110.14 I1.214 J-1.31 E.01036
G2 X122.973 Y113.949 I5.071 J3.379 E.0566
G1 X122.892 Y113.923 E.00121
G3 X121.498 Y112.514 I4.169 J-5.516 E.02805
G2 X120.998 Y112.188 I-1.031 J1.036 E.00848
G1 X120.998 Y115.643 E.04874
G3 X122.427 Y116.17 I.279 J1.445 E.02259
G1 X123.356 Y117.194 E.01951
G2 X124.761 Y117.788 I1.667 J-1.987 E.02184
G3 X123.714 Y116.417 I4.511 J-4.528 E.02441
; WIPE_START
G1 X124.378 Y117.384 E-.22288
G1 X124.761 Y117.788 E-.10575
G1 X124.495 Y117.735 E-.05137
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.695 Y118.18 Z5.68 F30000
G1 Z5.08
G1 E.4 F1800
G1 F9000
M204 S4000
G2 X134.502 Y116.229 I-17.123 J-17.678 E.03753
G3 X135.002 Y115.904 I1.031 J1.037 E.00848
G1 X135.002 Y119.358 E.04874
G2 X133.573 Y119.885 I-.279 J1.445 E.02259
G1 X132.644 Y120.91 E.01951
G3 X130.322 Y121.353 I-1.541 J-1.768 E.03495
G3 X128.929 Y119.945 I4.17 J-5.517 E.02805
G2 X126.607 Y119.501 I-1.541 J1.768 E.03495
G2 X125.214 Y120.91 I4.17 J5.517 E.02805
G3 X122.892 Y121.353 I-1.541 J-1.768 E.03495
G3 X121.498 Y119.945 I4.17 J-5.517 E.02805
G2 X120.998 Y119.619 I-1.031 J1.036 E.00848
G1 X120.998 Y123.074 E.04874
G3 X122.427 Y123.6 I.279 J1.445 E.02259
G1 X123.356 Y124.625 E.01951
G2 X125.678 Y125.069 I1.541 J-1.768 E.03495
G2 X127.071 Y123.66 I-4.17 J-5.517 E.02805
G3 X129.393 Y123.216 I1.541 J1.768 E.03495
G3 X130.786 Y124.625 I-4.17 J5.517 E.02805
G2 X133.108 Y125.069 I1.541 J-1.768 E.03495
G2 X134.502 Y123.66 I-4.17 J-5.517 E.02805
G3 X135.002 Y123.334 I1.031 J1.037 E.00848
G1 X135.002 Y126.789 E.04874
G2 X133.573 Y127.315 I-.279 J1.445 E.02259
G1 X132.644 Y128.34 E.01951
G3 X130.322 Y128.784 I-1.541 J-1.769 E.03495
G3 X128.929 Y127.375 I4.17 J-5.517 E.02805
G2 X126.607 Y126.931 I-1.541 J1.768 E.03495
G2 X125.214 Y128.34 I4.17 J5.517 E.02805
G3 X122.892 Y128.784 I-1.541 J-1.768 E.03495
G3 X121.498 Y127.375 I4.17 J-5.517 E.02805
G2 X120.998 Y127.049 I-1.031 J1.036 E.00848
G1 X120.998 Y130.504 E.04874
G3 X122.427 Y131.031 I.279 J1.445 E.02259
G1 X123.356 Y132.055 E.01951
G2 X125.678 Y132.499 I1.541 J-1.768 E.03495
G2 X127.071 Y131.09 I-4.17 J-5.517 E.02805
G3 X129.393 Y130.647 I1.541 J1.768 E.03495
G3 X130.786 Y132.055 I-4.17 J5.517 E.02805
G2 X133.108 Y132.499 I1.541 J-1.768 E.03495
G2 X134.502 Y131.09 I-4.17 J-5.517 E.02805
G3 X135.002 Y130.765 I1.031 J1.037 E.00848
G1 X135.002 Y134.219 E.04874
G2 X133.603 Y134.721 I-.285 J1.407 E.02204
G2 X132.333 Y133.555 I-8.023 J7.467 E.02435
M204 S10000
G1 X134.865 Y136.867 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521118
G1 F12600
M204 S4000
G1 X134.9 Y137.187 E.00529
; LINE_WIDTH: 0.479898
G1 X134.935 Y137.507 E.00486
; LINE_WIDTH: 0.439585
G3 X134.954 Y137.847 I-6.277 J.523 E.00469
; LINE_WIDTH: 0.40392
G1 X134.971 Y138.163 E.004
; LINE_WIDTH: 0.39153
G3 X134.954 Y139.153 I-17.738 J.187 E.01208
; LINE_WIDTH: 0.438236
G1 X134.937 Y139.469 E.00435
; LINE_WIDTH: 0.478343
M73 P79 R5
G3 X134.9 Y139.813 I-6.353 J-.505 E.0052
; LINE_WIDTH: 0.521131
G1 X134.865 Y140.133 E.00529
M204 S10000
G1 X132.68 Y143.192 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X133.863 Y141.936 I-4.018 J-4.97 E.02441
G3 X135.002 Y141.65 I.858 J1.003 E.01717
G1 X135.002 Y145.626 E.05609
G2 X134.502 Y145.951 I.531 J1.362 E.00848
G3 X133.089 Y147.366 I-5.655 J-4.233 E.02831
G3 X130.704 Y146.825 I2.166 J-15.071 E.03454
G2 X129.393 Y145.508 I-5.206 J3.868 E.02631
G2 X127.833 Y145.52 I-.767 J1.733 E.02269
G3 X126.405 Y144.544 I7.186 J-12.046 E.02442
M204 S10000
G1 X125.629 Y143.686 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.581724
G1 F12600
M204 S4000
G3 X125.237 Y143.361 I5.838 J-7.441 E.00937
; LINE_WIDTH: 0.540611
G1 X124.865 Y143.018 E.00864
; LINE_WIDTH: 0.491035
G1 X124.774 Y142.928 E.00197
G3 X123.752 Y141.672 I5.778 J-5.739 E.02505
; LINE_WIDTH: 0.532473
G3 X123.546 Y141.349 I5.841 J-3.949 E.00644
; LINE_WIDTH: 0.558513
G1 X123.39 Y141.072 E.0056
; LINE_WIDTH: 0.586473
G1 X123.234 Y140.796 E.00589
M204 S10000
G1 X122.407 Y139.611 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G3 X121.751 Y138.01 I13.707 J-6.548 E.02442
G3 X122.987 Y139.079 I-1.335 J2.791 E.02334
G3 X123.35 Y136.361 I6.054 J-.577 E.03903
G1 X122.892 Y136.214 E.00678
G3 X121.498 Y134.806 I4.17 J-5.517 E.02805
G1 X121.037 Y134.497 E.00783
G3 X120.998 Y132.766 I26.631 J-1.47 E.02442
M204 S10000
G1 X134.865 Y115.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521125
G1 F12600
M204 S4000
G1 X134.9 Y114.813 E.00529
; LINE_WIDTH: 0.478341
G2 X134.937 Y114.469 I-6.319 J-.849 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y114.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y113.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y112.847 E.004
; LINE_WIDTH: 0.439585
G2 X134.935 Y112.507 I-6.296 J.183 E.00469
; LINE_WIDTH: 0.479898
G1 X134.9 Y112.187 E.00486
; LINE_WIDTH: 0.521118
G1 X134.865 Y111.867 E.00529
M204 S10000
G1 X134.639 Y111.471 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G1 X134.954 Y111.437 E.00417
G1 X134.954 Y109.448 E.02611
G3 X133.392 Y108.936 I1.342 J-6.73 E.02164
G1 X133.195 Y109.201 E.00433
G3 X134.619 Y111.414 I-4.363 J4.371 E.03482
M204 S10000
G1 X134.47 Y109.805 F30000
; LINE_WIDTH: 0.664828
G1 F9000
M204 S4000
G2 X134.48 Y109.927 I-.038 J.065 E.00693
; CHANGE_LAYER
; Z_HEIGHT: 5.16
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X134.47 Y109.945 E-.02309
G1 X134.389 Y109.945 E-.08923
G1 X134.348 Y109.875 E-.08923
G1 X134.389 Y109.805 E-.08923
G1 X134.47 Y109.805 E-.08922
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 63/105
; update layer progress
M73 L63
M991 S0 P62 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z5.68 I-1.696 J-.676 P1  F30000
G1 X123.4 Y137.57 Z5.68
G1 Z5.16
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.53 Y136.995 E.00832
G3 X128.342 Y132.904 I5.421 J1.501 E.09461
G1 X128.534 Y132.894 E.00272
G1 X128.95 Y132.871 E.00588
G3 X123.393 Y137.63 I0 J5.625 E.38621
M204 S250
G1 X123.82 Y137.659 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.557 Y133.311 I5.138 J.843 E.09099
G3 X132.533 Y134.717 I.408 J5.172 E.05703
G3 X123.811 Y137.718 I-3.575 J3.785 E.28074
; WIPE_START
M204 S4000
G1 X123.93 Y137.106 E-.11848
G1 X123.984 Y136.945 E-.03234
G1 X124.11 Y136.571 E-.07485
G1 X124.347 Y136.059 E-.10718
G1 X124.475 Y135.847 E-.04715
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.894 Y124.413 Z5.76 F30000
G1 X123.33 Y113.293 Z5.76
G1 Z5.16
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.333 Y113.195 E.00138
G3 X128.342 Y107.904 I5.617 J.301 E.11181
G1 X128.534 Y107.894 E.00272
G1 X128.95 Y107.871 E.00588
G3 X123.334 Y113.805 I0 J5.625 E.36962
G1 X123.33 Y113.353 E.00637
M204 S250
G1 X123.748 Y113.293 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.759 Y113.219 E.00099
G3 X128.557 Y108.311 I5.199 J.284 E.09839
G3 X132.533 Y109.717 I.408 J5.172 E.05703
G3 X123.759 Y113.782 I-3.575 J3.785 E.26674
G1 X123.749 Y113.353 E.00563
; WIPE_START
M204 S4000
G1 X123.759 Y113.219 E-.02561
G1 X123.809 Y112.657 E-.10709
G1 X123.93 Y112.106 E-.10718
G1 X123.984 Y111.945 E-.03234
G1 X124.11 Y111.571 E-.07485
G1 X124.183 Y111.414 E-.03292
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z5.76 F30000
G1 Z5.16
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.347 J-14.393 E.3238
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.17 E.09837
M204 S250
G1 X135.456 Y108.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.536 J-5.174 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.505 E.03477
G3 X120.21 Y133.496 I1.867 J-14.686 E.28063
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.814 Y103.957 E.00325
G1 X130.818 Y104.045 E.00115
G2 X135.396 Y108.669 I5.173 J-.543 E.09231
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.075
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.945 Y108.837 Z5.76 F30000
G1 Z5.16
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.578807
G1 F12600
M204 S4000
G3 X132.018 Y108.169 I190.441 J-265.098 E.02092
M204 S10000
G1 X131.733 Y107.932 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G1 X131.83 Y107.802 E.00228
G3 X130.855 Y106.578 I4.379 J-4.485 E.02213
G3 X129.858 Y106.007 I.407 J-1.867 E.01648
G2 X128.464 Y104.765 I-3.874 J2.944 E.02649
G2 X126.142 Y105.126 I-.925 J1.7 E.03563
G3 X124.749 Y106.367 I-3.874 J-2.944 E.02649
G3 X122.427 Y106.007 I-.925 J-1.7 E.03563
G2 X120.998 Y104.752 I-3.864 J2.961 E.027
G1 X120.998 Y108.25 E.04935
G3 X122.427 Y108.841 I.17 J1.613 E.02274
G2 X123.981 Y110.139 I3.593 J-2.721 E.02882
G2 X122.963 Y113.856 I5.117 J3.399 E.05529
G1 X122.892 Y113.829 E.00108
G3 X121.498 Y112.479 I20.099 J-22.139 E.02737
G2 X120.998 Y112.183 I-.954 J1.042 E.00826
G1 X120.998 Y115.681 E.04935
G3 X122.427 Y116.271 I.17 J1.613 E.02274
G2 X123.82 Y117.513 I3.874 J-2.944 E.02649
G2 X124.719 Y117.744 I1.052 J-2.234 E.01316
G3 X123.682 Y116.364 I4.554 J-4.5 E.02441
; WIPE_START
G1 X123.985 Y116.867 E-.11138
G1 X124.719 Y117.744 E-.21726
G1 X124.451 Y117.703 E-.05136
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X133 Y117.92 Z5.76 F30000
G1 Z5.16
G1 E.4 F1800
G1 F9000
M204 S4000
G2 X134.087 Y116.582 I-8.17 J-7.75 E.02435
G3 X135.002 Y115.898 I2.522 J2.418 E.01619
G1 X135.002 Y119.396 E.04935
G2 X133.573 Y119.987 I-.17 J1.613 E.02274
G3 X132.18 Y121.228 I-3.874 J-2.944 E.02649
G3 X129.858 Y120.868 I-.925 J-1.7 E.03563
G2 X128.464 Y119.626 I-3.874 J2.944 E.02649
G2 X126.142 Y119.987 I-.925 J1.7 E.03563
G3 X124.749 Y121.228 I-3.874 J-2.944 E.02649
G3 X122.427 Y120.868 I-.925 J-1.7 E.03563
G2 X120.998 Y119.613 I-3.864 J2.961 E.027
G1 X120.998 Y123.111 E.04935
G3 X122.427 Y123.702 I.17 J1.613 E.02274
G2 X123.82 Y124.944 I3.874 J-2.944 E.02649
G2 X126.142 Y124.583 I.925 J-1.7 E.03563
G3 X127.536 Y123.341 I3.874 J2.944 E.02649
G3 X129.858 Y123.702 I.925 J1.7 E.03563
G2 X131.251 Y124.944 I3.874 J-2.944 E.02649
G2 X133.573 Y124.583 I.925 J-1.7 E.03563
G3 X135.002 Y123.329 I3.864 J2.961 E.027
G1 X135.002 Y126.827 E.04935
G2 X133.573 Y127.417 I-.17 J1.613 E.02274
G3 X132.18 Y128.659 I-3.874 J-2.944 E.02649
G3 X129.858 Y128.298 I-.925 J-1.7 E.03563
G2 X128.464 Y127.057 I-3.874 J2.944 E.02649
G2 X126.142 Y127.417 I-.925 J1.7 E.03563
G3 X124.749 Y128.659 I-3.874 J-2.944 E.02649
G3 X122.427 Y128.298 I-.925 J-1.7 E.03563
G2 X120.998 Y127.044 I-3.864 J2.961 E.027
G1 X120.998 Y130.542 E.04935
G3 X122.427 Y131.132 I.17 J1.613 E.02274
G2 X123.82 Y132.374 I3.874 J-2.944 E.02649
G2 X126.142 Y132.014 I.925 J-1.7 E.03563
G3 X127.536 Y130.772 I3.874 J2.944 E.02649
G3 X129.858 Y131.132 I.925 J1.7 E.03563
G2 X131.251 Y132.374 I3.874 J-2.944 E.02649
G2 X133.573 Y132.014 I.925 J-1.7 E.03563
G3 X135.002 Y130.759 I3.864 J2.961 E.027
G1 X135.002 Y134.257 E.04935
G2 X133.65 Y134.783 I-.191 J1.51 E.02134
G2 X132.397 Y133.599 I-7.914 J7.121 E.02435
M204 S10000
G1 X134.865 Y136.867 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521118
G1 F12600
M204 S4000
G1 X134.9 Y137.187 E.00529
; LINE_WIDTH: 0.479898
G1 X134.935 Y137.507 E.00486
; LINE_WIDTH: 0.439585
G3 X134.954 Y137.847 I-6.277 J.523 E.00469
; LINE_WIDTH: 0.40392
G1 X134.971 Y138.163 E.004
; LINE_WIDTH: 0.39153
G3 X134.954 Y139.153 I-17.738 J.187 E.01208
; LINE_WIDTH: 0.438236
G1 X134.937 Y139.469 E.00435
; LINE_WIDTH: 0.478341
G3 X134.9 Y139.813 I-6.354 J-.505 E.0052
; LINE_WIDTH: 0.521123
G1 X134.865 Y140.133 E.00529
M204 S10000
G1 X132.408 Y143.393 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G2 X133.658 Y142.206 I-6.684 J-8.289 E.02435
G3 X135.002 Y141.688 I1.15 J.98 E.02119
G1 X135.002 Y145.62 E.05548
G2 X133.573 Y146.874 I2.435 J4.215 E.027
G3 X132.916 Y147.339 I-.989 J-.703 E.01157
G3 X130.622 Y146.798 I5.355 J-27.831 E.03325
G2 X129.393 Y145.602 I-14.798 J13.977 E.0242
G2 X127.841 Y145.525 I-.859 J1.628 E.02264
G3 X126.412 Y144.55 I7.168 J-12.037 E.02442
M204 S10000
G1 X125.629 Y143.686 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.581704
G1 F12600
M204 S4000
G3 X125.237 Y143.361 I5.809 J-7.407 E.00937
; LINE_WIDTH: 0.540587
G1 X124.865 Y143.018 E.00864
; LINE_WIDTH: 0.491049
G1 X124.774 Y142.928 E.00197
G3 X123.752 Y141.672 I5.777 J-5.739 E.02505
; LINE_WIDTH: 0.53247
G3 X123.546 Y141.349 I5.866 J-3.964 E.00644
; LINE_WIDTH: 0.558509
G1 X123.39 Y141.072 E.0056
; LINE_WIDTH: 0.58648
G1 X123.234 Y140.796 E.00589
M204 S10000
G1 X122.452 Y139.699 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G3 X121.783 Y138.104 I13.039 J-6.402 E.02442
G1 X121.963 Y138.171 E.00271
G3 X122.999 Y139.187 I-7.326 J8.513 E.02048
G3 X123.371 Y136.297 I6.077 J-.687 E.04151
G3 X122.427 Y135.729 I.606 J-2.076 E.01572
G2 X121.036 Y134.489 I-3.873 J2.944 E.02645
G3 X120.998 Y132.758 I27.173 J-1.47 E.02442
M204 S10000
G1 X134.865 Y115.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521119
G1 F12600
M204 S4000
G1 X134.9 Y114.813 E.00529
; LINE_WIDTH: 0.478339
G2 X134.937 Y114.469 I-6.318 J-.849 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y114.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y113.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y112.847 E.00399
; LINE_WIDTH: 0.439584
G2 X134.935 Y112.507 I-6.28 J.182 E.00469
; LINE_WIDTH: 0.479892
G1 X134.9 Y112.187 E.00486
; LINE_WIDTH: 0.521116
G1 X134.865 Y111.867 E.00529
M204 S10000
G1 X134.639 Y111.471 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G1 X134.954 Y111.437 E.00417
G1 X134.954 Y109.448 E.0261
G3 X133.392 Y108.936 I1.343 J-6.733 E.02164
G1 X133.195 Y109.201 E.00433
G3 X134.619 Y111.414 I-4.362 J4.371 E.03482
M204 S10000
G1 X134.47 Y109.805 F30000
; LINE_WIDTH: 0.664828
G1 F9000
M204 S4000
G2 X134.48 Y109.927 I-.038 J.065 E.00693
; CHANGE_LAYER
; Z_HEIGHT: 5.24
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X134.47 Y109.945 E-.02309
G1 X134.389 Y109.945 E-.08923
G1 X134.348 Y109.875 E-.08923
G1 X134.389 Y109.805 E-.08923
G1 X134.47 Y109.805 E-.08922
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 64/105
; update layer progress
M73 L64
M991 S0 P63 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z5.76 I-1.696 J-.676 P1  F30000
G1 X123.4 Y137.571 Z5.76
G1 Z5.24
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.527 Y136.994 E.00834
G3 X128.342 Y132.904 I5.423 J1.505 E.09462
G1 X128.52 Y132.895 E.00252
G1 X128.95 Y132.871 E.00608
G3 X123.39 Y137.631 I0 J5.628 E.38645
M204 S250
G1 X123.82 Y137.659 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.543 Y133.312 I5.138 J.843 E.09081
G3 X132.533 Y134.717 I.421 J5.173 E.05722
G3 X123.81 Y137.718 I-3.576 J3.785 E.28075
; WIPE_START
M204 S4000
G1 X123.93 Y137.106 E-.11848
G1 X124.11 Y136.571 E-.10719
G1 X124.347 Y136.059 E-.10718
G1 X124.475 Y135.847 E-.04715
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.894 Y124.413 Z5.84 F30000
G1 X123.33 Y113.292 Z5.84
G1 Z5.24
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.332 Y113.195 E.00136
G3 X128.342 Y107.904 I5.617 J.301 E.11182
G1 X128.52 Y107.895 E.00252
G3 X128.95 Y119.129 I.426 J5.609 E.25526
G1 X128.772 Y119.119 E.00252
G3 X123.333 Y113.805 I.178 J-5.623 E.11781
G1 X123.33 Y113.352 E.00639
M204 S250
G1 X123.748 Y113.292 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.759 Y113.218 E.00098
G3 X128.543 Y108.312 I5.199 J.284 E.09821
G3 X132.533 Y109.717 I.421 J5.172 E.05722
G3 X123.758 Y113.782 I-3.576 J3.785 E.26674
G1 X123.749 Y113.352 E.00564
; WIPE_START
M204 S4000
G1 X123.759 Y113.218 E-.02542
G1 X123.809 Y112.657 E-.1071
G1 X123.93 Y112.106 E-.10718
G1 X124.11 Y111.571 E-.10719
G1 X124.183 Y111.413 E-.0331
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z5.84 F30000
G1 Z5.24
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.347 J-14.393 E.3238
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.536 J-5.174 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.866 J-14.685 E.28063
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.814 Y103.964 E.00334
G1 X130.818 Y104.045 E.00106
G2 X135.396 Y108.669 I5.174 J-.543 E.09231
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.075
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.945 Y108.837 Z5.84 F30000
G1 Z5.24
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.578807
G1 F12600
M204 S4000
G3 X132.018 Y108.169 I190.441 J-265.098 E.02092
M204 S10000
G1 X130.646 Y107.335 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G1 X130.946 Y107.419 E.00439
G3 X130.205 Y106.211 I5.406 J-4.146 E.02002
G2 X128.929 Y105.011 I-155.148 J163.803 E.02471
G1 X128.729 Y104.901 E.00322
G1 X126.514 Y104.901 E.03125
G3 X125.214 Y106.121 I-295.815 J-313.97 E.02516
G3 X122.892 Y106.311 I-1.318 J-1.82 E.03456
G2 X121.401 Y104.958 I-79.369 J85.913 E.02841
G1 X121.401 Y108.324 E.04749
G3 X122.427 Y108.934 I-.496 J2.001 E.01709
G2 X123.609 Y109.976 I3.537 J-2.822 E.02234
G2 X122.557 Y113.455 I6.158 J3.761 E.05183
G2 X121.401 Y112.388 I-21.236 J21.854 E.02219
G1 X121.401 Y115.755 E.04749
G3 X122.427 Y116.365 I-.496 J2.001 E.01709
G2 X124.07 Y117.645 I3.36 J-2.619 E.02969
G2 X125.299 Y118.749 I5.203 J-4.557 E.02335
; WIPE_START
G1 X124.547 Y118.149 E-.18273
G1 X124.07 Y117.645 E-.13176
G1 X123.765 Y117.484 E-.06551
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X134.599 Y117.738 Z5.84 F30000
G1 Z5.24
G1 E.4 F1800
G1 F9000
M204 S4000
G1 X134.599 Y119.47 E.02443
G2 X133.573 Y120.08 I.496 J2.001 E.01709
G3 X131.715 Y121.38 I-3.035 J-2.361 E.03247
G3 X129.858 Y120.774 I-.424 J-1.85 E.02896
G2 X128.95 Y119.903 I-4.58 J3.862 E.01778
G3 X126.888 Y119.561 I.96 J-12.168 E.02954
G2 X125.678 Y120.579 I1.593 J3.121 E.0225
G3 X122.892 Y121.172 I-1.781 J-1.524 E.0432
G2 X121.401 Y119.819 I-79.369 J85.913 E.02841
G1 X121.401 Y123.185 E.04749
G3 X122.427 Y123.795 I-.496 J2.001 E.01709
G2 X124.285 Y125.095 I3.035 J-2.361 E.03247
G2 X126.142 Y124.489 I.424 J-1.85 E.02896
G3 X128 Y123.19 I3.035 J2.361 E.03247
G3 X129.858 Y123.795 I.424 J1.85 E.02896
G2 X131.715 Y125.095 I3.035 J-2.361 E.03247
G2 X133.573 Y124.489 I.424 J-1.85 E.02896
G3 X134.599 Y123.534 I4.201 J3.483 E.01984
G1 X134.599 Y126.9 E.04749
G2 X133.573 Y127.511 I.495 J2.001 E.01709
G3 X131.715 Y128.81 I-3.035 J-2.361 E.03247
G3 X129.858 Y128.205 I-.424 J-1.85 E.02896
G2 X128 Y126.905 I-3.035 J2.361 E.03247
G2 X126.142 Y127.511 I-.424 J1.85 E.02896
G3 X124.285 Y128.81 I-3.035 J-2.361 E.03247
G3 X122.427 Y128.205 I-.424 J-1.85 E.02896
G2 X121.401 Y127.249 I-4.2 J3.482 E.01984
G1 X121.401 Y130.616 E.04749
G3 X122.427 Y131.226 I-.495 J2.001 E.01709
G2 X124.285 Y132.525 I3.035 J-2.361 E.03247
G2 X126.142 Y131.92 I.424 J-1.85 E.02896
G3 X128 Y130.62 I3.035 J2.361 E.03247
G3 X129.858 Y131.226 I.424 J1.85 E.02896
G2 X131.715 Y132.525 I3.035 J-2.361 E.03247
G2 X133.573 Y131.92 I.424 J-1.85 E.02896
G3 X134.599 Y130.964 I4.2 J3.482 E.01984
G1 X134.599 Y134.331 E.04749
G2 X133.999 Y134.576 I.631 J2.4 E.00918
G2 X132.77 Y133.365 I-10.581 J9.507 E.02435
M204 S10000
G1 X134.865 Y136.867 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521116
G1 F12600
M204 S4000
G1 X134.9 Y137.187 E.00529
; LINE_WIDTH: 0.479892
G1 X134.935 Y137.507 E.00486
; LINE_WIDTH: 0.439584
G3 X134.954 Y137.847 I-6.261 J.522 E.00469
; LINE_WIDTH: 0.40392
G1 X134.971 Y138.163 E.00399
; LINE_WIDTH: 0.39153
G3 X134.954 Y139.153 I-17.738 J.187 E.01208
; LINE_WIDTH: 0.438236
G1 X134.937 Y139.469 E.00435
; LINE_WIDTH: 0.478341
G3 X134.9 Y139.813 I-6.352 J-.505 E.0052
; LINE_WIDTH: 0.521124
G1 X134.865 Y140.133 E.00529
M204 S10000
G1 X134.599 Y144.094 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G1 X134.599 Y145.825 E.02443
G2 X133.296 Y146.991 I78.526 J89.095 E.02467
G3 X129.852 Y146.082 I1.858 J-14.013 E.05039
G2 X128.449 Y145.416 I-1.432 J1.207 E.02259
G3 X127.242 Y144.661 I5.401 J-9.972 E.0201
G1 X127.496 Y144.732 E.00371
M204 S10000
M73 P80 R5
G1 X125.629 Y143.686 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.581715
G1 F12600
M204 S4000
G3 X125.237 Y143.361 I5.781 J-7.373 E.00937
; LINE_WIDTH: 0.540596
G1 X124.865 Y143.018 E.00864
; LINE_WIDTH: 0.491036
G1 X124.774 Y142.928 E.00197
G3 X123.752 Y141.672 I5.778 J-5.74 E.02505
; LINE_WIDTH: 0.532473
G3 X123.546 Y141.349 I5.841 J-3.949 E.00644
; LINE_WIDTH: 0.558513
G1 X123.39 Y141.072 E.0056
; LINE_WIDTH: 0.586473
G1 X123.234 Y140.796 E.00589
M204 S10000
G1 X121.726 Y136.423 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F9000
M204 S4000
G3 X121.462 Y134.714 I13.334 J-2.933 E.02442
G2 X123.021 Y136.089 I19.287 J-20.282 E.02934
G3 X123.887 Y134.596 I6.234 J2.617 E.02441
; WIPE_START
G1 X123.293 Y135.501 E-.20551
G1 X123.021 Y136.089 E-.12317
G1 X122.806 Y135.925 E-.05132
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X129.517 Y145.201 Z5.84 F30000
G1 X130.673 Y146.799 Z5.84
G1 Z5.24
G1 E.4 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.357526
G1 F7200
M204 S4000
G2 X134.812 Y147.473 I4.31 J-13.418 E.04669
; LINE_WIDTH: 0.372578
G1 X134.884 Y147.459 E.00085
; LINE_WIDTH: 0.392672
G1 X134.955 Y147.446 E.0009
G1 X134.986 Y147.303 E.00179
; LINE_WIDTH: 0.35911
G1 X134.986 Y140.688 E.07373
G1 X134.961 Y140.558 E.00148
G1 X134.726 Y140.507 E.00267
G1 X134.632 Y140.518 E.00106
; LINE_WIDTH: 0.360586
G1 X134.269 Y141.309 E.00974
G3 X126.433 Y143.963 I-5.319 J-2.809 E.10212
G1 X126.08 Y143.797 E.00437
G1 X125.924 Y143.966 E.00257
G1 X125.885 Y144.077 E.00131
G1 X126.774 Y144.81 E.0129
G2 X130.617 Y146.778 I8.457 J-11.773 E.04851
; WIPE_START
G1 X129.847 Y146.501 E-.15547
G1 X129.041 Y146.152 E-.16689
G1 X128.771 Y146.014 E-.05764
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X130.987 Y134.782 Z5.84 F30000
G1 X134.865 Y115.133 Z5.84
G1 Z5.24
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.521119
G1 F12600
M204 S4000
G1 X134.9 Y114.813 E.00529
; LINE_WIDTH: 0.47834
G2 X134.937 Y114.469 I-6.316 J-.849 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y114.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y113.164 I-17.721 J-.802 E.01208
; LINE_WIDTH: 0.403913
G1 X134.954 Y112.847 E.00399
; LINE_WIDTH: 0.439569
G2 X134.935 Y112.507 I-6.288 J.182 E.00469
; LINE_WIDTH: 0.479895
G1 X134.9 Y112.187 E.00486
; LINE_WIDTH: 0.521117
G1 X134.865 Y111.867 E.00529
M204 S10000
G1 X134.639 Y111.471 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G1 X134.954 Y111.437 E.00417
G1 X134.954 Y109.448 E.0261
G3 X133.392 Y108.936 I1.343 J-6.733 E.02164
G1 X133.195 Y109.201 E.00433
G3 X134.619 Y111.414 I-4.362 J4.371 E.03482
M204 S10000
G1 X134.47 Y109.805 F30000
; LINE_WIDTH: 0.664828
G1 F9000
M204 S4000
G2 X134.48 Y109.927 I-.038 J.065 E.00693
; WIPE_START
G1 X134.47 Y109.945 E-.02309
G1 X134.389 Y109.945 E-.08923
G1 X134.348 Y109.875 E-.08923
G1 X134.389 Y109.805 E-.08923
G1 X134.47 Y109.805 E-.08922
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.81 Y105.628 Z5.84 F30000
G1 X121.044 Y104.544 Z5.84
G1 Z5.24
G1 E.4 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.401313
G1 F7200
M204 S4000
G1 X121.029 Y104.614 E.0009
; LINE_WIDTH: 0.35804
G1 X121.014 Y104.685 E.0008
G1 X121.014 Y133.486 E.32001
G2 X122.886 Y140.45 I13.727 J.044 E.08107
G1 X123.105 Y140.397 E.00251
G1 X123.208 Y140.316 E.00146
G1 X123.016 Y139.482 E.0095
G3 X134.535 Y136.265 I5.937 J-.973 E.1953
G1 X134.632 Y136.482 E.00264
G1 X134.863 Y136.477 E.00257
; LINE_WIDTH: 0.358323
G1 X134.961 Y136.442 E.00115
G1 X134.986 Y136.312 E.00148
G1 X134.986 Y115.688 E.22934
G1 X134.961 Y115.558 E.00148
G1 X134.724 Y115.507 E.00269
G1 X134.631 Y115.517 E.00104
; LINE_WIDTH: 0.358358
G1 X134.269 Y116.309 E.00968
G3 X131.472 Y108.05 I-5.317 J-2.803 E.3115
; LINE_WIDTH: 0.385548
G1 X131.573 Y108.076 E.00125
G2 X131.777 Y107.806 I-.318 J-.452 E.00412
; LINE_WIDTH: 0.366292
G1 X131.139 Y107.043 E.01132
G3 X130.128 Y104.748 I4.703 J-3.443 E.02876
; LINE_WIDTH: 0.391292
G1 X130.067 Y104.541 E.00264
G1 X129.933 Y104.514 E.00166
; LINE_WIDTH: 0.357528
G1 X121.185 Y104.514 E.09705
; LINE_WIDTH: 0.372123
G1 X121.143 Y104.523 E.00049
; LINE_WIDTH: 0.401313
G1 X121.102 Y104.531 E.00053
; CHANGE_LAYER
; Z_HEIGHT: 5.32
; LAYER_HEIGHT: 0.0800004
; WIPE_START
G1 F7200
G1 X121.143 Y104.523 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 65/105
; update layer progress
M73 L65
M991 S0 P64 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z5.84 I-1.821 J.124 P1  F30000
G1 X123.399 Y137.573 Z5.84
G1 Z5.32
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.53 Y136.995 E.00835
G3 X128.342 Y132.904 I5.421 J1.501 E.09461
G1 X128.506 Y132.895 E.00231
G1 X128.95 Y132.871 E.00629
G3 X123.392 Y137.632 I0 J5.625 E.38617
M204 S250
G1 X123.812 Y137.658 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.387 Y133.32 I5.138 J.839 E.08891
G1 X128.528 Y133.313 E.00186
G1 X128.95 Y133.29 E.00555
G3 X123.802 Y137.717 I0 J5.206 E.33242
; WIPE_START
M204 S4000
G1 X123.93 Y137.106 E-.11853
G1 X124.11 Y136.571 E-.10719
G1 X124.347 Y136.059 E-.10718
G1 X124.475 Y135.847 E-.0471
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.894 Y124.413 Z5.92 F30000
G1 X123.33 Y113.291 Z5.92
G1 Z5.32
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.334 Y113.195 E.00135
G3 X128.342 Y107.904 I5.617 J.3 E.11181
G1 X128.506 Y107.895 E.00231
G1 X128.95 Y107.871 E.00629
G3 X123.334 Y113.805 I0 J5.625 E.36958
G1 X123.33 Y113.351 E.0064
M204 S250
G1 X123.748 Y113.291 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.751 Y113.218 E.00096
G3 X128.387 Y108.32 I5.199 J.278 E.09632
G1 X128.528 Y108.313 E.00186
G1 X128.95 Y108.29 E.00555
G3 X123.752 Y113.782 I0 J5.206 E.3184
G1 X123.748 Y113.351 E.00566
; WIPE_START
M204 S4000
G1 X123.751 Y113.218 E-.02526
G1 X123.809 Y112.657 E-.10716
G1 X123.93 Y112.106 E-.10718
G1 X124.11 Y111.571 E-.10719
G1 X124.183 Y111.413 E-.03321
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z5.92 F30000
G1 Z5.32
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.347 J-14.393 E.3238
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.536 J-5.174 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.505 E.03477
G3 X120.21 Y133.496 I1.865 J-14.684 E.28064
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.814 Y103.971 E.00343
G1 X130.818 Y104.045 E.00097
G2 X135.396 Y108.669 I5.174 J-.543 E.09231
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.945 Y108.837 Z5.92 F30000
G1 Z5.32
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.578808
G1 F12600
M204 S4000
G3 X132.018 Y108.169 I191.886 J-267.088 E.02092
M204 S10000
G1 X131.299 Y108.196 F30000
; FEATURE: Bridge
; LINE_WIDTH: 0.40778
; LAYER_HEIGHT: 0.4
G1 F3000
M204 S4000
G1 X131.564 Y107.549 E.0372
G3 X131.234 Y107.148 I6.342 J-5.56 E.02765
G1 X130.95 Y107.839 E.03975
G1 X130.881 Y107.811 E.00398
G2 X130.51 Y107.707 I-.624 J1.503 E.02056
G1 X130.923 Y106.698 E.05799
G3 X130.637 Y106.19 I2.276 J-1.617 E.03111
G1 X130.058 Y107.602 E.08122
G1 X129.594 Y107.527 E.02501
G1 X130.382 Y105.606 E.11048
G3 X130.169 Y104.919 I3.163 J-1.357 E.03835
G1 X129.11 Y107.501 E.14849
G2 X128.611 Y107.51 I-.205 J2.298 E.0266
G1 X129.843 Y104.507 E.17275
G1 X129.348 Y104.507 E.02633
G1 X128.096 Y107.561 E.17565
G2 X127.561 Y107.66 I.187 J2.512 E.02902
G1 X128.853 Y104.507 E.18134
G1 X128.359 Y104.507 E.02633
G1 X127.001 Y107.819 E.1905
G1 X126.408 Y108.058 E.034
G1 X127.864 Y104.507 E.20423
G1 X127.369 Y104.507 E.02633
G1 X125.769 Y108.409 E.22441
G1 X125.749 Y108.423 E.00133
G2 X125.059 Y108.934 I2.007 J3.427 E.04576
G1 X126.874 Y104.507 E.25461
G1 X126.38 Y104.507 E.02633
G1 X123.697 Y111.049 E.37627
M204 S10000
G1 X120.804 Y106.038 F30000
G1 F3000
M204 S4000
G1 X121.432 Y104.507 E.08808
G1 X121.927 Y104.507 E.02633
G1 X121.007 Y106.751 E.12907
G1 X121.007 Y107.958 E.06421
G1 X122.421 Y104.507 E.19847
G1 X122.916 Y104.507 E.02633
G1 X121.007 Y109.164 E.26787
G1 X121.007 Y110.371 E.06421
G1 X123.411 Y104.507 E.33727
G1 X123.906 Y104.507 E.02633
G1 X121.007 Y111.578 E.40668
G1 X121.007 Y112.785 E.06421
G1 X124.401 Y104.507 E.47608
G1 X124.895 Y104.507 E.02633
G1 X121.007 Y113.991 E.54548
G1 X121.007 Y115.198 E.06421
G1 X125.39 Y104.507 E.61488
G1 X125.885 Y104.507 E.02633
G1 X121.007 Y116.405 E.68428
G1 X121.007 Y117.612 E.06421
G1 X122.996 Y112.758 E.27912
G2 X122.951 Y113.825 I4.881 J.742 E.05693
G1 X122.973 Y114.023 E.01059
G1 X121.007 Y118.819 E.27578
G1 X121.007 Y120.025 E.06421
G1 X123.113 Y114.888 E.29546
G1 X123.161 Y115.108 E.012
G1 X123.322 Y115.584 E.02675
G1 X121.007 Y121.232 E.3248
G1 X121.007 Y122.439 E.06421
G1 X123.576 Y116.171 E.36043
G2 X123.862 Y116.68 I2.482 J-1.062 E.03112
G1 X121.007 Y123.646 E.40058
G1 X121.007 Y124.852 E.06421
G1 X124.173 Y117.129 E.44417
G2 X124.504 Y117.529 I2.007 J-1.32 E.02769
G1 X121.007 Y126.059 E.49054
G1 X121.007 Y127.266 E.06421
G1 X124.851 Y117.889 E.53925
G1 X125.218 Y118.201 E.02562
G1 X121.007 Y128.473 E.59072
G1 X121.007 Y129.679 E.06421
G1 X125.6 Y118.476 E.64428
G2 X125.993 Y118.723 I1.329 J-1.687 E.02476
G1 X121.007 Y130.886 E.69952
G1 X121.007 Y132.093 E.06421
G1 X126.4 Y118.938 E.75653
G2 X126.824 Y119.111 I1.007 J-1.867 E.02441
G1 X121.007 Y133.3 E.81601
G2 X121.035 Y134.379 I17.184 J.092 E.05746
G1 X121.039 Y134.427 E.00255
G1 X127.259 Y119.257 E.87243
G2 X127.705 Y119.375 I.767 J-1.988 E.02461
G1 X121.139 Y135.39 E.92101
G2 X121.283 Y136.246 I6.871 J-.713 E.04623
G1 X128.169 Y119.451 E.96589
G2 X128.647 Y119.492 I.425 J-2.179 E.02559
G1 X121.459 Y137.023 E1.00821
G1 X121.664 Y137.729 E.03914
G1 X129.139 Y119.498 E1.04847
G2 X129.647 Y119.465 I.103 J-2.356 E.02715
G1 X121.778 Y138.66 E1.10387
M204 S10000
G1 X123.297 Y139.781 F30000
G1 F3000
M204 S4000
G1 X123.074 Y140.324 E.03124
G1 X122.841 Y140.416 E.01332
G1 X122.669 Y140.106 E.01887
G1 X123.002 Y139.293 E.04672
G3 X122.951 Y138.211 I4.948 J-.775 E.05778
G1 X122.395 Y139.568 E.07803
G3 X122.214 Y139.17 I3.069 J-1.633 E.02327
G1 X122.137 Y138.991 E.01039
G1 X130.178 Y119.378 E1.12791
G1 X130.732 Y119.231 E.03054
G1 X124.47 Y134.506 E.87845
G1 X124.812 Y134.145 E.02648
G3 X125.274 Y133.751 I2.683 J2.68 E.03234
G1 X131.316 Y119.015 E.84745
G2 X131.937 Y118.707 I-1.108 J-3.01 E.03699
G1 X125.955 Y133.298 E.83913
G3 X126.577 Y132.988 I1.736 J2.704 E.03705
G1 X132.616 Y118.258 E.84712
G2 X133.419 Y117.506 I-3.051 J-4.065 E.05863
G1 X127.161 Y132.771 E.87785
G1 X127.716 Y132.623 E.03058
G1 X134.736 Y115.5 E.98472
G3 X134.992 Y115.539 I-.226 J2.372 E.01378
G1 X134.992 Y116.083 E.02893
G1 X128.246 Y132.536 E.94624
G3 X128.485 Y132.517 I.206 J1.087 E.01277
G1 X128.755 Y132.503 E.01438
G1 X134.992 Y117.289 E.87492
G1 X134.992 Y118.496 E.0642
G1 X129.247 Y132.508 E.80585
G3 X129.726 Y132.548 I.057 J2.22 E.0256
G1 X134.992 Y119.702 E.73874
G1 X134.992 Y120.909 E.0642
G1 X130.189 Y132.624 E.67373
G3 X130.636 Y132.742 I-.319 J2.11 E.02462
G1 X134.992 Y122.115 E.61112
G1 X134.993 Y123.322 E.0642
G1 X131.071 Y132.887 E.55009
G3 X131.495 Y133.059 I-6.845 J17.497 E.02436
G1 X134.993 Y124.528 E.49059
G1 X134.993 Y125.735 E.0642
G1 X131.902 Y133.274 E.43359
G3 X132.296 Y133.52 I-.932 J1.935 E.02476
G1 X134.993 Y126.942 E.37832
G1 X134.993 Y128.148 E.0642
G1 X132.678 Y133.795 E.32474
G1 X133.045 Y134.106 E.02562
G1 X134.993 Y129.355 E.27327
G1 X134.993 Y130.561 E.0642
G1 X133.392 Y134.466 E.22454
G3 X133.723 Y134.865 I-1.673 J1.722 E.02766
G1 X134.993 Y131.768 E.17814
G1 X134.993 Y132.974 E.0642
G1 X134.034 Y135.313 E.1345
G3 X134.321 Y135.821 I-2.19 J1.572 E.03108
G1 X134.993 Y134.181 E.09431
G1 X134.993 Y135.387 E.0642
G1 X134.462 Y136.684 E.07454
M204 S10000
G1 X134.865 Y136.867 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521133
; LAYER_HEIGHT: 0.08
G1 F12600
M204 S4000
G1 X134.9 Y137.187 E.00529
; LINE_WIDTH: 0.479903
G1 X134.935 Y137.507 E.00486
; LINE_WIDTH: 0.439585
G3 X134.954 Y137.847 I-6.277 J.523 E.00469
; LINE_WIDTH: 0.40392
G1 X134.971 Y138.163 E.004
; LINE_WIDTH: 0.39153
G3 X134.954 Y139.153 I-17.737 J.187 E.01208
; LINE_WIDTH: 0.438236
G1 X134.937 Y139.469 E.00435
; LINE_WIDTH: 0.478339
G3 X134.9 Y139.813 I-6.37 J-.507 E.0052
; LINE_WIDTH: 0.521115
G1 X134.865 Y140.133 E.00529
M204 S10000
G1 X134.469 Y140.297 F30000
; FEATURE: Bridge
; LINE_WIDTH: 0.41838
; LAYER_HEIGHT: 0.4
G1 F3000
M204 S4000
G1 X134.993 Y142.054 E.10273
G1 X134.993 Y143.692 E.09175
G1 X134.274 Y141.281 E.14094
G1 X133.949 Y141.829 E.0357
G1 X134.993 Y145.33 E.20465
G1 X134.993 Y146.968 E.09175
M73 P81 R5
G1 X133.6 Y142.297 E.27303
G3 X133.232 Y142.703 I-2.053 J-1.488 E.03075
G1 X134.657 Y147.477 E.27904
G1 X134.165 Y147.466 E.02757
G1 X132.849 Y143.059 E.25759
G3 X132.454 Y143.373 I-1.637 J-1.661 E.02831
G1 X133.663 Y147.422 E.2367
G3 X133.158 Y147.369 I.172 J-4.04 E.02845
G1 X132.048 Y143.648 E.21747
G1 X131.626 Y143.872 E.02676
G1 X132.645 Y147.287 E.19965
G3 X132.127 Y147.189 I.524 J-4.169 E.02956
G1 X131.194 Y144.064 E.18267
G3 X130.754 Y144.226 I-.964 J-1.946 E.02634
G1 X131.603 Y147.072 E.16638
G3 X131.07 Y146.922 I.922 J-4.317 E.03105
G1 X130.302 Y144.351 E.15032
G3 X129.838 Y144.434 I-.613 J-2.092 E.02646
G1 X130.531 Y146.756 E.13574
G1 X129.983 Y146.559 E.0326
G1 X129.365 Y144.486 E.12119
G3 X128.882 Y144.504 I-.328 J-2.212 E.02714
G1 X129.426 Y146.327 E.10655
G3 X128.859 Y146.068 I1.775 J-4.627 E.03489
G1 X128.385 Y144.477 E.09299
G3 X127.874 Y144.403 I.088 J-2.389 E.02898
G1 X128.283 Y145.774 E.08018
G3 X127.69 Y145.426 I2.483 J-4.9 E.03855
G1 X127.349 Y144.281 E.06689
G3 X127.023 Y144.19 I.387 J-2.002 E.01896
G1 X126.807 Y144.104 E.01304
G1 X127.083 Y145.03 E.05413
G3 X126.459 Y144.575 I4.23 J-6.465 E.04329
G1 X126.163 Y143.583 E.05798
M204 S10000
G1 X125.629 Y143.686 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.581724
; LAYER_HEIGHT: 0.08
G1 F12600
M204 S4000
G3 X125.237 Y143.361 I5.838 J-7.441 E.00937
; LINE_WIDTH: 0.540611
G1 X124.865 Y143.018 E.00864
; LINE_WIDTH: 0.491035
G1 X124.774 Y142.928 E.00197
G3 X123.752 Y141.672 I5.778 J-5.739 E.02505
; LINE_WIDTH: 0.532473
G3 X123.546 Y141.349 I5.841 J-3.949 E.00644
; LINE_WIDTH: 0.558513
G1 X123.39 Y141.072 E.0056
; LINE_WIDTH: 0.586473
G1 X123.234 Y140.796 E.00589
; WIPE_START
G1 X123.39 Y141.072 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X128.022 Y130.603 Z5.92 F30000
G1 X134.865 Y115.133 Z5.92
G1 Z5.32
G1 E.4 F1800
; LINE_WIDTH: 0.521117
G1 F12600
M204 S4000
G1 X134.9 Y114.813 E.00529
; LINE_WIDTH: 0.478339
G2 X134.937 Y114.469 I-6.335 J-.851 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y114.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y113.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y112.847 E.00399
; LINE_WIDTH: 0.439585
G2 X134.935 Y112.507 I-6.296 J.183 E.00469
; LINE_WIDTH: 0.479903
G1 X134.9 Y112.187 E.00486
; LINE_WIDTH: 0.521133
G1 X134.865 Y111.867 E.00529
M204 S10000
G1 X134.639 Y111.471 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G1 X134.954 Y111.437 E.00417
G1 X134.954 Y109.448 E.02611
G3 X133.392 Y108.936 I1.341 J-6.729 E.02164
G1 X133.195 Y109.201 E.00433
G3 X134.619 Y111.414 I-4.363 J4.371 E.03482
M204 S10000
G1 X134.47 Y109.805 F30000
; LINE_WIDTH: 0.664828
G1 F9000
M204 S4000
G2 X134.48 Y109.927 I-.038 J.065 E.00693
; CHANGE_LAYER
; Z_HEIGHT: 5.4
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X134.47 Y109.945 E-.02309
G1 X134.389 Y109.945 E-.08923
G1 X134.348 Y109.875 E-.08923
G1 X134.389 Y109.805 E-.08923
G1 X134.47 Y109.805 E-.08922
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 66/105
; update layer progress
M73 L66
M991 S0 P65 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z5.92 I-1.696 J-.676 P1  F30000
G1 X123.399 Y137.574 Z5.92
G1 Z5.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.527 Y136.994 E.00837
G3 X128.342 Y132.904 I5.423 J1.505 E.09462
G1 X128.491 Y132.896 E.00211
G1 X128.95 Y132.871 E.00649
G3 X123.39 Y137.633 I0 J5.628 E.38642
M204 S250
G1 X123.809 Y137.657 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.387 Y133.32 I5.142 J.843 E.08893
G1 X128.514 Y133.313 E.00167
G1 X128.95 Y133.29 E.00574
G3 X123.799 Y137.716 I0 J5.21 E.33271
; WIPE_START
M204 S4000
G1 X123.93 Y137.106 E-.11855
G1 X124.11 Y136.571 E-.10719
G1 X124.412 Y135.951 E-.13118
G1 X124.475 Y135.847 E-.02307
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.895 Y124.413 Z6 F30000
G1 X123.33 Y113.29 Z6
G1 Z5.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.334 Y113.195 E.00134
G3 X128.342 Y107.904 I5.617 J.3 E.11181
G1 X128.491 Y107.896 E.00211
G1 X128.95 Y107.871 E.00649
G3 X123.334 Y113.805 I0 J5.625 E.36958
G1 X123.33 Y113.35 E.00641
M204 S250
G1 X123.748 Y113.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.751 Y113.218 E.00095
G3 X128.387 Y108.32 I5.199 J.278 E.09632
G1 X128.514 Y108.313 E.00167
G1 X128.95 Y108.29 E.00574
G3 X123.752 Y113.782 I0 J5.206 E.31839
G1 X123.748 Y113.35 E.00567
; WIPE_START
M204 S4000
G1 X123.751 Y113.218 E-.02508
G1 X123.809 Y112.657 E-.10716
G1 X123.93 Y112.106 E-.10718
G1 X124.11 Y111.571 E-.10719
G1 X124.184 Y111.412 E-.03339
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z6 F30000
G1 Z5.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.347 J-14.393 E.3238
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.084 I5.528 J-1.198 E.09828
M204 S250
G1 X135.456 Y108.675 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.55 J-5.189 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.505 E.03477
G3 X120.21 Y133.496 I1.864 J-14.683 E.28064
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.815 Y103.978 E.00352
G1 X130.818 Y104.045 E.00088
G2 X135.397 Y108.668 I5.188 J-.558 E.09225
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30502
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.945 Y108.837 Z6 F30000
G1 Z5.4
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.578819
G1 F12600
M204 S4000
G3 X132.018 Y108.169 I190.829 J-265.637 E.02092
M204 S10000
G1 X131.39 Y108.235 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.420988
G1 F9000
M204 S4000
G1 X131.837 Y107.789 E.00832
G1 X131.552 Y107.503 E.00532
G1 X131.122 Y107.933 E.008
G2 X130.699 Y107.784 I-.894 J1.866 E.00591
G1 X131.296 Y107.187 E.01111
G3 X131.055 Y106.858 I1.446 J-1.312 E.00539
G1 X130.252 Y107.66 E.01494
G1 X129.763 Y107.578 E.00653
G1 X130.83 Y106.511 E.01986
G3 X130.635 Y106.135 I1.697 J-1.115 E.00559
G1 X129.239 Y107.531 E.026
G2 X128.668 Y107.531 I-.287 J2.623 E.00753
G1 X130.459 Y105.74 E.03333
G3 X130.302 Y105.326 I1.897 J-.953 E.00584
G1 X128.033 Y107.595 E.04224
G2 X127.3 Y107.756 I.376 J3.45 E.00989
G1 X130.182 Y104.875 E.05363
G3 X130.105 Y104.483 I1.831 J-.561 E.00527
G1 X130.003 Y104.483 E.00134
G1 X126.394 Y108.092 E.06718
G2 X123.663 Y110.697 I2.544 J5.401 E.05054
G1 X123.555 Y110.931 E.0034
G1 X120.983 Y113.503 E.04787
G1 X120.983 Y114.074 E.00752
G1 X123.197 Y111.86 E.04122
G1 X123.039 Y112.589 E.00983
G1 X120.983 Y114.645 E.03827
G1 X120.983 Y115.216 E.00752
G1 X122.975 Y113.224 E.03708
G1 X122.975 Y113.795 E.00752
G1 X120.983 Y115.787 E.03708
G1 X120.983 Y116.358 E.00752
G1 X123.028 Y114.313 E.03807
G2 X123.117 Y114.796 I2.262 J-.168 E.00647
G1 X120.983 Y116.93 E.03972
G1 X120.983 Y117.501 E.00752
G1 X123.234 Y115.249 E.04191
G1 X123.378 Y115.677 E.00593
G1 X120.983 Y118.072 E.04459
G1 X120.983 Y118.643 E.00752
G1 X123.555 Y116.07 E.04789
G2 X123.75 Y116.447 I1.829 J-.705 E.00559
G1 X120.983 Y119.214 E.0515
G1 X120.983 Y119.785 E.00752
G1 X123.964 Y116.804 E.0555
G2 X124.206 Y117.133 I1.635 J-.947 E.00539
G1 X120.983 Y120.356 E.06
G1 X120.983 Y120.927 E.00752
G1 X124.461 Y117.449 E.06474
G1 X124.738 Y117.743 E.00532
G1 X120.983 Y121.498 E.06991
G1 X120.983 Y122.069 E.00752
G1 X125.036 Y118.016 E.07546
G2 X125.347 Y118.276 I1.354 J-1.298 E.00535
G1 X120.983 Y122.64 E.08124
G1 X120.983 Y123.212 E.00752
G1 X125.687 Y118.507 E.08757
G2 X126.043 Y118.722 I1.166 J-1.528 E.00549
G1 X120.983 Y123.783 E.0942
G1 X120.983 Y124.354 E.00752
G1 X126.417 Y118.92 E.10115
G2 X126.823 Y119.085 I.963 J-1.791 E.00578
G1 X120.983 Y124.925 E.10871
G1 X120.983 Y125.496 E.00752
G1 X127.249 Y119.229 E.11665
G2 X127.7 Y119.35 I2.08 J-6.845 E.00614
G1 X120.983 Y126.067 E.12503
G1 X120.983 Y126.638 E.00752
G1 X128.19 Y119.431 E.13416
G2 X128.72 Y119.472 I.454 J-2.418 E.00701
G1 X120.983 Y127.209 E.14403
G1 X120.983 Y127.78 E.00752
G1 X129.298 Y119.465 E.15478
G2 X129.941 Y119.393 I-.012 J-2.997 E.00854
G1 X120.983 Y128.351 E.16676
G1 X120.983 Y128.922 E.00752
M73 P81 R4
G1 X130.685 Y119.22 E.18061
G1 X130.861 Y119.171 E.0024
G1 X131.463 Y118.931 E.00853
G1 X131.638 Y118.839 E.0026
G1 X120.983 Y129.494 E.19834
G1 X120.983 Y130.065 E.00752
G1 X135.017 Y116.03 E.26124
M73 P82 R4
G1 X135.017 Y116.601 E.00752
G1 X120.983 Y130.636 E.26124
G1 X120.983 Y131.207 E.00752
G1 X135.017 Y117.172 E.26124
G1 X135.017 Y117.744 E.00752
G1 X120.983 Y131.778 E.26124
G1 X120.983 Y132.349 E.00752
G1 X135.017 Y118.315 E.26124
G1 X135.017 Y118.886 E.00752
G1 X120.983 Y132.92 E.26124
G2 X120.983 Y133.491 I9.243 J.282 E.00752
G1 X135.017 Y119.457 E.26124
G1 X135.017 Y120.028 E.00752
G1 X121 Y134.045 E.26091
G2 X121.03 Y134.586 I4.317 J.032 E.00714
G1 X135.017 Y120.599 E.26036
G1 X135.017 Y121.17 E.00752
G1 X121.08 Y135.107 E.25944
G2 X121.15 Y135.609 I4.018 J-.305 E.00667
G1 X135.017 Y121.741 E.25814
G1 X135.017 Y122.312 E.00752
G1 X121.228 Y136.102 E.25668
G2 X121.331 Y136.57 I3.775 J-.585 E.00631
G1 X135.017 Y122.883 E.25477
G1 X135.017 Y123.454 E.00752
G1 X121.291 Y137.18 E.2555
M204 S10000
G1 X122.823 Y140.788 F30000
G1 F9000
M204 S4000
G1 X123.266 Y140.345 E.00825
G3 X123.14 Y139.9 I1.981 J-.803 E.0061
G1 X122.743 Y140.297 E.00738
G3 X122.548 Y139.921 I2.889 J-1.738 E.00558
G1 X123.041 Y139.429 E.00917
G1 X122.985 Y138.914 E.00682
G1 X122.355 Y139.543 E.01171
G3 X122.179 Y139.148 I3.045 J-1.599 E.00569
G1 X122.975 Y138.352 E.01481
G3 X123.023 Y137.733 I2.87 J-.088 E.00819
G1 X122.006 Y138.749 E.01892
G3 X121.85 Y138.334 I3.222 J-1.447 E.00584
G1 X123.155 Y137.029 E.02429
G1 X123.184 Y136.899 E.00176
G1 X123.445 Y136.169 E.0102
G1 X121.699 Y137.914 E.03249
G3 X121.566 Y137.476 I3.415 J-1.277 E.00603
G1 X135.017 Y124.026 E.25038
G1 X135.017 Y124.597 E.00752
G1 X126.616 Y132.998 E.15638
G3 X127.477 Y132.707 I1.765 J3.815 E.01199
G1 X135.017 Y125.168 E.14035
G1 X135.017 Y125.739 E.00752
G1 X128.186 Y132.57 E.12716
G3 X128.472 Y132.542 I.273 J1.301 E.00379
G1 X128.803 Y132.524 E.00437
G1 X135.017 Y126.31 E.11567
G1 X135.017 Y126.881 E.00752
G1 X129.36 Y132.538 E.1053
G3 X129.873 Y132.596 I-.011 J2.388 E.00681
G1 X135.017 Y127.452 E.09575
G1 X135.017 Y128.023 E.00752
G1 X130.353 Y132.688 E.08683
G1 X130.8 Y132.812 E.00611
G1 X135.017 Y128.594 E.07851
G1 X135.017 Y129.165 E.00752
G1 X131.213 Y132.969 E.07081
G3 X131.608 Y133.146 I-.613 J1.903 E.0057
G1 X135.017 Y129.736 E.06346
G1 X135.017 Y130.307 E.00752
G1 X131.981 Y133.343 E.05651
G3 X132.326 Y133.569 I-.867 J1.701 E.00544
G1 X135.017 Y130.879 E.05009
G1 X135.017 Y131.45 E.00752
G1 X132.658 Y133.809 E.04392
G1 X132.967 Y134.071 E.00533
G1 X135.017 Y132.021 E.03817
G1 X135.017 Y132.592 E.00752
G1 X133.254 Y134.355 E.03281
G3 X133.53 Y134.65 I-1.226 J1.419 E.00533
G1 X135.017 Y133.163 E.02768
G1 X135.017 Y133.734 E.00752
G1 X133.777 Y134.975 E.02309
G3 X134.008 Y135.315 I-1.447 J1.232 E.00542
G1 X135.017 Y134.305 E.01879
G1 X135.017 Y134.876 E.00752
G1 X134.222 Y135.671 E.0148
G3 X134.405 Y136.059 I-1.692 J1.035 E.00566
G1 X135.017 Y135.447 E.01139
G1 X135.017 Y136.018 E.00752
G1 X134.427 Y136.608 E.01098
M204 S10000
G1 X134.865 Y136.867 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521117
G1 F12600
M204 S4000
G1 X134.9 Y137.187 E.00529
; LINE_WIDTH: 0.479895
G1 X134.935 Y137.507 E.00486
; LINE_WIDTH: 0.439585
G3 X134.954 Y137.847 I-6.269 J.523 E.00469
; LINE_WIDTH: 0.40392
G1 X134.971 Y138.163 E.00399
; LINE_WIDTH: 0.39153
G3 X134.954 Y139.153 I-17.738 J.187 E.01208
; LINE_WIDTH: 0.438236
G1 X134.937 Y139.469 E.00435
; LINE_WIDTH: 0.478343
G3 X134.9 Y139.813 I-6.353 J-.505 E.0052
; LINE_WIDTH: 0.521131
G1 X134.865 Y140.133 E.00529
M204 S10000
G1 X133.285 Y144.873 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.535928
G1 F9000
M204 S4000
G3 X132.281 Y145.458 I-3.828 J-5.418 E.01967
G2 X133.285 Y145.659 I2.068 J-7.716 E.01733
G1 X133.285 Y144.933 E.01227
M204 S10000
G1 X133.746 Y143.935 F30000
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G3 X130.77 Y145.516 I-4.881 J-5.597 E.04464
G2 X133.746 Y146.177 I4.237 J-12.05 E.04013
G1 X133.746 Y143.995 E.02865
M204 S10000
G1 X134.149 Y142.963 F30000
G1 F9000
M204 S4000
G3 X129.283 Y145.336 I-5.178 J-4.441 E.07309
G2 X134.149 Y146.619 I5.713 J-11.794 E.06648
G1 X134.149 Y143.023 E.04723
M204 S10000
G1 X134.552 Y141.684 F30000
G1 F9000
M204 S4000
G3 X127.531 Y144.795 I-5.627 J-3.223 E.1079
G2 X134.552 Y147.033 I7.396 J-11.072 E.09803
G1 X134.552 Y141.744 E.06944
M204 S10000
G1 X134.639 Y140.529 F30000
; LINE_WIDTH: 0.419498
G1 F9000
M204 S4000
G1 X134.298 Y141.323 E.01133
G3 X126.069 Y143.8 I-5.335 J-2.816 E.12543
G1 X125.865 Y144.047 E.0042
G2 X134.954 Y147.445 I9.142 J-10.599 E.12995
G1 X134.954 Y140.563 E.09024
G1 X134.698 Y140.536 E.00338
; WIPE_START
G1 X134.954 Y140.563 E-.04896
G1 X134.954 Y142.306 E-.33104
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.629 Y143.686 Z6 F30000
G1 Z5.4
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.581722
G1 F12600
M204 S4000
G3 X125.237 Y143.361 I5.849 J-7.454 E.00937
; LINE_WIDTH: 0.540597
G1 X124.865 Y143.018 E.00864
; LINE_WIDTH: 0.491044
G1 X124.774 Y142.928 E.00197
G3 X123.752 Y141.672 I5.78 J-5.741 E.02505
; LINE_WIDTH: 0.532474
G3 X123.546 Y141.349 I5.884 J-3.976 E.00644
; LINE_WIDTH: 0.558518
G1 X123.39 Y141.072 E.0056
; LINE_WIDTH: 0.586486
G1 X123.234 Y140.796 E.00589
; WIPE_START
G1 X123.39 Y141.072 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X127.884 Y130.543 Z6 F30000
G1 X133.804 Y116.673 Z6
G1 Z5.4
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.420988
G1 F9000
M204 S4000
G1 X135.138 Y115.338 E.02485
M204 S10000
G1 X134.865 Y115.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521119
G1 F12600
M204 S4000
G1 X134.9 Y114.813 E.00529
; LINE_WIDTH: 0.478339
G2 X134.937 Y114.469 I-6.318 J-.849 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y114.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y113.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y112.847 E.00399
; LINE_WIDTH: 0.439584
G2 X134.935 Y112.507 I-6.28 J.182 E.00469
; LINE_WIDTH: 0.479892
G1 X134.9 Y112.187 E.00486
; LINE_WIDTH: 0.521116
G1 X134.865 Y111.867 E.00529
M204 S10000
G1 X134.639 Y111.471 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G1 X134.954 Y111.437 E.00417
G1 X134.954 Y109.448 E.0261
G3 X133.392 Y108.936 I1.342 J-6.731 E.02164
G1 X133.195 Y109.201 E.00433
G3 X134.619 Y111.414 I-4.362 J4.371 E.03482
M204 S10000
G1 X134.47 Y109.805 F30000
; LINE_WIDTH: 0.664828
G1 F9000
M204 S4000
G2 X134.48 Y109.927 I-.038 J.065 E.00693
; WIPE_START
G1 X134.47 Y109.945 E-.02309
G1 X134.389 Y109.945 E-.08923
G1 X134.348 Y109.875 E-.08923
G1 X134.389 Y109.805 E-.08923
G1 X134.47 Y109.805 E-.08922
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.945 Y105.298 Z6 F30000
G1 X121.618 Y104.302 Z6
G1 Z5.4
G1 E.4 F1800
; LINE_WIDTH: 0.420988
G1 F9000
M204 S4000
G1 X120.983 Y104.937 E.01182
G1 X120.983 Y105.508 E.00752
G1 X122.008 Y104.483 E.01908
G1 X122.579 Y104.483 E.00752
G1 X120.983 Y106.079 E.02971
G1 X120.983 Y106.65 E.00752
G1 X123.15 Y104.483 E.04034
G1 X123.721 Y104.483 E.00752
G1 X120.983 Y107.221 E.05097
G1 X120.983 Y107.792 E.00752
G1 X124.292 Y104.483 E.0616
G1 X124.863 Y104.483 E.00752
G1 X120.983 Y108.363 E.07223
G1 X120.983 Y108.934 E.00752
G1 X125.434 Y104.483 E.08286
G1 X126.005 Y104.483 E.00752
G1 X120.983 Y109.505 E.09349
G1 X120.983 Y110.077 E.00752
G1 X126.577 Y104.483 E.10412
G1 X127.148 Y104.483 E.00752
G1 X120.983 Y110.648 E.11475
G1 X120.983 Y111.219 E.00752
G1 X127.719 Y104.483 E.12539
G1 X128.29 Y104.483 E.00752
G1 X120.983 Y111.79 E.13602
G1 X120.983 Y112.361 E.00752
G1 X128.861 Y104.483 E.14665
G1 X129.432 Y104.483 E.00752
G1 X120.802 Y113.113 E.16065
; CHANGE_LAYER
; Z_HEIGHT: 5.48
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X122.216 Y111.699 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 67/105
; update layer progress
M73 L67
M991 S0 P66 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z6 I-1.824 J.083 P1  F30000
G1 X123.399 Y137.575 Z6
G1 Z5.48
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.53 Y136.995 E.00839
G3 X128.342 Y132.904 I5.421 J1.501 E.09461
G1 X128.477 Y132.897 E.00191
G1 X128.95 Y132.871 E.00669
G3 X123.392 Y137.635 I0 J5.625 E.38614
M204 S250
G1 X123.812 Y137.658 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.387 Y133.32 I5.138 J.839 E.08891
G1 X128.499 Y133.314 E.00148
G1 X128.95 Y133.29 E.00593
G3 X123.802 Y137.717 I0 J5.206 E.33242
; WIPE_START
M204 S4000
G1 X123.93 Y137.106 E-.11853
G1 X124.11 Y136.571 E-.10719
G1 X124.347 Y136.059 E-.10718
G1 X124.475 Y135.847 E-.0471
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.894 Y124.413 Z6.08 F30000
G1 X123.33 Y113.289 Z6.08
G1 Z5.48
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.334 Y113.195 E.00132
G3 X128.342 Y107.904 I5.617 J.3 E.11181
G1 X128.477 Y107.897 E.00191
G1 X128.95 Y107.871 E.00669
G3 X123.334 Y113.805 I0 J5.625 E.36958
G1 X123.33 Y113.349 E.00643
M204 S250
G1 X123.748 Y113.289 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.751 Y113.218 E.00093
G3 X128.387 Y108.32 I5.199 J.278 E.09632
G1 X128.499 Y108.314 E.00148
G1 X128.95 Y108.29 E.00593
G3 X123.752 Y113.782 I0 J5.206 E.31839
G1 X123.748 Y113.349 E.00568
; WIPE_START
M204 S4000
G1 X123.751 Y113.218 E-.02489
G1 X123.809 Y112.657 E-.10716
G1 X123.93 Y112.106 E-.10718
G1 X124.11 Y111.571 E-.10719
G1 X124.184 Y111.411 E-.03357
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z6.08 F30000
G1 Z5.48
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.347 J-14.393 E.3238
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.536 J-5.174 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.505 E.03477
G3 X120.21 Y133.496 I1.863 J-14.682 E.28065
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.815 Y103.985 E.00361
G1 X130.818 Y104.045 E.00079
G2 X135.396 Y108.669 I5.174 J-.543 E.09231
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.945 Y108.837 Z6.08 F30000
G1 Z5.48
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.578805
G1 F12600
M204 S4000
G3 X132.018 Y108.169 I199.583 J-277.743 E.02092
M204 S10000
G1 X130.512 Y105.374 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.421298
G1 F9000
M204 S4000
G1 X129.621 Y104.483 E.0166
G1 X129.05 Y104.483 E.00753
G1 X130.567 Y106 E.02826
G2 X131.849 Y107.801 I5.167 J-2.323 E.02932
G1 X131.827 Y107.831 E.0005
G1 X128.478 Y104.483 E.06238
G1 X127.907 Y104.483 E.00753
G1 X131.526 Y108.102 E.06742
G1 X130.861 Y107.829 E.00947
G1 X130.612 Y107.76 E.00341
G1 X127.335 Y104.483 E.06105
G1 X126.764 Y104.483 E.00753
G1 X129.877 Y107.597 E.05801
G2 X129.241 Y107.531 I-.619 J2.896 E.00845
G1 X126.192 Y104.483 E.05679
G1 X125.621 Y104.483 E.00753
G1 X128.669 Y107.531 E.05678
G2 X128.151 Y107.585 I.045 J2.936 E.00686
G1 X125.049 Y104.483 E.05779
G1 X124.478 Y104.483 E.00753
G1 X127.653 Y107.659 E.05916
G1 X127.206 Y107.783 E.00612
G1 X123.906 Y104.483 E.06147
G1 X123.334 Y104.483 E.00753
G1 X126.783 Y107.931 E.06424
G2 X126.38 Y108.1 I.571 J1.934 E.00577
G1 X122.763 Y104.483 E.06737
G1 X122.191 Y104.483 E.00753
G1 X126.006 Y108.298 E.07106
G2 X125.653 Y108.516 I.829 J1.733 E.00548
G1 X121.62 Y104.483 E.07513
G1 X121.048 Y104.483 E.00753
G1 X125.314 Y108.749 E.07946
G1 X125.005 Y109.011 E.00534
G1 X120.983 Y104.989 E.07493
G1 X120.983 Y105.56 E.00753
G1 X124.71 Y109.287 E.06943
G1 X124.432 Y109.581 E.00533
G1 X120.983 Y106.132 E.06425
G1 X120.983 Y106.703 E.00753
G1 X124.18 Y109.901 E.05956
G2 X123.942 Y110.234 I1.414 J1.265 E.00541
G1 X120.983 Y107.275 E.05512
G1 X120.983 Y107.846 E.00753
G1 X123.727 Y110.591 E.05112
G2 X123.536 Y110.971 I1.655 J1.068 E.00562
G1 X120.983 Y108.418 E.04757
G1 X120.983 Y108.99 E.00753
G1 X123.363 Y111.369 E.04433
G1 X123.219 Y111.797 E.00594
G1 X120.983 Y109.561 E.04165
G1 X120.983 Y110.133 E.00753
G1 X123.106 Y112.255 E.03955
G2 X123.022 Y112.743 I2.201 J.629 E.00653
G1 X120.983 Y110.704 E.03798
G1 X120.983 Y111.276 E.00753
G1 X122.975 Y113.268 E.03711
G1 X122.977 Y113.841 E.00755
G1 X120.983 Y111.847 E.03714
G1 X120.983 Y112.419 E.00753
G1 X123.048 Y114.484 E.03848
G1 X123.184 Y115.101 E.00832
G1 X123.23 Y115.238 E.0019
G1 X120.983 Y112.99 E.04186
G1 X120.983 Y113.562 E.00753
G1 X123.611 Y116.189 E.04895
G1 X123.663 Y116.303 E.00165
G2 X126.256 Y118.835 I5.244 J-2.777 E.04851
G1 X135.017 Y127.596 E.16321
G1 X135.017 Y127.025 E.00753
G1 X127.211 Y119.219 E.14541
G2 X127.957 Y119.392 I1.171 J-3.341 E.0101
G1 X135.017 Y126.453 E.13153
G1 X135.017 Y125.881 E.00753
G1 X128.601 Y119.465 E.11952
G2 X129.179 Y119.472 I.319 J-2.653 E.00763
G1 X135.017 Y125.31 E.10876
G1 X135.017 Y124.738 E.00753
G1 X129.71 Y119.431 E.09887
G1 X130.201 Y119.35 E.00655
M73 P83 R4
G1 X135.017 Y124.167 E.08973
G1 X135.017 Y123.595 E.00753
G1 X130.651 Y119.229 E.08133
G2 X131.078 Y119.085 I-.452 J-2.034 E.00595
G1 X135.017 Y123.024 E.07338
G1 X135.017 Y122.452 E.00753
G1 X131.485 Y118.92 E.06581
G1 X131.858 Y118.722 E.00557
G1 X135.017 Y121.881 E.05885
G1 X135.017 Y121.309 E.00753
G1 X132.214 Y118.506 E.05221
G1 X132.555 Y118.276 E.00542
G1 X135.017 Y120.738 E.04587
G1 X135.017 Y120.166 E.00753
G1 X132.866 Y118.015 E.04008
G2 X133.164 Y117.741 I-1.108 J-1.507 E.00534
G1 X135.017 Y119.595 E.03453
G1 X135.017 Y119.023 E.00753
G1 X133.442 Y117.448 E.02935
G2 X133.696 Y117.131 I-1.331 J-1.33 E.00537
G1 X135.017 Y118.452 E.0246
G1 X135.017 Y117.88 E.00753
G1 X133.938 Y116.801 E.0201
G1 X134.153 Y116.444 E.00549
G1 X135.017 Y117.309 E.0161
G1 X135.017 Y116.737 E.00753
G1 X134.347 Y116.067 E.01249
G2 X134.524 Y115.672 I-1.721 J-1.01 E.00571
G1 X135.017 Y116.166 E.00919
G1 X135.017 Y115.594 E.00753
G1 X134.715 Y115.292 E.00563
M204 S10000
G1 X134.865 Y115.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521117
G1 F12600
M204 S4000
G1 X134.9 Y114.813 E.00529
; LINE_WIDTH: 0.478339
G2 X134.937 Y114.469 I-6.335 J-.851 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y114.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y113.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y112.847 E.00399
; LINE_WIDTH: 0.439585
G2 X134.935 Y112.507 I-6.288 J.182 E.00469
; LINE_WIDTH: 0.479895
G1 X134.9 Y112.187 E.00486
; LINE_WIDTH: 0.521117
G1 X134.865 Y111.867 E.00529
M204 S10000
G1 X134.639 Y111.471 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G1 X134.954 Y111.437 E.00417
G1 X134.954 Y109.448 E.02611
G3 X133.392 Y108.936 I1.342 J-6.731 E.02164
G1 X133.195 Y109.201 E.00433
G3 X134.619 Y111.414 I-4.363 J4.371 E.03482
M204 S10000
G1 X134.47 Y109.805 F30000
; LINE_WIDTH: 0.664828
G1 F9000
M204 S4000
G2 X134.48 Y109.927 I-.038 J.065 E.00693
M204 S10000
G1 X135.198 Y128.349 F30000
; LINE_WIDTH: 0.421298
G1 F9000
M204 S4000
G1 X120.983 Y114.133 E.26482
G1 X120.983 Y114.705 E.00753
G1 X135.017 Y128.739 E.26144
G1 X135.017 Y129.311 E.00753
G1 X120.983 Y115.276 E.26144
G1 X120.983 Y115.848 E.00753
G1 X135.017 Y129.882 E.26144
G1 X135.017 Y130.454 E.00753
G1 X120.983 Y116.419 E.26144
G1 X120.983 Y116.991 E.00753
G1 X135.017 Y131.025 E.26144
G1 X135.017 Y131.597 E.00753
G1 X120.983 Y117.562 E.26144
G1 X120.983 Y118.134 E.00753
G1 X135.017 Y132.168 E.26144
G1 X135.017 Y132.74 E.00753
G1 X120.983 Y118.705 E.26144
G1 X120.983 Y119.277 E.00753
G1 X135.017 Y133.311 E.26144
G1 X135.017 Y133.883 E.00753
G1 X120.983 Y119.849 E.26144
G1 X120.983 Y120.42 E.00753
G1 X135.017 Y134.454 E.26144
G1 X135.017 Y135.026 E.00753
G1 X120.983 Y120.992 E.26144
G1 X120.983 Y121.563 E.00753
G1 X135.017 Y135.597 E.26144
G1 X135.017 Y136.169 E.00753
G1 X120.983 Y122.135 E.26144
G1 X120.983 Y122.706 E.00753
G1 X131.268 Y132.991 E.19159
G2 X130.408 Y132.703 I-1.752 J3.806 E.01196
G1 X120.983 Y123.278 E.17559
G1 X120.983 Y123.849 E.00753
G1 X129.701 Y132.568 E.16242
G2 X129.085 Y132.523 I-.514 J2.813 E.00816
G1 X120.983 Y124.421 E.15094
G1 X120.983 Y124.992 E.00753
G1 X128.529 Y132.539 E.14058
G2 X128.023 Y132.604 I.112 J2.88 E.00674
G1 X120.983 Y125.564 E.13114
G1 X120.983 Y126.135 E.00753
G1 X127.538 Y132.691 E.12212
G1 X127.091 Y132.815 E.00612
G1 X120.983 Y126.707 E.11378
G1 X120.983 Y127.278 E.00753
G1 X126.678 Y132.973 E.10609
G2 X126.283 Y133.151 I.618 J1.9 E.0057
G1 X120.983 Y127.85 E.09874
G1 X120.983 Y128.421 E.00753
G1 X125.91 Y133.349 E.09179
G2 X125.565 Y133.576 I.873 J1.7 E.00545
G1 X120.983 Y128.993 E.08537
G1 X120.983 Y129.564 E.00753
G1 X125.234 Y133.816 E.0792
G1 X124.925 Y134.079 E.00534
G1 X120.983 Y130.136 E.07345
G1 X120.983 Y130.708 E.00753
G1 X124.638 Y134.363 E.0681
G2 X124.364 Y134.66 I1.227 J1.412 E.00534
G1 X120.983 Y131.279 E.06298
G1 X120.983 Y131.851 E.00753
G1 X124.117 Y134.984 E.05838
G2 X123.886 Y135.326 I1.455 J1.23 E.00543
G1 X120.983 Y132.422 E.05409
G1 X120.983 Y132.994 E.00753
G1 X123.672 Y135.683 E.05009
G2 X123.49 Y136.072 I1.696 J1.031 E.00567
G1 X120.985 Y133.568 E.04665
G1 X121.004 Y134.158 E.00778
G1 X123.326 Y136.479 E.04325
G2 X123.182 Y136.908 I1.897 J.873 E.00596
G1 X121.048 Y134.774 E.03975
G2 X121.119 Y135.416 I5.144 J-.243 E.00852
G1 X123.079 Y137.376 E.03651
G2 X123.007 Y137.876 I2.264 J.58 E.00666
G1 X121.227 Y136.095 E.03317
G2 X121.389 Y136.829 I5.91 J-.92 E.0099
G1 X122.975 Y138.415 E.02955
G2 X122.995 Y139.006 I2.727 J.205 E.00781
G1 X121.608 Y137.619 E.02584
G2 X121.906 Y138.489 I7.064 J-1.937 E.01212
G1 X123.09 Y139.673 E.02205
G2 X123.273 Y140.366 I3.277 J-.497 E.00946
G1 X123.234 Y140.388 E.0006
G1 X121.972 Y139.127 E.0235
M204 S10000
G1 X123.234 Y140.796 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.586473
G1 F12600
M204 S4000
G1 X123.39 Y141.072 E.00589
; LINE_WIDTH: 0.558514
G1 X123.546 Y141.349 E.0056
; LINE_WIDTH: 0.532473
G2 X123.752 Y141.672 I6.043 J-3.623 E.00644
; LINE_WIDTH: 0.491036
G2 X124.774 Y142.928 I6.799 J-4.483 E.02505
G1 X124.865 Y143.018 E.00197
; LINE_WIDTH: 0.540598
G1 X125.237 Y143.361 E.00864
; LINE_WIDTH: 0.58173
G2 X125.629 Y143.686 I6.213 J-7.096 E.00937
M204 S10000
G1 X133.285 Y144.873 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.535918
G1 F9000
M204 S4000
G3 X132.281 Y145.458 I-3.829 J-5.419 E.01967
G2 X133.285 Y145.659 I2.067 J-7.716 E.01732
G1 X133.285 Y144.933 E.01227
M204 S10000
G1 X133.746 Y143.935 F30000
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G3 X130.77 Y145.516 I-4.881 J-5.597 E.04464
G2 X133.746 Y146.177 I4.237 J-12.049 E.04013
G1 X133.746 Y143.995 E.02865
M204 S10000
G1 X134.149 Y142.963 F30000
G1 F9000
M204 S4000
G3 X129.283 Y145.336 I-5.179 J-4.442 E.07309
G2 X134.149 Y146.619 I5.713 J-11.794 E.06648
G1 X134.149 Y143.023 E.04723
M204 S10000
G1 X134.552 Y141.684 F30000
G1 F9000
M204 S4000
G3 X127.531 Y144.795 I-5.627 J-3.223 E.1079
G2 X134.552 Y147.033 I7.396 J-11.071 E.09803
G1 X134.552 Y141.744 E.06944
M204 S10000
G1 X134.639 Y140.529 F30000
; LINE_WIDTH: 0.419497
G1 F9000
M204 S4000
G1 X134.298 Y141.323 E.01133
G3 X126.069 Y143.8 I-5.335 J-2.816 E.12543
G1 X125.865 Y144.047 E.0042
G2 X134.954 Y147.445 I9.142 J-10.6 E.12995
G1 X134.954 Y140.563 E.09024
G1 X134.698 Y140.536 E.00338
M204 S10000
G1 X134.865 Y140.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521115
G1 F12600
M204 S4000
G1 X134.9 Y139.813 E.00529
; LINE_WIDTH: 0.478339
G2 X134.937 Y139.469 I-6.334 J-.851 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y139.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y138.163 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y137.847 E.00399
; LINE_WIDTH: 0.439585
G2 X134.935 Y137.507 I-6.288 J.182 E.00469
; LINE_WIDTH: 0.479895
G1 X134.9 Y137.187 E.00486
; LINE_WIDTH: 0.521117
G1 X134.865 Y136.867 E.00529
M204 S10000
G1 X134.958 Y136.682 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.421298
G1 F9000
M204 S4000
G1 X134.093 Y135.817 E.01612
; CHANGE_LAYER
; Z_HEIGHT: 5.56
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X134.958 Y136.682 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 68/105
; update layer progress
M73 L68
M991 S0 P67 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z6.08 I-.14 J-1.82 P1  F30000
G1 X123.4 Y137.572 Z6.08
G1 Z5.56
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.562 Y136.879 E.01005
G3 X128.342 Y132.904 I5.388 J1.618 E.09292
G1 X128.462 Y132.898 E.0017
G1 X128.95 Y132.871 E.0069
G3 X123.391 Y137.632 I0 J5.626 E.3863
M204 S250
G1 X123.81 Y137.657 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.387 Y133.32 I5.14 J.84 E.08892
G1 X128.485 Y133.315 E.00129
G1 X128.95 Y133.29 E.00612
G3 X123.801 Y137.717 I0 J5.208 E.33254
; WIPE_START
M204 S4000
G1 X123.961 Y137.013 E-.13705
G1 X124.11 Y136.571 E-.08857
G1 X124.347 Y136.059 E-.10718
G1 X124.475 Y135.847 E-.0472
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.895 Y124.413 Z6.16 F30000
G1 X123.33 Y113.288 Z6.16
G1 Z5.56
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.334 Y113.195 E.00131
G3 X128.342 Y107.904 I5.617 J.3 E.11181
G1 X128.462 Y107.898 E.0017
G1 X128.95 Y107.871 E.0069
G3 X123.334 Y113.805 I0 J5.625 E.36958
G1 X123.33 Y113.348 E.00644
M204 S250
G1 X123.748 Y113.288 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.748 Y113.218 E.00092
G3 X128.387 Y108.32 I5.203 J.282 E.09634
G1 X128.485 Y108.315 E.00129
G1 X128.95 Y108.29 E.00612
G3 X123.748 Y113.782 I0 J5.21 E.31868
G1 X123.748 Y113.348 E.0057
; WIPE_START
M204 S4000
G1 X123.748 Y113.218 E-.02474
G1 X123.809 Y112.657 E-.10719
G1 X123.961 Y112.013 E-.12571
G1 X124.11 Y111.571 E-.08857
G1 X124.185 Y111.41 E-.03379
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z6.16 F30000
G1 Z5.56
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.347 J-14.393 E.3238
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.536 J-5.174 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.505 E.03477
G3 X120.21 Y133.496 I1.862 J-14.681 E.28065
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.815 Y103.992 E.00371
G1 X130.818 Y104.045 E.00069
G2 X135.396 Y108.669 I5.174 J-.543 E.09231
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.945 Y108.837 Z6.16 F30000
G1 Z5.56
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.578814
G1 F12600
M204 S4000
G3 X132.018 Y108.169 I187.884 J-261.537 E.02092
M204 S10000
G1 X131.39 Y108.235 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.420988
G1 F9000
M204 S4000
G1 X131.837 Y107.789 E.00832
G1 X131.552 Y107.503 E.00532
G1 X131.122 Y107.933 E.008
G2 X130.699 Y107.784 I-.895 J1.867 E.00591
G1 X131.296 Y107.187 E.01111
G3 X131.055 Y106.858 I1.447 J-1.313 E.00539
G1 X130.252 Y107.66 E.01494
G1 X129.763 Y107.578 E.00653
G1 X130.83 Y106.511 E.01985
G3 X130.635 Y106.135 I1.699 J-1.116 E.00559
G1 X129.239 Y107.531 E.026
G2 X128.668 Y107.531 I-.287 J2.623 E.00753
G1 X130.459 Y105.74 E.03333
G3 X130.302 Y105.326 I1.892 J-.951 E.00584
G1 X128.026 Y107.602 E.04238
G2 X127.301 Y107.756 I.244 J2.934 E.00978
G1 X130.182 Y104.875 E.05363
G3 X130.105 Y104.483 I1.831 J-.561 E.00527
G1 X130.003 Y104.483 E.00134
G1 X126.394 Y108.092 E.06718
G2 X123.663 Y110.697 I2.543 J5.4 E.05055
G1 X123.555 Y110.931 E.0034
G1 X120.983 Y113.503 E.04787
G1 X120.983 Y114.074 E.00752
G1 X123.207 Y111.85 E.04141
G1 X123.039 Y112.59 E.00999
G1 X120.983 Y114.645 E.03827
G1 X120.983 Y115.216 E.00752
G1 X122.975 Y113.224 E.03708
G1 X122.975 Y113.795 E.00752
G1 X120.983 Y115.787 E.03708
G1 X120.983 Y116.359 E.00752
G1 X123.028 Y114.313 E.03807
G2 X123.117 Y114.796 I2.263 J-.168 E.00647
G1 X120.983 Y116.93 E.03973
G1 X120.983 Y117.501 E.00752
G1 X123.234 Y115.249 E.04191
G1 X123.378 Y115.677 E.00593
G1 X120.983 Y118.072 E.04459
G1 X120.983 Y118.643 E.00752
G1 X123.555 Y116.07 E.04789
G2 X123.75 Y116.447 I1.829 J-.705 E.00559
G1 X120.983 Y119.214 E.0515
G1 X120.983 Y119.785 E.00752
G1 X123.964 Y116.804 E.0555
G2 X124.206 Y117.133 I1.637 J-.948 E.00539
G1 X120.983 Y120.356 E.06
G1 X120.983 Y120.927 E.00752
G1 X124.461 Y117.449 E.06474
G1 X124.738 Y117.743 E.00532
G1 X120.983 Y121.498 E.06991
G1 X120.983 Y122.069 E.00752
G1 X125.036 Y118.016 E.07546
G2 X125.347 Y118.276 I1.351 J-1.295 E.00535
G1 X120.983 Y122.64 E.08124
G1 X120.983 Y123.212 E.00752
G1 X125.687 Y118.507 E.08757
G2 X126.043 Y118.722 I1.167 J-1.529 E.00549
G1 X120.983 Y123.783 E.0942
G1 X120.983 Y124.354 E.00752
G1 X126.417 Y118.92 E.10115
G2 X126.823 Y119.085 I.96 J-1.785 E.00578
G1 X120.983 Y124.925 E.10871
G1 X120.983 Y125.496 E.00752
G1 X127.249 Y119.229 E.11665
G2 X127.7 Y119.35 I.781 J-2.009 E.00615
G1 X120.983 Y126.067 E.12503
G1 X120.983 Y126.638 E.00752
G1 X128.19 Y119.431 E.13416
G2 X128.72 Y119.472 I.454 J-2.415 E.00701
G1 X120.983 Y127.209 E.14403
G1 X120.983 Y127.78 E.00752
G1 X129.298 Y119.465 E.15478
G2 X129.941 Y119.393 I-.012 J-2.997 E.00854
G1 X120.983 Y128.351 E.16676
G1 X120.983 Y128.922 E.00752
G1 X130.685 Y119.22 E.18061
G1 X130.861 Y119.171 E.0024
G1 X131.463 Y118.931 E.00853
G1 X131.638 Y118.839 E.0026
M73 P84 R4
G1 X120.983 Y129.494 E.19834
G1 X120.983 Y130.065 E.00752
G1 X135.017 Y116.03 E.26124
G1 X135.017 Y116.601 E.00752
G1 X120.983 Y130.636 E.26124
G1 X120.983 Y131.207 E.00752
G1 X135.017 Y117.172 E.26124
G1 X135.017 Y117.744 E.00752
G1 X120.983 Y131.778 E.26124
G1 X120.983 Y132.349 E.00752
G1 X135.017 Y118.315 E.26124
G1 X135.017 Y118.886 E.00752
G1 X120.983 Y132.92 E.26124
G2 X120.983 Y133.491 I9.27 J.282 E.00752
G1 X135.017 Y119.457 E.26124
G1 X135.017 Y120.028 E.00752
G1 X121 Y134.045 E.26091
G2 X121.03 Y134.586 I4.318 J.032 E.00714
G1 X135.017 Y120.599 E.26036
G1 X135.017 Y121.17 E.00752
G1 X121.08 Y135.107 E.25944
G2 X121.15 Y135.609 I4.019 J-.305 E.00667
G1 X135.017 Y121.741 E.25814
G1 X135.017 Y122.312 E.00752
G1 X121.228 Y136.102 E.25668
G2 X121.331 Y136.57 I3.756 J-.581 E.00631
G1 X135.017 Y122.883 E.25477
G1 X135.017 Y123.454 E.00752
G1 X121.291 Y137.18 E.2555
M204 S10000
G1 X122.823 Y140.788 F30000
G1 F9000
M204 S4000
G1 X123.266 Y140.345 E.00825
G3 X123.14 Y139.9 I1.98 J-.803 E.0061
G1 X122.743 Y140.297 E.00738
G3 X122.548 Y139.921 I2.887 J-1.738 E.00558
G1 X123.041 Y139.429 E.00917
G1 X122.985 Y138.914 E.00682
G1 X122.355 Y139.543 E.01171
G3 X122.179 Y139.148 I3.045 J-1.599 E.00569
G1 X122.975 Y138.352 E.01481
G3 X123.023 Y137.733 I2.869 J-.088 E.00819
G1 X122.006 Y138.749 E.01892
G3 X121.852 Y138.333 I3.436 J-1.51 E.00585
G1 X123.167 Y137.018 E.02448
G3 X123.445 Y136.169 I5.501 J1.329 E.01176
G1 X121.7 Y137.914 E.03248
G3 X121.566 Y137.476 I3.218 J-1.219 E.00603
G1 X135.017 Y124.026 E.25038
G1 X135.017 Y124.597 E.00752
G1 X126.616 Y132.998 E.15638
G3 X127.478 Y132.707 I1.766 J3.816 E.01199
G1 X135.017 Y125.168 E.14035
G1 X135.017 Y125.739 E.00752
G1 X128.175 Y132.581 E.12736
G3 X128.803 Y132.524 I.629 J3.434 E.00831
G1 X135.017 Y126.31 E.11567
G1 X135.017 Y126.881 E.00752
G1 X129.36 Y132.538 E.1053
G3 X129.873 Y132.596 I-.011 J2.389 E.00681
G1 X135.017 Y127.452 E.09575
G1 X135.017 Y128.023 E.00752
G1 X130.353 Y132.688 E.08683
G1 X130.8 Y132.812 E.00611
G1 X135.017 Y128.594 E.07851
G1 X135.017 Y129.165 E.00752
G1 X131.213 Y132.969 E.07081
G3 X131.608 Y133.146 I-.613 J1.903 E.0057
G1 X135.017 Y129.736 E.06346
G1 X135.017 Y130.307 E.00752
G1 X131.981 Y133.343 E.05651
G3 X132.326 Y133.569 I-.867 J1.701 E.00544
G1 X135.017 Y130.879 E.05009
G1 X135.017 Y131.45 E.00752
G1 X132.658 Y133.809 E.04392
G1 X132.967 Y134.071 E.00533
G1 X135.017 Y132.021 E.03817
G1 X135.017 Y132.592 E.00752
G1 X133.254 Y134.355 E.03281
G3 X133.53 Y134.65 I-1.22 J1.413 E.00533
G1 X135.017 Y133.163 E.02768
G1 X135.017 Y133.734 E.00752
G1 X133.777 Y134.975 E.02309
G3 X134.008 Y135.315 I-1.449 J1.233 E.00542
G1 X135.017 Y134.305 E.01879
G1 X135.017 Y134.876 E.00752
G1 X134.222 Y135.671 E.0148
G3 X134.405 Y136.059 I-1.69 J1.035 E.00566
G1 X135.017 Y135.447 E.01139
G1 X135.017 Y136.018 E.00752
G1 X134.427 Y136.608 E.01098
M204 S10000
G1 X134.865 Y136.867 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521122
G1 F12600
M204 S4000
G1 X134.9 Y137.187 E.00529
; LINE_WIDTH: 0.47991
G1 X134.935 Y137.507 E.00486
; LINE_WIDTH: 0.439585
G3 X134.954 Y137.847 I-6.269 J.523 E.00469
; LINE_WIDTH: 0.40392
G1 X134.971 Y138.163 E.004
; LINE_WIDTH: 0.39153
G3 X134.954 Y139.153 I-17.738 J.187 E.01208
; LINE_WIDTH: 0.438236
G1 X134.937 Y139.469 E.00435
; LINE_WIDTH: 0.47834
G3 X134.9 Y139.813 I-6.353 J-.505 E.0052
; LINE_WIDTH: 0.52112
G1 X134.865 Y140.133 E.00529
M204 S10000
G1 X133.285 Y144.873 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.535928
G1 F9000
M204 S4000
G3 X132.281 Y145.458 I-3.828 J-5.417 E.01967
G2 X133.285 Y145.659 I2.068 J-7.718 E.01733
G1 X133.285 Y144.933 E.01227
M204 S10000
G1 X133.746 Y143.935 F30000
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G3 X130.77 Y145.516 I-4.881 J-5.597 E.04464
G2 X133.746 Y146.177 I4.237 J-12.05 E.04013
G1 X133.746 Y143.995 E.02865
M204 S10000
G1 X134.149 Y142.963 F30000
G1 F9000
M204 S4000
G3 X129.283 Y145.336 I-5.178 J-4.442 E.07309
G2 X134.149 Y146.619 I5.713 J-11.794 E.06648
G1 X134.149 Y143.023 E.04723
M204 S10000
G1 X134.552 Y141.684 F30000
G1 F9000
M204 S4000
G3 X127.495 Y144.776 I-5.607 J-3.199 E.10839
G2 X134.552 Y147.033 I7.432 J-11.075 E.09857
G1 X134.552 Y141.744 E.06944
M204 S10000
G1 X134.639 Y140.529 F30000
; LINE_WIDTH: 0.4195
G1 F9000
M204 S4000
G1 X134.298 Y141.323 E.01133
G3 X127.539 Y144.374 I-5.341 J-2.819 E.1047
G3 X126.069 Y143.8 I1.428 J-5.831 E.02076
G1 X125.865 Y144.047 E.0042
G2 X134.954 Y147.445 I9.142 J-10.6 E.12995
G1 X134.954 Y140.563 E.09024
G1 X134.698 Y140.536 E.00338
; WIPE_START
G1 X134.954 Y140.563 E-.04896
G1 X134.954 Y142.306 E-.33104
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.629 Y143.686 Z6.16 F30000
G1 Z5.56
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.581724
G1 F12600
M204 S4000
G3 X125.237 Y143.361 I5.829 J-7.431 E.00937
; LINE_WIDTH: 0.540608
G1 X124.865 Y143.018 E.00864
; LINE_WIDTH: 0.491044
G1 X124.774 Y142.928 E.00197
G3 X123.752 Y141.672 I5.778 J-5.739 E.02505
; LINE_WIDTH: 0.532471
G3 X123.546 Y141.349 I5.902 J-3.988 E.00644
; LINE_WIDTH: 0.558511
G1 X123.39 Y141.072 E.0056
; LINE_WIDTH: 0.586487
G1 X123.234 Y140.796 E.00589
; WIPE_START
G1 X123.39 Y141.072 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X127.884 Y130.543 Z6.16 F30000
G1 X133.804 Y116.673 Z6.16
G1 Z5.56
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.420988
G1 F9000
M204 S4000
G1 X135.138 Y115.338 E.02485
M204 S10000
G1 X134.865 Y115.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521132
G1 F12600
M204 S4000
G1 X134.9 Y114.813 E.00529
; LINE_WIDTH: 0.478344
G2 X134.937 Y114.469 I-6.318 J-.849 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y114.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y113.163 I-17.721 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y112.847 E.00399
; LINE_WIDTH: 0.439585
G2 X134.935 Y112.507 I-6.288 J.182 E.00469
; LINE_WIDTH: 0.47991
G1 X134.9 Y112.187 E.00486
; LINE_WIDTH: 0.521122
G1 X134.865 Y111.867 E.00529
M204 S10000
G1 X134.639 Y111.471 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G1 X134.954 Y111.437 E.00417
G1 X134.954 Y109.448 E.02611
G3 X133.392 Y108.936 I1.341 J-6.729 E.02164
G1 X133.195 Y109.201 E.00433
G3 X134.619 Y111.414 I-4.363 J4.371 E.03482
M204 S10000
G1 X134.47 Y109.805 F30000
; LINE_WIDTH: 0.664828
G1 F9000
M204 S4000
G2 X134.48 Y109.927 I-.038 J.065 E.00693
; WIPE_START
G1 X134.47 Y109.945 E-.02309
G1 X134.389 Y109.945 E-.08923
G1 X134.348 Y109.875 E-.08923
G1 X134.389 Y109.805 E-.08923
G1 X134.47 Y109.805 E-.08922
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.945 Y105.298 Z6.16 F30000
G1 X121.618 Y104.302 Z6.16
G1 Z5.56
G1 E.4 F1800
; LINE_WIDTH: 0.420988
G1 F9000
M204 S4000
G1 X120.983 Y104.937 E.01182
G1 X120.983 Y105.508 E.00752
G1 X122.008 Y104.483 E.01908
G1 X122.579 Y104.483 E.00752
G1 X120.983 Y106.079 E.02971
G1 X120.983 Y106.65 E.00752
G1 X123.15 Y104.483 E.04034
G1 X123.721 Y104.483 E.00752
G1 X120.983 Y107.221 E.05097
G1 X120.983 Y107.792 E.00752
G1 X124.292 Y104.483 E.0616
G1 X124.863 Y104.483 E.00752
G1 X120.983 Y108.363 E.07223
G1 X120.983 Y108.934 E.00752
G1 X125.434 Y104.483 E.08286
G1 X126.005 Y104.483 E.00752
G1 X120.983 Y109.505 E.09349
G1 X120.983 Y110.077 E.00752
G1 X126.577 Y104.483 E.10412
G1 X127.148 Y104.483 E.00752
G1 X120.983 Y110.648 E.11475
G1 X120.983 Y111.219 E.00752
G1 X127.719 Y104.483 E.12539
G1 X128.29 Y104.483 E.00752
G1 X120.983 Y111.79 E.13602
G1 X120.983 Y112.361 E.00752
G1 X128.861 Y104.483 E.14665
G1 X129.432 Y104.483 E.00752
G1 X120.802 Y113.113 E.16065
; CHANGE_LAYER
; Z_HEIGHT: 5.64
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X122.216 Y111.699 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 69/105
; update layer progress
M73 L69
M991 S0 P68 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z6.16 I-1.824 J.083 P1  F30000
G1 X123.399 Y137.574 Z6.16
G1 Z5.64
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.559 Y136.893 E.00987
G3 X128.342 Y132.904 I5.391 J1.603 E.09311
G1 X128.448 Y132.898 E.0015
G1 X128.95 Y132.871 E.0071
G3 X123.392 Y137.634 I0 J5.625 E.38615
M204 S250
G1 X123.812 Y137.658 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.387 Y133.32 I5.138 J.839 E.08891
G1 X128.47 Y133.316 E.0011
G1 X128.95 Y133.29 E.00631
G3 X123.802 Y137.717 I0 J5.206 E.33242
; WIPE_START
M204 S4000
G1 X123.957 Y137.027 E-.13431
G1 X124.11 Y136.571 E-.09132
G1 X124.347 Y136.059 E-.10719
G1 X124.475 Y135.847 E-.04718
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.895 Y124.413 Z6.24 F30000
G1 X123.33 Y113.287 Z6.24
G1 Z5.64
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.334 Y113.195 E.00129
G3 X128.342 Y107.904 I5.617 J.3 E.11181
G1 X128.448 Y107.898 E.0015
G1 X128.95 Y107.871 E.0071
G3 X123.334 Y113.805 I0 J5.625 E.36958
G1 X123.33 Y113.347 E.00645
M204 S250
G1 X123.748 Y113.287 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.751 Y113.218 E.00091
G3 X128.387 Y108.32 I5.199 J.278 E.09632
G1 X128.47 Y108.316 E.0011
G1 X128.95 Y108.29 E.00631
G3 X123.752 Y113.782 I0 J5.206 E.31839
G1 X123.748 Y113.347 E.00571
; WIPE_START
M204 S4000
G1 X123.751 Y113.218 E-.02452
G1 X123.809 Y112.657 E-.10716
G1 X123.957 Y112.027 E-.12298
G1 X124.11 Y111.571 E-.09132
G1 X124.185 Y111.409 E-.03401
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z6.24 F30000
G1 Z5.64
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.347 J-14.393 E.3238
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.17 E.09837
M204 S250
G1 X135.456 Y108.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.536 J-5.174 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.86 J-14.679 E.28066
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.816 Y103.999 E.0038
G1 X130.818 Y104.045 E.0006
G2 X135.396 Y108.669 I5.173 J-.543 E.09231
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.075
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.945 Y108.837 Z6.24 F30000
G1 Z5.64
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.578807
G1 F12600
M204 S4000
G3 X132.018 Y108.169 I196.767 J-273.868 E.02092
M204 S10000
G1 X130.512 Y105.374 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.421298
G1 F9000
M204 S4000
G1 X129.621 Y104.483 E.0166
G1 X129.05 Y104.483 E.00753
G1 X130.567 Y106 E.02826
G2 X131.849 Y107.801 I5.167 J-2.323 E.02932
G1 X131.827 Y107.831 E.0005
G1 X128.478 Y104.483 E.06238
G1 X127.907 Y104.483 E.00753
G1 X131.526 Y108.102 E.06742
G1 X130.861 Y107.829 E.00947
G1 X130.612 Y107.76 E.0034
G1 X127.335 Y104.483 E.06105
G1 X126.764 Y104.483 E.00753
G1 X129.877 Y107.597 E.05801
G2 X129.241 Y107.531 I-.619 J2.896 E.00845
G1 X126.192 Y104.483 E.05679
G1 X125.621 Y104.483 E.00753
G1 X128.669 Y107.531 E.05678
G2 X128.15 Y107.584 I.025 J2.828 E.00688
G1 X125.049 Y104.483 E.05776
G1 X124.478 Y104.483 E.00753
G1 X127.653 Y107.659 E.05916
G1 X127.206 Y107.783 E.00612
G1 X123.906 Y104.483 E.06147
G1 X123.334 Y104.483 E.00753
G1 X126.783 Y107.931 E.06424
G2 X126.38 Y108.1 I.572 J1.938 E.00577
G1 X122.763 Y104.483 E.06737
G1 X122.191 Y104.483 E.00753
G1 X126.006 Y108.298 E.07106
G2 X125.653 Y108.516 I.829 J1.733 E.00548
G1 X121.62 Y104.483 E.07513
G1 X121.048 Y104.483 E.00753
G1 X125.314 Y108.748 E.07946
G1 X125.005 Y109.011 E.00534
G1 X120.983 Y104.989 E.07493
G1 X120.983 Y105.56 E.00753
G1 X124.71 Y109.287 E.06943
G1 X124.432 Y109.581 E.00533
G1 X120.983 Y106.132 E.06425
G1 X120.983 Y106.703 E.00753
G1 X124.18 Y109.901 E.05956
G2 X123.942 Y110.234 I1.413 J1.264 E.00541
G1 X120.983 Y107.275 E.05512
G1 X120.983 Y107.846 E.00753
G1 X123.727 Y110.591 E.05112
G2 X123.536 Y110.971 I1.654 J1.067 E.00562
G1 X120.983 Y108.418 E.04757
G1 X120.983 Y108.99 E.00753
G1 X123.363 Y111.369 E.04433
G1 X123.219 Y111.797 E.00594
G1 X120.983 Y109.561 E.04165
G1 X120.983 Y110.133 E.00753
G1 X123.109 Y112.259 E.03961
G2 X123.022 Y112.743 I1.893 J.591 E.0065
G1 X120.983 Y110.704 E.03798
G1 X120.983 Y111.276 E.00753
G1 X122.975 Y113.268 E.03711
G1 X122.977 Y113.841 E.00755
G1 X120.983 Y111.847 E.03714
G1 X120.983 Y112.419 E.00753
G1 X123.048 Y114.484 E.03848
G1 X123.184 Y115.101 E.00832
G1 X123.23 Y115.238 E.0019
G1 X120.983 Y112.99 E.04186
G1 X120.983 Y113.562 E.00753
G1 X123.611 Y116.189 E.04895
G1 X123.663 Y116.303 E.00165
G2 X126.256 Y118.835 I5.245 J-2.778 E.04851
G1 X135.017 Y127.596 E.16321
G1 X135.017 Y127.025 E.00753
G1 X127.211 Y119.219 E.14541
G2 X127.957 Y119.392 I1.171 J-3.341 E.0101
G1 X135.017 Y126.453 E.13153
G1 X135.017 Y125.881 E.00753
G1 X128.601 Y119.465 E.11952
G2 X129.179 Y119.472 I.319 J-2.653 E.00763
M73 P85 R4
G1 X135.017 Y125.31 E.10876
G1 X135.017 Y124.738 E.00753
G1 X129.71 Y119.431 E.09887
G1 X130.201 Y119.35 E.00655
G1 X135.017 Y124.167 E.08973
G1 X135.017 Y123.595 E.00753
G1 X130.651 Y119.229 E.08133
G2 X131.078 Y119.085 I-.452 J-2.034 E.00595
G1 X135.017 Y123.024 E.07338
G1 X135.017 Y122.452 E.00753
G1 X131.485 Y118.92 E.06581
G1 X131.858 Y118.722 E.00557
G1 X135.017 Y121.881 E.05885
G1 X135.017 Y121.309 E.00753
G1 X132.214 Y118.506 E.05221
G1 X132.555 Y118.276 E.00542
G1 X135.017 Y120.738 E.04587
G1 X135.017 Y120.166 E.00753
G1 X132.866 Y118.015 E.04008
G2 X133.164 Y117.741 I-1.108 J-1.508 E.00534
G1 X135.017 Y119.595 E.03453
G1 X135.017 Y119.023 E.00753
G1 X133.442 Y117.448 E.02935
G2 X133.696 Y117.131 I-1.33 J-1.33 E.00537
G1 X135.017 Y118.452 E.02461
G1 X135.017 Y117.88 E.00753
G1 X133.938 Y116.801 E.0201
G1 X134.153 Y116.444 E.00549
G1 X135.017 Y117.309 E.0161
G1 X135.017 Y116.737 E.00753
G1 X134.347 Y116.067 E.01249
G2 X134.524 Y115.672 I-1.724 J-1.011 E.00571
G1 X135.017 Y116.166 E.00919
G1 X135.017 Y115.594 E.00753
G1 X134.715 Y115.292 E.00563
M204 S10000
G1 X134.865 Y115.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521122
G1 F12600
M204 S4000
G1 X134.9 Y114.813 E.00529
; LINE_WIDTH: 0.478328
G2 X134.937 Y114.469 I-6.331 J-.851 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y114.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y113.163 I-17.728 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y112.847 E.00399
; LINE_WIDTH: 0.439585
G2 X134.935 Y112.507 I-6.288 J.182 E.00469
; LINE_WIDTH: 0.47991
G1 X134.9 Y112.187 E.00486
; LINE_WIDTH: 0.521122
G1 X134.865 Y111.867 E.00529
M204 S10000
G1 X134.628 Y111.472 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G1 X134.954 Y111.437 E.00431
G1 X134.954 Y109.448 E.02611
G3 X133.392 Y108.936 I1.345 J-6.739 E.02164
G1 X133.195 Y109.201 E.00433
G3 X134.572 Y111.334 I-3.822 J3.977 E.03363
G1 X134.606 Y111.417 E.00118
M204 S10000
G1 X134.469 Y109.805 F30000
; LINE_WIDTH: 0.665048
G1 F9000
M204 S4000
G2 X134.48 Y109.927 I-.038 J.065 E.00693
M204 S10000
G1 X135.198 Y128.349 F30000
; LINE_WIDTH: 0.421298
G1 F9000
M204 S4000
G1 X120.983 Y114.133 E.26482
G1 X120.983 Y114.705 E.00753
G1 X135.017 Y128.739 E.26144
G1 X135.017 Y129.311 E.00753
G1 X120.983 Y115.276 E.26144
G1 X120.983 Y115.848 E.00753
G1 X135.017 Y129.882 E.26144
G1 X135.017 Y130.454 E.00753
G1 X120.983 Y116.419 E.26144
G1 X120.983 Y116.991 E.00753
G1 X135.017 Y131.025 E.26144
G1 X135.017 Y131.597 E.00753
G1 X120.983 Y117.562 E.26144
G1 X120.983 Y118.134 E.00753
G1 X135.017 Y132.168 E.26144
G1 X135.017 Y132.74 E.00753
G1 X120.983 Y118.705 E.26144
G1 X120.983 Y119.277 E.00753
G1 X135.017 Y133.311 E.26144
G1 X135.017 Y133.883 E.00753
G1 X120.983 Y119.849 E.26144
G1 X120.983 Y120.42 E.00753
G1 X135.017 Y134.454 E.26144
G1 X135.017 Y135.026 E.00753
G1 X120.983 Y120.992 E.26144
G1 X120.983 Y121.563 E.00753
G1 X135.017 Y135.597 E.26144
G1 X135.017 Y136.169 E.00753
G1 X120.983 Y122.135 E.26144
G1 X120.983 Y122.706 E.00753
G1 X131.268 Y132.991 E.19159
G2 X130.408 Y132.703 I-1.752 J3.806 E.01196
G1 X120.983 Y123.278 E.17559
G1 X120.983 Y123.849 E.00753
G1 X129.701 Y132.568 E.16242
G2 X129.085 Y132.523 I-.514 J2.813 E.00816
G1 X120.983 Y124.421 E.15094
G1 X120.983 Y124.992 E.00753
G1 X128.529 Y132.539 E.14058
G2 X128.022 Y132.602 I.092 J2.775 E.00675
G1 X120.983 Y125.564 E.13112
G1 X120.983 Y126.135 E.00753
G1 X127.538 Y132.691 E.12212
G1 X127.091 Y132.815 E.00612
G1 X120.983 Y126.707 E.11378
G1 X120.983 Y127.278 E.00753
G1 X126.678 Y132.973 E.10609
G2 X126.283 Y133.151 I.618 J1.901 E.0057
G1 X120.983 Y127.85 E.09874
G1 X120.983 Y128.421 E.00753
G1 X125.91 Y133.349 E.09179
G2 X125.565 Y133.576 I.87 J1.696 E.00545
G1 X120.983 Y128.993 E.08537
G1 X120.983 Y129.564 E.00753
G1 X125.234 Y133.816 E.0792
G1 X124.925 Y134.079 E.00534
G1 X120.983 Y130.136 E.07345
G1 X120.983 Y130.708 E.00753
G1 X124.638 Y134.363 E.0681
G2 X124.364 Y134.66 I1.229 J1.414 E.00534
G1 X120.983 Y131.279 E.06298
G1 X120.983 Y131.851 E.00753
G1 X124.117 Y134.984 E.05838
G2 X123.886 Y135.326 I1.455 J1.23 E.00543
G1 X120.983 Y132.422 E.05409
G1 X120.983 Y132.994 E.00753
G1 X123.672 Y135.683 E.05009
G2 X123.49 Y136.072 I1.701 J1.033 E.00567
G1 X120.985 Y133.568 E.04665
G1 X121.004 Y134.158 E.00778
G1 X123.326 Y136.479 E.04325
G2 X123.19 Y136.916 I2.288 J.947 E.00603
G1 X121.048 Y134.774 E.03991
G2 X121.119 Y135.416 I5.143 J-.243 E.00852
G1 X123.081 Y137.378 E.03655
G2 X123.007 Y137.876 I1.955 J.543 E.00665
G1 X121.227 Y136.095 E.03317
G2 X121.389 Y136.829 I5.9 J-.918 E.0099
G1 X122.975 Y138.415 E.02955
G2 X122.995 Y139.006 I2.728 J.205 E.00781
G1 X121.608 Y137.619 E.02584
G2 X121.906 Y138.489 I7.065 J-1.937 E.01212
G1 X123.09 Y139.673 E.02205
G2 X123.273 Y140.366 I3.273 J-.496 E.00946
G1 X123.234 Y140.388 E.0006
G1 X121.972 Y139.127 E.0235
M204 S10000
G1 X123.234 Y140.796 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.586499
G1 F12600
M204 S4000
G1 X123.39 Y141.072 E.00589
; LINE_WIDTH: 0.558518
G1 X123.546 Y141.349 E.0056
; LINE_WIDTH: 0.532466
G2 X123.752 Y141.672 I6.085 J-3.65 E.00644
; LINE_WIDTH: 0.491042
G2 X124.774 Y142.929 I6.799 J-4.483 E.02505
G1 X124.865 Y143.018 E.00197
; LINE_WIDTH: 0.540597
G1 X125.237 Y143.361 E.00864
; LINE_WIDTH: 0.58171
G2 X125.629 Y143.686 I6.229 J-7.114 E.00937
M204 S10000
G1 X133.285 Y144.873 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.535928
G1 F9000
M204 S4000
G3 X132.281 Y145.458 I-3.829 J-5.419 E.01967
G2 X133.285 Y145.659 I2.068 J-7.718 E.01733
G1 X133.285 Y144.933 E.01227
M204 S10000
G1 X133.746 Y143.935 F30000
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G3 X130.77 Y145.516 I-4.881 J-5.597 E.04464
G2 X133.746 Y146.177 I4.237 J-12.05 E.04013
G1 X133.746 Y143.995 E.02865
M204 S10000
G1 X134.149 Y142.963 F30000
G1 F9000
M204 S4000
G3 X129.283 Y145.336 I-5.178 J-4.442 E.07309
G2 X134.149 Y146.619 I5.713 J-11.794 E.06648
G1 X134.149 Y143.023 E.04723
M204 S10000
G1 X134.552 Y141.684 F30000
G1 F9000
M204 S4000
G3 X127.531 Y144.795 I-5.627 J-3.223 E.1079
G2 X134.552 Y147.033 I7.396 J-11.071 E.09803
G1 X134.552 Y141.744 E.06944
M204 S10000
G1 X134.639 Y140.529 F30000
; LINE_WIDTH: 0.419498
G1 F9000
M204 S4000
G1 X134.298 Y141.323 E.01133
G3 X126.069 Y143.8 I-5.335 J-2.816 E.12543
G1 X125.865 Y144.047 E.0042
M73 P85 R3
G2 X134.954 Y147.445 I9.142 J-10.599 E.12995
G1 X134.954 Y140.563 E.09024
G1 X134.698 Y140.535 E.00338
M204 S10000
G1 X134.865 Y140.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521113
G1 F12600
M204 S4000
G1 X134.9 Y139.813 E.00529
; LINE_WIDTH: 0.478325
G2 X134.937 Y139.469 I-6.323 J-.85 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y139.153 E.00435
; LINE_WIDTH: 0.391529
G2 X134.971 Y138.163 I-17.727 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y137.847 E.004
; LINE_WIDTH: 0.439585
G2 X134.935 Y137.507 I-6.288 J.182 E.00469
; LINE_WIDTH: 0.47991
G1 X134.9 Y137.187 E.00486
; LINE_WIDTH: 0.521122
G1 X134.865 Y136.867 E.00529
M204 S10000
G1 X134.958 Y136.682 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.421298
G1 F9000
M204 S4000
G1 X134.076 Y135.799 E.01645
; CHANGE_LAYER
; Z_HEIGHT: 5.72
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X134.958 Y136.682 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 70/105
; update layer progress
M73 L70
M991 S0 P69 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z6.24 I-.141 J-1.82 P1  F30000
G1 X123.398 Y137.579 Z6.24
G1 Z5.72
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.53 Y136.995 E.00844
G3 X128.342 Y132.904 I5.421 J1.501 E.09461
G1 X128.433 Y132.899 E.0013
G1 X128.95 Y132.871 E.0073
G3 X123.391 Y137.638 I0 J5.625 E.38609
M204 S250
G1 X123.812 Y137.658 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.387 Y133.32 I5.138 J.839 E.08892
G1 X128.456 Y133.316 E.00091
G1 X128.95 Y133.29 E.0065
G3 X123.802 Y137.717 I0 J5.206 E.33242
; WIPE_START
M204 S4000
G1 X123.93 Y137.106 E-.11856
G1 X124.11 Y136.571 E-.10718
G1 X124.347 Y136.059 E-.10718
G1 X124.475 Y135.847 E-.04708
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.894 Y124.413 Z6.32 F30000
G1 X123.33 Y113.286 Z6.32
G1 Z5.72
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.333 Y113.195 E.00128
G3 X128.342 Y107.904 I5.617 J.301 E.11181
G1 X128.433 Y107.899 E.0013
G1 X128.95 Y107.871 E.0073
G3 X123.333 Y113.805 I0 J5.626 E.36966
G1 X123.33 Y113.346 E.00647
M204 S250
G1 X123.748 Y113.286 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.75 Y113.218 E.0009
G3 X128.387 Y108.32 I5.2 J.28 E.09633
G1 X128.456 Y108.316 E.00091
G1 X128.95 Y108.29 E.0065
G3 X123.75 Y113.782 I0 J5.208 E.3185
G1 X123.748 Y113.346 E.00572
; WIPE_START
M204 S4000
G1 X123.75 Y113.218 E-.02435
G1 X123.809 Y112.657 E-.10715
G1 X123.952 Y112.041 E-.12026
G1 X124.11 Y111.571 E-.09408
G1 X124.186 Y111.408 E-.03415
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z6.32 F30000
G1 Z5.72
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.347 J-14.393 E.3238
G1 X120.628 Y104.128 E.41424
G1 X130.408 Y104.128 E.13799
G1 X130.494 Y104.67 E.00775
G2 X135.313 Y109.085 I5.503 J-1.17 E.09837
M204 S250
G1 X135.456 Y108.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.536 J-5.174 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.505 E.03477
G3 X120.21 Y133.496 I1.859 J-14.678 E.28067
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.816 Y104.006 E.00389
G1 X130.818 Y104.045 E.00051
G2 X135.396 Y108.669 I5.173 J-.543 E.09231
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.075
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.945 Y108.837 Z6.32 F30000
G1 Z5.72
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.578797
G1 F12600
M204 S4000
G3 X132.018 Y108.169 I194.321 J-270.457 E.02092
M204 S10000
G1 X131.39 Y108.235 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.420988
G1 F9000
M204 S4000
G1 X131.837 Y107.789 E.00832
G1 X131.552 Y107.503 E.00532
G1 X131.122 Y107.933 E.008
G2 X130.699 Y107.784 I-.895 J1.866 E.00591
G1 X131.296 Y107.187 E.01111
G3 X131.055 Y106.858 I1.448 J-1.313 E.00539
G1 X130.252 Y107.66 E.01494
G1 X129.763 Y107.578 E.00653
G1 X130.83 Y106.511 E.01985
G3 X130.635 Y106.135 I1.688 J-1.111 E.00559
G1 X129.239 Y107.531 E.026
G2 X128.668 Y107.531 I-.287 J2.623 E.00753
G1 X130.459 Y105.74 E.03333
G3 X130.302 Y105.326 I1.892 J-.951 E.00584
G1 X128.027 Y107.601 E.04235
G2 X127.301 Y107.756 I.268 J3.029 E.0098
G1 X130.182 Y104.875 E.05363
G3 X130.105 Y104.483 I1.83 J-.56 E.00527
G1 X130.003 Y104.483 E.00134
G1 X126.394 Y108.092 E.06718
G2 X123.663 Y110.697 I2.544 J5.401 E.05054
G1 X123.555 Y110.931 E.0034
G1 X120.983 Y113.503 E.04787
G1 X120.983 Y114.074 E.00752
G1 X123.204 Y111.853 E.04135
G1 X123.039 Y112.59 E.00994
G1 X120.983 Y114.645 E.03827
G1 X120.983 Y115.216 E.00752
G1 X122.975 Y113.224 E.03708
G1 X122.975 Y113.795 E.00752
G1 X120.983 Y115.787 E.03708
G1 X120.983 Y116.359 E.00752
G1 X123.028 Y114.313 E.03807
G2 X123.117 Y114.795 I2.264 J-.168 E.00647
G1 X120.983 Y116.93 E.03973
G1 X120.983 Y117.501 E.00752
G1 X123.234 Y115.249 E.04191
G1 X123.378 Y115.677 E.00593
G1 X120.983 Y118.072 E.04459
G1 X120.983 Y118.643 E.00752
G1 X123.555 Y116.07 E.04789
G2 X123.75 Y116.447 I1.829 J-.705 E.00559
G1 X120.983 Y119.214 E.0515
G1 X120.983 Y119.785 E.00752
G1 X123.964 Y116.804 E.0555
G2 X124.206 Y117.133 I1.636 J-.947 E.00539
G1 X120.983 Y120.356 E.06
G1 X120.983 Y120.927 E.00752
G1 X124.461 Y117.449 E.06474
G1 X124.738 Y117.743 E.00532
G1 X120.983 Y121.498 E.06991
G1 X120.983 Y122.069 E.00752
G1 X125.036 Y118.016 E.07546
G2 X125.347 Y118.276 I1.354 J-1.297 E.00535
G1 X120.983 Y122.64 E.08124
G1 X120.983 Y123.212 E.00752
G1 X125.687 Y118.507 E.08757
G2 X126.043 Y118.722 I1.167 J-1.529 E.00549
G1 X120.983 Y123.783 E.0942
G1 X120.983 Y124.354 E.00752
G1 X126.417 Y118.92 E.10115
G2 X126.823 Y119.085 I.96 J-1.785 E.00578
G1 X120.983 Y124.925 E.10871
G1 X120.983 Y125.496 E.00752
G1 X127.249 Y119.229 E.11665
G2 X127.7 Y119.35 I.781 J-2.008 E.00615
G1 X120.983 Y126.067 E.12503
G1 X120.983 Y126.638 E.00752
G1 X128.19 Y119.431 E.13416
G2 X128.72 Y119.472 I.454 J-2.415 E.00701
G1 X120.983 Y127.209 E.14403
G1 X120.983 Y127.78 E.00752
G1 X129.298 Y119.465 E.15478
M73 P86 R3
G2 X129.941 Y119.393 I-.012 J-2.997 E.00854
G1 X120.983 Y128.351 E.16676
G1 X120.983 Y128.922 E.00752
G1 X130.685 Y119.22 E.18061
G1 X130.861 Y119.171 E.0024
G1 X131.463 Y118.931 E.00853
G1 X131.638 Y118.839 E.0026
G1 X120.983 Y129.494 E.19834
G1 X120.983 Y130.065 E.00752
G1 X135.017 Y116.03 E.26124
G1 X135.017 Y116.601 E.00752
G1 X120.983 Y130.636 E.26124
G1 X120.983 Y131.207 E.00752
G1 X135.017 Y117.172 E.26124
G1 X135.017 Y117.744 E.00752
G1 X120.983 Y131.778 E.26124
G1 X120.983 Y132.349 E.00752
G1 X135.017 Y118.315 E.26124
G1 X135.017 Y118.886 E.00752
G1 X120.983 Y132.92 E.26124
G2 X120.983 Y133.491 I8.81 J.282 E.00752
G1 X135.017 Y119.457 E.26124
G1 X135.017 Y120.028 E.00752
G1 X121 Y134.045 E.26091
G2 X121.03 Y134.586 I4.311 J.033 E.00714
G1 X135.017 Y120.599 E.26036
G1 X135.017 Y121.17 E.00752
G1 X121.08 Y135.107 E.25944
G2 X121.15 Y135.609 I4.02 J-.305 E.00667
G1 X135.017 Y121.741 E.25814
G1 X135.017 Y122.312 E.00752
G1 X121.228 Y136.102 E.25668
G2 X121.331 Y136.57 I3.775 J-.585 E.00631
G1 X135.017 Y122.883 E.25477
G1 X135.017 Y123.454 E.00752
G1 X121.291 Y137.18 E.2555
M204 S10000
G1 X122.823 Y140.788 F30000
G1 F9000
M204 S4000
G1 X123.266 Y140.345 E.00825
G3 X123.14 Y139.9 I1.98 J-.803 E.0061
G1 X122.743 Y140.297 E.00738
G3 X122.548 Y139.921 I2.887 J-1.738 E.00558
G1 X123.041 Y139.429 E.00917
G1 X122.985 Y138.914 E.00682
G1 X122.355 Y139.543 E.01171
G3 X122.179 Y139.148 I3.048 J-1.6 E.00569
G1 X122.975 Y138.352 E.01481
G3 X123.023 Y137.733 I2.869 J-.088 E.00819
G1 X122.006 Y138.75 E.01892
G3 X121.85 Y138.334 I3.218 J-1.446 E.00584
G1 X123.155 Y137.029 E.02429
G1 X123.184 Y136.899 E.00176
G1 X123.445 Y136.169 E.0102
G1 X121.699 Y137.914 E.03249
G3 X121.566 Y137.476 I3.411 J-1.275 E.00603
G1 X135.017 Y124.026 E.25038
G1 X135.017 Y124.597 E.00752
G1 X126.616 Y132.998 E.15638
G3 X127.478 Y132.707 I1.765 J3.814 E.01199
G1 X135.017 Y125.168 E.14035
G1 X135.017 Y125.739 E.00752
G1 X128.177 Y132.579 E.12732
G3 X128.803 Y132.524 I.604 J3.289 E.00828
G1 X135.017 Y126.31 E.11567
G1 X135.017 Y126.881 E.00752
G1 X129.36 Y132.538 E.1053
G3 X129.873 Y132.596 I-.011 J2.389 E.00681
G1 X135.017 Y127.452 E.09575
G1 X135.017 Y128.023 E.00752
G1 X130.353 Y132.688 E.08683
G1 X130.8 Y132.812 E.00611
G1 X135.017 Y128.594 E.07851
G1 X135.017 Y129.165 E.00752
G1 X131.213 Y132.969 E.07081
G3 X131.608 Y133.146 I-.613 J1.903 E.0057
G1 X135.017 Y129.736 E.06346
G1 X135.017 Y130.308 E.00752
G1 X131.981 Y133.343 E.05651
G3 X132.326 Y133.569 I-.866 J1.699 E.00544
G1 X135.017 Y130.879 E.05009
G1 X135.017 Y131.45 E.00752
G1 X132.658 Y133.809 E.04392
G1 X132.967 Y134.071 E.00533
G1 X135.017 Y132.021 E.03817
G1 X135.017 Y132.592 E.00752
G1 X133.254 Y134.355 E.03281
G3 X133.53 Y134.65 I-1.222 J1.415 E.00533
G1 X135.017 Y133.163 E.02768
G1 X135.017 Y133.734 E.00752
G1 X133.777 Y134.975 E.02309
G3 X134.008 Y135.315 I-1.448 J1.232 E.00542
G1 X135.017 Y134.305 E.01879
G1 X135.017 Y134.876 E.00752
G1 X134.222 Y135.671 E.0148
G3 X134.405 Y136.059 I-1.691 J1.035 E.00566
G1 X135.017 Y135.447 E.01139
G1 X135.017 Y136.018 E.00752
G1 X134.427 Y136.608 E.01098
M204 S10000
G1 X134.865 Y136.867 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521132
G1 F12600
M204 S4000
G1 X134.9 Y137.187 E.00529
; LINE_WIDTH: 0.4799
G1 X134.935 Y137.507 E.00486
; LINE_WIDTH: 0.439585
G3 X134.954 Y137.847 I-6.27 J.523 E.00469
; LINE_WIDTH: 0.40392
G1 X134.971 Y138.164 E.00399
; LINE_WIDTH: 0.39153
G3 X134.954 Y139.153 I-17.745 J.187 E.01208
; LINE_WIDTH: 0.438236
G1 X134.937 Y139.469 E.00435
; LINE_WIDTH: 0.478325
G3 X134.9 Y139.813 I-6.348 J-.505 E.0052
; LINE_WIDTH: 0.521114
G1 X134.865 Y140.133 E.00529
M204 S10000
G1 X133.285 Y144.873 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.535928
G1 F9000
M204 S4000
G3 X132.281 Y145.458 I-3.829 J-5.419 E.01967
G2 X133.285 Y145.659 I2.068 J-7.72 E.01733
G1 X133.285 Y144.933 E.01227
M204 S10000
G1 X133.746 Y143.935 F30000
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G3 X130.77 Y145.516 I-4.881 J-5.597 E.04464
G2 X133.746 Y146.177 I4.237 J-12.05 E.04013
G1 X133.746 Y143.995 E.02865
M204 S10000
G1 X134.149 Y142.963 F30000
G1 F9000
M204 S4000
G3 X129.283 Y145.336 I-5.179 J-4.443 E.07309
G2 X134.149 Y146.619 I5.713 J-11.794 E.06648
G1 X134.149 Y143.023 E.04723
M204 S10000
G1 X134.552 Y141.684 F30000
G1 F9000
M204 S4000
G3 X127.531 Y144.795 I-5.627 J-3.223 E.1079
G2 X134.552 Y147.033 I7.397 J-11.073 E.09803
G1 X134.552 Y141.744 E.06944
M204 S10000
G1 X134.639 Y140.529 F30000
; LINE_WIDTH: 0.419497
G1 F9000
M204 S4000
G1 X134.298 Y141.323 E.01133
G3 X126.069 Y143.8 I-5.335 J-2.816 E.12543
G1 X125.865 Y144.047 E.0042
G2 X134.954 Y147.445 I9.142 J-10.6 E.12995
G1 X134.954 Y140.563 E.09024
G1 X134.698 Y140.535 E.00338
; WIPE_START
G1 X134.954 Y140.563 E-.04896
G1 X134.954 Y142.306 E-.33104
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.629 Y143.686 Z6.32 F30000
G1 Z5.72
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.581724
G1 F12600
M204 S4000
G3 X125.237 Y143.361 I5.835 J-7.437 E.00937
; LINE_WIDTH: 0.5406
G1 X124.865 Y143.018 E.00864
; LINE_WIDTH: 0.491036
G1 X124.774 Y142.928 E.00197
G3 X123.752 Y141.672 I5.776 J-5.738 E.02505
; LINE_WIDTH: 0.532466
G3 X123.546 Y141.349 I5.856 J-3.958 E.00643
; LINE_WIDTH: 0.558527
G1 X123.39 Y141.072 E.0056
; LINE_WIDTH: 0.586493
G1 X123.234 Y140.796 E.00589
; WIPE_START
G1 X123.39 Y141.072 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X127.884 Y130.543 Z6.32 F30000
G1 X133.804 Y116.673 Z6.32
G1 Z5.72
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.420988
G1 F9000
M204 S4000
G1 X135.138 Y115.338 E.02485
M204 S10000
G1 X134.865 Y115.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521114
G1 F12600
M204 S4000
G1 X134.9 Y114.813 E.00529
; LINE_WIDTH: 0.478325
G2 X134.937 Y114.469 I-6.312 J-.849 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y114.153 E.00435
; LINE_WIDTH: 0.39153
G2 X134.971 Y113.164 I-17.728 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y112.847 E.00399
; LINE_WIDTH: 0.439585
G2 X134.935 Y112.507 I-6.289 J.182 E.00469
; LINE_WIDTH: 0.4799
G1 X134.9 Y112.187 E.00486
; LINE_WIDTH: 0.521132
G1 X134.865 Y111.867 E.00529
M204 S10000
G1 X134.639 Y111.471 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G1 X134.954 Y111.437 E.00417
G1 X134.954 Y109.448 E.02611
G3 X133.392 Y108.936 I1.343 J-6.733 E.02164
G1 X133.195 Y109.201 E.00433
G3 X134.619 Y111.414 I-4.362 J4.371 E.03482
M204 S10000
G1 X134.47 Y109.805 F30000
; LINE_WIDTH: 0.664828
G1 F9000
M204 S4000
G2 X134.48 Y109.927 I-.038 J.065 E.00693
; WIPE_START
G1 X134.47 Y109.945 E-.02309
G1 X134.389 Y109.945 E-.08923
G1 X134.348 Y109.875 E-.08923
G1 X134.389 Y109.805 E-.08923
G1 X134.47 Y109.805 E-.08922
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.945 Y105.298 Z6.32 F30000
G1 X121.618 Y104.302 Z6.32
G1 Z5.72
G1 E.4 F1800
; LINE_WIDTH: 0.420988
G1 F9000
M204 S4000
G1 X120.983 Y104.937 E.01182
G1 X120.983 Y105.508 E.00752
G1 X122.008 Y104.483 E.01908
G1 X122.579 Y104.483 E.00752
G1 X120.983 Y106.079 E.02971
G1 X120.983 Y106.65 E.00752
G1 X123.15 Y104.483 E.04034
G1 X123.721 Y104.483 E.00752
G1 X120.983 Y107.221 E.05097
G1 X120.983 Y107.792 E.00752
G1 X124.292 Y104.483 E.0616
G1 X124.863 Y104.483 E.00752
G1 X120.983 Y108.363 E.07223
G1 X120.983 Y108.934 E.00752
G1 X125.434 Y104.483 E.08286
G1 X126.005 Y104.483 E.00752
G1 X120.983 Y109.505 E.09349
G1 X120.983 Y110.077 E.00752
G1 X126.577 Y104.483 E.10412
G1 X127.148 Y104.483 E.00752
G1 X120.983 Y110.648 E.11475
G1 X120.983 Y111.219 E.00752
G1 X127.719 Y104.483 E.12539
G1 X128.29 Y104.483 E.00752
G1 X120.983 Y111.79 E.13602
G1 X120.983 Y112.361 E.00752
G1 X128.861 Y104.483 E.14665
G1 X129.432 Y104.483 E.00752
G1 X120.802 Y113.113 E.16065
; CHANGE_LAYER
; Z_HEIGHT: 5.8
; LAYER_HEIGHT: 0.0800004
; WIPE_START
G1 F9000
G1 X122.216 Y111.699 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 71/105
; update layer progress
M73 L71
M991 S0 P70 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z6.32 I-1.824 J.083 P1  F30000
G1 X123.398 Y137.58 Z6.32
G1 Z5.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.53 Y136.995 E.00846
G3 X128.342 Y132.904 I5.421 J1.501 E.09461
G1 X128.419 Y132.9 E.00109
G1 X128.95 Y132.871 E.00751
G3 X123.391 Y137.639 I0 J5.625 E.38607
M204 S250
G1 X123.812 Y137.658 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.387 Y133.32 I5.138 J.839 E.08891
G1 X128.442 Y133.317 E.00072
G1 X128.95 Y133.29 E.00669
G3 X123.802 Y137.717 I0 J5.206 E.33242
; WIPE_START
M204 S4000
G1 X123.93 Y137.106 E-.11853
G1 X124.11 Y136.571 E-.10719
G1 X124.347 Y136.059 E-.10718
G1 X124.475 Y135.847 E-.0471
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.895 Y124.413 Z6.4 F30000
G1 X123.33 Y113.285 Z6.4
G1 Z5.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.334 Y113.195 E.00127
G3 X128.342 Y107.904 I5.617 J.3 E.11181
G1 X128.419 Y107.9 E.00109
G1 X128.95 Y107.871 E.00751
G3 X123.334 Y113.805 I0 J5.625 E.36958
G1 X123.33 Y113.345 E.00648
M204 S250
G1 X123.748 Y113.285 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.751 Y113.218 E.00088
G3 X128.387 Y108.32 I5.199 J.278 E.09632
G1 X128.442 Y108.317 E.00072
G1 X128.95 Y108.29 E.00669
G3 X123.752 Y113.782 I0 J5.206 E.31839
G1 X123.748 Y113.345 E.00573
; WIPE_START
M204 S4000
G1 X123.751 Y113.218 E-.02416
G1 X123.809 Y112.657 E-.10716
G1 X123.93 Y112.106 E-.10717
G1 X124.11 Y111.571 E-.10721
G1 X124.186 Y111.408 E-.03429
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z6.4 F30000
G1 Z5.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.411 Y104.128 E.13802
G1 X130.494 Y104.669 E.00773
G2 X135.313 Y109.085 I5.504 J-1.169 E.09838
M204 S250
G1 X135.456 Y108.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.532 J-5.169 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.506 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.817 Y104.023 E.00412
G2 X135.396 Y108.669 I5.171 J-.517 E.0926
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.075
G1 X135.79 Y110.305 E-.305
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.945 Y108.837 Z6.4 F30000
G1 Z5.8
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.578806
G1 F12600
M204 S4000
G3 X132.018 Y108.169 I193.267 J-269.009 E.02091
M204 S10000
G1 X130.511 Y105.371 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.421308
G1 F9000
M204 S4000
G1 X129.623 Y104.483 E.01655
G1 X129.051 Y104.483 E.00753
G1 X130.565 Y105.997 E.0282
G2 X131.849 Y107.801 I5.175 J-2.325 E.02936
G1 X131.827 Y107.831 E.00049
G1 X128.48 Y104.483 E.06237
G1 X127.908 Y104.483 E.00753
G1 X131.529 Y108.104 E.06745
G1 X130.861 Y107.829 E.00951
G1 X130.614 Y107.76 E.00338
G1 X127.337 Y104.483 E.06106
G1 X126.765 Y104.483 E.00753
G1 X129.879 Y107.597 E.05801
G2 X129.242 Y107.532 I-.619 J2.896 E.00845
G1 X126.194 Y104.483 E.05679
G1 X125.622 Y104.483 E.00753
G1 X128.67 Y107.531 E.05678
G2 X128.149 Y107.582 I.004 J2.725 E.0069
G1 X125.05 Y104.483 E.05773
G1 X124.479 Y104.483 E.00753
G1 X127.654 Y107.658 E.05916
G1 X127.207 Y107.782 E.00612
G1 X123.907 Y104.483 E.06147
G1 X123.336 Y104.483 E.00753
G1 X126.784 Y107.931 E.06423
G2 X126.38 Y108.099 I.572 J1.938 E.00577
G1 X122.764 Y104.483 E.06737
G1 X122.193 Y104.483 E.00753
G1 X126.007 Y108.297 E.07106
G2 X125.654 Y108.516 I.828 J1.733 E.00548
G1 X121.621 Y104.483 E.07513
G1 X121.05 Y104.483 E.00753
G1 X125.315 Y108.748 E.07946
G1 X125.006 Y109.01 E.00534
G1 X120.983 Y104.988 E.07494
G1 X120.983 Y105.559 E.00753
G1 X124.711 Y109.287 E.06944
G1 X124.432 Y109.58 E.00533
G1 X120.983 Y106.131 E.06426
G1 X120.983 Y106.702 E.00753
G1 X124.181 Y109.9 E.05958
G2 X123.942 Y110.233 I1.412 J1.264 E.00541
G1 X120.983 Y107.274 E.05513
G1 X120.983 Y107.845 E.00753
G1 X123.727 Y110.59 E.05113
G2 X123.537 Y110.97 I1.653 J1.068 E.00562
G1 X120.983 Y108.417 E.04757
G1 X120.983 Y108.988 E.00753
G1 X123.363 Y111.368 E.04434
G1 X123.219 Y111.796 E.00594
G1 X120.983 Y109.56 E.04166
G1 X120.983 Y110.131 E.00753
G1 X123.106 Y112.254 E.03955
G2 X123.022 Y112.742 I2.202 J.63 E.00653
G1 X120.983 Y110.703 E.03799
G1 X120.983 Y111.275 E.00753
G1 X122.975 Y113.266 E.03711
G1 X122.976 Y113.84 E.00755
G1 X120.983 Y111.846 E.03714
G1 X120.983 Y112.418 E.00753
G1 X123.048 Y114.483 E.03847
G1 X123.184 Y115.101 E.00834
G1 X123.23 Y115.236 E.00188
G1 X120.983 Y112.989 E.04186
G1 X120.983 Y113.561 E.00753
G1 X123.61 Y116.187 E.04893
G1 X123.663 Y116.303 E.00168
G2 X126.258 Y118.836 I5.245 J-2.778 E.04855
G1 X135.017 Y127.595 E.16317
G1 X135.017 Y127.023 E.00753
G1 X127.213 Y119.219 E.14539
G2 X127.958 Y119.393 I1.17 J-3.339 E.0101
M73 P87 R3
G1 X135.017 Y126.452 E.13151
G1 X135.017 Y125.88 E.00753
G1 X128.602 Y119.465 E.11951
G2 X129.18 Y119.472 I.318 J-2.654 E.00763
G1 X135.017 Y125.309 E.10874
G1 X135.017 Y124.737 E.00753
G1 X129.711 Y119.431 E.09886
G1 X130.202 Y119.35 E.00655
G1 X135.017 Y124.166 E.08971
G1 X135.017 Y123.594 E.00753
G1 X130.652 Y119.229 E.08132
G2 X131.079 Y119.084 I-.452 J-2.033 E.00595
G1 X135.017 Y123.023 E.07337
G1 X135.017 Y122.451 E.00753
G1 X131.485 Y118.919 E.06579
G1 X131.859 Y118.721 E.00557
G1 X135.017 Y121.88 E.05884
G1 X135.017 Y121.308 E.00753
G1 X132.215 Y118.506 E.0522
G1 X132.556 Y118.275 E.00542
G1 X135.017 Y120.736 E.04585
G1 X135.017 Y120.165 E.00753
G1 X132.866 Y118.014 E.04007
G2 X133.164 Y117.741 I-1.107 J-1.506 E.00534
G1 X135.017 Y119.593 E.03452
G1 X135.017 Y119.022 E.00753
G1 X133.442 Y117.447 E.02934
G2 X133.697 Y117.13 I-1.331 J-1.33 E.00537
G1 X135.017 Y118.45 E.02459
G1 X135.017 Y117.879 E.00753
G1 X133.938 Y116.8 E.02009
G1 X134.153 Y116.443 E.00549
G1 X135.017 Y117.307 E.01609
G1 X135.017 Y116.736 E.00753
G1 X134.347 Y116.066 E.01248
G2 X134.524 Y115.671 I-1.722 J-1.01 E.00571
G1 X135.017 Y116.164 E.00918
G1 X135.017 Y115.593 E.00753
G1 X134.717 Y115.292 E.0056
M204 S10000
G1 X134.865 Y115.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521114
G1 F12600
M204 S4000
G1 X134.9 Y114.813 E.00529
; LINE_WIDTH: 0.478339
G2 X134.937 Y114.469 I-6.325 J-.85 E.0052
; LINE_WIDTH: 0.438251
G1 X134.954 Y114.153 E.00435
; LINE_WIDTH: 0.391532
G2 X134.971 Y113.164 I-17.72 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y112.847 E.004
; LINE_WIDTH: 0.439586
G2 X134.935 Y112.507 I-6.296 J.183 E.00469
; LINE_WIDTH: 0.479918
G1 X134.9 Y112.187 E.00486
; LINE_WIDTH: 0.521138
G1 X134.865 Y111.867 E.00529
M204 S10000
G1 X134.628 Y111.472 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G1 X134.954 Y111.437 E.00431
G1 X134.954 Y109.448 E.02611
G3 X133.392 Y108.936 I1.354 J-6.77 E.02164
G1 X133.195 Y109.201 E.00433
G3 X134.605 Y111.417 I-4.237 J4.253 E.03477
M204 S10000
G1 X134.469 Y109.804 F30000
; LINE_WIDTH: 0.665248
G1 F9000
M204 S4000
G2 X134.48 Y109.926 I-.038 J.065 E.00694
M204 S10000
G1 X135.198 Y128.348 F30000
; LINE_WIDTH: 0.421308
G1 F9000
M204 S4000
G1 X120.983 Y114.132 E.26483
G1 X120.983 Y114.704 E.00753
G1 X135.017 Y128.738 E.26145
G1 X135.017 Y129.31 E.00753
G1 X120.983 Y115.275 E.26145
G1 X120.983 Y115.847 E.00753
G1 X135.017 Y129.881 E.26145
G1 X135.017 Y130.453 E.00753
G1 X120.983 Y116.418 E.26145
G1 X120.983 Y116.99 E.00753
G1 X135.017 Y131.024 E.26145
G1 X135.017 Y131.596 E.00753
G1 X120.983 Y117.561 E.26145
G1 X120.983 Y118.133 E.00753
G1 X135.017 Y132.167 E.26145
G1 X135.017 Y132.739 E.00753
G1 X120.983 Y118.705 E.26145
G1 X120.983 Y119.276 E.00753
G1 X135.017 Y133.31 E.26145
G1 X135.017 Y133.882 E.00753
G1 X120.983 Y119.848 E.26145
G1 X120.983 Y120.419 E.00753
G1 X135.017 Y134.453 E.26145
G1 X135.017 Y135.025 E.00753
G1 X120.983 Y120.991 E.26145
G1 X120.983 Y121.562 E.00753
G1 X135.017 Y135.597 E.26145
G1 X135.017 Y136.168 E.00753
G1 X120.983 Y122.134 E.26145
G1 X120.983 Y122.705 E.00753
G1 X131.269 Y132.991 E.19162
G2 X130.41 Y132.704 I-1.753 J3.806 E.01196
G1 X120.983 Y123.277 E.17561
G1 X120.983 Y123.848 E.00753
G1 X129.702 Y132.568 E.16244
G2 X129.086 Y132.523 I-.515 J2.811 E.00816
G1 X120.983 Y124.42 E.15096
G1 X120.983 Y124.991 E.00753
G1 X128.53 Y132.538 E.1406
G2 X128.021 Y132.601 I.071 J2.671 E.00676
G1 X120.983 Y125.563 E.13112
G1 X120.983 Y126.135 E.00753
G1 X127.539 Y132.69 E.12213
G1 X127.091 Y132.815 E.00612
G1 X120.983 Y126.706 E.1138
G1 X120.983 Y127.278 E.00753
G1 X126.678 Y132.973 E.1061
G2 X126.284 Y133.15 I.618 J1.901 E.00571
G1 X120.983 Y127.849 E.09876
G1 X120.983 Y128.421 E.00753
G1 X125.91 Y133.348 E.0918
G2 X125.566 Y133.575 I.871 J1.698 E.00545
G1 X120.983 Y128.992 E.08538
G1 X120.983 Y129.564 E.00753
G1 X125.235 Y133.816 E.07921
G1 X124.926 Y134.078 E.00534
G1 X120.983 Y130.135 E.07345
G1 X120.983 Y130.707 E.00753
G1 X124.639 Y134.363 E.0681
G2 X124.364 Y134.659 I1.227 J1.412 E.00534
G1 X120.983 Y131.278 E.06299
G1 X120.983 Y131.85 E.00753
G1 X124.117 Y134.984 E.05839
G2 X123.887 Y135.325 I1.455 J1.23 E.00543
G1 X120.983 Y132.421 E.0541
G1 X120.983 Y132.993 E.00753
G1 X123.672 Y135.682 E.0501
G2 X123.49 Y136.072 I1.693 J1.03 E.00567
G1 X120.985 Y133.567 E.04665
G1 X121.004 Y134.157 E.00778
G1 X123.326 Y136.479 E.04325
G2 X123.182 Y136.907 I1.878 J.867 E.00596
G1 X121.048 Y134.773 E.03976
G2 X121.119 Y135.415 I5.144 J-.242 E.00852
G1 X123.079 Y137.376 E.03652
G2 X123.007 Y137.875 I2.264 J.58 E.00666
G1 X121.227 Y136.094 E.03318
G2 X121.388 Y136.828 I5.904 J-.918 E.0099
G1 X122.975 Y138.414 E.02955
G2 X122.995 Y139.005 I2.728 J.205 E.00781
G1 X121.608 Y137.619 E.02584
G2 X121.909 Y138.491 I6.83 J-1.87 E.01217
G1 X123.09 Y139.672 E.022
G2 X123.273 Y140.366 I3.28 J-.497 E.00947
G1 X123.234 Y140.388 E.0006
G1 X121.972 Y139.126 E.02351
M204 S10000
G1 X123.234 Y140.796 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.586489
G1 F12600
M204 S4000
G1 X123.39 Y141.072 E.00589
; LINE_WIDTH: 0.558513
G1 X123.546 Y141.349 E.0056
; LINE_WIDTH: 0.532466
G2 X123.752 Y141.672 I6.084 J-3.649 E.00643
; LINE_WIDTH: 0.491038
G2 X124.774 Y142.928 I6.799 J-4.482 E.02505
G1 X124.865 Y143.018 E.00197
; LINE_WIDTH: 0.5406
G1 X125.237 Y143.361 E.00864
; LINE_WIDTH: 0.581724
G2 X125.629 Y143.686 I6.221 J-7.106 E.00937
M204 S10000
G1 X133.285 Y144.873 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.535928
G1 F9000
M204 S4000
G3 X132.281 Y145.458 I-3.828 J-5.418 E.01967
G2 X133.285 Y145.659 I2.069 J-7.721 E.01733
G1 X133.285 Y144.933 E.01227
M204 S10000
G1 X133.746 Y143.935 F30000
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G3 X130.77 Y145.516 I-4.881 J-5.597 E.04464
G2 X133.746 Y146.177 I4.237 J-12.05 E.04013
G1 X133.746 Y143.995 E.02865
M204 S10000
G1 X134.149 Y142.963 F30000
G1 F9000
M204 S4000
G3 X129.283 Y145.336 I-5.178 J-4.442 E.07309
G2 X134.149 Y146.619 I5.713 J-11.794 E.06648
G1 X134.149 Y143.023 E.04723
M204 S10000
G1 X134.552 Y141.684 F30000
G1 F9000
M204 S4000
G3 X127.531 Y144.795 I-5.627 J-3.223 E.1079
G2 X134.552 Y147.033 I7.396 J-11.072 E.09803
G1 X134.552 Y141.744 E.06944
M204 S10000
G1 X134.639 Y140.529 F30000
; LINE_WIDTH: 0.419497
G1 F9000
M204 S4000
G1 X134.298 Y141.323 E.01133
G3 X126.069 Y143.8 I-5.335 J-2.816 E.12543
G1 X125.865 Y144.047 E.0042
G2 X134.954 Y147.445 I9.142 J-10.6 E.12995
G1 X134.954 Y140.563 E.09024
G1 X134.698 Y140.535 E.00338
M204 S10000
G1 X134.865 Y140.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521115
G1 F12600
M204 S4000
G1 X134.9 Y139.813 E.00529
; LINE_WIDTH: 0.478339
G2 X134.937 Y139.469 I-6.324 J-.85 E.0052
; LINE_WIDTH: 0.438251
G1 X134.954 Y139.153 E.00435
; LINE_WIDTH: 0.391532
G2 X134.971 Y138.164 I-17.719 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y137.847 E.004
; LINE_WIDTH: 0.439585
G2 X134.935 Y137.507 I-6.288 J.182 E.00469
; LINE_WIDTH: 0.47991
G1 X134.9 Y137.187 E.00486
; LINE_WIDTH: 0.521122
G1 X134.865 Y136.867 E.00529
M204 S10000
G1 X134.959 Y136.682 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.421308
G1 F9000
M204 S4000
G1 X134.092 Y135.815 E.01615
; CHANGE_LAYER
; Z_HEIGHT: 5.88
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X134.959 Y136.682 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 72/105
; update layer progress
M73 L72
M991 S0 P71 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z6.4 I-.142 J-1.82 P1  F30000
G1 X123.398 Y137.581 Z6.4
G1 Z5.88
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.528 Y136.994 E.00847
G3 X128.342 Y132.904 I5.422 J1.504 E.09462
G1 X128.405 Y132.901 E.00089
G3 X127.74 Y143.997 I.546 J5.601 E.27432
G1 X127.68 Y143.98 E.00089
G3 X123.389 Y137.64 I1.27 J-5.482 E.11878
M204 S250
G1 X123.809 Y137.657 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.387 Y133.32 I5.141 J.842 E.08893
G1 X128.427 Y133.318 E.00053
G1 X128.95 Y133.29 E.00688
G3 X123.8 Y137.716 I0 J5.209 E.33264
; WIPE_START
M204 S4000
G1 X123.93 Y137.106 E-.11856
G1 X124.11 Y136.571 E-.10719
G1 X124.347 Y136.059 E-.10719
G1 X124.475 Y135.847 E-.04707
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.895 Y124.413 Z6.48 F30000
G1 X123.33 Y113.284 Z6.48
G1 Z5.88
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.331 Y113.195 E.00125
G3 X128.342 Y107.904 I5.619 J.303 E.11182
G1 X128.405 Y107.901 E.00089
G1 X128.95 Y107.871 E.00771
G3 X123.331 Y113.805 I0 J5.627 E.36979
G1 X123.33 Y113.344 E.0065
M204 S250
G1 X123.748 Y113.284 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.749 Y113.218 E.00087
G3 X128.387 Y108.32 I5.202 J.281 E.09634
G1 X128.427 Y108.318 E.00053
G1 X128.95 Y108.29 E.00688
G3 X123.749 Y113.782 I0 J5.209 E.3186
G1 X123.748 Y113.344 E.00575
; WIPE_START
M204 S4000
G1 X123.749 Y113.218 E-.024
G1 X123.809 Y112.657 E-.10718
G1 X123.93 Y112.106 E-.10719
G1 X124.11 Y111.572 E-.10717
G1 X124.186 Y111.407 E-.03446
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z6.48 F30000
G1 Z5.88
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.352 J-14.389 E.32383
G1 X120.628 Y104.128 E.41424
G1 X130.41 Y104.128 E.13801
G1 X130.494 Y104.669 E.00773
G2 X135.313 Y109.085 I5.503 J-1.169 E.09838
M204 S250
G1 X135.456 Y108.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.533 J-5.17 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.505 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.818 Y104.03 E.00421
G2 X135.396 Y108.669 I5.171 J-.525 E.0925
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.075
G1 X135.79 Y110.305 E-.305
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.945 Y108.837 Z6.48 F30000
G1 Z5.88
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.578829
G1 F12600
M204 S4000
G3 X132.018 Y108.169 I198.855 J-276.77 E.02092
M204 S10000
G1 X131.39 Y108.235 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.420988
G1 F9000
M204 S4000
G1 X131.837 Y107.789 E.00832
G1 X131.552 Y107.503 E.00532
G1 X131.122 Y107.933 E.008
G2 X130.699 Y107.784 I-.895 J1.866 E.00591
G1 X131.296 Y107.187 E.01111
G3 X131.055 Y106.858 I1.448 J-1.313 E.00539
G1 X130.252 Y107.66 E.01494
G1 X129.763 Y107.578 E.00653
G1 X130.83 Y106.511 E.01986
G3 X130.635 Y106.135 I1.693 J-1.113 E.00559
G1 X129.239 Y107.531 E.026
G2 X128.668 Y107.531 I-.287 J2.624 E.00753
G1 X130.459 Y105.74 E.03333
G3 X130.302 Y105.326 I1.897 J-.953 E.00584
G1 X128.029 Y107.599 E.04232
G2 X127.3 Y107.756 I.297 J3.14 E.00983
G1 X130.182 Y104.875 E.05363
G3 X130.106 Y104.483 I1.782 J-.548 E.00527
G1 X130.003 Y104.483 E.00135
G1 X126.394 Y108.092 E.06718
G2 X123.663 Y110.697 I2.544 J5.4 E.05054
G1 X123.555 Y110.931 E.0034
G1 X120.983 Y113.503 E.04788
G1 X120.983 Y114.074 E.00752
G1 X123.197 Y111.86 E.04122
G1 X123.039 Y112.589 E.00983
G1 X120.983 Y114.645 E.03827
G1 X120.983 Y115.216 E.00752
G1 X122.975 Y113.224 E.03708
G1 X122.975 Y113.795 E.00752
G1 X120.983 Y115.787 E.03708
G1 X120.983 Y116.358 E.00752
G1 X123.028 Y114.313 E.03807
G2 X123.117 Y114.795 I2.261 J-.168 E.00647
G1 X120.983 Y116.93 E.03972
G1 X120.983 Y117.501 E.00752
G1 X123.234 Y115.249 E.04191
G1 X123.378 Y115.677 E.00593
G1 X120.983 Y118.072 E.04459
G1 X120.983 Y118.643 E.00752
G1 X123.555 Y116.07 E.04789
G2 X123.75 Y116.447 I1.831 J-.706 E.00559
G1 X120.983 Y119.214 E.0515
G1 X120.983 Y119.785 E.00752
G1 X123.964 Y116.804 E.0555
G2 X124.206 Y117.133 I1.634 J-.946 E.00539
G1 X120.983 Y120.356 E.06
G1 X120.983 Y120.927 E.00752
G1 X124.461 Y117.449 E.06474
G1 X124.738 Y117.743 E.00532
G1 X120.983 Y121.498 E.06991
G1 X120.983 Y122.069 E.00752
G1 X125.036 Y118.016 E.07546
G2 X125.347 Y118.276 I1.351 J-1.294 E.00535
G1 X120.983 Y122.64 E.08124
G1 X120.983 Y123.212 E.00752
G1 X125.687 Y118.507 E.08757
G2 X126.043 Y118.722 I1.167 J-1.53 E.00549
G1 X120.983 Y123.783 E.0942
G1 X120.983 Y124.354 E.00752
G1 X126.417 Y118.92 E.10115
G2 X126.823 Y119.085 I.96 J-1.785 E.00578
G1 X120.983 Y124.925 E.10871
G1 X120.983 Y125.496 E.00752
G1 X127.249 Y119.229 E.11665
G2 X127.7 Y119.35 I.781 J-2.011 E.00615
G1 X120.983 Y126.067 E.12503
G1 X120.983 Y126.638 E.00752
G1 X128.19 Y119.431 E.13416
G2 X128.72 Y119.472 I.454 J-2.414 E.00701
G1 X120.983 Y127.209 E.14403
G1 X120.983 Y127.78 E.00752
M73 P88 R3
G1 X129.298 Y119.465 E.15478
G2 X129.941 Y119.393 I-.012 J-2.997 E.00854
G1 X120.983 Y128.351 E.16676
G1 X120.983 Y128.922 E.00752
G1 X130.685 Y119.22 E.18061
G1 X130.861 Y119.171 E.0024
G1 X131.463 Y118.931 E.00853
G1 X131.638 Y118.839 E.0026
G1 X120.983 Y129.493 E.19834
G1 X120.983 Y130.065 E.00752
G1 X135.017 Y116.03 E.26124
G1 X135.017 Y116.601 E.00752
G1 X120.983 Y130.636 E.26124
G1 X120.983 Y131.207 E.00752
G1 X135.017 Y117.172 E.26124
G1 X135.017 Y117.744 E.00752
G1 X120.983 Y131.778 E.26124
G1 X120.983 Y132.349 E.00752
G1 X135.017 Y118.315 E.26124
G1 X135.017 Y118.886 E.00752
G1 X120.983 Y132.92 E.26124
G2 X120.983 Y133.491 I9.229 J.282 E.00752
G1 X135.017 Y119.457 E.26124
G1 X135.017 Y120.028 E.00752
G1 X121 Y134.045 E.26091
G2 X121.03 Y134.586 I4.317 J.032 E.00714
G1 X135.017 Y120.599 E.26036
G1 X135.017 Y121.17 E.00752
G1 X121.08 Y135.107 E.25944
G2 X121.15 Y135.609 I4.019 J-.305 E.00667
G1 X135.017 Y121.741 E.25814
G1 X135.017 Y122.312 E.00752
G1 X121.228 Y136.102 E.25668
G2 X121.331 Y136.57 I3.769 J-.584 E.00631
G1 X135.017 Y122.883 E.25477
G1 X135.017 Y123.454 E.00752
G1 X121.291 Y137.18 E.2555
M204 S10000
G1 X122.823 Y140.788 F30000
G1 F9000
M204 S4000
G1 X123.266 Y140.345 E.00825
G3 X123.14 Y139.9 I1.981 J-.803 E.0061
G1 X122.743 Y140.297 E.00738
G3 X122.548 Y139.921 I2.894 J-1.741 E.00558
G1 X123.041 Y139.429 E.00917
G1 X122.985 Y138.914 E.00682
G1 X122.355 Y139.543 E.01171
G3 X122.179 Y139.148 I3.046 J-1.599 E.00569
G1 X122.975 Y138.352 E.01481
G3 X123.023 Y137.733 I2.87 J-.088 E.00819
G1 X122.006 Y138.749 E.01892
G3 X121.851 Y138.334 I3.305 J-1.471 E.00585
G1 X123.155 Y137.029 E.02428
G1 X123.184 Y136.899 E.00176
G1 X123.445 Y136.169 E.0102
G1 X121.699 Y137.914 E.03249
G3 X121.566 Y137.476 I3.332 J-1.253 E.00603
G1 X135.017 Y124.026 E.25038
G1 X135.017 Y124.597 E.00752
G1 X126.616 Y132.998 E.15638
G3 X127.477 Y132.707 I1.764 J3.812 E.01199
G1 X135.017 Y125.168 E.14035
G1 X135.017 Y125.739 E.00752
G1 X128.18 Y132.576 E.12727
G3 X128.803 Y132.524 I.578 J3.137 E.00825
G1 X135.017 Y126.31 E.11567
G1 X135.017 Y126.881 E.00752
G1 X129.36 Y132.538 E.1053
G3 X129.873 Y132.596 I-.011 J2.389 E.00681
G1 X135.017 Y127.452 E.09575
G1 X135.017 Y128.023 E.00752
G1 X130.353 Y132.688 E.08683
G1 X130.8 Y132.812 E.00611
G1 X135.017 Y128.594 E.07851
G1 X135.017 Y129.165 E.00752
G1 X131.213 Y132.969 E.07081
G3 X131.608 Y133.146 I-.613 J1.902 E.0057
G1 X135.017 Y129.736 E.06346
G1 X135.017 Y130.307 E.00752
G1 X131.981 Y133.343 E.05651
G3 X132.326 Y133.569 I-.867 J1.701 E.00544
G1 X135.017 Y130.879 E.05009
G1 X135.017 Y131.45 E.00752
G1 X132.658 Y133.809 E.04392
G1 X132.967 Y134.071 E.00533
G1 X135.017 Y132.021 E.03817
G1 X135.017 Y132.592 E.00752
G1 X133.254 Y134.355 E.03281
G3 X133.53 Y134.65 I-1.222 J1.415 E.00533
G1 X135.017 Y133.163 E.02768
G1 X135.017 Y133.734 E.00752
G1 X133.777 Y134.975 E.02309
G3 X134.008 Y135.315 I-1.449 J1.233 E.00542
G1 X135.017 Y134.305 E.01879
G1 X135.017 Y134.876 E.00752
G1 X134.222 Y135.671 E.0148
G3 X134.405 Y136.059 I-1.691 J1.035 E.00566
G1 X135.017 Y135.447 E.01139
G1 X135.017 Y136.018 E.00752
G1 X134.427 Y136.608 E.01098
M204 S10000
G1 X134.865 Y136.867 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521118
G1 F12600
M204 S4000
G1 X134.9 Y137.187 E.00529
; LINE_WIDTH: 0.479898
G1 X134.935 Y137.507 E.00486
; LINE_WIDTH: 0.43957
G3 X134.954 Y137.847 I-6.277 J.523 E.00469
; LINE_WIDTH: 0.403913
G1 X134.971 Y138.164 E.00399
; LINE_WIDTH: 0.391529
G3 X134.954 Y139.153 I-17.745 J.187 E.01208
; LINE_WIDTH: 0.438236
G1 X134.937 Y139.469 E.00435
; LINE_WIDTH: 0.478326
G3 X134.9 Y139.813 I-6.36 J-.506 E.0052
; LINE_WIDTH: 0.521115
G1 X134.865 Y140.133 E.00529
M204 S10000
G1 X133.285 Y144.873 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.535928
G1 F9000
M204 S4000
G3 X132.281 Y145.458 I-3.83 J-5.421 E.01967
G2 X133.285 Y145.659 I2.068 J-7.721 E.01733
G1 X133.285 Y144.933 E.01227
M204 S10000
G1 X133.746 Y143.935 F30000
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G3 X130.77 Y145.516 I-4.881 J-5.597 E.04464
G2 X133.746 Y146.177 I4.237 J-12.05 E.04013
G1 X133.746 Y143.995 E.02865
M204 S10000
G1 X134.149 Y142.963 F30000
G1 F9000
M204 S4000
G3 X129.283 Y145.336 I-5.178 J-4.441 E.07309
G2 X134.149 Y146.619 I5.713 J-11.794 E.06648
G1 X134.149 Y143.023 E.04723
M204 S10000
G1 X134.552 Y141.684 F30000
G1 F9000
M204 S4000
G3 X127.531 Y144.795 I-5.627 J-3.223 E.1079
G2 X134.552 Y147.033 I7.395 J-11.067 E.09803
G1 X134.552 Y141.744 E.06944
M204 S10000
G1 X134.639 Y140.529 F30000
; LINE_WIDTH: 0.419497
G1 F9000
M204 S4000
G1 X134.298 Y141.323 E.01133
G3 X126.069 Y143.8 I-5.335 J-2.816 E.12543
G1 X125.865 Y144.047 E.0042
G2 X134.954 Y147.445 I9.142 J-10.6 E.12995
G1 X134.954 Y140.563 E.09024
G1 X134.698 Y140.535 E.00338
; WIPE_START
G1 X134.954 Y140.563 E-.04896
G1 X134.954 Y142.306 E-.33104
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.629 Y143.686 Z6.48 F30000
G1 Z5.88
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.581731
G1 F12600
M204 S4000
G3 X125.237 Y143.361 I5.767 J-7.356 E.00937
; LINE_WIDTH: 0.540616
G1 X124.865 Y143.018 E.00864
; LINE_WIDTH: 0.491035
G1 X124.774 Y142.928 E.00197
G3 X123.752 Y141.672 I5.778 J-5.739 E.02505
; LINE_WIDTH: 0.532466
G3 X123.546 Y141.349 I5.88 J-3.974 E.00643
; LINE_WIDTH: 0.558516
G1 X123.39 Y141.073 E.0056
; LINE_WIDTH: 0.586486
G1 X123.234 Y140.796 E.00589
; WIPE_START
G1 X123.39 Y141.073 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X127.884 Y130.543 Z6.48 F30000
G1 X133.804 Y116.673 Z6.48
G1 Z5.88
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.420988
G1 F9000
M204 S4000
G1 X135.138 Y115.338 E.02485
M204 S10000
G1 X134.865 Y115.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521115
G1 F12600
M204 S4000
G1 X134.9 Y114.813 E.00529
; LINE_WIDTH: 0.478326
G2 X134.937 Y114.469 I-6.34 J-.852 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y114.153 E.00435
; LINE_WIDTH: 0.391529
G2 X134.971 Y113.164 I-17.727 J-.802 E.01208
; LINE_WIDTH: 0.403913
G1 X134.954 Y112.847 E.00399
; LINE_WIDTH: 0.43957
G2 X134.935 Y112.507 I-6.297 J.183 E.00469
; LINE_WIDTH: 0.479898
G1 X134.9 Y112.187 E.00486
; LINE_WIDTH: 0.521118
G1 X134.865 Y111.867 E.00529
M204 S10000
G1 X134.639 Y111.471 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G1 X134.954 Y111.437 E.00417
G1 X134.954 Y109.448 E.02611
G3 X133.392 Y108.936 I1.35 J-6.756 E.02164
G1 X133.195 Y109.201 E.00433
G3 X134.619 Y111.414 I-4.362 J4.371 E.03482
M204 S10000
G1 X134.47 Y109.804 F30000
; LINE_WIDTH: 0.665008
G1 F9000
M204 S4000
G2 X134.48 Y109.926 I-.038 J.065 E.00693
; WIPE_START
G1 X134.47 Y109.945 E-.0231
G1 X134.389 Y109.945 E-.08922
G1 X134.348 Y109.874 E-.08922
G1 X134.389 Y109.804 E-.08922
G1 X134.47 Y109.804 E-.08922
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.945 Y105.298 Z6.48 F30000
G1 X121.618 Y104.302 Z6.48
G1 Z5.88
G1 E.4 F1800
; LINE_WIDTH: 0.420988
G1 F9000
M204 S4000
G1 X120.983 Y104.937 E.01182
G1 X120.983 Y105.508 E.00752
G1 X122.008 Y104.483 E.01908
G1 X122.579 Y104.483 E.00752
G1 X120.983 Y106.079 E.02971
G1 X120.983 Y106.65 E.00752
G1 X123.15 Y104.483 E.04034
G1 X123.721 Y104.483 E.00752
G1 X120.983 Y107.221 E.05097
G1 X120.983 Y107.792 E.00752
G1 X124.292 Y104.483 E.0616
G1 X124.863 Y104.483 E.00752
G1 X120.983 Y108.363 E.07223
G1 X120.983 Y108.934 E.00752
G1 X125.434 Y104.483 E.08286
G1 X126.005 Y104.483 E.00752
G1 X120.983 Y109.505 E.09349
G1 X120.983 Y110.077 E.00752
G1 X126.577 Y104.483 E.10412
G1 X127.148 Y104.483 E.00752
G1 X120.983 Y110.648 E.11475
G1 X120.983 Y111.219 E.00752
G1 X127.719 Y104.483 E.12538
G1 X128.29 Y104.483 E.00752
G1 X120.983 Y111.79 E.13602
G1 X120.983 Y112.361 E.00752
G1 X128.861 Y104.483 E.14665
G1 X129.432 Y104.483 E.00752
G1 X120.802 Y113.113 E.16065
; CHANGE_LAYER
; Z_HEIGHT: 5.96
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X122.216 Y111.699 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 73/105
; update layer progress
M73 L73
M991 S0 P72 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z6.48 I-1.824 J.083 P1  F30000
G1 X123.397 Y137.582 Z6.48
G1 Z5.96
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.532 Y136.996 E.00849
G3 X128.357 Y132.903 I5.422 J1.502 E.09479
G3 X129.559 Y132.904 I.597 J5.525 E.01699
G3 X123.394 Y137.64 I-.605 J5.593 E.37762
M204 S250
G1 X123.814 Y137.658 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.402 Y133.319 I5.14 J.84 E.08907
G3 X129.514 Y133.32 I.552 J5.113 E.01463
G3 X123.805 Y137.717 I-.56 J5.178 E.32515
; WIPE_START
M204 S4000
G1 X123.93 Y137.106 E-.11854
G1 X124.11 Y136.571 E-.10719
G1 X124.347 Y136.059 E-.10718
G1 X124.475 Y135.847 E-.0471
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.895 Y124.413 Z6.56 F30000
G1 X123.33 Y113.283 Z6.56
G1 Z5.96
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X123.336 Y113.196 E.00124
G3 X128.357 Y107.903 I5.618 J.302 E.11197
G3 X129.559 Y107.904 I.597 J5.525 E.01699
G3 X123.337 Y113.804 I-.605 J5.593 E.36114
G1 X123.331 Y113.343 E.0065
M204 S250
G1 X123.748 Y113.283 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.754 Y113.218 E.00086
G3 X128.402 Y108.319 I5.2 J.28 E.09647
G3 X129.514 Y108.32 I.552 J5.113 E.01463
G3 X123.754 Y113.782 I-.56 J5.178 E.31114
G1 X123.748 Y113.343 E.00576
; WIPE_START
M204 S4000
G1 X123.754 Y113.218 E-.02379
G1 X123.809 Y112.657 E-.10711
G1 X123.93 Y112.106 E-.10721
G1 X124.11 Y111.571 E-.10719
G1 X124.187 Y111.406 E-.03469
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.372 Y109.092 Z6.56 F30000
G1 Z5.96
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X135.372 Y147.872 E.54712
G3 X120.628 Y133.49 I-.35 J-14.39 E.32382
G1 X120.628 Y104.128 E.41424
G1 X130.409 Y104.128 E.138
G1 X130.494 Y104.67 E.00774
G2 X135.313 Y109.085 I5.503 J-1.169 E.09837
M204 S250
G1 X135.456 Y108.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.533 J-5.172 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.505 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.818 Y104.037 E.00431
G2 X135.396 Y108.669 I5.172 J-.533 E.09241
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.075
G1 X135.79 Y110.305 E-.305
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.945 Y108.837 Z6.56 F30000
G1 Z5.96
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.578818
G1 F12600
M204 S4000
G3 X132.018 Y108.169 I198.956 J-276.883 E.02092
M204 S10000
G1 X130.512 Y105.373 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.421298
G1 F9000
M204 S4000
G1 X129.622 Y104.483 E.01658
G1 X129.05 Y104.483 E.00753
G1 X130.566 Y105.999 E.02824
G2 X131.849 Y107.801 I5.169 J-2.323 E.02933
G1 X131.827 Y107.831 E.0005
G1 X128.479 Y104.483 E.06237
G1 X127.907 Y104.483 E.00753
G1 X131.527 Y108.103 E.06743
G1 X130.861 Y107.829 E.00948
G1 X130.613 Y107.76 E.0034
G1 X127.336 Y104.483 E.06105
G1 X126.764 Y104.483 E.00753
G1 X129.878 Y107.597 E.05801
G2 X129.241 Y107.531 I-.619 J2.896 E.00845
G1 X126.193 Y104.483 E.05679
G1 X125.621 Y104.483 E.00753
G1 X128.669 Y107.531 E.05678
G2 X128.145 Y107.578 I-.04 J2.499 E.00695
G1 X125.05 Y104.483 E.05766
G1 X124.478 Y104.483 E.00753
G1 X127.654 Y107.658 E.05916
G1 X127.206 Y107.783 E.00612
G1 X123.907 Y104.483 E.06147
G1 X123.335 Y104.483 E.00753
G1 X126.783 Y107.931 E.06424
G2 X126.38 Y108.099 I.572 J1.937 E.00577
G1 X122.763 Y104.483 E.06737
G1 X122.192 Y104.483 E.00753
G1 X126.006 Y108.297 E.07106
G2 X125.653 Y108.516 I.828 J1.733 E.00548
G1 X121.62 Y104.483 E.07513
G1 X121.049 Y104.483 E.00753
G1 X125.314 Y108.748 E.07946
G1 X125.005 Y109.011 E.00534
G1 X120.983 Y104.988 E.07493
G1 X120.983 Y105.56 E.00753
G1 X124.71 Y109.287 E.06944
G1 X124.432 Y109.581 E.00533
G1 X120.983 Y106.131 E.06426
G1 X120.983 Y106.703 E.00753
G1 X124.18 Y109.901 E.05957
G2 X123.942 Y110.234 I1.412 J1.264 E.00541
G1 X120.983 Y107.274 E.05512
G1 X120.983 Y107.846 E.00753
G1 X123.727 Y110.59 E.05112
G2 X123.536 Y110.971 I1.653 J1.067 E.00562
G1 X120.983 Y108.417 E.04757
G1 X120.983 Y108.989 E.00753
G1 X123.363 Y111.369 E.04434
G1 X123.219 Y111.796 E.00594
G1 X120.983 Y109.561 E.04165
G1 X120.983 Y110.132 E.00753
G1 X123.106 Y112.255 E.03955
G2 X123.022 Y112.743 I2.202 J.63 E.00653
G1 X120.983 Y110.704 E.03799
G1 X120.983 Y111.275 E.00753
G1 X122.975 Y113.267 E.03711
G1 X122.977 Y113.84 E.00755
G1 X120.983 Y111.847 E.03714
G1 X120.983 Y112.418 E.00753
M73 P89 R3
G1 X123.048 Y114.484 E.03848
G1 X123.184 Y115.101 E.00833
G1 X123.23 Y115.237 E.00189
G1 X120.983 Y112.99 E.04186
G1 X120.983 Y113.561 E.00753
G1 X123.61 Y116.188 E.04894
G1 X123.663 Y116.303 E.00166
G2 X126.257 Y118.836 I5.245 J-2.778 E.04853
G1 X135.017 Y127.596 E.16319
G1 X135.017 Y127.024 E.00753
G1 X127.212 Y119.219 E.1454
G2 X127.957 Y119.392 I1.171 J-3.341 E.0101
G1 X135.017 Y126.452 E.13152
G1 X135.017 Y125.881 E.00753
G1 X128.602 Y119.465 E.11951
G2 X129.18 Y119.472 I.319 J-2.653 E.00763
G1 X135.017 Y125.309 E.10875
G1 X135.017 Y124.738 E.00753
G1 X129.71 Y119.431 E.09887
G1 X130.201 Y119.35 E.00655
G1 X135.017 Y124.166 E.08972
G1 X135.017 Y123.595 E.00753
G1 X130.652 Y119.229 E.08133
G2 X131.078 Y119.085 I-.452 J-2.034 E.00595
M73 P89 R2
G1 X135.017 Y123.023 E.07338
G1 X135.017 Y122.452 E.00753
G1 X131.485 Y118.92 E.0658
G1 X131.858 Y118.722 E.00557
G1 X135.017 Y121.88 E.05884
G1 X135.017 Y121.309 E.00753
G1 X132.215 Y118.506 E.05221
G1 X132.555 Y118.275 E.00542
G1 X135.017 Y120.737 E.04586
G1 X135.017 Y120.166 E.00753
G1 X132.866 Y118.014 E.04008
G2 X133.164 Y117.741 I-1.107 J-1.506 E.00534
G1 X135.017 Y119.594 E.03452
G1 X135.017 Y119.023 E.00753
G1 X133.442 Y117.447 E.02934
G2 X133.697 Y117.131 I-1.33 J-1.329 E.00537
G1 X135.017 Y118.451 E.0246
G1 X135.017 Y117.88 E.00753
G1 X133.938 Y116.801 E.0201
G1 X134.153 Y116.444 E.00549
G1 X135.017 Y117.308 E.0161
G1 X135.017 Y116.737 E.00753
G1 X134.347 Y116.066 E.01248
G2 X134.524 Y115.672 I-1.729 J-1.013 E.00571
G1 X135.017 Y116.165 E.00918
G1 X135.017 Y115.593 E.00753
G1 X134.716 Y115.292 E.00562
M204 S10000
G1 X134.865 Y115.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.521125
G1 F12600
M204 S4000
G1 X134.9 Y114.813 E.00529
; LINE_WIDTH: 0.478343
G2 X134.937 Y114.469 I-6.342 J-.852 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y114.153 E.00435
; LINE_WIDTH: 0.391529
G2 X134.971 Y113.164 I-17.717 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y112.847 E.004
; LINE_WIDTH: 0.439585
G2 X134.935 Y112.507 I-6.288 J.182 E.00469
; LINE_WIDTH: 0.479915
G1 X134.9 Y112.187 E.00486
; LINE_WIDTH: 0.521137
G1 X134.865 Y111.867 E.00529
M204 S10000
G1 X134.639 Y111.471 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G1 X134.954 Y111.437 E.00417
G1 X134.954 Y109.448 E.0261
G3 X133.392 Y108.936 I1.344 J-6.736 E.02164
G1 X133.195 Y109.201 E.00433
G3 X134.619 Y111.414 I-4.393 J4.39 E.03482
M204 S10000
G1 X134.47 Y109.805 F30000
; LINE_WIDTH: 0.664808
G1 F9000
M204 S4000
G2 X134.48 Y109.927 I-.038 J.065 E.00693
M204 S10000
G1 X135.198 Y128.348 F30000
; LINE_WIDTH: 0.421298
G1 F9000
M204 S4000
G1 X120.983 Y114.133 E.26482
G1 X120.983 Y114.704 E.00753
G1 X135.017 Y128.739 E.26144
G1 X135.017 Y129.31 E.00753
G1 X120.983 Y115.276 E.26144
G1 X120.983 Y115.847 E.00753
G1 X135.017 Y129.882 E.26144
G1 X135.017 Y130.453 E.00753
G1 X120.983 Y116.419 E.26144
G1 X120.983 Y116.99 E.00753
G1 X135.017 Y131.025 E.26144
G1 X135.017 Y131.596 E.00753
G1 X120.983 Y117.562 E.26144
G1 X120.983 Y118.133 E.00753
G1 X135.017 Y132.168 E.26144
G1 X135.017 Y132.739 E.00753
G1 X120.983 Y118.705 E.26144
G1 X120.983 Y119.276 E.00753
G1 X135.017 Y133.311 E.26144
G1 X135.017 Y133.882 E.00753
G1 X120.983 Y119.848 E.26144
G1 X120.983 Y120.42 E.00753
G1 X135.017 Y134.454 E.26144
G1 X135.017 Y135.025 E.00753
G1 X120.983 Y120.991 E.26144
G1 X120.983 Y121.563 E.00753
G1 X135.017 Y135.597 E.26144
G1 X135.017 Y136.168 E.00753
G1 X120.983 Y122.134 E.26144
G1 X120.983 Y122.706 E.00753
G1 X131.268 Y132.991 E.19161
G2 X130.409 Y132.703 I-1.752 J3.804 E.01196
G1 X120.983 Y123.277 E.1756
G1 X120.983 Y123.849 E.00753
G1 X129.702 Y132.568 E.16243
G2 X129.086 Y132.523 I-.515 J2.81 E.00816
G1 X120.983 Y124.42 E.15095
G1 X120.983 Y124.992 E.00753
G1 X128.53 Y132.538 E.14059
G2 X128.018 Y132.598 I.027 J2.443 E.0068
G1 X120.983 Y125.563 E.13106
G1 X120.983 Y126.135 E.00753
G1 X127.538 Y132.69 E.12212
G1 X127.091 Y132.815 E.00612
G1 X120.983 Y126.706 E.11379
G1 X120.983 Y127.278 E.00753
G1 X126.678 Y132.973 E.10609
G2 X126.284 Y133.15 I.618 J1.901 E.0057
G1 X120.983 Y127.849 E.09875
G1 X120.983 Y128.421 E.00753
G1 X125.91 Y133.348 E.09179
G2 X125.566 Y133.575 I.87 J1.696 E.00545
G1 X120.983 Y128.992 E.08537
G1 X120.983 Y129.564 E.00753
G1 X125.235 Y133.816 E.07921
G1 X124.926 Y134.078 E.00534
G1 X120.983 Y130.135 E.07345
G1 X120.983 Y130.707 E.00753
G1 X124.639 Y134.363 E.0681
G2 X124.364 Y134.659 I1.227 J1.412 E.00534
G1 X120.983 Y131.279 E.06298
G1 X120.983 Y131.85 E.00753
G1 X124.117 Y134.984 E.05838
G2 X123.887 Y135.325 I1.453 J1.229 E.00543
G1 X120.983 Y132.422 E.05409
G1 X120.983 Y132.993 E.00753
G1 X123.672 Y135.682 E.05009
G2 X123.49 Y136.072 I1.696 J1.031 E.00567
G1 X120.985 Y133.567 E.04665
G1 X121.004 Y134.157 E.00778
G1 X123.326 Y136.479 E.04325
G2 X123.182 Y136.907 I1.892 J.871 E.00596
G1 X121.048 Y134.773 E.03976
G2 X121.119 Y135.415 I5.144 J-.242 E.00852
G1 X123.079 Y137.376 E.03652
G2 X123.007 Y137.875 I2.264 J.58 E.00666
G1 X121.227 Y136.094 E.03318
G2 X121.388 Y136.828 I5.894 J-.916 E.0099
G1 X122.975 Y138.414 E.02955
G2 X122.995 Y139.005 I2.728 J.205 E.00781
G1 X121.608 Y137.618 E.02584
G2 X121.907 Y138.489 I6.981 J-1.913 E.01214
G1 X123.09 Y139.672 E.02204
G2 X123.273 Y140.366 I3.279 J-.497 E.00947
G1 X123.234 Y140.388 E.0006
G1 X121.972 Y139.126 E.02351
M204 S10000
G1 X123.234 Y140.796 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.586524
G1 F12600
M204 S4000
G1 X123.39 Y141.073 E.00589
; LINE_WIDTH: 0.558546
G1 X123.547 Y141.349 E.0056
; LINE_WIDTH: 0.532485
G2 X123.752 Y141.672 I6.042 J-3.623 E.00643
; LINE_WIDTH: 0.491048
G2 X124.774 Y142.928 I6.799 J-4.483 E.02506
G1 X124.865 Y143.018 E.00197
; LINE_WIDTH: 0.540601
G1 X125.237 Y143.361 E.00864
; LINE_WIDTH: 0.581715
G2 X125.629 Y143.686 I6.177 J-7.052 E.00937
M204 S10000
G1 X133.285 Y144.873 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.535928
G1 F9000
M204 S4000
G3 X132.281 Y145.458 I-3.829 J-5.42 E.01967
G2 X133.285 Y145.659 I2.066 J-7.707 E.01732
G1 X133.285 Y144.933 E.01227
M204 S10000
G1 X133.746 Y143.935 F30000
; LINE_WIDTH: 0.419998
G1 F9000
M204 S4000
G3 X130.77 Y145.516 I-4.881 J-5.597 E.04464
G2 X133.746 Y146.177 I4.237 J-12.051 E.04013
G1 X133.746 Y143.995 E.02865
M204 S10000
G1 X134.149 Y142.963 F30000
G1 F9000
M204 S4000
G3 X129.283 Y145.336 I-5.178 J-4.442 E.07309
G2 X134.149 Y146.619 I5.713 J-11.795 E.06648
G1 X134.149 Y143.023 E.04723
M204 S10000
G1 X134.552 Y141.684 F30000
G1 F9000
M204 S4000
G3 X127.531 Y144.795 I-5.627 J-3.223 E.1079
G2 X134.552 Y147.033 I7.396 J-11.071 E.09803
G1 X134.552 Y141.744 E.06944
M204 S10000
G1 X134.639 Y140.529 F30000
; LINE_WIDTH: 0.419498
G1 F9000
M204 S4000
G1 X134.298 Y141.323 E.01133
G3 X126.069 Y143.8 I-5.335 J-2.816 E.12543
G1 X125.865 Y144.047 E.0042
G2 X134.954 Y147.445 I9.142 J-10.599 E.12995
G1 X134.954 Y140.563 E.09024
G1 X134.698 Y140.536 E.00338
M204 S10000
G1 X134.865 Y140.133 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.52113
G1 F12600
M204 S4000
G1 X134.9 Y139.813 E.00529
; LINE_WIDTH: 0.478344
G2 X134.937 Y139.469 I-6.348 J-.852 E.0052
; LINE_WIDTH: 0.438236
G1 X134.954 Y139.153 E.00435
; LINE_WIDTH: 0.391529
G2 X134.971 Y138.164 I-17.717 J-.802 E.01208
; LINE_WIDTH: 0.40392
G1 X134.954 Y137.847 E.004
; LINE_WIDTH: 0.439585
G2 X134.935 Y137.507 I-6.288 J.182 E.00469
; LINE_WIDTH: 0.479915
G1 X134.9 Y137.187 E.00486
; LINE_WIDTH: 0.521137
G1 X134.865 Y136.867 E.00529
M204 S10000
G1 X134.959 Y136.682 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.421298
G1 F9000
M204 S4000
G1 X134.093 Y135.815 E.01613
; CHANGE_LAYER
; Z_HEIGHT: 6.04
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X134.959 Y136.682 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 74/105
; update layer progress
M73 L74
M991 S0 P73 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z6.56 I-.159 J-1.818 P1  F30000
G1 X123.812 Y137.658 Z6.56
G1 Z6.04
G1 E.4 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G3 X128.387 Y133.32 I5.138 J.839 E.08891
G1 X128.95 Y133.29 E.00741
G3 X123.802 Y137.717 I0 J5.206 E.33242
; WIPE_START
M204 S4000
G1 X123.93 Y137.106 E-.11851
G1 X124.11 Y136.571 E-.10722
G1 X124.347 Y136.059 E-.10717
G1 X124.475 Y135.847 E-.0471
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.222 Y124.467 Z6.64 F30000
G1 X121.894 Y112.394 Z6.64
G1 Z6.04
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F7200
M204 S4000
G1 X120.628 Y112.394 E.01786
G1 X120.628 Y104.128 E.11662
G1 X121.894 Y104.128 E.01786
G1 X121.894 Y112.334 E.11577
; WIPE_START
G1 X120.628 Y112.394 E-.24082
G1 X120.628 Y111.661 E-.13918
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X123.748 Y113.282 Z6.64 F30000
G1 Z6.04
G1 E.4 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3600
M204 S2000
G1 X123.751 Y113.218 E.00085
G3 X128.387 Y108.32 I5.199 J.278 E.09632
G1 X128.95 Y108.29 E.00741
G3 X123.752 Y113.782 I0 J5.206 E.3184
G1 X123.748 Y113.342 E.00577
; WIPE_START
M204 S4000
G1 X123.751 Y113.218 E-.02363
G1 X123.809 Y112.657 E-.10715
G1 X123.93 Y112.106 E-.10717
G1 X124.11 Y111.571 E-.10722
G1 X124.187 Y111.405 E-.03483
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X135.314 Y108.71 Z6.64 F30000
G1 X135.456 Y108.676 Z6.64
G1 Z6.04
G1 E.4 F1800
G1 F3600
M204 S2000
G2 X135.79 Y108.699 I.536 J-5.174 E.0044
G1 X135.79 Y148.29 E.51984
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

G3 X133.146 Y148.173 I-.375 J-21.505 E.03477
G3 X120.21 Y133.496 I1.876 J-14.693 E.2806
G1 X120.21 Y103.71 E.3911
G1 X130.801 Y103.71 E.13906
G1 X130.818 Y104.045 E.0044
G2 X135.396 Y108.669 I5.173 J-.543 E.09231
; WIPE_START
M204 S4000
G1 X135.79 Y108.699 E-.07499
G1 X135.79 Y110.305 E-.30501
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X124.418 Y111.626 Z6.64 F30000
G1 X121.469 Y111.969 Z6.64
G1 Z6.04
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.433788
G1 F9000
M204 S4000
G1 X121.469 Y104.553 E.10072
G1 X121.053 Y104.553 E.00566
G1 X121.053 Y111.969 E.10072
G1 X121.409 Y111.969 E.00484
; WIPE_START
G1 X121.053 Y111.969 E-.06776
G1 X121.053 Y110.326 E-.31224
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.246 Y120.979 Z6.64 F30000
G1 X135.568 Y147.201 Z6.64
G1 Z6.04
G1 E.4 F1800
; FEATURE: Top surface
; LINE_WIDTH: 0.42
G1 F9000
M204 S2000
G1 X134.71 Y148.059 E.01594
G1 X134.158 Y148.042
G1 X135.568 Y146.631 E.0262
G1 X135.568 Y146.061
G1 X133.633 Y147.997 E.03594
G1 X133.116 Y147.944
G1 X135.568 Y145.492 E.04554
G1 X135.568 Y144.922
G1 X132.624 Y147.866 E.05467
G1 X132.14 Y147.781
G1 X135.568 Y144.352 E.06367
G1 X135.568 Y143.783
G1 X131.674 Y147.677 E.07231
G1 X131.217 Y147.564
G1 X135.568 Y143.213 E.0808
G1 X135.568 Y142.643
G1 X130.776 Y147.436 E.089
G1 X130.343 Y147.299
G1 X135.568 Y142.074 E.09704
G1 X135.568 Y141.504
G1 X129.924 Y147.148 E.10482
G1 X129.512 Y146.991
G1 X135.568 Y140.934 E.11247
G1 X135.568 Y140.364
G1 X129.114 Y146.819 E.11985
G1 X128.721 Y146.643
G1 X135.568 Y139.795 E.12716
G1 X135.568 Y139.225
G1 X133.75 Y141.043 E.03376
G1 X134.141 Y140.083
G1 X135.568 Y138.655 E.02651
G1 X135.568 Y138.086
G1 X134.315 Y139.339 E.02327
G1 X134.375 Y138.71
G1 X135.568 Y137.516 E.02217
G1 X135.568 Y136.946
G1 X134.368 Y138.147 E.02229
G1 X134.312 Y137.633
G1 X135.568 Y136.377 E.02333
G1 X135.568 Y135.807
G1 X134.211 Y137.165 E.02522
G1 X134.077 Y136.728
G1 X135.568 Y135.237 E.02769
G1 X135.568 Y134.668
G1 X133.918 Y136.318 E.03065
G1 X133.735 Y135.931
G1 X135.568 Y134.098 E.03404
G1 X135.568 Y133.528
G1 X133.521 Y135.576 E.03802
G1 X133.286 Y135.241
G1 X135.568 Y132.959 E.04238
G1 X135.568 Y132.389
G1 X133.034 Y134.923 E.04706
G1 X132.757 Y134.631
G1 X135.568 Y131.819 E.05221
G1 X135.568 Y131.249
G1 X132.457 Y134.361 E.05778
M73 P90 R2
G1 X132.139 Y134.109
G1 X135.568 Y130.68 E.06367
G1 X135.568 Y130.11
G1 X131.8 Y133.879 E.06998
G1 X131.432 Y133.676
G1 X135.568 Y129.54 E.0768
G1 X135.568 Y128.971
G1 X131.044 Y133.495 E.08402
G1 X130.632 Y133.337
G1 X135.568 Y128.401 E.09167
G1 X135.568 Y127.831
G1 X130.186 Y133.214 E.09995
G1 X129.703 Y133.127
G1 X135.568 Y127.262 E.10891
G1 X135.568 Y126.692
G1 X129.18 Y133.08 E.11862
G1 X128.604 Y133.087
G1 X135.568 Y126.122 E.12932
G1 X135.568 Y125.553
G1 X127.954 Y133.167 E.14139
G1 X127.188 Y133.363
G1 X135.568 Y124.983 E.15561
G1 X135.568 Y124.413
G1 X126.108 Y133.874 E.17568
; WIPE_START
M204 S4000
G1 X127.522 Y132.46 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X131.483 Y143.201 Z6.64 F30000
G1 X131.513 Y143.281 Z6.64
G1 Z6.04
G1 E.4 F1800
G1 F9000
M204 S2000
G1 X128.343 Y146.45 E.05885
G1 X127.967 Y146.257
G1 X130.534 Y143.69 E.04768
G1 X129.796 Y143.858
G1 X127.609 Y146.046 E.04062
G1 X127.251 Y145.834
G1 X129.164 Y143.921 E.03553
G1 X128.601 Y143.913
G1 X126.908 Y145.606 E.03144
G1 X126.569 Y145.376
G1 X128.09 Y143.856 E.02823
G1 X127.616 Y143.759
G1 X126.241 Y145.134 E.02553
G1 X125.92 Y144.885
G1 X127.174 Y143.631 E.02328
G1 X126.767 Y143.469
G1 X125.606 Y144.63 E.02156
G1 X125.303 Y144.363
G1 X126.386 Y143.28 E.02011
G1 X126.026 Y143.071
G1 X125.002 Y144.095 E.01901
G1 X124.717 Y143.81
G1 X125.686 Y142.84 E.018
G1 X125.376 Y142.581
G1 X124.432 Y143.525 E.01753
G1 X124.162 Y143.225
G1 X125.083 Y142.305 E.0171
G1 X124.806 Y142.012
G1 X123.895 Y142.923 E.01692
G1 X123.638 Y142.61
G1 X124.56 Y141.688 E.01712
G1 X124.332 Y141.346
G1 X123.389 Y142.289 E.01751
G1 X123.146 Y141.963
G1 X124.124 Y140.985 E.01815
G1 X123.943 Y140.596
G1 X122.915 Y141.624 E.01909
G1 X122.686 Y141.283
G1 X123.792 Y140.178 E.02053
G1 X123.668 Y139.732
G1 X122.474 Y140.925 E.02215
G1 X122.263 Y140.567
G1 X123.576 Y139.254 E.02439
G1 X123.526 Y138.734
G1 X122.068 Y140.193 E.02708
G1 X121.876 Y139.815
G1 X123.531 Y138.16 E.03074
G1 X123.615 Y137.506
G1 X121.697 Y139.424 E.03561
G1 X121.525 Y139.026
G1 X123.824 Y136.728 E.04268
G1 X124.339 Y135.642
G1 X121.366 Y138.616 E.05522
G1 X121.215 Y138.197
G1 X135.568 Y123.844 E.26653
G1 X135.568 Y123.274
G1 X121.076 Y137.766 E.26911
G1 X120.948 Y137.325
G1 X135.568 Y122.704 E.27149
G1 X135.568 Y122.134
G1 X120.833 Y136.87 E.27362
G1 X120.729 Y136.404
G1 X135.568 Y121.565 E.27556
G1 X135.568 Y120.995
G1 X120.641 Y135.922 E.27719
G1 X120.563 Y135.431
G1 X135.568 Y120.425 E.27863
G1 X135.568 Y119.856
G1 X120.508 Y134.916 E.27966
G1 X120.46 Y134.395
G1 X135.568 Y119.286 E.28055
G1 X135.568 Y118.716
G1 X120.443 Y133.842 E.28087
G1 X120.432 Y133.284
G1 X135.568 Y118.147 E.28108
G1 X135.568 Y117.577
G1 X120.432 Y132.714 E.28108
G1 X120.432 Y132.144
G1 X135.568 Y117.007 E.28108
G1 X135.568 Y116.438
G1 X120.432 Y131.574 E.28108
G1 X120.432 Y131.005
G1 X135.568 Y115.868 E.28108
G1 X135.568 Y115.298
G1 X120.432 Y130.435 E.28108
G1 X120.432 Y129.865
G1 X135.568 Y114.729 E.28108
G1 X135.568 Y114.159
G1 X133.807 Y115.92 E.0327
G1 X134.174 Y114.983
G1 X135.568 Y113.589 E.02588
G1 X135.568 Y113.019
G1 X134.323 Y114.264 E.02312
G1 X134.375 Y113.644
G1 X135.568 Y112.45 E.02217
G1 X135.568 Y111.88
G1 X134.362 Y113.087 E.02241
G1 X134.301 Y112.577
G1 X135.568 Y111.31 E.02353
G1 X135.568 Y110.741
G1 X134.199 Y112.111 E.02544
G1 X134.061 Y111.679
G1 X135.568 Y110.171 E.028
G1 X135.568 Y109.601
G1 X133.897 Y111.273 E.03104
G1 X133.71 Y110.89
G1 X135.568 Y109.032 E.03451
G1 X135.17 Y108.861
G1 X133.496 Y110.534 E.03107
G1 X133.258 Y110.203
G1 X134.694 Y108.766 E.02668
G1 X134.252 Y108.639
G1 X133.002 Y109.889 E.02321
G1 X132.724 Y109.597
G1 X133.84 Y108.481 E.02071
G1 X133.458 Y108.293
G1 X132.421 Y109.331 E.01927
G1 X132.1 Y109.082
G1 X133.098 Y108.084 E.01854
G1 X132.758 Y107.855
G1 X131.76 Y108.852 E.01852
G1 X131.389 Y108.654
G1 X132.443 Y107.6 E.01957
G1 X132.151 Y107.322
G1 X130.997 Y108.476 E.02143
G1 X130.58 Y108.323
G1 X131.876 Y107.027 E.02406
G1 X131.621 Y106.712
G1 X130.134 Y108.199 E.02761
G1 X129.646 Y108.117
G1 X131.395 Y106.369 E.03247
G1 X131.188 Y106.006
G1 X129.117 Y108.077 E.03846
G1 X128.534 Y108.09
G1 X131.003 Y105.621 E.04585
G1 X130.845 Y105.209
G1 X127.875 Y108.18 E.05516
G1 X127.078 Y108.407
G1 X130.722 Y104.763 E.06767
G1 X130.632 Y104.284
G1 X125.902 Y109.013 E.08783
; WIPE_START
M204 S4000
G1 X127.316 Y107.599 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X131.355 Y118.312 Z6.64 F30000
G1 X131.371 Y118.356 Z6.64
G1 Z6.04
G1 E.4 F1800
G1 F9000
M204 S2000
G1 X120.432 Y129.296 E.20314
G1 X120.432 Y128.726
G1 X130.442 Y118.715 E.18589
G1 X129.717 Y118.871
G1 X120.432 Y128.156 E.17242
G1 X120.432 Y127.587
G1 X129.094 Y118.924 E.16085
G1 X128.539 Y118.91
G1 X120.432 Y127.017 E.15054
G1 X120.432 Y126.447
G1 X128.033 Y118.846 E.14114
G1 X127.565 Y118.745
G1 X120.432 Y125.878 E.13245
G1 X120.432 Y125.308
G1 X127.127 Y118.612 E.12433
G1 X126.72 Y118.45
G1 X120.432 Y124.738 E.11676
G1 X120.432 Y124.169
G1 X126.343 Y118.257 E.10977
G1 X125.987 Y118.044
G1 X120.432 Y123.599 E.10315
G1 X120.432 Y123.029
G1 X125.648 Y117.812 E.09687
G1 X125.34 Y117.551
G1 X120.432 Y122.459 E.09115
G1 X120.432 Y121.89
G1 X125.051 Y117.271 E.08577
G1 X124.778 Y116.974
G1 X120.432 Y121.32 E.0807
G1 X120.432 Y120.75
G1 X124.532 Y116.65 E.07613
G1 X124.308 Y116.305
G1 X120.432 Y120.181 E.07197
G1 X120.432 Y119.611
G1 X124.103 Y115.94 E.06817
G1 X123.922 Y115.55
G1 X120.432 Y119.041 E.06482
G1 X120.432 Y118.472
G1 X123.775 Y115.128 E.06209
G1 X123.656 Y114.678
G1 X120.432 Y117.902 E.05987
G1 X120.432 Y117.332
G1 X123.57 Y114.194 E.05827
G1 X123.526 Y113.668
G1 X120.432 Y116.763 E.05746
G1 X120.432 Y116.193
G1 X123.539 Y113.085 E.05771
G1 X123.634 Y112.421
G1 X120.432 Y115.623 E.05946
G1 X120.432 Y115.054
G1 X123.857 Y111.628 E.06361
; WIPE_START
M204 S4000
G1 X122.443 Y113.042 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X124.44 Y110.476 Z6.64 F30000
G1 Z6.04
G1 E.4 F1800
G1 F9000
M204 S2000
G1 X120.432 Y114.484 E.07442
G1 X120.432 Y113.914
G1 X121.715 Y112.631 E.02384
G1 X121.145 Y112.631
G1 X120.432 Y113.344 E.01326
; WIPE_START
M204 S4000
G1 X121.145 Y112.631 E-.19183
G1 X121.715 Y112.631 E-.10824
G1 X121.418 Y112.928 E-.07992
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X122.131 Y112.215 Z6.64 F30000
G1 Z6.04
G1 E.4 F1800
G1 F9000
M204 S2000
G1 X130.414 Y103.932 E.15382
G1 X129.844 Y103.932
G1 X122.131 Y111.645 E.14324
G1 X122.131 Y111.076
G1 X129.275 Y103.932 E.13266
G1 X128.705 Y103.932
G1 X122.131 Y110.506 E.12208
G1 X122.131 Y109.936
G1 X128.135 Y103.932 E.1115
G1 X127.566 Y103.932
G1 X122.131 Y109.367 E.10093
G1 X122.131 Y108.797
G1 X126.996 Y103.932 E.09035
G1 X126.426 Y103.932
G1 X122.131 Y108.227 E.07977
G1 X122.131 Y107.658
G1 X125.857 Y103.932 E.06919
G1 X125.287 Y103.932
G1 X122.131 Y107.088 E.05861
G1 X122.131 Y106.518
G1 X124.717 Y103.932 E.04803
G1 X124.148 Y103.932
G1 X122.131 Y105.949 E.03745
G1 X122.131 Y105.379
G1 X123.578 Y103.932 E.02688
G1 X123.008 Y103.932
G1 X122.131 Y104.809 E.0163
; WIPE_START
M204 S4000
G1 X123.008 Y103.932 E-.23583
G1 X123.578 Y103.932 E-.10824
G1 X123.444 Y104.065 E-.03593
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X130.551 Y104.203 Z6.64 F30000
M73 P91 R2
G1 Z6.04
G1 E.4 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.0984991
G1 F12600
M204 S4000
G2 X130.572 Y103.911 I-.355 J-.172 E.00079
; WIPE_START
G1 X130.584 Y104.101 E-.24356
G1 X130.551 Y104.203 E-.13644
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X128.496 Y115.466 Z6.64 F30000
G1 X123.919 Y140.544 Z6.64
G1 Z6.04
G1 E.4 F1800
; LINE_WIDTH: 0.0695958
G1 F12600
M204 S4000
G3 X123.836 Y140.418 I2.216 J-1.568 E.00026
; WIPE_START
G1 X123.919 Y140.544 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X126.043 Y133.809 Z6.64 F30000
G1 Z6.04
G1 E.4 F1800
; LINE_WIDTH: 0.197996
G1 F12600
M204 S4000
G1 X125.842 Y133.975 E.00154
; LINE_WIDTH: 0.157679
G1 X125.636 Y134.146 E.00122
; LINE_WIDTH: 0.105511
G1 X125.205 Y134.543 E.00169
G1 X124.79 Y134.969 E.00171
; LINE_WIDTH: 0.125767
G1 X124.597 Y135.191 E.00104
; LINE_WIDTH: 0.166126
G1 X124.398 Y135.419 E.00147
; LINE_WIDTH: 0.199582
G1 X124.274 Y135.577 E.00119
; WIPE_START
G1 X124.398 Y135.419 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X128.527 Y133.009 Z6.64 F30000
G1 Z6.04
G1 E.4 F1800
; LINE_WIDTH: 0.0783959
G1 F12600
M204 S4000
G2 X128.319 Y133.11 I1.832 J4.03 E.00046
; WIPE_START
G1 X128.527 Y133.009 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X134.377 Y139.562 Z6.64 F30000
G1 Z6.04
G1 E.4 F1800
; LINE_WIDTH: 0.0718354
G1 F12600
M204 S4000
G1 X134.3 Y139.323 E.00045
; WIPE_START
G1 X134.377 Y139.562 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X133.815 Y141.108 Z6.64 F30000
G1 Z6.04
G1 E.4 F1800
; LINE_WIDTH: 0.192761
G1 F12600
M204 S4000
G1 X133.698 Y141.258 E.00109
; LINE_WIDTH: 0.154474
G1 X133.581 Y141.408 E.00085
; LINE_WIDTH: 0.115751
G1 X133.461 Y141.561 E.00063
; LINE_WIDTH: 0.0808674
G1 X133.296 Y141.75 E.00052
; WIPE_START
G1 X133.461 Y141.561 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X132.185 Y142.863 Z6.64 F30000
G1 Z6.04
G1 E.4 F1800
; LINE_WIDTH: 0.0891592
G1 F12600
M204 S4000
G1 X131.983 Y143.03 E.00061
; LINE_WIDTH: 0.137182
G1 X131.775 Y143.201 E.00106
; LINE_WIDTH: 0.184108
G1 X131.578 Y143.346 E.00133
M204 S10000
G1 X130.937 Y143.554 F30000
; LINE_WIDTH: 0.169949
G1 F12600
M204 S4000
G3 X130.603 Y143.758 I-3.97 J-6.14 E.00195
; WIPE_START
G1 X130.937 Y143.554 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X134.449 Y138.35 Z6.64 F30000
G1 Z6.04
G1 E.4 F1800
; LINE_WIDTH: 0.0759492
G1 F12600
M204 S4000
G2 X134.366 Y138.168 I-3.461 J1.458 E.00038
; WIPE_START
G1 X134.449 Y138.35 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X133.253 Y126.964 Z6.64 F30000
G1 X131.326 Y108.62 Z6.64
G1 Z6.04
G1 E.4 F1800
; LINE_WIDTH: 0.0757874
G1 F12600
M204 S4000
G1 X131.247 Y108.561 E.00019
G1 X131.186 Y108.571 E.00012
; WIPE_START
G1 X131.247 Y108.561 E-.14534
G1 X131.326 Y108.62 E-.23466
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X125.837 Y108.949 Z6.64 F30000
G1 Z6.04
G1 E.4 F1800
; LINE_WIDTH: 0.201174
G1 F12600
M204 S4000
G1 X125.621 Y109.128 E.00168
; LINE_WIDTH: 0.152367
G2 X124.771 Y109.955 I10.917 J12.059 E.00523
; LINE_WIDTH: 0.169944
G1 X124.573 Y110.183 E.0015
; LINE_WIDTH: 0.203915
G1 X124.374 Y110.41 E.00184
M204 S10000
G1 X124.046 Y111.182 F30000
; LINE_WIDTH: 0.0840975
G1 F12600
M204 S4000
G1 X123.981 Y111.276 E.00025
; LINE_WIDTH: 0.121271
G1 X123.916 Y111.37 E.00039
; LINE_WIDTH: 0.171292
G1 X123.79 Y111.56 E.00115
; WIPE_START
G1 X123.916 Y111.37 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X127.308 Y118.716 Z6.64 F30000
G1 Z6.04
G1 E.4 F1800
; LINE_WIDTH: 0.0744288
G1 F12600
M204 S4000
G3 X127.171 Y118.629 I1.647 J-2.754 E.0003
; WIPE_START
G1 X127.308 Y118.716 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X130.826 Y118.595 Z6.64 F30000
G1 Z6.04
G1 E.4 F1800
; LINE_WIDTH: 0.118074
G1 F12600
M204 S4000
G1 X130.515 Y118.788 E.0012
; WIPE_START
G1 X130.826 Y118.595 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X131.979 Y118.002 Z6.64 F30000
G1 Z6.04
G1 E.4 F1800
; LINE_WIDTH: 0.0896304
G1 F12600
M204 S4000
G1 X131.763 Y118.18 E.00066
; LINE_WIDTH: 0.13714
G1 X131.6 Y118.301 E.00079
; LINE_WIDTH: 0.183166
G1 X131.437 Y118.421 E.0011
; WIPE_START
G1 X131.6 Y118.301 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X133.873 Y115.986 Z6.64 F30000
G1 Z6.04
G1 E.4 F1800
; LINE_WIDTH: 0.19779
G1 F12600
M204 S4000
G1 X133.807 Y116.08 E.00068
; LINE_WIDTH: 0.171739
G1 X133.695 Y116.224 E.00092
; LINE_WIDTH: 0.129246
G1 X133.582 Y116.369 E.00067
; LINE_WIDTH: 0.0867537
G1 X133.469 Y116.513 E.00041
; CHANGE_LAYER
; Z_HEIGHT: 6.12
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F12600
G1 X133.582 Y116.369 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 75/105
; update layer progress
M73 L75
M991 S0 P74 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z6.64 I.544 J-1.743 P1  F30000
G1 X122.372 Y112.872 Z6.64
G1 Z6.12
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S4000
G1 X120.628 Y112.872 E.02461
G1 X120.628 Y104.128 E.12337
G1 X122.372 Y104.128 E.02461
G1 X122.372 Y112.812 E.12252
M204 S250
G1 X122.79 Y113.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S2000
G1 X120.21 Y113.29 E.03388
G1 X120.21 Y103.71 E.12579
G1 X122.79 Y103.71 E.03388
G1 X122.79 Y113.23 E.125
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; WIPE_START
G1 F3600
M204 S4000
G1 X120.791 Y113.276 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X121.954 Y112.454 Z6.72 F30000
G1 Z6.12
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F1200
M204 S4000
G1 X121.954 Y104.546 E.10384
G1 X121.046 Y104.546 E.01193
G1 X121.046 Y112.454 E.10384
G1 X121.894 Y112.454 E.01114
M204 S10000
G1 X121.5 Y112 F30000
; LINE_WIDTH: 0.523028
G1 F1200
M204 S4000
G1 X121.5 Y105.06 E.11443
; CHANGE_LAYER
; Z_HEIGHT: 6.2
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X121.5 Y107.06 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 76/105
; update layer progress
M73 L76
M991 S0 P75 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z6.72 I-1.805 J.271 P1  F30000
G1 X122.372 Y112.872 Z6.72
G1 Z6.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S4000
G1 X120.628 Y112.872 E.02461
G1 X120.628 Y104.128 E.12337
G1 X122.372 Y104.128 E.02461
G1 X122.372 Y112.812 E.12252
M204 S250
G1 X122.79 Y113.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S2000
G1 X120.21 Y113.29 E.03388
G1 X120.21 Y103.71 E.12579
G1 X122.79 Y103.71 E.03388
G1 X122.79 Y113.23 E.125
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; WIPE_START
G1 F3600
M204 S4000
G1 X120.791 Y113.276 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X121.954 Y112.454 Z6.8 F30000
G1 Z6.2
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F1200
M204 S4000
G1 X121.954 Y104.546 E.10384
G1 X121.046 Y104.546 E.01193
G1 X121.046 Y112.454 E.10384
G1 X121.894 Y112.454 E.01114
M204 S10000
G1 X121.5 Y112 F30000
; LINE_WIDTH: 0.523028
G1 F1200
M204 S4000
G1 X121.5 Y105.06 E.11443
; CHANGE_LAYER
; Z_HEIGHT: 6.28
; LAYER_HEIGHT: 0.0800004
; WIPE_START
G1 F9000
G1 X121.5 Y107.06 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 77/105
; update layer progress
M73 L77
M991 S0 P76 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z6.8 I-1.805 J.271 P1  F30000
G1 X122.372 Y112.872 Z6.8
G1 Z6.28
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S4000
G1 X120.628 Y112.872 E.02461
G1 X120.628 Y104.128 E.12337
G1 X122.372 Y104.128 E.02461
G1 X122.372 Y112.812 E.12252
M204 S250
G1 X122.79 Y113.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S2000
G1 X120.21 Y113.29 E.03388
G1 X120.21 Y103.71 E.12579
G1 X122.79 Y103.71 E.03388
G1 X122.79 Y113.23 E.125
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; WIPE_START
G1 F3600
M204 S4000
G1 X120.791 Y113.276 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X121.954 Y112.454 Z6.88 F30000
G1 Z6.28
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F1200
M204 S4000
G1 X121.954 Y104.546 E.10384
G1 X121.046 Y104.546 E.01193
G1 X121.046 Y112.454 E.10384
G1 X121.894 Y112.454 E.01114
M204 S10000
G1 X121.5 Y112 F30000
; LINE_WIDTH: 0.523028
G1 F1200
M204 S4000
G1 X121.5 Y105.06 E.11443
; CHANGE_LAYER
; Z_HEIGHT: 6.36
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X121.5 Y107.06 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 78/105
; update layer progress
M73 L78
M991 S0 P77 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z6.88 I-1.805 J.271 P1  F30000
G1 X122.372 Y112.872 Z6.88
G1 Z6.36
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S4000
G1 X120.628 Y112.872 E.02461
G1 X120.628 Y104.128 E.12337
G1 X122.372 Y104.128 E.02461
G1 X122.372 Y112.812 E.12252
M204 S250
G1 X122.79 Y113.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S2000
G1 X120.21 Y113.29 E.03388
G1 X120.21 Y103.71 E.12579
G1 X122.79 Y103.71 E.03388
G1 X122.79 Y113.23 E.125
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; WIPE_START
G1 F3600
M204 S4000
G1 X120.791 Y113.276 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X121.954 Y112.454 Z6.96 F30000
G1 Z6.36
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F1200
M204 S4000
G1 X121.954 Y104.546 E.10384
G1 X121.046 Y104.546 E.01193
G1 X121.046 Y112.454 E.10384
G1 X121.894 Y112.454 E.01114
M204 S10000
G1 X121.5 Y112 F30000
; LINE_WIDTH: 0.523028
G1 F1200
M204 S4000
G1 X121.5 Y105.06 E.11443
; CHANGE_LAYER
; Z_HEIGHT: 6.44
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X121.5 Y107.06 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 79/105
; update layer progress
M73 L79
M991 S0 P78 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z6.96 I-1.805 J.271 P1  F30000
G1 X122.372 Y112.872 Z6.96
G1 Z6.44
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S4000
G1 X120.628 Y112.872 E.02461
G1 X120.628 Y104.128 E.12337
G1 X122.372 Y104.128 E.02461
G1 X122.372 Y112.812 E.12252
M204 S250
G1 X122.79 Y113.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S2000
G1 X120.21 Y113.29 E.03388
G1 X120.21 Y103.71 E.12579
G1 X122.79 Y103.71 E.03388
G1 X122.79 Y113.23 E.125
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; WIPE_START
G1 F3600
M204 S4000
G1 X120.791 Y113.276 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X121.954 Y112.454 Z7.04 F30000
G1 Z6.44
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F1200
M204 S4000
G1 X121.954 Y104.546 E.10384
G1 X121.046 Y104.546 E.01193
G1 X121.046 Y112.454 E.10384
G1 X121.894 Y112.454 E.01114
M204 S10000
G1 X121.5 Y112 F30000
; LINE_WIDTH: 0.523028
G1 F1200
M204 S4000
G1 X121.5 Y105.06 E.11443
; CHANGE_LAYER
; Z_HEIGHT: 6.52
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X121.5 Y107.06 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 80/105
; update layer progress
M73 L80
M991 S0 P79 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z7.04 I-1.805 J.271 P1  F30000
G1 X122.372 Y112.872 Z7.04
G1 Z6.52
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S4000
G1 X120.628 Y112.872 E.02461
G1 X120.628 Y104.128 E.12337
G1 X122.372 Y104.128 E.02461
G1 X122.372 Y112.812 E.12252
M204 S250
G1 X122.79 Y113.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
M73 P92 R2
G1 F1200
M204 S2000
G1 X120.21 Y113.29 E.03388
G1 X120.21 Y103.71 E.12579
G1 X122.79 Y103.71 E.03388
G1 X122.79 Y113.23 E.125
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; WIPE_START
G1 F3600
M204 S4000
G1 X120.791 Y113.276 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X121.954 Y112.454 Z7.12 F30000
G1 Z6.52
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F1200
M204 S4000
G1 X121.954 Y104.546 E.10384
G1 X121.046 Y104.546 E.01193
G1 X121.046 Y112.454 E.10384
G1 X121.894 Y112.454 E.01114
M204 S10000
G1 X121.5 Y112 F30000
; LINE_WIDTH: 0.523028
G1 F1200
M204 S4000
G1 X121.5 Y105.06 E.11443
; CHANGE_LAYER
; Z_HEIGHT: 6.6
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X121.5 Y107.06 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 81/105
; update layer progress
M73 L81
M991 S0 P80 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z7.12 I-1.805 J.271 P1  F30000
G1 X122.372 Y112.872 Z7.12
G1 Z6.6
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S4000
G1 X120.628 Y112.872 E.02461
G1 X120.628 Y104.128 E.12337
G1 X122.372 Y104.128 E.02461
G1 X122.372 Y112.812 E.12252
M204 S250
G1 X122.79 Y113.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S2000
G1 X120.21 Y113.29 E.03388
G1 X120.21 Y103.71 E.12579
G1 X122.79 Y103.71 E.03388
G1 X122.79 Y113.23 E.125
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; WIPE_START
G1 F3600
M204 S4000
G1 X120.791 Y113.276 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X121.954 Y112.454 Z7.2 F30000
G1 Z6.6
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F1200
M204 S4000
G1 X121.954 Y104.546 E.10384
G1 X121.046 Y104.546 E.01193
G1 X121.046 Y112.454 E.10384
G1 X121.894 Y112.454 E.01114
M204 S10000
G1 X121.5 Y112 F30000
; LINE_WIDTH: 0.523028
G1 F1200
M204 S4000
G1 X121.5 Y105.06 E.11443
; CHANGE_LAYER
; Z_HEIGHT: 6.68
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X121.5 Y107.06 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 82/105
; update layer progress
M73 L82
M991 S0 P81 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z7.2 I-1.805 J.271 P1  F30000
G1 X122.372 Y112.872 Z7.2
G1 Z6.68
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S4000
G1 X120.628 Y112.872 E.02461
G1 X120.628 Y104.128 E.12337
G1 X122.372 Y104.128 E.02461
G1 X122.372 Y112.812 E.12252
M204 S250
G1 X122.79 Y113.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S2000
G1 X120.21 Y113.29 E.03388
G1 X120.21 Y103.71 E.12579
G1 X122.79 Y103.71 E.03388
G1 X122.79 Y113.23 E.125
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; WIPE_START
G1 F3600
M204 S4000
G1 X120.791 Y113.276 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X121.954 Y112.454 Z7.28 F30000
G1 Z6.68
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F1200
M204 S4000
G1 X121.954 Y104.546 E.10384
G1 X121.046 Y104.546 E.01193
G1 X121.046 Y112.454 E.10384
G1 X121.894 Y112.454 E.01114
M204 S10000
G1 X121.5 Y112 F30000
; LINE_WIDTH: 0.523028
G1 F1200
M204 S4000
G1 X121.5 Y105.06 E.11443
; CHANGE_LAYER
; Z_HEIGHT: 6.76
; LAYER_HEIGHT: 0.0800004
; WIPE_START
G1 F9000
G1 X121.5 Y107.06 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 83/105
; update layer progress
M73 L83
M991 S0 P82 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z7.28 I-1.805 J.271 P1  F30000
G1 X122.372 Y112.872 Z7.28
G1 Z6.76
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S4000
G1 X120.628 Y112.872 E.02461
G1 X120.628 Y104.128 E.12337
G1 X122.372 Y104.128 E.02461
G1 X122.372 Y112.812 E.12252
M204 S250
G1 X122.79 Y113.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S2000
G1 X120.21 Y113.29 E.03388
G1 X120.21 Y103.71 E.12579
G1 X122.79 Y103.71 E.03388
G1 X122.79 Y113.23 E.125
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; WIPE_START
G1 F3600
M204 S4000
M73 P92 R1
G1 X120.791 Y113.276 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X121.954 Y112.454 Z7.36 F30000
G1 Z6.76
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F1200
M204 S4000
G1 X121.954 Y104.546 E.10384
G1 X121.046 Y104.546 E.01193
G1 X121.046 Y112.454 E.10384
G1 X121.894 Y112.454 E.01114
M204 S10000
G1 X121.5 Y112 F30000
; LINE_WIDTH: 0.523028
G1 F1200
M204 S4000
G1 X121.5 Y105.06 E.11443
; CHANGE_LAYER
; Z_HEIGHT: 6.84
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X121.5 Y107.06 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 84/105
; update layer progress
M73 L84
M991 S0 P83 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z7.36 I-1.805 J.271 P1  F30000
G1 X122.372 Y112.872 Z7.36
G1 Z6.84
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S4000
G1 X120.628 Y112.872 E.02461
G1 X120.628 Y104.128 E.12337
G1 X122.372 Y104.128 E.02461
G1 X122.372 Y112.812 E.12252
M204 S250
G1 X122.79 Y113.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S2000
G1 X120.21 Y113.29 E.03388
G1 X120.21 Y103.71 E.12579
G1 X122.79 Y103.71 E.03388
M73 P93 R1
G1 X122.79 Y113.23 E.125
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; WIPE_START
G1 F3600
M204 S4000
G1 X120.791 Y113.276 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X121.954 Y112.454 Z7.44 F30000
G1 Z6.84
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F1200
M204 S4000
G1 X121.954 Y104.546 E.10384
G1 X121.046 Y104.546 E.01193
G1 X121.046 Y112.454 E.10384
G1 X121.894 Y112.454 E.01114
M204 S10000
G1 X121.5 Y112 F30000
; LINE_WIDTH: 0.523028
G1 F1200
M204 S4000
G1 X121.5 Y105.06 E.11443
; CHANGE_LAYER
; Z_HEIGHT: 6.92
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X121.5 Y107.06 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 85/105
; update layer progress
M73 L85
M991 S0 P84 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z7.44 I-1.805 J.271 P1  F30000
G1 X122.372 Y112.872 Z7.44
G1 Z6.92
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S4000
G1 X120.628 Y112.872 E.02461
G1 X120.628 Y104.128 E.12337
G1 X122.372 Y104.128 E.02461
G1 X122.372 Y112.812 E.12252
M204 S250
G1 X122.79 Y113.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S2000
G1 X120.21 Y113.29 E.03388
G1 X120.21 Y103.71 E.12579
G1 X122.79 Y103.71 E.03388
G1 X122.79 Y113.23 E.125
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; WIPE_START
G1 F3600
M204 S4000
G1 X120.791 Y113.276 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X121.954 Y112.454 Z7.52 F30000
G1 Z6.92
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F1200
M204 S4000
G1 X121.954 Y104.546 E.10384
G1 X121.046 Y104.546 E.01193
G1 X121.046 Y112.454 E.10384
G1 X121.894 Y112.454 E.01114
M204 S10000
G1 X121.5 Y112 F30000
; LINE_WIDTH: 0.523028
G1 F1200
M204 S4000
G1 X121.5 Y105.06 E.11443
; CHANGE_LAYER
; Z_HEIGHT: 7
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X121.5 Y107.06 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 86/105
; update layer progress
M73 L86
M991 S0 P85 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z7.52 I-1.805 J.271 P1  F30000
G1 X122.372 Y112.872 Z7.52
G1 Z7
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S4000
G1 X120.628 Y112.872 E.02461
G1 X120.628 Y104.128 E.12337
G1 X122.372 Y104.128 E.02461
G1 X122.372 Y112.812 E.12252
M204 S250
G1 X122.79 Y113.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S2000
G1 X120.21 Y113.29 E.03388
G1 X120.21 Y103.71 E.12579
G1 X122.79 Y103.71 E.03388
G1 X122.79 Y113.23 E.125
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; WIPE_START
G1 F3600
M204 S4000
G1 X120.791 Y113.276 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X121.954 Y112.454 Z7.6 F30000
G1 Z7
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F1200
M204 S4000
G1 X121.954 Y104.546 E.10384
G1 X121.046 Y104.546 E.01193
G1 X121.046 Y112.454 E.10384
G1 X121.894 Y112.454 E.01114
M204 S10000
G1 X121.5 Y112 F30000
; LINE_WIDTH: 0.523028
G1 F1200
M204 S4000
G1 X121.5 Y105.06 E.11443
; CHANGE_LAYER
; Z_HEIGHT: 7.08
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X121.5 Y107.06 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 87/105
; update layer progress
M73 L87
M991 S0 P86 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z7.6 I-1.805 J.271 P1  F30000
G1 X122.372 Y112.872 Z7.6
G1 Z7.08
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S4000
G1 X120.628 Y112.872 E.02461
G1 X120.628 Y104.128 E.12337
G1 X122.372 Y104.128 E.02461
G1 X122.372 Y112.812 E.12252
M204 S250
G1 X122.79 Y113.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S2000
G1 X120.21 Y113.29 E.03388
G1 X120.21 Y103.71 E.12579
G1 X122.79 Y103.71 E.03388
G1 X122.79 Y113.23 E.125
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; WIPE_START
G1 F3600
M204 S4000
G1 X120.791 Y113.276 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X121.954 Y112.454 Z7.68 F30000
G1 Z7.08
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F1200
M204 S4000
G1 X121.954 Y104.546 E.10384
G1 X121.046 Y104.546 E.01193
G1 X121.046 Y112.454 E.10384
G1 X121.894 Y112.454 E.01114
M204 S10000
G1 X121.5 Y112 F30000
; LINE_WIDTH: 0.523028
G1 F1200
M204 S4000
G1 X121.5 Y105.06 E.11443
; CHANGE_LAYER
; Z_HEIGHT: 7.16
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X121.5 Y107.06 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 88/105
; update layer progress
M73 L88
M991 S0 P87 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z7.68 I-1.805 J.271 P1  F30000
G1 X122.372 Y112.872 Z7.68
G1 Z7.16
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S4000
G1 X120.628 Y112.872 E.02461
G1 X120.628 Y104.128 E.12337
G1 X122.372 Y104.128 E.02461
G1 X122.372 Y112.812 E.12252
M204 S250
G1 X122.79 Y113.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S2000
G1 X120.21 Y113.29 E.03388
G1 X120.21 Y103.71 E.12579
G1 X122.79 Y103.71 E.03388
G1 X122.79 Y113.23 E.125
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; WIPE_START
G1 F3600
M204 S4000
M73 P94 R1
G1 X120.791 Y113.276 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X121.954 Y112.454 Z7.76 F30000
G1 Z7.16
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F1200
M204 S4000
G1 X121.954 Y104.546 E.10384
G1 X121.046 Y104.546 E.01193
G1 X121.046 Y112.454 E.10384
G1 X121.894 Y112.454 E.01114
M204 S10000
G1 X121.5 Y112 F30000
; LINE_WIDTH: 0.523028
G1 F1200
M204 S4000
G1 X121.5 Y105.06 E.11443
; CHANGE_LAYER
; Z_HEIGHT: 7.24
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X121.5 Y107.06 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 89/105
; update layer progress
M73 L89
M991 S0 P88 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z7.76 I-1.805 J.271 P1  F30000
G1 X122.372 Y112.872 Z7.76
G1 Z7.24
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S4000
G1 X120.628 Y112.872 E.02461
G1 X120.628 Y104.128 E.12337
G1 X122.372 Y104.128 E.02461
G1 X122.372 Y112.812 E.12252
M204 S250
G1 X122.79 Y113.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S2000
G1 X120.21 Y113.29 E.03388
G1 X120.21 Y103.71 E.12579
G1 X122.79 Y103.71 E.03388
G1 X122.79 Y113.23 E.125
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; WIPE_START
G1 F3600
M204 S4000
G1 X120.791 Y113.276 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X121.954 Y112.454 Z7.84 F30000
G1 Z7.24
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F1200
M204 S4000
G1 X121.954 Y104.546 E.10384
G1 X121.046 Y104.546 E.01193
G1 X121.046 Y112.454 E.10384
G1 X121.894 Y112.454 E.01114
M204 S10000
G1 X121.5 Y112 F30000
; LINE_WIDTH: 0.523028
G1 F1200
M204 S4000
G1 X121.5 Y105.06 E.11443
; CHANGE_LAYER
; Z_HEIGHT: 7.32
; LAYER_HEIGHT: 0.0800004
; WIPE_START
G1 F9000
G1 X121.5 Y107.06 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 90/105
; update layer progress
M73 L90
M991 S0 P89 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z7.84 I-1.805 J.271 P1  F30000
G1 X122.372 Y112.872 Z7.84
G1 Z7.32
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S4000
G1 X120.628 Y112.872 E.02461
G1 X120.628 Y104.128 E.12337
G1 X122.372 Y104.128 E.02461
G1 X122.372 Y112.812 E.12252
M204 S250
G1 X122.79 Y113.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S2000
G1 X120.21 Y113.29 E.03388
G1 X120.21 Y103.71 E.12579
G1 X122.79 Y103.71 E.03388
G1 X122.79 Y113.23 E.125
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; WIPE_START
G1 F3600
M204 S4000
G1 X120.791 Y113.276 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X121.954 Y112.454 Z7.92 F30000
G1 Z7.32
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F1200
M204 S4000
G1 X121.954 Y104.546 E.10384
G1 X121.046 Y104.546 E.01193
G1 X121.046 Y112.454 E.10384
G1 X121.894 Y112.454 E.01114
M204 S10000
G1 X121.5 Y112 F30000
; LINE_WIDTH: 0.523028
G1 F1200
M204 S4000
G1 X121.5 Y105.06 E.11443
; CHANGE_LAYER
; Z_HEIGHT: 7.4
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X121.5 Y107.06 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 91/105
; update layer progress
M73 L91
M991 S0 P90 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z7.92 I-1.805 J.271 P1  F30000
G1 X122.372 Y112.872 Z7.92
G1 Z7.4
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S4000
G1 X120.628 Y112.872 E.02461
G1 X120.628 Y104.128 E.12337
G1 X122.372 Y104.128 E.02461
G1 X122.372 Y112.812 E.12252
M204 S250
G1 X122.79 Y113.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S2000
G1 X120.21 Y113.29 E.03388
G1 X120.21 Y103.71 E.12579
G1 X122.79 Y103.71 E.03388
G1 X122.79 Y113.23 E.125
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; WIPE_START
G1 F3600
M204 S4000
G1 X120.791 Y113.276 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X121.954 Y112.454 Z8 F30000
G1 Z7.4
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F1200
M204 S4000
G1 X121.954 Y104.546 E.10384
G1 X121.046 Y104.546 E.01193
G1 X121.046 Y112.454 E.10384
G1 X121.894 Y112.454 E.01114
M204 S10000
G1 X121.5 Y112 F30000
; LINE_WIDTH: 0.523028
G1 F1200
M204 S4000
G1 X121.5 Y105.06 E.11443
; CHANGE_LAYER
; Z_HEIGHT: 7.48
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X121.5 Y107.06 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 92/105
; update layer progress
M73 L92
M991 S0 P91 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z8 I-1.805 J.271 P1  F30000
G1 X122.372 Y112.872 Z8
G1 Z7.48
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S4000
G1 X120.628 Y112.872 E.02461
G1 X120.628 Y104.128 E.12337
G1 X122.372 Y104.128 E.02461
G1 X122.372 Y112.812 E.12252
M204 S250
G1 X122.79 Y113.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S2000
G1 X120.21 Y113.29 E.03388
G1 X120.21 Y103.71 E.12579
G1 X122.79 Y103.71 E.03388
G1 X122.79 Y113.23 E.125
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; WIPE_START
G1 F3600
M204 S4000
G1 X120.791 Y113.276 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X121.954 Y112.454 Z8.08 F30000
G1 Z7.48
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F1200
M204 S4000
G1 X121.954 Y104.546 E.10384
G1 X121.046 Y104.546 E.01193
G1 X121.046 Y112.454 E.10384
G1 X121.894 Y112.454 E.01114
M204 S10000
M73 P95 R1
G1 X121.5 Y112 F30000
; LINE_WIDTH: 0.523028
G1 F1200
M204 S4000
G1 X121.5 Y105.06 E.11443
; CHANGE_LAYER
; Z_HEIGHT: 7.56
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X121.5 Y107.06 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 93/105
; update layer progress
M73 L93
M991 S0 P92 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z8.08 I-1.805 J.271 P1  F30000
G1 X122.372 Y112.872 Z8.08
G1 Z7.56
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S4000
G1 X120.628 Y112.872 E.02461
G1 X120.628 Y104.128 E.12337
G1 X122.372 Y104.128 E.02461
G1 X122.372 Y112.812 E.12252
M204 S250
G1 X122.79 Y113.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S2000
G1 X120.21 Y113.29 E.03388
G1 X120.21 Y103.71 E.12579
G1 X122.79 Y103.71 E.03388
G1 X122.79 Y113.23 E.125
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; WIPE_START
G1 F3600
M204 S4000
G1 X120.791 Y113.276 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X121.954 Y112.454 Z8.16 F30000
G1 Z7.56
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F1200
M204 S4000
G1 X121.954 Y104.546 E.10384
G1 X121.046 Y104.546 E.01193
G1 X121.046 Y112.454 E.10384
G1 X121.894 Y112.454 E.01114
M204 S10000
G1 X121.5 Y112 F30000
; LINE_WIDTH: 0.523028
G1 F1200
M204 S4000
G1 X121.5 Y105.06 E.11443
; CHANGE_LAYER
; Z_HEIGHT: 7.64
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X121.5 Y107.06 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 94/105
; update layer progress
M73 L94
M991 S0 P93 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z8.16 I-1.805 J.271 P1  F30000
G1 X122.372 Y112.872 Z8.16
G1 Z7.64
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S4000
G1 X120.628 Y112.872 E.02461
G1 X120.628 Y104.128 E.12337
G1 X122.372 Y104.128 E.02461
G1 X122.372 Y112.812 E.12252
M204 S250
G1 X122.79 Y113.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S2000
G1 X120.21 Y113.29 E.03388
G1 X120.21 Y103.71 E.12579
G1 X122.79 Y103.71 E.03388
G1 X122.79 Y113.23 E.125
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; WIPE_START
G1 F3600
M204 S4000
G1 X120.791 Y113.276 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X121.954 Y112.454 Z8.24 F30000
G1 Z7.64
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F1200
M204 S4000
G1 X121.954 Y104.546 E.10384
G1 X121.046 Y104.546 E.01193
G1 X121.046 Y112.454 E.10384
G1 X121.894 Y112.454 E.01114
M204 S10000
G1 X121.5 Y112 F30000
; LINE_WIDTH: 0.523028
G1 F1200
M204 S4000
G1 X121.5 Y105.06 E.11443
; CHANGE_LAYER
; Z_HEIGHT: 7.72
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X121.5 Y107.06 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 95/105
; update layer progress
M73 L95
M991 S0 P94 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z8.24 I-1.805 J.271 P1  F30000
G1 X122.372 Y112.872 Z8.24
G1 Z7.72
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S4000
G1 X120.628 Y112.872 E.02461
G1 X120.628 Y104.128 E.12337
G1 X122.372 Y104.128 E.02461
G1 X122.372 Y112.812 E.12252
M204 S250
G1 X122.79 Y113.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S2000
G1 X120.21 Y113.29 E.03388
G1 X120.21 Y103.71 E.12579
G1 X122.79 Y103.71 E.03388
G1 X122.79 Y113.23 E.125
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; WIPE_START
G1 F3600
M204 S4000
G1 X120.791 Y113.276 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X121.954 Y112.454 Z8.32 F30000
G1 Z7.72
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F1200
M204 S4000
G1 X121.954 Y104.546 E.10384
G1 X121.046 Y104.546 E.01193
G1 X121.046 Y112.454 E.10384
G1 X121.894 Y112.454 E.01114
M204 S10000
G1 X121.5 Y112 F30000
; LINE_WIDTH: 0.523028
G1 F1200
M204 S4000
G1 X121.5 Y105.06 E.11443
; CHANGE_LAYER
; Z_HEIGHT: 7.8
; LAYER_HEIGHT: 0.0800004
; WIPE_START
G1 F9000
G1 X121.5 Y107.06 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 96/105
; update layer progress
M73 L96
M991 S0 P95 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z8.32 I-1.805 J.271 P1  F30000
G1 X122.372 Y112.872 Z8.32
G1 Z7.8
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S4000
G1 X120.628 Y112.872 E.02461
G1 X120.628 Y104.128 E.12337
G1 X122.372 Y104.128 E.02461
G1 X122.372 Y112.812 E.12252
M204 S250
G1 X122.79 Y113.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S2000
G1 X120.21 Y113.29 E.03388
G1 X120.21 Y103.71 E.12579
G1 X122.79 Y103.71 E.03388
G1 X122.79 Y113.23 E.125
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; WIPE_START
G1 F3600
M204 S4000
G1 X120.791 Y113.276 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X121.954 Y112.454 Z8.4 F30000
G1 Z7.8
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F1200
M204 S4000
G1 X121.954 Y104.546 E.10384
G1 X121.046 Y104.546 E.01193
G1 X121.046 Y112.454 E.10384
G1 X121.894 Y112.454 E.01114
M204 S10000
G1 X121.5 Y112 F30000
; LINE_WIDTH: 0.523028
G1 F1200
M204 S4000
G1 X121.5 Y105.06 E.11443
; CHANGE_LAYER
; Z_HEIGHT: 7.88
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X121.5 Y107.06 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 97/105
; update layer progress
M73 L97
M991 S0 P96 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
M73 P96 R1
G3 Z8.4 I-1.805 J.271 P1  F30000
G1 X122.372 Y112.872 Z8.4
G1 Z7.88
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S4000
G1 X120.628 Y112.872 E.02461
G1 X120.628 Y104.128 E.12337
G1 X122.372 Y104.128 E.02461
G1 X122.372 Y112.812 E.12252
M204 S250
G1 X122.79 Y113.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S2000
G1 X120.21 Y113.29 E.03388
G1 X120.21 Y103.71 E.12579
G1 X122.79 Y103.71 E.03388
G1 X122.79 Y113.23 E.125
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; WIPE_START
G1 F3600
M204 S4000
G1 X120.791 Y113.276 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X121.954 Y112.454 Z8.48 F30000
G1 Z7.88
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F1200
M204 S4000
G1 X121.954 Y104.546 E.10384
G1 X121.046 Y104.546 E.01193
G1 X121.046 Y112.454 E.10384
G1 X121.894 Y112.454 E.01114
M204 S10000
G1 X121.5 Y112 F30000
; LINE_WIDTH: 0.523028
G1 F1200
M204 S4000
G1 X121.5 Y105.06 E.11443
; CHANGE_LAYER
; Z_HEIGHT: 7.96
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X121.5 Y107.06 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 98/105
; update layer progress
M73 L98
M991 S0 P97 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z8.48 I-1.805 J.271 P1  F30000
G1 X122.372 Y112.872 Z8.48
G1 Z7.96
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S4000
G1 X120.628 Y112.872 E.02461
G1 X120.628 Y104.128 E.12337
G1 X122.372 Y104.128 E.02461
G1 X122.372 Y112.812 E.12252
M204 S250
G1 X122.79 Y113.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S2000
G1 X120.21 Y113.29 E.03388
G1 X120.21 Y103.71 E.12579
G1 X122.79 Y103.71 E.03388
G1 X122.79 Y113.23 E.125
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; WIPE_START
G1 F3600
M204 S4000
G1 X120.791 Y113.276 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X121.954 Y112.454 Z8.56 F30000
G1 Z7.96
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F1200
M204 S4000
G1 X121.954 Y104.546 E.10384
G1 X121.046 Y104.546 E.01193
M73 P96 R0
G1 X121.046 Y112.454 E.10384
G1 X121.894 Y112.454 E.01114
M204 S10000
G1 X121.5 Y112 F30000
; LINE_WIDTH: 0.523028
G1 F1200
M204 S4000
G1 X121.5 Y105.06 E.11443
; CHANGE_LAYER
; Z_HEIGHT: 8.04
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X121.5 Y107.06 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 99/105
; update layer progress
M73 L99
M991 S0 P98 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z8.56 I-1.805 J.271 P1  F30000
G1 X122.372 Y112.872 Z8.56
G1 Z8.04
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S4000
G1 X120.628 Y112.872 E.02461
G1 X120.628 Y104.128 E.12337
G1 X122.372 Y104.128 E.02461
G1 X122.372 Y112.812 E.12252
M204 S250
G1 X122.79 Y113.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S2000
G1 X120.21 Y113.29 E.03388
G1 X120.21 Y103.71 E.12579
G1 X122.79 Y103.71 E.03388
G1 X122.79 Y113.23 E.125
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; WIPE_START
G1 F3600
M204 S4000
G1 X120.791 Y113.276 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X121.954 Y112.454 Z8.64 F30000
G1 Z8.04
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F1200
M204 S4000
G1 X121.954 Y104.546 E.10384
G1 X121.046 Y104.546 E.01193
G1 X121.046 Y112.454 E.10384
G1 X121.894 Y112.454 E.01114
M204 S10000
G1 X121.5 Y112 F30000
; LINE_WIDTH: 0.523028
G1 F1200
M204 S4000
G1 X121.5 Y105.06 E.11443
; CHANGE_LAYER
; Z_HEIGHT: 8.12
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X121.5 Y107.06 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 100/105
; update layer progress
M73 L100
M991 S0 P99 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z8.64 I-1.805 J.271 P1  F30000
G1 X122.372 Y112.872 Z8.64
G1 Z8.12
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S4000
G1 X120.628 Y112.872 E.02461
G1 X120.628 Y104.128 E.12337
G1 X122.372 Y104.128 E.02461
G1 X122.372 Y112.812 E.12252
M204 S250
G1 X122.79 Y113.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S2000
G1 X120.21 Y113.29 E.03388
G1 X120.21 Y103.71 E.12579
G1 X122.79 Y103.71 E.03388
G1 X122.79 Y113.23 E.125
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; WIPE_START
G1 F3600
M204 S4000
G1 X120.791 Y113.276 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X121.954 Y112.454 Z8.72 F30000
G1 Z8.12
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F1200
M204 S4000
G1 X121.954 Y104.546 E.10384
G1 X121.046 Y104.546 E.01193
G1 X121.046 Y112.454 E.10384
G1 X121.894 Y112.454 E.01114
M204 S10000
G1 X121.5 Y112 F30000
; LINE_WIDTH: 0.523028
G1 F1200
M204 S4000
G1 X121.5 Y105.06 E.11443
; CHANGE_LAYER
; Z_HEIGHT: 8.2
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X121.5 Y107.06 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 101/105
; update layer progress
M73 L101
M991 S0 P100 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z8.72 I-1.805 J.271 P1  F30000
G1 X122.372 Y112.872 Z8.72
G1 Z8.2
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S4000
G1 X120.628 Y112.872 E.02461
G1 X120.628 Y104.128 E.12337
G1 X122.372 Y104.128 E.02461
G1 X122.372 Y112.812 E.12252
M204 S250
M73 P97 R0
G1 X122.79 Y113.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S2000
G1 X120.21 Y113.29 E.03388
G1 X120.21 Y103.71 E.12579
G1 X122.79 Y103.71 E.03388
G1 X122.79 Y113.23 E.125
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; WIPE_START
G1 F3600
M204 S4000
G1 X120.791 Y113.276 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X121.954 Y112.454 Z8.8 F30000
G1 Z8.2
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F1200
M204 S4000
G1 X121.954 Y104.546 E.10384
G1 X121.046 Y104.546 E.01193
G1 X121.046 Y112.454 E.10384
G1 X121.894 Y112.454 E.01114
M204 S10000
G1 X121.5 Y112 F30000
; LINE_WIDTH: 0.523028
G1 F1200
M204 S4000
G1 X121.5 Y105.06 E.11443
; CHANGE_LAYER
; Z_HEIGHT: 8.28
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X121.5 Y107.06 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 102/105
; update layer progress
M73 L102
M991 S0 P101 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z8.8 I-1.805 J.271 P1  F30000
G1 X122.372 Y112.872 Z8.8
G1 Z8.28
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S4000
G1 X120.628 Y112.872 E.02461
G1 X120.628 Y104.128 E.12337
G1 X122.372 Y104.128 E.02461
G1 X122.372 Y112.812 E.12252
M204 S250
G1 X122.79 Y113.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S2000
G1 X120.21 Y113.29 E.03388
G1 X120.21 Y103.71 E.12579
G1 X122.79 Y103.71 E.03388
G1 X122.79 Y113.23 E.125
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; WIPE_START
G1 F3600
M204 S4000
G1 X120.791 Y113.276 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X121.954 Y112.454 Z8.88 F30000
G1 Z8.28
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F1200
M204 S4000
G1 X121.954 Y104.546 E.10384
G1 X121.046 Y104.546 E.01193
G1 X121.046 Y112.454 E.10384
G1 X121.894 Y112.454 E.01114
M204 S10000
G1 X121.5 Y112 F30000
; LINE_WIDTH: 0.523028
G1 F1200
M204 S4000
G1 X121.5 Y105.06 E.11443
; CHANGE_LAYER
; Z_HEIGHT: 8.36
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X121.5 Y107.06 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 103/105
; update layer progress
M73 L103
M991 S0 P102 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z8.88 I-1.805 J.271 P1  F30000
G1 X122.372 Y112.872 Z8.88
G1 Z8.36
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S4000
G1 X120.628 Y112.872 E.02461
G1 X120.628 Y104.128 E.12337
G1 X122.372 Y104.128 E.02461
G1 X122.372 Y112.812 E.12252
M204 S250
G1 X122.79 Y113.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S2000
G1 X120.21 Y113.29 E.03388
G1 X120.21 Y103.71 E.12579
G1 X122.79 Y103.71 E.03388
G1 X122.79 Y113.23 E.125
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; WIPE_START
G1 F3600
M204 S4000
G1 X120.791 Y113.276 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X121.954 Y112.454 Z8.96 F30000
G1 Z8.36
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F1200
M204 S4000
G1 X121.954 Y104.546 E.10384
G1 X121.046 Y104.546 E.01193
G1 X121.046 Y112.454 E.10384
G1 X121.894 Y112.454 E.01114
M204 S10000
G1 X121.5 Y112 F30000
; LINE_WIDTH: 0.523028
G1 F1200
M204 S4000
G1 X121.5 Y105.06 E.11443
; CHANGE_LAYER
; Z_HEIGHT: 8.44
; LAYER_HEIGHT: 0.0799999
; WIPE_START
G1 F9000
G1 X121.5 Y107.06 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 104/105
; update layer progress
M73 L104
M991 S0 P103 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z8.96 I-1.805 J.271 P1  F30000
G1 X122.372 Y112.872 Z8.96
G1 Z8.44
G1 E.4 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F1200
M204 S4000
G1 X120.628 Y112.872 E.02461
G1 X120.628 Y104.128 E.12337
G1 X122.372 Y104.128 E.02461
G1 X122.372 Y112.812 E.12252
M204 S250
G1 X122.79 Y113.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1200
M204 S2000
G1 X120.21 Y113.29 E.03388
G1 X120.21 Y103.71 E.12579
G1 X122.79 Y103.71 E.03388
G1 X122.79 Y113.23 E.125
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; WIPE_START
G1 F3600
M204 S4000
G1 X120.791 Y113.276 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X121.954 Y112.454 Z9.04 F30000
G1 Z8.44
G1 E.4 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.419998
G1 F1200
M204 S4000
G1 X121.954 Y104.546 E.10384
G1 X121.046 Y104.546 E.01193
G1 X121.046 Y112.454 E.10384
G1 X121.894 Y112.454 E.01114
M204 S10000
G1 X121.5 Y112 F30000
; LINE_WIDTH: 0.523028
G1 F1200
M204 S4000
G1 X121.5 Y105.06 E.11443
; CHANGE_LAYER
; Z_HEIGHT: 8.52
; LAYER_HEIGHT: 0.0800009
; WIPE_START
G1 F9000
G1 X121.5 Y107.06 E-.38
; WIPE_END
G1 E-.02 F1800
; layer num/total_layer_count: 105/105
; update layer progress
M73 L105
M991 S0 P104 ;notify layer change
; OBJECT_ID: 80
M204 S10000
G17
G3 Z9.04 I-1.788 J.37 P1  F30000
G1 X122.79 Y113.29 Z9.04
G1 Z8.52
G1 E.4 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1315
M204 S2000
G1 X120.21 Y113.29 E.03388
G1 X120.21 Y103.71 E.12579
M73 P98 R0
G1 X122.79 Y103.71 E.03388
G1 X122.79 Y113.23 E.125
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END

; WIPE_START
G1 F3600
M204 S4000
G1 X120.791 Y113.276 E-.38
; WIPE_END
G1 E-.02 F1800
M204 S10000
G1 X122.568 Y104.332 Z9.12 F30000
G1 Z8.52
G1 E.4 F1800
; FEATURE: Top surface
G1 F1315
M204 S2000
G1 X122.168 Y103.932 E.00744
G1 X121.598 Y103.932
G1 X122.568 Y104.902 E.01802
G1 X122.568 Y105.472
G1 X121.028 Y103.932 E.0286
G1 X120.459 Y103.932
G1 X122.568 Y106.041 E.03918
G1 X122.568 Y106.611
G1 X120.432 Y104.474 E.03968
G1 X120.432 Y105.044
G1 X122.568 Y107.181 E.03968
G1 X122.568 Y107.751
G1 X120.432 Y105.614 E.03968
G1 X120.432 Y106.183
G1 X122.568 Y108.32 E.03968
G1 X122.568 Y108.89
G1 X120.432 Y106.753 E.03968
G1 X120.432 Y107.323
G1 X122.568 Y109.46 E.03968
G1 X122.568 Y110.029
G1 X120.432 Y107.892 E.03968
G1 X120.432 Y108.462
G1 X122.568 Y110.599 E.03968
G1 X122.568 Y111.169
G1 X120.432 Y109.032 E.03968
G1 X120.432 Y109.601
G1 X122.568 Y111.738 E.03968
G1 X122.568 Y112.308
G1 X120.432 Y110.171 E.03968
G1 X120.432 Y110.741
G1 X122.568 Y112.878 E.03968
G1 X122.189 Y113.068
G1 X120.432 Y111.311 E.03264
G1 X120.432 Y111.88
G1 X121.62 Y113.068 E.02206
G1 X121.05 Y113.068
G1 X120.432 Y112.45 E.01149
; close powerlost recovery
M1003 S0
; WIPE_START
G1 F9000
M204 S4000
G1 X121.05 Y113.068 E-.16621
G1 X121.62 Y113.068 E-.10824
G1 X121.227 Y112.676 E-.10555
; WIPE_END
G1 E-.02 F1800
M204 S10000
G17
G3 Z9.12 I1.825 J0 P1  F30000
M106 S0
M106 P2 S0
M981 S0 P20000 ; close spaghetti detector
; FEATURE: Custom
; MACHINE_END_GCODE_START
; filament end gcode 

;===== date: 20240528 =====================
M400 ; wait for buffer to clear
G92 E0 ; zero the extruder
G1 E-0.8 F1800 ; retract
G1 Z9.02 F900 ; lower z a little
G1 X65 Y245 F12000 ; move to safe pos
G1 Y265 F3000

G1 X65 Y245 F12000
G1 Y265 F3000
M140 S0 ; turn off bed
M106 S0 ; turn off fan
M106 P2 S0 ; turn off remote part cooling fan
M106 P3 S0 ; turn off chamber cooling fan

G1 X100 F12000 ; wipe
; pull back filament to AMS
M620 S255
G1 X20 Y50 F12000
G1 Y-3
T255
G1 X65 F12000
G1 Y265
G1 X100 F12000 ; wipe
M621 S255
M104 S0 ; turn off hotend

M622.1 S1 ; for prev firware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
    M400 ; wait all motion done
    M991 S0 P-1 ;end smooth timelapse at safe pos
    M400 S3 ;wait for last picture to be taken
M623; end of "timelapse_record_flag"

M400 ; wait all motion done
M17 S
M17 Z0.4 ; lower z motor current to reduce impact if there is something in the bottom

    G1 Z108.52 F600
    G1 Z106.52

M400 P100
M17 R ; restore z current

M220 S100  ; Reset feedrate magnitude
M201.2 K1.0 ; Reset acc magnitude
M73.2   R1.0 ;Reset left time magnitude
M1002 set_gcode_claim_speed_level : 0
;=====printer finish  sound=========
M17
M400 S1
M1006 S1
M1006 A0 B20 L100 C37 D20 M40 E42 F20 N60
M1006 A0 B10 L100 C44 D10 M60 E44 F10 N60
M1006 A0 B10 L100 C46 D10 M80 E46 F10 N80
M1006 A44 B20 L100 C39 D20 M60 E48 F20 N60
M1006 A0 B10 L100 C44 D10 M60 E44 F10 N60
M1006 A0 B10 L100 C0 D10 M60 E0 F10 N60
M1006 A0 B10 L100 C39 D10 M60 E39 F10 N60
M1006 A0 B10 L100 C0 D10 M60 E0 F10 N60
M1006 A0 B10 L100 C44 D10 M60 E44 F10 N60
M1006 A0 B10 L100 C0 D10 M60 E0 F10 N60
M1006 A0 B10 L100 C39 D10 M60 E39 F10 N60
M1006 A0 B10 L100 C0 D10 M60 E0 F10 N60
M1006 A0 B10 L100 C48 D10 M60 E44 F10 N100
M1006 A0 B10 L100 C0 D10 M60 E0 F10  N100
M1006 A49 B20 L100 C44 D20 M100 E41 F20 N100
M1006 A0 B20 L100 C0 D20 M60 E0 F20 N100
M1006 A0 B20 L100 C37 D20 M30 E37 F20 N60
M1006 W

M17 X0.8 Y0.8 Z0.5 ; lower motor current to 45% power
M960 S5 P0 ; turn off logo lamp
M73 P100 R0
; EXECUTABLE_BLOCK_END

