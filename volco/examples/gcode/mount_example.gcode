; HEADER_BLOCK_START
; BambuStudio 02.00.01.50
; model printing time: 8m 16s; total estimated time: 15m 2s
; total layer number: 40
; total filament length [mm] : 834.90
; total filament volume [cm^3] : 2008.16
; total filament weight [g] : 2.53
; filament_density: 1.26,1.26
; filament_diameter: 1.75,1.75
; max_z_height: 8.00
; HEADER_BLOCK_END

; CONFIG_BLOCK_START
; accel_to_decel_enable = 0
; accel_to_decel_factor = 50%
; activate_air_filtration = 0,0
; additional_cooling_fan_speed = 70,70
; apply_scarf_seam_on_circles = 1
; auxiliary_fan = 1
; bed_custom_model = C:/Program Files/Bambu Studio/resources/profiles/BBL/bbl-3dp-X1.stl
; bed_custom_texture = 
; bed_exclude_area = 0x0,18x0,18x28,0x28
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
; chamber_temperatures = 0,0
; change_filament_gcode = M620 S[next_extruder]A\nM204 S9000\nG1 Z{max_layer_z + 3.0} F1200\n\nG1 X70 F21000\nG1 Y245\nG1 Y265 F3000\nM400\nM106 P1 S0\nM106 P2 S0\n{if old_filament_temp > 142 && next_extruder < 255}\nM104 S[old_filament_temp]\n{endif}\nG1 X90 F3000\nG1 Y255 F4000\nG1 X100 F5000\nG1 X120 F15000\n{if long_retraction_when_cut && retraction_distance_when_cut > 2}\nG1 E-[retraction_distance_when_cut] F200\nM400\n{endif}\nG1 X20 Y50 F21000\nG1 Y-3\n{if toolchange_count == 2}\n; get travel path for change filament\nM620.1 X[travel_point_1_x] Y[travel_point_1_y] F21000 P0\nM620.1 X[travel_point_2_x] Y[travel_point_2_y] F21000 P1\nM620.1 X[travel_point_3_x] Y[travel_point_3_y] F21000 P2\n{endif}\nM620.1 E F[old_filament_e_feedrate] T{nozzle_temperature_range_high[previous_extruder]}\nT[next_extruder]\nM620.1 E F[new_filament_e_feedrate] T{nozzle_temperature_range_high[next_extruder]}\n\n{if next_extruder < 255}\nM400\n{if long_retraction_when_cut && retraction_distance_when_cut > 2}\nG1 E{retraction_distance_when_cut - 2} F200\nG1 E2 F20\nM400\n{endif}\nG92 E0\n{if flush_length_1 > 1}\nM83\n; FLUSH_START\n; always use highest temperature to flush\nM400\n{if filament_type[next_extruder] == "PETG"}\nM109 S260\n{elsif filament_type[next_extruder] == "PVA"}\nM109 S210\n{else}\nM109 S[nozzle_temperature_range_high]\n{endif}\n{if flush_length_1 > 23.7}\nG1 E23.7 F{old_filament_e_feedrate} ; do not need pulsatile flushing for start part\nG1 E{(flush_length_1 - 23.7) * 0.02} F50\nG1 E{(flush_length_1 - 23.7) * 0.23} F{old_filament_e_feedrate}\nG1 E{(flush_length_1 - 23.7) * 0.02} F50\nG1 E{(flush_length_1 - 23.7) * 0.23} F{new_filament_e_feedrate}\nG1 E{(flush_length_1 - 23.7) * 0.02} F50\nG1 E{(flush_length_1 - 23.7) * 0.23} F{new_filament_e_feedrate}\nG1 E{(flush_length_1 - 23.7) * 0.02} F50\nG1 E{(flush_length_1 - 23.7) * 0.23} F{new_filament_e_feedrate}\n{else}\nG1 E{flush_length_1} F{old_filament_e_feedrate}\n{endif}\n; FLUSH_END\nG1 E-[old_retract_length_toolchange] F1800\nG1 E[old_retract_length_toolchange] F300\n{endif}\n\n{if flush_length_2 > 1}\n\nG91\nG1 X3 F12000; move aside to extrude\nG90\nM83\n\n; FLUSH_START\nG1 E{flush_length_2 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_2 * 0.02} F50\nG1 E{flush_length_2 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_2 * 0.02} F50\nG1 E{flush_length_2 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_2 * 0.02} F50\nG1 E{flush_length_2 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_2 * 0.02} F50\nG1 E{flush_length_2 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_2 * 0.02} F50\n; FLUSH_END\nG1 E-[new_retract_length_toolchange] F1800\nG1 E[new_retract_length_toolchange] F300\n{endif}\n\n{if flush_length_3 > 1}\n\nG91\nG1 X3 F12000; move aside to extrude\nG90\nM83\n\n; FLUSH_START\nG1 E{flush_length_3 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_3 * 0.02} F50\nG1 E{flush_length_3 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_3 * 0.02} F50\nG1 E{flush_length_3 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_3 * 0.02} F50\nG1 E{flush_length_3 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_3 * 0.02} F50\nG1 E{flush_length_3 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_3 * 0.02} F50\n; FLUSH_END\nG1 E-[new_retract_length_toolchange] F1800\nG1 E[new_retract_length_toolchange] F300\n{endif}\n\n{if flush_length_4 > 1}\n\nG91\nG1 X3 F12000; move aside to extrude\nG90\nM83\n\n; FLUSH_START\nG1 E{flush_length_4 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_4 * 0.02} F50\nG1 E{flush_length_4 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_4 * 0.02} F50\nG1 E{flush_length_4 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_4 * 0.02} F50\nG1 E{flush_length_4 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_4 * 0.02} F50\nG1 E{flush_length_4 * 0.18} F{new_filament_e_feedrate}\nG1 E{flush_length_4 * 0.02} F50\n; FLUSH_END\n{endif}\n; FLUSH_START\nM400\nM109 S[new_filament_temp]\nG1 E2 F{new_filament_e_feedrate} ;Compensate for filament spillage during waiting temperature\n; FLUSH_END\nM400\nG92 E0\nG1 E-[new_retract_length_toolchange] F1800\nM106 P1 S255\nM400 S3\n\nG1 X70 F5000\nG1 X90 F3000\nG1 Y255 F4000\nG1 X105 F5000\nG1 Y265 F5000\nG1 X70 F10000\nG1 X100 F5000\nG1 X70 F10000\nG1 X100 F5000\n\nG1 X70 F10000\nG1 X80 F15000\nG1 X60\nG1 X80\nG1 X60\nG1 X80 ; shake to put down garbage\nG1 X100 F5000\nG1 X165 F15000; wipe and shake\nG1 Y256 ; move Y to aside, prevent collision\nM400\nG1 Z{max_layer_z + 3.0} F3000\n{if layer_z <= (initial_layer_print_height + 0.001)}\nM204 S[initial_layer_acceleration]\n{else}\nM204 S[default_acceleration]\n{endif}\n{else}\nG1 X[x_after_toolchange] Y[y_after_toolchange] Z[z_after_toolchange] F12000\n{endif}\nM621 S[next_extruder]A\n
; circle_compensation_manual_offset = 0
; circle_compensation_speed = 200,200
; close_fan_the_first_x_layers = 1,1
; complete_print_exhaust_fan_speed = 70,70
; cool_plate_temp = 35,35
; cool_plate_temp_initial_layer = 35,35
; counter_coef_1 = 0,0
; counter_coef_2 = 0.008,0.008
; counter_coef_3 = -0.041,-0.041
; counter_limit_max = 0.033,0.033
; counter_limit_min = -0.035,-0.035
; curr_bed_type = Textured PEI Plate
; default_acceleration = 10000
; default_filament_colour = ;
; default_filament_profile = "Bambu PLA Basic @BBL X1C"
; default_jerk = 0
; default_nozzle_volume_type = Standard
; default_print_profile = 0.20mm Standard @BBL X1C
; deretraction_speed = 30
; detect_floating_vertical_shell = 1
; detect_narrow_internal_solid_infill = 1
; detect_overhang_wall = 1
; detect_thin_wall = 0
; diameter_limit = 50,50
; different_settings_to_system = ;;;bed_custom_model;machine_start_gcode
; draft_shield = disabled
; during_print_exhaust_fan_speed = 70,70
; elefant_foot_compensation = 0.15
; enable_arc_fitting = 1
; enable_circle_compensation = 0
; enable_long_retraction_when_cut = 1
; enable_overhang_bridge_fan = 1,1
; enable_overhang_speed = 1
; enable_pre_heating = 0
; enable_pressure_advance = 0,0
; enable_prime_tower = 0
; enable_support = 0
; enforce_support_layers = 0
; eng_plate_temp = 0,0
; eng_plate_temp_initial_layer = 0,0
; ensure_vertical_shell_thickness = enabled
; exclude_object = 1
; extruder_ams_count = 1#0|4#0;
; extruder_clearance_dist_to_rod = 33
; extruder_clearance_height_to_lid = 90
; extruder_clearance_height_to_rod = 34
; extruder_clearance_max_radius = 68
; extruder_colour = #018001
; extruder_offset = 0x2
; extruder_printable_area = 
; extruder_type = Direct Drive
; extruder_variant_list = "Direct Drive Standard"
; fan_cooling_layer_time = 100,100
; fan_max_speed = 100,100
; fan_min_speed = 100,100
; filament_adhesiveness_category = 100,100
; filament_change_length = 5,5
; filament_colour = #545454;#FFFF00
; filament_cost = 24.99,24.99
; filament_density = 1.26,1.26
; filament_diameter = 1.75,1.75
; filament_end_gcode = "; filament end gcode \n\n";"; filament end gcode \n\n"
; filament_extruder_variant = "Direct Drive Standard";"Direct Drive Standard"
; filament_flow_ratio = 0.98,0.98
; filament_ids = GFA00;GFA00
; filament_is_support = 0,0
; filament_long_retractions_when_cut = 1,1
; filament_map = 1,1
; filament_map_mode = Auto For Flush
; filament_max_volumetric_speed = 21,21
; filament_minimal_purge_on_wipe_tower = 15,15
; filament_notes = 
; filament_pre_cooling_temperature = 0,0
; filament_prime_volume = 30,30
; filament_ramming_travel_time = 0,0
; filament_ramming_volumetric_speed = -1,-1
; filament_retraction_distances_when_cut = 18,18
; filament_scarf_gap = 0%,0%
; filament_scarf_height = 10%,10%
; filament_scarf_length = 10,10
; filament_scarf_seam_type = none,none
; filament_self_index = 1,2
; filament_settings_id = "Bambu PLA Basic @BBL X1C";"Bambu PLA Basic @BBL X1C"
; filament_shrink = 100%,100%
; filament_soluble = 0,0
; filament_start_gcode = "; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\nM142 P1 R35 S40\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}";"; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\nM142 P1 R35 S40\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}"
; filament_type = PLA;PLA
; filament_vendor = "Bambu Lab";"Bambu Lab"
; filename_format = {input_filename_base}_{filament_type[0]}_{print_time}.gcode
; filter_out_gap_fill = 0
; first_layer_print_sequence = 0
; flush_into_infill = 0
; flush_into_objects = 0
; flush_into_support = 1
; flush_multiplier = 1
; flush_volumes_matrix = 0,377,261,0
; flush_volumes_vector = 140,140,140,140
; full_fan_speed_layer = 0,0
; fuzzy_skin = none
; fuzzy_skin_point_distance = 0.8
; fuzzy_skin_thickness = 0.3
; gap_infill_speed = 250
; gcode_add_line_number = 0
; gcode_flavor = marlin
; grab_length = 0
; has_scarf_joint_seam = 1
; head_wrap_detect_zone = 
; hole_coef_1 = 0,0
; hole_coef_2 = -0.008,-0.008
; hole_coef_3 = 0.23415,0.23415
; hole_limit_max = 0.22,0.22
; hole_limit_min = 0.088,0.088
; host_type = octoprint
; hot_plate_temp = 55,55
; hot_plate_temp_initial_layer = 55,55
; hotend_cooling_rate = 2
; hotend_heating_rate = 2
; impact_strength_z = 13.8,13.8
; independent_support_layer_height = 1
; infill_combination = 0
; infill_direction = 45
; infill_jerk = 9
; infill_rotate_step = 0
; infill_shift_step = 0.4
; infill_wall_overlap = 15%
; inherits_group = ;;;"Bambu Lab X1E 0.4 nozzle"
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
; layer_change_gcode = ; layer num/total_layer_count: {layer_num+1}/[total_layer_count]\n; update layer progress\nM73 L{layer_num+1}\nM991 S0 P{layer_num} ;notify layer change
; layer_height = 0.2
; line_width = 0.42
; long_retractions_when_cut = 0
; machine_end_gcode = ;===== date: 20240402 =====================\nM400 ; wait for buffer to clear\nG92 E0 ; zero the extruder\nG1 E-0.8 F1800 ; retract\nG1 Z{max_layer_z + 0.5} F900 ; lower z a little\nG1 X65 Y245 F12000 ; move to safe pos \nG1 Y265 F3000\n\nG1 X65 Y245 F12000\nG1 Y265 F3000\nM141 S0 ; turn off chamber \nM140 S0 ; turn off bed\nM106 S0 ; turn off fan\nM106 P2 S0 ; turn off remote part cooling fan\nM106 P3 S0 ; turn off chamber cooling fan\n\nG1 X100 F12000 ; wipe\n; pull back filament to AMS\nM620 S255\nG1 X20 Y50 F12000\nG1 Y-3\nT255\nG1 X65 F12000\nG1 Y265\nG1 X100 F12000 ; wipe\nM621 S255\nM104 S0 ; turn off hotend\n\nM622.1 S1 ; for prev firware, default turned on\nM1002 judge_flag timelapse_record_flag\nM622 J1\n    M400 ; wait all motion done\n    M991 S0 P-1 ;end smooth timelapse at safe pos\n    M400 S3 ;wait for last picture to be taken\nM623; end of "timelapse_record_flag"\n\nM400 ; wait all motion done\nM17 S\nM17 Z0.4 ; lower z motor current to reduce impact if there is something in the bottom\n{if (max_layer_z + 100.0) < 250}\n    G1 Z{max_layer_z + 100.0} F600\n    G1 Z{max_layer_z +98.0}\n{else}\n    G1 Z250 F600\n    G1 Z248\n{endif}\nM400 P100\nM17 R ; restore z current\n\nM220 S100  ; Reset feedrate magnitude\nM201.2 K1.0 ; Reset acc magnitude\nM73.2   R1.0 ;Reset left time magnitude\nM1002 set_gcode_claim_speed_level : 0\n\nM17 X0.8 Y0.8 Z0.5 ; lower motor current to 45% power\nM960 S5 P0 ; turn off logo lamp\n\n
; machine_load_filament_time = 29
; machine_max_acceleration_e = 5000,5000
; machine_max_acceleration_extruding = 20000,20000
; machine_max_acceleration_retracting = 5000,5000
; machine_max_acceleration_travel = 9000,9000
; machine_max_acceleration_x = 20000,20000
; machine_max_acceleration_y = 20000,20000
; machine_max_acceleration_z = 500,200
; machine_max_jerk_e = 2.5,2.5
; machine_max_jerk_x = 9,9
; machine_max_jerk_y = 9,9
; machine_max_jerk_z = 3,3
; machine_max_speed_e = 30,30
; machine_max_speed_x = 500,200
; machine_max_speed_y = 500,200
; machine_max_speed_z = 20,20
; machine_min_extruding_rate = 0,0
; machine_min_travel_rate = 0,0
; machine_pause_gcode = M400 U1
; machine_start_gcode = ;===== machine: X1E =========================\n;===== date: 20250305 =====================\n;===== turn on the HB fan =================\nM104 S75 ;set extruder temp to turn on the HB fan and prevent filament oozing from nozzle\n;===== reset machine status =================\nG91\nM17 Z0.4 ; lower the z-motor current\nG380 S2 Z30 F300 ; G380 is same as G38; lower the hotbed , to prevent the nozzle is below the hotbed\nG380 S2 Z-25 F300 ;\nG1 Z5 F300;\nG90\nM17 X1.2 Y1.2 Z0.75 ; reset motor current to default\nM960 S5 P1 ; turn on logo lamp\nG90\nM220 S100 ;Reset Feedrate\nM221 S100 ;Reset Flowrate\nM73.2   R1.0 ;Reset left time magnitude\nM1002 set_gcode_claim_speed_level : 5\nM221 X0 Y0 Z0 ; turn off soft endstop to prevent protential logic problem\nG29.1 Z{+0.0} ; clear z-trim value first\nM204 S10000 ; init ACC set to 10m/s^2\n\n;==== if Chamber Cooling is necessary ====\n\n{if (filament_type[initial_no_support_extruder]=="PLA") || (filament_type[initial_no_support_extruder]=="PETG") || (filament_type[initial_no_support_extruder]=="TPU") || (filament_type[initial_no_support_extruder]=="PVA") || (filament_type[initial_no_support_extruder]=="PLA-CF") || (filament_type[initial_no_support_extruder]=="PETG-CF")}\nM1002 gcode_claim_action : 29\nG28\nG90\nG1 X60 F12000\nG1 Y245\nG1 Y265 F3000\nG1 Z75\nM140 S0 ; stop heatbed from heating\nM106 P2 S255 ; open auxiliary fan for cooling\nM106 P3 S255 ; open chamber fan for cooling\nM191 S0 ; wait for chamber temp\nM106 P3 S0 ; reset chamber fan cmd\nM106 P2 S0; reset auxiliary fan cmd\n{endif}\n\n;===== heatbed preheat ====================\nM1002 gcode_claim_action : 2\nM140 S[bed_temperature_initial_layer_single] ;set bed temp\nM190 S[bed_temperature_initial_layer_single] ;wait for bed temp\n\n{if scan_first_layer}\n;=========register first layer scan=====\nM977 S1 P60\n{endif}\n\n;=============turn on fans to prevent PLA jamming=================\n{if filament_type[initial_no_support_extruder]=="PLA"}\n    {if (bed_temperature[initial_no_support_extruder] >50)||(bed_temperature_initial_layer[initial_no_support_extruder] >50)}\n    M106 P3 S255\n    {elsif (bed_temperature[initial_no_support_extruder] >45)||(bed_temperature_initial_layer[initial_no_support_extruder] >45)}\n    M106 P3 S180\n    {endif};Prevent PLA from jamming\n    M142 P1 R35 S40\n{endif}\nM106 P2 S100 ; turn on big fan ,to cool down toolhead\n\n;===== prepare print temperature and material ==========\nM104 S[nozzle_temperature_initial_layer] ;set extruder temp\nG91\nG0 Z10 F1200\nG90\nG28 X\nM975 S1 ; turn on\nG1 X60 F12000\nG1 Y245\nG1 Y265 F3000\nM620 M\nM620 S[initial_no_support_extruder]A   ; switch material if AMS exist\n    M109 S[nozzle_temperature_initial_layer]\n    G1 X120 F12000\n\n    G1 X20 Y50 F12000\n    G1 Y-3\n    T[initial_no_support_extruder]\n    G1 X54 F12000\n    G1 Y265\n    M400\nM621 S[initial_no_support_extruder]A\nM620.1 E F{filament_max_volumetric_speed[initial_no_support_extruder]/2.4053*60} T{nozzle_temperature_range_high[initial_no_support_extruder]}\n\nM412 S1 ; ===turn on filament runout detection===\n\nM109 S290 ;set nozzle to common flush temp\nM106 P1 S0\nG92 E0\nG1 E50 F200\nM400\nM104 S[nozzle_temperature_initial_layer]\nG92 E0\nG1 E50 F200\nM400\nM106 P1 S255\nG92 E0\nG1 E5 F300\nM109 S{nozzle_temperature_initial_layer[initial_no_support_extruder]-20} ; drop nozzle temp, make filament shink a bit\nG92 E0\nG1 E-0.5 F300\n\nG1 X70 F9000\nG1 X76 F15000\nG1 X65 F15000\nG1 X76 F15000\nG1 X65 F15000; shake to put down garbage\nG1 X80 F6000\nG1 X95 F15000\nG1 X80 F15000\nG1 X165 F15000; wipe and shake\nM400\nM106 P1 S0\n\n;===== set chamber temperature ==========\n{if (overall_chamber_temperature >= 40)}\nM106 P2 S255 ; open big fan to help heating\nM141 S[overall_chamber_temperature] ; Let Chamber begin to heat\n{endif}\n\n;===== prepare print temperature and material end =====\n\n\n;===== wipe nozzle ===============================\nM1002 gcode_claim_action : 14\nM975 S1\nM106 S255\nG1 X65 Y230 F18000\nG1 Y264 F6000\nM109 S{nozzle_temperature_initial_layer[initial_no_support_extruder]-20}\nG1 X100 F18000 ; first wipe mouth\n\nG0 X135 Y253 F20000  ; move to exposed steel surface edge\nG28 Z P0 T300; home z with low precision,permit 300deg temperature\nG29.2 S0 ; turn off ABL\nG0 Z5 F20000\n\nG1 X60 Y265\nG92 E0\nG1 E-0.5 F300 ; retrack more\nG1 X100 F5000; second wipe mouth\nG1 X70 F15000\nG1 X100 F5000\nG1 X70 F15000\nG1 X100 F5000\nG1 X70 F15000\nG1 X100 F5000\nG1 X70 F15000\nG1 X90 F5000\nG0 X128 Y261 Z-1.5 F20000  ; move to exposed steel surface and stop the nozzle\nM104 S140 ; set temp down to heatbed acceptable\nM106 S255 ; turn on fan (G28 has turn off fan)\n\nM221 S; push soft endstop status\nM221 Z0 ;turn off Z axis endstop\nG0 Z0.5 F20000\nG0 X125 Y259.5 Z-1.01\nG0 X131 F211\nG0 X124\nG0 Z0.5 F20000\nG0 X125 Y262.5\nG0 Z-1.01\nG0 X131 F211\nG0 X124\nG0 Z0.5 F20000\nG0 X125 Y260.0\nG0 Z-1.01\nG0 X131 F211\nG0 X124\nG0 Z0.5 F20000\nG0 X125 Y262.0\nG0 Z-1.01\nG0 X131 F211\nG0 X124\nG0 Z0.5 F20000\nG0 X125 Y260.5\nG0 Z-1.01\nG0 X131 F211\nG0 X124\nG0 Z0.5 F20000\nG0 X125 Y261.5\nG0 Z-1.01\nG0 X131 F211\nG0 X124\nG0 Z0.5 F20000\nG0 X125 Y261.0\nG0 Z-1.01\nG0 X131 F211\nG0 X124\nG0 X128\nG2 I0.5 J0 F300\nG2 I0.5 J0 F300\nG2 I0.5 J0 F300\nG2 I0.5 J0 F300\n\nM109 S140 ; wait nozzle temp down to heatbed acceptable\nG2 I0.5 J0 F3000\nG2 I0.5 J0 F3000\nG2 I0.5 J0 F3000\nG2 I0.5 J0 F3000\n\nM221 R; pop softend status\nG1 Z10 F1200\nM400\nG1 Z10\nG1 F30000\nG1 X128 Y128\nG29.2 S1 ; turn on ABL\n;G28 ; home again after hard wipe mouth\nM106 S0 ; turn off fan , too noisy\n;===== wipe nozzle end ================================\n\n;===== check scanner clarity ===========================\nG1 X128 Y128 F24000\nG28 Z P0\nM972 S5 P0\nG1 X230 Y15 F24000\n;===== check scanner clarity end =======================\n\n;===== bed leveling ==================================\nM1002 judge_flag g29_before_print_flag\nM622 J1\n\n    M1002 gcode_claim_action : 1\n    G29 A X{first_layer_print_min[0]} Y{first_layer_print_min[1]} I{first_layer_print_size[0]} J{first_layer_print_size[1]}\n    M400\n    M500 ; save cali data\n\nM623\n;===== bed leveling end ================================\n\n;===== home after wipe mouth============================\nM1002 judge_flag g29_before_print_flag\nM622 J0\n\n    M1002 gcode_claim_action : 13\n    G28\n\nM623\n;===== home after wipe mouth end =======================\n\nM975 S1 ; turn on vibration supression\n\n;=============turn on fans to prevent PLA jamming=================\n{if filament_type[initial_no_support_extruder]=="PLA"}\n    {if (bed_temperature[initial_no_support_extruder] >50)||(bed_temperature_initial_layer[initial_no_support_extruder] >50)}\n    M106 P3 S255\n    {elsif (bed_temperature[initial_no_support_extruder] >45)||(bed_temperature_initial_layer[initial_no_support_extruder] >45)}\n    M106 P3 S180\n    {endif};Prevent PLA from jamming\n    M142 P1 R35 S40\n{endif}\nM106 P2 S100 ; turn on big fan ,to cool down toolhead\n\nM104 S{nozzle_temperature_initial_layer[initial_no_support_extruder]} ; set extrude temp earlier, to reduce wait time\n\n;===== mech mode fast check============================\nG1 X128 Y128 Z10 F20000\nM400 P200\nM970.3 Q1 A7 B30 C80  H15 K0\nM974 Q1 S2 P0\n\nG1 X128 Y128 Z10 F20000\nM400 P200\nM970.3 Q0 A7 B30 C90 Q0 H15 K0\nM974 Q0 S2 P0\n\nM975 S1\nG1 F30000\nG1 X230 Y15\nG28 X ; re-home XY\n;===== mech mode fast check============================\n\n{if scan_first_layer}\n;start heatbed  scan====================================\nM976 S2 P1\nG90\nG1 X128 Y128 F20000\nM976 S3 P2  ;register void printing detection\n{endif}\n\n;===== noozle load line ===============================\n\n;===== for Textured PEI Plate , lower the nozzle as the nozzle was touching topmost of the texture when homing ==\n;curr_bed_type={curr_bed_type}\n{if curr_bed_type=="Textured PEI Plate"}\nG29.1 Z{-0.04} ; for Textured PEI Plate\n{endif}\n\n;===== draw extrinsic para cali paint =================\n    ;=========== extruder cali extrusion ==================\n   \n\n\n;=========== laser and rgb calibration ===========\nM400\nM18 E\nM500 R\n\nM973 S3 P14\n\nG1 X120 Y1.0 Z0.3 F18000.0;Move to first extrude line pos\nT1100\nG1 X235.0 Y1.0 Z0.3 F18000.0;Move to first extrude line pos\nM400 P100\nM960 S1 P1\nM400 P100\nM973 S6 P0; use auto exposure for horizontal laser by xcam\nM960 S0 P0\n\nG1 X240.0 Y6.0 Z0.3 F18000.0;Move to vertical extrude line pos\nM960 S2 P1\nM400 P100\nM973 S6 P1; use auto exposure for vertical laser by xcam\nM960 S0 P0\n\n;=========== handeye calibration ======================\nM1002 judge_flag extrude_cali_flag\nM622 J1\n\n    M973 S3 P1 ; camera start stream\n    M400 P500\n    M973 S1\n    G0 F6000 X228.500 Y4.500 Z0.000\n    M960 S0 P1\n    M973 S1\n    M400 P800\n    M971 S6 P0\n    M973 S2 P0\n    M400 P500\n    G0 Z0.000 F12000\n    M960 S0 P0\n    M960 S1 P1\n    G0 X221.00 Y4.50\n    M400 P200\n    M971 S5 P1\n    M973 S2 P1\n    M400 P500\n    M960 S0 P0\n    M960 S2 P1\n    G0 X228.5 Y11.0\n    M400 P200\n    M971 S5 P3\n    G0 Z0.500 F12000\n    M960 S0 P0\n    M960 S2 P1\n    G0 X228.5 Y11.0\n    M400 P200\n    M971 S5 P4\n    M973 S2 P0\n    M400 P500\n    M960 S0 P0\n    M960 S1 P1\n    G0 X221.00 Y4.50\n    M400 P500\n    M971 S5 P2\n    M963 S1\n    M400 P1500\n    M964\n    T1100\n    G0 F6000 X228.500 Y4.500 Z0.000\n    M960 S0 P1\n    M973 S1\n    M400 P800\n    M971 S6 P0\n    M973 S2 P0\n    M400 P500\n    G0 Z0.000 F12000\n    M960 S0 P0\n    M960 S1 P1\n    G0 X221.00 Y4.50\n    M400 P200\n    M971 S5 P1\n    M973 S2 P1\n    M400 P500\n    M960 S0 P0\n    M960 S2 P1\n    G0 X228.5 Y11.0\n    M400 P200\n    M971 S5 P3\n    G0 Z0.500 F12000\n    M960 S0 P0\n    M960 S2 P1\n    G0 X228.5 Y11.0\n    M400 P200\n    M971 S5 P4\n    M973 S2 P0\n    M400 P500\n    M960 S0 P0\n    M960 S1 P1\n    G0 X221.00 Y4.50\n    M400 P500\n    M971 S5 P2\n    M963 S1\n    M400 P1500\n    M964\n    T1100\n    G1 Z3 F3000\n\n    M400\n    M500 ; save cali data\n\n    M104 S{nozzle_temperature[initial_no_support_extruder]} ; rise nozzle temp now ,to reduce temp waiting time.\n\n    T1100\n    M400 P400\n    M960 S0 P0\n    G0 F30000.000 Y10.000 X65.000 Z0.000\n    M400 P400\n    M960 S1 P1\n    M400 P50\n\n    M969 S1 N3 A2000\n    G0 F360.000 X181.000 Z0.000\n    M980.3 A70.000 B{outer_wall_volumetric_speed/(1.75*1.75/4*3.14)*60/4} C5.000 D{outer_wall_volumetric_speed/(1.75*1.75/4*3.14)*60} E5.000 F175.000 H1.000 I0.000 J0.020 K0.040\n    M400 P100\n    G0 F20000\n    G0 Z1 ; rise nozzle up\n    T1000 ; change to nozzle space\n    G0 X45.000 Y4.000 F30000 ; move to test line pos\n    M969 S0 ; turn off scanning\n    M960 S0 P0\n\n\n    G1 Z2 F20000\n    T1000\n    G0 X45.000 Y4.000 F30000 E0\n    M109 S{nozzle_temperature[initial_no_support_extruder]}\n    G0 Z0.3\n  \n\n    ; see if extrude cali success, if not ,use default value\n    M1002 judge_last_extrude_cali_success\n    M622 J0\n        M400\n        M900 K0.02 M{outer_wall_volumetric_speed/(1.75*1.75/4*3.14)*0.02}\n    M623\n\n  \n    M973 S4\n\nM623\n\n;===== wait chamber temperature reaching the reference value =======\n{if (overall_chamber_temperature >= 40)}\nM104 S140\nM191 S[overall_chamber_temperature] ; wait for chamber temp\nM106 P2 S0 ; reset chamber fan cmd\nM109 S{nozzle_temperature[initial_no_support_extruder]}\n{endif}\n\n;========turn off light and wait extrude temperature =============\nM1002 gcode_claim_action : 0\nM973 S4 ; turn off scanner\nM400 ; wait all motion done before implement the emprical L parameters\n;M900 L500.0 ; Empirical parameters\nM109 S[nozzle_temperature_initial_layer]\nM960 S1 P0 ; turn off laser\nM960 S2 P0 ; turn off laser\nM106 S0 ; turn off fan\nM106 P2 S0 ; turn off big fan\nM106 P3 S0 ; turn off chamber fan\n\nM975 S1 ; turn on mech mode supression\nG90\nM83\nT1000\n;===== purge line to wipe the nozzle ============================\n\nG1 X18.0 Y2.5 Z0.8 F18000.0;Move to start position\n\nM109 S{nozzle_temperature_initial_layer[initial_no_support_extruder]}\nG1 Z0.2\n\n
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
; nozzle_diameter = 0.4
; nozzle_height = 4.2
; nozzle_temperature = 220,220
; nozzle_temperature_initial_layer = 220,220
; nozzle_temperature_range_high = 240,240
; nozzle_temperature_range_low = 190,190
; nozzle_type = hardened_steel
; nozzle_volume = 107
; nozzle_volume_type = Standard
; only_one_wall_first_layer = 0
; ooze_prevention = 0
; other_layers_print_sequence = 0
; other_layers_print_sequence_nums = 0
; outer_wall_acceleration = 5000
; outer_wall_jerk = 9
; outer_wall_line_width = 0.42
; outer_wall_speed = 200
; overhang_1_4_speed = 0
; overhang_2_4_speed = 50
; overhang_3_4_speed = 30
; overhang_4_4_speed = 10
; overhang_fan_speed = 100,100
; overhang_fan_threshold = 50%,50%
; overhang_threshold_participating_cooling = 95%,95%
; overhang_totally_speed = 10
; physical_extruder_map = 0
; post_process = 
; pre_start_fan_time = 2,2
; precise_z_height = 0
; pressure_advance = 0.02,0.02
; prime_tower_brim_width = 3
; prime_tower_enable_framework = 0
; prime_tower_extra_rib_length = 0
; prime_tower_fillet_wall = 1
; prime_tower_infill_gap = 150%
; prime_tower_lift_height = -1
; prime_tower_lift_speed = 90
; prime_tower_max_speed = 90
; prime_tower_rib_wall = 1
; prime_tower_rib_width = 8
; prime_tower_skip_points = 1
; prime_tower_width = 35
; print_compatible_printers = "Bambu Lab X1 Carbon 0.4 nozzle";"Bambu Lab X1 0.4 nozzle";"Bambu Lab P1S 0.4 nozzle";"Bambu Lab X1E 0.4 nozzle"
; print_extruder_id = 1
; print_extruder_variant = "Direct Drive Standard"
; print_flow_ratio = 1
; print_sequence = by layer
; print_settings_id = 0.20mm Standard @BBL X1C
; printable_area = 0x0,256x0,256x256,0x256
; printable_height = 250
; printer_extruder_id = 1
; printer_extruder_variant = "Direct Drive Standard"
; printer_model = Bambu Lab X1E
; printer_notes = 
; printer_settings_id = Bambu Lab X1E 0.4 nozzlE_no_calibration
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
; raft_first_layer_expansion = 2
; raft_layers = 0
; reduce_crossing_wall = 0
; reduce_fan_stop_start_freq = 1,1
; reduce_infill_retraction = 1
; required_nozzle_HRC = 3,3
; resolution = 0.012
; retract_before_wipe = 0%
; retract_length_toolchange = 2
; retract_lift_above = 0
; retract_lift_below = 249
; retract_restart_extra = 0
; retract_restart_extra_toolchange = 0
; retract_when_changing_layer = 1
; retraction_distances_when_cut = 18
; retraction_length = 0.8
; retraction_minimum_travel = 1
; retraction_speed = 30
; role_base_wipe_speed = 1
; scan_first_layer = 1
; scarf_angle_threshold = 155
; seam_gap = 15%
; seam_position = aligned
; seam_slope_conditional = 1
; seam_slope_entire_loop = 0
; seam_slope_inner_walls = 1
; seam_slope_steps = 10
; silent_mode = 0
; single_extruder_multi_material = 1
; skirt_distance = 2
; skirt_height = 1
; skirt_loops = 0
; slice_closing_radius = 0.049
; slicing_mode = regular
; slow_down_for_layer_cooling = 1,1
; slow_down_layer_time = 4,4
; slow_down_min_speed = 20,20
; small_perimeter_speed = 50%
; small_perimeter_threshold = 0
; smooth_coefficient = 150
; smooth_speed_discontinuity_area = 1
; solid_infill_filament = 1
; sparse_infill_acceleration = 100%
; sparse_infill_anchor = 400%
; sparse_infill_anchor_max = 20
; sparse_infill_density = 15%
; sparse_infill_filament = 1
; sparse_infill_line_width = 0.45
; sparse_infill_pattern = grid
; sparse_infill_speed = 270
; spiral_mode = 0
; spiral_mode_max_xy_smoothing = 200%
; spiral_mode_smooth = 0
; standby_temperature_delta = -5
; start_end_points = 30x-3,54x245
; supertack_plate_temp = 45,45
; supertack_plate_temp_initial_layer = 45,45
; support_air_filtration = 1
; support_angle = 0
; support_base_pattern = default
; support_base_pattern_spacing = 2.5
; support_bottom_interface_spacing = 0.5
; support_bottom_z_distance = 0.2
; support_chamber_temp_control = 1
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
; support_object_xy_distance = 0.35
; support_on_build_plate_only = 0
; support_remove_small_overhang = 1
; support_speed = 150
; support_style = default
; support_threshold_angle = 30
; support_top_z_distance = 0.2
; support_type = tree(auto)
; symmetric_infill_y_axis = 0
; temperature_vitrification = 45,45
; template_custom_gcode = 
; textured_plate_temp = 55,55
; textured_plate_temp_initial_layer = 55,55
; thick_bridges = 0
; thumbnail_size = 50x50
; time_lapse_gcode = ;========Date 20250206========\n; SKIPPABLE_START\n; SKIPTYPE: timelapse\nM622.1 S1 ; for prev firware, default turned on\nM1002 judge_flag timelapse_record_flag\nM622 J1\n{if timelapse_type == 0} ; timelapse without wipe tower\nM971 S11 C10 O0\nM1004 S5 P1  ; external shutter\n{elsif timelapse_type == 1} ; timelapse with wipe tower\nG92 E0\nG1 X65 Y245 F20000 ; move to safe pos\nG17\nG2 Z{layer_z} I0.86 J0.86 P1 F20000\nG1 Y265 F3000\nM400\nM1004 S5 P1  ; external shutter\nM400 P300\nM971 S11 C10 O0\nG92 E0\nG1 X100 F5000\nG1 Y255 F20000\n{endif}\nM623\n; SKIPPABLE_END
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
; travel_acceleration = 10000
; travel_jerk = 9
; travel_speed = 500
; travel_speed_z = 0
; tree_support_branch_angle = 45
; tree_support_branch_diameter = 2
; tree_support_branch_diameter_angle = 5
; tree_support_branch_distance = 5
; tree_support_wall_count = 0
; unprintable_filament_types = ""
; upward_compatible_machine = "Bambu Lab P1S 0.4 nozzle";"Bambu Lab P1P 0.4 nozzle";"Bambu Lab X1 0.4 nozzle";"Bambu Lab X1 Carbon 0.4 nozzle";"Bambu Lab A1 0.4 nozzle";"Bambu Lab H2D 0.4 nozzle"
; use_firmware_retraction = 0
; use_relative_e_distances = 1
; vertical_shell_speed = 80%
; wall_distribution_count = 1
; wall_filament = 1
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
; wipe_tower_y = 241
; xy_contour_compensation = 0
; xy_hole_compensation = 0
; z_direction_outwall_speed_continuous = 0
; z_hop = 0.4
; z_hop_types = Auto Lift
; CONFIG_BLOCK_END

; EXECUTABLE_BLOCK_START
M73 P0 R15
M201 X20000 Y20000 Z500 E5000
M203 X500 Y500 Z20 E30
M204 P20000 R5000 T20000
M205 X9.00 Y9.00 Z3.00 E2.50
M106 S0
M106 P2 S0
; FEATURE: Custom
;===== machine: X1E =========================
;===== date: 20250305 =====================
;===== turn on the HB fan =================
M104 S75 ;set extruder temp to turn on the HB fan and prevent filament oozing from nozzle
;===== reset machine status =================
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

;==== if Chamber Cooling is necessary ====


M1002 gcode_claim_action : 29
G28
G90
G1 X60 F12000
G1 Y245
G1 Y265 F3000
M73 P0 R14
G1 Z75
M140 S0 ; stop heatbed from heating
M106 P2 S255 ; open auxiliary fan for cooling
M106 P3 S255 ; open chamber fan for cooling
M191 S0 ; wait for chamber temp
M106 P3 S0 ; reset chamber fan cmd
M106 P2 S0; reset auxiliary fan cmd


;===== heatbed preheat ====================
M1002 gcode_claim_action : 2
M140 S55 ;set bed temp
M190 S55 ;wait for bed temp


;=========register first layer scan=====
M977 S1 P60


;=============turn on fans to prevent PLA jamming=================

    
    M106 P3 S255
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
M73 P1 R14
    G1 X120 F12000

    G1 X20 Y50 F12000
    G1 Y-3
    T0
    G1 X54 F12000
    G1 Y265
    M400
M621 S0A
M620.1 E F523.843 T240

M412 S1 ; ===turn on filament runout detection===

M109 S290 ;set nozzle to common flush temp
M106 P1 S0
G92 E0
G1 E50 F200
M400
M104 S220
G92 E0
M73 P4 R14
G1 E50 F200
M400
M106 P1 S255
G92 E0
M73 P33 R10
G1 E5 F300
M109 S200 ; drop nozzle temp, make filament shink a bit
G92 E0
M73 P33 R9
G1 E-0.5 F300

M73 P35 R9
G1 X70 F9000
M73 P37 R9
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

;===== set chamber temperature ==========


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
G1 X70 F15000
G1 X100 F5000
G1 X70 F15000
M73 P38 R9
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
    G29 A X56.8216 Y29.5529 I27 J19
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

    
    M106 P3 S255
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
M73 P39 R9
G1 F30000
G1 X230 Y15
G28 X ; re-home XY
;===== mech mode fast check============================


;start heatbed  scan====================================
M976 S2 P1
G90
G1 X128 Y128 F20000
M976 S3 P2  ;register void printing detection


;===== noozle load line ===============================

;===== for Textured PEI Plate , lower the nozzle as the nozzle was touching topmost of the texture when homing ==
;curr_bed_type=Textured PEI Plate

G29.1 Z-0.04 ; for Textured PEI Plate


;===== draw extrinsic para cali paint =================
    ;=========== extruder cali extrusion ==================
   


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
    G0 F6000 X228.500 Y4.500 Z0.000
    M960 S0 P1
    M973 S1
    M400 P800
    M971 S6 P0
    M973 S2 P0
    M400 P500
    G0 Z0.000 F12000
    M960 S0 P0
    M960 S1 P1
    G0 X221.00 Y4.50
    M400 P200
    M971 S5 P1
    M973 S2 P1
    M400 P500
    M960 S0 P0
    M960 S2 P1
    G0 X228.5 Y11.0
    M400 P200
    M971 S5 P3
    G0 Z0.500 F12000
    M960 S0 P0
    M960 S2 P1
    G0 X228.5 Y11.0
    M400 P200
    M971 S5 P4
    M973 S2 P0
    M400 P500
    M960 S0 P0
    M960 S1 P1
    G0 X221.00 Y4.50
    M400 P500
    M971 S5 P2
    M963 S1
    M400 P1500
    M964
    T1100
    G0 F6000 X228.500 Y4.500 Z0.000
    M960 S0 P1
    M973 S1
    M400 P800
    M971 S6 P0
    M973 S2 P0
    M400 P500
    G0 Z0.000 F12000
    M960 S0 P0
    M960 S1 P1
    G0 X221.00 Y4.50
    M400 P200
    M971 S5 P1
    M973 S2 P1
    M400 P500
    M960 S0 P0
    M960 S2 P1
    G0 X228.5 Y11.0
    M400 P200
    M971 S5 P3
    G0 Z0.500 F12000
    M960 S0 P0
    M960 S2 P1
    G0 X228.5 Y11.0
    M400 P200
    M971 S5 P4
    M973 S2 P0
    M400 P500
    M960 S0 P0
    M960 S1 P1
    G0 X221.00 Y4.50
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
    M980.3 A70.000 B94.1106 C5.000 D376.442 E5.000 F175.000 H1.000 I0.000 J0.020 K0.040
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
  

    ; see if extrude cali success, if not ,use default value
    M1002 judge_last_extrude_cali_success
    M622 J0
        M400
        M900 K0.02 M0.125481
    M623

  
    M973 S4

M623

;===== wait chamber temperature reaching the reference value =======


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

G1 X18.0 Y2.5 Z0.8 F18000.0;Move to start position

M109 S220
G1 Z0.2

; MACHINE_START_GCODE_END
; filament start gcode
M106 P3 S150

M142 P1 R35 S40
;VT0
G90
G21
M83 ; use relative distances for extrusion
M981 S1 P20000 ;open spaghetti detector
; CHANGE_LAYER
; Z_HEIGHT: 0.2
; LAYER_HEIGHT: 0.2
G1 E-.8 F1800
; layer num/total_layer_count: 1/40
; update layer progress
M73 L1
M991 S0 P0 ;notify layer change
M106 S0
M106 P2 S0
M204 S6000
M73 P40 R9
G1 Z.4 F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X70.412 Y41.451
G1 Z.2
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.5
M73 P40 R8
G1 F3000
M204 S500
G1 X70.382 Y41.446 E.00113
G3 X70.144 Y32.656 I-.059 J-4.396 E.51003
G1 X70.382 Y32.653 E.00885
G3 X70.86 Y41.413 I-.059 J4.396 E.49221
G1 X70.472 Y41.446 E.01454
; WIPE_START
G1 X70.382 Y41.446 E-.03417
G1 X69.901 Y41.433 E-.18251
G1 X69.426 Y41.361 E-.18263
M73 P41 R8
G1 X68.962 Y41.238 E-.18256
G1 X68.525 Y41.069 E-.17813
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X67.788 Y33.472 Z.6 F30000
G1 X67.422 Y29.693 Z.6
G1 Z.2
G1 E.8 F1800
G1 F3000
M204 S500
G3 X70.164 Y29.154 I3.021 J8.132 E.10454
G3 X73.222 Y29.693 I.125 J8.244 E.11634
G1 X73.222 Y32.791 E.11539
G1 X72.433 Y32.411 E.03259
G2 X68.853 Y32.169 I-2.117 J4.724 E.13649
G2 X67.422 Y32.791 I2.846 J8.509 E.05821
G1 X67.422 Y29.753 E.11315
; WIPE_START
G1 X68.291 Y29.418 E-.35419
G1 X68.908 Y29.28 E-.24011
G1 X69.34 Y29.219 E-.16571
; WIPE_END
M73 P42 R8
G1 E-.04 F1800
M204 S6000
G1 X63.654 Y34.311 Z.6 F30000
G1 X62.076 Y35.723 Z.6
G1 Z.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F3000
M204 S500
G2 X61.678 Y35.415 I-1.332 J1.307 E.0188
G1 X61.679 Y31.937 E.12955
G1 X61.863 Y31.873 E.00728
G2 X65.144 Y28.603 I1.95 J-1.324 E.3087
G1 X65.204 Y28.41 E.00754
G1 X65.682 Y28.41 E.01781
G1 X65.726 Y28.494 E.00354
G2 X66.965 Y29.368 I1.59 J-.94 E.05819
G1 X66.965 Y33.544 E.15554
G1 X66.811 Y33.696 E.00805
G1 X62.631 Y33.696 E.15566
G2 X62.087 Y35.664 I10.883 J4.071 E.07617
; WIPE_START
G1 X61.89 Y35.558 E-.08489
G1 X61.678 Y35.415 E-.09714
G1 X61.678 Y33.894 E-.57797
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X65.437 Y31.548 Z.6 F30000
G1 Z.2
G1 E.8 F1800
; FEATURE: Outer wall
G1 F3000
M204 S500
M73 P44 R8
G1 X65.411 Y31.584 E.00164
G3 X63.696 Y28.657 I-1.59 J-1.034 E.28746
G1 X63.864 Y28.653 E.00626
G3 X65.568 Y31.288 I-.042 J1.896 E.13766
G1 X65.464 Y31.494 E.00861
; WIPE_START
G1 X65.411 Y31.584 E-.03946
G1 X65.209 Y31.851 E-.12748
G1 X64.959 Y32.075 E-.12764
G1 X64.673 Y32.252 E-.12765
G1 X64.52 Y32.32 E-.06392
G1 X64.197 Y32.416 E-.12763
M73 P45 R8
G1 X63.864 Y32.453 E-.12765
G1 X63.815 Y32.452 E-.01856
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X62.503 Y28.598 Z.6 F30000
G1 Z.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F3000
M204 S500
G2 X61.568 Y29.835 I1.402 J2.031 E.05875
G2 X60.577 Y28.855 I-1.992 J1.023 E.05277
G2 X59.844 Y28.696 I-.886 J2.307 E.02806
G1 X57.965 Y28.696 E.07001
G1 X57.965 Y31.696 E.11174
G1 X57.679 Y31.696 E.01065
G1 X57.679 Y28.41 E.12239
G1 X62.441 Y28.41 E.17736
G1 X62.484 Y28.541 E.00513
; WIPE_START
G1 X62.173 Y28.867 E-.17144
G1 X61.902 Y29.184 E-.15836
G1 X61.691 Y29.543 E-.15834
G1 X61.568 Y29.835 E-.12025
G1 X61.351 Y29.5 E-.15161
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X62.513 Y37.044 Z.6 F30000
G1 X62.962 Y39.953 Z.6
G1 Z.2
G1 E.8 F1800
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X62.774 Y39.386 E.02224
G3 X62.545 Y37.196 I4.917 J-1.621 E.08265
G3 X62.517 Y35.971 I44.353 J-1.628 E.04562
G3 X62.962 Y34.153 I7.209 J.798 E.06992
G1 X63.685 Y34.153 E.02694
G1 X66.06 Y34.153 E.08845
G1 X65.679 Y34.941 E.03259
G2 X65.438 Y38.522 I4.724 J2.117 E.1365
G2 X66.06 Y39.953 I8.5 J-2.843 E.0582
G1 X63.022 Y39.953 E.11316
M204 S6000
G1 X62.614 Y40.356 F30000
; FEATURE: Inner wall
G1 F3000
M204 S500
G1 X62.631 Y40.41 E.00212
G1 X66.811 Y40.41 E.15566
G1 X66.965 Y40.562 E.00805
G1 X66.965 Y44.738 E.15554
G2 X65.682 Y45.696 I.359 J1.818 E.06166
G1 X65.204 Y45.696 E.01781
G1 X65.144 Y45.502 E.00754
G2 X61.863 Y42.233 I-1.33 J-1.946 E.3087
G1 X61.679 Y42.169 E.00728
G1 X61.678 Y38.696 E.12936
G2 X62.078 Y38.391 I-1.916 J-2.923 E.01873
G1 X62.165 Y38.868 E.01805
G2 X62.337 Y39.521 I12.336 J-2.886 E.02516
G1 X62.595 Y40.299 E.03053
; WIPE_START
G1 X62.631 Y40.41 E-.04438
G1 X64.515 Y40.41 E-.71562
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X65.712 Y43.659 Z.6 F30000
G1 Z.2
G1 E.8 F1800
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X65.701 Y43.804 E.00541
G3 X63.696 Y41.657 I-1.879 J-.255 E.31869
G1 X63.864 Y41.653 E.00626
G3 X65.716 Y43.469 I-.042 J1.896 E.10641
G1 X65.713 Y43.599 E.00485
; WIPE_START
G1 X65.701 Y43.804 E-.07796
G1 X65.632 Y44.132 E-.1275
G1 X65.573 Y44.29 E-.06389
G1 X65.416 Y44.587 E-.12762
G1 X65.209 Y44.851 E-.12765
G1 X64.959 Y45.075 E-.12764
G1 X64.718 Y45.224 E-.10774
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X67.422 Y41.315 Z.6 F30000
G1 Z.2
G1 E.8 F1800
G1 F3000
M204 S500
G1 X68.21 Y41.695 E.0326
G2 X71.79 Y41.937 I2.117 J-4.724 E.13648
G2 X73.222 Y41.315 I-2.845 J-8.507 E.05821
G1 X73.222 Y44.413 E.11539
G3 X67.422 Y44.413 I-2.9 J-7.539 E.22096
G1 X67.422 Y41.375 E.11315
; WIPE_START
G1 X68.21 Y41.695 E-.32332
G1 X68.635 Y41.866 E-.17413
G1 X69.074 Y41.998 E-.17408
G1 X69.302 Y42.045 E-.08847
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X61.985 Y44.216 Z.6 F30000
G1 X57.965 Y45.41 Z.6
G1 Z.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F3000
M204 S500
G1 X59.844 Y45.41 E.07001
G2 X61.325 Y44.645 I-.03 J-1.875 E.06434
G1 X61.568 Y44.271 E.01662
G2 X62.503 Y45.508 I2.337 J-.794 E.05876
G1 X62.441 Y45.696 E.00737
G1 X57.679 Y45.696 E.17736
G1 X57.679 Y42.41 E.12239
G1 X57.965 Y42.41 E.01065
G1 X57.965 Y45.35 E.1095
; WIPE_START
G1 X59.844 Y45.41 E-.71462
G1 X59.963 Y45.397 E-.04538
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X67.546 Y44.527 Z.6 F30000
G1 X74.929 Y43.68 Z.6
G1 Z.2
G1 E.8 F1800
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X74.932 Y43.385 E.01099
G3 X76.696 Y41.657 I1.89 J.164 E.10016
G1 X76.864 Y41.653 E.00626
G3 X74.934 Y43.74 I-.042 J1.896 E.32421
; WIPE_START
G1 X74.932 Y43.385 E-.13479
G1 X74.951 Y43.218 E-.06384
G1 X75.039 Y42.894 E-.12767
G1 X75.183 Y42.591 E-.12766
G1 X75.378 Y42.317 E-.12764
G1 X75.618 Y42.082 E-.12764
G1 X75.728 Y42.007 E-.05076
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X74.584 Y39.953 Z.6 F30000
G1 Z.2
G1 E.8 F1800
G1 F3000
M204 S500
G1 X74.964 Y39.165 E.03259
G2 X75.206 Y35.585 I-4.724 J-2.117 E.13648
G2 X74.584 Y34.153 I-8.507 J2.845 E.05821
G1 X77.682 Y34.153 E.11539
G3 X77.682 Y39.953 I-7.539 J2.9 E.22096
G1 X74.644 Y39.953 E.11315
; WIPE_START
G1 X74.964 Y39.165 E-.32328
G1 X75.133 Y38.742 E-.17299
G1 X75.266 Y38.301 E-.1752
G1 X75.313 Y38.073 E-.08853
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X78.774 Y31.872 Z.6 F30000
G1 Z.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F3000
M204 S500
G1 X78.965 Y31.933 E.00746
G1 X78.965 Y33.41 E.055
G1 X82.679 Y33.41 E.13834
G1 X82.679 Y30.404 E.11197
G3 X82.93 Y30.461 I.066 J.292 E.00992
G3 X82.965 Y30.575 I-.169 J.113 E.00451
G1 X82.965 Y35.414 E.18022
G2 X82.965 Y38.695 I.86 J1.641 E.15011
G1 X82.965 Y43.53 E.1801
G3 X82.844 Y43.693 I-.148 J.017 E.00832
G1 X82.679 Y43.702 E.00616
G1 X82.679 Y40.696 E.11197
G1 X78.965 Y40.696 E.13834
G1 X78.965 Y42.172 E.055
G1 X78.774 Y42.233 E.00746
G2 X75.503 Y45.508 I-1.948 J1.325 E.30876
G1 X75.441 Y45.696 E.00737
G1 X68.962 Y45.696 E.24132
G2 X68.678 Y45.251 I-2.152 J1.061 E.01968
G2 X72.79 Y45.037 I1.62 J-8.493 E.15486
G1 X73.679 Y44.743 E.03487
G1 X73.679 Y40.561 E.15575
G2 X73.83 Y40.41 I-1.305 J-1.452 E.00797
G1 X78.012 Y40.41 E.15576
G2 X78.637 Y37.887 I-9.798 J-3.768 E.09708
G2 X78.306 Y34.585 I-8.663 J-.799 E.12437
G1 X78.012 Y33.696 E.03487
G1 X73.83 Y33.696 E.15577
G2 X73.679 Y33.544 I-1.439 J1.282 E.00797
G1 X73.679 Y29.363 E.15574
G2 X71.16 Y28.738 I-3.768 J9.8 E.09692
G2 X68.678 Y28.854 I-.837 J8.661 E.09286
G2 X68.962 Y28.41 I-1.86 J-1.5 E.01968
G1 X75.441 Y28.41 E.24132
G1 X75.503 Y28.598 E.00737
G2 X78.74 Y31.921 I1.323 J1.949 E.30653
; WIPE_START
G1 X78.965 Y31.933 E-.08562
M73 P46 R8
G1 X78.965 Y33.41 E-.56112
G1 X79.263 Y33.41 E-.11327
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X78.718 Y30.509 Z.6 F30000
G1 Z.2
G1 E.8 F1800
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X78.701 Y30.804 E.01101
G3 X76.696 Y28.657 I-1.88 J-.255 E.3187
G1 X76.864 Y28.653 E.00626
G3 X78.716 Y30.449 I-.042 J1.896 E.10566
; WIPE_START
G1 X78.701 Y30.804 E-.13496
G1 X78.632 Y31.132 E-.12755
G1 X78.573 Y31.29 E-.06389
G1 X78.416 Y31.587 E-.12766
G1 X78.209 Y31.851 E-.12762
G1 X77.959 Y32.075 E-.12764
G1 X77.845 Y32.145 E-.05069
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X71.473 Y36.347 Z.6 F30000
G1 X58.422 Y44.953 Z.6
G1 Z.2
G1 E.8 F1800
G1 F3000
M204 S500
G1 X59.832 Y44.953 E.05254
G2 X61.222 Y43.563 I-.014 J-1.404 E.08107
G1 X61.221 Y38.382 E.19298
G2 X62.089 Y37.138 I-.374 J-1.186 E.06076
G2 X61.957 Y36.339 I-1.824 J-.108 E.03044
G2 X61.221 Y35.722 I-1.108 J.574 E.03669
G1 X61.222 Y30.542 E.19292
G2 X59.832 Y29.153 I-1.404 J.014 E.08107
G1 X58.422 Y29.153 E.05253
G1 X58.422 Y32.153 E.11174
G1 X57.222 Y32.153 E.0447
G1 X57.222 Y27.953 E.15643
G1 X65.986 Y27.953 E.32644
G1 X65.992 Y27.977 E.00094
G2 X68.657 Y27.953 I1.329 J-.435 E.13161
G1 X77.814 Y27.953 E.34105
G3 X79.422 Y29.561 I.004 J1.603 E.09413
G1 X79.422 Y32.953 E.12635
G1 X82.222 Y32.953 E.10429
G1 X82.222 Y29.953 E.11174
G3 X82.884 Y29.957 I.295 J6.329 E.02469
G3 X83.422 Y30.563 I-.073 J.606 E.03301
G1 X83.422 Y35.719 E.19203
G2 X83.422 Y38.387 I.401 J1.334 E.1327
G1 X83.422 Y43.542 E.19203
G3 X82.811 Y44.153 I-.603 J.007 E.03583
G1 X82.222 Y44.153 E.02196
G1 X82.222 Y41.153 E.11174
G1 X79.422 Y41.153 E.10429
G1 X79.422 Y44.545 E.12635
G3 X77.814 Y46.153 I-1.603 J.004 E.09414
G1 X68.657 Y46.153 E.34104
G2 X65.986 Y46.153 I-1.336 J.402 E.13284
G1 X57.222 Y46.153 E.32644
G1 X57.222 Y41.953 E.15643
G1 X58.422 Y41.953 E.0447
G1 X58.422 Y44.893 E.1095
; WIPE_START
G1 X59.832 Y44.953 E-.53649
G1 X60.113 Y44.923 E-.10728
G1 X60.391 Y44.832 E-.11128
G1 X60.403 Y44.826 E-.00495
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X60.755 Y45.462 Z.6 F30000
G1 Z.2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.29298
G1 F3000
M204 S500
G1 X61.774 Y45.13 E.02184
; WIPE_START
G1 X60.755 Y45.462 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X62.774 Y45.417 Z.6 F30000
G1 Z.2
G1 E.8 F1800
; LINE_WIDTH: 0.39777
G1 F3000
M204 S500
G1 X62.885 Y45.668 E.00795
; LINE_WIDTH: 0.453047
G1 X62.904 Y45.709 E.0015
G1 X62.982 Y45.724 E.00265
; LINE_WIDTH: 0.429197
G1 X63.06 Y45.739 E.0025
; LINE_WIDTH: 0.397714
G1 X63.17 Y45.755 E.00323
; LINE_WIDTH: 0.368031
G1 X63.264 Y45.769 E.00252
; LINE_WIDTH: 0.333626
G1 X63.466 Y45.789 E.00481
; LINE_WIDTH: 0.298853
G1 X63.866 Y45.803 E.00834
G1 X64.265 Y45.781 E.00833
; LINE_WIDTH: 0.35306
G1 X64.466 Y45.757 E.00512
; LINE_WIDTH: 0.395269
G1 X64.575 Y45.739 E.00317
; LINE_WIDTH: 0.42925
G1 X64.669 Y45.723 E.003
; LINE_WIDTH: 0.462606
G2 X64.954 Y45.663 I-1.231 J-6.517 E.00997
; WIPE_START
G1 X64.669 Y45.723 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X66.07 Y44.843 Z.6 F30000
G1 Z.2
G1 E.8 F1800
; LINE_WIDTH: 0.453864
G1 F3000
M204 S500
G1 X66.478 Y44.424 E.01955
; LINE_WIDTH: 0.483708
G1 X66.508 Y44.394 E.00153
G1 X66.522 Y44.283 E.00401
; LINE_WIDTH: 0.455413
G1 X66.537 Y44.173 E.00375
; LINE_WIDTH: 0.418042
G1 X66.559 Y43.926 E.00756
; LINE_WIDTH: 0.380412
G1 X66.56 Y43.195 E.02011
; LINE_WIDTH: 0.41511
G1 X66.539 Y42.95 E.00745
; LINE_WIDTH: 0.453675
G1 X66.522 Y42.819 E.00445
; LINE_WIDTH: 0.486507
G1 X66.507 Y42.704 E.00417
; LINE_WIDTH: 0.512225
G2 X66.457 Y42.423 I-6.576 J1.019 E.01091
; WIPE_START
G1 X66.507 Y42.704 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X66.736 Y44.146 Z.6 F30000
G1 Z.2
M73 P46 R7
G1 E.8 F1800
; LINE_WIDTH: 0.275417
G1 F3000
M204 S500
G1 X66.081 Y44.852 E.01825
M204 S6000
G1 X66.083 Y44.854 F30000
; LINE_WIDTH: 0.129084
G1 F3000
M204 S500
G3 X66.736 Y44.164 I12.24 J10.944 E.00667
M204 S6000
G1 X67.193 Y44.758 F30000
; LINE_WIDTH: 0.328694
G1 F3000
M204 S500
G1 X67.412 Y44.795 E.00517
; LINE_WIDTH: 0.296297
G1 X67.597 Y44.834 E.0039
; LINE_WIDTH: 0.256021
M73 P47 R7
G1 X68.086 Y44.99 E.00891
G3 X68.434 Y45.303 I-6.417 J7.458 E.00813
M204 S6000
G1 X68.418 Y45.318 F30000
; LINE_WIDTH: 0.117698
G1 F3000
M204 S500
G1 X68.345 Y45.241 E.00064
; LINE_WIDTH: 0.160494
G2 X67.936 Y44.823 I-7.564 J7.003 E.00561
; WIPE_START
G1 X68.345 Y45.241 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X67.674 Y41.023 Z.6 F30000
G1 Z.2
G1 E.8 F1800
; LINE_WIDTH: 0.351859
G1 F3000
M204 S500
G1 X67.447 Y40.89 E.00661
; LINE_WIDTH: 0.383955
G1 X67.193 Y40.731 E.00833
M204 S6000
G1 X67.674 Y41.023 F30000
; LINE_WIDTH: 0.288452
G1 F3000
M204 S500
G1 X67.903 Y41.15 E.00523
G2 X72.388 Y41.329 I2.412 J-4.135 E.09347
G1 X72.849 Y41.091 E.01039
; LINE_WIDTH: 0.330813
G1 X73.076 Y40.962 E.00612
; LINE_WIDTH: 0.364778
G1 X73.275 Y40.841 E.00611
G2 X73.45 Y40.48 I-13.247 J-6.658 E.01052
M204 S6000
G1 X74.001 Y40.181 F30000
; LINE_WIDTH: 0.377818
G1 F3000
M204 S500
G1 X74.193 Y39.871 E.00996
; LINE_WIDTH: 0.341409
G1 X74.324 Y39.644 E.00637
; LINE_WIDTH: 0.288343
G2 X74.57 Y34.928 I-4.115 J-2.578 E.09862
G1 X74.328 Y34.469 E.01039
; LINE_WIDTH: 0.340185
G1 X74.197 Y34.243 E.00632
; LINE_WIDTH: 0.377456
G1 X74.001 Y33.924 E.01019
M204 S6000
G1 X73.45 Y33.626 F30000
; LINE_WIDTH: 0.364817
G1 F3000
M204 S500
G2 X73.275 Y33.265 I-13.556 J6.362 E.01052
G1 X73.076 Y33.144 E.00611
; LINE_WIDTH: 0.330776
G1 X72.849 Y33.015 E.00612
; LINE_WIDTH: 0.288458
G1 X72.388 Y32.776 E.01039
G2 X67.902 Y32.956 I-2.074 J4.314 E.09349
G1 X67.674 Y33.082 E.00522
; LINE_WIDTH: 0.351899
G1 X67.447 Y33.216 E.00662
; LINE_WIDTH: 0.384026
G1 X67.193 Y33.375 E.00834
M204 S6000
G1 X66.782 Y32.862 F30000
; FEATURE: Bottom surface
; LINE_WIDTH: 0.50407
G1 F6300
M204 S500
G1 X66.06 Y32.14 E.03837
G3 X65.757 Y32.49 I-1.461 J-.958 E.01743
G1 X66.575 Y33.307 E.04343
G1 X65.922 Y33.307 E.02451
G1 X65.256 Y32.641 E.03541
M204 S6000
G1 X64.953 Y33.19 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.502987
G1 F3000
M204 S500
G3 X64.608 Y33.247 I-1.469 J-7.772 E.01308
; LINE_WIDTH: 0.469409
G1 X64.494 Y33.261 E.00401
; LINE_WIDTH: 0.439394
G1 X64.363 Y33.277 E.00427
; LINE_WIDTH: 0.405124
G1 X64.119 Y33.295 E.00722
; LINE_WIDTH: 0.381303
G1 X63.387 Y33.286 E.02018
; LINE_WIDTH: 0.428086
G1 X63.158 Y33.263 E.00722
; LINE_WIDTH: 0.453148
G1 X63.14 Y33.261 E.00061
; LINE_WIDTH: 0.470905
G1 X63.033 Y33.246 E.00378
; LINE_WIDTH: 0.502212
G1 X62.925 Y33.23 E.00406
G1 X62.916 Y33.213 E.00074
; LINE_WIDTH: 0.471592
G1 X62.765 Y32.925 E.01135
M204 S6000
G1 X62.179 Y33.467 F30000
; LINE_WIDTH: 0.491075
G1 F3000
M204 S500
G1 X62.152 Y33.637 E.00626
; LINE_WIDTH: 0.449094
G1 X62.125 Y33.806 E.00568
; LINE_WIDTH: 0.407113
G1 X62.098 Y33.975 E.00509
; LINE_WIDTH: 0.365132
G1 X62.07 Y34.145 E.0045
; LINE_WIDTH: 0.323151
G1 X62.043 Y34.314 E.00392
; LINE_WIDTH: 0.280618
G1 X62.015 Y34.488 E.00341
; LINE_WIDTH: 0.234631
G1 X61.991 Y34.66 E.00272
; LINE_WIDTH: 0.18586
G1 X61.966 Y34.835 E.00206
; LINE_WIDTH: 0.146743
G1 X61.95 Y34.974 E.00118
; LINE_WIDTH: 0.117526
G1 X61.933 Y35.112 E.00085
; WIPE_START
G1 X61.95 Y34.974 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X62.116 Y36.098 Z.6 F30000
G1 Z.2
G1 E.8 F1800
; LINE_WIDTH: 0.120661
G1 F3000
M204 S500
G1 X62.196 Y36.2 E.00082
; LINE_WIDTH: 0.150243
G1 X62.222 Y36.225 E.00032
G1 X62.235 Y36.208 E.00018
; LINE_WIDTH: 0.125802
G1 X62.248 Y36.192 E.00014
; LINE_WIDTH: 0.0880727
G1 X62.233 Y36.155 E.00015
M204 S6000
G1 X62.203 Y36.143 F30000
; LINE_WIDTH: 0.124565
G1 F3000
M204 S500
G2 X62.262 Y36.41 I6.249 J-1.242 E.00182
; WIPE_START
G1 X62.203 Y36.143 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X62.261 Y37.693 Z.6 F30000
G1 Z.2
G1 E.8 F1800
; LINE_WIDTH: 0.12218
G1 F3000
M204 S500
G1 X62.247 Y37.766 E.00048
G2 X62.193 Y38 I5.041 J1.288 E.00155
M204 S6000
G1 X62.188 Y37.935 F30000
; LINE_WIDTH: 0.15418
G1 F3000
M204 S500
G1 X62.219 Y37.896 E.00045
G1 X62.254 Y37.916 E.00037
; LINE_WIDTH: 0.109482
G1 X62.284 Y37.934 E.00019
M204 S6000
G1 X62.188 Y37.935 F30000
; LINE_WIDTH: 0.125982
G1 F3000
M204 S500
G1 X62.092 Y38.051 E.00102
M204 S6000
G1 X61.933 Y38.994 F30000
; LINE_WIDTH: 0.117513
G1 F3000
M204 S500
G1 X61.95 Y39.132 E.00085
; LINE_WIDTH: 0.146689
G1 X61.966 Y39.27 E.00118
; LINE_WIDTH: 0.185791
G1 X61.991 Y39.445 E.00206
; LINE_WIDTH: 0.234575
G1 X62.015 Y39.618 E.00272
; LINE_WIDTH: 0.280571
G1 X62.043 Y39.792 E.00341
; LINE_WIDTH: 0.323114
G1 X62.07 Y39.961 E.00392
; LINE_WIDTH: 0.365106
G1 X62.098 Y40.13 E.0045
; LINE_WIDTH: 0.407099
G1 X62.125 Y40.3 E.00509
; LINE_WIDTH: 0.449092
G1 X62.152 Y40.469 E.00568
; LINE_WIDTH: 0.491084
G1 X62.179 Y40.638 E.00626
M204 S6000
G1 X61.861 Y41.03 F30000
; FEATURE: Bottom surface
; LINE_WIDTH: 0.50326
G1 F6300
M204 S500
G1 X62.334 Y41.503 E.0251
M204 S6000
G1 X62.765 Y41.181 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.471568
G1 F3000
M204 S500
G1 X62.916 Y40.893 E.01134
; LINE_WIDTH: 0.502221
G1 X62.925 Y40.876 E.00075
G1 X63.032 Y40.86 E.00406
; LINE_WIDTH: 0.47093
G1 X63.14 Y40.845 E.00378
; LINE_WIDTH: 0.45318
G1 X63.158 Y40.842 E.00061
; LINE_WIDTH: 0.428089
G1 X63.387 Y40.82 E.00722
; LINE_WIDTH: 0.381294
G1 X64.119 Y40.81 E.02018
; LINE_WIDTH: 0.405138
G1 X64.363 Y40.829 E.00722
; LINE_WIDTH: 0.439392
G1 X64.494 Y40.845 E.00427
; LINE_WIDTH: 0.469399
G1 X64.608 Y40.859 E.00401
; LINE_WIDTH: 0.502983
G3 X64.953 Y40.916 I-1.141 J7.93 E.01308
M204 S6000
G1 X65.664 Y40.593 F30000
; FEATURE: Bottom surface
; LINE_WIDTH: 0.5914
G1 F6300
M204 S500
G1 X66.576 Y41.505 E.05766
G1 X66.576 Y42.008 E.02247
G1 X66.344 Y42.049 E.01052
G1 X65.148 Y40.853 E.0756
; WIPE_START
G1 X66.344 Y42.049 E-.64273
G1 X66.576 Y42.008 E-.08941
G1 X66.576 Y41.934 E-.02785
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X66.519 Y39.983 Z.6 F30000
G1 Z.2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.363003
G1 F3000
M204 S500
G1 X66.382 Y39.755 E.00694
; LINE_WIDTH: 0.323054
G1 X66.256 Y39.53 E.0059
; LINE_WIDTH: 0.286493
G3 X66.017 Y35.045 I4.12 J-2.468 E.09275
G1 X66.135 Y34.806 E.00529
; LINE_WIDTH: 0.31013
G1 X66.38 Y34.355 E.01118
; LINE_WIDTH: 0.361691
G1 X66.514 Y34.13 E.00681
; LINE_WIDTH: 0.390022
G1 X66.645 Y33.924 E.0069
; WIPE_START
G1 X66.514 Y34.13 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X66.457 Y31.682 Z.6 F30000
G1 Z.2
G1 E.8 F1800
; LINE_WIDTH: 0.512249
G1 F3000
M204 S500
G2 X66.507 Y31.402 I-6.288 J-1.259 E.0109
; LINE_WIDTH: 0.486512
G1 X66.522 Y31.287 E.00418
; LINE_WIDTH: 0.453649
G1 X66.539 Y31.155 E.00446
; LINE_WIDTH: 0.415099
G1 X66.56 Y30.911 E.00744
; LINE_WIDTH: 0.380412
G1 X66.559 Y30.18 E.02011
; LINE_WIDTH: 0.418055
G1 X66.537 Y29.933 E.00757
; LINE_WIDTH: 0.455444
G1 X66.522 Y29.822 E.00375
; LINE_WIDTH: 0.483712
G1 X66.508 Y29.712 E.004
G1 X66.478 Y29.681 E.00153
; LINE_WIDTH: 0.453884
G1 X66.07 Y29.263 E.01955
M204 S6000
G1 X66.08 Y29.254 F30000
; LINE_WIDTH: 0.275465
G1 F3000
M204 S500
G1 X66.736 Y29.953 E.01816
M204 S6000
G1 X66.736 Y29.942 F30000
; LINE_WIDTH: 0.1291
G1 F3000
M204 S500
G3 X66.083 Y29.252 I11.66 J-11.705 E.00667
; WIPE_START
G1 X66.736 Y29.942 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X67.193 Y29.347 Z.6 F30000
G1 Z.2
G1 E.8 F1800
; LINE_WIDTH: 0.328688
G1 F3000
M204 S500
G1 X67.412 Y29.311 E.00517
; LINE_WIDTH: 0.296297
G1 X67.597 Y29.272 E.0039
; LINE_WIDTH: 0.265158
G2 X68.277 Y29.044 I-1.428 J-5.388 E.01299
M204 S6000
G1 X68.345 Y28.865 F30000
; LINE_WIDTH: 0.160403
G1 F3000
M204 S500
G3 X67.936 Y29.283 I-7.614 J-7.051 E.0056
M204 S6000
G1 X67.888 Y29.298 F30000
; LINE_WIDTH: 0.245592
G1 F3000
M204 S500
G1 X68.434 Y28.803 E.01217
M204 S6000
G1 X68.417 Y28.787 F30000
; LINE_WIDTH: 0.117678
G1 F3000
M204 S500
G1 X68.345 Y28.865 E.00064
; WIPE_START
G1 X68.417 Y28.787 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X64.954 Y28.443 Z.6 F30000
G1 Z.2
G1 E.8 F1800
; LINE_WIDTH: 0.462629
G1 F3000
M204 S500
G2 X64.669 Y28.382 I-1.529 J6.515 E.00997
; LINE_WIDTH: 0.429268
G1 X64.575 Y28.367 E.003
; LINE_WIDTH: 0.395296
G1 X64.466 Y28.349 E.00317
; LINE_WIDTH: 0.353079
G1 X64.265 Y28.324 E.00512
; LINE_WIDTH: 0.298852
G1 X63.866 Y28.303 E.00833
G1 X63.466 Y28.317 E.00834
; LINE_WIDTH: 0.333637
G1 X63.264 Y28.337 E.00481
; LINE_WIDTH: 0.368047
G1 X63.17 Y28.351 E.00252
; LINE_WIDTH: 0.397729
G1 X63.06 Y28.367 E.00323
; LINE_WIDTH: 0.42921
G1 X62.982 Y28.382 E.0025
; LINE_WIDTH: 0.45308
G1 X62.904 Y28.397 E.00265
G1 X62.885 Y28.437 E.0015
; LINE_WIDTH: 0.397873
G1 X62.774 Y28.689 E.00795
; WIPE_START
G1 X62.885 Y28.437 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X61.775 Y28.976 Z.6 F30000
G1 Z.2
G1 E.8 F1800
; LINE_WIDTH: 0.292847
G1 F3000
M204 S500
G1 X60.755 Y28.644 E.02183
; WIPE_START
G1 X61.775 Y28.976 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X61.392 Y30.031 Z.6 F30000
G1 Z.2
G1 E.8 F1800
; LINE_WIDTH: 0.127192
G1 F3000
M204 S500
G1 X61.468 Y30.2 E.00127
; LINE_WIDTH: 0.152538
G1 X61.705 Y30.774 E.00555
M204 S6000
G1 X61.576 Y30.758 F30000
; LINE_WIDTH: 0.308035
G1 F3000
M204 S500
G1 X61.59 Y30.958 E.00435
; LINE_WIDTH: 0.344469
G1 X61.612 Y31.161 E.00501
; LINE_WIDTH: 0.382309
G1 X61.627 Y31.255 E.00264
; LINE_WIDTH: 0.42563
G2 X61.702 Y31.687 I9.565 J-1.445 E.01365
M204 S6000
G1 X61.576 Y30.758 F30000
; LINE_WIDTH: 0.287721
G1 F3000
M204 S500
G1 X61.571 Y30.441 E.00632
G1 X61.596 Y30.415 E.00072
; LINE_WIDTH: 0.222975
G1 X61.622 Y30.389 E.00053
; LINE_WIDTH: 0.175022
G1 X61.647 Y30.362 E.00039
; LINE_WIDTH: 0.123892
G2 X61.699 Y30.18 I-.721 J-.306 E.00126
; WIPE_START
G1 X61.647 Y30.362 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X69.184 Y29.158 Z.6 F30000
G1 X72.269 Y28.665 Z.6
G1 Z.2
G1 E.8 F1800
; LINE_WIDTH: 0.11757
G1 F3000
M204 S500
G1 X72.405 Y28.681 E.00084
; LINE_WIDTH: 0.146868
G1 X72.542 Y28.698 E.00116
; LINE_WIDTH: 0.185941
G1 X72.716 Y28.722 E.00205
; LINE_WIDTH: 0.23458
G1 X72.887 Y28.746 E.0027
; LINE_WIDTH: 0.280498
G1 X73.061 Y28.774 E.0034
; LINE_WIDTH: 0.32303
G1 X73.23 Y28.802 E.00391
; LINE_WIDTH: 0.365023
G1 X73.399 Y28.829 E.0045
; LINE_WIDTH: 0.407016
G1 X73.569 Y28.856 E.00509
; LINE_WIDTH: 0.449009
G1 X73.738 Y28.884 E.00567
; LINE_WIDTH: 0.491002
G1 X73.907 Y28.911 E.00626
M204 S6000
G1 X74.14 Y28.612 F30000
; FEATURE: Bottom surface
; LINE_WIDTH: 0.5914
G1 F6300
M204 S500
G1 X74.698 Y29.17 E.03525
M204 S6000
G1 X74.183 Y29.417 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.49568
G1 F3000
M204 S500
G1 X74.121 Y29.809 E.01463
; LINE_WIDTH: 0.468936
G1 X74.119 Y29.828 E.00066
; LINE_WIDTH: 0.45371
G1 X74.106 Y29.942 E.00386
; LINE_WIDTH: 0.426516
G1 X74.092 Y30.073 E.00411
; LINE_WIDTH: 0.386751
G1 X74.071 Y30.56 E.01366
G1 X74.094 Y31.049 E.01372
; LINE_WIDTH: 0.428303
G1 X74.106 Y31.164 E.00362
; LINE_WIDTH: 0.455896
G1 X74.121 Y31.297 E.00452
; LINE_WIDTH: 0.495705
G1 X74.183 Y31.689 E.01463
; WIPE_START
G1 X74.121 Y31.297 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X75.391 Y32.914 Z.6 F30000
G1 Z.2
G1 E.8 F1800
; FEATURE: Bottom surface
; LINE_WIDTH: 0.5914
G1 F6300
M204 S500
G1 X74.507 Y32.031 E.05583
G1 X74.067 Y32.1 E.01991
G1 X74.067 Y32.367 E.01192
G1 X75.008 Y33.307 E.05946
G1 X74.232 Y33.307 E.03467
G1 X73.861 Y32.937 E.02344
; WIPE_START
G1 X74.232 Y33.307 E-.19927
G1 X75.008 Y33.307 E-.29476
G1 X74.513 Y32.812 E-.26597
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X75.765 Y32.925 Z.6 F30000
G1 Z.2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.471685
G1 F3000
M204 S500
G1 X75.916 Y33.213 E.01135
; LINE_WIDTH: 0.50219
G1 X75.925 Y33.23 E.00074
G1 X76.033 Y33.246 E.00406
; LINE_WIDTH: 0.470874
G1 X76.14 Y33.261 E.00378
; LINE_WIDTH: 0.453114
G1 X76.158 Y33.263 E.00061
; LINE_WIDTH: 0.428043
G1 X76.387 Y33.286 E.00722
; LINE_WIDTH: 0.381272
G1 X77.119 Y33.295 E.02018
; LINE_WIDTH: 0.405099
G1 X77.363 Y33.277 E.00722
; LINE_WIDTH: 0.439372
G1 X77.494 Y33.261 E.00427
; LINE_WIDTH: 0.469384
G1 X77.608 Y33.247 E.00401
; LINE_WIDTH: 0.502965
G2 X77.953 Y33.19 I-1.126 J-7.838 E.01308
M204 S6000
G1 X78.205 Y33.553 F30000
; LINE_WIDTH: 0.21392
G1 F3000
M204 S500
G1 X78.736 Y33.553 E.0074
; WIPE_START
G1 X78.205 Y33.553 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X78.537 Y32.523 Z.6 F30000
G1 Z.2
G1 E.8 F1800
; LINE_WIDTH: 0.120707
G1 F3000
M204 S500
G1 X78.736 Y32.377 E.00157
M204 S6000
G1 X78.931 Y31.682 F30000
; LINE_WIDTH: 0.472513
G1 F3000
M204 S500
G1 X78.982 Y31.452 E.00827
; LINE_WIDTH: 0.448132
G1 X78.999 Y31.358 E.00316
; LINE_WIDTH: 0.4117
G1 X79.018 Y31.248 E.00335
; LINE_WIDTH: 0.380132
G1 X79.031 Y31.154 E.00261
; LINE_WIDTH: 0.353242
G1 X79.045 Y31.046 E.00274
; LINE_WIDTH: 0.321722
G1 X79.062 Y30.846 E.00456
; LINE_WIDTH: 0.293244
G1 X79.062 Y30.248 E.01221
; LINE_WIDTH: 0.323979
G1 X79.043 Y30.046 E.00463
; LINE_WIDTH: 0.354999
G1 X79.031 Y29.952 E.00241
; LINE_WIDTH: 0.382269
G1 X79.016 Y29.842 E.00306
; LINE_WIDTH: 0.414393
G1 X78.999 Y29.748 E.00289
; LINE_WIDTH: 0.451508
G1 X78.978 Y29.635 E.00382
M204 S6000
G1 X78.939 Y29.469 F30000
; LINE_WIDTH: 0.559076
G1 F3000
M204 S500
G1 X78.914 Y29.388 E.00356
; LINE_WIDTH: 0.600757
G2 X78.858 Y29.248 I-1.9 J.668 E.00686
; LINE_WIDTH: 0.650276
G1 X78.847 Y29.224 E.00129
G2 X78.755 Y29.059 I-1.984 J1 E.00939
; LINE_WIDTH: 0.688797
G1 X78.733 Y29.027 E.00203
G2 X78.27 Y28.591 I-1.239 J.855 E.03372
; LINE_WIDTH: 0.640842
G2 X78.101 Y28.505 I-1.106 J1.958 E.00925
; LINE_WIDTH: 0.591031
G1 X78.078 Y28.495 E.00113
G2 X77.214 Y28.181 I-4.572 J11.244 E.04104
M204 S6000
G1 X77.265 Y28.324 F30000
; LINE_WIDTH: 0.353079
G1 F3000
M204 S500
G1 X77.466 Y28.349 E.00512
; LINE_WIDTH: 0.395296
G1 X77.575 Y28.367 E.00317
; LINE_WIDTH: 0.429268
G1 X77.669 Y28.382 E.003
; LINE_WIDTH: 0.448442
G1 X77.687 Y28.386 E.0006
M204 S6000
G1 X77.265 Y28.324 F30000
; LINE_WIDTH: 0.298852
G1 F3000
M204 S500
G1 X76.866 Y28.303 E.00833
G1 X76.466 Y28.317 E.00834
; LINE_WIDTH: 0.333637
G1 X76.264 Y28.337 E.00481
; LINE_WIDTH: 0.368047
G1 X76.17 Y28.351 E.00252
; LINE_WIDTH: 0.397729
G1 X76.06 Y28.367 E.00323
; LINE_WIDTH: 0.42921
G1 X75.982 Y28.382 E.0025
; LINE_WIDTH: 0.45308
G1 X75.904 Y28.397 E.00265
G1 X75.885 Y28.437 E.0015
; LINE_WIDTH: 0.397873
G1 X75.774 Y28.689 E.00795
; WIPE_START
G1 X75.885 Y28.437 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X81.599 Y33.497 Z.6 F30000
G1 X82.782 Y34.544 Z.6
G1 Z.2
G1 E.8 F1800
; FEATURE: Bottom surface
; LINE_WIDTH: 0.51292
G1 F6300
M204 S500
G1 X82.036 Y33.798 E.04039
G1 X81.371 Y33.798 E.02546
G1 X82.576 Y35.003 E.06525
G1 X82.576 Y35.202 E.00763
G2 X82.31 Y35.401 I.491 J.935 E.01279
G1 X80.707 Y33.798 E.08682
G1 X80.042 Y33.798 E.02546
G1 X82 Y35.756 E.10604
G1 X81.95 Y35.817 E.00302
G1 X81.761 Y36.182 E.01573
G1 X79.377 Y33.798 E.12909
G1 X79.124 Y33.798 E.00969
G1 X79.124 Y34.048 E.00957
G1 X78.963 Y34.048 E.00619
G1 X81.609 Y36.695 E.14336
G2 X81.601 Y37.351 I2.822 J.366 E.02518
G1 X78.642 Y34.392 E.16025
G3 X78.884 Y35.299 I-4.914 J1.797 E.03599
G1 X82.576 Y38.991 E.19995
G1 X82.575 Y39.654 E.02542
G1 X79.011 Y36.091 E.193
G3 X79.057 Y36.802 I-6.364 J.768 E.02729
G1 X82.563 Y40.307 E.18988
G1 X81.898 Y40.307 E.02546
G1 X79.056 Y37.465 E.15395
G3 X79.002 Y38.076 I-5.106 J-.146 E.02349
G1 X81.234 Y40.307 E.12088
G1 X80.569 Y40.307 E.02546
G1 X78.913 Y38.652 E.08968
G3 X78.794 Y39.197 I-3.462 J-.47 E.02141
G1 X79.904 Y40.307 E.06013
G1 X79.24 Y40.307 E.02546
G1 X78.486 Y39.554 E.0408
; WIPE_START
G1 X79.24 Y40.307 E-.40482
G1 X79.904 Y40.307 E-.25258
G1 X79.713 Y40.116 E-.10261
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X78.736 Y40.553 Z.6 F30000
G1 Z.2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.21392
G1 F3000
M204 S500
G1 X78.205 Y40.553 E.0074
M204 S6000
G1 X77.953 Y40.916 F30000
; LINE_WIDTH: 0.502962
G1 F3000
M204 S500
G2 X77.608 Y40.859 I-1.449 J7.652 E.01308
; LINE_WIDTH: 0.469382
G1 X77.494 Y40.845 E.00401
; LINE_WIDTH: 0.439379
G1 X77.363 Y40.829 E.00427
; LINE_WIDTH: 0.405112
G1 X77.119 Y40.81 E.00722
; LINE_WIDTH: 0.381272
G1 X76.387 Y40.82 E.02018
; LINE_WIDTH: 0.428064
G1 X76.158 Y40.842 E.00722
; LINE_WIDTH: 0.453147
G1 X76.14 Y40.845 E.00061
; LINE_WIDTH: 0.470903
G1 X76.032 Y40.86 E.00378
; LINE_WIDTH: 0.502194
G1 X75.925 Y40.876 E.00406
G1 X75.916 Y40.893 E.00075
; LINE_WIDTH: 0.471576
G1 X75.765 Y41.181 E.01134
M204 S6000
G1 X75.452 Y41.423 F30000
; FEATURE: Bottom surface
; LINE_WIDTH: 0.52624
G1 F6300
M204 S500
G1 X74.828 Y40.798 E.03478
G1 X74.144 Y40.798 E.02692
G1 X74.919 Y41.573 E.04316
G1 X74.601 Y41.938 E.01908
G1 X73.861 Y41.199 E.04117
; WIPE_START
G1 X74.601 Y41.938 E-.39726
G1 X74.919 Y41.573 E-.18409
G1 X74.586 Y41.241 E-.17865
; WIPE_END
G1 E-.03999 F1800
M204 S6000
G1 X74.183 Y42.417 Z.6 F30000
G1 Z.2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.49568
G1 F3000
M204 S500
G1 X74.121 Y42.809 E.01463
; LINE_WIDTH: 0.468936
G1 X74.119 Y42.828 E.00066
; LINE_WIDTH: 0.45371
G1 X74.106 Y42.942 E.00385
; LINE_WIDTH: 0.426516
G1 X74.092 Y43.073 E.00411
; LINE_WIDTH: 0.386751
G1 X74.071 Y43.56 E.01366
G1 X74.094 Y44.049 E.01372
; LINE_WIDTH: 0.428303
M73 P48 R7
G1 X74.106 Y44.164 E.00362
; LINE_WIDTH: 0.455896
G1 X74.121 Y44.297 E.00452
; LINE_WIDTH: 0.495692
G1 X74.183 Y44.689 E.01463
M204 S6000
G1 X74.318 Y44.852 F30000
; FEATURE: Bottom surface
; LINE_WIDTH: 0.5914
G1 F6300
M204 S500
G1 X74.978 Y45.513 E.04176
M204 S6000
G1 X75.774 Y45.417 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.39777
G1 F3000
M204 S500
G1 X75.885 Y45.668 E.00795
; LINE_WIDTH: 0.453047
G1 X75.904 Y45.709 E.0015
G1 X75.982 Y45.724 E.00265
; LINE_WIDTH: 0.429197
G1 X76.06 Y45.739 E.0025
; LINE_WIDTH: 0.397714
G1 X76.17 Y45.755 E.00323
; LINE_WIDTH: 0.368031
G1 X76.264 Y45.769 E.00252
; LINE_WIDTH: 0.333626
G1 X76.466 Y45.789 E.00481
; LINE_WIDTH: 0.298852
G1 X76.866 Y45.803 E.00834
G1 X77.265 Y45.781 E.00833
; LINE_WIDTH: 0.35306
G1 X77.466 Y45.757 E.00512
; LINE_WIDTH: 0.395269
G1 X77.575 Y45.739 E.00317
; LINE_WIDTH: 0.42925
G1 X77.669 Y45.723 E.003
; LINE_WIDTH: 0.44842
G1 X77.687 Y45.72 E.0006
M204 S6000
G1 X78.101 Y45.601 F30000
; LINE_WIDTH: 0.640834
G1 F3000
M204 S500
G2 X78.27 Y45.515 I-.929 J-2.031 E.00925
; LINE_WIDTH: 0.688795
G2 X78.733 Y45.08 I-.774 J-1.289 E.03366
G1 X78.755 Y45.047 E.0021
; LINE_WIDTH: 0.650264
G2 X78.847 Y44.882 I-1.885 J-1.163 E.00937
G1 X78.858 Y44.858 E.00129
; LINE_WIDTH: 0.600803
G2 X78.913 Y44.718 I-1.838 J-.806 E.00687
; LINE_WIDTH: 0.559097
G1 X78.939 Y44.637 E.00357
M204 S6000
G1 X78.978 Y44.471 F30000
; LINE_WIDTH: 0.468782
G1 F3000
M204 S500
G1 X78.982 Y44.452 E.00067
; LINE_WIDTH: 0.448132
G1 X78.999 Y44.358 E.00316
; LINE_WIDTH: 0.4117
G1 X79.018 Y44.248 E.00335
; LINE_WIDTH: 0.380132
G1 X79.031 Y44.154 E.00261
; LINE_WIDTH: 0.353242
G1 X79.045 Y44.046 E.00274
; LINE_WIDTH: 0.321722
G1 X79.062 Y43.846 E.00456
; LINE_WIDTH: 0.293244
G1 X79.062 Y43.248 E.01221
; LINE_WIDTH: 0.323979
G1 X79.043 Y43.046 E.00463
; LINE_WIDTH: 0.354999
G1 X79.031 Y42.952 E.00241
; LINE_WIDTH: 0.382269
G1 X79.016 Y42.842 E.00306
; LINE_WIDTH: 0.414393
G1 X78.999 Y42.748 E.00289
; LINE_WIDTH: 0.465437
G1 X78.931 Y42.423 E.01143
M204 S6000
G1 X78.736 Y41.729 F30000
; LINE_WIDTH: 0.12073
G1 F3000
M204 S500
G1 X78.537 Y41.582 E.00157
; WIPE_START
G1 X78.736 Y41.729 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X78.101 Y45.601 Z.6 F30000
G1 Z.2
G1 E.8 F1800
; LINE_WIDTH: 0.590795
G1 F3000
M204 S500
G1 X78.077 Y45.611 E.00113
G3 X77.214 Y45.924 I-4.593 J-11.301 E.04102
; WIPE_START
G1 X78.077 Y45.611 E-.73956
G1 X78.101 Y45.601 E-.02044
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X73.907 Y45.195 Z.6 F30000
G1 Z.2
G1 E.8 F1800
; LINE_WIDTH: 0.490966
G1 F3000
M204 S500
G1 X73.738 Y45.222 E.00626
; LINE_WIDTH: 0.448976
G1 X73.569 Y45.25 E.00567
; LINE_WIDTH: 0.406987
G1 X73.399 Y45.277 E.00509
; LINE_WIDTH: 0.364997
G1 X73.23 Y45.304 E.0045
; LINE_WIDTH: 0.323008
G1 X73.061 Y45.331 E.00391
; LINE_WIDTH: 0.280482
G1 X72.887 Y45.359 E.0034
; LINE_WIDTH: 0.234585
G1 X72.716 Y45.384 E.0027
; LINE_WIDTH: 0.185982
G1 X72.542 Y45.408 E.00204
; LINE_WIDTH: 0.146901
G1 X72.406 Y45.424 E.00117
; LINE_WIDTH: 0.117581
G1 X72.269 Y45.441 E.00084
; WIPE_START
G1 X72.406 Y45.424 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X66.761 Y40.287 Z.6 F30000
G1 X66.645 Y40.181 Z.6
G1 Z.2
G1 E.8 F1800
; LINE_WIDTH: 0.390094
G1 F3000
M204 S500
G1 X66.519 Y39.983 E.00664
; WIPE_START
G1 X66.645 Y40.181 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X61.702 Y42.419 Z.6 F30000
G1 Z.2
G1 E.8 F1800
; LINE_WIDTH: 0.429515
G1 F3000
M204 S500
G1 X61.642 Y42.756 E.01079
; LINE_WIDTH: 0.411728
G1 X61.627 Y42.85 E.00287
; LINE_WIDTH: 0.38011
G1 X61.611 Y42.959 E.00302
; LINE_WIDTH: 0.341482
G1 X61.589 Y43.16 E.00491
; LINE_WIDTH: 0.296199
G1 X61.571 Y43.665 E.01042
; LINE_WIDTH: 0.270864
G1 X61.596 Y43.691 E.00068
; LINE_WIDTH: 0.222861
G1 X61.622 Y43.717 E.00053
; LINE_WIDTH: 0.174858
G1 X61.647 Y43.743 E.00039
; LINE_WIDTH: 0.123855
G1 X61.649 Y43.748 E.00003
G3 X61.699 Y43.926 I-.924 J.356 E.00122
M204 S6000
G1 X61.468 Y43.906 F30000
; LINE_WIDTH: 0.127125
G1 F3000
M204 S500
G1 X61.393 Y44.074 E.00127
M204 S6000
G1 X61.468 Y43.906 F30000
; LINE_WIDTH: 0.152404
G1 F3000
M204 S500
G1 X61.705 Y43.331 E.00555
; CHANGE_LAYER
; Z_HEIGHT: 0.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F3000
G1 X61.468 Y43.906 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 2/40
; update layer progress
M73 L2
M991 S0 P1 ;notify layer change
M106 S255
M106 P2 S178
; open powerlost recovery
M1003 S1
M976 S1 P1 ; scan model before printing 2nd layer
M400 P100
G1 E.8
G1 E-.8
M204 S10000
G17
G3 Z.6 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X63.099 Y39.763
G1 Z.4
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.317 J-2.71 E.17009
G1 X65.757 Y34.343 E.08168
G2 X65.256 Y35.529 I7.02 J3.665 E.03962
G2 X65.757 Y39.763 I5.307 J1.518 E.13449
G1 X63.159 Y39.763 E.07984
; WIPE_START
M204 S10000
G1 X62.87 Y39.034 E-.29778
G1 X62.736 Y38.433 E-.2342
G1 X62.652 Y37.839 E-.22803
; WIPE_END
G1 E-.04 F1800
G1 X69.501 Y41.208 Z.8 F30000
G1 X70.405 Y41.653 Z.8
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X70.384 Y41.648 E.00071
G3 X70.142 Y32.454 I-.059 J-4.598 E.4751
G1 X70.385 Y32.451 E.00805
G3 X70.885 Y41.614 I-.059 J4.598 E.45869
G1 X70.465 Y41.648 E.01399
G1 X70.41 Y41.26 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.379 Y41.256 E.00097
G3 X70.158 Y32.846 I-.053 J-4.207 E.40257
G1 X70.379 Y32.843 E.00681
G3 X70.837 Y41.225 I-.054 J4.207 E.3887
G1 X70.47 Y41.255 E.01131
; WIPE_START
M204 S10000
G1 X70.379 Y41.256 E-.03466
G1 X70.149 Y41.259 E-.0874
G1 X69.691 Y41.216 E-.17471
G1 X69.241 Y41.122 E-.17473
G1 X68.804 Y40.98 E-.17473
G1 X68.531 Y40.857 E-.11378
; WIPE_END
G1 E-.04 F1800
G1 X67.685 Y33.271 Z.8 F30000
G1 X67.267 Y29.532 Z.8
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X68.24 Y29.224 E.03384
G3 X70.16 Y28.952 I2.225 J8.803 E.06443
G3 X73.424 Y29.547 I.103 J8.692 E.11074
G1 X73.424 Y33.113 E.11828
G1 X72.35 Y32.595 E.03955
G2 X68.496 Y32.508 I-2.03 J4.52 E.13135
G2 X67.22 Y33.113 I6.089 J14.505 E.04686
G1 X67.22 Y29.557 E.11795
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.813 J7.835 E.08027
G3 X73.032 Y29.83 I.131 J7.917 E.08977
G1 X73.032 Y32.488 E.08168
G2 X71.854 Y31.99 I-3.668 J7.026 E.03935
G2 X67.612 Y32.488 I-1.527 J5.303 E.13476
G1 X67.612 Y29.89 E.07983
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.29778
G1 X68.942 Y29.467 E-.23437
G1 X69.536 Y29.384 E-.22785
; WIPE_END
G1 E-.04 F1800
G1 X72.602 Y36.373 Z.8 F30000
G1 X74.262 Y40.155 Z.8
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X74.78 Y39.081 E.03955
G2 X74.866 Y35.227 I-4.52 J-2.03 E.13134
G2 X74.262 Y33.951 I-14.507 J6.09 E.04686
G1 X77.827 Y33.951 E.11828
G3 X78.345 Y35.923 I-8.926 J3.394 E.06775
G3 X77.828 Y40.155 I-8.624 J1.094 E.14289
G1 X74.322 Y40.155 E.11629
G1 X74.886 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X75.387 Y38.576 I-7.017 J-3.664 E.03963
G2 X74.886 Y34.343 I-5.307 J-1.518 E.13448
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.317 J2.71 E.17009
G1 X74.946 Y39.763 E.07984
; WIPE_START
M204 S10000
G1 X75.23 Y39.025 E-.30054
G1 X75.387 Y38.576 E-.18064
G1 X75.546 Y37.882 E-.27076
G1 X75.549 Y37.86 E-.00806
; WIPE_END
G1 E-.04 F1800
G1 X78.701 Y30.909 Z.8 F30000
G1 X78.918 Y30.43 Z.8
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X78.915 Y30.46 E.00102
G3 X76.682 Y28.455 I-2.097 J.089 E.32645
G1 X76.862 Y28.451 E.00597
G3 X78.867 Y30.093 I-.044 J2.098 E.09263
G1 X78.909 Y30.37 E.00932
G1 X78.529 Y30.502 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.51 Y30.778 E.0085
G3 X76.708 Y28.846 I-1.691 J-.229 E.23669
G1 X76.854 Y28.843 E.00449
G3 X78.522 Y30.443 I-.035 J1.706 E.07801
; WIPE_START
M204 S10000
G1 X78.51 Y30.778 E-.12756
G1 X78.45 Y31.074 E-.1147
G1 X78.398 Y31.216 E-.05749
G1 X78.257 Y31.483 E-.11484
G1 X78.07 Y31.721 E-.11485
G1 X77.845 Y31.923 E-.11489
G1 X77.588 Y32.082 E-.11491
G1 X77.586 Y32.083 E-.00076
; WIPE_END
G1 E-.04 F1800
G1 X69.957 Y31.853 Z.8 F30000
G1 X65.567 Y31.721 Z.8
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X65.35 Y31.983 E.01129
G3 X63.682 Y28.455 I-1.532 J-1.434 E.27113
G1 X63.862 Y28.451 E.00597
G3 X65.594 Y31.667 I-.044 J2.098 E.14702
G1 X65.268 Y31.462 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.25 Y31.479 E.00074
G3 X63.708 Y28.846 I-1.432 J-.929 E.21354
G1 X63.854 Y28.843 E.00449
G3 X65.391 Y31.213 I-.035 J1.706 E.10224
G1 X65.294 Y31.409 E.0067
; WIPE_START
M204 S10000
G1 X65.25 Y31.479 E-.03157
G1 X65.07 Y31.721 E-.11464
G1 X64.845 Y31.923 E-.11489
G1 X64.588 Y32.082 E-.11491
G1 X64.307 Y32.193 E-.11493
G1 X64.01 Y32.253 E-.11479
G1 X63.86 Y32.263 E-.05748
G1 X63.605 Y32.246 E-.0968
; WIPE_END
G1 E-.04 F1800
G1 X65.084 Y39.734 Z.8 F30000
G1 X65.899 Y43.861 Z.8
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X65.816 Y44.191 E.0113
G3 X63.682 Y41.455 I-1.998 J-.642 E.30185
G1 X63.862 Y41.451 E.00597
G3 X65.902 Y43.801 I-.044 J2.098 E.11627
G1 X65.523 Y43.646 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.51 Y43.778 E.00409
G3 X63.708 Y41.846 I-1.691 J-.229 E.2367
G1 X63.854 Y41.843 E.00449
G3 X65.524 Y43.477 I-.035 J1.706 E.07908
G1 X65.523 Y43.586 E.00333
; WIPE_START
M204 S10000
G1 X65.51 Y43.778 E-.07331
G1 X65.45 Y44.074 E-.11475
G1 X65.398 Y44.216 E-.0575
G1 X65.257 Y44.483 E-.11484
G1 X65.07 Y44.721 E-.11485
G1 X64.845 Y44.923 E-.11489
G1 X64.588 Y45.082 E-.11491
G1 X64.453 Y45.135 E-.05496
; WIPE_END
G1 E-.04 F1800
G1 X67.22 Y40.993 Z.8 F30000
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X68.293 Y41.511 E.03955
G2 X72.147 Y41.598 I2.03 J-4.52 E.13134
G2 X73.424 Y40.993 I-6.09 J-14.507 E.04686
G1 X73.424 Y44.559 E.11828
G3 X71.452 Y45.076 I-3.395 J-8.927 E.06776
G3 X67.22 Y44.559 I-1.094 J-8.624 E.14289
G1 X67.22 Y41.053 E.11629
G1 X67.612 Y41.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X68.798 Y42.119 I3.665 J-7.02 E.03962
G2 X73.032 Y41.617 I1.518 J-5.307 E.13449
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.316 E.17009
G1 X67.612 Y41.677 E.07984
; WIPE_START
M204 S10000
G1 X68.35 Y41.962 E-.30057
G1 X68.798 Y42.119 E-.18053
G1 X69.259 Y42.235 E-.18076
G1 X69.514 Y42.276 E-.09813
; WIPE_END
G1 E-.04 F1800
G1 X74.733 Y43.769 Z.8 F30000
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X74.728 Y43.738 E.00101
G3 X76.682 Y41.455 I2.09 J-.19 E.11112
G1 X76.862 Y41.451 E.00597
G3 X74.795 Y44.104 I-.044 J2.098 E.30794
G1 X74.743 Y43.828 E.00932
G1 X75.118 Y43.676 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.118 Y43.402 E.00843
G3 X76.708 Y41.846 I1.7 J.148 E.07443
G1 X76.854 Y41.843 E.00449
G3 X75.122 Y43.736 I-.035 J1.706 E.24032
; WIPE_START
M204 S10000
G1 X75.118 Y43.402 E-.12697
G1 X75.138 Y43.252 E-.05752
G1 X75.217 Y42.96 E-.11486
G1 X75.347 Y42.687 E-.11486
G1 X75.522 Y42.441 E-.11489
G1 X75.738 Y42.229 E-.11487
G1 X75.988 Y42.059 E-.11485
G1 X75.991 Y42.058 E-.00118
; WIPE_END
G1 E-.04 F1800
G1 X68.472 Y43.368 Z.8 F30000
G1 X58.22 Y45.155 Z.8
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.019 J-1.606 E.08238
G1 X61.424 Y38.485 E.16863
G2 X62.245 Y37.735 I-.73 J-1.622 E.03752
G2 X62.816 Y40.155 I9.826 J-1.041 E.08271
G1 X66.381 Y40.155 E.11828
G3 X65.777 Y38.879 I13.869 J-7.352 E.04687
G3 X65.863 Y35.025 I4.605 J-1.824 E.13133
G1 X66.381 Y33.951 E.03956
G1 X62.816 Y33.951 E.11828
G2 X62.243 Y36.384 I9.287 J3.471 E.08316
G2 X61.424 Y35.613 I-1.552 J.827 E.038
G1 X61.424 Y30.537 E.16837
G2 X59.837 Y28.951 I-1.606 J.019 E.08238
G1 X58.22 Y28.951 E.05367
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12592
G1 X65.89 Y28.155 E.28083
G1 X65.922 Y28.234 E.00283
G2 X68.754 Y28.155 I1.398 J-.698 E.1177
G1 X77.81 Y28.155 E.30041
G3 X79.22 Y29.564 I.008 J1.401 E.07355
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.944 Y30.175 I.191 J1.789 E.01735
G3 X83.22 Y30.569 I-.134 J.386 E.01702
G1 X83.22 Y35.621 E.1676
G2 X83.22 Y38.485 I.602 J1.432 E.12089
G1 X83.22 Y43.537 E.16757
G3 X82.806 Y43.951 I-.402 J.012 E.02175
G1 X82.424 Y43.951 E.01267
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.11911
G3 X77.81 Y45.951 I-1.401 J.008 E.07355
G1 X68.754 Y45.951 E.30041
G2 X65.888 Y45.951 I-1.433 J.603 E.12093
G1 X57.424 Y45.951 E.28078
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.009 J-1.213 E.05802
G1 X61.032 Y38.197 E.16474
G1 X61.055 Y38.191 E.00075
G1 X61.113 Y38.178 E.00181
G2 X61.238 Y38.138 I-.248 J-1 E.00404
G1 X61.301 Y38.111 E.0021
G2 X61.383 Y38.071 I-.115 J-.339 E.00281
G1 X61.391 Y38.067 E.00028
G1 X61.454 Y38.028 E.00227
G2 X61.57 Y37.943 I-.376 J-.634 E.00442
G2 X61.63 Y37.89 I-.24 J-.332 E.00248
G1 X61.66 Y37.859 E.00132
G1 X61.709 Y37.805 E.00222
G1 X61.747 Y37.758 E.00188
G1 X61.748 Y37.756 E.00008
G1 X61.776 Y37.717 E.00144
G1 X61.812 Y37.66 E.0021
G1 X61.846 Y37.604 E.00198
G2 X61.869 Y37.557 I-.139 J-.098 E.00161
G1 X61.921 Y37.427 E.00431
G2 X61.95 Y37.328 I-.327 J-.148 E.00319
G1 X61.963 Y37.274 E.0017
G2 X61.975 Y37.19 I-.305 J-.085 E.00262
M73 P49 R7
G1 X61.982 Y37.121 E.00213
G1 X61.983 Y37.062 E.00183
G1 X61.981 Y36.963 E.00301
G2 X61.962 Y36.826 I-2.137 J.225 E.00427
G1 X61.961 Y36.819 E.00022
G2 X61.937 Y36.731 I-.383 J.055 E.00282
G1 X61.917 Y36.66 E.00225
G1 X61.915 Y36.656 E.00015
G1 X61.858 Y36.526 E.00435
G2 X61.807 Y36.438 I-.582 J.282 E.00313
G1 X61.755 Y36.361 E.00284
G1 X61.744 Y36.346 E.00059
G1 X61.708 Y36.303 E.00173
G2 X61.645 Y36.233 I-.343 J.245 E.00288
G1 X61.583 Y36.175 E.00262
G2 X61.504 Y36.113 I-.304 J.305 E.00309
G1 X61.467 Y36.085 E.00143
G1 X61.433 Y36.065 E.0012
G1 X61.328 Y36.007 E.0037
G1 X61.274 Y35.983 E.00182
G1 X61.239 Y35.968 E.00116
G1 X61.191 Y35.952 E.00156
G1 X61.132 Y35.933 E.00191
G1 X61.09 Y35.922 E.00132
G1 X61.032 Y35.909 E.00185
G1 X61.032 Y30.547 E.16474
G2 X59.827 Y29.343 I-1.213 J.009 E.05802
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X66.177 Y27.763 E.28102
G1 X66.191 Y27.824 E.00193
G1 X66.192 Y27.827 E.00009
G1 X66.2 Y27.856 E.00092
G1 X66.214 Y27.91 E.00171
G1 X66.22 Y27.927 E.00057
G1 X66.269 Y28.049 E.00403
G1 X66.294 Y28.096 E.00165
G1 X66.336 Y28.17 E.00259
G2 X66.371 Y28.222 I.217 J-.107 E.00194
G1 X66.414 Y28.279 E.00222
G2 X66.453 Y28.326 I.222 J-.146 E.00186
G1 X66.5 Y28.375 E.0021
G1 X66.534 Y28.407 E.00141
G1 X66.618 Y28.478 E.00339
G1 X66.658 Y28.508 E.00156
G1 X66.693 Y28.53 E.00124
G2 X66.77 Y28.576 I.252 J-.335 E.00277
G1 X66.844 Y28.612 E.00254
G1 X66.88 Y28.628 E.0012
G1 X66.964 Y28.659 E.00275
G1 X67.002 Y28.672 E.00125
G1 X67.096 Y28.693 E.00294
G1 X67.129 Y28.699 E.00103
G2 X67.387 Y28.714 I.188 J-1.066 E.00796
G1 X67.405 Y28.712 E.00056
G1 X67.516 Y28.701 E.00341
G1 X67.567 Y28.688 E.00163
G1 X67.642 Y28.67 E.00237
G1 X67.684 Y28.657 E.00136
G2 X67.813 Y28.606 I-.22 J-.747 E.00427
G1 X67.834 Y28.596 E.0007
G1 X67.905 Y28.558 E.00248
G1 X67.942 Y28.535 E.00133
G1 X67.997 Y28.5 E.002
G1 X68.031 Y28.474 E.00131
G1 X68.099 Y28.417 E.00272
G1 X68.131 Y28.387 E.00136
G1 X68.19 Y28.325 E.00262
G1 X68.227 Y28.282 E.00174
G1 X68.275 Y28.219 E.00244
G1 X68.304 Y28.174 E.00164
G1 X68.353 Y28.088 E.00304
G1 X68.376 Y28.045 E.0015
G1 X68.422 Y27.929 E.00385
G1 X68.43 Y27.909 E.00064
G2 X68.466 Y27.763 I-3.041 J-.83 E.00464
G1 X77.817 Y27.763 E.28734
G3 X79.612 Y29.557 I.001 J1.793 E.08661
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.904 Y29.767 I.392 J8.313 E.02682
G3 X83.612 Y30.558 I-.096 J.797 E.03562
G1 X83.612 Y35.91 E.16443
G1 X83.588 Y35.914 E.00074
G1 X83.569 Y35.918 E.0006
G1 X83.566 Y35.919 E.0001
G2 X83.471 Y35.945 I.114 J.6 E.00302
G2 X83.303 Y36.013 I.273 J.917 E.00557
G2 X83.228 Y36.054 I.16 J.38 E.00263
G1 X83.197 Y36.072 E.00111
G2 X83.089 Y36.149 I1.021 J1.546 E.00406
G2 X82.979 Y36.252 I.519 J.664 E.00466
G1 X82.93 Y36.306 E.00224
G1 X82.912 Y36.329 E.00088
G2 X82.858 Y36.402 I.294 J.273 E.00281
G1 X82.837 Y36.435 E.0012
G2 X82.799 Y36.502 I.297 J.217 E.00236
G1 X82.762 Y36.577 E.00256
G1 X82.748 Y36.608 E.00104
G1 X82.718 Y36.692 E.00275
G2 X82.677 Y36.852 I1.045 J.351 E.00508
G1 X82.668 Y36.912 E.00186
G2 X82.66 Y37.046 I.557 J.102 E.00413
G1 X82.661 Y37.11 E.00197
G2 X82.669 Y37.209 I.363 J.021 E.00306
G1 X82.675 Y37.243 E.00105
G1 X82.689 Y37.312 E.00217
G2 X82.729 Y37.447 I.764 J-.152 E.00433
G2 X82.764 Y37.537 I.346 J-.083 E.00297
G1 X82.808 Y37.62 E.00289
G2 X82.846 Y37.685 I.286 J-.121 E.00233
G1 X82.885 Y37.74 E.00208
G1 X82.901 Y37.763 E.00086
G2 X83.186 Y38.027 I1.029 J-.826 E.01197
G1 X83.188 Y38.028 E.00007
G2 X83.369 Y38.123 I.486 J-.708 E.00629
G1 X83.399 Y38.136 E.00101
G2 X83.479 Y38.163 I.139 J-.283 E.00261
G1 X83.547 Y38.182 E.00217
G1 X83.584 Y38.191 E.00118
G1 X83.612 Y38.196 E.00085
G1 X83.612 Y43.547 E.16443
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.09851
G3 X77.817 Y46.343 I-1.793 J.001 E.08661
G1 X68.466 Y46.343 E.28734
G1 X68.464 Y46.343 E.00006
G2 X68.43 Y46.196 I-1.081 J.176 E.00463
G1 X68.422 Y46.177 E.00065
G1 X68.376 Y46.061 E.00384
G1 X68.353 Y46.017 E.0015
G1 X68.304 Y45.931 E.00304
G1 X68.275 Y45.887 E.00164
G1 X68.227 Y45.824 E.00244
G1 X68.19 Y45.78 E.00174
G1 X68.131 Y45.719 E.00262
G1 X68.099 Y45.688 E.00136
G1 X68.031 Y45.632 E.00271
G1 X67.997 Y45.606 E.00132
G1 X67.942 Y45.571 E.00199
G1 X67.905 Y45.548 E.00134
G1 X67.834 Y45.51 E.00248
G1 X67.813 Y45.5 E.0007
G2 X67.684 Y45.449 I-.349 J.695 E.00427
G1 X67.642 Y45.435 E.00137
G1 X67.568 Y45.417 E.00235
G1 X67.516 Y45.405 E.00165
G1 X67.406 Y45.394 E.00337
G1 X67.387 Y45.392 E.0006
G2 X67.129 Y45.406 I-.07 J1.08 E.00795
G1 X67.096 Y45.413 E.00103
G1 X67.002 Y45.434 E.00294
G1 X66.964 Y45.447 E.00125
G1 X66.88 Y45.478 E.00275
G1 X66.844 Y45.494 E.0012
G1 X66.77 Y45.53 E.00254
G2 X66.693 Y45.576 I.175 J.381 E.00277
G1 X66.658 Y45.597 E.00124
G1 X66.618 Y45.628 E.00156
G1 X66.534 Y45.699 E.00338
G1 X66.5 Y45.73 E.00142
G1 X66.453 Y45.78 E.00209
G2 X66.414 Y45.826 I.185 J.194 E.00187
G1 X66.371 Y45.884 E.00221
G2 X66.336 Y45.936 I.182 J.159 E.00194
G1 X66.294 Y46.01 E.00259
G1 X66.269 Y46.058 E.00169
G2 X66.222 Y46.175 I1.681 J.747 E.00387
G1 X66.213 Y46.197 E.00072
G2 X66.178 Y46.343 I.993 J.314 E.00461
G1 X66.177 Y46.343 E.00004
G1 X57.032 Y46.343 E.28102
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46248
G1 X60.073 Y44.737 E-.09409
G1 X60.314 Y44.659 E-.09606
G1 X60.533 Y44.532 E-.09615
G1 X60.555 Y44.512 E-.01123
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z.8 F30000
G1 Z.4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.470633
G1 F14729.502
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 F15000
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432213
G2 X59.853 Y45.553 I.913 J-71.999 E.05828
G1 X60.042 Y45.547 E.00599
; LINE_WIDTH: 0.473584
G1 F14628.573
G2 X60.528 Y45.494 I-.293 J-4.906 E.01717
G1 X61.678 Y44.798 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F15000
G1 X61.533 Y44.846 E.00468
G1 X61.395 Y44.766 E.00491
G1 X61.01 Y45.155 E.01682
G1 X60.889 Y45.23 E.00439
G1 X60.932 Y45.559 E.01018
G1 X62.019 Y45.559 E.03341
G1 X61.996 Y45.434 E.0039
G3 X62.086 Y45.322 I.446 J.269 E.00442
G1 X61.78 Y44.985 E.014
G1 X61.706 Y44.85 E.00471
G1 X61.469 Y44.347 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.116617
G1 F15000
G1 X61.593 Y44.138 E.00146
G1 X61.627 Y42.635 F30000
; LINE_WIDTH: 0.146477
G1 F15000
G1 X61.758 Y42.444 E.00196
; LINE_WIDTH: 0.112327
G1 X61.827 Y42.348 E.00067
G1 X62.829 Y40.893 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.35872
G1 F15000
G1 X62.475 Y40.857 E.00917
G1 X62.4 Y40.821 E.00214
G1 X62.162 Y40.528 E.00969
G1 X62.162 Y41.271 E.01911
G3 X62.774 Y40.918 I1.231 J1.427 E.01829
G1 X66.393 Y41.259 F30000
; LINE_WIDTH: 0.537834
G1 F12729.491
G1 X66.161 Y41.051 E.01254
G1 X66.116 Y40.984 E.00324
G1 X65.226 Y40.984 E.03589
G1 X65.62 Y41.238 E.01889
G1 X65.997 Y41.593 E.02088
G1 X66.321 Y42.031 E.022
G1 X66.393 Y42.183 E.00675
G1 X66.393 Y41.319 E.03486
G1 X66.827 Y41.026 F30000
; LINE_WIDTH: 0.41999
G1 F15000
G1 X66.524 Y40.806 E.01151
G1 X66.349 Y40.547 E.00961
G1 X64.574 Y40.547 E.05453
; LINE_WIDTH: 0.437293
G1 X64.126 Y40.564 E.0144
; LINE_WIDTH: 0.46126
G3 X62.964 Y40.547 I-.482 J-6.671 E.03968
; LINE_WIDTH: 0.41999
G1 X62.574 Y40.521 E.012
G1 X62.49 Y40.418 E.0041
G3 X61.976 Y38.6 I10.88 J-4.057 E.05811
G1 X61.816 Y38.709 E.00596
G1 X61.816 Y41.883 E.09752
G1 X61.93 Y41.939 E.00391
G1 X62.092 Y41.756 E.00751
G1 X62.584 Y41.387 E.01889
G1 X63.028 Y41.189 E.01494
; LINE_WIDTH: 0.437573
G1 X63.326 Y41.11 E.00991
; LINE_WIDTH: 0.485978
G1 F14219.357
G1 X63.624 Y41.032 E.01112
G1 X64.12 Y41.037 E.01792
; LINE_WIDTH: 0.47855
G1 F14461.814
G1 X64.522 Y41.176 E.01511
; LINE_WIDTH: 0.42345
G1 F15000
G1 X64.924 Y41.315 E.01319
G3 X65.928 Y42.217 I-1.289 J2.443 E.04227
G1 X66.189 Y42.769 E.01893
; LINE_WIDTH: 0.437898
G1 X66.268 Y43.088 E.01057
; LINE_WIDTH: 0.473713
G1 F14624.21
G1 X66.347 Y43.407 E.01152
; LINE_WIDTH: 0.503465
G1 F13679.445
G1 X66.308 Y44.075 E.02512
; LINE_WIDTH: 0.537531
G1 F12737.28
G1 X66.195 Y44.445 E.0156
G1 X66.35 Y44.499 E.0066
G1 X66.436 Y44.679 E.00803
G1 X66.439 Y44.754 E.00303
G1 X66.765 Y44.642 E.01388
G1 X66.778 Y44.137 E.02037
; LINE_WIDTH: 0.50344
G1 F13680.187
G1 X66.793 Y43.485 E.02446
; LINE_WIDTH: 0.471665
G1 F14694.048
G1 X66.81 Y43.123 E.01267
; LINE_WIDTH: 0.423055
G1 F15000
G1 X66.827 Y42.761 E.01123
G1 X66.827 Y41.086 E.05188
G1 X67.188 Y40.726 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114335
G1 F15000
G1 X67.016 Y40.611 E.0012
G1 X66.764 Y40.358 F30000
; LINE_WIDTH: 0.114395
G1 F15000
G1 X66.65 Y40.191 E.00118
G1 X65.695 Y44.913 F30000
; LINE_WIDTH: 0.59173
G1 F11479.399
G1 X65.711 Y45.312 E.01788
G1 X65.699 Y45.326 E.00082
G3 X65.554 Y45.47 I-.349 J-.208 E.00923
G1 X64.828 Y45.747 E.03476
G1 X64.739 Y45.747 F30000
; LINE_WIDTH: 0.428256
G1 F15000
G1 X66.09 Y45.297 E.04472
G1 X68.435 Y45.144 F30000
; LINE_WIDTH: 0.284831
G1 F15000
G1 X69.457 Y45.747 E.02339
G1 X69.423 Y45.747 F30000
; LINE_WIDTH: 0.333058
G1 F15000
G1 X68.448 Y45.144 E.02711
G1 X68.492 Y45.154 F30000
; LINE_WIDTH: 0.482428
G1 F14334.237
G1 X68.992 Y45.479 E.02133
; LINE_WIDTH: 0.520819
G1 F13182.723
G2 X69.114 Y45.51 I.088 J-.089 E.00514
; LINE_WIDTH: 0.496061
G1 F13902.964
G1 X69.466 Y45.531 E.01305
; LINE_WIDTH: 0.446843
G1 F15000
G1 X70.156 Y45.552 E.0227
G1 X71.168 Y45.532 E.03332
; LINE_WIDTH: 0.494006
G1 F13966.293
G1 X71.509 Y45.512 E.01256
; LINE_WIDTH: 0.528115
G1 F12984.474
G1 X71.681 Y45.498 E.00683
; LINE_WIDTH: 0.554969
G1 F12303.526
G1 X71.844 Y45.485 E.00682
; LINE_WIDTH: 0.547177
G1 F12493.649
G1 X72.071 Y45.177 E.01573
G1 X75.487 Y45.462 F30000
; LINE_WIDTH: 0.108055
G1 F15000
G1 X75.59 Y45.548 E.00071
; LINE_WIDTH: 0.138598
G1 X75.669 Y45.613 E.0008
; LINE_WIDTH: 0.170463
G1 X75.848 Y45.747 E.00232
G1 X75.99 Y45.725 F30000
; LINE_WIDTH: 0.128876
G1 F15000
G3 X75.63 Y45.651 I1.462 J-8.031 E.00258
G1 X77.66 Y45.731 F30000
; LINE_WIDTH: 0.183514
G1 F15000
G2 X78.551 Y45.497 I-4.942 J-20.672 E.01055
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.293167
G1 F15000
G3 X78.139 Y45.583 I-1.038 J-1.802 E.00317
; LINE_WIDTH: 0.26096
G1 X78.064 Y45.616 E.00146
; LINE_WIDTH: 0.235856
G1 X77.704 Y45.747 E.00602
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.335422
G1 F15000
G2 X78.731 Y45.083 I-.79 J-1.293 E.01498
G1 X78.744 Y45.064 E.00054
; LINE_WIDTH: 0.298996
G2 X78.851 Y44.874 I-2.588 J-1.588 E.00454
G1 X78.855 Y44.865 E.00021
; LINE_WIDTH: 0.247775
G2 X78.914 Y44.718 I-1.959 J-.861 E.00265
; LINE_WIDTH: 0.197135
G1 X79.009 Y44.389 E.0043
G1 X78.994 Y44.386 F30000
; LINE_WIDTH: 0.112314
G1 F15000
G3 X78.825 Y45.199 I-18.053 J-3.336 E.0047
G1 X78.994 Y42.719 F30000
; LINE_WIDTH: 0.112293
G1 F15000
G2 X78.93 Y42.392 I-8.048 J1.402 E.00189
G1 X78.907 Y42.446 F30000
; LINE_WIDTH: 0.138752
G1 F15000
G1 X78.834 Y42.353 E.00092
; LINE_WIDTH: 0.112276
G1 X78.761 Y42.261 E.00067
G1 X78.907 Y42.446 F30000
; LINE_WIDTH: 0.165041
G1 F15000
G1 X79.016 Y42.599 E.00187
; WIPE_START
G1 X78.907 Y42.446 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X82.936 Y43.707 Z.8 F30000
G1 Z.4
G1 E.8 F1800
; LINE_WIDTH: 0.429874
G1 F15000
G3 X82.821 Y43.556 I.678 J-.634 E.00601
G1 X82.822 Y40.747 E.08855
G1 X82.822 Y33.358 F30000
; LINE_WIDTH: 0.430333
G1 F15000
G1 X82.82 Y30.554 E.08853
G1 X82.982 Y30.449 E.00609
; WIPE_START
G1 X82.82 Y30.554 E-.07328
G1 X82.821 Y32.361 E-.68672
; WIPE_END
G1 E-.04 F1800
G1 X79.009 Y29.717 Z.8 F30000
G1 Z.4
G1 E.8 F1800
; LINE_WIDTH: 0.197141
G1 F15000
G1 X78.914 Y29.388 E.0043
; LINE_WIDTH: 0.247731
G2 X78.855 Y29.241 I-2.015 J.712 E.00265
; LINE_WIDTH: 0.299055
G1 X78.851 Y29.231 E.00021
G2 X78.744 Y29.042 I-2.745 J1.425 E.00455
; LINE_WIDTH: 0.335441
G1 X78.733 Y29.026 E.00044
G2 X78.277 Y28.595 I-1.245 J.861 E.01508
; LINE_WIDTH: 0.293041
G2 X78.139 Y28.523 I-1.001 J1.729 E.00317
; LINE_WIDTH: 0.260968
G1 X78.064 Y28.49 E.00146
; LINE_WIDTH: 0.236587
G1 X77.704 Y28.359 E.00604
G1 X77.66 Y28.375 F30000
; LINE_WIDTH: 0.183335
G1 F15000
G3 X78.551 Y28.609 I-5.185 J21.55 E.01055
G1 X78.825 Y28.908 F30000
; LINE_WIDTH: 0.112383
G1 F15000
G3 X78.994 Y29.719 I-18.379 J4.24 E.00469
G1 X78.994 Y31.386 F30000
; LINE_WIDTH: 0.112232
G1 F15000
G3 X78.93 Y31.714 I-8.065 J-1.405 E.00188
G1 X78.907 Y31.66 F30000
; LINE_WIDTH: 0.165069
G1 F15000
G1 X79.016 Y31.507 E.00187
G1 X78.907 Y31.66 F30000
; LINE_WIDTH: 0.138793
G1 F15000
G1 X78.834 Y31.752 E.00092
; LINE_WIDTH: 0.112312
G1 X78.76 Y31.845 E.00067
; WIPE_START
G1 X78.834 Y31.752 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X75.99 Y28.38 Z.8 F30000
G1 Z.4
G1 E.8 F1800
; LINE_WIDTH: 0.128825
G1 F15000
G2 X75.63 Y28.454 I1.602 J8.764 E.00257
G1 X75.669 Y28.493 F30000
; LINE_WIDTH: 0.170491
G1 F15000
G1 X75.848 Y28.358 E.00233
G1 X75.669 Y28.493 F30000
; LINE_WIDTH: 0.138873
G1 F15000
G1 X75.577 Y28.568 E.00093
; LINE_WIDTH: 0.112338
G1 X75.486 Y28.643 E.00067
G1 X74.162 Y29.56 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.35839
G1 F15000
G1 X74.397 Y29.074 E.01387
G1 X74.526 Y28.893 E.00571
G1 X73.797 Y28.893 E.01875
G1 X74.105 Y29.159 E.01045
G1 X74.153 Y29.501 E.00888
G1 X74.252 Y32.847 F30000
; LINE_WIDTH: 0.538773
G1 F12705.397
G1 X74.491 Y33.064 E.01305
G1 X74.53 Y33.122 E.0028
G1 X75.442 Y33.122 E.03685
G1 X74.923 Y32.785 E.02498
G3 X74.252 Y31.956 I1.868 J-2.2 E.04334
G1 X74.252 Y32.787 E.03358
G1 X77.788 Y33.212 F30000
; LINE_WIDTH: 0.3681
G1 F15000
G3 X78.387 Y33.39 I.094 J.777 E.01702
G1 X78.506 Y33.579 E.00591
G3 X78.481 Y32.85 I8.246 J-.652 E.01933
G1 X78.257 Y33.002 E.00716
G1 X77.843 Y33.187 E.01201
G1 X78.744 Y34.296 F30000
; LINE_WIDTH: 0.418956
G1 F15000
G3 X78.744 Y39.81 I-8.336 J2.757 E.17188
G1 X78.506 Y40.527 E.02314
G1 X79.016 Y40.182 E.01887
G1 X82.037 Y40.182 E.09257
G1 X82.101 Y40.066 E.00406
G1 X82.45 Y39.978 E.01104
G1 X82.45 Y38.92 E.03243
G1 X82.232 Y38.732 E.00881
G1 X81.818 Y38.227 E.02004
G1 X81.608 Y37.764 E.01557
G1 X81.505 Y37.162 E.01869
G1 X81.563 Y36.513 E.01998
G3 X81.971 Y35.649 I3.703 J1.222 E.02935
G1 X82.419 Y35.202 E.01939
G1 X82.45 Y35.146 E.00197
G1 X82.45 Y34.128 E.03119
G1 X82.101 Y34.04 E.01103
G1 X82.037 Y33.924 E.00406
G1 X79.016 Y33.924 E.09257
G1 X78.521 Y33.617 E.01785
G1 X78.725 Y34.239 E.02005
G1 X79.142 Y34.301 F30000
; LINE_WIDTH: 0.41999
G1 F15000
G1 X79.413 Y35.361 E.03361
G3 X79.142 Y39.805 I-9.261 J1.664 E.13811
G1 X81.868 Y39.805 E.08377
G1 X81.9 Y39.747 E.00202
G1 X82.073 Y39.697 E.00556
G1 X82.073 Y39.1 E.01833
G1 X81.624 Y38.613 E.02037
G1 X81.293 Y37.992 E.02161
G1 X81.218 Y37.747 E.00788
G1 X81.133 Y37.223 E.01632
G3 X81.213 Y36.338 I3.504 J-.127 E.02736
G3 X81.697 Y35.39 I4.164 J1.526 E.03279
G1 X82.073 Y35.001 E.01662
G1 X82.073 Y34.409 E.0182
G1 X81.9 Y34.359 E.00556
G1 X81.868 Y34.301 E.00203
G1 X79.202 Y34.301 E.08192
G1 X79.918 Y36.392 F30000
; LINE_WIDTH: 0.41999
G1 F15000
G1 X79.944 Y36.94 E.01686
G1 X79.904 Y37.937 E.03065
G3 X79.647 Y39.428 I-9.827 J-.928 E.04654
G1 X81.696 Y39.428 E.06296
G1 X81.696 Y39.265 E.005
G1 X81.341 Y38.862 E.0165
G3 X80.888 Y37.987 I2.879 J-2.045 E.03037
G1 X80.761 Y37.283 E.02199
G3 X80.849 Y36.241 I3.768 J-.205 E.03225
G3 X81.423 Y35.131 I4.243 J1.49 E.0385
G1 X81.696 Y34.841 E.01224
G1 X81.696 Y34.678 E.00501
G1 X79.647 Y34.678 E.06296
G3 X79.912 Y36.332 I-9.99 J2.451 E.05152
G1 X80.354 Y36.783 F30000
; LINE_WIDTH: 0.531304
G1 F12899.704
G1 X80.428 Y36.128 E.02623
G1 X80.71 Y35.467 E.0286
G1 X80.913 Y35.114 E.01621
G1 X80.191 Y35.114 E.02875
G3 X80.354 Y36.723 I-8.434 J1.668 E.06446
G1 X80.354 Y36.783 F30000
; LINE_WIDTH: 0.49217
G1 F14023.373
G1 X80.346 Y37.242 E.01682
G1 X80.347 Y37.35 F30000
; LINE_WIDTH: 0.527345
G1 F13005.122
G1 X80.34 Y37.881 E.02097
G3 X80.188 Y38.994 I-9.361 J-.715 E.04437
G1 X80.915 Y38.994 E.02871
G3 X80.474 Y38.116 I2.889 J-2 E.03893
G1 X80.357 Y37.409 E.02826
G1 X78.321 Y40.962 F30000
; LINE_WIDTH: 0.655117
G1 F10290.811
G1 X78.348 Y40.898 E.00343
; LINE_WIDTH: 0.60875
G1 F11134.087
G1 X78.375 Y40.835 E.00317
; LINE_WIDTH: 0.562384
G1 F12127.902
G1 X78.402 Y40.772 E.00291
; LINE_WIDTH: 0.516017
G1 F13316.517
G1 X78.429 Y40.709 E.00265
; LINE_WIDTH: 0.46965
G1 F14763.435
G1 X78.456 Y40.645 E.00239
; LINE_WIDTH: 0.423284
G1 F15000
G1 X78.483 Y40.582 E.00213
G1 X74.121 Y40.709 F30000
; LINE_WIDTH: 0.41999
G1 F15000
G1 X74.095 Y40.825 E.00367
G1 X73.816 Y41.025 E.01055
G1 X73.816 Y42.64 E.0496
; LINE_WIDTH: 0.439135
G1 X73.835 Y42.947 E.00995
; LINE_WIDTH: 0.487601
G1 F14167.473
G3 X73.851 Y43.757 I-5.97 J.526 E.02936
; LINE_WIDTH: 0.473345
G1 F14636.696
G1 X73.834 Y44.114 E.01256
; LINE_WIDTH: 0.421042
G1 F15000
G3 X73.79 Y44.801 I-12.125 J-.423 E.02119
G1 X73.683 Y44.886 E.00422
G1 X72.707 Y45.187 E.03147
G1 X72.764 Y45.314 E.00428
G1 X72.617 Y45.559 E.0088
G1 X75.018 Y45.559 E.074
G1 X74.994 Y45.438 E.00381
G1 X75.081 Y45.328 E.0043
G1 X74.915 Y45.162 E.00722
G3 X74.476 Y44.398 I1.885 J-1.593 E.0273
; LINE_WIDTH: 0.437585
G1 X74.391 Y44.102 E.00991
; LINE_WIDTH: 0.485599
G1 F14231.559
G1 X74.305 Y43.806 E.01111
G1 X74.302 Y43.304 E.0181
; LINE_WIDTH: 0.477425
G1 F14499.259
G1 X74.388 Y43.008 E.01091
; LINE_WIDTH: 0.422779
G1 F15000
G3 X75.254 Y41.612 I2.525 J.6 E.05176
G1 X75.624 Y41.366 E.01375
; LINE_WIDTH: 0.439485
G1 X75.904 Y41.234 E.00998
; LINE_WIDTH: 0.489878
G1 F14095.289
G1 X76.183 Y41.102 E.01125
G3 X77.12 Y41.037 I.659 J2.699 E.03439
; LINE_WIDTH: 0.478558
G1 F14461.564
G1 X77.479 Y41.159 E.01343
; LINE_WIDTH: 0.420344
G1 F15000
G1 X77.837 Y41.28 E.01164
G1 X78.301 Y41.544 E.01643
G1 X78.63 Y41.865 E.01411
G1 X78.736 Y41.784 E.0041
G1 X78.827 Y41.799 E.00285
G1 X78.827 Y40.747 E.03233
G1 X78.843 Y40.672 E.00235
G1 X79.016 Y40.559 E.00637
G1 X82.215 Y40.559 E.09837
G1 X82.302 Y40.384 E.006
G1 X82.827 Y40.355 E.01617
G1 X82.827 Y38.712 E.05053
G1 X82.515 Y38.483 E.01193
G1 X82.16 Y38.068 E.01679
G1 X81.962 Y37.626 E.01489
G1 X81.877 Y37.097 E.01649
G1 X81.937 Y36.559 E.01664
G1 X82.212 Y35.956 E.02037
G1 X82.58 Y35.553 E.01678
G1 X82.827 Y35.392 E.00908
G1 X82.827 Y33.75 E.0505
G1 X82.303 Y33.721 E.01617
G1 X82.199 Y33.547 E.00624
G1 X79.016 Y33.547 E.0979
G1 X78.843 Y33.433 E.00637
G3 X78.827 Y32.309 I30.254 J-.979 E.03458
G3 X78.64 Y32.249 I-.054 J-.155 E.00651
G1 X78.473 Y32.423 E.0074
G1 X78.114 Y32.685 E.01366
G1 X77.553 Y32.937 E.01892
; LINE_WIDTH: 0.438425
G1 X77.317 Y33.004 E.0079
; LINE_WIDTH: 0.490499
G1 F14075.744
G1 X77.081 Y33.071 E.00895
G3 X76.19 Y33.008 I-.257 J-2.71 E.03273
; LINE_WIDTH: 0.480875
G1 F14385.04
G1 X75.988 Y32.915 E.00796
; LINE_WIDTH: 0.422041
G1 F15000
G1 X75.785 Y32.821 E.00689
G1 X75.262 Y32.499 E.019
G3 X74.476 Y31.398 I1.778 J-2.101 E.04221
; LINE_WIDTH: 0.437585
G1 X74.391 Y31.102 E.00991
; LINE_WIDTH: 0.485598
G1 F14231.566
G1 X74.305 Y30.806 E.01111
G1 X74.302 Y30.304 E.0181
; LINE_WIDTH: 0.477425
G1 F14499.259
G1 X74.388 Y30.008 E.01091
; LINE_WIDTH: 0.421033
G1 F15000
G3 X74.679 Y29.275 I2.458 J.551 E.0244
G1 X75.011 Y28.846 E.01671
G1 X75.085 Y28.773 E.0032
G1 X74.996 Y28.659 E.00447
G1 X75.013 Y28.547 E.00349
G1 X72.617 Y28.547 E.07384
G1 X72.763 Y28.786 E.00864
G1 X72.721 Y28.908 E.00398
G1 X73.686 Y29.221 E.03128
G1 X73.795 Y29.315 E.00443
; LINE_WIDTH: 0.439135
G1 X73.825 Y29.785 E.0152
; LINE_WIDTH: 0.485899
G1 F14221.892
G3 X73.851 Y30.757 I-7.158 J.682 E.03512
; LINE_WIDTH: 0.473345
G1 F14636.696
G1 X73.834 Y31.114 E.01256
; LINE_WIDTH: 0.421559
G1 F15000
G1 X73.816 Y31.472 E.01105
G1 X73.816 Y33.081 E.04963
G1 X74.128 Y33.307 E.01189
G1 X74.296 Y33.559 E.00935
G1 X75.702 Y33.559 E.04339
; LINE_WIDTH: 0.437257
G1 X75.865 Y33.541 E.00526
; LINE_WIDTH: 0.47179
G1 F14689.765
G1 X76.028 Y33.524 E.00572
; LINE_WIDTH: 0.508299
G1 F13537.357
G1 X76.191 Y33.507 E.00621
G1 X77.086 Y33.522 E.03397
; LINE_WIDTH: 0.475295
G1 F14570.685
G1 X77.386 Y33.54 E.01059
; LINE_WIDTH: 0.420694
G1 F15000
G3 X78.07 Y33.584 I-5.266 J88.176 E.0211
G1 X78.168 Y33.729 E.0054
G1 X78.528 Y34.861 E.03655
G3 X78.814 Y36.875 I-9.254 J2.341 E.06276
G1 X78.777 Y37.819 E.02906
G3 X78.532 Y39.229 I-8.527 J-.752 E.04412
G1 X78.156 Y40.416 E.03832
G1 X78.039 Y40.536 E.00517
; LINE_WIDTH: 0.439513
G1 X77.602 Y40.561 E.01415
; LINE_WIDTH: 0.490211
G1 F14084.808
G3 X76.084 Y40.586 I-1.166 J-24.829 E.05535
; LINE_WIDTH: 0.478475
G1 F14464.305
G1 X75.776 Y40.567 E.01096
; LINE_WIDTH: 0.423612
G1 F15000
G1 X75.468 Y40.547 E.00958
G1 X74.297 Y40.547 E.03632
G1 X74.175 Y40.682 E.00565
G1 X74.508 Y40.986 F30000
; LINE_WIDTH: 0.541563
G1 F12634.289
G1 X74.343 Y41.195 E.01082
G1 X74.253 Y41.259 E.00449
G1 X74.253 Y42.147 E.03611
G1 X74.56 Y41.69 E.0224
G3 X75.409 Y40.986 I2.183 J1.771 E.04511
G1 X74.568 Y40.986 E.03418
G1 X74.162 Y44.545 F30000
; LINE_WIDTH: 0.35844
G1 F15000
G1 X74.107 Y44.942 E.01032
G1 X73.79 Y45.212 E.0107
G1 X74.526 Y45.212 E.01892
G3 X74.187 Y44.599 I1.719 J-1.351 E.0181
G1 X73.456 Y40.725 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114296
G1 F15000
G1 X73.627 Y40.611 E.0012
G1 X73.812 Y40.358 F30000
; LINE_WIDTH: 0.117681
G1 F15000
G1 X73.91 Y40.315 E.00066
G1 X73.995 Y40.185 E.00095
; WIPE_START
G1 X73.91 Y40.315 E-.44927
G1 X73.812 Y40.358 E-.31073
; WIPE_END
G1 E-.04 F1800
G1 X73.995 Y33.921 Z.8 F30000
G1 Z.4
G1 E.8 F1800
; LINE_WIDTH: 0.117455
G1 F15000
G1 X73.88 Y33.747 E.00127
G1 X73.627 Y33.495 F30000
; LINE_WIDTH: 0.114223
G1 F15000
G1 X73.456 Y33.381 E.0012
; WIPE_START
G1 X73.627 Y33.495 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X72.071 Y28.929 Z.8 F30000
G1 Z.4
G1 E.8 F1800
; LINE_WIDTH: 0.547477
G1 F12486.208
G1 X71.844 Y28.621 E.01573
; LINE_WIDTH: 0.555433
G1 F12292.389
G1 X71.687 Y28.608 E.00658
; LINE_WIDTH: 0.529537
G1 F12946.523
G1 X71.521 Y28.595 E.00661
; LINE_WIDTH: 0.494962
G1 F13936.763
G1 X71.168 Y28.574 E.01301
; LINE_WIDTH: 0.446832
G1 F15000
G1 X70.156 Y28.554 E.03333
G1 X69.467 Y28.574 E.02266
; LINE_WIDTH: 0.495092
G1 F13932.759
G1 X69.125 Y28.595 E.01263
; LINE_WIDTH: 0.520482
G1 F13192.016
G2 X68.992 Y28.627 I-.039 J.131 E.0056
; LINE_WIDTH: 0.482397
G1 F14335.242
G1 X68.491 Y28.952 E.02135
G1 X68.446 Y28.963 F30000
; LINE_WIDTH: 0.333236
G1 F15000
G1 X69.425 Y28.358 E.02723
G1 X69.457 Y28.358 F30000
; LINE_WIDTH: 0.284828
G1 F15000
G1 X68.435 Y28.962 E.02339
G1 X66.09 Y28.808 F30000
; LINE_WIDTH: 0.428102
G1 F15000
G1 X64.738 Y28.358 E.04471
G1 X64.829 Y28.358 F30000
; LINE_WIDTH: 0.591792
G1 F11478.093
G1 X65.554 Y28.636 E.03473
G3 X65.699 Y28.779 I-.203 J.351 E.00923
G1 X65.711 Y28.794 E.00083
G1 X65.694 Y29.193 E.01789
G1 X62.99 Y28.38 F30000
; LINE_WIDTH: 0.128824
G1 F15000
G2 X62.63 Y28.454 I1.6 J8.754 E.00257
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.170491
G1 F15000
G1 X62.848 Y28.358 E.00233
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.138873
G1 F15000
G1 X62.577 Y28.568 E.00093
; LINE_WIDTH: 0.112338
G1 X62.486 Y28.643 E.00067
G1 X61.671 Y29.305 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F15000
G1 X61.803 Y29.089 E.00779
G1 X62.09 Y28.78 E.01297
G1 X61.998 Y28.662 E.00459
G1 X62.014 Y28.547 E.00358
G1 X60.932 Y28.547 E.03327
G1 X60.888 Y28.878 E.01027
G1 X61.283 Y29.197 E.01559
G1 X61.395 Y29.34 E.00558
G1 X61.569 Y29.253 E.00598
G1 X61.617 Y29.278 E.00165
G1 X61.469 Y29.759 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.116591
G1 F15000
G1 X61.593 Y29.968 E.00146
G1 X61.627 Y31.471 F30000
; LINE_WIDTH: 0.147297
G1 F15000
G1 X61.747 Y31.647 E.00181
; LINE_WIDTH: 0.112597
G1 X61.805 Y31.729 E.00057
; LINE_WIDTH: 0.0979561
G1 X61.83 Y31.76 E.00018
G1 X62.836 Y33.211 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.3612
G1 F15000
G2 X62.163 Y32.885 I-3.792 J6.975 E.01939
G1 X62.163 Y33.574 E.01786
G1 X62.402 Y33.282 E.00977
G1 X62.698 Y33.211 E.00789
G1 X62.776 Y33.211 E.00204
G1 X66.393 Y32.847 F30000
; LINE_WIDTH: 0.537671
G1 F12733.682
G1 X66.393 Y31.947 E.03628
G1 X66.014 Y32.49 E.02669
G1 X65.62 Y32.867 E.02201
G1 X65.226 Y33.122 E.01888
G1 X66.116 Y33.122 E.03588
G1 X66.343 Y32.88 E.01335
G1 X66.827 Y33.08 F30000
; LINE_WIDTH: 0.41999
G1 F15000
G1 X66.827 Y31.833 E.03831
; LINE_WIDTH: 0.4392
G1 X66.808 Y31.528 E.00988
; LINE_WIDTH: 0.491572
G1 F14042.078
G3 X66.785 Y30.126 I28.961 J-1.182 E.05127
; LINE_WIDTH: 0.53666
G1 F12759.769
G3 X66.763 Y29.485 I7.686 J-.58 E.02579
G1 X66.441 Y29.334 E.01432
G1 X66.413 Y29.527 E.00785
G1 X66.348 Y29.611 E.00428
G1 X66.209 Y29.658 E.0059
G1 X66.331 Y30.186 E.02182
; LINE_WIDTH: 0.495414
G1 F13922.847
G3 X66.286 Y31.133 I-2.773 J.342 E.0351
; LINE_WIDTH: 0.47762
G1 F14492.754
G1 X66.163 Y31.413 E.01084
; LINE_WIDTH: 0.423094
G1 F15000
G1 X66.039 Y31.693 E.00948
G1 X65.66 Y32.238 E.02058
G3 X64.924 Y32.791 I-1.825 J-1.664 E.02866
; LINE_WIDTH: 0.438708
G1 X64.523 Y32.929 E.0137
; LINE_WIDTH: 0.489026
G1 F14122.21
G1 X64.121 Y33.067 E.01545
G3 X63.19 Y33.008 I-.295 J-2.713 E.03407
; LINE_WIDTH: 0.480875
G1 F14385.04
G1 X62.88 Y32.855 E.01235
; LINE_WIDTH: 0.421042
G1 F15000
G1 X62.569 Y32.702 E.01066
G1 X62.089 Y32.348 E.01838
G1 X61.936 Y32.174 E.00713
G1 X61.816 Y32.225 E.00403
G1 X61.816 Y35.38 E.09723
G1 X61.977 Y35.498 E.00616
G3 X62.49 Y33.688 I10.959 J2.125 E.05803
G1 X62.575 Y33.584 E.00415
; LINE_WIDTH: 0.440285
G1 X62.84 Y33.551 E.00864
; LINE_WIDTH: 0.490578
G1 F14073.268
G1 X63.105 Y33.518 E.00974
G1 X63.669 Y33.524 E.02057
; LINE_WIDTH: 0.471875
G1 F14686.855
G1 X64.121 Y33.541 E.01584
; LINE_WIDTH: 0.422734
G1 F15000
G1 X64.574 Y33.559 E.01402
G1 X66.349 Y33.559 E.05493
G1 X66.576 Y33.247 E.01194
G1 X66.777 Y33.113 E.00749
G1 X67.016 Y33.494 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.11423
G1 F15000
G1 X67.188 Y33.38 E.0012
G1 X66.763 Y33.747 F30000
; LINE_WIDTH: 0.114442
G1 F15000
G1 X66.65 Y33.915 E.00118
; WIPE_START
G1 X66.763 Y33.747 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.296 Y36.816 Z.8 F30000
G1 Z.4
G1 E.8 F1800
; LINE_WIDTH: 0.278931
G1 F15000
G1 X62.299 Y37.116 E.00578
G1 X62.147 Y37.534 E.00855
G1 X62.113 Y37.54 F30000
; LINE_WIDTH: 0.115569
G1 F15000
G1 X62.19 Y37.387 E.00101
; LINE_WIDTH: 0.160733
G1 X62.227 Y37.305 E.00086
; LINE_WIDTH: 0.179763
G1 X62.379 Y36.94 E.0044
G1 X62.388 Y37.195 F30000
; LINE_WIDTH: 0.12993
G1 F15000
G2 X62.13 Y36.61 I-10.01 J4.065 E.00453
G1 X62.14 Y36.605 F30000
; LINE_WIDTH: 0.164114
G1 F15000
G1 X62.375 Y37.213 E.00643
G1 X62.368 Y37.223 F30000
; LINE_WIDTH: 0.219218
G1 F15000
G1 X62.15 Y36.601 E.00947
; WIPE_START
G1 X62.368 Y37.223 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y31.747 Z.8 F30000
G1 Z.4
G1 E.8 F1800
; LINE_WIDTH: 0.43172
G1 F15000
G1 X57.822 Y28.747 E.09505
; LINE_WIDTH: 0.470635
G1 F14729.449
G1 X57.855 Y28.586 E.00573
G1 X57.935 Y28.57 E.00287
; LINE_WIDTH: 0.448395
G1 F15000
G1 X58.016 Y28.553 E.00272
; LINE_WIDTH: 0.432212
G3 X59.853 Y28.553 I.913 J71.997 E.05828
G1 X60.042 Y28.558 E.00599
; LINE_WIDTH: 0.473583
G1 F14628.634
G3 X60.528 Y28.612 I-.293 J4.914 E.01717
; WIPE_START
G1 X60.042 Y28.558 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X58.829 Y36.094 Z.8 F30000
G1 X57.822 Y42.358 Z.8
G1 Z.4
G1 E.8 F1800
; LINE_WIDTH: 0.43172
G1 F15000
G1 X57.822 Y45.358 E.09505
G1 X62.487 Y45.462 F30000
; LINE_WIDTH: 0.108056
G1 F15000
G1 X62.59 Y45.548 E.00071
; LINE_WIDTH: 0.138598
G1 X62.669 Y45.613 E.0008
; LINE_WIDTH: 0.170463
G1 X62.848 Y45.747 E.00232
G1 X62.99 Y45.725 F30000
; LINE_WIDTH: 0.128875
G1 F15000
G3 X62.63 Y45.651 I1.46 J-8.023 E.00258
; CHANGE_LAYER
; Z_HEIGHT: 0.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X62.99 Y45.725 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 3/40
; update layer progress
M73 L3
M991 S0 P2 ;notify layer change
G17
G3 Z.8 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X63.099 Y39.763
G1 Z.6
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.317 J-2.71 E.17009
G1 X65.757 Y34.343 E.08168
G2 X65.256 Y35.529 I7.024 J3.667 E.03962
G2 X65.757 Y39.763 I5.307 J1.518 E.13449
G1 X63.159 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X62.87 Y39.034 E-.29783
G1 X62.736 Y38.432 E-.23431
G1 X62.652 Y37.839 E-.22786
; WIPE_END
G1 E-.04 F1800
G1 X69.501 Y41.208 Z1 F30000
G1 X70.405 Y41.653 Z1
G1 Z.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X70.384 Y41.648 E.00071
G3 X70.148 Y32.454 I-.056 J-4.598 E.4751
G1 X70.385 Y32.451 E.00786
G3 X70.885 Y41.614 I-.056 J4.598 E.45888
G1 X70.465 Y41.648 E.01399
G1 X70.423 Y41.26 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.379 Y41.256 E.00135
G3 X70.163 Y32.846 I-.051 J-4.207 E.40258
G1 X70.379 Y32.843 E.00664
G3 X70.837 Y41.226 I-.051 J4.207 E.38887
G1 X70.483 Y41.255 E.01093
; WIPE_START
M204 S10000
M73 P50 R7
G1 X70.379 Y41.256 E-.03933
G1 X70.149 Y41.259 E-.0874
G1 X69.691 Y41.216 E-.17476
G1 X69.241 Y41.122 E-.17472
G1 X68.804 Y40.98 E-.17472
G1 X68.542 Y40.862 E-.10907
; WIPE_END
G1 E-.04 F1800
G1 X67.689 Y33.277 Z1 F30000
G1 X67.267 Y29.532 Z1
G1 Z.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X68.24 Y29.224 E.03384
G3 X70.16 Y28.952 I2.225 J8.804 E.06443
G3 X73.424 Y29.547 I.103 J8.693 E.11074
G1 X73.424 Y33.113 E.11828
G1 X72.35 Y32.595 E.03955
G2 X68.496 Y32.508 I-2.03 J4.52 E.13134
G2 X67.22 Y33.113 I6.103 J14.535 E.04686
G1 X67.22 Y29.557 E.11795
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.814 J7.837 E.08027
G3 X73.032 Y29.83 I.131 J7.916 E.08977
G1 X73.032 Y32.488 E.08168
G2 X71.845 Y31.987 I-3.667 J7.027 E.03963
G2 X67.612 Y32.488 I-1.518 J5.307 E.13448
G1 X67.612 Y29.89 E.07983
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.29783
G1 X68.942 Y29.467 E-.23424
G1 X69.536 Y29.384 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X72.602 Y36.373 Z1 F30000
G1 X74.262 Y40.155 Z1
G1 Z.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X74.78 Y39.081 E.03956
G2 X74.866 Y35.227 I-4.52 J-2.029 E.13133
G2 X74.262 Y33.951 I-14.536 J6.103 E.04687
G1 X77.828 Y33.951 E.11828
G3 X78.345 Y35.923 I-8.93 J3.395 E.06775
G3 X77.828 Y40.155 I-8.629 J1.094 E.14289
G1 X74.322 Y40.155 E.11629
G1 X74.886 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X75.388 Y38.576 I-7.027 J-3.667 E.03963
G2 X74.886 Y34.343 I-5.307 J-1.518 E.13448
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.317 J2.71 E.17009
G1 X74.946 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X75.23 Y39.025 E-.30048
G1 X75.388 Y38.576 E-.18071
G1 X75.546 Y37.881 E-.27083
G1 X75.549 Y37.86 E-.00797
; WIPE_END
G1 E-.04 F1800
G1 X78.701 Y30.909 Z1 F30000
G1 X78.918 Y30.43 Z1
G1 Z.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X78.913 Y30.46 E.00103
G3 X76.682 Y28.455 I-2.097 J.089 E.32651
G1 X76.858 Y28.451 E.00585
G3 X78.865 Y30.093 I-.042 J2.098 E.09272
G1 X78.909 Y30.37 E.00931
G1 X78.529 Y30.504 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.509 Y30.778 E.00845
G3 X76.708 Y28.846 I-1.691 J-.228 E.23675
G1 X76.851 Y28.843 E.00438
G3 X78.521 Y30.445 I-.034 J1.706 E.07812
; WIPE_START
M204 S10000
G1 X78.509 Y30.778 E-.12679
G1 X78.45 Y31.074 E-.11466
G1 X78.398 Y31.216 E-.0575
G1 X78.257 Y31.483 E-.11484
G1 X78.07 Y31.721 E-.11488
G1 X77.845 Y31.923 E-.11491
G1 X77.588 Y32.082 E-.11485
G1 X77.584 Y32.083 E-.00157
; WIPE_END
G1 E-.04 F1800
G1 X69.955 Y31.853 Z1 F30000
G1 X65.567 Y31.721 Z1
G1 Z.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X65.349 Y31.982 E.01129
G3 X63.682 Y28.455 I-1.533 J-1.433 E.27122
G1 X63.858 Y28.451 E.00585
G3 X65.592 Y31.667 I-.042 J2.098 E.14707
G1 X65.265 Y31.467 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.249 Y31.478 E.00062
G3 X63.708 Y28.846 I-1.432 J-.929 E.21362
G1 X63.851 Y28.843 E.00438
G3 X65.39 Y31.213 I-.034 J1.706 E.10227
G1 X65.292 Y31.413 E.00684
; WIPE_START
M204 S10000
G1 X65.249 Y31.478 E-.02978
G1 X65.07 Y31.721 E-.11463
G1 X64.845 Y31.923 E-.11491
G1 X64.588 Y32.082 E-.11485
G1 X64.307 Y32.193 E-.11492
G1 X64.01 Y32.253 E-.11483
G1 X63.859 Y32.263 E-.05747
G1 X63.601 Y32.245 E-.09861
; WIPE_END
G1 E-.04 F1800
G1 X65.082 Y39.733 Z1 F30000
G1 X65.899 Y43.861 Z1
G1 Z.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X65.815 Y44.191 E.01129
G3 X63.682 Y41.455 I-1.998 J-.642 E.30193
G1 X63.858 Y41.451 E.00585
G3 X65.9 Y43.801 I-.042 J2.098 E.11635
G1 X65.523 Y43.641 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.508 Y43.778 E.00424
G3 X63.708 Y41.846 I-1.691 J-.228 E.23675
G1 X63.851 Y41.843 E.00438
G3 X65.522 Y43.478 I-.034 J1.706 E.07913
G1 X65.523 Y43.581 E.00318
; WIPE_START
M204 S10000
G1 X65.508 Y43.778 E-.07509
G1 X65.45 Y44.074 E-.11461
G1 X65.398 Y44.216 E-.0575
G1 X65.257 Y44.483 E-.11484
G1 X65.07 Y44.721 E-.11488
G1 X64.845 Y44.923 E-.11491
G1 X64.588 Y45.082 E-.11486
G1 X64.457 Y45.133 E-.05331
; WIPE_END
G1 E-.04 F1800
G1 X67.22 Y40.993 Z1 F30000
G1 Z.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X68.294 Y41.511 E.03955
G2 X72.148 Y41.597 I2.029 J-4.52 E.13136
G2 X73.424 Y40.993 I-6.092 J-14.511 E.04684
G1 X73.424 Y44.559 E.11828
G3 X71.452 Y45.076 I-3.395 J-8.93 E.06775
G3 X67.22 Y44.559 I-1.094 J-8.624 E.14289
G1 X67.22 Y41.053 E.11629
G1 X67.612 Y41.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X68.131 Y41.868 E.01772
G2 X72.512 Y41.868 I2.19 J-4.83 E.13877
G1 X73.032 Y41.617 E.01772
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.317 E.17009
G1 X67.612 Y41.677 E.07983
; WIPE_START
M204 S10000
G1 X68.131 Y41.868 E-.21029
G1 X68.798 Y42.119 E-.27086
G1 X69.259 Y42.235 E-.18049
G1 X69.515 Y42.276 E-.09836
; WIPE_END
G1 E-.04 F1800
G1 X74.733 Y43.769 Z1 F30000
G1 Z.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X74.727 Y43.739 E.00101
G3 X76.682 Y41.455 I2.09 J-.19 E.11118
G1 X76.858 Y41.451 E.00585
G3 X74.793 Y44.104 I-.042 J2.098 E.30799
G1 X74.743 Y43.828 E.00933
G1 X75.118 Y43.674 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.117 Y43.402 E.00836
G3 X76.708 Y41.846 I1.7 J.148 E.07447
G1 X76.851 Y41.843 E.00438
G3 X75.12 Y43.733 I-.034 J1.706 E.24045
; WIPE_START
M204 S10000
G1 X75.117 Y43.402 E-.12607
G1 X75.171 Y43.104 E-.11494
G1 X75.217 Y42.96 E-.05751
G1 X75.352 Y42.679 E-.11817
G1 X75.522 Y42.441 E-.11153
G1 X75.738 Y42.229 E-.11486
G1 X75.988 Y42.059 E-.11486
G1 X75.993 Y42.057 E-.00205
; WIPE_END
G1 E-.04 F1800
G1 X68.474 Y43.368 Z1 F30000
G1 X58.22 Y45.155 Z1
G1 Z.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.019 J-1.606 E.08238
G1 X61.424 Y38.394 E.17165
G2 X61.937 Y38.008 I-.889 J-1.718 E.0214
G1 X62.231 Y37.618 E.01619
G2 X62.816 Y40.155 I9.984 J-.967 E.0866
G1 X66.381 Y40.155 E.11828
G3 X65.777 Y38.878 I13.944 J-7.386 E.04687
G3 X65.864 Y35.024 I4.613 J-1.824 E.13134
G1 X66.381 Y33.951 E.03953
G1 X62.816 Y33.951 E.11828
G2 X62.256 Y36.274 I9.196 J3.444 E.07947
G1 X62.086 Y36.31 E.00578
G2 X61.424 Y35.71 I-1.322 J.792 E.03007
G1 X61.424 Y30.537 E.1716
G2 X59.837 Y28.951 I-1.606 J.019 E.08238
G1 X58.22 Y28.951 E.05367
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12592
G1 X65.983 Y28.155 E.28393
G1 X66.087 Y28.35 E.00733
G2 X68.66 Y28.155 I1.232 J-.816 E.10408
G1 X77.81 Y28.155 E.30352
G3 X79.22 Y29.564 I.008 J1.401 E.07355
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.944 Y30.175 I.191 J1.791 E.01734
G3 X83.22 Y30.569 I-.133 J.386 E.01703
G1 X83.22 Y35.718 E.1708
G2 X83.22 Y38.389 I.601 J1.336 E.11157
G1 X83.22 Y43.537 E.17075
G3 X82.806 Y43.951 I-.402 J.012 E.02175
G1 X82.424 Y43.951 E.01267
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.11911
G3 X77.81 Y45.951 I-1.401 J.008 E.07356
G1 X68.66 Y45.951 E.30352
G2 X65.983 Y45.951 I-1.339 J.606 E.1117
G1 X57.424 Y45.951 E.28393
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.009 J-1.213 E.05802
G1 X61.032 Y38.555 E.15374
G1 X61.032 Y38.155 E.01229
G1 F10200
G1 X61.032 Y38.107 E.00147
G2 X61.701 Y36.439 I-.223 J-1.058 E.0652
G1 X61.5 Y36.219 E.00915
G1 F9300
G1 X61.411 Y36.154 E.00338
G1 F10200
G1 X61.212 Y36.061 E.00674
G2 X61.032 Y35.999 I-.703 J1.749 E.00588
G1 F11103.316
G1 X61.032 Y35.953 E.00142
G1 F12000
G1 X61.032 Y35.553 E.01229
G1 X61.032 Y30.547 E.1538
G2 X59.827 Y29.343 I-1.213 J.009 E.05802
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X65.821 Y27.763 E.27008
G1 X66.221 Y27.763 E.01229
G1 F10200
G1 X66.268 Y27.763 E.00143
G1 X66.272 Y27.787 E.00075
G2 X66.862 Y28.52 I1.114 J-.292 E.02977
G1 X66.988 Y28.575 E.00422
G1 F9300
G1 X67.036 Y28.588 E.00155
G1 F10200
G1 X67.255 Y28.624 E.0068
G2 X68.376 Y27.763 I.064 J-1.077 E.04738
G1 F11111.715
G1 X68.422 Y27.763 E.00143
G1 F12000
G1 X68.822 Y27.763 E.01229
G1 X77.817 Y27.763 E.27639
G3 X79.612 Y29.557 I.001 J1.793 E.08661
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.904 Y29.767 I.392 J8.323 E.02682
G3 X83.612 Y30.558 I-.095 J.797 E.03562
G1 X83.612 Y35.552 E.15345
G1 X83.612 Y35.952 E.01229
G1 F10200
G1 X83.612 Y35.999 E.00143
G2 X83.612 Y38.107 I.216 J1.054 E.09051
G1 F11117.516
G1 X83.612 Y38.154 E.00144
G1 F12000
G1 X83.612 Y38.554 E.01229
G1 X83.612 Y43.547 E.15343
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.09851
G3 X77.817 Y46.343 I-1.793 J.001 E.08661
G1 X68.822 Y46.343 E.27639
G1 X68.422 Y46.343 E.01229
G1 F10200
G1 X68.376 Y46.343 E.00143
G2 X67.255 Y45.48 I-1.055 J.211 E.04744
G1 X67.121 Y45.497 E.00415
G1 F9300
G1 X67.036 Y45.517 E.00266
G1 F10200
G1 X66.86 Y45.583 E.00578
G2 X66.268 Y46.343 I.466 J.973 E.03067
G1 F11146.743
G1 X66.22 Y46.343 E.00148
G1 F12000
G1 X65.82 Y46.343 E.01229
G1 X57.032 Y46.343 E.27004
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46247
G1 X60.073 Y44.737 E-.09404
G1 X60.313 Y44.659 E-.09591
G1 X60.427 Y44.601 E-.0484
G1 X60.553 Y44.509 E-.05919
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z1 F30000
G1 Z.6
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.43172
G1 F15000
G1 X57.822 Y42.358 E.09505
G1 X57.822 Y45.358 F30000
; LINE_WIDTH: 0.470633
G1 F14729.502
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 F15000
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432212
G2 X59.853 Y45.553 I.913 J-71.998 E.05828
G1 X60.042 Y45.547 E.00598
; LINE_WIDTH: 0.473559
G1 F14629.424
G2 X60.528 Y45.494 I-.292 J-4.901 E.01717
G1 X61.67 Y44.799 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F15000
G1 X61.533 Y44.845 E.00443
G1 X61.395 Y44.766 E.00489
G1 X61.01 Y45.155 E.01682
G1 X60.888 Y45.23 E.00439
G1 X60.932 Y45.559 E.01018
G1 X62.019 Y45.559 E.03341
G1 X61.995 Y45.433 E.00392
G3 X62.085 Y45.322 I.438 J.263 E.00442
G1 X61.781 Y44.988 E.0139
G1 X61.7 Y44.85 E.0049
G1 X61.469 Y44.347 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114516
G1 F15000
G2 X61.559 Y44.17 I-.43 J-.33 E.00116
G1 X61.564 Y44.102 E.0004
G1 X61.627 Y42.635 F30000
; LINE_WIDTH: 0.145842
G1 F15000
G1 X61.759 Y42.442 E.00196
; LINE_WIDTH: 0.110525
G1 X61.828 Y42.345 E.00065
G1 X62.829 Y40.893 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.35872
G1 F15000
G1 X62.475 Y40.857 E.00917
G1 X62.4 Y40.821 E.00214
G1 X62.162 Y40.528 E.00969
G1 X62.162 Y41.255 E.01871
G3 X62.774 Y40.918 I1.386 J1.79 E.01806
G1 X66.117 Y40.983 F30000
; LINE_WIDTH: 0.538447
G1 F12713.749
G1 X65.217 Y40.983 E.03636
G1 X65.71 Y41.317 E.02409
G1 X66.096 Y41.704 E.02206
G1 X66.39 Y42.143 E.02135
G1 X66.39 Y41.26 E.03568
G1 X66.151 Y41.032 E.01334
G1 X66.827 Y41.026 F30000
; LINE_WIDTH: 0.41999
G1 F15000
G1 X66.523 Y40.806 E.01153
G1 X66.349 Y40.547 E.00959
G1 X64.574 Y40.547 E.05453
; LINE_WIDTH: 0.438383
G1 X64.324 Y40.565 E.00807
; LINE_WIDTH: 0.490962
G1 F14061.201
G3 X63.45 Y40.588 I-.601 J-6.447 E.03195
; LINE_WIDTH: 0.48077
G1 F14388.49
G1 X63.198 Y40.567 E.00902
; LINE_WIDTH: 0.420699
G1 F15000
G2 X62.574 Y40.521 I-2.303 J27.079 E.01927
G1 X62.49 Y40.418 E.00411
G3 X61.959 Y38.506 I10.715 J-4.005 E.06115
G1 X61.816 Y38.611 E.00546
G1 X61.816 Y41.881 E.10066
G1 X61.942 Y41.944 E.00434
G1 X62.254 Y41.612 E.01406
G1 X62.621 Y41.366 E.01357
; LINE_WIDTH: 0.43939
G1 X63.014 Y41.21 E.01366
; LINE_WIDTH: 0.488823
G1 F14128.638
G1 X63.407 Y41.054 E.01536
G1 X64.069 Y41.034 E.02409
; LINE_WIDTH: 0.475213
G1 F14573.465
G1 X64.307 Y41.1 E.0087
; LINE_WIDTH: 0.422019
G1 F15000
G3 X65.466 Y41.678 I-.736 J2.927 E.04031
G3 X66.039 Y42.41 I-1.617 J1.855 E.0289
; LINE_WIDTH: 0.440583
G1 X66.186 Y42.804 E.01361
; LINE_WIDTH: 0.488091
G1 F14151.865
G1 X66.332 Y43.197 E.01523
G1 X66.347 Y43.69 E.01787
G1 X66.233 Y44.294 E.02231
G1 X66.132 Y44.575 E.01084
; LINE_WIDTH: 0.47799
G1 F14480.429
G1 X66.014 Y44.737 E.00709
; LINE_WIDTH: 0.43503
G1 F15000
G1 X65.897 Y44.898 E.00639
; LINE_WIDTH: 0.379623
G1 X65.779 Y45.06 E.00548
G1 X65.445 Y45.4 E.01307
G1 X65.528 Y45.509 E.00375
G1 X65.516 Y45.579 E.00195
G1 X65.767 Y45.566 E.00688
G1 X66.113 Y45.167 E.0145
; LINE_WIDTH: 0.40071
G1 X66.245 Y45.054 E.00506
; LINE_WIDTH: 0.44389
G1 X66.376 Y44.941 E.00567
; LINE_WIDTH: 0.493558
G1 F13980.175
G3 X66.576 Y44.802 I.3 J.217 E.00911
G1 X66.649 Y44.416 E.01443
; LINE_WIDTH: 0.50387
G1 F13667.442
G1 X66.691 Y44.317 E.00403
G1 X66.774 Y44.293 E.00325
G2 X66.789 Y43.228 I-14.259 J-.734 E.04002
; LINE_WIDTH: 0.47774
G1 F14488.755
G1 X66.808 Y42.938 E.01027
; LINE_WIDTH: 0.423001
G1 F15000
G1 X66.827 Y42.649 E.00898
G1 X66.827 Y41.086 E.04843
G1 X67.189 Y40.726 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114494
G1 F15000
G1 X67.016 Y40.611 E.00121
G1 X66.763 Y40.358 F30000
; LINE_WIDTH: 0.114463
G1 F15000
G1 X66.65 Y40.19 E.00118
G1 X67.016 Y44.803 F30000
; LINE_WIDTH: 0.14624
G1 F15000
G3 X67.317 Y44.845 I-.394 J3.86 E.00256
; LINE_WIDTH: 0.110065
G1 X67.415 Y44.862 E.00055
G1 X68.252 Y45.096 F30000
; LINE_WIDTH: 0.340525
G1 F15000
G1 X69.38 Y45.747 E.03158
G1 X69.339 Y45.747 F30000
; LINE_WIDTH: 0.435019
G1 F15000
G1 X68.29 Y45.105 E.03931
G1 X68.278 Y45.102 F30000
; LINE_WIDTH: 0.542656
G1 F12606.662
G1 X68.931 Y45.495 E.03101
G1 X69.106 Y45.509 E.00715
; LINE_WIDTH: 0.496723
G1 F13882.698
G1 X69.466 Y45.531 E.01335
; LINE_WIDTH: 0.446846
G1 F15000
G1 X70.156 Y45.552 E.02271
G1 X71.167 Y45.532 E.03331
; LINE_WIDTH: 0.493996
G1 F13966.607
G1 X71.509 Y45.511 E.01257
; LINE_WIDTH: 0.528125
G1 F12984.206
G1 X71.681 Y45.498 E.00683
; LINE_WIDTH: 0.554959
G1 F12303.768
G1 X71.844 Y45.485 E.00681
; LINE_WIDTH: 0.547978
G1 F12473.813
G1 X72.071 Y45.177 E.01575
G1 X75.487 Y45.462 F30000
; LINE_WIDTH: 0.108048
G1 F15000
G1 X75.59 Y45.548 E.00071
; LINE_WIDTH: 0.138594
G1 X75.669 Y45.613 E.0008
; LINE_WIDTH: 0.170463
G1 X75.848 Y45.747 E.00232
G1 X75.99 Y45.725 F30000
; LINE_WIDTH: 0.128881
G1 F15000
G3 X75.63 Y45.651 I1.434 J-7.883 E.00258
G1 X77.66 Y45.731 F30000
; LINE_WIDTH: 0.183552
G1 F15000
G2 X78.552 Y45.497 I-5.133 J-21.338 E.01057
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.293136
G1 F15000
G3 X78.139 Y45.583 I-1.038 J-1.803 E.00317
; LINE_WIDTH: 0.261011
G1 X78.065 Y45.616 E.00145
; LINE_WIDTH: 0.235873
G1 X77.705 Y45.747 E.00602
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.335381
G1 F15000
G2 X78.729 Y45.085 I-.789 J-1.292 E.01491
G1 X78.744 Y45.064 E.00061
; LINE_WIDTH: 0.298975
G2 X78.851 Y44.874 I-2.564 J-1.576 E.00454
G1 X78.855 Y44.865 E.00021
; LINE_WIDTH: 0.247772
G2 X78.914 Y44.718 I-1.958 J-.86 E.00265
; LINE_WIDTH: 0.197135
G1 X79.009 Y44.389 E.0043
G1 X78.994 Y44.386 F30000
; LINE_WIDTH: 0.112322
G1 F15000
G3 X78.825 Y45.199 I-17.893 J-3.302 E.0047
G1 X78.994 Y42.719 F30000
; LINE_WIDTH: 0.112267
G1 F15000
G2 X78.929 Y42.391 I-6.839 J1.185 E.00189
G1 X78.913 Y42.454 F30000
; LINE_WIDTH: 0.166954
G1 F15000
G1 X79.016 Y42.599 E.00179
G1 X78.913 Y42.454 F30000
; LINE_WIDTH: 0.141592
G1 F15000
G1 X78.837 Y42.358 E.00099
; LINE_WIDTH: 0.11331
G1 X78.76 Y42.261 E.00071
; WIPE_START
G1 X78.837 Y42.358 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X82.82 Y43.552 Z1 F30000
G1 Z.6
G1 E.8 F1800
; LINE_WIDTH: 0.431707
G1 F15000
G1 X82.822 Y40.747 E.08885
M73 P51 R7
G1 X82.82 Y43.552 F30000
; LINE_WIDTH: 0.408894
G1 F15000
G1 X82.899 Y43.609 E.0029
; LINE_WIDTH: 0.369634
G1 X82.977 Y43.666 E.00258
; WIPE_START
G1 X82.899 Y43.609 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X75.775 Y40.869 Z1 F30000
G1 X73.995 Y40.185 Z1
G1 Z.6
G1 E.8 F1800
; LINE_WIDTH: 0.120438
G1 F15000
G1 X73.91 Y40.315 E.00098
G1 X73.809 Y40.358 E.0007
G1 X73.627 Y40.611 F30000
; LINE_WIDTH: 0.114321
G1 F15000
G1 X73.455 Y40.726 E.0012
; WIPE_START
G1 X73.627 Y40.611 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X73.995 Y33.921 Z1 F30000
G1 Z.6
G1 E.8 F1800
; LINE_WIDTH: 0.12046
G1 F15000
G1 X73.91 Y33.791 E.00098
G1 X73.808 Y33.747 E.0007
G1 X73.627 Y33.495 F30000
; LINE_WIDTH: 0.114299
G1 F15000
G1 X73.455 Y33.38 E.0012
G1 X74.162 Y29.601 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.35865
G1 F15000
G1 X74.365 Y29.125 E.01331
G1 X74.525 Y28.893 E.00725
G1 X73.797 Y28.893 E.01874
G1 X74.111 Y29.173 E.01082
G1 X74.155 Y29.542 E.00956
G1 X74.122 Y33.395 F30000
; LINE_WIDTH: 0.41999
G1 F15000
G3 X74.299 Y33.559 I-.119 J.307 E.00758
G1 X75.698 Y33.559 E.04298
; LINE_WIDTH: 0.437239
G1 X75.862 Y33.541 E.00532
; LINE_WIDTH: 0.471735
G1 F14691.65
G1 X76.027 Y33.524 E.00578
; LINE_WIDTH: 0.508235
G1 F13539.232
G1 X76.192 Y33.507 E.00628
G1 X77.086 Y33.522 E.03392
; LINE_WIDTH: 0.475295
G1 F14570.685
G1 X77.374 Y33.54 E.01018
; LINE_WIDTH: 0.420666
G1 F15000
G2 X78.07 Y33.584 I7.946 J-122.028 E.02145
G1 X78.168 Y33.729 E.00541
G1 X78.528 Y34.861 E.03655
G3 X78.703 Y38.374 I-8.238 J2.171 E.10906
G1 X78.537 Y39.21 E.02622
G3 X78.156 Y40.415 I-429.215 J-134.899 E.03892
G1 X78.046 Y40.534 E.005
; LINE_WIDTH: 0.439503
G1 X77.605 Y40.56 E.01426
; LINE_WIDTH: 0.491513
G1 F14043.913
G3 X76.45 Y40.588 I-.819 J-10.114 E.04225
; LINE_WIDTH: 0.48077
G1 F14388.49
G1 X76.198 Y40.567 E.00902
; LINE_WIDTH: 0.421143
G1 F15000
G1 X75.946 Y40.547 E.00779
G1 X74.299 Y40.547 E.05077
G1 X74.175 Y40.685 E.00572
G1 X74.122 Y40.711 E.00182
G1 X74.095 Y40.825 E.00363
G1 X73.816 Y41.025 E.01059
G1 X73.816 Y42.866 E.05674
; LINE_WIDTH: 0.437775
G1 X73.834 Y43.311 E.01434
; LINE_WIDTH: 0.463319
G1 F14985.78
G3 X73.816 Y44.331 I-5.002 J.423 E.035
; LINE_WIDTH: 0.41999
G1 F15000
G1 X73.791 Y44.8 E.01441
G1 X73.683 Y44.886 E.00425
G1 X72.707 Y45.187 E.03138
G1 X72.764 Y45.314 E.00428
G1 X72.617 Y45.559 E.00877
G1 X75.009 Y45.559 E.0735
G1 X74.99 Y45.437 E.00378
G1 X75.086 Y45.322 E.00459
G1 X74.781 Y44.988 E.0139
G1 X74.548 Y44.575 E.01456
; LINE_WIDTH: 0.438658
G1 X74.425 Y44.186 E.01317
; LINE_WIDTH: 0.486148
G1 F14213.923
G1 X74.301 Y43.796 E.01475
G1 X74.301 Y43.309 E.01759
; LINE_WIDTH: 0.475993
G1 F14547.218
G1 X74.361 Y43.094 E.00789
; LINE_WIDTH: 0.421885
G1 F15000
G1 X74.421 Y42.879 E.0069
G1 X74.664 Y42.303 E.01931
G1 X74.98 Y41.876 E.0164
G3 X75.621 Y41.366 I1.754 J1.547 E.02541
; LINE_WIDTH: 0.43939
G1 X76.014 Y41.21 E.01366
; LINE_WIDTH: 0.488823
G1 F14128.641
G1 X76.407 Y41.054 E.01536
G1 X77.069 Y41.034 E.02409
; LINE_WIDTH: 0.475213
G1 F14573.465
G1 X77.307 Y41.1 E.0087
; LINE_WIDTH: 0.42021
G1 F15000
G1 X77.545 Y41.165 E.00759
G3 X78.466 Y41.678 I-1.006 J2.891 E.03256
G1 X78.64 Y41.857 E.00766
G1 X78.74 Y41.782 E.00384
G1 X78.827 Y41.797 E.00274
G1 X78.827 Y40.747 E.03227
G1 X78.843 Y40.672 E.00236
G1 X79.016 Y40.559 E.00636
G1 X82.214 Y40.559 E.09831
G1 X82.302 Y40.384 E.006
G1 X82.827 Y40.355 E.0162
G1 X82.827 Y38.606 E.05379
G1 X82.505 Y38.365 E.01238
G1 X82.2 Y37.965 E.01545
G1 X82.002 Y37.438 E.0173
G1 X81.965 Y36.99 E.01383
G1 X82.033 Y36.543 E.0139
G1 X82.248 Y36.063 E.01618
G1 X82.668 Y35.594 E.01935
G1 X82.827 Y35.492 E.00583
G1 X82.827 Y33.75 E.05353
G1 X82.303 Y33.721 E.01614
G1 X82.2 Y33.547 E.00623
G1 X79.016 Y33.547 E.09789
G1 X78.843 Y33.433 E.00637
G3 X78.827 Y32.316 I20.883 J-.848 E.03437
G3 X78.633 Y32.245 I-.051 J-.162 E.00682
G1 X78.301 Y32.561 E.01411
G1 X77.837 Y32.825 E.01643
; LINE_WIDTH: 0.438708
G1 X77.479 Y32.946 E.01219
; LINE_WIDTH: 0.489467
G1 F14108.277
G1 X77.121 Y33.067 E.01375
G3 X76.191 Y33.008 I-.295 J-2.713 E.03407
; LINE_WIDTH: 0.480808
G1 F14387.257
G1 X75.814 Y32.818 E.01509
; LINE_WIDTH: 0.423924
G1 F15000
G1 X75.436 Y32.627 E.01313
G1 X74.982 Y32.228 E.01875
G1 X74.661 Y31.798 E.01667
G1 X74.422 Y31.232 E.01909
; LINE_WIDTH: 0.437775
G1 X74.361 Y30.994 E.00789
; LINE_WIDTH: 0.485972
G1 F14219.552
G1 X74.3 Y30.757 E.00885
G1 X74.301 Y30.309 E.01615
; LINE_WIDTH: 0.475993
G1 F14547.218
G1 X74.361 Y30.094 E.00789
; LINE_WIDTH: 0.420652
G1 F15000
G1 X74.421 Y29.879 E.00688
G1 X74.664 Y29.303 E.01925
G1 X75.011 Y28.846 E.01765
G1 X75.085 Y28.773 E.0032
G1 X74.996 Y28.659 E.00446
G1 X75.014 Y28.547 E.00348
G1 X72.616 Y28.547 E.07382
G1 X72.763 Y28.786 E.00864
G1 X72.72 Y28.908 E.00397
G1 X73.686 Y29.221 E.03126
G1 X73.798 Y29.32 E.00458
G1 X73.816 Y29.866 E.01683
; LINE_WIDTH: 0.437775
G1 X73.834 Y30.311 E.01434
; LINE_WIDTH: 0.463147
G1 F14991.906
G3 X73.816 Y31.354 I-5.24 J.432 E.03578
; LINE_WIDTH: 0.41999
G1 F15000
G1 X73.816 Y33.081 E.05303
G1 X74.113 Y33.31 E.01155
G1 X74.116 Y33.335 E.00077
G1 X74.51 Y33.117 F30000
; LINE_WIDTH: 0.544424
G1 F12562.211
G1 X75.408 Y33.117 E.03668
G1 X75.109 Y32.933 E.01436
G1 X74.691 Y32.555 E.02301
G1 X74.325 Y32.088 E.02424
G1 X74.256 Y31.97 E.00562
G2 X74.253 Y32.847 I86.294 J.711 E.03585
G1 X74.448 Y33.016 E.01055
G1 X74.479 Y33.066 E.00241
G1 X77.805 Y33.211 F30000
; LINE_WIDTH: 0.370592
G1 F15000
G1 X78.155 Y33.242 E.00938
G1 X78.387 Y33.39 E.00735
G1 X78.506 Y33.579 E.00596
G1 X78.48 Y32.859 E.01923
G1 X77.964 Y33.148 E.01578
G1 X77.861 Y33.189 E.00297
G1 X80.371 Y36.383 F30000
; LINE_WIDTH: 0.569631
G1 F11961.022
G1 X80.394 Y36.801 E.01795
G1 X80.501 Y36.134 E.02897
G1 X80.765 Y35.502 E.02941
G1 X80.992 Y35.13 E.01868
G1 X80.211 Y35.13 E.03349
G3 X80.365 Y36.323 I-9.203 J1.793 E.05166
G1 X80.394 Y36.801 F30000
; LINE_WIDTH: 0.583913
G1 F11645.262
G2 X80.401 Y37.557 I10.178 J.293 E.03337
G1 X80.273 Y38.563 F30000
; LINE_WIDTH: 0.573913
G1 F11864.566
G1 X80.209 Y38.978 E.01813
G1 X80.975 Y38.976 E.03315
G3 X80.522 Y37.994 I3.054 J-2.004 E.04696
G1 X80.403 Y37.617 E.01709
G1 X80.281 Y38.504 E.03873
G1 X79.826 Y38.51 F30000
; LINE_WIDTH: 0.41999
G1 F15000
G1 X79.648 Y39.428 E.02874
G1 X81.696 Y39.428 E.06295
G1 X81.696 Y39.149 E.00857
G1 X81.331 Y38.699 E.0178
G1 X81.137 Y38.352 E.01221
G3 X80.832 Y36.95 I2.895 J-1.363 E.04445
G3 X81.696 Y34.978 I2.958 J.121 E.0677
G1 X81.696 Y34.678 E.00923
G1 X79.647 Y34.678 E.06296
G3 X79.943 Y36.808 I-10.458 J2.539 E.06617
G1 X79.933 Y37.517 E.0218
G1 X79.833 Y38.45 E.02883
G1 X79.141 Y39.805 F30000
G1 F15000
G1 X81.867 Y39.805 E.08377
G1 X81.899 Y39.747 E.00203
G1 X82.073 Y39.696 E.00558
G1 X82.073 Y38.987 E.0218
G1 X81.629 Y38.467 E.02101
G1 X81.49 Y38.22 E.00872
G1 X81.296 Y37.704 E.01694
G1 X81.21 Y37.116 E.01824
G1 X81.27 Y36.496 E.01916
G1 X81.345 Y36.234 E.00834
G1 X81.56 Y35.754 E.01617
G3 X82.073 Y35.126 I3.986 J2.73 E.02496
G1 X82.073 Y34.409 E.02203
G1 X81.9 Y34.359 E.00554
G1 X81.868 Y34.301 E.00202
G1 X79.142 Y34.301 E.08379
G1 X79.413 Y35.361 E.03363
G3 X79.158 Y39.747 I-9.256 J1.662 E.13625
G1 X78.744 Y39.81 F30000
; LINE_WIDTH: 0.418931
G1 F15000
G1 X78.506 Y40.526 E.02312
G1 X79.016 Y40.182 E.01885
G1 X82.036 Y40.182 E.09254
G1 X82.1 Y40.066 E.00406
G1 X82.45 Y39.978 E.01106
G1 X82.45 Y38.8 E.03612
G1 X82.207 Y38.597 E.0097
G1 X81.856 Y38.119 E.01817
G1 X81.649 Y37.571 E.01794
G1 X81.584 Y37.024 E.01689
G1 X81.661 Y36.465 E.01728
G3 X82.004 Y35.757 I3.173 J1.101 E.02417
G1 X82.45 Y35.29 E.01978
G1 X82.45 Y34.128 E.03562
G1 X82.102 Y34.04 E.01101
G1 X82.038 Y33.924 E.00406
G1 X79.016 Y33.924 E.09259
G1 X78.521 Y33.617 E.01785
G3 X79.045 Y35.443 I-12.676 J4.629 E.05827
G3 X78.761 Y39.752 I-8.894 J1.577 E.13361
G1 X77.81 Y40.895 F30000
; LINE_WIDTH: 0.371297
G1 F15000
G3 X78.479 Y41.266 I-.909 J2.43 E.02055
G3 X78.479 Y40.598 I3.154 J-.333 E.0179
G1 X78.391 Y40.719 E.004
G1 X78.173 Y40.858 E.00692
G1 X77.869 Y40.889 E.00816
G1 X74.509 Y40.987 F30000
; LINE_WIDTH: 0.541559
G1 F12634.392
G1 X74.343 Y41.195 E.01082
G1 X74.253 Y41.259 E.00449
G2 X74.257 Y42.131 I13.259 J.364 E.03544
G3 X75.345 Y41.019 I2.841 J1.692 E.06377
G1 X75.405 Y40.986 E.0028
G2 X74.569 Y40.987 I-.378 J43.989 E.03395
G1 X74.163 Y44.536 F30000
; LINE_WIDTH: 0.3613
G1 F15000
G1 X74.149 Y44.831 E.00765
G1 X74.092 Y44.973 E.00396
G1 X73.794 Y45.211 E.0099
G1 X74.516 Y45.211 E.01872
G1 X74.234 Y44.727 E.01455
G1 X74.184 Y44.593 E.0037
G1 X65.07 Y45.52 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112276
G1 F15000
G1 X64.976 Y45.591 E.00067
; LINE_WIDTH: 0.150543
G1 X64.757 Y45.747 E.00236
G1 X62.99 Y45.725 F30000
; LINE_WIDTH: 0.128881
G1 F15000
G3 X62.63 Y45.651 I1.43 J-7.861 E.00258
G1 X62.669 Y45.613 F30000
; LINE_WIDTH: 0.170463
G1 F15000
G1 X62.848 Y45.747 E.00232
G1 X62.669 Y45.613 F30000
; LINE_WIDTH: 0.138594
G1 F15000
G1 X62.59 Y45.548 E.0008
; LINE_WIDTH: 0.108049
G1 X62.487 Y45.462 E.00071
; WIPE_START
G1 X62.59 Y45.548 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.067 Y37.934 Z1 F30000
G1 X62.039 Y37.534 Z1
G1 Z.6
G1 E.8 F1800
; LINE_WIDTH: 0.188228
G1 F15000
G1 X62.428 Y36.628 E.01167
G1 X62.423 Y36.756 F30000
; LINE_WIDTH: 0.115301
G1 F15000
G3 X62.025 Y37.526 I-12.357 J-5.891 E.00511
G1 X62.07 Y37.505 F30000
; LINE_WIDTH: 0.361404
G1 F15000
G1 X62.438 Y36.478 E.02832
G1 X62.438 Y36.478 F30000
; LINE_WIDTH: 0.299742
G1 F15000
G1 X62.078 Y37.494 E.02256
G1 X62.826 Y33.209 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.3648
G1 F15000
G3 X62.165 Y32.849 I1.672 J-3.85 E.01976
G1 X62.165 Y33.569 E.01889
G1 X62.405 Y33.278 E.00989
G1 X62.698 Y33.209 E.00789
G1 X62.766 Y33.209 E.00178
G1 X66.115 Y33.119 F30000
; LINE_WIDTH: 0.544819
G1 F12552.341
G1 X66.333 Y32.881 E.01319
G1 X66.388 Y32.844 E.00272
G1 X66.388 Y31.974 E.03561
G1 X66.081 Y32.418 E.0221
G1 X65.642 Y32.85 E.02515
G1 X65.236 Y33.119 E.01994
G1 X66.055 Y33.119 E.03348
G1 X66.349 Y33.559 F30000
; LINE_WIDTH: 0.41999
G1 F15000
G1 X66.576 Y33.247 E.01186
G1 X66.827 Y33.08 E.00928
G1 X66.827 Y31.344 E.05335
; LINE_WIDTH: 0.437768
G1 X66.81 Y31.036 E.00991
; LINE_WIDTH: 0.486157
G1 F14213.617
G3 X66.789 Y30.228 I7.772 J-.604 E.02922
; LINE_WIDTH: 0.513098
G1 F13399.202
G1 X66.776 Y29.812 E.01593
G1 X66.694 Y29.788 E.00331
G3 X66.576 Y29.302 I1.893 J-.716 E.01919
; LINE_WIDTH: 0.489177
G1 F14117.435
G1 X66.432 Y29.193 E.00658
; LINE_WIDTH: 0.45049
G1 F15000
G1 X66.287 Y29.083 E.00601
; LINE_WIDTH: 0.387678
G1 X66.143 Y28.974 E.00509
G1 X65.771 Y28.529 E.01629
G1 X65.518 Y28.529 E.00711
G1 X65.525 Y28.604 E.00211
G1 X65.445 Y28.71 E.00373
G1 X65.86 Y29.162 E.01725
; LINE_WIDTH: 0.40287
G1 X65.956 Y29.293 E.00476
; LINE_WIDTH: 0.44513
G1 X66.052 Y29.424 E.00532
; LINE_WIDTH: 0.499985
G1 F13783.598
G1 X66.148 Y29.555 E.00604
G1 X66.332 Y30.197 E.02489
G1 X66.347 Y30.69 E.01834
; LINE_WIDTH: 0.473323
G1 F14637.462
G1 X66.276 Y30.989 E.0108
; LINE_WIDTH: 0.422337
G1 F15000
G3 X65.773 Y32.105 I-2.815 J-.596 E.03812
G1 X65.334 Y32.536 E.01901
G1 X64.924 Y32.791 E.01492
; LINE_WIDTH: 0.438708
G1 X64.523 Y32.929 E.0137
; LINE_WIDTH: 0.489006
G1 F14122.861
G1 X64.121 Y33.067 E.01545
G3 X63.191 Y33.008 I-.295 J-2.712 E.03403
; LINE_WIDTH: 0.480808
G1 F14387.257
G1 X62.893 Y32.856 E.01194
; LINE_WIDTH: 0.420968
G1 F15000
G3 X62.218 Y32.462 I1.658 J-3.616 E.02411
G1 X61.941 Y32.16 E.01265
G1 X61.816 Y32.223 E.00432
G1 X61.816 Y35.493 E.10074
G1 X61.961 Y35.585 E.0053
G1 X62.204 Y34.553 E.03265
G1 X62.49 Y33.688 E.02807
G1 X62.637 Y33.561 E.00597
; LINE_WIDTH: 0.437239
G1 X62.822 Y33.543 E.00597
; LINE_WIDTH: 0.471735
G1 F14691.65
G1 X63.007 Y33.525 E.0065
; LINE_WIDTH: 0.508197
G1 F13540.329
G1 X63.192 Y33.507 E.00705
G1 X64.086 Y33.522 E.03392
; LINE_WIDTH: 0.475295
G1 F14570.685
G1 X64.374 Y33.54 E.01018
; LINE_WIDTH: 0.422772
G1 F15000
G1 X64.663 Y33.559 E.00894
G1 X66.289 Y33.559 E.05033
G1 X66.65 Y33.915 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114435
G1 F15000
G1 X66.763 Y33.747 E.00118
G1 X67.016 Y33.494 F30000
; LINE_WIDTH: 0.114243
G1 F15000
G1 X67.188 Y33.38 E.0012
G1 X67.016 Y29.303 F30000
; LINE_WIDTH: 0.14625
G1 F15000
G2 X67.317 Y29.26 I-.414 J-3.975 E.00256
; LINE_WIDTH: 0.110066
G1 X67.415 Y29.244 E.00055
G1 X68.252 Y29.01 F30000
; LINE_WIDTH: 0.340539
G1 F15000
G1 X69.38 Y28.358 E.03157
G1 X69.341 Y28.358 F30000
; LINE_WIDTH: 0.434907
G1 F15000
G1 X68.288 Y29.001 E.03939
G1 X68.282 Y29.003 F30000
; LINE_WIDTH: 0.542125
G1 F12620.065
G1 X68.931 Y28.611 E.03083
G1 X69.125 Y28.595 E.00795
; LINE_WIDTH: 0.495071
G1 F13933.408
G1 X69.467 Y28.574 E.01262
; LINE_WIDTH: 0.446838
G1 F15000
G1 X70.156 Y28.554 E.02266
G1 X71.168 Y28.574 E.03334
; LINE_WIDTH: 0.496177
G1 F13899.406
G1 X71.538 Y28.596 E.01367
; LINE_WIDTH: 0.54601
G1 F12522.617
G1 X71.844 Y28.621 E.01259
G1 X72.071 Y28.929 E.01569
G1 X75.486 Y28.643 F30000
; LINE_WIDTH: 0.112322
G1 F15000
G1 X75.578 Y28.568 E.00067
; LINE_WIDTH: 0.138835
G1 X75.669 Y28.493 E.00092
; LINE_WIDTH: 0.170449
G1 X75.848 Y28.358 E.00233
G1 X75.99 Y28.38 F30000
; LINE_WIDTH: 0.128865
G1 F15000
G2 X75.63 Y28.455 I1.43 J7.865 E.00258
G1 X77.66 Y28.375 F30000
; LINE_WIDTH: 0.183509
G1 F15000
G3 X78.551 Y28.609 I-4.88 J20.416 E.01056
G1 X78.727 Y28.776 F30000
; LINE_WIDTH: 0.195907
G1 F15000
G3 X79.009 Y29.717 I-23.519 J7.571 E.01224
G1 X78.994 Y29.719 F30000
; LINE_WIDTH: 0.112339
G1 F15000
G2 X78.825 Y28.907 I-18.025 J3.33 E.0047
G1 X78.75 Y29.052 F30000
; LINE_WIDTH: 0.335053
G1 F15000
G1 X78.733 Y29.026 E.00073
G2 X78.277 Y28.595 I-1.247 J.862 E.01507
; LINE_WIDTH: 0.293124
G2 X78.139 Y28.523 I-1.032 J1.791 E.00317
; LINE_WIDTH: 0.260964
G1 X78.064 Y28.49 E.00146
; LINE_WIDTH: 0.23589
G1 X77.705 Y28.359 E.00602
G1 X78.75 Y29.052 F30000
; LINE_WIDTH: 0.297567
G1 F15000
G3 X78.852 Y29.233 I-1.956 J1.213 E.0043
G1 X78.856 Y29.243 E.00022
; LINE_WIDTH: 0.240399
G3 X79.015 Y29.662 I-5.516 J2.332 E.00722
G1 X78.994 Y31.386 F30000
; LINE_WIDTH: 0.112243
G1 F15000
G3 X78.929 Y31.715 I-7.19 J-1.248 E.00189
G1 X78.907 Y31.66 F30000
; LINE_WIDTH: 0.165147
G1 F15000
G1 X79.016 Y31.507 E.00187
G1 X78.907 Y31.66 F30000
; LINE_WIDTH: 0.138864
G1 F15000
G1 X78.834 Y31.753 E.00092
; LINE_WIDTH: 0.11234
G1 X78.76 Y31.845 E.00067
; WIPE_START
G1 X78.834 Y31.753 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X82.822 Y33.358 Z1 F30000
G1 Z.6
G1 E.8 F1800
; LINE_WIDTH: 0.428528
G1 F15000
G1 X82.82 Y30.554 E.0881
G1 X82.989 Y30.459 E.00611
; WIPE_START
G1 X82.82 Y30.554 E-.07386
G1 X82.821 Y32.36 E-.68615
; WIPE_END
G1 E-.04 F1800
G1 X75.355 Y30.773 Z1 F30000
G1 X65.07 Y28.586 Z1
G1 Z.6
G1 E.8 F1800
; LINE_WIDTH: 0.112272
G1 F15000
G1 X64.976 Y28.515 E.00067
; LINE_WIDTH: 0.150538
G1 X64.757 Y28.358 E.00236
G1 X62.99 Y28.38 F30000
; LINE_WIDTH: 0.128865
G1 F15000
G2 X62.63 Y28.455 I1.429 J7.857 E.00258
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.138835
G1 F15000
G1 X62.578 Y28.568 E.00092
; LINE_WIDTH: 0.112322
G1 X62.486 Y28.643 E.00067
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.170449
G1 F15000
G1 X62.848 Y28.358 E.00233
G1 X61.684 Y29.266 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F15000
G1 X62.085 Y28.773 E.01952
G1 X62 Y28.662 E.00432
G1 X62.022 Y28.547 E.00359
G1 X60.932 Y28.547 E.0335
G1 X60.888 Y28.881 E.01034
G1 X61.212 Y29.132 E.01261
G1 X61.388 Y29.345 E.00847
G1 X61.558 Y29.255 E.00591
G1 X61.625 Y29.261 E.00206
G1 X61.469 Y29.759 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.116542
G1 F15000
G1 X61.593 Y29.968 E.00145
G1 X61.627 Y31.471 F30000
; LINE_WIDTH: 0.146543
G1 F15000
G1 X61.758 Y31.662 E.00196
; LINE_WIDTH: 0.112305
G1 X61.828 Y31.758 E.00067
G1 X60.528 Y28.612 F30000
; LINE_WIDTH: 0.473574
G1 F14628.93
G2 X60.042 Y28.558 I-.779 J4.854 E.01717
; LINE_WIDTH: 0.432212
G1 F15000
G1 X59.853 Y28.553 E.00598
G2 X58.016 Y28.553 I-.924 J72.071 E.05828
; LINE_WIDTH: 0.448395
G1 X57.935 Y28.57 E.00272
; LINE_WIDTH: 0.470635
G1 F14729.449
G1 X57.855 Y28.586 E.00287
G1 X57.822 Y28.747 E.00573
; LINE_WIDTH: 0.43172
G1 F15000
G1 X57.822 Y31.747 E.09505
; CHANGE_LAYER
; Z_HEIGHT: 0.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X57.822 Y29.747 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 4/40
; update layer progress
M73 L4
M991 S0 P3 ;notify layer change
G17
G3 Z1 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X63.099 Y39.763
G1 Z.8
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.316 J-2.71 E.17009
G1 X65.757 Y34.343 E.08168
G2 X65.256 Y35.529 I7.026 J3.667 E.03963
G2 X65.757 Y39.763 I5.307 J1.518 E.13448
G1 X63.159 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X62.87 Y39.034 E-.29786
G1 X62.736 Y38.433 E-.2342
G1 X62.652 Y37.839 E-.22794
; WIPE_END
G1 E-.04 F1800
G1 X69.501 Y41.209 Z1.2 F30000
G1 X70.404 Y41.653 Z1.2
G1 Z.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X70.384 Y41.654 E.00066
G3 X70.153 Y32.454 I-.053 J-4.601 E.4754
G1 X70.385 Y32.451 E.00766
G3 X70.886 Y41.62 I-.053 J4.601 E.45936
G1 X70.464 Y41.649 E.01402
G1 X70.436 Y41.259 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.379 Y41.261 E.00174
G3 X70.169 Y32.846 I-.048 J-4.209 E.40282
G1 X70.379 Y32.843 E.00647
G3 X70.838 Y41.231 I-.048 J4.209 E.38928
G1 X70.496 Y41.255 E.01054
; WIPE_START
M204 S10000
G1 X70.379 Y41.261 E-.04429
G1 X69.92 Y41.244 E-.17475
G1 X69.465 Y41.175 E-.17475
G1 X69.021 Y41.057 E-.17471
G1 X68.592 Y40.891 E-.17467
G1 X68.553 Y40.871 E-.01683
; WIPE_END
G1 E-.04 F1800
G1 X67.693 Y33.287 Z1.2 F30000
G1 X67.267 Y29.532 Z1.2
G1 Z.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X68.24 Y29.224 E.03384
G3 X70.16 Y28.952 I2.225 J8.803 E.06443
G3 X73.424 Y29.547 I.103 J8.693 E.11074
G1 X73.424 Y33.113 E.11829
G1 X72.35 Y32.595 E.03956
G2 X68.496 Y32.508 I-2.029 J4.52 E.13133
G2 X67.22 Y33.109 I6.627 J15.737 E.04681
G1 X67.22 Y29.557 E.11783
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.813 J7.835 E.08027
G3 X73.032 Y29.83 I.131 J7.916 E.08977
G1 X73.032 Y32.488 E.08168
G2 X70.678 Y31.775 I-2.78 J4.931 E.07618
G2 X67.612 Y32.487 I-.283 J5.739 E.09798
G1 X67.612 Y29.89 E.07979
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.29786
G1 X68.942 Y29.467 E-.23422
G1 X69.536 Y29.384 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X72.602 Y36.373 Z1.2 F30000
G1 X74.262 Y40.155 Z1.2
G1 Z.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X74.78 Y39.081 E.03956
G2 X74.866 Y35.227 I-4.52 J-2.029 E.13133
G2 X74.262 Y33.951 I-14.518 J6.095 E.04687
G1 X77.827 Y33.951 E.11828
G3 X78.345 Y35.923 I-8.928 J3.395 E.06775
G3 X77.828 Y40.155 I-8.63 J1.093 E.14289
G1 X74.322 Y40.155 E.11629
G1 X74.886 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X75.388 Y38.576 I-6.952 J-3.636 E.03963
G2 X74.886 Y34.343 I-5.307 J-1.518 E.13448
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.316 J2.71 E.17009
G1 X74.946 Y39.763 E.07984
; WIPE_START
M204 S10000
G1 X75.23 Y39.025 E-.30047
G1 X75.388 Y38.576 E-.18076
G1 X75.546 Y37.882 E-.2707
G1 X75.549 Y37.86 E-.00806
; WIPE_END
G1 E-.04 F1800
G1 X78.701 Y30.909 Z1.2 F30000
G1 X78.918 Y30.43 Z1.2
G1 Z.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X78.915 Y30.46 E.00102
G3 X76.682 Y28.455 I-2.1 J.092 E.32723
G1 X76.854 Y28.451 E.00572
G3 X78.866 Y30.093 I-.04 J2.102 E.09284
G1 X78.909 Y30.37 E.00931
G1 X78.529 Y30.505 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.507 Y30.778 E.00842
G3 X76.708 Y28.846 I-1.691 J-.228 E.23681
G1 X76.847 Y28.843 E.00427
G3 X78.519 Y30.446 I-.032 J1.706 E.07821
; WIPE_START
M204 S10000
G1 X78.507 Y30.778 E-.12615
G1 X78.446 Y31.086 E-.11922
G1 X78.333 Y31.353 E-.11018
G1 X78.257 Y31.483 E-.05752
G1 X78.07 Y31.721 E-.1148
G1 X77.845 Y31.923 E-.1149
G1 X77.582 Y32.084 E-.11723
; WIPE_END
G1 E-.04 F1800
G1 X69.953 Y31.854 Z1.2 F30000
G1 X65.566 Y31.722 Z1.2
G1 Z.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X65.353 Y31.985 E.01123
G3 X63.682 Y28.455 I-1.538 J-1.433 E.27187
G1 X63.854 Y28.451 E.00572
G3 X65.595 Y31.67 I-.04 J2.102 E.14728
G1 X65.264 Y31.47 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.248 Y31.478 E.00055
G3 X63.708 Y28.846 I-1.433 J-.928 E.2137
G1 X63.847 Y28.843 E.00427
G3 X65.324 Y31.348 I-.032 J1.706 E.10692
G1 X65.29 Y31.416 E.00234
; WIPE_START
M204 S10000
G1 X65.248 Y31.478 E-.02835
G1 X65.07 Y31.721 E-.11452
G1 X64.845 Y31.923 E-.1149
G1 X64.577 Y32.087 E-.11956
G1 X64.307 Y32.193 E-.11021
G1 X64.16 Y32.229 E-.0575
G1 X63.859 Y32.263 E-.11481
G1 X63.597 Y32.245 E-.10015
; WIPE_END
G1 E-.04 F1800
G1 X65.08 Y39.732 Z1.2 F30000
G1 X65.899 Y43.862 Z1.2
G1 Z.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X65.813 Y44.204 E.0117
G3 X63.682 Y41.455 I-1.998 J-.652 E.30218
G1 X63.854 Y41.451 E.00572
G3 X65.902 Y43.803 I-.04 J2.102 E.11652
G1 X65.523 Y43.639 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.507 Y43.778 E.0043
G3 X63.708 Y41.846 I-1.691 J-.228 E.23681
G1 X63.847 Y41.843 E.00427
G3 X65.52 Y43.478 I-.032 J1.706 E.07918
G1 X65.522 Y43.579 E.0031
; WIPE_START
M204 S10000
G1 X65.507 Y43.778 E-.0759
G1 X65.446 Y44.086 E-.11924
G1 X65.333 Y44.353 E-.11018
G1 X65.257 Y44.483 E-.05752
G1 X65.07 Y44.721 E-.11483
G1 X64.845 Y44.923 E-.11487
G1 X64.577 Y45.087 E-.11956
G1 X64.459 Y45.133 E-.0479
; WIPE_END
G1 E-.04 F1800
G1 X67.22 Y40.993 Z1.2 F30000
G1 Z.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X68.293 Y41.511 E.03952
G2 X72.147 Y41.598 I2.031 J-4.528 E.13135
G2 X73.424 Y40.993 I-6.095 J-14.518 E.04687
G1 X73.424 Y44.559 E.11828
G3 X71.452 Y45.076 I-3.395 J-8.927 E.06775
G3 X67.22 Y44.559 I-1.094 J-8.624 E.1429
G1 X67.22 Y41.053 E.11629
G1 X67.612 Y41.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X68.798 Y42.119 I3.666 J-7.022 E.03963
G2 X73.032 Y41.617 I1.518 J-5.307 E.13448
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.316 E.17009
G1 X67.612 Y41.677 E.07984
; WIPE_START
M204 S10000
G1 X68.369 Y41.969 E-.30856
G1 X68.798 Y42.119 E-.17265
G1 X69.493 Y42.278 E-.27072
G1 X69.514 Y42.28 E-.00807
; WIPE_END
G1 E-.04 F1800
G1 X74.727 Y43.708 Z1.2 F30000
G1 Z.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X74.721 Y43.367 E.01133
G3 X76.682 Y41.455 I2.094 J.186 E.09895
G1 X76.854 Y41.451 E.00572
G3 X74.724 Y43.767 I-.04 J2.102 E.32011
G1 X75.118 Y43.67 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.115 Y43.402 E.00826
G3 X76.708 Y41.846 I1.7 J.148 E.07452
G1 X76.847 Y41.843 E.00427
G3 X75.118 Y43.73 I-.032 J1.706 E.24061
; WIPE_START
M204 S10000
G1 X75.115 Y43.402 E-.12477
G1 X75.171 Y43.103 E-.11527
G1 X75.276 Y42.821 E-.11463
G1 X75.347 Y42.687 E-.05751
G1 X75.522 Y42.441 E-.11485
G1 X75.738 Y42.229 E-.11486
G1 X75.988 Y42.059 E-.11486
G1 X75.996 Y42.056 E-.00325
; WIPE_END
G1 E-.04 F1800
G1 X68.477 Y43.367 Z1.2 F30000
G1 X58.22 Y45.155 Z1.2
G1 Z.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.019 J-1.606 E.08238
G1 X61.424 Y38.222 E.17737
G2 X62.061 Y37.532 I-.662 J-1.251 E.03175
G1 X62.237 Y37.571 E.00597
G2 X62.816 Y40.155 I8.865 J-.631 E.08815
G1 X66.381 Y40.155 E.11828
G3 X65.785 Y38.897 I13.698 J-7.268 E.04619
G3 X65.864 Y35.024 I4.604 J-1.844 E.13203
G1 X66.381 Y33.951 E.03953
G1 X62.816 Y33.951 E.11828
G2 X62.236 Y36.543 I8.345 J3.227 E.08844
G1 X62.044 Y36.572 E.00644
G2 X61.424 Y35.883 I-1.242 J.495 E.03139
G1 X61.424 Y30.537 E.17734
G2 X59.837 Y28.951 I-1.606 J.019 E.08238
G1 X58.22 Y28.951 E.05367
M73 P52 R7
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12592
G1 X66.151 Y28.155 E.28951
G1 X66.283 Y28.365 E.00822
G2 X68.494 Y28.155 I1.037 J-.826 E.08734
G1 X77.81 Y28.155 E.30903
G3 X79.22 Y29.564 I.008 J1.401 E.07355
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.944 Y30.175 I.191 J1.788 E.01735
G3 X83.22 Y30.569 I-.134 J.386 E.01703
G1 X83.22 Y35.883 E.17628
G2 X83.22 Y38.222 I.606 J1.169 E.09548
G1 X83.22 Y43.537 E.17632
G3 X82.806 Y43.951 I-.402 J.012 E.02174
G1 X82.424 Y43.951 E.01267
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.11911
G3 X77.81 Y45.951 I-1.401 J.008 E.07356
G1 X68.494 Y45.951 E.30903
G2 X66.153 Y45.951 I-1.17 J.605 E.09559
G1 X57.424 Y45.951 E.28958
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.009 J-1.213 E.05802
G1 X61.032 Y38.865 E.14422
G1 X61.032 Y38.465 E.01229
G1 F7979.538
G1 X61.032 Y38.065 E.01229
G1 F2640
G1 X61.032 Y37.951 E.0035
G1 F2760
G2 X61.354 Y37.809 I-.24 J-.983 E.01089
G1 F2640
G1 X61.481 Y37.698 E.00519
G1 F2760
G2 X61.651 Y36.644 I-.702 J-.654 E.03478
G1 F2640
G1 X61.578 Y36.522 E.00438
G1 F2760
G2 X61.059 Y36.162 I-.778 J.567 E.01977
G1 F2640
G1 X61.032 Y36.156 E.00087
G1 F3884.871
G1 X61.032 Y36.04 E.00355
G1 F10055.29
G1 X61.032 Y35.64 E.01229
G1 F12000
G1 X61.032 Y35.24 E.01229
G1 X61.032 Y30.547 E.1442
G2 X59.827 Y29.343 I-1.213 J.009 E.05802
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X65.509 Y27.763 E.2605
G1 X65.909 Y27.763 E.01229
G1 F7979.538
G1 X66.309 Y27.763 E.01229
G1 F2640
G1 X66.426 Y27.773 E.0036
G1 X66.452 Y27.86 E.0028
G1 F2760
G2 X67.119 Y28.455 I.877 J-.312 E.02864
G1 F2640
G1 X67.251 Y28.473 E.00411
G1 F2760
G2 X67.927 Y28.25 I.06 J-.956 E.0224
G1 F2640
G1 X67.999 Y28.179 E.00311
G1 F2760
G2 X68.129 Y27.999 I-.6 J-.573 E.00685
G1 F2640
G2 X68.218 Y27.763 I-.831 J-.449 E.00777
G1 F3882.27
G1 X68.334 Y27.763 E.00354
G1 F10051.104
G1 X68.734 Y27.763 E.01229
G1 F12000
G1 X69.134 Y27.763 E.01229
G1 X77.817 Y27.763 E.26683
G3 X79.612 Y29.557 I.001 J1.793 E.08661
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.904 Y29.767 I.392 J8.324 E.02682
G3 X83.612 Y30.558 I-.096 J.797 E.03562
G1 X83.612 Y35.241 E.14387
G1 X83.612 Y35.641 E.01229
G1 F7979.538
G1 X83.612 Y36.041 E.01229
G1 F2640
G1 X83.612 Y36.156 E.00356
G1 F2760
G2 X83.382 Y36.243 I.142 J.728 E.00757
G1 F2640
G2 X83.032 Y36.577 I.481 J.854 E.01501
G1 F2760
G2 X82.978 Y37.43 I.806 J.479 E.02728
G1 F2640
G1 X83.043 Y37.547 E.0041
G1 F2760
G2 X83.525 Y37.927 I.808 J-.528 E.0192
G1 F2640
G1 X83.612 Y37.949 E.00276
G1 F3900.616
G1 X83.612 Y38.066 E.00359
G1 F10080.61
G1 X83.612 Y38.466 E.01229
G1 F12000
G1 X83.612 Y38.866 E.01229
G1 X83.612 Y43.547 E.14385
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.09851
G3 X77.817 Y46.343 I-1.793 J.001 E.08661
G1 X69.134 Y46.343 E.26683
G1 X68.734 Y46.343 E.01229
G1 F7979.538
G1 X68.334 Y46.343 E.01229
G1 F2640
G1 X68.218 Y46.343 E.00354
G2 X68.174 Y46.198 I-.89 J.193 E.00465
G1 F2760
G2 X68.072 Y46.015 I-.967 J.421 E.00644
G1 F2640
G1 X67.999 Y45.927 E.00353
G1 F2760
G2 X67.372 Y45.631 I-.691 J.65 E.02181
G1 F2640
G1 X67.251 Y45.633 E.0037
G1 F2760
G2 X66.595 Y45.981 I.082 J.946 E.02345
G1 F2640
G1 X66.54 Y46.064 E.00306
G1 F2760
G2 X66.424 Y46.343 I1.103 J.621 E.0093
G1 F4009.104
G1 X66.31 Y46.343 E.00349
G1 F10254.564
G1 X65.91 Y46.343 E.01229
G1 F12000
G1 X65.51 Y46.343 E.01229
G1 X57.032 Y46.343 E.26053
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46247
G1 X60.073 Y44.737 E-.09404
G1 X60.314 Y44.659 E-.09613
G1 X60.533 Y44.532 E-.09614
G1 X60.555 Y44.512 E-.01122
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z1.2 F30000
G1 Z.8
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.43172
G1 F15000
G1 X57.822 Y42.358 E.09505
G1 X57.822 Y45.358 F30000
; LINE_WIDTH: 0.470633
G1 F14729.502
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 F15000
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432212
G2 X59.853 Y45.553 I.913 J-71.998 E.05828
G1 X60.042 Y45.547 E.00598
; LINE_WIDTH: 0.473563
G1 F14629.302
G2 X60.528 Y45.494 I-.291 J-4.893 E.01717
G1 X61.679 Y44.793 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F15000
G1 X61.534 Y44.845 E.00473
G1 X61.395 Y44.766 E.0049
G1 X61.01 Y45.155 E.01684
G1 X60.888 Y45.23 E.00439
G1 X60.932 Y45.559 E.01018
G1 X62.018 Y45.559 E.03339
G1 X61.994 Y45.438 E.00379
G3 X62.081 Y45.328 I.411 J.236 E.0043
G3 X61.711 Y44.843 I1.857 J-1.799 E.01879
G1 X61.469 Y44.346 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114482
G1 F15000
G2 X61.559 Y44.17 I-.431 J-.33 E.00116
G1 X61.564 Y44.102 E.00039
G1 X61.627 Y42.635 F30000
; LINE_WIDTH: 0.146565
G1 F15000
G1 X61.758 Y42.444 E.00196
; LINE_WIDTH: 0.112284
G1 X61.827 Y42.348 E.00067
G1 X62.487 Y45.462 F30000
; LINE_WIDTH: 0.108049
G1 F15000
G1 X62.59 Y45.548 E.00071
; LINE_WIDTH: 0.138574
G1 X62.669 Y45.613 E.0008
; LINE_WIDTH: 0.170437
G1 X62.848 Y45.747 E.00232
G1 X62.99 Y45.725 F30000
; LINE_WIDTH: 0.128874
G1 F15000
G3 X62.63 Y45.651 I1.46 J-8.021 E.00258
G1 X64.757 Y45.747 F30000
; LINE_WIDTH: 0.153657
G1 F15000
G1 X64.957 Y45.606 E.00221
; LINE_WIDTH: 0.113078
G1 X65.044 Y45.541 E.00062
; LINE_WIDTH: 0.0973632
G1 X65.07 Y45.52 E.00015
G1 X67.016 Y44.889 F30000
; LINE_WIDTH: 0.319175
G1 F15000
G1 X67.188 Y44.905 E.00388
; LINE_WIDTH: 0.291488
G1 X67.306 Y44.922 E.00242
; LINE_WIDTH: 0.254005
G1 X67.408 Y44.938 E.00178
; LINE_WIDTH: 0.234622
G1 X67.423 Y44.941 E.00024
; LINE_WIDTH: 0.197474
G3 X67.684 Y45.003 I-.653 J3.32 E.00338
G1 X67.922 Y45.078 E.00314
; LINE_WIDTH: 0.210285
G1 X68.169 Y45.175 E.00362
G1 X67.913 Y45.001 F30000
; LINE_WIDTH: 0.456847
G1 F15000
G1 X69.228 Y45.747 E.05099
G1 X69.125 Y45.511 F30000
; LINE_WIDTH: 0.529089
G1 F12958.467
G1 X68.959 Y45.498 E.00659
; LINE_WIDTH: 0.55939
G1 F12198.197
G1 X68.749 Y45.48 E.00888
; LINE_WIDTH: 0.556535
G1 F12266.006
G1 X68.739 Y45.501 E.00098
; LINE_WIDTH: 0.514244
G1 F13366.604
G1 X68.729 Y45.522 E.0009
; LINE_WIDTH: 0.475723
G1 F14556.301
G1 X68.691 Y45.597 E.00297
; LINE_WIDTH: 0.440967
G1 F15000
G1 X68.653 Y45.672 E.00273
; LINE_WIDTH: 0.406211
G1 X68.615 Y45.747 E.00249
G1 X69.125 Y45.511 F30000
; LINE_WIDTH: 0.495084
G1 F13932.997
G1 X69.467 Y45.531 E.01263
; LINE_WIDTH: 0.446822
G1 F15000
G1 X70.156 Y45.552 E.02266
G1 X71.167 Y45.532 E.03331
; LINE_WIDTH: 0.493997
G1 F13966.587
G1 X71.509 Y45.511 E.01257
; LINE_WIDTH: 0.52813
G1 F12984.078
G1 X71.681 Y45.498 E.00683
; LINE_WIDTH: 0.554974
G1 F12303.407
G1 X71.844 Y45.485 E.00682
; LINE_WIDTH: 0.547638
G1 F12482.222
G1 X72.071 Y45.177 E.01575
G1 X74.393 Y43.259 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G3 X75.094 Y41.826 I2.357 J.265 E.05398
G1 X74.071 Y40.802 E.04801
G1 X73.772 Y41.002 E.01192
G1 X73.772 Y41.279 E.00918
G1 X74.547 Y40.503 E.03637
G1 X76.176 Y40.503 E.05401
G1 X73.995 Y40.185 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.120318
G1 F15000
G1 X73.91 Y40.315 E.00098
G1 X73.809 Y40.357 E.00069
G1 X73.627 Y40.611 F30000
; LINE_WIDTH: 0.114275
G1 F15000
G1 X73.456 Y40.725 E.0012
G1 X75.487 Y45.462 F30000
; LINE_WIDTH: 0.108048
G1 F15000
G1 X75.59 Y45.548 E.00071
; LINE_WIDTH: 0.138574
G1 X75.669 Y45.613 E.0008
; LINE_WIDTH: 0.170437
G1 X75.848 Y45.747 E.00232
G1 X75.99 Y45.725 F30000
; LINE_WIDTH: 0.128875
G1 F15000
G3 X75.63 Y45.651 I1.461 J-8.029 E.00258
G1 X77.66 Y45.73 F30000
; LINE_WIDTH: 0.172992
G1 F15000
G1 X77.873 Y45.678 E.00233
; LINE_WIDTH: 0.199694
G2 X77.986 Y45.644 I-.297 J-1.188 E.0015
; LINE_WIDTH: 0.236027
G1 X78.064 Y45.616 E.00131
; LINE_WIDTH: 0.260926
G1 X78.139 Y45.583 E.00146
; LINE_WIDTH: 0.29316
G2 X78.277 Y45.511 I-.901 J-1.876 E.00317
; LINE_WIDTH: 0.335323
G2 X78.733 Y45.079 I-.791 J-1.295 E.01508
G1 X78.744 Y45.064 E.00044
; LINE_WIDTH: 0.299065
G2 X78.851 Y44.875 I-2.644 J-1.618 E.00454
G1 X78.855 Y44.865 E.00021
; LINE_WIDTH: 0.247785
G2 X78.914 Y44.717 I-1.952 J-.858 E.00266
; LINE_WIDTH: 0.197137
G1 X79.009 Y44.389 E.0043
G1 X78.994 Y44.386 F30000
; LINE_WIDTH: 0.112342
G1 F15000
G3 X78.825 Y45.198 I-18.534 J-3.425 E.00469
G1 X78.994 Y42.72 F30000
; LINE_WIDTH: 0.112259
G1 F15000
G2 X78.93 Y42.392 I-8.057 J1.404 E.00188
G1 X78.916 Y42.459 F30000
; LINE_WIDTH: 0.167727
G1 F15000
G1 X79.016 Y42.599 E.00175
G1 X78.916 Y42.459 F30000
; LINE_WIDTH: 0.142579
G1 F15000
G1 X78.849 Y42.373 E.00088
; LINE_WIDTH: 0.109295
G1 X78.761 Y42.261 E.00077
; WIPE_START
G1 X78.849 Y42.373 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X82.666 Y43.747 Z1.2 F30000
G1 Z.8
G1 E.8 F1800
; LINE_WIDTH: 0.431335
G1 F15000
G1 X82.82 Y43.549 E.00794
G1 X82.822 Y40.747 E.08868
G1 X82.724 Y35.807 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G3 X82.871 Y35.692 I.473 J.453 E.00622
G1 X82.871 Y34.251 E.0478
G1 X82.327 Y33.707 E.02551
G1 X82.259 Y33.707 E.00227
G2 X82.124 Y33.503 I-.17 J-.034 E.00901
G1 X81.547 Y33.503 E.01913
G1 X78.736 Y36.314 E.13186
G3 X78.738 Y37.793 I-9.818 J.751 E.04912
G1 X81.547 Y40.603 E.13178
G1 X82.124 Y40.603 E.01913
G2 X82.258 Y40.399 I-.035 J-.169 E.00897
G1 X82.327 Y40.399 E.00231
G1 X82.871 Y39.855 E.02552
G1 X82.871 Y38.421 E.04759
G3 X82.721 Y38.298 I.309 J-.53 E.00645
G1 X82.822 Y33.358 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.428548
G1 F15000
G1 X82.821 Y30.555 E.08808
G2 X82.996 Y30.473 I-.304 J-.873 E.00612
; WIPE_START
G1 X82.821 Y30.555 E-.07382
G1 X82.821 Y32.361 E-.68618
; WIPE_END
G1 E-.04 F1800
G1 X79.009 Y29.717 Z1.2 F30000
G1 Z.8
G1 E.8 F1800
; LINE_WIDTH: 0.194687
G1 F15000
G2 X78.726 Y28.775 I-22.97 J6.394 E.01216
G1 X78.824 Y28.905 F30000
; LINE_WIDTH: 0.112353
G1 F15000
G3 X78.994 Y29.72 I-17.408 J4.061 E.00471
G1 X79.015 Y29.663 F30000
; LINE_WIDTH: 0.241104
G1 F15000
G2 X78.853 Y29.235 I-5.665 J1.904 E.0074
; LINE_WIDTH: 0.299649
G1 X78.852 Y29.234 E.00003
G2 X78.744 Y29.042 I-3.126 J1.636 E.00461
; LINE_WIDTH: 0.335378
G1 X78.733 Y29.026 E.00044
G2 X78.277 Y28.595 I-1.247 J.863 E.01508
; LINE_WIDTH: 0.293136
G2 X78.139 Y28.523 I-1.038 J1.803 E.00316
; LINE_WIDTH: 0.260948
G1 X78.064 Y28.49 E.00146
; LINE_WIDTH: 0.235886
G1 X77.704 Y28.359 E.00602
G1 X77.66 Y28.375 F30000
; LINE_WIDTH: 0.183517
G1 F15000
G3 X78.552 Y28.609 I-4.816 J20.155 E.01057
G1 X75.99 Y28.38 F30000
; LINE_WIDTH: 0.128809
G1 F15000
G2 X75.63 Y28.455 I1.435 J7.887 E.00257
G1 X75.669 Y28.493 F30000
; LINE_WIDTH: 0.170392
G1 F15000
G1 X75.848 Y28.358 E.00233
G1 X75.669 Y28.493 F30000
; LINE_WIDTH: 0.138772
G1 F15000
G1 X75.578 Y28.568 E.00092
; LINE_WIDTH: 0.112266
G1 X75.487 Y28.643 E.00067
G1 X72.071 Y28.929 F30000
; LINE_WIDTH: 0.547548
G1 F12484.441
G1 X71.844 Y28.621 E.01575
; LINE_WIDTH: 0.55496
G1 F12303.737
G1 X71.681 Y28.608 E.00682
; LINE_WIDTH: 0.528102
G1 F12984.82
G1 X71.509 Y28.594 E.00683
; LINE_WIDTH: 0.493999
G1 F13966.508
G1 X71.167 Y28.574 E.01257
; LINE_WIDTH: 0.446822
G1 F15000
G1 X70.156 Y28.554 E.03331
G1 X69.467 Y28.574 E.02266
; LINE_WIDTH: 0.495091
G1 F13932.786
G1 X69.125 Y28.595 E.01263
; LINE_WIDTH: 0.52911
G1 F12957.897
G1 X68.959 Y28.608 E.00659
; LINE_WIDTH: 0.559394
G1 F12198.117
G1 X68.749 Y28.626 E.00888
; LINE_WIDTH: 0.556536
G1 F12265.971
G1 X68.739 Y28.605 E.00098
; LINE_WIDTH: 0.514246
G1 F13366.564
G1 X68.729 Y28.584 E.0009
; LINE_WIDTH: 0.475722
G1 F14556.305
G1 X68.691 Y28.509 E.00297
; LINE_WIDTH: 0.44097
G1 F15000
G1 X68.653 Y28.433 E.00273
; LINE_WIDTH: 0.406217
G1 X68.615 Y28.358 E.00249
G1 X69.228 Y28.358 F30000
; LINE_WIDTH: 0.456849
G1 F15000
G1 X67.912 Y29.105 E.05103
G1 X67.922 Y29.028 F30000
; LINE_WIDTH: 0.197476
G1 F15000
G1 X67.684 Y29.103 E.00314
G3 X67.423 Y29.165 I-.914 J-3.261 E.00338
; LINE_WIDTH: 0.234647
G1 X67.408 Y29.168 E.00024
; LINE_WIDTH: 0.254033
G1 X67.306 Y29.184 E.00178
; LINE_WIDTH: 0.291519
G1 X67.188 Y29.201 E.00242
; LINE_WIDTH: 0.319203
G1 X67.016 Y29.217 E.00388
G1 X67.922 Y29.028 F30000
; LINE_WIDTH: 0.210292
G1 F15000
G1 X68.169 Y28.931 E.00362
G1 X65.071 Y28.586 F30000
; LINE_WIDTH: 0.112332
G1 F15000
G1 X64.977 Y28.515 E.00067
; LINE_WIDTH: 0.150672
G1 X64.757 Y28.358 E.00236
G1 X62.99 Y28.38 F30000
; LINE_WIDTH: 0.128808
G1 F15000
G2 X62.63 Y28.455 I1.433 J7.879 E.00257
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.170392
G1 F15000
G1 X62.848 Y28.358 E.00233
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.138772
G1 F15000
G1 X62.578 Y28.568 E.00092
; LINE_WIDTH: 0.112266
G1 X62.487 Y28.643 E.00067
G1 X61.681 Y29.314 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F15000
G1 X61.959 Y28.896 E.01542
G1 X62.085 Y28.773 E.00542
G1 X62 Y28.661 E.00432
G1 X62.022 Y28.547 E.00358
G1 X60.932 Y28.547 E.03351
G1 X60.888 Y28.875 E.01018
G1 X61.291 Y29.203 E.01595
G1 X61.395 Y29.34 E.00528
G1 X61.562 Y29.255 E.00574
G1 X61.627 Y29.287 E.00223
G1 X61.469 Y29.759 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114549
G1 F15000
G1 X61.558 Y29.907 E.00101
G1 X61.564 Y30.003 E.00056
G1 X61.627 Y31.471 F30000
; LINE_WIDTH: 0.146572
G1 F15000
G1 X61.759 Y31.663 E.00196
; LINE_WIDTH: 0.112301
G1 X61.828 Y31.758 E.00067
G1 X62.825 Y33.209 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.36489
G1 F15000
G3 X62.165 Y32.85 I1.767 J-4.03 E.01974
G1 X62.165 Y33.569 E.01887
G1 X62.405 Y33.278 E.00989
G1 X62.765 Y33.209 E.00961
G1 X66.117 Y33.123 F30000
; LINE_WIDTH: 0.537692
G1 F12733.147
G1 X66.341 Y32.875 E.01347
G1 X66.391 Y32.842 E.00244
G1 X66.391 Y31.926 E.03693
G1 X66.095 Y32.401 E.02257
G3 X65.215 Y33.123 I-2.634 J-2.314 E.04612
G1 X66.057 Y33.123 E.03397
G1 X66.349 Y33.559 F30000
; LINE_WIDTH: 0.41999
G1 F15000
G1 X66.582 Y33.239 E.01216
G1 X66.827 Y33.076 E.00906
G1 X66.827 Y31.61 E.04504
; LINE_WIDTH: 0.444248
G1 X66.803 Y31.367 E.00799
; LINE_WIDTH: 0.50396
G1 F13664.775
G1 X66.779 Y31.124 E.00918
G1 X66.789 Y30.227 E.03369
; LINE_WIDTH: 0.526811
G1 F13019.467
G1 X66.774 Y29.808 E.01654
G1 X66.69 Y29.781 E.0035
G1 X66.564 Y29.26 E.02114
G1 X66.553 Y29.135 E.00494
; LINE_WIDTH: 0.519658
G1 F13214.819
G1 X66.359 Y28.982 E.0096
; LINE_WIDTH: 0.472793
G1 F14655.508
G1 X66.165 Y28.829 E.00866
; LINE_WIDTH: 0.446864
G1 F15000
G1 X65.944 Y28.56 E.01147
G1 X65.548 Y28.56 E.01301
G3 X65.495 Y28.697 I-.11 J.036 E.00522
G1 X65.848 Y29.084 E.01725
; LINE_WIDTH: 0.472793
G1 F14655.508
G1 X65.971 Y29.242 E.00701
; LINE_WIDTH: 0.531298
G1 F12899.86
G1 X66.094 Y29.4 E.00797
G1 X66.299 Y30.029 E.02632
; LINE_WIDTH: 0.50189
G1 F13726.403
G1 X66.349 Y30.645 E.02313
G1 X66.291 Y31.131 E.01831
; LINE_WIDTH: 0.481663
G1 F14359.219
G1 X66.201 Y31.335 E.00795
; LINE_WIDTH: 0.422063
G1 F15000
G1 X66.112 Y31.539 E.00687
G1 X65.802 Y32.069 E.019
G3 X64.719 Y32.879 I-2.134 J-1.723 E.04221
; LINE_WIDTH: 0.43769
G1 X64.425 Y32.971 E.00991
; LINE_WIDTH: 0.488719
G1 F14131.932
G1 X64.131 Y33.063 E.01119
G3 X63.189 Y33.008 I-.32 J-2.616 E.03446
; LINE_WIDTH: 0.480905
G1 F14384.055
G1 X62.891 Y32.856 E.01193
; LINE_WIDTH: 0.420924
G1 F15000
G3 X62.223 Y32.467 I1.753 J-3.785 E.02383
G1 X61.937 Y32.163 E.01287
G1 X61.816 Y32.223 E.00416
G1 X61.816 Y35.662 E.1059
G1 X61.929 Y35.767 E.00476
G3 X62.49 Y33.688 I11.289 J1.931 E.06644
G1 X62.639 Y33.561 E.00603
; LINE_WIDTH: 0.437279
G1 X62.822 Y33.543 E.00593
; LINE_WIDTH: 0.471855
G1 F14687.54
G1 X63.006 Y33.525 E.00644
; LINE_WIDTH: 0.508334
G1 F13536.336
G1 X63.189 Y33.507 E.00699
G1 X64.086 Y33.522 E.03402
; LINE_WIDTH: 0.475295
G1 F14570.685
G1 X64.444 Y33.54 E.01263
; LINE_WIDTH: 0.423574
G1 F15000
G1 X64.802 Y33.559 E.01112
G1 X66.289 Y33.559 E.0461
G1 X66.65 Y33.915 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114438
G1 F15000
G1 X66.763 Y33.747 E.00118
G1 X67.016 Y33.491 F30000
; LINE_WIDTH: 0.115982
G1 F15000
G1 X67.199 Y33.37 E.00131
; WIPE_START
G1 X67.016 Y33.491 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X73.456 Y33.381 Z1.2 F30000
G1 Z.8
G1 E.8 F1800
; LINE_WIDTH: 0.114216
G1 F15000
G1 X73.627 Y33.495 E.0012
G1 X73.808 Y33.747 F30000
; LINE_WIDTH: 0.12039
G1 F15000
G1 X73.91 Y33.791 E.0007
G1 X73.995 Y33.921 E.00098
G1 X76.176 Y33.603 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X74.547 Y33.603 E.05401
G1 X73.772 Y32.827 E.03637
G1 X73.772 Y33.104 E.00918
G1 X74.071 Y33.304 E.01192
G1 X75.094 Y32.28 E.04802
G3 X74.393 Y30.847 I1.752 J-1.746 E.0539
; WIPE_START
G1 X74.606 Y31.603 E-.29847
G1 X75.094 Y32.28 E-.31733
G1 X74.826 Y32.549 E-.1442
; WIPE_END
G1 E-.04 F1800
G1 X78.76 Y31.845 Z1.2 F30000
G1 Z.8
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.11234
G1 F15000
G1 X78.834 Y31.752 E.00067
; LINE_WIDTH: 0.138863
G1 X78.907 Y31.66 E.00092
; LINE_WIDTH: 0.165128
G1 X79.016 Y31.507 E.00187
G1 X78.994 Y31.386 F30000
; LINE_WIDTH: 0.112293
G1 F15000
G3 X78.929 Y31.715 I-7.198 J-1.249 E.00189
; WIPE_START
G1 X78.994 Y31.386 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X73.008 Y36.122 Z1.2 F30000
G1 X67.188 Y40.726 Z1.2
G1 Z.8
G1 E.8 F1800
; LINE_WIDTH: 0.114171
G1 F15000
G1 X67.016 Y40.612 E.0012
G1 X66.763 Y40.358 F30000
; LINE_WIDTH: 0.114444
G1 F15000
G1 X66.65 Y40.19 E.00118
G1 X66.827 Y41.026 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F15000
G1 X66.524 Y40.807 E.0115
G1 X66.349 Y40.547 E.00963
G1 X64.574 Y40.547 E.05453
; LINE_WIDTH: 0.437298
G1 X64.126 Y40.564 E.01441
; LINE_WIDTH: 0.461274
G3 X62.964 Y40.547 I-.482 J-6.67 E.03968
; LINE_WIDTH: 0.41999
G1 X62.574 Y40.521 E.012
G1 X62.49 Y40.418 E.0041
G1 X62.207 Y39.563 E.02765
; LINE_WIDTH: 0.440186
G1 X62.153 Y39.439 E.00441
; LINE_WIDTH: 0.480578
G1 F14394.801
G1 X62.098 Y39.314 E.00486
; LINE_WIDTH: 0.52097
G1 F13178.538
G1 X62.044 Y39.189 E.0053
; LINE_WIDTH: 0.561362
G1 F12151.794
G1 X61.99 Y39.064 E.00575
; LINE_WIDTH: 0.601754
G1 F11273.474
G1 X61.936 Y38.939 E.0062
G1 X61.912 Y39.072 E.00615
; LINE_WIDTH: 0.561362
G1 F12151.794
G1 X61.888 Y39.205 E.0057
; LINE_WIDTH: 0.52097
G1 F13178.538
G1 X61.864 Y39.338 E.00526
; LINE_WIDTH: 0.480578
G1 F14394.801
G1 X61.84 Y39.47 E.00482
; LINE_WIDTH: 0.42069
G1 F15000
G1 X61.816 Y39.603 E.00416
G1 X61.816 Y41.883 E.07017
G1 X61.941 Y41.946 E.00431
G1 X62.255 Y41.612 E.01412
G3 X63.028 Y41.189 I1.545 J1.908 E.02729
; LINE_WIDTH: 0.437573
G1 X63.326 Y41.11 E.0099
; LINE_WIDTH: 0.48594
G1 F14220.584
G1 X63.624 Y41.032 E.01112
G1 X64.119 Y41.037 E.01788
; LINE_WIDTH: 0.478483
G1 F14464.056
G1 X64.522 Y41.176 E.01512
; LINE_WIDTH: 0.423721
G1 F15000
G1 X64.924 Y41.315 E.01322
G3 X66.128 Y42.605 I-1.099 J2.232 E.05595
; LINE_WIDTH: 0.441235
G1 X66.229 Y42.896 E.01
; LINE_WIDTH: 0.493216
G1 F13990.809
G1 X66.331 Y43.187 E.01131
G3 X66.29 Y44.131 I-2.904 J.346 E.03485
; LINE_WIDTH: 0.52144
G1 F13165.594
G1 X66.103 Y44.676 E.02246
; LINE_WIDTH: 0.51748
G1 F13275.455
G1 X65.94 Y44.897 E.01062
; LINE_WIDTH: 0.46776
G1 F14829.111
G1 X65.777 Y45.118 E.00951
; LINE_WIDTH: 0.44218
G1 F15000
G1 X65.489 Y45.394 E.01298
G1 X65.558 Y45.481 E.00361
G1 X65.551 Y45.548 E.00217
G1 X65.93 Y45.548 E.01233
; LINE_WIDTH: 0.459018
G1 X66.153 Y45.313 E.01097
; LINE_WIDTH: 0.493073
G1 F13995.257
G1 X66.376 Y45.079 E.01187
; LINE_WIDTH: 0.513644
G1 F13383.638
G1 X66.554 Y44.966 E.00807
G1 X66.639 Y44.441 E.02041
G1 X66.694 Y44.326 E.00489
G1 X66.778 Y44.3 E.0034
; LINE_WIDTH: 0.500749
G1 F13760.61
G2 X66.785 Y43.126 I-15.606 J-.678 E.04382
; LINE_WIDTH: 0.483725
G1 F14292.034
G1 X66.806 Y42.818 E.01107
; LINE_WIDTH: 0.423768
G1 F15000
G1 X66.827 Y42.511 E.00956
G1 X66.827 Y41.086 E.04422
G1 X66.393 Y41.259 F30000
; LINE_WIDTH: 0.537768
G1 F12731.2
G1 X66.162 Y41.051 E.01252
G1 X66.116 Y40.984 E.00327
G1 X65.226 Y40.984 E.03589
G1 X65.62 Y41.238 E.01889
G3 X66.393 Y42.165 I-2.168 J2.594 E.04893
G1 X66.393 Y41.319 E.03413
G1 X62.829 Y40.893 F30000
; LINE_WIDTH: 0.35873
G1 F15000
G1 X62.475 Y40.857 E.00917
G1 X62.4 Y40.821 E.00214
G1 X62.162 Y40.528 E.00969
G1 X62.162 Y41.255 E.01871
G3 X62.774 Y40.918 I1.386 J1.79 E.01806
G1 X61.888 Y38.465 F30000
; LINE_WIDTH: 0.58298
G1 F11665.371
G1 X61.904 Y38.661 E.00862
; LINE_WIDTH: 0.61826
G1 F10950.047
G1 X61.919 Y38.856 E.00918
; WIPE_START
G1 X61.904 Y38.661 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X58.023 Y32.088 Z1.2 F30000
G1 X57.822 Y31.747 Z1.2
G1 Z.8
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.43172
G1 F15000
G1 X57.822 Y28.747 E.09505
; LINE_WIDTH: 0.470635
G1 F14729.449
G1 X57.855 Y28.586 E.00573
G1 X57.935 Y28.57 E.00287
; LINE_WIDTH: 0.448395
G1 F15000
G1 X58.016 Y28.553 E.00272
; LINE_WIDTH: 0.432211
G3 X59.853 Y28.553 I.913 J71.856 E.05828
G1 X60.042 Y28.558 E.00598
; LINE_WIDTH: 0.473565
G1 F14629.24
G3 X60.528 Y28.612 I-.292 J4.895 E.01717
; CHANGE_LAYER
; Z_HEIGHT: 1
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F14629.24
G1 X60.042 Y28.558 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 5/40
; update layer progress
M73 L5
M991 S0 P4 ;notify layer change
G17
G3 Z1.2 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X70.616 Y41.645
G1 Z1
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X70.133 Y41.649 E.01601
G3 X70.159 Y32.454 I.195 J-4.597 E.46747
G3 X70.636 Y32.461 I.172 J4.369 E.01581
G3 X70.676 Y41.64 I-.308 J4.591 E.45773
G1 X70.451 Y41.255 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.149 Y41.258 E.00926
G3 X70.174 Y32.846 I.178 J-4.205 E.39614
G3 X70.609 Y32.853 I.156 J3.983 E.01336
G3 X70.609 Y41.252 I-.282 J4.2 E.38901
G1 X70.511 Y41.254 E.00302
; WIPE_START
M204 S10000
G1 X70.149 Y41.258 E-.1373
G1 X69.691 Y41.216 E-.17467
G1 X69.241 Y41.122 E-.17473
G1 X69.021 Y41.057 E-.08743
G1 X68.592 Y40.891 E-.17471
G1 X68.566 Y40.878 E-.01117
; WIPE_END
G1 E-.04 F1800
G1 X67.698 Y33.295 Z1.4 F30000
G1 X67.267 Y29.532 Z1.4
G1 Z1
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X68.24 Y29.224 E.03383
G3 X70.16 Y28.952 I2.225 J8.803 E.06444
G3 X73.424 Y29.547 I.103 J8.692 E.11074
G1 X73.424 Y33.113 E.11828
G1 X72.35 Y32.595 E.03955
G2 X68.496 Y32.508 I-2.03 J4.52 E.13134
G2 X67.22 Y33.113 I6.105 J14.54 E.04686
G1 X67.22 Y29.557 E.11795
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.813 J7.836 E.08027
G3 X73.032 Y29.83 I.131 J7.916 E.08977
G1 X73.032 Y32.488 E.08168
G2 X71.845 Y31.987 I-3.629 J6.936 E.03964
G2 X67.612 Y32.488 I-1.517 J5.308 E.13447
G1 X67.612 Y29.89 E.07983
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.29779
G1 X68.942 Y29.467 E-.23437
G1 X69.536 Y29.384 E-.22785
; WIPE_END
G1 E-.04 F1800
G1 X72.602 Y36.373 Z1.4 F30000
G1 X74.262 Y40.155 Z1.4
G1 Z1
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X74.78 Y39.081 E.03955
G2 X74.866 Y35.227 I-4.52 J-2.03 E.13134
G2 X74.262 Y33.951 I-14.521 J6.096 E.04686
G1 X77.827 Y33.951 E.11828
G3 X78.345 Y35.923 I-8.927 J3.395 E.06775
G3 X77.828 Y40.155 I-8.624 J1.094 E.1429
G1 X74.322 Y40.155 E.11629
G1 X74.886 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X75.388 Y38.576 I-6.941 J-3.631 E.03964
G2 X74.886 Y34.343 I-5.307 J-1.517 E.13447
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.316 J2.71 E.17009
G1 X74.946 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X75.23 Y39.025 E-.30058
G1 X75.388 Y38.576 E-.18073
G1 X75.546 Y37.882 E-.27062
G1 X75.549 Y37.86 E-.00807
; WIPE_END
G1 E-.04 F1800
G1 X78.701 Y30.909 Z1.4 F30000
G1 X78.918 Y30.43 Z1.4
G1 Z1
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X78.912 Y30.46 E.00103
G3 X76.682 Y28.455 I-2.1 J.092 E.32726
G1 X76.85 Y28.451 E.00559
G3 X78.864 Y30.094 I-.038 J2.101 E.09291
G1 X78.909 Y30.37 E.00931
G1 X78.529 Y30.506 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.508 Y30.778 E.00839
G3 X76.708 Y28.846 I-1.695 J-.225 E.23738
G1 X76.844 Y28.843 E.00416
G3 X78.52 Y30.447 I-.03 J1.709 E.07834
; WIPE_START
M204 S10000
G1 X78.508 Y30.778 E-.12594
G1 X78.45 Y31.074 E-.11459
M73 P53 R7
G1 X78.398 Y31.216 E-.05751
G1 X78.257 Y31.483 E-.11485
G1 X78.07 Y31.721 E-.1149
G1 X77.845 Y31.923 E-.11486
G1 X77.581 Y32.083 E-.11735
; WIPE_END
G1 E-.04 F1800
G1 X75.773 Y39.499 Z1.4 F30000
G1 X74.733 Y43.769 Z1.4
G1 Z1
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X74.719 Y43.739 E.00107
G3 X76.682 Y41.455 I2.093 J-.187 E.11138
G1 X76.85 Y41.451 E.00559
G3 X74.785 Y44.106 I-.038 J2.101 E.30868
G1 X74.742 Y43.828 E.00935
G1 X75.118 Y43.666 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.111 Y43.401 E.00814
G3 X76.708 Y41.846 I1.703 J.152 E.07461
G1 X76.844 Y41.843 E.00416
G3 X75.113 Y43.725 I-.03 J1.709 E.24134
; WIPE_START
M204 S10000
G1 X75.111 Y43.401 E-.12308
G1 X75.171 Y43.104 E-.11519
G1 X75.276 Y42.821 E-.11481
G1 X75.347 Y42.687 E-.05755
G1 X75.522 Y42.441 E-.11488
G1 X75.738 Y42.229 E-.11484
G1 X75.988 Y42.059 E-.1149
G1 X76 Y42.054 E-.00474
; WIPE_END
G1 E-.04 F1800
G1 X68.423 Y41.138 Z1.4 F30000
G1 X67.22 Y40.993 Z1.4
G1 Z1
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X68.293 Y41.511 E.03955
G2 X72.147 Y41.598 I2.029 J-4.52 E.13134
G2 X73.424 Y40.993 I-6.096 J-14.521 E.04686
G1 X73.424 Y44.559 E.11828
G3 X71.452 Y45.076 I-3.395 J-8.927 E.06775
G3 X67.22 Y44.559 I-1.107 J-8.521 E.14293
G1 X67.22 Y41.053 E.11629
G1 X67.612 Y41.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X68.798 Y42.119 I3.666 J-7.023 E.03963
G2 X73.032 Y41.617 I1.518 J-5.307 E.13448
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.316 E.17009
G1 X67.612 Y41.677 E.07984
; WIPE_START
M204 S10000
G1 X68.325 Y41.951 E-.29016
G1 X68.798 Y42.119 E-.19103
G1 X69.493 Y42.278 E-.27071
G1 X69.514 Y42.28 E-.00811
; WIPE_END
G1 E-.04 F1800
G1 X65.904 Y43.818 Z1.4 F30000
G1 Z1
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X65.894 Y43.847 E.00102
G3 X63.682 Y41.455 I-2.081 J-.295 E.31439
G1 X63.85 Y41.451 E.00559
G3 X65.912 Y43.46 I-.038 J2.101 E.1052
G1 X65.906 Y43.758 E.00989
G1 X65.522 Y43.631 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.506 Y43.794 E.00501
G3 X63.708 Y41.846 I-1.693 J-.241 E.23689
G1 X63.844 Y41.843 E.00416
G3 X65.522 Y43.478 I-.03 J1.709 E.07929
G1 X65.522 Y43.571 E.00288
; WIPE_START
M204 S10000
G1 X65.506 Y43.794 E-.08466
G1 X65.45 Y44.074 E-.10864
G1 X65.398 Y44.216 E-.05751
G1 X65.257 Y44.483 E-.11485
G1 X65.07 Y44.721 E-.11487
G1 X64.845 Y44.923 E-.11488
G1 X64.573 Y45.088 E-.12087
G1 X64.466 Y45.13 E-.04371
; WIPE_END
G1 E-.04 F1800
G1 X62.801 Y40.107 Z1.4 F30000
G1 Z1
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X62.492 Y39.135 E.03384
G3 X62.299 Y38.183 I9.252 J-2.375 E.03223
G3 X62.816 Y33.951 I8.521 J-1.107 E.14293
G1 X66.377 Y33.951 E.11812
G1 X65.853 Y35.049 E.04037
G2 X65.787 Y38.903 I4.524 J2.005 E.13132
G2 X66.381 Y40.155 I14.228 J-5.985 E.04599
G1 X62.826 Y40.155 E.11796
G1 X63.099 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.316 J-2.71 E.17009
G1 X65.755 Y34.343 E.08163
G2 X65.256 Y35.529 I7.074 J3.677 E.03959
G2 X65.757 Y39.763 I5.307 J1.518 E.13449
G1 X63.159 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X62.871 Y39.034 E-.29779
G1 X62.736 Y38.433 E-.23426
G1 X62.652 Y37.839 E-.22796
; WIPE_END
G1 E-.04 F1800
G1 X65.6 Y31.67 Z1.4 F30000
G1 Z1
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X65.579 Y31.692 E.00103
G3 X63.682 Y28.455 I-1.766 J-1.14 E.28425
G1 X63.85 Y28.451 E.00559
G3 X65.751 Y31.365 I-.038 J2.101 E.13592
G1 X65.627 Y31.616 E.0093
G1 X65.261 Y31.475 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.251 Y31.479 E.00034
G3 X63.708 Y28.846 I-1.437 J-.926 E.21424
G1 X63.844 Y28.843 E.00416
G3 X65.391 Y31.213 I-.03 J1.709 E.10242
G1 X65.287 Y31.422 E.00715
; WIPE_START
M204 S10000
G1 X65.251 Y31.479 E-.02605
G1 X65.07 Y31.721 E-.11468
G1 X64.845 Y31.923 E-.11485
G1 X64.573 Y32.088 E-.12087
G1 X64.307 Y32.193 E-.10887
G1 X64.16 Y32.229 E-.05749
G1 X63.859 Y32.263 E-.11483
G1 X63.591 Y32.245 E-.10236
; WIPE_END
G1 E-.04 F1800
G1 X60.659 Y39.292 Z1.4 F30000
G1 X58.22 Y45.155 Z1.4
G1 Z1
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.019 J-1.606 E.08238
G1 X61.424 Y37.897 E.18814
G2 X61.424 Y36.214 I-.602 J-.841 E.0652
G1 X61.424 Y30.537 E.18832
G2 X59.837 Y28.951 I-1.606 J.019 E.08238
G1 X58.22 Y28.951 E.05367
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12592
G1 X66.476 Y28.155 E.30029
G1 X66.589 Y28.285 E.00572
G2 X68.161 Y28.155 I.732 J-.719 E.05966
G1 X77.81 Y28.155 E.32008
G3 X79.22 Y29.564 I.008 J1.401 E.07355
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.944 Y30.175 I.191 J1.788 E.01734
G3 X83.22 Y30.569 I-.133 J.386 E.01703
G1 X83.22 Y36.214 E.18727
G2 X83.22 Y37.896 I.604 J.841 E.0651
G1 X83.22 Y43.537 E.18713
G3 X82.806 Y43.951 I-.402 J.012 E.02174
G1 X82.424 Y43.951 E.01267
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.11911
G3 X77.81 Y45.951 I-1.401 J.008 E.07356
G1 X68.161 Y45.951 E.32008
G2 X66.476 Y45.951 I-.842 J.605 E.06522
G1 X57.424 Y45.951 E.30029
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.009 J-1.213 E.05802
G1 X61.032 Y39.109 E.13672
G1 X61.032 Y38.709 E.01229
G1 F11423.02
G1 X61.032 Y38.309 E.01229
G1 F4751.51
G1 X61.032 Y37.909 E.01229
G1 F960
G1 X61.032 Y37.658 E.00772
G1 F1080
G2 X61.032 Y36.447 I-.206 J-.606 E.04885
G1 F3193.943
G1 X61.032 Y36.198 E.00766
G1 F8923.128
G1 X61.032 Y35.798 E.01229
G1 F12000
G1 X61.032 Y35.398 E.01229
G1 X61.032 Y30.547 E.14903
G2 X59.827 Y29.343 I-1.213 J.009 E.05802
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X65.266 Y27.763 E.25302
G1 X65.666 Y27.763 E.01229
G1 F11828.306
G1 X66.066 Y27.763 E.01229
G1 F5014.153
G1 X66.466 Y27.763 E.01229
G1 F1080
G1 X66.716 Y27.763 E.00767
G1 X66.722 Y27.785 E.00069
G2 X67.927 Y27.763 I.599 J-.232 E.0481
G1 F3195.444
G1 X68.176 Y27.763 E.00766
G1 F8925.637
G1 X68.576 Y27.763 E.01229
G1 F12000
G1 X68.976 Y27.763 E.01229
G1 X77.817 Y27.763 E.27166
G3 X79.612 Y29.557 I.001 J1.793 E.08661
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.904 Y29.767 I.392 J8.324 E.02682
G3 X83.612 Y30.558 I-.098 J.8 E.0356
G1 X83.612 Y34.999 E.13645
G1 X83.612 Y35.399 E.01229
G1 F11828.306
G1 X83.612 Y35.799 E.01229
G1 F5014.153
G1 X83.612 Y36.199 E.01229
M73 P53 R6
G1 F1080
G1 X83.612 Y36.446 E.0076
G2 X83.612 Y37.664 I.214 J.609 E.04889
G1 F3121.443
G1 X83.612 Y37.907 E.00745
G1 F8801.668
G1 X83.612 Y38.307 E.01229
G1 F12000
G1 X83.612 Y38.707 E.01229
G1 X83.612 Y43.547 E.14874
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.09851
G3 X77.817 Y46.343 I-1.793 J.001 E.08661
G1 X69.376 Y46.343 E.25937
G1 X68.976 Y46.343 E.01229
G1 F11828.306
G1 X68.576 Y46.343 E.01229
G1 F5014.153
G1 X68.176 Y46.343 E.01229
G1 F1080
G1 X67.927 Y46.343 E.00766
G2 X66.716 Y46.343 I-.606 J.206 E.04884
G1 F3198.126
G1 X66.466 Y46.343 E.00767
G1 F8930.119
G1 X66.066 Y46.343 E.01229
G1 F12000
G1 X65.666 Y46.343 E.01229
G1 X57.032 Y46.343 E.26531
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46248
G1 X60.073 Y44.737 E-.09404
G1 X60.314 Y44.659 E-.09613
G1 X60.533 Y44.532 E-.09617
G1 X60.555 Y44.512 E-.01119
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z1.4 F30000
G1 Z1
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.43172
G1 F15000
G1 X57.822 Y42.358 E.09505
G1 X57.822 Y45.358 F30000
; LINE_WIDTH: 0.470633
G1 F14729.502
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 F15000
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432212
G2 X59.853 Y45.553 I.913 J-71.999 E.05828
G1 X60.042 Y45.547 E.00598
; LINE_WIDTH: 0.473562
G1 F14629.317
G2 X60.528 Y45.494 I-.291 J-4.888 E.01717
G1 X61.676 Y44.829 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F15000
G1 X61.55 Y44.849 E.00392
G1 X61.385 Y44.759 E.00578
G1 X61.139 Y45.051 E.01173
G1 X60.888 Y45.225 E.00938
G1 X60.932 Y45.559 E.01034
G1 X62.018 Y45.559 E.03336
G1 X61.993 Y45.437 E.00381
G3 X62.08 Y45.328 I.405 J.233 E.00431
G1 X61.714 Y44.875 E.01789
G1 X61.469 Y44.347 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114509
G1 F15000
G2 X61.559 Y44.17 I-.431 J-.33 E.00116
G1 X61.564 Y44.102 E.0004
G1 X61.627 Y42.635 F30000
; LINE_WIDTH: 0.14658
G1 F15000
G1 X61.758 Y42.443 E.00196
; LINE_WIDTH: 0.1123
G1 X61.828 Y42.347 E.00067
G1 X62.487 Y45.462 F30000
; LINE_WIDTH: 0.108052
G1 F15000
G1 X62.59 Y45.548 E.00071
; LINE_WIDTH: 0.138563
G1 X62.669 Y45.613 E.0008
; LINE_WIDTH: 0.17043
G1 X62.848 Y45.747 E.00232
G1 X62.99 Y45.725 F30000
; LINE_WIDTH: 0.128858
G1 F15000
G3 X62.63 Y45.652 I1.495 J-8.208 E.00257
G1 X64.757 Y45.747 F30000
; LINE_WIDTH: 0.154339
G1 F15000
G1 X64.955 Y45.607 E.0022
; LINE_WIDTH: 0.113558
G1 X65.043 Y45.542 E.00064
; LINE_WIDTH: 0.0974448
G1 X65.071 Y45.52 E.00016
G1 X66.454 Y44.867 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.5523
G1 F12367.977
G2 X66.455 Y44.974 I-.027 J.054 E.01023
G1 X66.827 Y41.026 F30000
; LINE_WIDTH: 0.41999
G1 F15000
G1 X66.524 Y40.807 E.01149
G1 X66.349 Y40.547 E.00964
G1 X64.574 Y40.547 E.05454
; LINE_WIDTH: 0.437295
G1 X64.126 Y40.564 E.01441
; LINE_WIDTH: 0.484297
G1 F14273.53
G3 X63.083 Y40.586 I-.869 J-16.687 E.03752
; LINE_WIDTH: 0.478543
G1 F14462.062
G1 X62.829 Y40.554 E.00911
; LINE_WIDTH: 0.420916
G1 F15000
G1 X62.574 Y40.521 E.00791
G1 X62.489 Y40.414 E.00422
G1 X62.187 Y39.438 E.03146
G1 X62.061 Y39.495 E.00428
G1 X61.816 Y39.348 E.0088
G1 X61.816 Y41.882 E.07807
G1 X61.937 Y41.943 E.00416
G1 X62.254 Y41.612 E.01414
G1 X62.624 Y41.365 E.01369
; LINE_WIDTH: 0.439508
G1 X62.903 Y41.234 E.00996
; LINE_WIDTH: 0.489895
G1 F14094.775
G1 X63.182 Y41.102 E.01122
G3 X64.118 Y41.037 I.66 J2.699 E.03436
; LINE_WIDTH: 0.478453
G1 F14465.051
G1 X64.521 Y41.176 E.01513
; LINE_WIDTH: 0.423721
G1 F15000
G1 X64.924 Y41.315 E.01323
G3 X66.128 Y42.604 I-1.099 J2.232 E.05594
; LINE_WIDTH: 0.441235
G1 X66.229 Y42.895 E.01001
; LINE_WIDTH: 0.492563
G1 F14011.117
G1 X66.331 Y43.187 E.0113
G3 X66.286 Y44.133 I-2.762 J.342 E.03489
; LINE_WIDTH: 0.477598
G1 F14493.504
G1 X66.162 Y44.415 E.01091
; LINE_WIDTH: 0.421513
G1 F15000
G1 X66.038 Y44.697 E.0095
G1 X65.769 Y45.11 E.0152
G1 X65.474 Y45.394 E.01263
G1 X65.548 Y45.487 E.00369
G1 X65.541 Y45.559 E.00222
G1 X66.31 Y45.559 E.02373
G1 X66.589 Y45.337 E.01101
G1 X66.952 Y45.178 E.01221
G1 X67.226 Y45.131 E.00857
G1 X67.244 Y44.978 E.00475
G1 X66.896 Y44.853 E.01142
G1 X66.827 Y44.708 E.00495
; LINE_WIDTH: 0.4445
G1 X66.803 Y44.422 E.00937
; LINE_WIDTH: 0.504159
G1 F13658.87
G1 X66.778 Y44.137 E.01077
G1 X66.789 Y43.228 E.03418
; LINE_WIDTH: 0.47774
G1 F14488.755
G1 X66.808 Y42.869 E.01272
; LINE_WIDTH: 0.423866
G1 F15000
G1 X66.827 Y42.51 E.01115
G1 X66.827 Y41.086 E.04422
G1 X66.393 Y41.259 F30000
; LINE_WIDTH: 0.537773
G1 F12731.07
G1 X66.162 Y41.051 E.01252
G1 X66.116 Y40.984 E.00327
G1 X65.226 Y40.984 E.03589
G1 X65.62 Y41.239 E.01889
G3 X66.393 Y42.165 I-2.172 J2.597 E.04892
G1 X66.393 Y41.319 E.03412
G1 X62.875 Y40.893 F30000
; LINE_WIDTH: 0.35877
G1 F15000
G1 X62.493 Y40.864 E.00986
G1 X62.4 Y40.821 E.00264
G1 X62.162 Y40.522 E.00982
G1 X62.162 Y41.255 E.01887
G3 X62.819 Y40.916 I1.225 J1.563 E.01914
G1 X62.198 Y38.802 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.547465
G1 F12486.509
G1 X61.89 Y38.575 E.01574
; LINE_WIDTH: 0.554959
G1 F12303.768
G1 X61.877 Y38.412 E.00681
; LINE_WIDTH: 0.517897
G1 F13263.81
G1 X61.854 Y38.094 E.01233
; LINE_WIDTH: 0.458822
G1 F15000
G2 X62.034 Y37.559 I-10.435 J-3.795 E.01914
G1 X61.835 Y36.332 F30000
; LINE_WIDTH: 0.509112
G1 F13513.758
G1 X61.866 Y35.83 E.01912
; LINE_WIDTH: 0.545922
G1 F12524.805
G1 X61.89 Y35.531 E.0123
G1 X62.198 Y35.303 E.01569
G1 X61.828 Y31.758 F30000
; LINE_WIDTH: 0.0974301
G1 F15000
G1 X61.806 Y31.731 E.00015
; LINE_WIDTH: 0.112938
G1 X61.745 Y31.644 E.0006
; LINE_WIDTH: 0.147691
G3 X61.646 Y31.387 I.272 J-.252 E.00241
G1 X61.564 Y30.003 F30000
; LINE_WIDTH: 0.114505
G1 F15000
G1 X61.559 Y29.936 E.00039
G2 X61.469 Y29.759 I-.52 J.152 E.00116
G1 X61.67 Y29.307 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F15000
G1 X61.803 Y29.089 E.00784
G1 X62.091 Y28.779 E.013
G1 X62.001 Y28.664 E.00448
G1 X62.023 Y28.547 E.00367
G1 X60.932 Y28.547 E.03353
G1 X60.888 Y28.881 E.01034
G1 X61.209 Y29.13 E.0125
G1 X61.385 Y29.346 E.00856
G1 X61.568 Y29.254 E.00629
G1 X61.616 Y29.279 E.00168
G1 X62.487 Y28.643 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112308
G1 F15000
G1 X62.578 Y28.568 E.00067
; LINE_WIDTH: 0.138804
G1 X62.669 Y28.493 E.00092
; LINE_WIDTH: 0.170394
G1 X62.848 Y28.358 E.00233
G1 X62.99 Y28.38 F30000
; LINE_WIDTH: 0.128822
G1 F15000
G2 X62.63 Y28.454 I1.597 J8.737 E.00257
G1 X60.528 Y28.612 F30000
; LINE_WIDTH: 0.473572
G1 F14628.991
G2 X60.042 Y28.558 I-.778 J4.842 E.01717
; LINE_WIDTH: 0.432211
G1 F15000
G1 X59.853 Y28.553 E.00599
G2 X58.016 Y28.553 I-.924 J71.927 E.05828
; LINE_WIDTH: 0.448395
G1 X57.935 Y28.57 E.00272
; LINE_WIDTH: 0.470635
G1 F14729.449
G1 X57.855 Y28.586 E.00287
G1 X57.822 Y28.747 E.00573
; LINE_WIDTH: 0.43172
G1 F15000
G1 X57.822 Y31.747 E.09505
; WIPE_START
G1 X57.822 Y29.747 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X64.757 Y28.358 Z1.4 F30000
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.150642
G1 F15000
G1 X64.976 Y28.515 E.00236
; LINE_WIDTH: 0.112336
G1 X65.071 Y28.586 E.00067
G1 X66.155 Y28.911 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.413975
G1 F15000
G1 X66.21 Y28.968 E.00241
; LINE_WIDTH: 0.455685
G1 X66.266 Y29.026 E.00269
; LINE_WIDTH: 0.497395
G1 F13862.149
G1 X66.321 Y29.084 E.00296
; LINE_WIDTH: 0.539105
G1 F12696.877
G1 X66.376 Y29.142 E.00323
G1 X66.827 Y33.08 F30000
; LINE_WIDTH: 0.41999
G1 F15000
G1 X66.827 Y31.838 E.03817
; LINE_WIDTH: 0.439193
G1 X66.808 Y31.53 E.00995
; LINE_WIDTH: 0.491559
G1 F14042.485
G3 X66.785 Y30.126 I29.01 J-1.184 E.05136
; LINE_WIDTH: 0.483725
G1 F14292.034
G1 X66.806 Y29.818 E.01107
; LINE_WIDTH: 0.421547
G1 F15000
G3 X66.862 Y29.289 I3.046 J.056 E.01644
G1 X66.959 Y29.218 E.00368
G1 X67.245 Y29.128 E.00925
G1 X67.226 Y28.975 E.00474
G1 X66.817 Y28.892 E.0129
G1 X66.417 Y28.658 E.01428
G1 X66.31 Y28.547 E.00476
G1 X65.538 Y28.547 E.02382
G1 X65.543 Y28.612 E.002
G1 X65.477 Y28.698 E.00334
G1 X65.869 Y29.135 E.01809
G1 X66.128 Y29.604 E.01655
; LINE_WIDTH: 0.441235
G1 X66.229 Y29.895 E.01001
; LINE_WIDTH: 0.492563
G1 F14011.114
G1 X66.331 Y30.187 E.0113
G3 X66.286 Y31.133 I-2.763 J.342 E.03489
; LINE_WIDTH: 0.477598
G1 F14493.504
G1 X66.162 Y31.415 E.01091
; LINE_WIDTH: 0.422784
G1 F15000
G3 X64.719 Y32.88 I-2.412 J-.934 E.06545
; LINE_WIDTH: 0.437693
G1 X64.425 Y32.971 E.00991
; LINE_WIDTH: 0.488684
G1 F14133.04
G1 X64.131 Y33.063 E.01119
G3 X63.191 Y33.008 I-.32 J-2.611 E.03437
; LINE_WIDTH: 0.480815
G1 F14387.011
G1 X62.893 Y32.856 E.01195
; LINE_WIDTH: 0.421223
G1 F15000
G3 X62.218 Y32.463 I1.659 J-3.616 E.02411
G1 X61.945 Y32.164 E.01248
G1 X61.864 Y32.227 E.00316
G1 X61.816 Y32.221 E.0015
G1 X61.816 Y34.759 E.07823
G1 X62.058 Y34.612 E.00874
G1 X62.178 Y34.664 E.00402
G1 X62.487 Y33.69 E.0315
G1 X62.635 Y33.561 E.00605
; LINE_WIDTH: 0.437239
G1 X62.821 Y33.543 E.00599
; LINE_WIDTH: 0.471735
G1 F14691.65
G1 X63.006 Y33.525 E.00651
; LINE_WIDTH: 0.508196
G1 F13540.351
G1 X63.192 Y33.507 E.00706
G1 X64.086 Y33.522 E.03392
; LINE_WIDTH: 0.475295
G1 F14570.685
G1 X64.444 Y33.54 E.01263
; LINE_WIDTH: 0.4226
G1 F15000
G1 X64.802 Y33.559 E.01109
G1 X66.345 Y33.559 E.04774
G1 X66.569 Y33.252 E.01174
G1 X66.778 Y33.113 E.00776
G1 X66.113 Y33.124 F30000
; LINE_WIDTH: 0.537568
G1 F12736.337
G1 X66.327 Y32.888 E.01282
G1 X66.391 Y32.846 E.00309
G1 X66.388 Y31.974 E.03515
G3 X65.212 Y33.124 I-2.546 J-1.426 E.0672
G1 X66.053 Y33.124 E.0339
G1 X62.826 Y33.209 F30000
; LINE_WIDTH: 0.3645
G1 F15000
G3 X62.165 Y32.849 I1.672 J-3.852 E.01977
G1 X62.165 Y33.571 E.01893
G1 X62.404 Y33.278 E.00992
G1 X62.698 Y33.209 E.0079
G1 X62.766 Y33.209 E.00179
G1 X66.638 Y33.93 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114428
G1 F15000
G1 X66.76 Y33.747 E.00128
G1 X67.016 Y33.494 F30000
; LINE_WIDTH: 0.114254
G1 F15000
G1 X67.188 Y33.379 E.0012
G1 X67.595 Y28.759 F30000
; LINE_WIDTH: 0.641593
G1 F10523.289
G1 X68.617 Y28.639 E.0502
; LINE_WIDTH: 0.587464
G1 F11569.324
G1 X68.783 Y28.622 E.00741
; LINE_WIDTH: 0.556505
G1 F12266.729
G1 X68.959 Y28.608 E.0074
; LINE_WIDTH: 0.52912
G1 F12957.636
G1 X69.125 Y28.595 E.00658
; LINE_WIDTH: 0.495092
G1 F13932.759
G1 X69.467 Y28.574 E.01263
; LINE_WIDTH: 0.446851
G1 F15000
G1 X70.156 Y28.554 E.02267
G1 X71.169 Y28.574 E.03337
; LINE_WIDTH: 0.496906
G1 F13877.084
G1 X71.545 Y28.597 E.01391
; LINE_WIDTH: 0.54591
G1 F12525.103
G1 X71.844 Y28.621 E.0123
G1 X72.071 Y28.929 E.01569
G1 X74.393 Y30.847 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G2 X75.094 Y32.28 I2.458 J-.315 E.05389
G1 X74.071 Y33.304 E.04801
G1 X73.772 Y33.104 E.01192
G1 X73.772 Y32.827 E.00918
G1 X74.547 Y33.603 E.03637
G1 X76.176 Y33.603 E.05401
G1 X73.995 Y33.921 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.120407
G1 F15000
G1 X73.91 Y33.791 E.00098
G1 X73.808 Y33.748 E.0007
G1 X73.627 Y33.495 F30000
; LINE_WIDTH: 0.114231
G1 F15000
G1 X73.456 Y33.381 E.0012
M73 P54 R6
G1 X75.487 Y28.643 F30000
; LINE_WIDTH: 0.112308
G1 F15000
G1 X75.578 Y28.568 E.00067
; LINE_WIDTH: 0.138804
G1 X75.669 Y28.493 E.00092
; LINE_WIDTH: 0.170394
G1 X75.848 Y28.358 E.00233
G1 X75.99 Y28.38 F30000
; LINE_WIDTH: 0.128822
G1 F15000
G2 X75.63 Y28.454 I1.599 J8.747 E.00257
G1 X77.66 Y28.375 F30000
; LINE_WIDTH: 0.183522
G1 F15000
G3 X78.551 Y28.609 I-4.874 J20.391 E.01056
G1 X78.726 Y28.775 F30000
; LINE_WIDTH: 0.193491
G1 F15000
G3 X79.009 Y29.717 I-22.264 J7.213 E.01207
G1 X78.994 Y29.72 F30000
; LINE_WIDTH: 0.112376
G1 F15000
G2 X78.825 Y28.907 I-17.882 J3.299 E.0047
G1 X78.744 Y29.042 F30000
; LINE_WIDTH: 0.33545
G1 F15000
G1 X78.733 Y29.026 E.00045
G2 X78.277 Y28.595 I-1.248 J.864 E.01507
; LINE_WIDTH: 0.293164
G2 X78.139 Y28.523 I-1.032 J1.792 E.00317
; LINE_WIDTH: 0.260947
G1 X78.064 Y28.49 E.00146
; LINE_WIDTH: 0.235841
G1 X77.705 Y28.359 E.00601
G1 X78.744 Y29.042 F30000
; LINE_WIDTH: 0.299867
G1 F15000
G3 X78.852 Y29.234 I-2.623 J1.606 E.00463
; LINE_WIDTH: 0.241232
G3 X79.015 Y29.664 I-5.7 J2.403 E.00743
G1 X78.994 Y31.386 F30000
; LINE_WIDTH: 0.112242
G1 F15000
G3 X78.929 Y31.714 I-7.196 J-1.249 E.00189
G1 X78.907 Y31.66 F30000
; LINE_WIDTH: 0.165068
G1 F15000
G1 X79.016 Y31.507 E.00187
G1 X78.907 Y31.66 F30000
; LINE_WIDTH: 0.138802
G1 F15000
G1 X78.834 Y31.752 E.00092
; LINE_WIDTH: 0.112301
G1 X78.761 Y31.845 E.00067
; WIPE_START
G1 X78.834 Y31.752 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X82.831 Y30.54 Z1.4 F30000
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.430466
G1 F15000
G1 X82.822 Y33.358 E.08901
G1 X82.831 Y30.54 F30000
; LINE_WIDTH: 0.385846
G1 F15000
G1 X82.958 Y30.418 E.00494
G1 X82.871 Y38.227 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X82.871 Y39.855 E.05401
G1 X82.327 Y40.399 E.02552
G1 X82.259 Y40.399 E.00228
G3 X82.124 Y40.603 I-.169 J.034 E.00899
G1 X81.547 Y40.603 E.01913
G1 X78.736 Y37.792 E.13186
G2 X78.736 Y36.314 I-8.011 J-.739 E.04909
G1 X81.547 Y33.503 E.13186
G1 X82.124 Y33.503 E.01913
G3 X82.259 Y33.707 I-.035 J.169 E.00899
G1 X82.327 Y33.707 E.00228
G1 X82.871 Y34.251 E.02551
G1 X82.871 Y35.879 E.05401
G1 X82.822 Y40.747 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.429547
G1 F15000
G1 X82.821 Y43.556 E.08847
G2 X82.936 Y43.707 I.773 J-.47 E.00601
; WIPE_START
G1 X82.821 Y43.556 E-.07237
G1 X82.821 Y41.746 E-.68763
; WIPE_END
G1 E-.04 F1800
G1 X79.009 Y44.389 Z1.4 F30000
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.197145
G1 F15000
G1 X78.914 Y44.718 E.0043
; LINE_WIDTH: 0.247806
G3 X78.855 Y44.865 I-2.014 J-.711 E.00265
; LINE_WIDTH: 0.29908
G1 X78.851 Y44.875 E.00021
G3 X78.744 Y45.064 I-2.733 J-1.418 E.00454
; LINE_WIDTH: 0.335445
G1 X78.733 Y45.079 E.00044
G3 X78.277 Y45.511 I-1.248 J-.864 E.01508
; LINE_WIDTH: 0.29316
G3 X78.14 Y45.583 I-1.037 J-1.803 E.00316
; LINE_WIDTH: 0.260912
G1 X78.064 Y45.616 E.00146
; LINE_WIDTH: 0.236068
G1 X77.986 Y45.644 E.00131
; LINE_WIDTH: 0.206965
G1 X77.906 Y45.669 E.00112
; LINE_WIDTH: 0.172886
G3 X77.66 Y45.73 I-1.693 J-6.346 E.00269
G1 X78.825 Y45.199 F30000
; LINE_WIDTH: 0.112322
G1 F15000
G2 X78.994 Y44.386 I-17.725 J-4.115 E.0047
G1 X78.994 Y42.72 F30000
; LINE_WIDTH: 0.112296
G1 F15000
G2 X78.929 Y42.391 I-7.003 J1.214 E.00189
G1 X78.918 Y42.462 F30000
; LINE_WIDTH: 0.168483
G1 F15000
G1 X79.016 Y42.599 E.00172
G1 X78.918 Y42.462 F30000
; LINE_WIDTH: 0.143746
G1 F15000
G1 X78.851 Y42.375 E.00091
; LINE_WIDTH: 0.109682
G1 X78.76 Y42.261 E.00079
G1 X76.176 Y40.503 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X74.547 Y40.503 E.05401
G1 X73.772 Y41.278 E.03637
G1 X73.772 Y41.002 E.00918
G1 X74.071 Y40.802 E.01193
G1 X75.094 Y41.826 E.04801
G2 X74.393 Y43.259 I1.752 J1.746 E.0539
G1 X75.487 Y45.462 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.108051
G1 F15000
G1 X75.59 Y45.548 E.00071
; LINE_WIDTH: 0.138563
G1 X75.669 Y45.613 E.0008
; LINE_WIDTH: 0.17043
G1 X75.848 Y45.747 E.00232
G1 X75.99 Y45.725 F30000
; LINE_WIDTH: 0.128858
G1 F15000
G3 X75.63 Y45.652 I1.497 J-8.216 E.00257
G1 X72.071 Y45.177 F30000
; LINE_WIDTH: 0.547548
G1 F12484.443
G1 X71.844 Y45.485 E.01574
; LINE_WIDTH: 0.554959
G1 F12303.768
G1 X71.681 Y45.498 E.00681
; LINE_WIDTH: 0.528126
G1 F12984.174
G1 X71.509 Y45.511 E.00683
; LINE_WIDTH: 0.494006
G1 F13966.302
G1 X71.167 Y45.532 E.01257
; LINE_WIDTH: 0.446865
G1 F15000
G1 X70.156 Y45.552 E.03331
G1 X69.465 Y45.531 E.02275
; LINE_WIDTH: 0.498028
G1 F13842.876
G1 X69.09 Y45.508 E.01392
; LINE_WIDTH: 0.546057
G1 F12521.459
G1 X68.783 Y45.483 E.01263
; LINE_WIDTH: 0.587519
G1 F11568.145
G1 X68.617 Y45.467 E.0074
; LINE_WIDTH: 0.641596
G1 F10523.235
G1 X68.451 Y45.45 E.00814
G3 X67.595 Y45.347 I4.405 J-40.138 E.04209
G1 X67.188 Y40.726 F30000
; LINE_WIDTH: 0.114197
G1 F15000
G1 X67.016 Y40.612 E.0012
G1 X66.763 Y40.358 F30000
; LINE_WIDTH: 0.114403
G1 F15000
G1 X66.65 Y40.19 E.00118
; WIPE_START
G1 X66.763 Y40.358 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X73.455 Y40.726 Z1.4 F30000
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.114322
G1 F15000
G1 X73.627 Y40.611 E.0012
G1 X73.808 Y40.358 F30000
; LINE_WIDTH: 0.120453
G1 F15000
G1 X73.91 Y40.315 E.0007
G1 X73.995 Y40.185 E.00098
; CHANGE_LAYER
; Z_HEIGHT: 1.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X73.91 Y40.315 E-.44273
G1 X73.808 Y40.358 E-.31727
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 6/40
; update layer progress
M73 L6
M991 S0 P5 ;notify layer change
G17
G3 Z1.4 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X70.616 Y41.645
G1 Z1.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X70.133 Y41.649 E.01601
G3 X70.165 Y32.454 I.196 J-4.597 E.46757
G3 X70.636 Y32.461 I.168 J4.313 E.01562
G3 X70.676 Y41.64 I-.307 J4.591 E.45781
G1 X70.464 Y41.255 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.149 Y41.258 E.00968
G3 X70.18 Y32.846 I.179 J-4.205 E.39623
G3 X70.609 Y32.853 I.153 J3.93 E.01319
G3 X70.609 Y41.252 I-.28 J4.2 E.38908
G1 X70.524 Y41.254 E.0026
; WIPE_START
M204 S10000
G1 X70.149 Y41.258 E-.14253
G1 X69.691 Y41.216 E-.17468
G1 X69.241 Y41.122 E-.17471
G1 X69.021 Y41.057 E-.08745
G1 X68.592 Y40.891 E-.17478
G1 X68.578 Y40.884 E-.00586
; WIPE_END
G1 E-.04 F1800
G1 X67.703 Y33.302 Z1.6 F30000
G1 X67.267 Y29.532 Z1.6
G1 Z1.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X68.24 Y29.224 E.03383
G3 X70.16 Y28.952 I2.225 J8.805 E.06444
G3 X73.424 Y29.547 I.103 J8.692 E.11074
G1 X73.424 Y33.113 E.11828
G1 X72.35 Y32.595 E.03955
G2 X68.496 Y32.508 I-2.03 J4.52 E.13134
G2 X67.22 Y33.113 I6.096 J14.521 E.04686
G1 X67.22 Y29.557 E.11796
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.813 J7.837 E.08027
G3 X73.032 Y29.83 I.123 J7.963 E.08977
G1 X73.032 Y32.488 E.08168
G2 X71.616 Y31.924 I-3.077 J5.658 E.04695
G2 X67.612 Y32.488 I-1.28 J5.405 E.12717
G1 X67.612 Y29.89 E.07984
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.29778
G1 X68.942 Y29.467 E-.23429
G1 X69.536 Y29.384 E-.22794
; WIPE_END
G1 E-.04 F1800
G1 X72.606 Y36.372 Z1.6 F30000
G1 X74.268 Y40.155 Z1.6
G1 Z1.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X74.793 Y39.051 E.04055
G2 X74.779 Y35.023 I-4.481 J-1.999 E.13767
G1 X74.262 Y33.951 E.0395
G1 X77.828 Y33.951 E.11828
G3 X78.345 Y35.923 I-8.933 J3.396 E.06775
G3 X77.828 Y40.155 I-8.624 J1.094 E.14289
G1 X74.328 Y40.155 E.1161
G1 X74.888 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X75.387 Y38.576 I-7.079 J-3.677 E.0396
G2 X74.886 Y34.343 I-5.307 J-1.518 E.13449
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.317 J2.71 E.17009
G1 X74.948 Y39.763 E.07977
; WIPE_START
M204 S10000
G1 X75.23 Y39.025 E-.30018
G1 X75.387 Y38.576 E-.18064
G1 X75.496 Y38.148 E-.16798
G1 X75.543 Y37.859 E-.11119
; WIPE_END
G1 E-.04 F1800
G1 X78.7 Y30.91 Z1.6 F30000
G1 X78.918 Y30.43 Z1.6
G1 Z1.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X78.91 Y30.46 E.00105
G3 X76.682 Y28.455 I-2.099 J.092 E.32728
G1 X76.847 Y28.451 E.00546
G3 X78.862 Y30.094 I-.036 J2.101 E.09298
G1 X78.908 Y30.37 E.00931
G1 X78.529 Y30.507 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.506 Y30.778 E.00835
G3 X76.708 Y28.846 I-1.695 J-.225 E.23743
G1 X76.84 Y28.844 E.00405
G3 X78.518 Y30.449 I-.028 J1.709 E.07844
; WIPE_START
M204 S10000
G1 X78.506 Y30.778 E-.12519
G1 X78.45 Y31.074 E-.11459
G1 X78.398 Y31.216 E-.0575
G1 X78.257 Y31.483 E-.11487
G1 X78.07 Y31.721 E-.11484
G1 X77.845 Y31.923 E-.11488
G1 X77.588 Y32.082 E-.11489
G1 X77.58 Y32.085 E-.00323
; WIPE_END
G1 E-.04 F1800
G1 X75.761 Y39.497 Z1.6 F30000
G1 X74.727 Y43.708 Z1.6
G1 Z1.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X74.718 Y43.366 E.01134
G3 X76.682 Y41.455 I2.093 J.186 E.09905
G1 X76.847 Y41.451 E.00546
G3 X74.72 Y43.767 I-.036 J2.101 E.3202
G1 X75.118 Y43.662 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.109 Y43.401 E.00803
G3 X76.708 Y41.846 I1.703 J.152 E.07466
G1 X76.84 Y41.844 E.00405
G3 X75.11 Y43.721 I-.028 J1.709 E.2415
; WIPE_START
M204 S10000
G1 X75.109 Y43.401 E-.12161
G1 X75.138 Y43.252 E-.05778
G1 X75.217 Y42.96 E-.11489
G1 X75.347 Y42.687 E-.11488
G1 X75.522 Y42.441 E-.11485
G1 X75.738 Y42.229 E-.11486
G1 X75.988 Y42.059 E-.11488
G1 X76.003 Y42.052 E-.00625
; WIPE_END
G1 E-.04 F1800
G1 X68.426 Y41.138 Z1.6 F30000
G1 X67.22 Y40.993 Z1.6
G1 Z1.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X68.292 Y41.51 E.0395
G2 X72.351 Y41.51 I2.03 J-4.471 E.13881
G1 X73.424 Y40.993 E.0395
G1 X73.424 Y44.559 E.11828
G3 X71.452 Y45.076 I-3.396 J-8.933 E.06775
G3 X67.22 Y44.559 I-1.094 J-8.624 E.14289
G1 X67.22 Y41.053 E.11629
G1 X67.612 Y41.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X68.798 Y42.119 I3.67 J-7.031 E.03963
G2 X73.032 Y41.617 I1.518 J-5.308 E.13448
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.317 E.17009
G1 X67.612 Y41.677 E.07983
; WIPE_START
M204 S10000
G1 X68.131 Y41.868 E-.21008
G1 X68.798 Y42.119 E-.27102
G1 X69.493 Y42.278 E-.27076
G1 X69.514 Y42.28 E-.00815
; WIPE_END
G1 E-.04 F1800
G1 X65.907 Y43.801 Z1.6 F30000
G1 Z1.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X65.894 Y43.83 E.00105
G3 X63.682 Y41.455 I-2.083 J-.277 E.31501
G1 X63.847 Y41.451 E.00546
G3 X65.91 Y43.46 I-.036 J2.101 E.10526
G1 X65.908 Y43.741 E.0093
G1 X65.524 Y43.626 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.506 Y43.778 E.00469
G3 X63.708 Y41.846 I-1.695 J-.225 E.23743
G1 X63.84 Y41.844 E.00405
G3 X65.52 Y43.478 I-.028 J1.709 E.07933
G1 X65.522 Y43.566 E.00272
; WIPE_START
M204 S10000
G1 X65.506 Y43.778 E-.08069
G1 X65.45 Y44.074 E-.11461
G1 X65.398 Y44.216 E-.05749
G1 X65.257 Y44.483 E-.11487
G1 X65.07 Y44.721 E-.11484
G1 X64.845 Y44.923 E-.11488
G1 X64.588 Y45.082 E-.11489
G1 X64.471 Y45.128 E-.04772
; WIPE_END
G1 E-.04 F1800
G1 X62.8 Y40.107 Z1.6 F30000
G1 Z1.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X62.481 Y39.093 E.03525
G3 X62.299 Y38.183 I9.241 J-2.327 E.0308
G3 X62.816 Y33.951 I8.625 J-1.094 E.14289
G1 X66.381 Y33.951 E.11828
G1 X65.864 Y35.024 E.03951
G2 X65.79 Y38.908 I4.514 J2.03 E.13245
G2 X66.381 Y40.155 I14.208 J-5.981 E.04579
G1 X62.825 Y40.155 E.11797
G1 X63.099 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.317 J-2.71 E.17009
G1 X65.757 Y34.343 E.08168
G2 X65.256 Y35.53 I7.028 J3.668 E.03963
G2 X65.757 Y39.763 I5.308 J1.518 E.13448
G1 X63.159 Y39.763 E.07984
; WIPE_START
M204 S10000
G1 X62.861 Y38.994 E-.31356
G1 X62.736 Y38.433 E-.21835
G1 X62.652 Y37.838 E-.22809
; WIPE_END
G1 E-.04 F1800
G1 X65.6 Y31.67 Z1.6 F30000
G1 Z1.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X65.577 Y31.691 E.00104
G3 X63.682 Y28.455 I-1.766 J-1.139 E.28431
G1 X63.847 Y28.451 E.00546
G3 X65.749 Y31.364 I-.036 J2.101 E.13595
G1 X65.626 Y31.616 E.0093
G1 X65.258 Y31.48 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.249 Y31.478 E.00029
G3 X63.708 Y28.846 I-1.437 J-.926 E.2143
G1 X63.84 Y28.844 E.00405
G3 X65.389 Y31.212 I-.028 J1.709 E.10245
G1 X65.285 Y31.426 E.00731
; WIPE_START
M204 S10000
G1 X65.249 Y31.478 E-.02409
G1 X65.07 Y31.721 E-.11458
G1 X64.845 Y31.923 E-.11488
G1 X64.588 Y32.082 E-.11489
G1 X64.307 Y32.193 E-.11489
G1 X64.01 Y32.253 E-.11485
G1 X63.859 Y32.263 E-.05748
G1 X63.585 Y32.244 E-.10434
; WIPE_END
G1 E-.04 F1800
G1 X60.656 Y39.292 Z1.6 F30000
G1 X58.22 Y45.155 Z1.6
G1 Z1.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.019 J-1.606 E.08238
G1 X61.424 Y37.185 E.21177
G1 X61.424 Y36.933 E.00834
G1 X61.424 Y30.537 E.21218
G2 X59.837 Y28.951 I-1.606 J.019 E.08238
G1 X58.22 Y28.951 E.05367
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12591
G1 X67.205 Y28.155 E.32448
G1 X67.44 Y28.155 E.00778
G1 X68.516 Y28.155 E.0357
G1 X77.831 Y28.156 E.30899
G3 X79.22 Y29.564 I-.011 J1.4 E.07286
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.944 Y30.175 I.191 J1.79 E.01735
G3 X83.22 Y30.569 I-.134 J.386 E.01702
G1 X83.22 Y36.936 E.21121
G1 X83.22 Y37.179 E.00807
G1 X83.22 Y43.537 E.2109
G3 X82.806 Y43.951 I-.402 J.012 E.02174
G1 X82.424 Y43.951 E.01267
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.11911
G3 X77.81 Y45.951 I-1.401 J.008 E.07356
G1 X67.442 Y45.951 E.34394
G1 X67.204 Y45.951 E.00788
G1 X57.424 Y45.951 E.32443
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.009 J-1.213 E.05802
G1 X61.032 Y38.415 E.15805
G1 X61.032 Y38.015 E.01229
G1 F6685.538
G1 X61.032 Y37.615 E.01229
G1 F1920
G1 X61.032 Y37.43 E.00567
G1 F840
G1 X61.032 Y37.334 E.00296
G1 F600
G1 X61.032 Y37.149 E.00567
; FEATURE: Overhang wall
; LINE_WIDTH: 0.45
G1 F3000
G1 X61.032 Y36.955 E.00645
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F960
G1 X61.032 Y36.77 E.00567
G1 F1605.101
G1 X61.032 Y36.675 E.00294
G1 F3313.95
G1 X61.032 Y36.49 E.00567
G1 F9122.973
G1 X61.032 Y36.09 E.01229
G1 F12000
G1 X61.032 Y35.69 E.01229
G1 X61.032 Y30.547 E.15802
G2 X59.827 Y29.343 I-1.213 J.009 E.05802
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X65.958 Y27.763 E.27429
G1 X66.358 Y27.763 E.01229
G1 F6685.538
G1 X66.758 Y27.763 E.01229
G1 F1920
G1 X66.943 Y27.763 E.00567
G1 F840
G1 X67.041 Y27.763 E.00301
G1 F600
G1 X67.225 Y27.763 E.00567
; FEATURE: Overhang wall
; LINE_WIDTH: 0.45
G1 F3000
G1 X67.42 Y27.763 E.00647
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F960
G1 X67.605 Y27.763 E.00567
G1 F1589.253
G1 X67.698 Y27.763 E.00288
G1 F3291.162
G1 X67.883 Y27.763 E.00567
G1 F9085.136
G1 X68.283 Y27.763 E.01229
G1 F12000
G1 X68.683 Y27.763 E.01229
G1 X77.838 Y27.764 E.28131
G3 X79.612 Y29.557 I-.019 J1.792 E.08597
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.904 Y29.767 I.392 J8.34 E.02682
G3 X83.612 Y30.558 I-.095 J.797 E.03562
G1 X83.612 Y35.69 E.15769
G1 X83.612 Y36.09 E.01229
G1 F6685.538
G1 X83.612 Y36.49 E.01229
G1 F1920
G1 X83.612 Y36.675 E.00567
G1 F960
G1 X83.612 Y36.773 E.003
G1 F600
G1 X83.612 Y36.957 E.00567
; FEATURE: Overhang wall
; LINE_WIDTH: 0.45
G1 F3000
G1 X83.612 Y37.151 E.00644
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F960
G1 X83.612 Y37.336 E.00567
G1 F1623.856
G1 X83.612 Y37.434 E.00302
G1 F3340.874
G1 X83.612 Y37.619 E.00567
G1 F9167.609
G1 X83.612 Y38.019 E.01229
G1 F12000
G1 X83.612 Y38.419 E.01229
G1 X83.612 Y43.547 E.15759
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.0985
G3 X77.817 Y46.343 I-1.793 J.001 E.08661
G1 X68.683 Y46.343 E.28067
G1 X68.283 Y46.343 E.01229
G1 F6685.538
G1 X67.883 Y46.343 E.01229
G1 F1920
G1 X67.699 Y46.343 E.00567
G1 F960
G1 X67.606 Y46.343 E.00286
G1 F600
G1 X67.421 Y46.343 E.00567
; FEATURE: Overhang wall
; LINE_WIDTH: 0.45
G1 F3000
G1 X67.225 Y46.343 E.00652
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F840
G1 X67.04 Y46.343 E.00567
G1 F1461.282
G1 X66.943 Y46.343 E.00299
G1 F3105.825
G1 X66.758 Y46.343 E.00567
G1 F8775.429
G1 X66.358 Y46.343 E.01229
G1 F12000
G1 X65.958 Y46.343 E.01229
G1 X57.032 Y46.343 E.27429
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46248
G1 X60.073 Y44.737 E-.09405
G1 X60.314 Y44.659 E-.09613
G1 X60.427 Y44.601 E-.04813
G1 X60.553 Y44.509 E-.05922
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z1.6 F30000
G1 Z1.2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.43172
G1 F15000
G1 X57.822 Y42.358 E.09505
G1 X57.822 Y45.358 F30000
; LINE_WIDTH: 0.470633
G1 F14729.502
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 F15000
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432212
G2 X59.853 Y45.553 I.913 J-71.999 E.05828
G1 X60.042 Y45.547 E.00598
; LINE_WIDTH: 0.473555
G1 F14629.57
G2 X60.528 Y45.494 I-.291 J-4.885 E.01717
G1 X61.681 Y44.793 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F15000
G1 X61.546 Y44.849 E.00449
G1 X61.397 Y44.767 E.00521
G1 X61.018 Y45.148 E.01653
G1 X60.888 Y45.23 E.0047
G1 X60.932 Y45.559 E.01018
G1 X62.019 Y45.559 E.03339
G1 X61.994 Y45.438 E.00379
G3 X62.081 Y45.328 I.408 J.235 E.0043
G3 X61.713 Y44.844 I1.724 J-1.689 E.01874
G1 X61.469 Y44.347 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.116368
G1 F15000
G1 X61.593 Y44.138 E.00145
G1 X61.627 Y42.635 F30000
; LINE_WIDTH: 0.146592
G1 F15000
G1 X61.759 Y42.443 E.00196
; LINE_WIDTH: 0.112321
G1 X61.828 Y42.347 E.00067
G1 X64.116 Y41.12 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
M73 P55 R6
G3 X65.55 Y41.825 I-.34 J2.502 E.0539
G1 X66.573 Y40.801 E.048
G1 X66.372 Y40.503 E.01193
G1 X66.096 Y40.503 E.00915
G1 X66.871 Y41.279 E.03637
G1 X66.871 Y42.907 E.05401
G1 X67.188 Y40.726 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114215
G1 F15000
G1 X67.016 Y40.612 E.0012
G1 X66.763 Y40.358 F30000
; LINE_WIDTH: 0.114448
G1 F15000
G1 X66.65 Y40.19 E.00118
; WIPE_START
G1 X66.763 Y40.358 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.198 Y38.802 Z1.6 F30000
G1 Z1.2
G1 E.8 F1800
; LINE_WIDTH: 0.549558
G1 F12434.912
G1 X61.89 Y38.575 E.01581
G1 X61.877 Y38.412 E.00675
; LINE_WIDTH: 0.528863
G1 F12964.488
G1 X61.864 Y38.249 E.00647
; LINE_WIDTH: 0.495072
G1 F13933.393
G1 X61.843 Y37.907 E.01262
; LINE_WIDTH: 0.446822
G1 F15000
G1 X61.822 Y37.219 E.02266
G1 X61.843 Y36.207 E.03331
; LINE_WIDTH: 0.494
G1 F13966.505
G1 X61.863 Y35.866 E.01257
; LINE_WIDTH: 0.528103
G1 F12984.788
G1 X61.877 Y35.694 E.00683
; LINE_WIDTH: 0.554964
G1 F12303.646
G1 X61.89 Y35.531 E.00682
; LINE_WIDTH: 0.547815
G1 F12477.862
G1 X62.198 Y35.303 E.01576
G1 X61.828 Y31.758 F30000
; LINE_WIDTH: 0.112309
G1 F15000
G1 X61.758 Y31.662 E.00067
; LINE_WIDTH: 0.146558
G1 X61.627 Y31.471 E.00196
G1 X61.564 Y30.003 F30000
; LINE_WIDTH: 0.114504
G1 F15000
G1 X61.559 Y29.936 E.00039
G2 X61.469 Y29.759 I-.52 J.153 E.00116
G1 X61.67 Y29.307 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F15000
G1 X61.803 Y29.089 E.00784
G1 X62.091 Y28.779 E.01299
G1 X62.001 Y28.665 E.00446
G1 X62.023 Y28.547 E.00367
G1 X60.932 Y28.547 E.03353
G1 X60.889 Y28.876 E.01018
G1 X61.287 Y29.2 E.01578
G1 X61.394 Y29.341 E.00543
G1 X61.568 Y29.254 E.00597
G1 X61.616 Y29.279 E.00168
G1 X62.487 Y28.643 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112323
G1 F15000
G1 X62.578 Y28.568 E.00067
; LINE_WIDTH: 0.138816
G1 X62.669 Y28.493 E.00092
; LINE_WIDTH: 0.170365
G1 X62.848 Y28.359 E.00232
G1 X62.989 Y28.381 F30000
; LINE_WIDTH: 0.12869
G1 F15000
G2 X62.63 Y28.454 I1.558 J8.534 E.00256
G1 X60.528 Y28.612 F30000
; LINE_WIDTH: 0.473457
G1 F14632.914
G2 X60.042 Y28.559 I-.778 J4.846 E.01718
; LINE_WIDTH: 0.432123
G1 F15000
G1 X59.853 Y28.553 E.00598
G2 X58.016 Y28.553 I-.925 J72.021 E.05826
; LINE_WIDTH: 0.448346
G1 X57.935 Y28.57 E.00272
; LINE_WIDTH: 0.470613
G1 F14730.218
G1 X57.855 Y28.586 E.00287
G1 X57.822 Y28.747 E.00573
; LINE_WIDTH: 0.43172
G1 F15000
G1 X57.822 Y31.747 E.09505
; WIPE_START
G1 X57.822 Y29.747 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X64.758 Y28.359 Z1.6 F30000
G1 Z1.2
G1 E.8 F1800
; LINE_WIDTH: 0.150565
G1 F15000
G1 X64.976 Y28.515 E.00236
; LINE_WIDTH: 0.112308
G1 X65.071 Y28.586 E.00067
G1 X66.871 Y31.199 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X66.871 Y32.827 E.05401
G1 X66.096 Y33.603 E.03637
G1 X66.372 Y33.603 E.00915
G1 X66.573 Y33.304 E.01193
G1 X65.551 Y32.283 E.04792
G3 X64.116 Y32.985 I-2.103 J-2.479 E.05357
G1 X66.65 Y33.915 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114437
G1 F15000
G1 X66.763 Y33.747 E.00118
G1 X67.016 Y33.494 F30000
; LINE_WIDTH: 0.114239
G1 F15000
G1 X67.188 Y33.38 E.0012
; WIPE_START
G1 X67.016 Y33.494 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.57 Y28.929 Z1.6 F30000
G1 Z1.2
G1 E.8 F1800
; LINE_WIDTH: 0.551938
G1 F12376.789
G1 X68.798 Y28.621 E.01588
G1 X68.961 Y28.608 E.00681
; LINE_WIDTH: 0.528485
G1 F12974.587
G1 X69.125 Y28.595 E.0065
; LINE_WIDTH: 0.494626
G1 F13947.147
G1 X69.467 Y28.575 E.01262
; LINE_WIDTH: 0.446327
G1 F15000
G1 X70.156 Y28.554 E.02263
G1 X71.167 Y28.574 E.03327
; LINE_WIDTH: 0.493575
G1 F13979.673
G1 X71.51 Y28.595 E.01262
; LINE_WIDTH: 0.528568
G1 F12972.374
G1 X71.814 Y28.62 E.01207
; LINE_WIDTH: 0.555847
G1 F12282.457
G1 X72.108 Y28.644 E.01231
G1 X75.487 Y28.643 F30000
; LINE_WIDTH: 0.112296
G1 F15000
G1 X75.578 Y28.568 E.00067
; LINE_WIDTH: 0.138801
G1 X75.669 Y28.493 E.00092
; LINE_WIDTH: 0.170243
G1 X75.847 Y28.359 E.00231
G1 X75.988 Y28.381 F30000
; LINE_WIDTH: 0.128344
G1 F15000
G2 X75.629 Y28.455 I1.48 J8.123 E.00255
G1 X77.662 Y28.375 F30000
; LINE_WIDTH: 0.183465
G1 F15000
G3 X78.549 Y28.607 I-5.218 J21.793 E.01051
G1 X78.727 Y28.776 F30000
; LINE_WIDTH: 0.192328
G1 F15000
G3 X79.009 Y29.717 I-24.297 J7.806 E.01196
G1 X78.994 Y29.72 F30000
; LINE_WIDTH: 0.112376
G1 F15000
G2 X78.825 Y28.907 I-17.879 J3.299 E.0047
G1 X78.744 Y29.042 F30000
; LINE_WIDTH: 0.335452
G1 F15000
G1 X78.733 Y29.026 E.00044
G2 X78.277 Y28.595 I-1.248 J.864 E.01508
; LINE_WIDTH: 0.293147
G2 X78.139 Y28.523 I-1.036 J1.799 E.00317
; LINE_WIDTH: 0.260953
G1 X78.064 Y28.49 E.00146
; LINE_WIDTH: 0.2359
G1 X77.706 Y28.36 E.00599
G1 X78.744 Y29.042 F30000
; LINE_WIDTH: 0.299782
G1 F15000
G3 X78.851 Y29.231 I-2.628 J1.608 E.00456
G1 X78.853 Y29.235 E.00009
; LINE_WIDTH: 0.23939
G3 X79.015 Y29.666 I-6.153 J2.571 E.00737
G1 X78.994 Y31.386 F30000
; LINE_WIDTH: 0.112277
G1 F15000
G3 X78.929 Y31.715 I-7.193 J-1.248 E.00189
G1 X78.907 Y31.66 F30000
; LINE_WIDTH: 0.138888
G1 F15000
G1 X78.834 Y31.752 E.00092
; LINE_WIDTH: 0.112347
G1 X78.76 Y31.845 E.00067
G1 X78.907 Y31.66 F30000
; LINE_WIDTH: 0.165145
G1 F15000
G1 X79.016 Y31.507 E.00187
G1 X76.176 Y33.603 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X74.547 Y33.603 E.05401
G1 X73.772 Y32.827 E.03637
G1 X73.772 Y33.103 E.00916
G1 X74.07 Y33.304 E.01193
G1 X75.094 Y32.28 E.04804
G3 X74.393 Y30.847 I1.655 J-1.699 E.05399
G1 X73.456 Y33.38 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.115728
G1 F15000
G1 X73.627 Y33.496 E.00123
G1 X73.809 Y33.747 F30000
; LINE_WIDTH: 0.120381
G1 F15000
G1 X73.91 Y33.791 E.00069
G1 X73.995 Y33.921 E.00098
; WIPE_START
G1 X73.91 Y33.791 E-.4446
G1 X73.809 Y33.747 E-.3154
; WIPE_END
G1 E-.04 F1800
G1 X74.011 Y40.165 Z1.6 F30000
G1 Z1.2
G1 E.8 F1800
; LINE_WIDTH: 0.11364
G1 F15000
G1 X73.916 Y40.311 E.00101
G1 X73.81 Y40.358 E.00067
G1 X73.627 Y40.611 F30000
; LINE_WIDTH: 0.114307
G1 F15000
G1 X73.455 Y40.726 E.0012
G1 X74.393 Y43.259 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G3 X75.094 Y41.826 I2.357 J.265 E.05399
G1 X74.071 Y40.802 E.04801
G1 X73.772 Y41.002 E.01192
G1 X73.772 Y41.278 E.00918
G1 X74.547 Y40.503 E.03637
G1 X76.176 Y40.503 E.05401
G1 X78.76 Y42.261 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.110043
G1 F15000
G1 X78.852 Y42.377 E.00081
; LINE_WIDTH: 0.144903
G1 X78.921 Y42.465 E.00093
; LINE_WIDTH: 0.169248
G1 X79.016 Y42.599 E.00169
G1 X78.994 Y42.72 F30000
; LINE_WIDTH: 0.112295
G1 F15000
G2 X78.929 Y42.391 I-7.187 J1.247 E.00189
G1 X78.994 Y44.386 F30000
; LINE_WIDTH: 0.11236
G1 F15000
G3 X78.825 Y45.199 I-17.885 J-3.3 E.0047
G1 X78.744 Y45.064 F30000
; LINE_WIDTH: 0.335333
G1 F15000
G1 X78.733 Y45.08 E.00045
G3 X78.277 Y45.511 I-1.247 J-.864 E.01507
; LINE_WIDTH: 0.293109
G3 X78.139 Y45.583 I-1.04 J-1.807 E.00317
; LINE_WIDTH: 0.260975
G1 X78.065 Y45.616 E.00145
; LINE_WIDTH: 0.235865
G1 X77.704 Y45.747 E.00602
G1 X77.66 Y45.731 F30000
; LINE_WIDTH: 0.183538
G1 F15000
G2 X78.551 Y45.497 I-4.917 J-20.565 E.01056
G1 X78.744 Y45.064 F30000
; LINE_WIDTH: 0.299047
G1 F15000
G2 X78.851 Y44.874 I-2.626 J-1.608 E.00454
G1 X78.855 Y44.865 E.00021
; LINE_WIDTH: 0.247788
G2 X78.914 Y44.718 I-1.947 J-.856 E.00265
; LINE_WIDTH: 0.197124
G1 X79.009 Y44.389 E.0043
G1 X75.99 Y45.725 F30000
; LINE_WIDTH: 0.128821
G1 F15000
G3 X75.63 Y45.651 I1.433 J-7.878 E.00257
G1 X75.669 Y45.613 F30000
; LINE_WIDTH: 0.138545
G1 F15000
G1 X75.59 Y45.548 E.0008
; LINE_WIDTH: 0.108034
G1 X75.487 Y45.463 E.00071
G1 X75.669 Y45.613 F30000
; LINE_WIDTH: 0.170425
G1 F15000
G1 X75.848 Y45.747 E.00232
G1 X72.071 Y45.177 F30000
; LINE_WIDTH: 0.54722
G1 F12492.561
G1 X71.844 Y45.485 E.01574
; LINE_WIDTH: 0.554968
G1 F12303.544
G1 X71.681 Y45.498 E.00682
; LINE_WIDTH: 0.528115
G1 F12984.485
G1 X71.508 Y45.512 E.00684
; LINE_WIDTH: 0.493987
G1 F13966.904
G1 X71.167 Y45.532 E.01256
; LINE_WIDTH: 0.446822
G1 F15000
G1 X70.156 Y45.552 E.03331
G1 X69.467 Y45.531 E.02266
; LINE_WIDTH: 0.495074
G1 F13933.321
G1 X69.125 Y45.511 E.01262
; LINE_WIDTH: 0.528838
G1 F12965.162
G1 X68.962 Y45.498 E.00647
; LINE_WIDTH: 0.549686
G1 F12431.782
G1 X68.799 Y45.485 E.00675
G1 X68.572 Y45.177 E.01581
G1 X65.071 Y45.52 F30000
; LINE_WIDTH: 0.112328
G1 F15000
G1 X64.976 Y45.591 E.00067
; LINE_WIDTH: 0.150605
G1 X64.757 Y45.747 E.00236
G1 X62.99 Y45.725 F30000
; LINE_WIDTH: 0.12882
G1 F15000
G3 X62.63 Y45.651 I1.432 J-7.87 E.00257
G1 X62.669 Y45.613 F30000
; LINE_WIDTH: 0.138545
G1 F15000
G1 X62.59 Y45.548 E.0008
; LINE_WIDTH: 0.108035
G1 X62.487 Y45.463 E.00071
G1 X62.669 Y45.613 F30000
; LINE_WIDTH: 0.170425
G1 F15000
G1 X62.848 Y45.747 E.00232
; WIPE_START
G1 X62.669 Y45.613 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X70.269 Y44.904 Z1.6 F30000
G1 X82.66 Y43.747 Z1.6
G1 Z1.2
G1 E.8 F1800
; LINE_WIDTH: 0.431225
G1 F15000
G1 X82.82 Y43.549 E.00807
G1 X82.822 Y40.747 E.08865
G1 X82.871 Y35.879 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X82.871 Y34.251 E.05401
G1 X82.327 Y33.707 E.02551
G1 X82.259 Y33.707 E.00227
G2 X82.124 Y33.503 I-.17 J-.034 E.009
G1 X81.547 Y33.503 E.01913
G1 X78.736 Y36.314 E.13186
G3 X78.736 Y37.792 I-8.011 J.739 E.04909
G1 X81.547 Y40.603 E.13186
G1 X82.124 Y40.603 E.01913
G2 X82.258 Y40.399 I-.035 J-.169 E.00897
G1 X82.327 Y40.399 E.00231
G1 X82.871 Y39.855 E.02552
G1 X82.871 Y38.227 E.05401
G1 X82.822 Y33.358 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.430333
G1 F15000
G1 X82.82 Y30.554 E.08854
G1 X82.982 Y30.449 E.00609
; CHANGE_LAYER
; Z_HEIGHT: 1.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X82.82 Y30.554 E-.07327
G1 X82.821 Y32.361 E-.68673
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 7/40
; update layer progress
M73 L7
M991 S0 P6 ;notify layer change
G17
G3 Z1.6 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X70.616 Y41.645
G1 Z1.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14198
G1 X70.133 Y41.649 E.01601
G3 X70.171 Y32.454 I.197 J-4.597 E.46768
G3 X70.636 Y32.461 I.165 J4.265 E.01543
G3 X70.676 Y41.641 I-.306 J4.591 E.45788
G1 X70.478 Y41.255 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.149 Y41.258 E.01012
G3 X70.185 Y32.846 I.181 J-4.205 E.39633
G3 X70.609 Y32.853 I.15 J3.879 E.01302
G3 X70.609 Y41.252 I-.279 J4.2 E.38915
G1 X70.538 Y41.254 E.00216
; WIPE_START
M204 S10000
G1 X70.149 Y41.258 E-.14792
G1 X69.691 Y41.216 E-.17466
G1 X69.465 Y41.175 E-.08745
G1 X69.021 Y41.057 E-.17472
G1 X68.625 Y40.905 E-.16092
G1 X68.591 Y40.889 E-.01433
; WIPE_END
G1 E-.04 F1800
G1 X67.708 Y33.308 Z1.8 F30000
G1 X67.267 Y29.532 Z1.8
G1 Z1.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14198
G1 X68.24 Y29.224 E.03384
G3 X70.16 Y28.952 I2.225 J8.804 E.06444
G3 X73.424 Y29.547 I.09 J8.762 E.11073
G1 X73.424 Y33.113 E.11828
G1 X72.35 Y32.595 E.03955
G2 X68.496 Y32.508 I-2.03 J4.52 E.13135
G2 X67.22 Y33.106 I7.093 J16.802 E.04676
G1 X67.22 Y29.557 E.11774
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.813 J7.837 E.08027
G3 X73.032 Y29.83 I.131 J7.915 E.08977
G1 X73.032 Y32.488 E.08168
G2 X70.678 Y31.775 I-2.78 J4.931 E.07618
G2 X67.612 Y32.486 I-.28 J5.761 E.09796
G1 X67.612 Y29.89 E.07976
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.29778
G1 X68.942 Y29.467 E-.23429
G1 X69.536 Y29.384 E-.22794
; WIPE_END
G1 E-.04 F1800
G1 X72.602 Y36.373 Z1.8 F30000
G1 X74.262 Y40.155 Z1.8
G1 Z1.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14198
G1 X74.78 Y39.081 E.03956
G2 X74.866 Y35.227 I-4.52 J-2.029 E.13133
G2 X74.262 Y33.951 I-14.51 J6.092 E.04686
G1 X77.828 Y33.951 E.11828
G3 X78.345 Y35.923 I-8.93 J3.395 E.06775
G3 X77.827 Y40.155 I-8.623 J1.094 E.1429
G1 X74.322 Y40.155 E.11629
G1 X74.886 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X75.388 Y38.576 I-6.902 J-3.615 E.03964
G2 X74.886 Y34.343 I-5.307 J-1.517 E.13447
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.317 J2.71 E.17009
G1 X74.946 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X75.23 Y39.025 E-.30053
G1 X75.388 Y38.576 E-.18084
G1 X75.504 Y38.116 E-.18022
G1 X75.538 Y37.859 E-.09842
; WIPE_END
G1 E-.04 F1800
G1 X78.788 Y30.953 Z1.8 F30000
G1 X78.918 Y30.676 Z1.8
G1 Z1.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14198
G1 X78.872 Y31.018 E.01144
G3 X76.682 Y28.455 I-2.049 J-.466 E.30828
G3 X77.05 Y28.462 I.134 J2.414 E.01222
G3 X78.923 Y30.617 I-.227 J2.089 E.1041
G1 X78.525 Y30.517 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.53 Y30.628 E.00343
G3 X76.708 Y28.846 I-1.708 J-.076 E.24167
G3 X77.009 Y28.853 I.108 J1.976 E.00926
G3 X78.516 Y30.327 I-.187 J1.699 E.0698
G1 X78.522 Y30.457 E.00401
; WIPE_START
M204 S10000
G1 X78.53 Y30.628 E-.06522
G1 X78.49 Y30.929 E-.11536
G1 X78.398 Y31.216 E-.11436
G1 X78.257 Y31.483 E-.11489
G1 X78.07 Y31.721 E-.11488
G1 X77.845 Y31.923 E-.11485
G1 X77.72 Y32.008 E-.05749
G1 X77.572 Y32.082 E-.06294
; WIPE_END
G1 E-.04 F1800
G1 X75.758 Y39.496 Z1.8 F30000
G1 X74.727 Y43.708 Z1.8
G1 Z1.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14198
G1 X74.729 Y43.367 E.01131
G3 X76.682 Y41.455 I2.094 J.184 E.09872
G3 X77.05 Y41.462 I.134 J2.414 E.01222
G3 X74.732 Y43.768 I-.227 J2.089 E.31379
G1 X75.118 Y43.659 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.119 Y43.402 E.0079
G3 X76.708 Y41.846 I1.703 J.15 E.07439
G3 X77.009 Y41.853 I.108 J1.976 E.00926
G3 X75.121 Y43.719 I-.187 J1.699 E.23662
; WIPE_START
M204 S10000
G1 X75.119 Y43.402 E-.12047
G1 X75.172 Y43.103 E-.11535
G1 X75.276 Y42.821 E-.11435
G1 X75.347 Y42.687 E-.05755
G1 X75.522 Y42.441 E-.11484
G1 X75.738 Y42.229 E-.11486
G1 X75.988 Y42.059 E-.11489
G1 X76.007 Y42.051 E-.00769
; WIPE_END
G1 E-.04 F1800
G1 X68.429 Y41.139 Z1.8 F30000
G1 X67.22 Y40.993 Z1.8
G1 Z1.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14198
G1 X68.292 Y41.51 E.03949
G2 X72.147 Y41.598 I2.031 J-4.519 E.13141
G2 X73.424 Y40.993 I-6.092 J-14.511 E.04686
G1 X73.424 Y44.559 E.11828
G3 X71.452 Y45.076 I-3.395 J-8.93 E.06775
G3 X67.22 Y44.559 I-1.094 J-8.623 E.1429
G1 X67.22 Y41.053 E.11629
G1 X67.612 Y41.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X68.798 Y42.119 I3.669 J-7.03 E.03963
G2 X73.032 Y41.617 I1.518 J-5.307 E.13448
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.317 E.17009
G1 X67.612 Y41.677 E.07984
; WIPE_START
M204 S10000
G1 X68.13 Y41.868 E-.20997
G1 X68.798 Y42.119 E-.27116
G1 X69.493 Y42.278 E-.27077
G1 X69.514 Y42.28 E-.00811
; WIPE_END
G1 E-.04 F1800
G1 X65.918 Y43.676 Z1.8 F30000
G1 Z1.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14198
G1 X65.872 Y44.018 E.01144
G3 X63.682 Y41.455 I-2.049 J-.466 E.30828
G3 X64.05 Y41.462 I.134 J2.414 E.01222
G3 X65.923 Y43.616 I-.227 J2.089 E.1041
G1 X65.53 Y43.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.53 Y43.628 E.00036
G3 X63.708 Y41.846 I-1.708 J-.076 E.24167
G3 X64.009 Y41.853 I.108 J1.976 E.00926
G3 X65.516 Y43.327 I-.187 J1.699 E.06979
G1 X65.527 Y43.557 E.00708
; WIPE_START
M204 S10000
G1 X65.53 Y43.628 E-.02725
G1 X65.49 Y43.929 E-.11535
G1 X65.398 Y44.216 E-.11437
G1 X65.333 Y44.353 E-.05748
G1 X65.169 Y44.606 E-.11491
G1 X64.962 Y44.827 E-.11484
G1 X64.72 Y45.008 E-.11489
G1 X64.483 Y45.127 E-.10091
; WIPE_END
G1 E-.04 F1800
G1 X62.8 Y40.107 Z1.8 F30000
G1 Z1.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14198
G1 X62.479 Y39.086 E.0355
G3 X62.299 Y38.183 I9.237 J-2.318 E.03054
G3 X62.816 Y33.951 I8.624 J-1.094 E.1429
G1 X66.381 Y33.951 E.11828
G1 X65.863 Y35.025 E.03957
G2 X65.777 Y38.879 I4.52 J2.029 E.13133
G2 X66.381 Y40.155 I14.479 J-6.078 E.04686
G1 X62.825 Y40.155 E.11797
G1 X63.099 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.317 J-2.71 E.17009
G1 X65.757 Y34.343 E.08168
G2 X65.184 Y35.797 I5.456 J2.992 E.04816
G2 X65.757 Y39.763 I5.416 J1.241 E.12596
G1 X63.159 Y39.763 E.07984
; WIPE_START
M204 S10000
G1 X62.859 Y38.986 E-.31642
G1 X62.736 Y38.432 E-.2155
G1 X62.652 Y37.838 E-.22808
; WIPE_END
G1 E-.04 F1800
G1 X65.6 Y31.67 Z1.8 F30000
G1 Z1.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14198
G1 X65.585 Y31.696 E.00101
G3 X63.682 Y28.455 I-1.763 J-1.145 E.28372
G3 X64.05 Y28.462 I.134 J2.414 E.01222
G3 X65.759 Y31.368 I-.227 J2.089 E.12976
G1 X65.628 Y31.617 E.00933
G1 X65.256 Y31.483 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.708 Y28.846 I-1.434 J-.931 E.21378
G3 X64.009 Y28.853 I.108 J1.976 E.00926
G3 X65.287 Y31.432 I-.187 J1.699 E.10514
; WIPE_START
M204 S10000
G1 X65.07 Y31.721 E-.13753
G1 X64.845 Y31.923 E-.11485
G1 X64.72 Y32.008 E-.05749
G1 X64.45 Y32.144 E-.1149
G1 X64.16 Y32.229 E-.11488
G1 X63.859 Y32.263 E-.11482
G1 X63.582 Y32.244 E-.10552
; WIPE_END
G1 E-.04 F1800
G1 X60.655 Y39.293 Z1.8 F30000
G1 X58.22 Y45.155 Z1.8
G1 Z1.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14198
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.022 J-1.608 E.08235
G1 X61.424 Y30.537 E.43229
G2 X59.837 Y28.951 I-1.608 J.022 E.08235
G1 X58.22 Y28.951 E.05367
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12592
G1 X77.834 Y28.156 E.67706
G3 X79.22 Y29.564 I-.015 J1.4 E.07274
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.944 Y30.175 I.191 J1.79 E.01734
G3 X83.22 Y30.569 I-.138 J.389 E.017
G1 X83.22 Y43.537 E.43019
G3 X82.806 Y43.951 I-.402 J.012 E.02174
G1 X82.424 Y43.951 E.01268
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.11911
G3 X77.81 Y45.951 I-1.401 J.008 E.07356
G1 X57.424 Y45.951 E.67626
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.011 J-1.215 E.05799
G1 X61.032 Y30.547 E.39979
G2 X59.827 Y29.343 I-1.215 J.011 E.05799
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X77.842 Y27.764 E.63944
G3 X79.612 Y29.557 I-.022 J1.792 E.08585
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.904 Y29.767 I.392 J8.324 E.02682
G3 X83.612 Y30.558 I-.096 J.798 E.03562
G1 X83.612 Y43.547 E.39911
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.0985
G3 X77.817 Y46.343 I-1.793 J.001 E.08661
G1 X57.032 Y46.343 E.63869
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46247
G1 X60.073 Y44.737 E-.09405
G1 X60.314 Y44.659 E-.09613
G1 X60.533 Y44.532 E-.09613
G1 X60.555 Y44.512 E-.01122
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z1.8 F30000
G1 Z1.4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.43172
G1 F14198
G1 X57.822 Y42.358 E.09505
G1 X57.822 Y45.358 F30000
; LINE_WIDTH: 0.470633
G1 F14198
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432211
G2 X59.853 Y45.553 I.913 J-71.928 E.05828
G1 X60.042 Y45.547 E.00598
; LINE_WIDTH: 0.473562
G2 X60.528 Y45.494 I-.29 J-4.881 E.01717
G1 X61.679 Y44.793 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F14198
G1 X61.549 Y44.849 E.00434
G1 X61.384 Y44.758 E.00578
G1 X61.121 Y45.065 E.01243
G1 X60.888 Y45.227 E.0087
G1 X60.932 Y45.559 E.01029
G1 X62.019 Y45.559 E.03341
G1 X61.995 Y45.438 E.00379
G3 X62.081 Y45.329 I.408 J.233 E.00428
G3 X61.711 Y44.843 I1.855 J-1.798 E.0188
G1 X61.469 Y44.346 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114486
G1 F14198
G2 X61.559 Y44.17 I-.431 J-.33 E.00116
M73 P56 R6
G1 X61.564 Y44.102 E.00039
G1 X61.627 Y42.635 F30000
; LINE_WIDTH: 0.146568
G1 F14198
G1 X61.758 Y42.443 E.00196
; LINE_WIDTH: 0.112319
G1 X61.827 Y42.348 E.00067
G1 X62.487 Y45.463 F30000
; LINE_WIDTH: 0.108068
G1 F14198
G1 X62.59 Y45.548 E.00071
; LINE_WIDTH: 0.138634
G1 X62.669 Y45.614 E.0008
; LINE_WIDTH: 0.170485
G1 X62.848 Y45.747 E.00232
G1 X62.99 Y45.725 F30000
; LINE_WIDTH: 0.128873
G1 F14198
G3 X62.63 Y45.651 I1.406 J-7.732 E.00258
G1 X64.757 Y45.747 F30000
; LINE_WIDTH: 0.150614
G1 F14198
G1 X64.976 Y45.591 E.00236
; LINE_WIDTH: 0.112343
G1 X65.071 Y45.52 E.00067
G1 X66.871 Y42.907 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14198
G1 X66.871 Y41.278 E.05401
G1 X66.096 Y40.503 E.03637
G1 X66.372 Y40.503 E.00916
G1 X66.573 Y40.801 E.01193
G1 X65.551 Y41.823 E.04793
G2 X64.116 Y41.121 I-2.101 J2.475 E.05357
G1 X66.65 Y40.191 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114395
G1 F14198
G1 X66.764 Y40.358 E.00118
G1 X67.016 Y40.612 F30000
; LINE_WIDTH: 0.114192
G1 F14198
G1 X67.188 Y40.726 E.0012
; WIPE_START
G1 F15000
G1 X67.016 Y40.612 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.572 Y45.176 Z1.8 F30000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.550061
G1 F12422.582
G1 X68.799 Y45.485 E.01583
G1 X68.962 Y45.498 E.00675
; LINE_WIDTH: 0.528867
G1 F12964.381
G1 X69.125 Y45.511 E.00647
; LINE_WIDTH: 0.495094
G1 F13932.69
G1 X69.467 Y45.531 E.01263
; LINE_WIDTH: 0.446822
G1 F14198
G1 X70.156 Y45.552 E.02266
G1 X71.167 Y45.532 E.03331
; LINE_WIDTH: 0.493996
G1 F13966.607
G1 X71.509 Y45.511 E.01257
; LINE_WIDTH: 0.528125
G1 F12984.204
G1 X71.681 Y45.498 E.00683
; LINE_WIDTH: 0.554959
G1 F12303.768
G1 X71.844 Y45.485 E.00682
; LINE_WIDTH: 0.547814
G1 F12477.885
G1 X72.071 Y45.177 E.01575
G1 X75.487 Y45.463 F30000
; LINE_WIDTH: 0.108068
G1 F14198
G1 X75.59 Y45.548 E.00071
; LINE_WIDTH: 0.138634
G1 X75.669 Y45.614 E.0008
; LINE_WIDTH: 0.170485
G1 X75.848 Y45.747 E.00232
G1 X75.99 Y45.725 F30000
; LINE_WIDTH: 0.128873
G1 F14198
G3 X75.63 Y45.651 I1.407 J-7.736 E.00258
G1 X77.66 Y45.731 F30000
; LINE_WIDTH: 0.183544
G1 F14198
G2 X78.552 Y45.497 I-4.576 J-19.273 E.01057
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.293128
G1 F14198
G3 X78.139 Y45.583 I-1.032 J-1.792 E.00317
; LINE_WIDTH: 0.260971
G1 X78.064 Y45.616 E.00146
; LINE_WIDTH: 0.235866
G1 X77.704 Y45.747 E.00602
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.335427
G1 F14198
G2 X78.733 Y45.079 I-.791 J-1.295 E.01508
G1 X78.744 Y45.064 E.00045
; LINE_WIDTH: 0.299068
G2 X78.851 Y44.875 I-2.634 J-1.612 E.00454
G1 X78.855 Y44.865 E.00021
; LINE_WIDTH: 0.247807
G2 X78.914 Y44.717 I-1.954 J-.859 E.00266
; LINE_WIDTH: 0.197123
G1 X79.009 Y44.389 E.0043
G1 X78.994 Y44.386 F30000
; LINE_WIDTH: 0.112323
G1 F14198
G3 X78.824 Y45.199 I-17.911 J-3.306 E.0047
G1 X78.994 Y42.719 F30000
; LINE_WIDTH: 0.112265
G1 F14198
G2 X78.929 Y42.391 I-7.006 J1.215 E.00189
G1 X78.907 Y42.446 F30000
; LINE_WIDTH: 0.138765
G1 F14198
G1 X78.834 Y42.353 E.00092
; LINE_WIDTH: 0.112281
G1 X78.761 Y42.261 E.00067
G1 X78.907 Y42.446 F30000
; LINE_WIDTH: 0.165064
G1 F14198
G1 X79.016 Y42.599 E.00187
G1 X76.176 Y40.503 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14198
G1 X74.547 Y40.503 E.05401
G1 X73.772 Y41.279 E.03637
G1 X73.772 Y41.002 E.00918
G1 X74.071 Y40.802 E.01192
G1 X75.094 Y41.826 E.04801
G2 X74.393 Y43.259 I1.655 J1.698 E.05398
G1 X73.455 Y40.726 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114294
G1 F14198
G1 X73.627 Y40.611 E.0012
G1 X73.809 Y40.358 F30000
; LINE_WIDTH: 0.110092
G1 F14198
G1 X73.91 Y40.314 E.0006
G1 X73.997 Y40.182 E.00086
; WIPE_START
G1 F15000
G1 X73.91 Y40.314 E-.44759
G1 X73.809 Y40.358 E-.31241
; WIPE_END
G1 E-.04 F1800
G1 X73.995 Y33.921 Z1.8 F30000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.116284
G1 F14198
G1 X73.879 Y33.747 E.00125
G1 X73.627 Y33.495 F30000
; LINE_WIDTH: 0.114234
G1 F14198
G1 X73.456 Y33.38 E.0012
G1 X73.772 Y31.199 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14198
G1 X73.772 Y32.827 E.05401
G1 X74.547 Y33.603 E.03637
G1 X74.271 Y33.603 E.00915
G2 X74.071 Y33.304 I-.461 J.093 E.01225
G1 X75.094 Y32.28 E.04801
G3 X74.393 Y30.847 I1.753 J-1.746 E.0539
G1 X75.487 Y28.643 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112319
G1 F14198
G1 X75.578 Y28.568 E.00067
; LINE_WIDTH: 0.138804
G1 X75.669 Y28.493 E.00092
; LINE_WIDTH: 0.170208
G1 X75.847 Y28.359 E.00231
G1 X75.988 Y28.381 F30000
; LINE_WIDTH: 0.128198
G1 F14198
G2 X75.629 Y28.455 I1.447 J7.946 E.00254
G1 X77.662 Y28.376 F30000
; LINE_WIDTH: 0.183487
G1 F14198
G3 X78.549 Y28.607 I-4.589 J19.417 E.01051
G1 X78.277 Y28.595 F30000
; LINE_WIDTH: 0.293148
G1 F14198
G2 X78.14 Y28.523 I-1.034 J1.796 E.00317
; LINE_WIDTH: 0.260958
G1 X78.064 Y28.49 E.00146
; LINE_WIDTH: 0.235836
G1 X77.707 Y28.36 E.00598
G1 X78.277 Y28.595 F30000
; LINE_WIDTH: 0.334995
G1 F14198
G3 X78.759 Y29.066 I-.778 J1.279 E.01618
; LINE_WIDTH: 0.296316
G3 X78.851 Y29.231 I-2.288 J1.381 E.00391
G1 X78.855 Y29.241 E.00021
; LINE_WIDTH: 0.247745
G3 X78.914 Y29.388 I-1.956 J.859 E.00266
; LINE_WIDTH: 0.197158
G1 X79.009 Y29.717 E.0043
G1 X78.994 Y29.719 F30000
; LINE_WIDTH: 0.112338
G1 F14198
G2 X78.825 Y28.908 I-18.531 J3.424 E.00469
G1 X78.994 Y31.386 F30000
; LINE_WIDTH: 0.112242
G1 F14198
G3 X78.929 Y31.715 I-7.017 J-1.217 E.00189
G1 X78.907 Y31.66 F30000
; LINE_WIDTH: 0.16516
G1 F14198
G1 X79.016 Y31.507 E.00187
G1 X78.907 Y31.66 F30000
; LINE_WIDTH: 0.138891
G1 F14198
G1 X78.834 Y31.753 E.00093
; LINE_WIDTH: 0.112349
G1 X78.76 Y31.845 E.00067
; WIPE_START
G1 F15000
G1 X78.834 Y31.753 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X82.828 Y30.546 Z1.8 F30000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.430527
G1 F14198
G1 X82.822 Y33.358 E.08883
G1 X82.828 Y30.546 F30000
; LINE_WIDTH: 0.384397
G1 F14198
G1 X82.991 Y30.462 E.0051
G1 X82.871 Y38.227 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14198
G1 X82.871 Y39.855 E.05401
G1 X82.327 Y40.399 E.02552
G1 X82.258 Y40.399 E.00231
G3 X82.124 Y40.603 I-.169 J.035 E.00897
G1 X81.547 Y40.603 E.01913
G1 X78.736 Y37.792 E.13186
G2 X78.736 Y36.314 I-8.013 J-.739 E.04909
G1 X81.547 Y33.503 E.13186
G1 X82.124 Y33.503 E.01913
G3 X82.259 Y33.707 I-.035 J.17 E.009
G1 X82.327 Y33.707 E.00228
G1 X82.871 Y34.251 E.02551
G1 X82.871 Y35.879 E.05401
G1 X82.822 Y40.747 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.431707
G1 F14198
G1 X82.82 Y43.552 E.08885
; LINE_WIDTH: 0.408745
G1 X82.899 Y43.609 E.00289
; LINE_WIDTH: 0.369195
G1 X82.977 Y43.666 E.00258
; WIPE_START
G1 F15000
G1 X82.899 Y43.609 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X78.369 Y37.466 Z1.8 F30000
G1 X72.074 Y28.93 Z1.8
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.547525
G1 F12485.03
G1 X71.847 Y28.622 E.01576
; LINE_WIDTH: 0.554661
G1 F12310.928
G1 X71.682 Y28.608 E.00687
; LINE_WIDTH: 0.527605
G1 F12998.138
G1 X71.509 Y28.595 E.00688
; LINE_WIDTH: 0.493375
G1 F13985.872
G1 X71.167 Y28.574 E.01255
; LINE_WIDTH: 0.446235
G1 F14198
G1 X70.156 Y28.554 E.03326
G1 X69.467 Y28.575 E.02263
; LINE_WIDTH: 0.49455
G1 F13949.498
G1 X69.125 Y28.595 E.01262
; LINE_WIDTH: 0.528424
G1 F12976.214
G1 X68.961 Y28.608 E.0065
; LINE_WIDTH: 0.552313
G1 F12367.668
G1 X68.797 Y28.621 E.00682
G1 X68.57 Y28.929 E.01589
G1 X65.071 Y28.586 F30000
; LINE_WIDTH: 0.112319
G1 F14198
G1 X64.976 Y28.515 E.00067
; LINE_WIDTH: 0.150556
G1 X64.758 Y28.359 E.00236
G1 X62.989 Y28.381 F30000
; LINE_WIDTH: 0.128618
G1 F14198
G2 X62.63 Y28.454 I1.521 J8.339 E.00256
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.170342
G1 F14198
G1 X62.848 Y28.359 E.00232
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.138797
G1 F14198
G1 X62.578 Y28.568 E.00092
; LINE_WIDTH: 0.112285
G1 X62.487 Y28.643 E.00067
G1 X61.681 Y29.314 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F14198
G1 X61.959 Y28.896 E.01542
G1 X62.085 Y28.773 E.00542
G1 X62 Y28.661 E.00432
G1 X62.022 Y28.547 E.00357
G1 X60.932 Y28.547 E.03349
G1 X60.889 Y28.876 E.01018
G1 X61.307 Y29.222 E.01668
G1 X61.396 Y29.34 E.00454
G1 X61.562 Y29.255 E.00571
G1 X61.627 Y29.287 E.00223
G1 X61.469 Y29.759 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114613
G1 F14198
G1 X61.558 Y29.907 E.00101
G1 X61.564 Y30.003 E.00056
G1 X61.627 Y31.471 F30000
; LINE_WIDTH: 0.146556
G1 F14198
G1 X61.758 Y31.662 E.00196
; LINE_WIDTH: 0.112316
G1 X61.828 Y31.758 E.00067
G1 X64.468 Y33.603 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14198
G1 X66.096 Y33.603 E.05401
G1 X66.871 Y32.827 E.03637
G1 X66.871 Y33.097 E.00895
G2 X66.573 Y33.304 I.1 J.463 E.01237
G1 X65.55 Y32.281 E.048
G3 X64.116 Y32.985 I-1.773 J-1.797 E.0539
G1 X66.65 Y33.915 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114442
G1 F14198
G1 X66.763 Y33.747 E.00118
G1 X67.016 Y33.489 F30000
; LINE_WIDTH: 0.117288
G1 F14198
G1 X67.207 Y33.363 E.00139
; WIPE_START
G1 F15000
G1 X67.016 Y33.489 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.198 Y35.303 Z1.8 F30000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.547973
G1 F12473.96
G1 X61.89 Y35.531 E.01575
; LINE_WIDTH: 0.554961
G1 F12303.713
G1 X61.877 Y35.694 E.00681
; LINE_WIDTH: 0.528118
G1 F12984.41
G1 X61.863 Y35.866 E.00683
; LINE_WIDTH: 0.494009
G1 F13966.216
G1 X61.843 Y36.207 E.01257
; LINE_WIDTH: 0.446822
G1 F14198
G1 X61.822 Y37.219 E.03331
G1 X61.843 Y37.907 E.02266
; LINE_WIDTH: 0.495081
G1 F13933.092
G1 X61.864 Y38.249 E.01263
; LINE_WIDTH: 0.528875
G1 F12964.164
G1 X61.877 Y38.412 E.00647
; LINE_WIDTH: 0.549929
G1 F12425.828
G1 X61.89 Y38.575 E.00675
G1 X62.198 Y38.802 E.01582
; WIPE_START
G1 X61.89 Y38.575 E-.53275
G1 X61.877 Y38.412 E-.22725
; WIPE_END
G1 E-.04 F1800
G17
G3 Z1.8 I1.04 J-.633 P1  F30000
G1 X57.822 Y31.747 Z1.8
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.43172
G1 F14198
G1 X57.822 Y28.747 E.09505
; LINE_WIDTH: 0.470618
G1 X57.855 Y28.586 E.00573
G1 X57.935 Y28.57 E.00287
; LINE_WIDTH: 0.44836
G1 X58.016 Y28.553 E.00272
; LINE_WIDTH: 0.432121
G3 X59.853 Y28.553 I.912 J66.896 E.05826
G1 X60.042 Y28.559 E.00598
; LINE_WIDTH: 0.473453
G3 X60.528 Y28.612 I-.291 J4.894 E.01718
; CHANGE_LAYER
; Z_HEIGHT: 1.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F14633.045
G1 X60.042 Y28.559 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 8/40
; update layer progress
M73 L8
M991 S0 P7 ;notify layer change
G17
G3 Z1.8 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X70.616 Y41.645
G1 Z1.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13763
G1 X70.133 Y41.649 E.01601
G3 X70.177 Y32.454 I.198 J-4.597 E.46779
G3 X70.636 Y32.461 I.161 J4.209 E.01524
G3 X70.676 Y41.641 I-.304 J4.591 E.45796
G1 X70.493 Y41.255 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.149 Y41.258 E.01056
G3 X70.191 Y32.846 I.182 J-4.205 E.39642
G3 X70.609 Y32.853 I.146 J3.827 E.01285
G3 X70.609 Y41.252 I-.278 J4.2 E.38922
G1 X70.553 Y41.253 E.00171
; WIPE_START
M204 S10000
G1 X70.149 Y41.258 E-.15345
G1 X69.691 Y41.216 E-.17467
G1 X69.465 Y41.175 E-.08745
G1 X69.021 Y41.057 E-.17471
G1 X68.63 Y40.907 E-.15881
G1 X68.604 Y40.895 E-.01089
; WIPE_END
G1 E-.04 F1800
G1 X67.713 Y33.315 Z2 F30000
G1 X67.267 Y29.532 Z2
G1 Z1.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13763
G1 X68.24 Y29.224 E.03384
G3 X70.16 Y28.952 I2.225 J8.803 E.06444
G3 X73.424 Y29.547 I.103 J8.692 E.11074
G1 X73.424 Y33.113 E.11828
G1 X72.35 Y32.595 E.03955
G2 X68.496 Y32.508 I-2.03 J4.52 E.13135
G2 X67.22 Y33.113 I6.103 J14.535 E.04686
G1 X67.22 Y29.557 E.11795
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.813 J7.835 E.08027
G3 X73.032 Y29.83 I.131 J7.915 E.08977
G1 X73.032 Y32.488 E.08168
G2 X71.383 Y31.871 I-3.067 J5.676 E.05426
G2 X67.612 Y32.488 I-1.038 J5.483 E.11986
G1 X67.612 Y29.89 E.07983
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.29781
G1 X68.942 Y29.467 E-.23427
G1 X69.536 Y29.384 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X72.602 Y36.373 Z2 F30000
G1 X74.262 Y40.155 Z2
G1 Z1.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13763
G1 X74.78 Y39.081 E.03955
G2 X74.866 Y35.227 I-4.52 J-2.029 E.13134
G2 X74.262 Y33.951 I-14.549 J6.11 E.04686
G1 X77.827 Y33.951 E.11828
G3 X78.345 Y35.923 I-8.927 J3.395 E.06775
G3 X77.828 Y40.155 I-8.624 J1.094 E.1429
G1 X74.322 Y40.155 E.11629
G1 X74.886 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X75.387 Y38.576 I-7.025 J-3.667 E.03962
G2 X74.886 Y34.343 I-5.307 J-1.518 E.13449
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.316 J2.71 E.17009
G1 X74.946 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X75.23 Y39.025 E-.30053
G1 X75.387 Y38.576 E-.18059
G1 X75.494 Y38.16 E-.16332
G1 X75.543 Y37.86 E-.11557
; WIPE_END
G1 E-.04 F1800
G1 X78.789 Y30.952 Z2 F30000
G1 X78.918 Y30.676 Z2
G1 Z1.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13763
G1 X78.872 Y31.018 E.01145
G3 X76.682 Y28.455 I-2.049 J-.466 E.30826
G3 X77.05 Y28.462 I.133 J2.463 E.0122
G3 X78.923 Y30.617 I-.227 J2.089 E.10412
G1 X78.525 Y30.518 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.53 Y30.628 E.00339
G3 X76.708 Y28.846 I-1.708 J-.076 E.24167
G3 X77.009 Y28.853 I.107 J2.017 E.00925
G3 X78.516 Y30.327 I-.187 J1.699 E.0698
G1 X78.522 Y30.458 E.00405
; WIPE_START
M204 S10000
G1 X78.53 Y30.628 E-.06477
G1 X78.49 Y30.93 E-.11542
G1 X78.398 Y31.216 E-.11431
G1 X78.257 Y31.483 E-.11493
G1 X78.07 Y31.721 E-.11484
G1 X77.823 Y31.938 E-.1248
G1 X77.588 Y32.082 E-.10485
G1 X77.573 Y32.088 E-.00609
; WIPE_END
G1 E-.04 F1800
G1 X75.757 Y39.502 Z2 F30000
G1 X74.727 Y43.708 Z2
G1 Z1.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13763
G1 X74.729 Y43.367 E.01131
G3 X76.682 Y41.455 I2.094 J.185 E.09871
G3 X77.05 Y41.462 I.133 J2.463 E.0122
G3 X74.732 Y43.768 I-.227 J2.089 E.31381
G1 X75.118 Y43.655 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.119 Y43.402 E.00778
G3 X76.708 Y41.846 I1.703 J.15 E.07439
G3 X77.009 Y41.853 I.107 J2.017 E.00925
G3 X75.12 Y43.715 I-.187 J1.699 E.23674
; WIPE_START
M204 S10000
G1 X75.119 Y43.402 E-.11898
G1 X75.172 Y43.103 E-.11541
G1 X75.276 Y42.821 E-.11433
G1 X75.347 Y42.687 E-.05748
G1 X75.522 Y42.441 E-.11488
G1 X75.738 Y42.229 E-.11486
G1 X75.988 Y42.059 E-.11486
G1 X76.01 Y42.049 E-.0092
; WIPE_END
G1 E-.04 F1800
G1 X68.432 Y41.139 Z2 F30000
G1 X67.22 Y40.993 Z2
G1 Z1.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13763
G1 X68.293 Y41.511 E.03955
G2 X72.149 Y41.597 I2.03 J-4.52 E.13141
G2 X73.424 Y40.993 I-6.098 J-14.52 E.0468
G1 X73.424 Y44.559 E.11828
G3 X71.452 Y45.076 I-3.395 J-8.927 E.06775
G3 X67.22 Y44.559 I-1.104 J-8.544 E.14292
G1 X67.22 Y41.053 E.11629
G1 X67.612 Y41.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X68.798 Y42.119 I3.668 J-7.029 E.03962
G2 X73.032 Y41.617 I1.518 J-5.311 E.13448
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.316 E.17009
G1 X67.612 Y41.677 E.07983
; WIPE_START
M204 S10000
G1 X68.35 Y41.962 E-.30053
G1 X68.798 Y42.119 E-.18058
G1 X69.493 Y42.278 E-.27082
G1 X69.514 Y42.28 E-.00807
; WIPE_END
G1 E-.04 F1800
G1 X65.918 Y43.676 Z2 F30000
G1 Z1.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13763
G1 X65.872 Y44.018 E.01145
G3 X63.682 Y41.455 I-2.049 J-.466 E.30826
G3 X64.05 Y41.462 I.133 J2.463 E.0122
G3 X65.923 Y43.617 I-.227 J2.089 E.10412
G1 X65.529 Y43.611 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.53 Y43.628 E.00054
G3 X63.708 Y41.846 I-1.708 J-.076 E.24167
G3 X64.009 Y41.853 I.107 J2.017 E.00925
G3 X65.516 Y43.327 I-.187 J1.699 E.0698
G1 X65.527 Y43.551 E.00691
; WIPE_START
M204 S10000
G1 X65.53 Y43.628 E-.02943
G1 X65.49 Y43.93 E-.11542
G1 X65.398 Y44.216 E-.11431
G1 X65.257 Y44.483 E-.11493
G1 X65.07 Y44.721 E-.11484
G1 X64.823 Y44.938 E-.1248
G1 X64.588 Y45.082 E-.10485
G1 X64.488 Y45.126 E-.04142
; WIPE_END
G1 E-.04 F1800
G1 X62.801 Y40.107 Z2 F30000
G1 Z1.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13763
G1 X62.492 Y39.135 E.03384
G3 X62.299 Y38.183 I9.252 J-2.375 E.03223
G3 X62.816 Y33.951 I8.543 J-1.104 E.14292
G1 X66.381 Y33.951 E.11828
G1 X65.864 Y35.023 E.03948
G2 X65.777 Y38.879 I4.519 J2.032 E.13141
G2 X66.381 Y40.155 I14.525 J-6.098 E.04686
G1 X62.826 Y40.155 E.11795
G1 X63.099 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.316 J-2.71 E.17009
G1 X65.757 Y34.343 E.08168
G2 X65.256 Y35.53 I7.033 J3.67 E.03963
G2 X65.757 Y39.763 I5.308 J1.518 E.13448
G1 X63.159 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X62.87 Y39.034 E-.29781
G1 X62.736 Y38.433 E-.23427
G1 X62.652 Y37.839 E-.22792
; WIPE_END
G1 E-.04 F1800
G1 X65.579 Y31.692 Z2 F30000
G1 Z1.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13763
G1 X65.477 Y31.848 E.00616
G3 X63.682 Y28.455 I-1.655 J-1.296 E.27755
G3 X64.05 Y28.462 I.133 J2.463 E.0122
G3 X65.68 Y31.536 I-.227 J2.089 E.13594
G1 X65.611 Y31.642 E.00418
G1 X65.254 Y31.487 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.07 Y31.721 E.00915
G3 X63.708 Y28.846 I-1.248 J-1.169 E.20448
G3 X64.009 Y28.853 I.107 J2.017 E.00925
G3 X65.285 Y31.436 I-.187 J1.699 E.10529
; WIPE_START
M204 S10000
G1 X65.07 Y31.721 E-.13573
G1 X64.823 Y31.938 E-.12476
G1 X64.588 Y32.082 E-.10485
G1 X64.45 Y32.144 E-.05752
G1 X64.16 Y32.229 E-.11491
G1 X63.859 Y32.263 E-.11481
G1 X63.578 Y32.241 E-.10743
; WIPE_END
G1 E-.04 F1800
G1 X60.653 Y39.291 Z2 F30000
G1 X58.22 Y45.155 Z2
G1 Z1.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13763
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.019 J-1.606 E.08238
G1 X61.424 Y30.537 E.43229
G2 X59.837 Y28.951 I-1.606 J.019 E.08238
G1 X58.22 Y28.951 E.05367
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12591
G1 X77.838 Y28.156 E.67719
G3 X79.22 Y29.564 I-.018 J1.4 E.07261
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.944 Y30.175 I.191 J1.791 E.01734
G3 X83.22 Y30.569 I-.138 J.39 E.017
G1 X83.22 Y43.537 E.43019
G3 X82.806 Y43.951 I-.402 J.012 E.02174
G1 X82.424 Y43.951 E.01268
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.11911
G3 X77.81 Y45.951 I-1.401 J.008 E.07356
G1 X57.424 Y45.951 E.67626
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.009 J-1.213 E.05802
G1 X61.032 Y30.547 E.3998
G2 X59.827 Y29.343 I-1.213 J.009 E.05802
G1 X58.612 Y29.343 E.03735
M73 P57 R6
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X77.846 Y27.764 E.63955
G3 X79.612 Y29.557 I-.026 J1.792 E.08574
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.904 Y29.767 I.392 J8.325 E.02682
G3 X83.612 Y30.558 I-.096 J.798 E.03562
G1 X83.612 Y43.547 E.39911
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.0985
G3 X77.817 Y46.343 I-1.793 J.001 E.08661
G1 X57.032 Y46.343 E.63869
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46248
G1 X60.073 Y44.737 E-.09404
G1 X60.314 Y44.659 E-.09613
G1 X60.533 Y44.532 E-.09617
G1 X60.555 Y44.512 E-.01118
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z2 F30000
G1 Z1.6
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.43172
G1 F13763
G1 X57.822 Y42.358 E.09505
G1 X57.822 Y45.358 F30000
; LINE_WIDTH: 0.470633
G1 F13763
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432212
G2 X59.853 Y45.553 I.913 J-71.999 E.05828
G1 X60.042 Y45.547 E.00598
; LINE_WIDTH: 0.473561
G2 X60.528 Y45.494 I-.292 J-4.898 E.01717
G1 X61.674 Y44.817 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13763
G1 X61.55 Y44.849 E.00392
G1 X61.385 Y44.76 E.00578
G1 X61.141 Y45.048 E.01161
G1 X60.887 Y45.221 E.00943
G1 X60.932 Y45.559 E.01048
G1 X62.009 Y45.559 E.0331
G1 X61.99 Y45.441 E.00366
G1 X62.081 Y45.328 E.00446
G3 X61.708 Y44.866 I2.257 J-2.201 E.01828
G1 X61.469 Y44.347 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114541
G1 F13763
G2 X61.559 Y44.17 I-.43 J-.33 E.00116
G1 X61.564 Y44.102 E.0004
G1 X61.627 Y42.635 F30000
; LINE_WIDTH: 0.146577
G1 F13763
G1 X61.758 Y42.443 E.00196
; LINE_WIDTH: 0.112332
G1 X61.828 Y42.348 E.00067
G1 X64.116 Y41.121 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13763
G3 X65.551 Y41.823 I-.666 J3.179 E.05357
G1 X66.573 Y40.801 E.04792
G1 X66.372 Y40.503 E.01193
G1 X66.096 Y40.503 E.00915
G1 X66.871 Y41.279 E.03637
G1 X66.871 Y42.907 E.05401
G1 X67.188 Y40.726 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114244
G1 F13763
G1 X67.016 Y40.612 E.0012
G1 X66.763 Y40.358 F30000
; LINE_WIDTH: 0.114466
G1 F13763
G1 X66.65 Y40.19 E.00118
; WIPE_START
G1 F15000
G1 X66.763 Y40.358 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.198 Y38.802 Z2 F30000
G1 Z1.6
G1 E.8 F1800
; LINE_WIDTH: 0.549808
G1 F12428.785
G1 X61.89 Y38.575 E.01581
G1 X61.877 Y38.412 E.00675
; LINE_WIDTH: 0.528875
G1 F12964.164
G1 X61.864 Y38.249 E.00647
; LINE_WIDTH: 0.495081
G1 F13763
G1 X61.843 Y37.907 E.01263
; LINE_WIDTH: 0.447025
G1 X61.822 Y36.887 E.03361
G1 X61.843 Y36.194 E.02281
; LINE_WIDTH: 0.499475
G1 X61.868 Y35.806 E.01448
; LINE_WIDTH: 0.546578
G1 F12508.506
G1 X61.89 Y35.531 E.01133
G1 X62.198 Y35.303 E.01571
G1 X61.828 Y31.759 F30000
; LINE_WIDTH: 0.112355
G1 F13763
G1 X61.759 Y31.663 E.00067
; LINE_WIDTH: 0.146691
G1 X61.627 Y31.471 E.00196
G1 X61.564 Y30.003 F30000
; LINE_WIDTH: 0.11464
G1 F13763
G1 X61.558 Y29.907 E.00056
G1 X61.469 Y29.759 E.00101
G1 X61.681 Y29.314 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13763
G1 X61.96 Y28.896 E.01543
G1 X62.085 Y28.773 E.0054
G1 X62 Y28.662 E.0043
G1 X62.023 Y28.547 E.00358
G1 X60.932 Y28.547 E.03351
G1 X60.889 Y28.876 E.01018
G1 X61.288 Y29.2 E.0158
G1 X61.394 Y29.341 E.00541
G1 X61.562 Y29.255 E.0058
G1 X61.627 Y29.287 E.00223
G1 X62.487 Y28.643 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112267
G1 F13763
G1 X62.578 Y28.568 E.00067
; LINE_WIDTH: 0.138772
G1 X62.669 Y28.493 E.00092
; LINE_WIDTH: 0.170329
G1 X62.848 Y28.359 E.00232
G1 X62.989 Y28.381 F30000
; LINE_WIDTH: 0.128638
G1 F13763
G2 X62.629 Y28.455 I1.364 J7.516 E.00257
G1 X60.528 Y28.612 F30000
; LINE_WIDTH: 0.473426
G1 F13763
G2 X60.042 Y28.559 I-.778 J4.837 E.01718
; LINE_WIDTH: 0.432097
G1 X59.853 Y28.553 E.00598
G2 X58.016 Y28.553 I-.926 J72.082 E.05826
; LINE_WIDTH: 0.448345
G1 X57.935 Y28.57 E.00272
; LINE_WIDTH: 0.470611
G1 X57.855 Y28.586 E.00287
G1 X57.822 Y28.747 E.00573
; LINE_WIDTH: 0.43172
G1 X57.822 Y31.747 E.09505
; WIPE_START
G1 F15000
G1 X57.822 Y29.747 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X64.758 Y28.359 Z2 F30000
G1 Z1.6
G1 E.8 F1800
; LINE_WIDTH: 0.150512
G1 F13763
G1 X64.976 Y28.515 E.00235
; LINE_WIDTH: 0.112318
G1 X65.071 Y28.586 E.00067
G1 X66.871 Y31.199 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13763
G1 X66.871 Y32.827 E.05401
G1 X66.096 Y33.603 E.03637
G1 X66.372 Y33.603 E.00915
G1 X66.573 Y33.304 E.01193
G1 X65.55 Y32.281 E.04801
G3 X64.116 Y32.985 I-1.772 J-1.796 E.0539
G1 X66.65 Y33.916 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114457
G1 F13763
G1 X66.763 Y33.747 E.00118
G1 X67.016 Y33.494 F30000
; LINE_WIDTH: 0.114253
G1 F13763
G1 X67.188 Y33.379 E.0012
; WIPE_START
G1 F15000
G1 X67.016 Y33.494 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.57 Y28.929 Z2 F30000
G1 Z1.6
G1 E.8 F1800
; LINE_WIDTH: 0.552725
G1 F12357.673
G1 X68.797 Y28.622 E.01589
G1 X68.961 Y28.608 E.00684
; LINE_WIDTH: 0.528357
G1 F12978.006
G1 X69.125 Y28.595 E.00651
; LINE_WIDTH: 0.494477
G1 F13763
G1 X69.467 Y28.575 E.01261
; LINE_WIDTH: 0.446359
G1 X70.488 Y28.554 E.03355
G1 X71.18 Y28.575 E.02277
; LINE_WIDTH: 0.498739
G1 X71.568 Y28.599 E.01446
; LINE_WIDTH: 0.549842
G1 F12427.961
G1 X71.847 Y28.622 E.01155
G1 X72.074 Y28.929 E.0158
G1 X75.487 Y28.643 F30000
; LINE_WIDTH: 0.112315
G1 F13763
G1 X75.578 Y28.568 E.00067
; LINE_WIDTH: 0.138791
G1 X75.669 Y28.493 E.00092
; LINE_WIDTH: 0.170184
G1 X75.847 Y28.359 E.00231
G1 X75.988 Y28.381 F30000
; LINE_WIDTH: 0.128141
G1 F13763
G2 X75.629 Y28.455 I1.45 J7.96 E.00254
G1 X77.662 Y28.378 F30000
; LINE_WIDTH: 0.181155
G1 F13763
G1 X78.567 Y28.62 E.01056
G1 X78.719 Y28.766 F30000
; LINE_WIDTH: 0.190246
G1 F13763
G3 X78.999 Y29.719 I-6.866 J2.538 E.01193
G1 X78.994 Y29.719 F30000
; LINE_WIDTH: 0.112339
G1 F13763
G2 X78.825 Y28.907 I-17.896 J3.303 E.0047
G1 X78.744 Y29.042 F30000
; LINE_WIDTH: 0.299799
G1 F13763
G3 X78.853 Y29.235 I-2.622 J1.605 E.00464
; LINE_WIDTH: 0.241469
G3 X79.015 Y29.667 I-5.49 J2.31 E.00748
G1 X78.744 Y29.042 F30000
; LINE_WIDTH: 0.335435
G1 F13763
G1 X78.733 Y29.027 E.00044
G2 X78.277 Y28.595 I-1.248 J.863 E.01508
; LINE_WIDTH: 0.293155
G2 X78.139 Y28.523 I-1.032 J1.793 E.00317
; LINE_WIDTH: 0.260958
G1 X78.064 Y28.49 E.00146
; LINE_WIDTH: 0.235854
G1 X77.706 Y28.36 E.006
G1 X78.994 Y31.386 F30000
; LINE_WIDTH: 0.112241
G1 F13763
G3 X78.929 Y31.715 I-7.014 J-1.216 E.00189
G1 X78.907 Y31.66 F30000
; LINE_WIDTH: 0.165119
G1 F13763
G1 X79.016 Y31.507 E.00187
G1 X78.907 Y31.66 F30000
; LINE_WIDTH: 0.138854
G1 F13763
G1 X78.834 Y31.752 E.00092
; LINE_WIDTH: 0.112319
G1 X78.76 Y31.845 E.00067
G1 X76.176 Y33.603 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13763
G1 X74.547 Y33.603 E.05401
G1 X73.772 Y32.827 E.03637
G1 X73.772 Y33.103 E.00916
G1 X74.07 Y33.304 E.01193
G1 X75.094 Y32.28 E.04804
G3 X74.393 Y30.847 I1.759 J-1.749 E.05389
G1 X73.455 Y33.38 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.115798
G1 F13763
G1 X73.627 Y33.496 E.00123
G1 X73.81 Y33.747 F30000
; LINE_WIDTH: 0.120418
G1 F13763
G1 X73.91 Y33.791 E.00069
G1 X73.995 Y33.921 E.00098
; WIPE_START
G1 F15000
G1 X73.91 Y33.791 E-.44588
G1 X73.81 Y33.747 E-.31412
; WIPE_END
G1 E-.04 F1800
G1 X73.997 Y40.182 Z2 F30000
G1 Z1.6
G1 E.8 F1800
; LINE_WIDTH: 0.114554
G1 F13763
G1 X73.88 Y40.358 E.00124
G1 X73.627 Y40.611 F30000
; LINE_WIDTH: 0.114314
G1 F13763
G1 X73.455 Y40.726 E.0012
G1 X74.393 Y43.259 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13763
G3 X75.094 Y41.826 I2.357 J.265 E.05398
G1 X74.071 Y40.802 E.04801
G1 X73.772 Y41.002 E.01193
G1 X73.772 Y41.279 E.00918
G1 X74.547 Y40.503 E.03637
G1 X76.176 Y40.503 E.05401
G1 X78.76 Y42.261 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.110744
G1 F13763
G1 X78.855 Y42.38 E.00084
; LINE_WIDTH: 0.147163
G1 X78.926 Y42.472 E.00098
; LINE_WIDTH: 0.170745
G1 X79.016 Y42.599 E.00162
G1 X78.994 Y42.719 F30000
; LINE_WIDTH: 0.112265
G1 F13763
G2 X78.929 Y42.391 I-7.01 J1.216 E.00189
G1 X78.994 Y44.386 F30000
; LINE_WIDTH: 0.112321
G1 F13763
G3 X78.825 Y45.199 I-17.917 J-3.307 E.0047
G1 X78.743 Y45.064 F30000
; LINE_WIDTH: 0.298827
G1 F13763
G2 X78.851 Y44.875 I-2.446 J-1.514 E.00453
G1 X78.855 Y44.865 E.00021
; LINE_WIDTH: 0.247772
G2 X78.914 Y44.717 I-1.955 J-.859 E.00266
; LINE_WIDTH: 0.19713
G1 X79.009 Y44.389 E.0043
G1 X78.743 Y45.064 F30000
; LINE_WIDTH: 0.334397
G1 F13763
G1 X78.72 Y45.098 E.00098
G3 X78.25 Y45.525 I-1.212 J-.859 E.01521
; LINE_WIDTH: 0.281576
G3 X78.085 Y45.608 I-1.64 J-3.082 E.00359
; LINE_WIDTH: 0.236702
G3 X77.704 Y45.747 I-2.033 J-4.981 E.00639
G1 X77.66 Y45.731 F30000
; LINE_WIDTH: 0.183587
G1 F13763
G2 X78.552 Y45.497 I-4.893 J-20.438 E.01057
G1 X75.99 Y45.725 F30000
; LINE_WIDTH: 0.128848
G1 F13763
G3 X75.63 Y45.651 I1.4 J-7.703 E.00258
G1 X75.669 Y45.613 F30000
; LINE_WIDTH: 0.170384
G1 F13763
G1 X75.848 Y45.747 E.00232
G1 X75.669 Y45.613 F30000
; LINE_WIDTH: 0.138503
G1 F13763
G1 X75.59 Y45.548 E.0008
; LINE_WIDTH: 0.108012
G1 X75.487 Y45.463 E.00071
G1 X72.071 Y45.177 F30000
; LINE_WIDTH: 0.547699
G1 F12480.71
G1 X71.844 Y45.485 E.01575
; LINE_WIDTH: 0.554959
G1 F12303.768
G1 X71.681 Y45.498 E.00681
; LINE_WIDTH: 0.528125
G1 F12984.204
G1 X71.509 Y45.511 E.00683
; LINE_WIDTH: 0.493996
G1 F13763
G1 X71.167 Y45.532 E.01257
; LINE_WIDTH: 0.446888
G1 X70.156 Y45.552 E.03331
G1 X69.463 Y45.531 E.0228
; LINE_WIDTH: 0.499475
G1 X69.075 Y45.507 E.01448
; LINE_WIDTH: 0.546636
G1 F12507.046
G1 X68.799 Y45.485 E.01134
G1 X68.572 Y45.177 E.01571
G1 X65.071 Y45.52 F30000
; LINE_WIDTH: 0.112338
G1 F13763
G1 X64.976 Y45.591 E.00067
; LINE_WIDTH: 0.150605
G1 X64.757 Y45.747 E.00236
G1 X62.99 Y45.725 F30000
; LINE_WIDTH: 0.128848
G1 F13763
G3 X62.63 Y45.651 I1.398 J-7.695 E.00258
G1 X62.669 Y45.613 F30000
; LINE_WIDTH: 0.138503
G1 F13763
G1 X62.59 Y45.548 E.0008
; LINE_WIDTH: 0.108013
G1 X62.487 Y45.463 E.00071
G1 X62.669 Y45.613 F30000
; LINE_WIDTH: 0.170384
G1 F13763
G1 X62.848 Y45.747 E.00232
; WIPE_START
G1 F15000
G1 X62.669 Y45.613 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X70.262 Y44.837 Z2 F30000
G1 X82.82 Y43.552 Z2
G1 Z1.6
G1 E.8 F1800
; LINE_WIDTH: 0.408742
G1 F13763
G1 X82.899 Y43.609 E.00289
; LINE_WIDTH: 0.369146
G1 X82.977 Y43.666 E.00258
G1 X82.82 Y43.552 F30000
; LINE_WIDTH: 0.431707
G1 F13763
G1 X82.822 Y40.747 E.08885
G1 X82.871 Y35.879 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13763
G1 X82.871 Y34.251 E.05401
G1 X82.327 Y33.707 E.02551
G1 X82.259 Y33.707 E.00228
G2 X82.124 Y33.503 I-.17 J-.034 E.009
G1 X81.547 Y33.503 E.01913
G1 X78.736 Y36.314 E.13186
G3 X78.738 Y37.793 I-9.816 J.751 E.04912
G1 X81.547 Y40.603 E.13178
G1 X82.124 Y40.603 E.01913
G2 X82.258 Y40.399 I-.035 J-.169 E.00897
G1 X82.327 Y40.399 E.00231
G1 X82.871 Y39.855 E.02552
G1 X82.871 Y38.227 E.05401
G1 X82.822 Y33.358 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.43049
G1 F13763
G1 X82.82 Y30.554 E.08855
G1 X82.832 Y30.545 E.00048
; LINE_WIDTH: 0.385496
G1 X82.912 Y30.503 E.0025
; LINE_WIDTH: 0.35616
G1 X82.991 Y30.461 E.00229
; CHANGE_LAYER
; Z_HEIGHT: 1.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X82.912 Y30.503 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 9/40
; update layer progress
M73 L9
M991 S0 P8 ;notify layer change
G17
G3 Z2 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X70.616 Y41.645
G1 Z1.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14316
G1 X70.133 Y41.644 E.01601
G3 X70.182 Y32.454 I.196 J-4.594 E.46788
G3 X70.886 Y32.485 I.127 J5.032 E.02338
G3 X70.675 Y41.636 I-.557 J4.565 E.44922
G1 X70.508 Y41.255 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.149 Y41.257 E.01102
G3 X70.197 Y32.846 I.183 J-4.205 E.39651
G3 X70.609 Y32.853 I.143 J3.777 E.01268
G3 X70.609 Y41.252 I-.277 J4.2 E.38926
G1 X70.568 Y41.253 E.00125
; WIPE_START
M204 S10000
G1 X70.149 Y41.257 E-.15913
G1 X69.691 Y41.216 E-.17466
G1 X69.465 Y41.175 E-.08739
G1 X69.021 Y41.057 E-.17477
G1 X68.635 Y40.909 E-.15669
G1 X68.618 Y40.901 E-.00734
; WIPE_END
G1 E-.04 F1800
G1 X67.718 Y33.322 Z2.2 F30000
G1 X67.267 Y29.532 Z2.2
G1 Z1.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14316
G1 X68.24 Y29.224 E.03383
G3 X70.16 Y28.952 I2.225 J8.801 E.06444
G3 X73.424 Y29.547 I.103 J8.692 E.11074
G1 X73.424 Y33.113 E.11828
G1 X72.35 Y32.595 E.03955
G2 X68.496 Y32.508 I-2.03 J4.52 E.13135
G2 X67.22 Y33.104 I7.397 J17.498 E.04674
G1 X67.22 Y29.557 E.11768
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.813 J7.835 E.08027
G3 X73.032 Y29.83 I.131 J7.916 E.08977
G1 X73.032 Y32.488 E.08168
G2 X70.677 Y31.775 I-2.779 J4.931 E.0762
G2 X67.612 Y32.485 I-.277 J5.774 E.09793
G1 X67.612 Y29.89 E.07974
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.29779
G1 X68.942 Y29.467 E-.23429
G1 X69.536 Y29.384 E-.22792
; WIPE_END
G1 E-.04 F1800
G1 X72.602 Y36.373 Z2.2 F30000
G1 X74.262 Y40.155 Z2.2
G1 Z1.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14316
G1 X74.78 Y39.081 E.03955
G2 X74.866 Y35.227 I-4.52 J-2.03 E.13134
G2 X74.262 Y33.951 I-14.548 J6.108 E.04687
G1 X77.827 Y33.951 E.11828
G3 X78.345 Y35.923 I-8.924 J3.394 E.06775
G3 X77.827 Y40.155 I-8.623 J1.094 E.14289
G1 X74.322 Y40.155 E.11629
G1 X74.886 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X75.388 Y38.576 I-6.862 J-3.598 E.03965
G2 X74.886 Y34.343 I-5.308 J-1.517 E.13446
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.316 J2.71 E.17009
G1 X74.946 Y39.763 E.07984
; WIPE_START
M204 S10000
G1 X75.23 Y39.025 E-.30053
G1 X75.388 Y38.576 E-.18089
G1 X75.504 Y38.116 E-.18002
G1 X75.538 Y37.859 E-.09856
; WIPE_END
G1 E-.04 F1800
G1 X78.788 Y30.953 Z2.2 F30000
G1 X78.918 Y30.676 Z2.2
G1 Z1.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14316
G1 X78.873 Y31.014 E.01132
G3 X76.682 Y28.455 I-2.05 J-.463 E.30839
G3 X77.049 Y28.462 I.132 J2.516 E.01219
G3 X78.923 Y30.617 I-.226 J2.089 E.10414
G1 X78.525 Y30.519 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.53 Y30.628 E.00336
G3 X76.708 Y28.846 I-1.708 J-.076 E.24167
G3 X77.009 Y28.853 I.106 J2.061 E.00925
G3 X78.516 Y30.327 I-.187 J1.699 E.06981
G1 X78.523 Y30.459 E.00409
; WIPE_START
M204 S10000
G1 X78.53 Y30.628 E-.06431
G1 X78.49 Y30.928 E-.11488
G1 X78.398 Y31.216 E-.11486
G1 X78.257 Y31.483 E-.11484
G1 X78.07 Y31.721 E-.11492
G1 X77.845 Y31.923 E-.11485
G1 X77.588 Y32.082 E-.11488
G1 X77.572 Y32.088 E-.00646
; WIPE_END
G1 E-.04 F1800
G1 X75.769 Y39.504 Z2.2 F30000
G1 X74.733 Y43.769 Z2.2
G1 Z1.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14316
G1 X74.729 Y43.738 E.00101
G3 X76.682 Y41.455 I2.093 J-.187 E.11104
G3 X77.049 Y41.462 I.132 J2.516 E.01219
G3 X74.795 Y44.104 I-.226 J2.089 E.30248
G1 X74.744 Y43.828 E.00932
G1 X75.118 Y43.651 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.119 Y43.402 E.00765
G3 X76.708 Y41.846 I1.703 J.15 E.07438
G3 X77.009 Y41.853 I.106 J2.061 E.00925
G3 X75.12 Y43.711 I-.187 J1.699 E.23688
; WIPE_START
M204 S10000
G1 X75.119 Y43.402 E-.11744
G1 X75.172 Y43.103 E-.11544
G1 X75.276 Y42.821 E-.11426
G1 X75.347 Y42.687 E-.05753
G1 X75.522 Y42.441 E-.11487
G1 X75.738 Y42.229 E-.11486
G1 X75.988 Y42.059 E-.11485
G1 X76.014 Y42.048 E-.01075
; WIPE_END
G1 E-.04 F1800
G1 X68.436 Y41.139 Z2.2 F30000
G1 X67.22 Y40.993 Z2.2
G1 Z1.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14316
G1 X68.291 Y41.51 E.03947
G2 X72.147 Y41.598 I2.032 J-4.518 E.13141
G2 X73.424 Y40.993 I-6.108 J-14.548 E.04687
G1 X73.424 Y44.559 E.11828
G3 X71.452 Y45.076 I-3.394 J-8.925 E.06775
G3 X67.22 Y44.559 I-1.103 J-8.55 E.14292
G1 X67.22 Y41.053 E.11629
G1 X67.612 Y41.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X68.798 Y42.119 I3.668 J-7.027 E.03963
G2 X73.032 Y41.617 I1.518 J-5.308 E.13448
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.316 E.17009
G1 X67.612 Y41.677 E.07984
; WIPE_START
M204 S10000
G1 X68.13 Y41.868 E-.20996
G1 X68.798 Y42.119 E-.27114
G1 X69.493 Y42.278 E-.27075
G1 X69.514 Y42.28 E-.00815
; WIPE_END
G1 E-.04 F1800
G1 X65.918 Y43.428 Z2.2 F30000
G1 Z1.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14316
G1 X65.922 Y43.46 E.00107
G3 X63.682 Y41.455 I-2.1 J.092 E.32691
G3 X64.049 Y41.462 I.132 J2.516 E.01219
G3 X65.873 Y43.091 I-.226 J2.089 E.08659
G1 X65.91 Y43.368 E.00927
G1 X65.53 Y43.6 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.53 Y43.628 E.00088
G3 X63.708 Y41.846 I-1.708 J-.076 E.24167
G3 X64.009 Y41.853 I.106 J2.061 E.00925
G3 X65.53 Y43.477 I-.187 J1.699 E.07446
G1 X65.53 Y43.54 E.00192
; WIPE_START
M204 S10000
G1 X65.53 Y43.628 E-.03366
G1 X65.49 Y43.93 E-.11551
G1 X65.398 Y44.216 E-.11421
G1 X65.257 Y44.483 E-.11486
G1 X65.07 Y44.721 E-.11492
G1 X64.845 Y44.923 E-.11485
G1 X64.588 Y45.082 E-.11488
G1 X64.497 Y45.118 E-.0371
; WIPE_END
G1 E-.04 F1800
G1 X62.801 Y40.107 Z2.2 F30000
G1 Z1.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14316
G1 X62.492 Y39.135 E.03384
G3 X62.299 Y38.183 I9.249 J-2.374 E.03223
G3 X62.816 Y33.951 I8.624 J-1.094 E.14289
G1 X66.381 Y33.951 E.11828
G1 X65.864 Y35.023 E.03948
G2 X65.796 Y38.925 I4.512 J2.03 E.13306
G2 X66.381 Y40.155 I14.015 J-5.907 E.04521
G1 X62.826 Y40.155 E.11795
G1 X63.099 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.316 J-2.71 E.17009
G1 X65.757 Y34.343 E.08168
G2 X65.256 Y35.529 I7.034 J3.671 E.03962
G2 X65.757 Y39.763 I5.307 J1.518 E.13449
G1 X63.159 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X62.871 Y39.034 E-.29779
G1 X62.736 Y38.433 E-.23429
G1 X62.652 Y37.839 E-.22792
; WIPE_END
G1 E-.04 F1800
G1 X65.494 Y31.823 Z2.2 F30000
G1 Z1.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14316
G1 X65.477 Y31.848 E.00101
G3 X63.682 Y28.455 I-1.655 J-1.296 E.27754
M73 P58 R6
G3 X64.049 Y28.462 I.132 J2.516 E.01219
G3 X65.68 Y31.536 I-.226 J2.089 E.13598
G1 X65.527 Y31.772 E.00933
G1 X65.241 Y31.496 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.168 Y31.606 E.00405
G3 X63.708 Y28.846 I-1.346 J-1.054 E.20913
G3 X64.009 Y28.853 I.106 J2.061 E.00925
G3 X65.332 Y31.352 I-.187 J1.699 E.10235
G1 X65.273 Y31.445 E.00339
; WIPE_START
M204 S10000
G1 X65.168 Y31.606 E-.07293
G1 X64.962 Y31.827 E-.11481
G1 X64.72 Y32.008 E-.11493
G1 X64.45 Y32.144 E-.11487
G1 X64.16 Y32.229 E-.11487
G1 X63.859 Y32.263 E-.11482
G1 X63.563 Y32.243 E-.11277
; WIPE_END
G1 E-.04 F1800
G1 X60.645 Y39.295 Z2.2 F30000
G1 X58.22 Y45.155 Z2.2
G1 Z1.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14316
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.019 J-1.606 E.08238
G1 X61.424 Y30.537 E.43229
G2 X59.837 Y28.951 I-1.606 J.019 E.08238
G1 X58.22 Y28.951 E.05367
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12591
G1 X77.842 Y28.156 E.67731
G3 X79.22 Y29.564 I-.022 J1.399 E.07249
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.949 Y30.177 I.191 J1.708 E.01753
G3 X83.22 Y30.569 I-.144 J.388 E.01681
G1 X83.22 Y43.537 E.43019
G3 X82.806 Y43.951 I-.402 J.012 E.02174
G1 X82.424 Y43.951 E.01267
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.11911
G3 X77.81 Y45.951 I-1.401 J.008 E.07356
G1 X57.424 Y45.951 E.67625
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.009 J-1.213 E.05802
G1 X61.032 Y30.547 E.3998
G2 X59.827 Y29.343 I-1.213 J.009 E.05802
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X77.849 Y27.764 E.63967
G3 X79.612 Y29.557 I-.029 J1.792 E.08562
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.904 Y29.767 I.392 J8.323 E.02682
G3 X83.612 Y30.558 I-.096 J.798 E.03562
G1 X83.612 Y43.547 E.39911
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.0985
G3 X77.817 Y46.343 I-1.793 J.001 E.08661
G1 X57.032 Y46.343 E.63869
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46248
G1 X60.073 Y44.737 E-.09403
G1 X60.314 Y44.659 E-.09616
G1 X60.427 Y44.601 E-.04815
G1 X60.553 Y44.509 E-.05919
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z2.2 F30000
G1 Z1.8
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.470633
G1 F14316
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432212
G2 X59.853 Y45.553 I.913 J-71.928 E.05828
G1 X60.042 Y45.547 E.00598
; LINE_WIDTH: 0.473564
G2 X60.528 Y45.494 I-.292 J-4.903 E.01717
G1 X61.676 Y44.827 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F14316
G1 X61.55 Y44.849 E.00393
G1 X61.388 Y44.761 E.00567
G1 X61.139 Y45.051 E.01173
G1 X60.888 Y45.226 E.00941
G1 X60.932 Y45.559 E.01031
G1 X62.018 Y45.559 E.03338
G1 X61.994 Y45.438 E.00378
G3 X62.081 Y45.328 I.415 J.24 E.00432
G3 X61.711 Y44.876 I2.376 J-2.317 E.01798
G1 X61.469 Y44.347 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114517
G1 F14316
G2 X61.559 Y44.17 I-.431 J-.33 E.00116
G1 X61.564 Y44.102 E.00039
G1 X61.627 Y42.635 F30000
; LINE_WIDTH: 0.146611
G1 F14316
G1 X61.758 Y42.443 E.00196
; LINE_WIDTH: 0.112333
G1 X61.828 Y42.347 E.00067
G1 X62.487 Y45.463 F30000
; LINE_WIDTH: 0.108046
G1 F14316
G1 X62.59 Y45.548 E.00071
; LINE_WIDTH: 0.138574
G1 X62.669 Y45.613 E.0008
; LINE_WIDTH: 0.170439
G1 X62.848 Y45.747 E.00232
G1 X62.99 Y45.725 F30000
; LINE_WIDTH: 0.128846
G1 F14316
G3 X62.63 Y45.652 I1.598 J-8.746 E.00257
G1 X64.757 Y45.747 F30000
; LINE_WIDTH: 0.150524
G1 F14316
G1 X64.976 Y45.591 E.00236
; LINE_WIDTH: 0.112267
G1 X65.07 Y45.52 E.00067
G1 X66.871 Y42.907 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14316
G1 X66.871 Y41.278 E.05401
G1 X66.096 Y40.503 E.03637
G1 X66.372 Y40.503 E.00915
G1 X66.573 Y40.801 E.01193
G1 X65.55 Y41.825 E.048
G2 X64.116 Y41.12 I-1.773 J1.798 E.0539
G1 X66.65 Y40.19 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114452
G1 F14316
G1 X66.763 Y40.358 E.00118
G1 X67.016 Y40.612 F30000
; LINE_WIDTH: 0.114194
G1 F14316
G1 X67.188 Y40.726 E.0012
; WIPE_START
G1 F15000
G1 X67.016 Y40.612 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.572 Y45.177 Z2.2 F30000
G1 Z1.8
G1 E.8 F1800
; LINE_WIDTH: 0.547191
G1 F12493.287
G1 X68.799 Y45.485 E.01572
G1 X69.059 Y45.506 E.01069
; LINE_WIDTH: 0.513228
G1 F13395.492
G1 X69.265 Y45.519 E.00791
; LINE_WIDTH: 0.487559
G1 F14168.806
G1 X69.463 Y45.531 E.00719
; LINE_WIDTH: 0.446894
G1 F14316
G1 X70.156 Y45.552 E.02281
G1 X71.167 Y45.532 E.03331
; LINE_WIDTH: 0.493996
G1 F13966.609
G1 X71.509 Y45.511 E.01257
; LINE_WIDTH: 0.528131
G1 F12984.055
G1 X71.681 Y45.498 E.00683
; LINE_WIDTH: 0.554974
G1 F12303.407
G1 X71.844 Y45.485 E.00682
; LINE_WIDTH: 0.547741
G1 F12479.686
G1 X72.071 Y45.177 E.01574
G1 X75.487 Y45.463 F30000
; LINE_WIDTH: 0.108045
G1 F14316
G1 X75.59 Y45.548 E.00071
; LINE_WIDTH: 0.138574
G1 X75.669 Y45.613 E.0008
; LINE_WIDTH: 0.170439
G1 X75.848 Y45.747 E.00232
G1 X75.99 Y45.725 F30000
; LINE_WIDTH: 0.128846
G1 F14316
G3 X75.63 Y45.652 I1.6 J-8.756 E.00257
G1 X77.66 Y45.731 F30000
; LINE_WIDTH: 0.183519
G1 F14316
G2 X78.55 Y45.497 I-4.833 J-20.227 E.01055
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.335279
G1 F14316
G2 X78.733 Y45.079 I-.806 J-1.311 E.01507
G1 X78.744 Y45.064 E.00044
; LINE_WIDTH: 0.298592
G2 X78.851 Y44.874 I-2.288 J-1.413 E.00454
G1 X78.855 Y44.865 E.00021
; LINE_WIDTH: 0.247749
G2 X78.914 Y44.717 I-2.86 J-1.217 E.00266
; LINE_WIDTH: 0.197134
G1 X79.009 Y44.389 E.0043
G1 X78.994 Y44.386 F30000
; LINE_WIDTH: 0.112277
G1 F14316
G3 X78.825 Y45.199 I-17.893 J-3.302 E.00469
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.293141
G1 F14316
G3 X78.139 Y45.583 I-1.037 J-1.801 E.00317
; LINE_WIDTH: 0.260987
G1 X78.064 Y45.616 E.00146
; LINE_WIDTH: 0.235907
G1 X77.705 Y45.747 E.00602
G1 X78.994 Y42.719 F30000
; LINE_WIDTH: 0.112241
G1 F14316
G2 X78.93 Y42.392 I-8.057 J1.404 E.00188
G1 X78.856 Y42.382 F30000
; LINE_WIDTH: 0.111067
G1 F14316
G1 X78.76 Y42.261 E.00086
G1 X78.856 Y42.382 F30000
; LINE_WIDTH: 0.148213
G1 F14316
G1 X78.928 Y42.475 E.00101
; LINE_WIDTH: 0.171424
G1 X79.016 Y42.599 E.00159
G1 X76.176 Y40.503 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14316
G1 X74.547 Y40.503 E.05401
G1 X73.772 Y41.278 E.03637
G1 X73.772 Y41.002 E.00918
G1 X74.071 Y40.802 E.01193
G1 X75.094 Y41.826 E.04801
G2 X74.393 Y43.259 I1.655 J1.698 E.05398
G1 X73.455 Y40.726 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.11433
G1 F14316
G1 X73.627 Y40.611 E.0012
G1 X73.88 Y40.358 F30000
; LINE_WIDTH: 0.114627
G1 F14316
G1 X73.997 Y40.182 E.00124
; WIPE_START
G1 F15000
G1 X73.88 Y40.358 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X73.995 Y33.921 Z2.2 F30000
G1 Z1.8
G1 E.8 F1800
; LINE_WIDTH: 0.120419
G1 F14316
G1 X73.91 Y33.791 E.00098
G1 X73.81 Y33.747 E.00069
G1 X73.627 Y33.495 F30000
; LINE_WIDTH: 0.114235
G1 F14316
G1 X73.456 Y33.381 E.0012
G1 X74.393 Y30.847 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14316
G2 X75.094 Y32.28 I2.455 J-.314 E.05389
G1 X74.071 Y33.304 E.04801
G1 X73.772 Y33.104 E.01192
G1 X73.772 Y32.827 E.00918
G1 X74.547 Y33.603 E.03637
G1 X76.176 Y33.603 E.05401
G1 X78.76 Y31.846 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112301
G1 F14316
G1 X78.834 Y31.753 E.00067
; LINE_WIDTH: 0.138859
G1 X78.907 Y31.66 E.00093
; LINE_WIDTH: 0.165157
G1 X79.016 Y31.507 E.00187
G1 X78.994 Y31.386 F30000
; LINE_WIDTH: 0.112249
G1 F14316
G3 X78.93 Y31.714 I-8.054 J-1.403 E.00189
G1 X78.994 Y29.719 F30000
; LINE_WIDTH: 0.112333
G1 F14316
G2 X78.825 Y28.907 I-18.062 J3.338 E.0047
G1 X78.758 Y28.813 F30000
; LINE_WIDTH: 0.189458
G1 F14316
G3 X79.002 Y29.718 I-21.789 J6.353 E.0112
G1 X79.015 Y29.669 F30000
; LINE_WIDTH: 0.241566
G1 F14316
G2 X78.853 Y29.235 I-5.55 J1.834 E.0075
; LINE_WIDTH: 0.299829
G2 X78.744 Y29.042 I-2.741 J1.418 E.00464
; LINE_WIDTH: 0.335447
G1 X78.733 Y29.026 E.00044
G2 X78.277 Y28.595 I-1.248 J.864 E.01508
; LINE_WIDTH: 0.29314
G2 X78.14 Y28.523 I-1.04 J1.806 E.00316
; LINE_WIDTH: 0.260953
G1 X78.064 Y28.49 E.00146
; LINE_WIDTH: 0.235838
G1 X77.706 Y28.36 E.00599
G1 X77.662 Y28.378 F30000
; LINE_WIDTH: 0.181304
G1 F14316
G1 X78.568 Y28.621 E.01057
G1 X75.987 Y28.382 F30000
; LINE_WIDTH: 0.128068
G1 F14316
G2 X75.629 Y28.455 I1.444 J7.929 E.00254
G1 X75.669 Y28.493 F30000
; LINE_WIDTH: 0.138783
G1 F14316
G1 X75.578 Y28.568 E.00092
; LINE_WIDTH: 0.112312
G1 X75.487 Y28.643 E.00067
G1 X75.669 Y28.493 F30000
; LINE_WIDTH: 0.170135
G1 F14316
G1 X75.847 Y28.36 E.0023
G1 X72.075 Y28.93 F30000
; LINE_WIDTH: 0.554327
G1 F12318.965
G1 X71.847 Y28.622 E.01594
; LINE_WIDTH: 0.554577
G1 F12312.951
G1 X71.683 Y28.609 E.00689
; LINE_WIDTH: 0.527434
G1 F13002.721
G1 X71.509 Y28.595 E.0069
; LINE_WIDTH: 0.497288
G1 F13865.415
G1 X71.236 Y28.578 E.01013
; LINE_WIDTH: 0.4475
G1 F14316
G1 X70.488 Y28.554 E.02467
G1 X69.467 Y28.575 E.03365
; LINE_WIDTH: 0.494384
G1 F13954.623
G1 X69.125 Y28.595 E.01261
; LINE_WIDTH: 0.528287
G1 F12979.879
G1 X68.961 Y28.608 E.00651
; LINE_WIDTH: 0.553062
G1 F12349.511
G1 X68.797 Y28.622 E.00685
G1 X68.57 Y28.929 E.01591
G1 X65.071 Y28.586 F30000
; LINE_WIDTH: 0.112322
G1 F14316
G1 X64.976 Y28.515 E.00067
; LINE_WIDTH: 0.150528
G1 X64.758 Y28.359 E.00235
G1 X62.989 Y28.381 F30000
; LINE_WIDTH: 0.128629
G1 F14316
G2 X62.629 Y28.455 I1.392 J7.663 E.00257
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.170308
G1 F14316
G1 X62.848 Y28.359 E.00232
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.138775
G1 F14316
G1 X62.578 Y28.568 E.00092
; LINE_WIDTH: 0.112288
G1 X62.487 Y28.643 E.00067
G1 X61.681 Y29.314 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F14316
G1 X61.96 Y28.896 E.01544
G1 X62.085 Y28.773 E.00541
G1 X62 Y28.662 E.0043
G1 X62.022 Y28.547 E.00358
G1 X60.932 Y28.547 E.0335
G1 X60.889 Y28.876 E.01018
G1 X61.292 Y29.204 E.01598
G1 X61.394 Y29.341 E.00524
G1 X61.562 Y29.255 E.00578
G1 X61.627 Y29.287 E.00223
G1 X61.469 Y29.759 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114629
G1 F14316
G1 X61.558 Y29.907 E.00101
G1 X61.564 Y30.003 E.00056
G1 X61.646 Y31.386 F30000
; LINE_WIDTH: 0.144482
G1 F14316
G2 X61.744 Y31.643 I.398 J-.006 E.00232
; LINE_WIDTH: 0.113571
G1 X61.804 Y31.728 E.0006
; LINE_WIDTH: 0.0976756
G1 X61.828 Y31.758 E.00017
G1 X64.468 Y33.603 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14316
G1 X66.096 Y33.603 E.05401
G1 X66.871 Y32.827 E.03637
G1 X66.871 Y33.095 E.00889
G2 X66.573 Y33.304 I.102 J.463 E.0124
G1 X65.551 Y32.283 E.04792
G3 X64.116 Y32.985 I-2.103 J-2.479 E.05357
G1 X66.65 Y33.915 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114452
G1 F14316
G1 X66.763 Y33.747 E.00118
G1 X67.016 Y33.488 F30000
; LINE_WIDTH: 0.118053
G1 F14316
G1 X67.212 Y33.359 E.00144
; WIPE_START
G1 F15000
G1 X67.016 Y33.488 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.198 Y35.303 Z2.2 F30000
G1 Z1.8
G1 E.8 F1800
; LINE_WIDTH: 0.547458
G1 F12486.668
G1 X61.89 Y35.531 E.01574
; LINE_WIDTH: 0.554965
G1 F12303.605
G1 X61.877 Y35.694 E.00681
; LINE_WIDTH: 0.528116
G1 F12984.443
G1 X61.863 Y35.866 E.00683
; LINE_WIDTH: 0.498102
G1 F13840.624
G1 X61.847 Y36.139 E.01014
; LINE_WIDTH: 0.448257
G1 F14316
G1 X61.822 Y36.887 E.02472
G1 X61.843 Y37.907 E.03371
; LINE_WIDTH: 0.495072
G1 F13933.374
G1 X61.864 Y38.249 E.01262
; LINE_WIDTH: 0.528866
G1 F12964.424
G1 X61.877 Y38.412 E.00647
; LINE_WIDTH: 0.549478
G1 F12436.881
G1 X61.89 Y38.575 E.00675
G1 X62.198 Y38.802 E.0158
; WIPE_START
G1 X61.89 Y38.575 E-.53258
G1 X61.877 Y38.412 E-.22742
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y42.358 Z2.2 F30000
G1 Z1.8
G1 E.8 F1800
; LINE_WIDTH: 0.43172
G1 F14316
G1 X57.822 Y45.358 E.09505
; WIPE_START
G1 F15000
G1 X57.822 Y43.358 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y35.726 Z2.2 F30000
G1 X57.822 Y31.747 Z2.2
G1 Z1.8
G1 E.8 F1800
G1 F14316
G1 X57.822 Y28.747 E.09505
; LINE_WIDTH: 0.47061
G1 X57.855 Y28.586 E.00573
G1 X57.935 Y28.57 E.00287
; LINE_WIDTH: 0.448344
G1 X58.016 Y28.553 E.00272
; LINE_WIDTH: 0.432093
G3 X59.853 Y28.553 I.912 J66.923 E.05826
G1 X60.042 Y28.559 E.00598
; LINE_WIDTH: 0.473424
G3 X60.528 Y28.612 I-.291 J4.891 E.01718
; WIPE_START
G1 F14634.016
G1 X60.042 Y28.559 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X67.645 Y29.222 Z2.2 F30000
G1 X82.827 Y30.547 Z2.2
G1 Z1.8
G1 E.8 F1800
; LINE_WIDTH: 0.430541
G1 F14316
G1 X82.822 Y33.358 E.08878
G1 X82.827 Y30.547 F30000
; LINE_WIDTH: 0.394783
G1 F14316
G1 X82.909 Y30.505 E.00266
; LINE_WIDTH: 0.361217
G1 X82.991 Y30.462 E.0024
G1 X82.871 Y38.227 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14316
G1 X82.871 Y39.855 E.05401
G1 X82.327 Y40.399 E.02552
G1 X82.258 Y40.399 E.00231
G3 X82.124 Y40.603 I-.169 J.035 E.00897
G1 X81.547 Y40.603 E.01913
G1 X78.734 Y37.789 E.13197
G2 X78.736 Y36.314 I-8.925 J-.752 E.049
G1 X81.547 Y33.503 E.13186
G1 X82.124 Y33.503 E.01913
G3 X82.259 Y33.707 I-.035 J.17 E.00899
G1 X82.327 Y33.707 E.00228
G1 X82.871 Y34.251 E.02551
G1 X82.871 Y35.879 E.05401
G1 X82.822 Y40.747 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.431707
G1 F14316
G1 X82.82 Y43.552 E.08885
; LINE_WIDTH: 0.408789
G1 X82.899 Y43.609 E.00289
; LINE_WIDTH: 0.369314
G1 X82.977 Y43.666 E.00258
; CHANGE_LAYER
; Z_HEIGHT: 2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X82.899 Y43.609 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 10/40
; update layer progress
M73 L10
M991 S0 P9 ;notify layer change
G17
G3 Z2.2 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X70.615 Y41.645
G1 Z2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13883
G1 X70.133 Y41.65 E.01599
G3 X70.188 Y32.454 I.196 J-4.597 E.46834
G3 X70.886 Y32.485 I.122 J5.02 E.02319
G3 X70.675 Y41.642 I-.557 J4.568 E.44956
G1 X70.523 Y41.254 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.149 Y41.253 E.01149
G3 X70.202 Y32.846 I.18 J-4.203 E.39665
G3 X70.838 Y32.875 I.11 J4.581 E.01957
G3 X70.608 Y41.248 I-.509 J4.176 E.38182
G1 X70.583 Y41.25 E.00078
; WIPE_START
M204 S10000
G1 X70.149 Y41.253 E-.16486
G1 X69.691 Y41.216 E-.17459
G1 X69.241 Y41.122 E-.17473
G1 X69.021 Y41.057 E-.08744
G1 X68.632 Y40.907 E-.15838
; WIPE_END
G1 E-.04 F1800
G1 X67.723 Y33.328 Z2.4 F30000
G1 X67.267 Y29.532 Z2.4
G1 Z2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13883
G1 X68.24 Y29.224 E.03383
G3 X70.16 Y28.952 I2.225 J8.804 E.06444
G3 X73.424 Y29.547 I.103 J8.691 E.11074
G1 X73.424 Y33.113 E.11828
G1 X72.35 Y32.595 E.03954
G2 X68.496 Y32.508 I-2.03 J4.52 E.13135
G2 X67.22 Y33.113 I6.101 J14.532 E.04686
G1 X67.22 Y29.557 E.11795
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.813 J7.836 E.08027
G3 X73.032 Y29.83 I.131 J7.915 E.08977
G1 X73.032 Y32.488 E.08168
G2 X71.149 Y31.828 I-2.854 J5.122 E.06159
G2 X67.612 Y32.488 I-.794 J5.552 E.11257
G1 X67.612 Y29.89 E.07983
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.29778
G1 X68.942 Y29.467 E-.23429
G1 X69.536 Y29.384 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X72.602 Y36.373 Z2.4 F30000
G1 X74.262 Y40.155 Z2.4
G1 Z2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13883
G1 X74.78 Y39.081 E.03956
G2 X74.779 Y35.022 I-4.472 J-2.028 E.13878
G1 X74.262 Y33.951 E.03947
G1 X77.828 Y33.951 E.11828
G3 X78.345 Y35.923 I-8.931 J3.395 E.06775
G3 X77.827 Y40.155 I-8.623 J1.094 E.1429
G1 X74.322 Y40.155 E.11629
G1 X74.886 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X75.387 Y38.576 I-7.026 J-3.667 E.03962
G2 X74.886 Y34.343 I-5.308 J-1.518 E.13448
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.317 J2.71 E.17009
G1 X74.946 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X75.23 Y39.025 E-.30048
G1 X75.387 Y38.576 E-.18063
G1 X75.546 Y37.881 E-.27114
G1 X75.549 Y37.86 E-.00774
; WIPE_END
G1 E-.04 F1800
G1 X78.79 Y30.95 Z2.4 F30000
G1 X78.918 Y30.676 Z2.4
G1 Z2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13883
G1 X78.872 Y31.019 E.01148
G3 X76.682 Y28.455 I-2.049 J-.467 E.30822
G3 X77.049 Y28.462 I.131 J2.563 E.01217
G3 X78.924 Y30.617 I-.226 J2.09 E.10416
G1 X78.525 Y30.521 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.53 Y30.628 E.00332
G3 X76.708 Y28.846 I-1.708 J-.076 E.24166
G3 X77.009 Y28.853 I.105 J2.099 E.00924
G3 X78.516 Y30.327 I-.187 J1.699 E.06981
G1 X78.523 Y30.461 E.00413
; WIPE_START
M204 S10000
G1 X78.53 Y30.628 E-.06384
G1 X78.49 Y30.93 E-.11554
G1 X78.398 Y31.216 E-.11419
G1 X78.333 Y31.353 E-.05751
G1 X78.169 Y31.606 E-.11487
G1 X77.962 Y31.827 E-.11489
G1 X77.72 Y32.008 E-.11484
G1 X77.569 Y32.084 E-.06431
; WIPE_END
G1 E-.04 F1800
G1 X75.768 Y39.501 Z2.4 F30000
G1 X74.733 Y43.769 Z2.4
G1 Z2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13883
G1 X74.73 Y43.738 E.00101
G3 X76.682 Y41.455 I2.093 J-.187 E.11103
G3 X77.049 Y41.462 I.131 J2.563 E.01217
G3 X74.795 Y44.104 I-.226 J2.09 E.3025
G1 X74.744 Y43.828 E.00932
G1 X75.118 Y43.645 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.119 Y43.402 E.00747
G3 X76.708 Y41.846 I1.703 J.15 E.07438
G3 X77.009 Y41.853 I.105 J2.099 E.00924
G3 X75.12 Y43.705 I-.187 J1.699 E.23706
; WIPE_START
M204 S10000
G1 X75.119 Y43.402 E-.11521
G1 X75.138 Y43.252 E-.05751
G1 X75.217 Y42.96 E-.11484
G1 X75.365 Y42.659 E-.12744
G1 X75.522 Y42.441 E-.10221
G1 X75.738 Y42.229 E-.11489
G1 X75.988 Y42.059 E-.11489
G1 X76.02 Y42.045 E-.01301
; WIPE_END
G1 E-.04 F1800
G1 X68.441 Y41.139 Z2.4 F30000
G1 X67.22 Y40.993 Z2.4
G1 Z2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13883
G1 X68.291 Y41.51 E.03946
G2 X72.352 Y41.51 I2.03 J-4.47 E.13888
G1 X73.424 Y40.993 E.03947
G1 X73.424 Y44.559 E.11828
M73 P59 R6
G3 X71.452 Y45.076 I-3.396 J-8.931 E.06775
G3 X67.22 Y44.559 I-1.094 J-8.623 E.1429
G1 X67.22 Y41.053 E.11629
G1 X67.612 Y41.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X68.798 Y42.119 I3.671 J-7.035 E.03963
G2 X73.032 Y41.617 I1.518 J-5.308 E.13448
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.317 E.17009
G1 X67.612 Y41.677 E.07983
; WIPE_START
M204 S10000
G1 X68.13 Y41.868 E-.20992
G1 X68.798 Y42.119 E-.27123
G1 X69.493 Y42.278 E-.2707
G1 X69.514 Y42.28 E-.00816
; WIPE_END
G1 E-.04 F1800
G1 X65.914 Y43.459 Z2.4 F30000
G1 Z2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13883
G1 X65.922 Y43.646 E.00619
G3 X63.682 Y41.455 I-2.1 J-.094 E.32074
G3 X64.049 Y41.462 I.131 J2.563 E.01217
G3 X65.906 Y43.274 I-.226 J2.09 E.09278
G1 X65.911 Y43.399 E.00415
G1 X65.53 Y43.594 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.53 Y43.629 E.00106
G3 X63.708 Y41.846 I-1.708 J-.076 E.24166
G3 X64.009 Y41.853 I.105 J2.099 E.00924
G3 X65.53 Y43.477 I-.187 J1.699 E.07446
G1 X65.53 Y43.534 E.00175
; WIPE_START
M204 S10000
G1 X65.53 Y43.629 E-.03588
G1 X65.49 Y43.93 E-.11553
G1 X65.398 Y44.216 E-.1142
G1 X65.333 Y44.353 E-.05751
G1 X65.169 Y44.606 E-.11487
G1 X64.962 Y44.827 E-.11489
G1 X64.72 Y45.008 E-.11484
G1 X64.503 Y45.117 E-.09227
; WIPE_END
G1 E-.04 F1800
G1 X62.8 Y40.107 Z2.4 F30000
G1 Z2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13883
G1 X62.492 Y39.135 E.03384
G3 X62.299 Y38.183 I9.255 J-2.376 E.03223
G3 X62.816 Y33.951 I8.624 J-1.094 E.1429
G1 X66.381 Y33.951 E.11828
G1 X65.863 Y35.025 E.03957
G2 X65.777 Y38.879 I4.511 J2.029 E.13134
G2 X66.381 Y40.155 I14.493 J-6.085 E.04686
G1 X62.825 Y40.155 E.11796
G1 X63.099 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.317 J-2.71 E.17009
G1 X65.757 Y34.343 E.08168
G2 X65.139 Y35.991 I5.677 J3.068 E.05424
G2 X65.757 Y39.763 I5.489 J1.038 E.11988
G1 X63.159 Y39.763 E.07984
; WIPE_START
M204 S10000
G1 X62.871 Y39.034 E-.29778
G1 X62.736 Y38.433 E-.23429
G1 X62.652 Y37.839 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X65.494 Y31.823 Z2.4 F30000
G1 Z2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13883
G1 X65.477 Y31.848 E.00101
G3 X63.682 Y28.455 I-1.654 J-1.296 E.27753
G3 X64.049 Y28.462 I.131 J2.563 E.01217
G3 X65.68 Y31.536 I-.226 J2.09 E.13599
G1 X65.527 Y31.772 E.00933
G1 X65.239 Y31.499 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.168 Y31.606 E.00394
G3 X63.708 Y28.846 I-1.346 J-1.054 E.20912
G3 X64.009 Y28.853 I.105 J2.099 E.00924
G3 X65.332 Y31.352 I-.187 J1.699 E.10236
G1 X65.271 Y31.448 E.0035
; WIPE_START
M204 S10000
G1 X65.168 Y31.606 E-.07154
G1 X64.962 Y31.827 E-.11486
G1 X64.72 Y32.008 E-.11484
G1 X64.45 Y32.144 E-.11488
G1 X64.16 Y32.229 E-.11489
G1 X63.859 Y32.263 E-.11482
G1 X63.56 Y32.243 E-.11416
; WIPE_END
G1 E-.04 F1800
G1 X60.643 Y39.296 Z2.4 F30000
G1 X58.22 Y45.155 Z2.4
G1 Z2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13883
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.019 J-1.606 E.08238
G1 X61.424 Y30.537 E.43229
G2 X59.837 Y28.951 I-1.606 J.019 E.08238
G1 X58.22 Y28.951 E.05367
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12591
G1 X77.846 Y28.156 E.67744
G3 X79.22 Y29.564 I-.026 J1.399 E.07236
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.95 Y30.177 I.191 J1.702 E.01754
G3 X83.22 Y30.569 I-.145 J.388 E.01679
G1 X83.22 Y43.537 E.43018
G3 X82.806 Y43.951 I-.402 J.012 E.02174
G1 X82.424 Y43.951 E.01267
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.11911
G3 X77.81 Y45.951 I-1.401 J.008 E.07356
G1 X57.424 Y45.951 E.67625
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.009 J-1.213 E.05802
G1 X61.032 Y30.547 E.39979
G2 X59.827 Y29.343 I-1.213 J.009 E.05802
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X77.853 Y27.764 E.63978
G3 X79.612 Y29.557 I-.033 J1.791 E.08551
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.904 Y29.767 I.392 J8.324 E.02682
G3 X83.612 Y30.558 I-.096 J.798 E.03562
G1 X83.612 Y43.547 E.39911
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.0985
G3 X77.817 Y46.343 I-1.793 J.001 E.08661
G1 X57.032 Y46.343 E.63869
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46247
G1 X60.073 Y44.737 E-.09405
G1 X60.314 Y44.659 E-.09612
G1 X60.427 Y44.601 E-.04814
G1 X60.553 Y44.509 E-.05924
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z2.4 F30000
G1 Z2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.470633
G1 F13883
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432212
G2 X59.853 Y45.553 I.913 J-71.927 E.05828
G1 X60.042 Y45.547 E.00599
; LINE_WIDTH: 0.473566
G2 X60.528 Y45.494 I-.293 J-4.914 E.01717
G1 X61.675 Y44.833 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13883
G1 X61.481 Y44.822 E.00599
G1 X61.385 Y44.759 E.00351
G1 X61.139 Y45.051 E.01171
G1 X60.888 Y45.226 E.00942
G1 X60.932 Y45.559 E.01031
G1 X62.018 Y45.559 E.03338
G1 X61.994 Y45.437 E.00381
G3 X62.081 Y45.328 I.405 J.233 E.0043
G1 X61.713 Y44.879 E.01782
G1 X61.469 Y44.347 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114512
G1 F13883
G2 X61.559 Y44.17 I-.43 J-.329 E.00116
G1 X61.564 Y44.102 E.00039
G1 X61.627 Y42.635 F30000
; LINE_WIDTH: 0.144932
G1 F13883
G1 X61.764 Y42.436 E.002
; LINE_WIDTH: 0.110092
G1 X61.834 Y42.339 E.00066
G1 X64.116 Y41.121 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13883
G3 X65.551 Y41.823 I-.666 J3.179 E.05357
G1 X66.573 Y40.801 E.04793
G1 X66.372 Y40.503 E.01193
G1 X66.096 Y40.503 E.00916
G1 X66.871 Y41.279 E.03637
G1 X66.871 Y42.907 E.05401
G1 X67.19 Y40.727 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.115083
G1 F13883
G1 X67.016 Y40.61 E.00123
G1 X66.763 Y40.358 F30000
; LINE_WIDTH: 0.114398
G1 F13883
G1 X66.65 Y40.191 E.00118
; WIPE_START
G1 F15000
G1 X66.763 Y40.358 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.198 Y38.802 Z2.4 F30000
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.549793
G1 F12429.162
G1 X61.89 Y38.575 E.01581
G1 X61.877 Y38.412 E.00674
; LINE_WIDTH: 0.528875
G1 F12964.164
G1 X61.864 Y38.249 E.00647
; LINE_WIDTH: 0.495081
G1 F13883
G1 X61.843 Y37.907 E.01263
; LINE_WIDTH: 0.446823
G1 X61.822 Y37.219 E.02266
G1 X61.843 Y36.207 E.03331
; LINE_WIDTH: 0.493999
G1 X61.863 Y35.866 E.01257
; LINE_WIDTH: 0.528101
G1 F12984.862
G1 X61.877 Y35.694 E.00683
; LINE_WIDTH: 0.554955
G1 F12303.852
G1 X61.89 Y35.531 E.00682
; LINE_WIDTH: 0.547503
G1 F12485.577
G1 X62.198 Y35.303 E.01574
G1 X61.828 Y31.758 F30000
; LINE_WIDTH: 0.112323
G1 F13883
G1 X61.758 Y31.662 E.00067
; LINE_WIDTH: 0.146587
G1 X61.627 Y31.471 E.00196
G1 X61.536 Y29.572 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13883
G1 X61.785 Y29.125 E.01573
G1 X62.085 Y28.773 E.01422
G1 X62 Y28.661 E.00432
G1 X62.022 Y28.547 E.00357
G1 X60.932 Y28.547 E.03349
G1 X60.888 Y28.879 E.01029
G1 X61.044 Y28.979 E.00568
G1 X61.421 Y29.363 E.01653
G1 X61.507 Y29.52 E.0055
G1 X61.511 Y28.874 F30000
; LINE_WIDTH: 0.39488
G1 F13883
G1 X61.445 Y28.912 E.00219
G1 X61.497 Y28.942 E.00173
G1 X60.528 Y28.612 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.473414
G1 F13883
G2 X60.042 Y28.559 I-.78 J4.854 E.01718
; LINE_WIDTH: 0.43208
G1 X59.853 Y28.553 E.00598
G2 X58.016 Y28.553 I-.926 J72.113 E.05826
; LINE_WIDTH: 0.448343
G1 X57.935 Y28.57 E.00272
; LINE_WIDTH: 0.470609
G1 X57.855 Y28.586 E.00287
G1 X57.822 Y28.747 E.00573
; LINE_WIDTH: 0.43172
G1 X57.822 Y31.747 E.09505
; WIPE_START
G1 F15000
G1 X57.822 Y29.747 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.487 Y28.643 Z2.4 F30000
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.112337
G1 F13883
G1 X62.578 Y28.568 E.00067
; LINE_WIDTH: 0.138798
G1 X62.669 Y28.493 E.00092
; LINE_WIDTH: 0.1703
G1 X62.848 Y28.359 E.00232
G1 X62.989 Y28.381 F30000
; LINE_WIDTH: 0.128555
G1 F13883
G2 X62.63 Y28.454 I1.517 J8.316 E.00256
G1 X64.758 Y28.359 F30000
; LINE_WIDTH: 0.150506
G1 F13883
G1 X64.976 Y28.515 E.00235
; LINE_WIDTH: 0.112326
G1 X65.071 Y28.586 E.00067
G1 X66.871 Y31.199 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13883
G1 X66.871 Y32.827 E.05401
G1 X66.096 Y33.603 E.03637
G1 X66.372 Y33.603 E.00915
G1 X66.573 Y33.304 E.01193
G1 X65.55 Y32.281 E.04801
G3 X64.116 Y32.985 I-1.768 J-1.788 E.05391
G1 X66.65 Y33.915 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114436
G1 F13883
G1 X66.763 Y33.747 E.00118
G1 X67.016 Y33.494 F30000
; LINE_WIDTH: 0.114254
G1 F13883
G1 X67.188 Y33.379 E.0012
; WIPE_START
G1 F15000
G1 X67.016 Y33.494 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.569 Y28.929 Z2.4 F30000
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.55349
G1 F12339.161
G1 X68.796 Y28.622 E.01592
G1 X68.961 Y28.608 E.00686
; LINE_WIDTH: 0.528219
G1 F12981.704
G1 X69.125 Y28.595 E.00652
; LINE_WIDTH: 0.494305
G1 F13883
G1 X69.467 Y28.575 E.01261
; LINE_WIDTH: 0.445971
G1 X70.156 Y28.554 E.02261
G1 X71.167 Y28.574 E.03324
; LINE_WIDTH: 0.49308
G1 X71.509 Y28.595 E.01254
; LINE_WIDTH: 0.527341
G1 F13005.218
G1 X71.683 Y28.609 E.0069
; LINE_WIDTH: 0.55451
G1 F12314.556
G1 X71.848 Y28.622 E.0069
; LINE_WIDTH: 0.555029
G1 F12302.066
G1 X72.075 Y28.93 E.01597
G1 X75.487 Y28.643 F30000
; LINE_WIDTH: 0.112294
G1 F13883
G1 X75.578 Y28.568 E.00067
; LINE_WIDTH: 0.13877
G1 X75.669 Y28.493 E.00092
; LINE_WIDTH: 0.170112
G1 X75.846 Y28.36 E.0023
G1 X75.987 Y28.382 F30000
; LINE_WIDTH: 0.127943
G1 F13883
G2 X75.629 Y28.455 I1.539 J8.425 E.00253
G1 X77.662 Y28.378 F30000
; LINE_WIDTH: 0.181484
G1 F13883
G1 X78.567 Y28.621 E.01058
G1 X78.763 Y28.819 F30000
; LINE_WIDTH: 0.188493
G1 F13883
G3 X79.001 Y29.718 I-25.099 J7.139 E.01103
G1 X78.994 Y29.719 F30000
; LINE_WIDTH: 0.112321
G1 F13883
G2 X78.825 Y28.907 I-17.913 J3.306 E.0047
G1 X78.744 Y29.042 F30000
; LINE_WIDTH: 0.335445
G1 F13883
G1 X78.733 Y29.026 E.00044
G2 X78.277 Y28.595 I-1.248 J.864 E.01509
; LINE_WIDTH: 0.293103
G2 X78.139 Y28.523 I-1.037 J1.802 E.00317
; LINE_WIDTH: 0.260979
G1 X78.064 Y28.49 E.00145
; LINE_WIDTH: 0.235862
G1 X77.706 Y28.36 E.00599
G1 X78.744 Y29.042 F30000
; LINE_WIDTH: 0.299806
G1 F13883
G3 X78.853 Y29.235 I-2.642 J1.617 E.00464
; LINE_WIDTH: 0.241625
G3 X79.015 Y29.669 I-5.263 J2.217 E.00752
G1 X78.994 Y31.386 F30000
; LINE_WIDTH: 0.11224
G1 F13883
G3 X78.929 Y31.715 I-7.009 J-1.215 E.00189
G1 X78.907 Y31.66 F30000
; LINE_WIDTH: 0.165018
G1 F13883
G1 X79.016 Y31.507 E.00187
G1 X78.907 Y31.66 F30000
; LINE_WIDTH: 0.138772
G1 F13883
G1 X78.834 Y31.752 E.00092
; LINE_WIDTH: 0.112318
G1 X78.761 Y31.845 E.00067
G1 X76.176 Y33.603 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13883
G1 X74.547 Y33.603 E.05401
G1 X73.772 Y32.827 E.03637
G1 X73.772 Y33.103 E.00916
G1 X74.07 Y33.304 E.01193
G1 X75.094 Y32.28 E.04804
G3 X74.393 Y30.847 I1.759 J-1.749 E.05389
G1 X73.455 Y33.38 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.115836
G1 F13883
G1 X73.627 Y33.496 E.00123
G1 X73.809 Y33.747 F30000
; LINE_WIDTH: 0.120446
G1 F13883
G1 X73.91 Y33.791 E.0007
G1 X73.995 Y33.921 E.00098
; WIPE_START
G1 F15000
G1 X73.91 Y33.791 E-.44429
G1 X73.809 Y33.747 E-.31571
; WIPE_END
G1 E-.04 F1800
G1 X73.995 Y40.185 Z2.4 F30000
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.120382
G1 F13883
G1 X73.91 Y40.315 E.00098
G1 X73.81 Y40.356 E.00069
G1 X73.627 Y40.611 F30000
; LINE_WIDTH: 0.114343
G1 F13883
G1 X73.455 Y40.726 E.0012
G1 X74.39 Y43.259 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13883
G3 X75.094 Y41.826 I2.523 J.35 E.05387
G1 X74.071 Y40.802 E.04801
G1 X73.772 Y41.002 E.01193
G1 X73.772 Y41.278 E.00918
G1 X74.547 Y40.503 E.03637
G1 X76.176 Y40.503 E.05401
G1 X78.76 Y42.261 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.111419
G1 F13883
G1 X78.858 Y42.384 E.00088
; LINE_WIDTH: 0.149311
G1 X78.93 Y42.478 E.00103
; LINE_WIDTH: 0.172164
G1 X79.016 Y42.599 E.00156
G1 X78.994 Y42.719 F30000
; LINE_WIDTH: 0.112247
G1 F13883
G2 X78.929 Y42.391 I-7.014 J1.216 E.00189
G1 X78.994 Y44.386 F30000
; LINE_WIDTH: 0.112321
G1 F13883
G3 X78.824 Y45.199 I-17.893 J-3.302 E.0047
G1 X78.744 Y45.064 F30000
; LINE_WIDTH: 0.335252
G1 F13883
G1 X78.733 Y45.079 E.00044
G3 X78.277 Y45.511 I-1.265 J-.882 E.01507
; LINE_WIDTH: 0.293136
G3 X78.139 Y45.583 I-1.041 J-1.81 E.00317
; LINE_WIDTH: 0.260988
G1 X78.064 Y45.616 E.00146
; LINE_WIDTH: 0.235885
G1 X77.705 Y45.747 E.00602
G1 X77.66 Y45.731 F30000
; LINE_WIDTH: 0.183519
G1 F13883
G2 X78.55 Y45.497 I-5.153 J-21.419 E.01054
G1 X78.744 Y45.064 F30000
; LINE_WIDTH: 0.29907
G1 F13883
G2 X78.851 Y44.875 I-2.637 J-1.613 E.00454
G1 X78.855 Y44.865 E.00021
; LINE_WIDTH: 0.24774
G2 X78.914 Y44.717 I-1.964 J-.862 E.00266
; LINE_WIDTH: 0.197115
G1 X79.009 Y44.389 E.00429
G1 X75.99 Y45.725 F30000
; LINE_WIDTH: 0.128851
G1 F13883
G3 X75.63 Y45.651 I1.433 J-7.877 E.00258
G1 X75.669 Y45.613 F30000
; LINE_WIDTH: 0.17048
G1 F13883
G1 X75.848 Y45.747 E.00232
G1 X75.669 Y45.613 F30000
; LINE_WIDTH: 0.138615
G1 F13883
G1 X75.59 Y45.548 E.0008
; LINE_WIDTH: 0.108061
G1 X75.487 Y45.462 E.00071
G1 X72.071 Y45.177 F30000
; LINE_WIDTH: 0.54759
G1 F12483.412
G1 X71.844 Y45.485 E.01574
; LINE_WIDTH: 0.554959
G1 F12303.768
G1 X71.681 Y45.498 E.00681
; LINE_WIDTH: 0.528125
G1 F12984.208
G1 X71.509 Y45.511 E.00683
; LINE_WIDTH: 0.493996
G1 F13883
G1 X71.167 Y45.532 E.01257
; LINE_WIDTH: 0.446822
G1 X70.156 Y45.552 E.03331
G1 X69.467 Y45.531 E.02266
; LINE_WIDTH: 0.495084
G1 X69.125 Y45.511 E.01263
; LINE_WIDTH: 0.528855
G1 F12964.702
G1 X68.962 Y45.498 E.00647
; LINE_WIDTH: 0.549797
G1 F12429.061
G1 X68.799 Y45.485 E.00675
G1 X68.572 Y45.177 E.01581
G1 X65.071 Y45.52 F30000
; LINE_WIDTH: 0.112329
G1 F13883
G1 X64.976 Y45.591 E.00067
; LINE_WIDTH: 0.15062
G1 X64.757 Y45.747 E.00236
G1 X62.99 Y45.725 F30000
; LINE_WIDTH: 0.128851
G1 F13883
G3 X62.63 Y45.651 I1.431 J-7.87 E.00258
G1 X62.669 Y45.613 F30000
; LINE_WIDTH: 0.17048
G1 F13883
G1 X62.848 Y45.747 E.00232
G1 X62.669 Y45.613 F30000
; LINE_WIDTH: 0.138615
G1 F13883
G1 X62.59 Y45.548 E.0008
; LINE_WIDTH: 0.108062
G1 X62.487 Y45.462 E.00071
G1 X57.822 Y45.358 F30000
; LINE_WIDTH: 0.43172
G1 F13883
G1 X57.822 Y42.358 E.09505
; WIPE_START
G1 F15000
G1 X57.822 Y44.358 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X65.45 Y44.112 Z2.4 F30000
G1 X82.82 Y43.552 Z2.4
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.431707
G1 F13883
G1 X82.822 Y40.747 E.08884
G1 X82.82 Y43.552 F30000
; LINE_WIDTH: 0.408911
G1 F13883
G1 X82.899 Y43.609 E.0029
; LINE_WIDTH: 0.369617
G1 X82.977 Y43.666 E.00259
G1 X82.871 Y35.879 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13883
G1 X82.871 Y34.251 E.05401
G1 X82.327 Y33.707 E.02551
G1 X82.259 Y33.707 E.00228
G2 X82.124 Y33.503 I-.17 J-.034 E.009
G1 X81.547 Y33.503 E.01913
G1 X78.736 Y36.314 E.13186
G3 X78.736 Y37.792 I-8.013 J.739 E.04909
G1 X81.547 Y40.603 E.13186
G1 X82.124 Y40.603 E.01913
G2 X82.258 Y40.399 I-.035 J-.169 E.00897
G1 X82.327 Y40.399 E.00231
G1 X82.871 Y39.855 E.02552
G1 X82.871 Y38.227 E.05401
G1 X82.822 Y33.358 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.430547
G1 F13883
G1 X82.826 Y30.548 E.08877
; LINE_WIDTH: 0.393675
G1 X82.909 Y30.505 E.00266
; LINE_WIDTH: 0.354657
G1 X82.991 Y30.462 E.00236
; CHANGE_LAYER
; Z_HEIGHT: 2.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X82.909 Y30.505 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 11/40
; update layer progress
M73 L11
M991 S0 P10 ;notify layer change
G17
G3 Z2.4 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X70.615 Y41.645
G1 Z2.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13693
G1 X70.133 Y41.65 E.01599
G3 X70.194 Y32.454 I.197 J-4.597 E.46847
G3 X70.886 Y32.485 I.118 J5.005 E.023
G3 X70.675 Y41.642 I-.556 J4.568 E.44959
G1 X70.539 Y41.254 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.149 Y41.253 E.01197
G3 X70.208 Y32.846 I.18 J-4.203 E.39678
G3 X70.838 Y32.875 I.105 J4.57 E.0194
G3 X70.608 Y41.248 I-.508 J4.176 E.38185
G1 X70.599 Y41.249 E.0003
; WIPE_START
M204 S10000
G1 X70.149 Y41.253 E-.17077
G1 X69.691 Y41.216 E-.17461
G1 X69.241 Y41.122 E-.17471
G1 X69.021 Y41.057 E-.08745
G1 X68.646 Y40.912 E-.15246
; WIPE_END
G1 E-.04 F1800
G1 X67.728 Y33.335 Z2.6 F30000
G1 X67.267 Y29.532 Z2.6
G1 Z2.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13693
G1 X68.24 Y29.224 E.03384
G3 X70.16 Y28.952 I2.225 J8.804 E.06444
G3 X73.424 Y29.547 I.103 J8.692 E.11074
G1 X73.424 Y33.113 E.11828
G1 X72.35 Y32.595 E.03955
G2 X68.496 Y32.508 I-2.03 J4.52 E.13133
G2 X67.22 Y33.113 I6.108 J14.548 E.04687
G1 X67.22 Y29.557 E.11795
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.813 J7.836 E.08027
G3 X73.032 Y29.83 I.131 J7.916 E.08977
G1 X73.032 Y32.488 E.08168
G2 X71.906 Y32.007 I-3.719 J7.137 E.03767
G2 X67.612 Y32.488 I-1.582 J5.281 E.13643
G1 X67.612 Y29.89 E.07983
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.29778
G1 X68.942 Y29.467 E-.23429
G1 X69.536 Y29.384 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X72.602 Y36.373 Z2.6 F30000
G1 X74.262 Y40.155 Z2.6
G1 Z2.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13693
G1 X74.78 Y39.081 E.03956
G2 X74.866 Y35.227 I-4.52 J-2.029 E.13132
G2 X74.262 Y33.951 I-14.548 J6.108 E.04687
G1 X77.828 Y33.951 E.11828
G3 X78.345 Y35.923 I-8.929 J3.395 E.06775
G3 X77.828 Y40.155 I-8.624 J1.094 E.14289
G1 X74.322 Y40.155 E.11629
G1 X74.886 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X75.388 Y38.575 I-6.826 J-3.583 E.03965
G2 X74.886 Y34.343 I-5.308 J-1.517 E.13446
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.317 J2.71 E.17009
G1 X74.946 Y39.763 E.07984
; WIPE_START
M204 S10000
G1 X75.23 Y39.025 E-.3005
G1 X75.388 Y38.575 E-.18096
G1 X75.504 Y38.116 E-.17996
G1 X75.538 Y37.859 E-.09858
; WIPE_END
G1 E-.04 F1800
G1 X78.788 Y30.953 Z2.6 F30000
G1 X78.918 Y30.676 Z2.6
G1 Z2.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13693
G1 X78.873 Y31.014 E.01132
G3 X76.682 Y28.455 I-2.05 J-.463 E.30839
M73 P60 R6
G3 X77.048 Y28.462 I.131 J2.61 E.01216
G3 X78.924 Y30.617 I-.225 J2.09 E.10417
G1 X78.525 Y30.522 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.53 Y30.628 E.00326
G3 X76.708 Y28.846 I-1.708 J-.076 E.24166
G3 X77.009 Y28.853 I.105 J2.142 E.00924
G3 X78.517 Y30.327 I-.186 J1.699 E.06982
G1 X78.523 Y30.463 E.00418
; WIPE_START
M204 S10000
G1 X78.53 Y30.628 E-.06312
G1 X78.49 Y30.928 E-.11487
G1 X78.382 Y31.249 E-.12873
G1 X78.257 Y31.483 E-.10089
G1 X78.07 Y31.721 E-.11487
G1 X77.845 Y31.923 E-.11489
G1 X77.588 Y32.082 E-.11487
G1 X77.569 Y32.089 E-.00775
; WIPE_END
G1 E-.04 F1800
G1 X75.768 Y39.506 Z2.6 F30000
G1 X74.733 Y43.769 Z2.6
G1 Z2.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13693
G1 X74.73 Y43.738 E.00101
G3 X76.682 Y41.455 I2.093 J-.187 E.11103
G3 X77.048 Y41.462 I.131 J2.61 E.01216
G3 X74.795 Y44.104 I-.225 J2.09 E.30251
G1 X74.744 Y43.828 E.00932
G1 X75.118 Y43.642 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.119 Y43.402 E.00739
G3 X76.708 Y41.846 I1.703 J.15 E.07438
G3 X77.009 Y41.853 I.105 J2.142 E.00924
G3 X75.119 Y43.704 I-.186 J1.699 E.23711
G1 X75.119 Y43.702 E.00005
; WIPE_START
M204 S10000
G1 X75.119 Y43.402 E-.11419
G1 X75.171 Y43.104 E-.11481
G1 X75.217 Y42.96 E-.05752
G1 X75.347 Y42.687 E-.11483
G1 X75.522 Y42.441 E-.11493
G1 X75.738 Y42.229 E-.11483
G1 X75.86 Y42.139 E-.05757
G1 X76.024 Y42.047 E-.07133
; WIPE_END
G1 E-.04 F1800
G1 X68.445 Y41.14 Z2.6 F30000
G1 X67.22 Y40.993 Z2.6
G1 Z2.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13693
G1 X68.293 Y41.511 E.03955
G2 X72.147 Y41.598 I2.03 J-4.545 E.1313
G2 X73.424 Y40.993 I-6.108 J-14.548 E.04687
G1 X73.424 Y44.559 E.11828
G3 X71.452 Y45.076 I-3.395 J-8.929 E.06775
G3 X67.22 Y44.559 I-1.094 J-8.624 E.14289
G1 X67.22 Y41.053 E.11629
G1 X67.612 Y41.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X68.798 Y42.119 I3.669 J-7.029 E.03963
G2 X73.032 Y41.617 I1.518 J-5.308 E.13448
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.317 E.17009
G1 X67.612 Y41.677 E.07984
; WIPE_START
M204 S10000
G1 X68.291 Y41.936 E-.2763
G1 X68.798 Y42.119 E-.20489
G1 X69.493 Y42.278 E-.27067
G1 X69.514 Y42.28 E-.00813
; WIPE_END
G1 E-.04 F1800
G1 X65.907 Y43.305 Z2.6 F30000
G1 Z2.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13693
M73 P60 R5
G1 X65.922 Y43.651 E.0115
G3 X63.682 Y41.455 I-2.099 J-.1 E.32055
G3 X64.048 Y41.462 I.131 J2.61 E.01216
G3 X65.902 Y43.246 I-.225 J2.09 E.09183
G1 X65.528 Y43.58 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.53 Y43.63 E.00155
G3 X63.708 Y41.846 I-1.708 J-.078 E.24161
G3 X64.009 Y41.853 I.105 J2.142 E.00924
G3 X65.516 Y43.327 I-.186 J1.699 E.06982
G1 X65.525 Y43.52 E.00595
; WIPE_START
M204 S10000
G1 X65.53 Y43.63 E-.04198
G1 X65.49 Y43.928 E-.11417
G1 X65.45 Y44.074 E-.05747
G1 X65.333 Y44.353 E-.11486
G1 X65.169 Y44.606 E-.11487
G1 X64.962 Y44.827 E-.11488
G1 X64.72 Y45.008 E-.11489
G1 X64.516 Y45.11 E-.08688
; WIPE_END
G1 E-.04 F1800
G1 X62.8 Y40.107 Z2.6 F30000
G1 Z2.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13693
G1 X62.492 Y39.135 E.03384
G3 X62.299 Y38.183 I9.254 J-2.375 E.03223
G3 X62.816 Y33.951 I8.625 J-1.094 E.14289
G1 X66.381 Y33.951 E.11828
G1 X65.863 Y35.025 E.03956
G2 X65.801 Y38.935 I4.537 J2.028 E.13334
G2 X66.381 Y40.155 I13.91 J-5.869 E.04481
G1 X62.825 Y40.155 E.11795
G1 X63.099 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.317 J-2.71 E.17009
G1 X65.757 Y34.343 E.08168
G2 X65.256 Y35.53 I7.027 J3.667 E.03963
G2 X65.757 Y39.763 I5.308 J1.518 E.13448
G1 X63.159 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X62.871 Y39.034 E-.29778
G1 X62.723 Y38.354 E-.26447
G1 X62.663 Y37.837 E-.19775
; WIPE_END
G1 E-.04 F1800
G1 X65.494 Y31.823 Z2.6 F30000
G1 Z2.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13693
G1 X65.477 Y31.848 E.00101
G3 X63.682 Y28.455 I-1.654 J-1.296 E.27753
G3 X64.048 Y28.462 I.131 J2.61 E.01216
G3 X65.68 Y31.536 I-.225 J2.09 E.13601
G1 X65.527 Y31.772 E.00933
G1 X65.234 Y31.506 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.168 Y31.606 E.00369
G3 X63.708 Y28.846 I-1.346 J-1.054 E.20912
G3 X64.009 Y28.853 I.105 J2.142 E.00924
G3 X65.332 Y31.352 I-.186 J1.699 E.10236
G1 X65.267 Y31.455 E.00375
; WIPE_START
M204 S10000
G1 X65.168 Y31.606 E-.06842
G1 X64.962 Y31.827 E-.11485
G1 X64.72 Y32.008 E-.11489
G1 X64.448 Y32.144 E-.11557
G1 X64.16 Y32.229 E-.11417
G1 X63.859 Y32.263 E-.11483
G1 X63.558 Y32.243 E-.11491
G1 X63.552 Y32.241 E-.00236
; WIPE_END
G1 E-.04 F1800
G1 X60.639 Y39.296 Z2.6 F30000
G1 X58.22 Y45.155 Z2.6
G1 Z2.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13693
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.019 J-1.606 E.08238
G1 X61.424 Y30.537 E.43229
G2 X59.837 Y28.951 I-1.606 J.019 E.08238
G1 X58.22 Y28.951 E.05367
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12591
G1 X77.849 Y28.156 E.67756
G3 X79.22 Y29.564 I-.029 J1.399 E.07224
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.944 Y30.175 I.191 J1.792 E.01734
G3 X83.22 Y30.569 I-.14 J.391 E.01698
G1 X83.22 Y43.537 E.43019
G3 X82.806 Y43.951 I-.402 J.012 E.02174
G1 X82.424 Y43.951 E.01268
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.11911
G3 X77.81 Y45.951 I-1.401 J.008 E.07356
G1 X57.424 Y45.951 E.67626
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.009 J-1.213 E.05802
G1 X61.032 Y30.547 E.3998
G2 X59.827 Y29.343 I-1.213 J.009 E.05802
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X77.857 Y27.764 E.6399
G3 X79.612 Y29.557 I-.037 J1.791 E.08539
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.904 Y29.767 I.392 J8.326 E.02682
G3 X83.612 Y30.558 I-.096 J.798 E.03562
G1 X83.612 Y43.547 E.39911
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.0985
G3 X77.817 Y46.343 I-1.793 J.001 E.08661
G1 X57.032 Y46.343 E.63869
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46248
G1 X60.073 Y44.737 E-.09404
G1 X60.314 Y44.659 E-.09613
G1 X60.533 Y44.532 E-.09616
G1 X60.555 Y44.512 E-.0112
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z2.6 F30000
G1 Z2.2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.43172
G1 F13693
G1 X57.822 Y42.358 E.09505
G1 X57.822 Y45.358 F30000
; LINE_WIDTH: 0.470633
G1 F13693
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432212
G2 X59.853 Y45.553 I.913 J-71.999 E.05828
G1 X60.042 Y45.547 E.00598
; LINE_WIDTH: 0.473561
G2 X60.528 Y45.494 I-.291 J-4.892 E.01717
G1 X61.676 Y44.827 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13693
G1 X61.545 Y44.848 E.00408
G1 X61.397 Y44.767 E.00518
G1 X61.018 Y45.148 E.01653
G1 X60.888 Y45.23 E.0047
G1 X60.932 Y45.559 E.01018
G1 X62.019 Y45.559 E.03339
G1 X61.994 Y45.438 E.00379
G3 X62.081 Y45.328 I.409 J.235 E.0043
G3 X61.711 Y44.875 I2.373 J-2.315 E.01799
G1 X61.469 Y44.347 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114516
G1 F13693
G2 X61.559 Y44.17 I-.431 J-.33 E.00116
G1 X61.564 Y44.102 E.0004
G1 X61.627 Y42.635 F30000
; LINE_WIDTH: 0.146557
G1 F13693
G1 X61.759 Y42.443 E.00196
; LINE_WIDTH: 0.112334
G1 X61.828 Y42.347 E.00067
G1 X62.487 Y45.463 F30000
; LINE_WIDTH: 0.108045
G1 F13693
G1 X62.59 Y45.548 E.00071
; LINE_WIDTH: 0.13855
G1 X62.669 Y45.613 E.0008
; LINE_WIDTH: 0.170405
G1 X62.848 Y45.747 E.00232
G1 X62.99 Y45.725 F30000
; LINE_WIDTH: 0.12886
G1 F13693
G3 X62.63 Y45.651 I1.429 J-7.857 E.00258
G1 X64.757 Y45.747 F30000
; LINE_WIDTH: 0.150491
G1 F13693
G1 X64.976 Y45.591 E.00236
; LINE_WIDTH: 0.112259
G1 X65.07 Y45.52 E.00067
G1 X66.871 Y42.907 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13693
G1 X66.871 Y41.279 E.05401
G1 X66.096 Y40.503 E.03637
G1 X66.372 Y40.503 E.00915
G1 X66.573 Y40.801 E.01193
G1 X65.551 Y41.823 E.04793
G2 X64.116 Y41.121 I-2.102 J2.477 E.05357
G1 X66.65 Y40.19 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114485
G1 F13693
G1 X66.763 Y40.358 E.00118
G1 X67.016 Y40.61 F30000
; LINE_WIDTH: 0.115095
G1 F13693
G1 X67.19 Y40.727 E.00123
; WIPE_START
G1 F15000
G1 X67.016 Y40.61 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.572 Y45.177 Z2.6 F30000
G1 Z2.2
G1 E.8 F1800
; LINE_WIDTH: 0.549454
G1 F12437.485
G1 X68.799 Y45.485 E.0158
G1 X68.962 Y45.498 E.00675
; LINE_WIDTH: 0.528838
G1 F12965.151
G1 X69.125 Y45.511 E.00647
; LINE_WIDTH: 0.495065
G1 F13693
G1 X69.467 Y45.531 E.01262
; LINE_WIDTH: 0.446822
G1 X70.156 Y45.552 E.02266
G1 X71.167 Y45.532 E.03331
; LINE_WIDTH: 0.493986
G1 X71.508 Y45.512 E.01256
; LINE_WIDTH: 0.535047
G1 F12801.594
G1 X71.768 Y45.491 E.01042
; LINE_WIDTH: 0.563492
G1 F12102.075
G1 X72.105 Y45.458 E.01438
G1 X75.487 Y45.462 F30000
; LINE_WIDTH: 0.108049
G1 F13693
G1 X75.59 Y45.548 E.00071
; LINE_WIDTH: 0.138568
G1 X75.669 Y45.614 E.0008
; LINE_WIDTH: 0.170418
G1 X75.848 Y45.747 E.00232
G1 X75.99 Y45.725 F30000
; LINE_WIDTH: 0.128848
G1 F13693
G3 X75.63 Y45.651 I1.429 J-7.859 E.00257
G1 X77.66 Y45.731 F30000
; LINE_WIDTH: 0.183593
G1 F13693
G2 X78.552 Y45.496 I-4.685 J-19.649 E.01058
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.293151
G1 F13693
G3 X78.139 Y45.583 I-1.039 J-1.805 E.00317
; LINE_WIDTH: 0.260979
G1 X78.064 Y45.616 E.00146
; LINE_WIDTH: 0.23585
G1 X77.705 Y45.747 E.00602
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.335441
G1 F13693
G2 X78.733 Y45.079 I-.791 J-1.295 E.01508
G1 X78.744 Y45.064 E.00044
; LINE_WIDTH: 0.299033
G2 X78.851 Y44.875 I-2.63 J-1.61 E.00454
G1 X78.855 Y44.865 E.00021
; LINE_WIDTH: 0.247758
G2 X78.914 Y44.717 I-1.956 J-.859 E.00266
; LINE_WIDTH: 0.197118
G1 X79.011 Y44.384 E.00437
G1 X78.994 Y44.381 F30000
; LINE_WIDTH: 0.12878
G1 F13693
G3 X78.82 Y45.207 I-24.857 J-4.815 E.00591
G1 X78.994 Y42.719 F30000
; LINE_WIDTH: 0.112266
G1 F13693
G2 X78.929 Y42.391 I-7.013 J1.216 E.00189
G1 X78.859 Y42.386 F30000
; LINE_WIDTH: 0.150429
G1 F13693
G1 X78.933 Y42.482 E.00106
; LINE_WIDTH: 0.1729
G1 X79.016 Y42.599 E.00152
G1 X78.859 Y42.386 F30000
; LINE_WIDTH: 0.111776
G1 F13693
G1 X78.76 Y42.261 E.0009
G1 X76.176 Y40.503 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13693
G1 X74.547 Y40.503 E.05401
G1 X73.772 Y41.278 E.03637
G1 X73.772 Y41.002 E.00918
G1 X74.071 Y40.802 E.01193
G1 X75.094 Y41.826 E.04801
G2 X74.393 Y43.259 I1.76 J1.75 E.05389
G1 X73.455 Y40.726 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114345
G1 F13693
G1 X73.627 Y40.611 E.0012
G1 X73.809 Y40.357 F30000
; LINE_WIDTH: 0.120372
G1 F13693
G1 X73.91 Y40.315 E.00069
G1 X73.995 Y40.185 E.00098
; WIPE_START
G1 F15000
G1 X73.91 Y40.315 E-.44509
G1 X73.809 Y40.357 E-.31491
; WIPE_END
G1 E-.04 F1800
G1 X73.995 Y33.921 Z2.6 F30000
G1 Z2.2
G1 E.8 F1800
; LINE_WIDTH: 0.12037
G1 F13693
G1 X73.91 Y33.791 E.00098
G1 X73.811 Y33.747 E.00069
G1 X73.627 Y33.495 F30000
; LINE_WIDTH: 0.114232
G1 F13693
G1 X73.456 Y33.381 E.0012
G1 X74.393 Y30.847 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13693
G2 X75.094 Y32.28 I2.455 J-.313 E.05389
G1 X74.071 Y33.304 E.04801
G1 X73.772 Y33.104 E.01192
G1 X73.772 Y32.827 E.00918
G1 X74.547 Y33.603 E.03637
G1 X76.176 Y33.603 E.05401
G1 X78.76 Y31.846 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112352
G1 F13693
G1 X78.834 Y31.753 E.00067
; LINE_WIDTH: 0.138913
G1 X78.907 Y31.66 E.00093
; LINE_WIDTH: 0.165196
G1 X79.016 Y31.507 E.00187
G1 X78.994 Y31.381 F30000
; LINE_WIDTH: 0.126591
G1 F13693
G3 X78.927 Y31.717 I-10.482 J-1.911 E.00234
G1 X78.994 Y29.719 F30000
; LINE_WIDTH: 0.11234
G1 F13693
G2 X78.825 Y28.908 I-18.527 J3.424 E.00469
G1 X78.763 Y28.819 F30000
; LINE_WIDTH: 0.187536
G1 F13693
G3 X79.001 Y29.718 I-25.993 J7.381 E.01096
G1 X79.015 Y29.67 F30000
; LINE_WIDTH: 0.241708
G1 F13693
G2 X78.853 Y29.235 I-5.292 J1.729 E.00753
; LINE_WIDTH: 0.299832
G2 X78.744 Y29.042 I-2.739 J1.417 E.00464
; LINE_WIDTH: 0.33544
G1 X78.733 Y29.026 E.00044
G2 X78.277 Y28.595 I-1.248 J.864 E.01508
; LINE_WIDTH: 0.293176
G2 X78.14 Y28.523 I-1.035 J1.797 E.00317
; LINE_WIDTH: 0.260966
G1 X78.064 Y28.49 E.00146
; LINE_WIDTH: 0.235859
G1 X77.707 Y28.36 E.00598
G1 X77.663 Y28.378 F30000
; LINE_WIDTH: 0.181655
G1 F13693
G1 X78.567 Y28.62 E.01058
G1 X75.987 Y28.382 F30000
; LINE_WIDTH: 0.127887
G1 F13693
G2 X75.629 Y28.456 I1.379 J7.586 E.00253
G1 X75.669 Y28.493 F30000
; LINE_WIDTH: 0.170097
G1 F13693
G1 X75.846 Y28.36 E.0023
G1 X75.669 Y28.493 F30000
; LINE_WIDTH: 0.138775
G1 F13693
G1 X75.578 Y28.568 E.00092
; LINE_WIDTH: 0.112276
G1 X75.487 Y28.643 E.00067
G1 X72.075 Y28.93 F30000
; LINE_WIDTH: 0.55536
G1 F12294.126
G1 X71.848 Y28.622 E.01598
; LINE_WIDTH: 0.554478
G1 F12315.335
G1 X71.683 Y28.609 E.00691
; LINE_WIDTH: 0.527243
G1 F13007.854
G1 X71.508 Y28.595 E.00692
; LINE_WIDTH: 0.492967
G1 F13693
G1 X71.167 Y28.574 E.01253
; LINE_WIDTH: 0.445882
G1 X70.156 Y28.554 E.03323
G1 X69.467 Y28.575 E.02261
; LINE_WIDTH: 0.494222
G1 X69.125 Y28.595 E.01261
; LINE_WIDTH: 0.528151
G1 F12983.509
G1 X68.961 Y28.609 E.00653
; LINE_WIDTH: 0.553874
G1 F12329.878
G1 X68.796 Y28.622 E.00687
G1 X68.569 Y28.93 E.01594
G1 X65.071 Y28.586 F30000
; LINE_WIDTH: 0.112311
G1 F13693
G1 X64.976 Y28.515 E.00067
; LINE_WIDTH: 0.150476
G1 X64.758 Y28.359 E.00235
G1 X62.989 Y28.381 F30000
; LINE_WIDTH: 0.128544
G1 F13693
G2 X62.63 Y28.454 I1.515 J8.309 E.00256
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.138777
G1 F13693
G1 X62.578 Y28.568 E.00092
; LINE_WIDTH: 0.112329
G1 X62.487 Y28.643 E.00067
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.170282
G1 F13693
G1 X62.848 Y28.359 E.00232
G1 X61.677 Y29.274 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13693
G1 X62.085 Y28.773 E.01987
G1 X62 Y28.661 E.00432
G1 X62.022 Y28.547 E.00357
G1 X60.932 Y28.547 E.03349
G1 X60.889 Y28.876 E.01018
G1 X61.291 Y29.203 E.01594
G1 X61.395 Y29.34 E.00528
G1 X61.558 Y29.255 E.00565
G1 X61.618 Y29.264 E.00184
G1 X61.469 Y29.759 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.116544
G1 F13693
G1 X61.593 Y29.968 E.00145
G1 X61.646 Y31.386 F30000
; LINE_WIDTH: 0.143104
G1 F13693
G2 X61.744 Y31.642 I.411 J-.011 E.00228
; LINE_WIDTH: 0.113906
G1 X61.804 Y31.727 E.0006
; LINE_WIDTH: 0.0978168
G1 X61.828 Y31.758 E.00018
G1 X64.116 Y32.985 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13693
G2 X65.551 Y32.283 I-.284 J-2.399 E.05405
G1 X66.573 Y33.304 E.04792
G1 X66.372 Y33.603 E.01193
G1 X66.096 Y33.603 E.00915
G1 X66.871 Y32.827 E.03637
G1 X66.871 Y31.199 E.05401
G1 X67.188 Y33.379 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114253
G1 F13693
G1 X67.016 Y33.494 E.0012
G1 X66.763 Y33.747 F30000
; LINE_WIDTH: 0.114473
G1 F13693
G1 X66.65 Y33.916 E.00118
; WIPE_START
G1 F15000
G1 X66.763 Y33.747 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.198 Y35.303 Z2.6 F30000
G1 Z2.2
G1 E.8 F1800
; LINE_WIDTH: 0.547056
G1 F12496.633
G1 X61.89 Y35.531 E.01573
; LINE_WIDTH: 0.55495
G1 F12303.985
G1 X61.877 Y35.694 E.00682
; LINE_WIDTH: 0.528085
G1 F12985.275
G1 X61.863 Y35.866 E.00684
; LINE_WIDTH: 0.49398
G1 F13693
G1 X61.843 Y36.207 E.01256
; LINE_WIDTH: 0.446822
G1 X61.822 Y37.219 E.03331
G1 X61.843 Y37.907 E.02266
; LINE_WIDTH: 0.495071
G1 X61.864 Y38.249 E.01262
; LINE_WIDTH: 0.536452
G1 F12765.134
G1 X61.884 Y38.507 E.0104
; LINE_WIDTH: 0.563656
G1 F12098.268
G1 X61.916 Y38.836 E.01404
; WIPE_START
G1 X61.884 Y38.507 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X57.953 Y31.965 Z2.6 F30000
G1 X57.822 Y31.747 Z2.6
G1 Z2.2
G1 E.8 F1800
; LINE_WIDTH: 0.43172
G1 F13693
G1 X57.822 Y28.747 E.09505
; LINE_WIDTH: 0.470608
G1 X57.855 Y28.586 E.00573
G1 X57.935 Y28.57 E.00287
; LINE_WIDTH: 0.448327
G1 X58.016 Y28.553 E.00272
; LINE_WIDTH: 0.432066
G3 X59.853 Y28.553 I.911 J66.95 E.05826
G1 X60.042 Y28.559 E.00598
; LINE_WIDTH: 0.473384
G3 X60.528 Y28.612 I-.292 J4.897 E.01718
; WIPE_START
G1 F14635.385
G1 X60.042 Y28.559 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X67.645 Y29.222 Z2.6 F30000
G1 X82.831 Y30.546 Z2.6
G1 Z2.2
G1 E.8 F1800
; LINE_WIDTH: 0.384407
G1 F13693
G1 X82.911 Y30.504 E.00251
; LINE_WIDTH: 0.348451
G1 X82.991 Y30.462 E.00225
G1 X82.831 Y30.546 F30000
; LINE_WIDTH: 0.430502
G1 F13693
G1 X82.822 Y33.358 E.08883
G1 X82.871 Y38.227 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13693
G1 X82.871 Y39.855 E.05401
G1 X82.327 Y40.399 E.02552
G1 X82.259 Y40.399 E.00226
G3 X82.124 Y40.603 I-.17 J.034 E.009
G1 X81.547 Y40.603 E.01913
G1 X78.736 Y37.792 E.13186
G2 X78.731 Y36.32 I-8.291 J-.705 E.0489
G1 X81.547 Y33.503 E.13212
G1 X82.124 Y33.503 E.01913
G3 X82.259 Y33.707 I-.035 J.17 E.009
G1 X82.327 Y33.707 E.00228
G1 X82.871 Y34.251 E.02551
G1 X82.871 Y35.879 E.05401
G1 X82.822 Y40.747 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.429529
G1 F13693
G1 X82.821 Y43.556 E.08847
G2 X82.936 Y43.707 I.784 J-.477 E.00602
; CHANGE_LAYER
; Z_HEIGHT: 2.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X82.821 Y43.556 E-.07243
G1 X82.821 Y41.746 E-.68758
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 12/40
; update layer progress
M73 L12
M991 S0 P11 ;notify layer change
G17
G3 Z2.6 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X70.635 Y41.638
G1 Z2.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13764
G1 X70.384 Y41.653 E.00832
G3 X67.124 Y40.361 I-.063 J-4.601 E.11937
G3 X70.212 Y32.453 I3.198 J-3.308 E.35854
G3 X74.277 Y39.404 I.1 J4.605 E.32495
G3 X70.886 Y41.619 I-3.955 J-2.351 E.13912
G1 X70.695 Y41.633 E.00636
G1 X70.555 Y41.254 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.149 Y41.258 E.01247
G3 X70.218 Y32.845 I.181 J-4.205 E.39727
G3 X70.838 Y32.875 I.097 J4.551 E.01909
G3 X70.615 Y41.252 I-.507 J4.178 E.38194
; WIPE_START
M204 S10000
G1 X70.149 Y41.258 E-.17697
G1 X69.691 Y41.216 E-.17469
M73 P61 R5
G1 X69.241 Y41.122 E-.17471
G1 X69.021 Y41.057 E-.08745
G1 X68.662 Y40.918 E-.14618
; WIPE_END
G1 E-.04 F1800
G1 X67.734 Y33.342 Z2.8 F30000
G1 X67.267 Y29.532 Z2.8
G1 Z2.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13764
G1 X68.24 Y29.224 E.03383
G3 X70.16 Y28.952 I2.225 J8.804 E.06444
G3 X73.424 Y29.547 I.083 J8.801 E.11072
G1 X73.424 Y33.113 E.11828
G1 X72.35 Y32.595 E.03955
G2 X68.496 Y32.508 I-2.03 J4.52 E.13134
G2 X67.22 Y33.113 I6.112 J14.555 E.04687
G1 X67.22 Y29.557 E.11795
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.813 J7.836 E.08027
G3 X73.032 Y29.83 I.095 J8.125 E.08975
G1 X73.032 Y32.488 E.08168
G2 X71.844 Y31.987 I-3.574 J6.806 E.03966
G2 X67.612 Y32.488 I-1.517 J5.308 E.13445
G1 X67.612 Y29.89 E.07983
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.29776
G1 X68.942 Y29.467 E-.23431
G1 X69.536 Y29.384 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X65.566 Y31.722 Z2.8 F30000
G1 Z2.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13764
G1 X65.361 Y31.993 E.01128
G3 X63.803 Y28.452 I-1.53 J-1.44 E.27493
G3 X64.238 Y28.492 I.01 J2.289 E.01448
G3 X65.606 Y31.678 I-.407 J2.061 E.13528
G1 X65.239 Y31.506 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.073 Y31.724 E.00841
G3 X63.812 Y28.844 I-1.245 J-1.171 E.20731
G3 X64.16 Y28.876 I.001 J1.879 E.01075
G3 X65.277 Y31.461 I-.331 J1.677 E.10165
; WIPE_START
M204 S10000
G1 X65.073 Y31.724 E-.12656
G1 X64.845 Y31.923 E-.115
G1 X64.588 Y32.082 E-.11488
G1 X64.307 Y32.193 E-.11487
G1 X64.01 Y32.253 E-.11488
G1 X63.708 Y32.259 E-.11488
G1 X63.555 Y32.235 E-.05894
; WIPE_END
G1 E-.04 F1800
G1 X62.827 Y39.833 Z2.8 F30000
G1 X62.8 Y40.107 Z2.8
G1 Z2.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13764
G1 X62.492 Y39.135 E.03383
G3 X62.299 Y38.183 I9.256 J-2.376 E.03224
G3 X62.816 Y33.951 I8.625 J-1.094 E.1429
G1 X66.381 Y33.951 E.11828
G1 X65.865 Y35.022 E.03946
G2 X65.804 Y38.941 I4.536 J2.031 E.13364
G2 X66.381 Y40.155 I13.834 J-5.84 E.04461
G1 X62.825 Y40.155 E.11795
G1 X63.099 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.392 J-2.71 E.17002
G1 X65.757 Y34.343 E.08168
G2 X65.256 Y35.53 I7.032 J3.67 E.03963
G2 X65.757 Y39.763 I5.308 J1.518 E.13448
G1 X63.159 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X62.871 Y39.034 E-.29775
G1 X62.736 Y38.433 E-.23432
G1 X62.652 Y37.839 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X65.921 Y43.49 Z2.8 F30000
G1 Z2.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13764
G1 X65.913 Y43.832 E.01134
G3 X63.803 Y41.452 I-2.083 J-.279 E.31829
G3 X64.238 Y41.492 I.01 J2.286 E.01448
G3 X65.928 Y43.432 I-.407 J2.061 E.09187
G1 X65.525 Y43.582 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.523 Y43.78 E.00609
G3 X63.812 Y41.844 I-1.694 J-.227 E.23997
G3 X64.16 Y41.876 I.001 J1.876 E.01075
G3 X65.536 Y43.477 I-.331 J1.677 E.06991
G1 X65.531 Y43.522 E.00139
; WIPE_START
M204 S10000
G1 X65.523 Y43.78 E-.09808
G1 X65.45 Y44.074 E-.11514
G1 X65.333 Y44.353 E-.11488
G1 X65.257 Y44.483 E-.05748
G1 X65.07 Y44.721 E-.11489
G1 X64.845 Y44.923 E-.11485
G1 X64.588 Y45.082 E-.11488
G1 X64.515 Y45.111 E-.02981
; WIPE_END
G1 E-.04 F1800
G1 X67.22 Y40.993 Z2.8 F30000
G1 Z2.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13764
G1 X68.291 Y41.51 E.03945
G2 X72.147 Y41.598 I2.033 J-4.545 E.1314
G2 X73.424 Y40.993 I-6.108 J-14.548 E.04687
G1 X73.424 Y44.559 E.11828
G3 X71.452 Y45.076 I-3.395 J-8.93 E.06775
G3 X67.22 Y44.559 I-1.094 J-8.624 E.1429
G1 X67.22 Y41.053 E.11629
G1 X67.612 Y41.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X68.798 Y42.119 I3.67 J-7.033 E.03962
G2 X73.032 Y41.617 I1.518 J-5.308 E.13448
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.317 E.17009
G1 X67.612 Y41.677 E.07984
; WIPE_START
M204 S10000
G1 X68.13 Y41.867 E-.20985
G1 X68.798 Y42.119 E-.27123
G1 X69.493 Y42.278 E-.27077
G1 X69.514 Y42.28 E-.00815
; WIPE_END
G1 E-.04 F1800
G1 X74.722 Y43.583 Z2.8 F30000
G1 Z2.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13764
G1 X74.729 Y43.553 E.00103
G3 X76.803 Y41.452 I2.102 J.001 E.10858
G3 X77.238 Y41.492 I.01 J2.286 E.01448
G3 X74.761 Y43.921 I-.407 J2.062 E.30268
G1 X74.729 Y43.643 E.00931
G1 X75.118 Y43.63 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.122 Y43.553 E.00236
G3 X76.812 Y41.844 I1.707 J-.002 E.08192
G3 X77.16 Y41.876 I.001 J1.876 E.01075
G3 X75.149 Y43.852 I-.331 J1.674 E.22759
G1 X75.126 Y43.689 E.00506
; WIPE_START
M204 S10000
G1 X75.122 Y43.553 E-.05174
G1 X75.138 Y43.252 E-.11461
G1 X75.217 Y42.96 E-.11487
G1 X75.298 Y42.779 E-.07544
G1 X75.429 Y42.56 E-.09685
G1 X75.626 Y42.33 E-.1149
G1 X75.86 Y42.139 E-.11489
G1 X76.036 Y42.04 E-.07671
; WIPE_END
G1 E-.04 F1800
G1 X74.262 Y40.155 Z2.8 F30000
G1 Z2.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13764
G1 X74.78 Y39.081 E.03956
G2 X74.866 Y35.227 I-4.52 J-2.029 E.13132
G2 X74.262 Y33.951 I-14.548 J6.108 E.04687
G1 X77.828 Y33.951 E.11828
G3 X78.345 Y35.923 I-8.93 J3.395 E.06775
G3 X77.828 Y40.155 I-8.624 J1.094 E.1429
G1 X74.322 Y40.155 E.11629
G1 X74.886 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X75.388 Y38.575 I-6.805 J-3.574 E.03966
G2 X74.886 Y34.343 I-5.308 J-1.517 E.13445
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.317 J2.71 E.17009
G1 X74.946 Y39.763 E.07984
; WIPE_START
M204 S10000
G1 X75.23 Y39.025 E-.30053
G1 X75.388 Y38.575 E-.181
G1 X75.504 Y38.116 E-.17982
G1 X75.538 Y37.859 E-.09865
; WIPE_END
G1 E-.04 F1800
G1 X78.722 Y30.923 Z2.8 F30000
G1 X78.921 Y30.49 Z2.8
G1 Z2.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13764
G1 X78.914 Y30.832 E.01135
G3 X76.803 Y28.452 I-2.083 J-.279 E.31836
G3 X77.238 Y28.492 I.01 J2.289 E.01448
G3 X78.929 Y30.432 I-.407 J2.062 E.09188
G1 X78.528 Y30.514 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.52 Y30.78 E.00816
G3 X76.812 Y28.844 I-1.691 J-.229 E.23956
G3 X77.16 Y28.876 I.001 J1.879 E.01075
G3 X78.533 Y30.455 I-.331 J1.674 E.06919
; WIPE_START
M204 S10000
G1 X78.52 Y30.78 E-.12354
G1 X78.45 Y31.074 E-.11498
G1 X78.398 Y31.216 E-.05749
G1 X78.257 Y31.483 E-.11486
G1 X78.07 Y31.721 E-.11489
G1 X77.845 Y31.923 E-.11485
G1 X77.588 Y32.082 E-.11488
G1 X77.577 Y32.086 E-.00451
; WIPE_END
G1 E-.04 F1800
G1 X71.251 Y36.357 Z2.8 F30000
G1 X58.22 Y45.155 Z2.8
G1 Z2.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13764
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.019 J-1.606 E.08238
G1 X61.424 Y30.537 E.43229
G2 X59.837 Y28.951 I-1.606 J.019 E.08238
G1 X58.22 Y28.951 E.05367
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12591
G1 X77.853 Y28.157 E.67768
G3 X79.22 Y29.564 I-.033 J1.399 E.07211
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.951 Y30.178 I.191 J1.689 E.01758
G1 X82.983 Y30.19 E.00114
G3 X83.22 Y30.569 I-.166 J.367 E.01569
G1 X83.22 Y43.537 E.43019
G3 X82.806 Y43.951 I-.402 J.012 E.02174
G1 X82.424 Y43.951 E.01268
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.11911
G3 X77.81 Y45.951 I-1.401 J.008 E.07356
G1 X57.424 Y45.951 E.67626
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.009 J-1.213 E.05802
G1 X61.032 Y30.547 E.3998
G2 X59.827 Y29.343 I-1.213 J.009 E.05802
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X77.86 Y27.764 E.64001
G3 X79.612 Y29.557 I-.04 J1.791 E.08527
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.904 Y29.767 I.392 J8.325 E.02682
G3 X83.612 Y30.558 I-.096 J.797 E.03562
G1 X83.612 Y43.547 E.39911
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.0985
G3 X77.817 Y46.343 I-1.793 J.001 E.08661
G1 X57.032 Y46.343 E.63869
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46248
G1 X60.073 Y44.737 E-.09404
G1 X60.314 Y44.659 E-.09613
G1 X60.533 Y44.532 E-.09613
G1 X60.555 Y44.512 E-.01121
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z2.8 F30000
G1 Z2.4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.470633
G1 F13764
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432212
G2 X59.853 Y45.553 I.913 J-71.999 E.05828
G1 X60.042 Y45.547 E.00598
; LINE_WIDTH: 0.473561
G2 X60.528 Y45.494 I-.291 J-4.883 E.01717
G1 X61.674 Y44.798 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13764
G1 X61.55 Y44.849 E.0041
G1 X61.388 Y44.762 E.00567
G1 X61.141 Y45.048 E.01163
G1 X60.887 Y45.221 E.00942
G1 X60.932 Y45.559 E.01048
G1 X62.02 Y45.559 E.03342
G1 X61.996 Y45.434 E.00391
G3 X62.089 Y45.319 I.465 J.283 E.00456
G1 X61.778 Y44.983 E.01408
G1 X61.703 Y44.85 E.00468
G1 X61.469 Y44.347 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114528
G1 F13764
G2 X61.559 Y44.17 I-.43 J-.33 E.00116
G1 X61.564 Y44.102 E.0004
G1 X61.627 Y42.635 F30000
; LINE_WIDTH: 0.146535
G1 F13764
G1 X61.758 Y42.443 E.00196
; LINE_WIDTH: 0.112307
G1 X61.828 Y42.348 E.00067
G1 X64.115 Y41.131 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13764
G3 X65.551 Y41.823 I-.288 J2.434 E.05387
G1 X66.573 Y40.801 E.04792
G1 X66.372 Y40.503 E.01193
G1 X66.096 Y40.503 E.00915
G1 X66.871 Y41.278 E.03637
G1 X66.871 Y42.907 E.05401
G1 X67.188 Y40.726 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114186
G1 F13764
G1 X67.016 Y40.612 E.0012
G1 X66.763 Y40.358 F30000
; LINE_WIDTH: 0.114491
G1 F13764
G1 X66.65 Y40.19 E.00118
; WIPE_START
G1 F15000
G1 X66.763 Y40.358 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.198 Y38.802 Z2.8 F30000
G1 Z2.4
G1 E.8 F1800
; LINE_WIDTH: 0.549849
G1 F12427.796
G1 X61.89 Y38.575 E.01581
G1 X61.877 Y38.412 E.00675
; LINE_WIDTH: 0.528875
G1 F12964.164
G1 X61.864 Y38.249 E.00647
; LINE_WIDTH: 0.495081
G1 F13764
G1 X61.843 Y37.907 E.01263
; LINE_WIDTH: 0.446825
G1 X61.822 Y37.219 E.02266
G1 X61.843 Y36.207 E.03331
; LINE_WIDTH: 0.49402
G1 X61.863 Y35.866 E.01257
; LINE_WIDTH: 0.528115
G1 F12984.475
G1 X61.877 Y35.694 E.00683
; LINE_WIDTH: 0.554953
G1 F12303.895
G1 X61.89 Y35.531 E.00681
; LINE_WIDTH: 0.548033
G1 F12472.457
G1 X62.198 Y35.303 E.01576
G1 X61.827 Y31.758 F30000
; LINE_WIDTH: 0.112281
G1 F13764
G1 X61.758 Y31.662 E.00067
; LINE_WIDTH: 0.146538
G1 X61.627 Y31.471 E.00196
G1 X61.564 Y30.003 F30000
; LINE_WIDTH: 0.113289
G1 F13764
G2 X61.491 Y29.804 I-.24 J-.026 E.00126
G1 X61.646 Y29.347 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13764
G1 X61.807 Y29.083 E.00948
G1 X62.093 Y28.783 E.01277
G1 X62.002 Y28.665 E.00458
G1 X62.023 Y28.547 E.00368
G1 X60.932 Y28.547 E.03352
G1 X60.889 Y28.876 E.01018
G1 X61.281 Y29.195 E.01554
G1 X61.431 Y29.388 E.00751
G1 X61.574 Y29.316 E.00493
G1 X61.591 Y29.323 E.00057
G1 X61.514 Y28.868 F30000
; LINE_WIDTH: 0.38058
G1 F13764
G1 X61.451 Y28.905 E.00201
G1 X61.499 Y28.932 E.00152
G1 X60.528 Y28.612 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.473361
G1 F13764
G2 X60.042 Y28.559 I-.779 J4.844 E.01718
; LINE_WIDTH: 0.432033
G1 X59.853 Y28.553 E.00598
G2 X58.016 Y28.553 I-.926 J72.144 E.05825
; LINE_WIDTH: 0.448312
G1 X57.935 Y28.57 E.00272
; LINE_WIDTH: 0.470596
G1 X57.855 Y28.586 E.00287
G1 X57.822 Y28.747 E.00573
; LINE_WIDTH: 0.43172
G1 X57.822 Y31.747 E.09505
; WIPE_START
G1 F15000
G1 X57.822 Y29.747 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.487 Y28.643 Z2.8 F30000
G1 Z2.4
G1 E.8 F1800
; LINE_WIDTH: 0.11226
G1 F13764
G1 X62.578 Y28.568 E.00067
; LINE_WIDTH: 0.138751
G1 X62.669 Y28.493 E.00092
; LINE_WIDTH: 0.170272
G1 X62.847 Y28.359 E.00232
G1 X62.989 Y28.381 F30000
; LINE_WIDTH: 0.128481
G1 F13764
G2 X62.63 Y28.454 I1.549 J8.486 E.00255
G1 X64.758 Y28.359 F30000
; LINE_WIDTH: 0.150436
G1 F13764
G1 X64.976 Y28.515 E.00235
; LINE_WIDTH: 0.112307
G1 X65.07 Y28.586 E.00067
G1 X66.871 Y31.199 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13764
G1 X66.871 Y32.827 E.05401
G1 X66.096 Y33.603 E.03637
G1 X66.372 Y33.603 E.00915
G1 X66.573 Y33.304 E.01193
G1 X65.551 Y32.283 E.04793
G3 X64.116 Y32.985 I-2.103 J-2.479 E.05357
G1 X66.65 Y33.915 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114439
G1 F13764
G1 X66.763 Y33.747 E.00118
G1 X67.016 Y33.494 F30000
; LINE_WIDTH: 0.114254
G1 F13764
G1 X67.188 Y33.379 E.0012
; WIPE_START
G1 F15000
G1 X67.016 Y33.494 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.569 Y28.929 Z2.8 F30000
G1 Z2.4
G1 E.8 F1800
; LINE_WIDTH: 0.554276
G1 F12320.184
G1 X68.796 Y28.622 E.01594
G1 X68.96 Y28.609 E.00688
; LINE_WIDTH: 0.528079
G1 F12985.447
G1 X69.125 Y28.595 E.00653
; LINE_WIDTH: 0.494127
G1 F13764
G1 X69.467 Y28.575 E.0126
; LINE_WIDTH: 0.445783
G1 X70.156 Y28.554 E.0226
G1 X71.167 Y28.574 E.03322
; LINE_WIDTH: 0.492891
G1 X71.508 Y28.595 E.01253
; LINE_WIDTH: 0.527181
G1 F13009.526
G1 X71.683 Y28.609 E.00692
; LINE_WIDTH: 0.554431
G1 F12316.451
G1 X71.849 Y28.622 E.00692
; LINE_WIDTH: 0.556753
G1 F12260.798
G1 X72.076 Y28.93 E.01602
G1 X75.487 Y28.643 F30000
; LINE_WIDTH: 0.112293
G1 F13764
G1 X75.578 Y28.568 E.00067
; LINE_WIDTH: 0.138788
G1 X75.669 Y28.493 E.00092
; LINE_WIDTH: 0.170076
G1 X75.846 Y28.36 E.0023
G1 X75.986 Y28.382 F30000
; LINE_WIDTH: 0.127739
G1 F13764
G2 X75.629 Y28.455 I1.536 J8.409 E.00252
G1 X77.663 Y28.378 F30000
; LINE_WIDTH: 0.181858
G1 F13764
G1 X78.568 Y28.621 E.01061
G1 X78.277 Y28.595 F30000
; LINE_WIDTH: 0.335806
G1 F13764
G3 X78.734 Y29.027 I-.791 J1.295 E.0151
; LINE_WIDTH: 0.302504
G3 X78.849 Y29.228 I-1.436 J.958 E.00491
; LINE_WIDTH: 0.256123
G1 X78.897 Y29.344 E.00217
; LINE_WIDTH: 0.201219
G1 X79.009 Y29.717 E.00503
G1 X78.994 Y29.719 F30000
; LINE_WIDTH: 0.112351
G1 F13764
G2 X78.825 Y28.907 I-18.05 J3.335 E.0047
G1 X78.277 Y28.595 F30000
; LINE_WIDTH: 0.293131
G1 F13764
G2 X78.139 Y28.523 I-1.029 J1.786 E.00317
; LINE_WIDTH: 0.260949
G1 X78.064 Y28.49 E.00146
; LINE_WIDTH: 0.235827
G1 X77.707 Y28.36 E.00597
G1 X78.994 Y31.386 F30000
; LINE_WIDTH: 0.112268
G1 F13764
G3 X78.93 Y31.714 I-8.07 J-1.406 E.00189
G1 X78.907 Y31.66 F30000
; LINE_WIDTH: 0.165167
G1 F13764
G1 X79.016 Y31.507 E.00187
G1 X78.907 Y31.66 F30000
; LINE_WIDTH: 0.138882
G1 F13764
G1 X78.834 Y31.753 E.00093
; LINE_WIDTH: 0.112314
G1 X78.76 Y31.845 E.00067
G1 X76.176 Y33.603 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13764
G1 X74.547 Y33.603 E.05401
G1 X73.772 Y32.827 E.03637
G1 X73.772 Y33.104 E.00918
G1 X74.071 Y33.304 E.01192
G1 X75.089 Y32.285 E.04777
G3 X74.395 Y30.847 I1.809 J-1.759 E.0539
G1 X73.456 Y33.381 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114255
G1 F13764
G1 X73.627 Y33.495 E.0012
G1 X73.81 Y33.747 F30000
; LINE_WIDTH: 0.120416
G1 F13764
G1 X73.91 Y33.791 E.00069
G1 X73.995 Y33.921 E.00098
; WIPE_START
G1 F15000
G1 X73.91 Y33.791 E-.44516
G1 X73.81 Y33.747 E-.31484
; WIPE_END
G1 E-.04 F1800
G1 X73.995 Y40.185 Z2.8 F30000
G1 Z2.4
G1 E.8 F1800
; LINE_WIDTH: 0.12037
G1 F13764
G1 X73.91 Y40.315 E.00098
G1 X73.809 Y40.357 E.00069
M73 P62 R5
G1 X73.627 Y40.611 F30000
; LINE_WIDTH: 0.114339
G1 F13764
G1 X73.455 Y40.726 E.0012
G1 X74.395 Y43.259 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13764
G3 X75.089 Y41.82 I2.501 J.32 E.0539
G1 X74.071 Y40.802 E.04777
G1 X73.772 Y41.002 E.01193
G1 X73.772 Y41.279 E.00918
G1 X74.547 Y40.503 E.03637
G1 X76.176 Y40.503 E.05401
G1 X78.76 Y42.261 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112319
G1 F13764
G1 X78.834 Y42.353 E.00067
; LINE_WIDTH: 0.13881
G1 X78.907 Y42.446 E.00092
; LINE_WIDTH: 0.165103
G1 X79.016 Y42.599 E.00187
G1 X78.994 Y42.719 F30000
; LINE_WIDTH: 0.11226
G1 F13764
G2 X78.93 Y42.392 I-8.068 J1.406 E.00189
G1 X78.994 Y44.386 F30000
; LINE_WIDTH: 0.11235
G1 F13764
G3 X78.825 Y45.199 I-18.05 J-3.335 E.0047
G1 X78.744 Y45.064 F30000
; LINE_WIDTH: 0.335443
G1 F13764
G1 X78.733 Y45.079 E.00044
G3 X78.277 Y45.511 I-1.248 J-.864 E.01508
; LINE_WIDTH: 0.293181
G3 X78.14 Y45.583 I-1.036 J-1.8 E.00317
; LINE_WIDTH: 0.261
G1 X78.064 Y45.616 E.00146
; LINE_WIDTH: 0.235848
G1 X77.705 Y45.747 E.00602
G1 X77.66 Y45.731 F30000
; LINE_WIDTH: 0.183558
G1 F13764
G2 X78.551 Y45.497 I-4.87 J-20.372 E.01057
G1 X78.744 Y45.064 F30000
; LINE_WIDTH: 0.29904
G1 F13764
G2 X78.851 Y44.875 I-2.618 J-1.602 E.00454
G1 X78.855 Y44.865 E.00021
; LINE_WIDTH: 0.247728
G2 X78.914 Y44.717 I-1.944 J-.855 E.00266
; LINE_WIDTH: 0.19716
G1 X79.009 Y44.389 E.0043
G1 X75.99 Y45.725 F30000
; LINE_WIDTH: 0.128819
G1 F13764
G3 X75.63 Y45.651 I1.466 J-8.049 E.00257
G1 X75.669 Y45.613 F30000
; LINE_WIDTH: 0.170405
G1 F13764
G1 X75.848 Y45.747 E.00232
G1 X75.669 Y45.613 F30000
; LINE_WIDTH: 0.138529
G1 F13764
G1 X75.59 Y45.548 E.0008
; LINE_WIDTH: 0.108024
G1 X75.487 Y45.463 E.00071
G1 X72.071 Y45.177 F30000
; LINE_WIDTH: 0.547637
G1 F12482.244
G1 X71.844 Y45.485 E.01574
; LINE_WIDTH: 0.554959
G1 F12303.768
G1 X71.681 Y45.498 E.00681
; LINE_WIDTH: 0.528126
G1 F12984.174
G1 X71.509 Y45.511 E.00683
; LINE_WIDTH: 0.494006
G1 F13764
G1 X71.167 Y45.532 E.01257
; LINE_WIDTH: 0.446824
G1 X70.156 Y45.552 E.03331
G1 X69.467 Y45.531 E.02266
; LINE_WIDTH: 0.495104
G1 X69.125 Y45.511 E.01263
; LINE_WIDTH: 0.528868
G1 F12964.364
G1 X68.962 Y45.498 E.00647
; LINE_WIDTH: 0.550164
G1 F12420.07
G1 X68.799 Y45.485 E.00675
G1 X68.572 Y45.177 E.01582
G1 X65.071 Y45.52 F30000
; LINE_WIDTH: 0.112343
G1 F13764
G1 X64.976 Y45.591 E.00067
; LINE_WIDTH: 0.150586
G1 X64.757 Y45.747 E.00236
G1 X62.99 Y45.725 F30000
; LINE_WIDTH: 0.128819
G1 F13764
G3 X62.63 Y45.651 I1.465 J-8.048 E.00257
G1 X62.669 Y45.613 F30000
; LINE_WIDTH: 0.138554
G1 F13764
G1 X62.59 Y45.548 E.0008
; LINE_WIDTH: 0.10804
G1 X62.487 Y45.463 E.00071
G1 X62.669 Y45.613 F30000
; LINE_WIDTH: 0.170422
G1 F13764
G1 X62.848 Y45.747 E.00232
G1 X57.822 Y45.358 F30000
; LINE_WIDTH: 0.43172
G1 F13764
G1 X57.822 Y42.358 E.09505
; WIPE_START
G1 F15000
G1 X57.822 Y44.358 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X65.376 Y43.267 Z2.8 F30000
G1 X82.822 Y40.747 Z2.8
G1 Z2.4
G1 E.8 F1800
; LINE_WIDTH: 0.429296
G1 F13764
G1 X82.82 Y43.551 E.08827
G3 X82.987 Y43.651 I-.357 J.783 E.00613
G1 X82.871 Y35.879 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13764
G1 X82.871 Y34.251 E.05401
G1 X82.327 Y33.707 E.02551
G1 X82.26 Y33.707 E.00223
G2 X82.124 Y33.503 I-.17 J-.033 E.00902
G1 X81.547 Y33.503 E.01913
G1 X78.738 Y36.312 E.13178
G3 X78.736 Y37.792 I-9.818 J.728 E.04912
G1 X81.547 Y40.603 E.13186
G1 X82.124 Y40.603 E.01913
G2 X82.259 Y40.399 I-.034 J-.17 E.009
G1 X82.327 Y40.399 E.00226
G1 X82.871 Y39.855 E.02552
G1 X82.871 Y38.227 E.05401
G1 X82.822 Y33.358 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.427696
G1 F13764
G1 X82.821 Y30.553 E.08796
G2 X82.965 Y30.425 I-.484 J-.684 E.00604
; CHANGE_LAYER
; Z_HEIGHT: 2.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X82.821 Y30.553 E-.0731
G1 X82.822 Y32.361 E-.6869
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 13/40
; update layer progress
M73 L13
M991 S0 P12 ;notify layer change
G17
G3 Z2.8 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X70.615 Y41.645
G1 Z2.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13665
G1 X70.133 Y41.65 E.01599
G3 X70.218 Y32.453 I.199 J-4.597 E.46909
G3 X70.886 Y32.485 I.097 J4.961 E.02221
G3 X70.675 Y41.641 I-.554 J4.568 E.4497
G1 X70.571 Y41.254 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.149 Y41.258 E.01296
G3 X70.223 Y32.845 I.182 J-4.205 E.39741
G3 X70.838 Y32.875 I.092 J4.54 E.01892
G3 X70.631 Y41.251 I-.507 J4.178 E.38147
; WIPE_START
M204 S10000
G1 X70.149 Y41.258 E-.18309
G1 X69.691 Y41.216 E-.1747
G1 X69.241 Y41.122 E-.17471
G1 X69.021 Y41.057 E-.08744
G1 X68.677 Y40.924 E-.14006
; WIPE_END
G1 E-.04 F1800
G1 X67.74 Y33.349 Z3 F30000
G1 X67.267 Y29.532 Z3
G1 Z2.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13665
G1 X68.24 Y29.224 E.03383
G3 X70.16 Y28.952 I2.225 J8.802 E.06444
G3 X73.424 Y29.547 I.06 J8.926 E.1107
G1 X73.424 Y33.113 E.11828
G1 X72.35 Y32.595 E.03955
G2 X68.642 Y32.453 I-2.029 J4.519 E.12615
G1 X68.496 Y32.508 E.00519
G2 X67.22 Y33.113 I6.105 J14.54 E.04686
G1 X67.22 Y29.557 E.11795
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.813 J7.835 E.08027
G3 X73.032 Y29.83 I.081 J8.208 E.08974
G1 X73.032 Y32.488 E.08168
G2 X71.455 Y31.887 I-2.946 J5.357 E.05202
G2 X67.612 Y32.488 I-1.12 J5.426 E.12213
G1 X67.612 Y29.89 E.07983
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.29776
G1 X68.942 Y29.467 E-.23431
G1 X69.536 Y29.384 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X65.579 Y31.692 Z3 F30000
G1 Z2.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13665
G1 X65.483 Y31.852 E.00619
G3 X63.8 Y28.452 I-1.652 J-1.299 E.28101
G3 X64.237 Y28.492 I.014 J2.28 E.01459
G3 X65.686 Y31.54 I-.407 J2.062 E.12997
G1 X65.613 Y31.643 E.0042
G1 X65.235 Y31.511 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.073 Y31.724 E.00821
G3 X63.809 Y28.844 I-1.245 J-1.171 E.2072
G3 X64.16 Y28.876 I.005 J1.868 E.01085
G3 X65.274 Y31.466 I-.331 J1.677 E.10185
; WIPE_START
M204 S10000
G1 X65.073 Y31.724 E-.12414
G1 X64.845 Y31.923 E-.11501
G1 X64.588 Y32.082 E-.11486
G1 X64.307 Y32.193 E-.11489
G1 X64.01 Y32.253 E-.11487
G1 X63.708 Y32.259 E-.11489
G1 X63.549 Y32.234 E-.06134
; WIPE_END
G1 E-.04 F1800
G1 X62.827 Y39.833 Z3 F30000
G1 X62.801 Y40.107 Z3
G1 Z2.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13665
G1 X62.498 Y39.133 E.03382
G3 X62.35 Y38.503 I11.565 J-3.039 E.02149
G3 X62.816 Y33.951 I8.478 J-1.433 E.15363
G1 X66.381 Y33.951 E.11828
G1 X65.863 Y35.025 E.03956
G2 X65.777 Y38.879 I4.474 J2.028 E.1314
G2 X66.381 Y40.155 I15.486 J-6.553 E.04686
G1 X62.826 Y40.155 E.11795
G1 X63.099 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.392 J-2.71 E.17002
G1 X65.757 Y34.343 E.08168
G2 X65.156 Y38.186 I4.824 J2.724 E.12213
G2 X65.757 Y39.763 I5.96 J-1.37 E.05202
G1 X63.159 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X62.871 Y39.034 E-.29776
G1 X62.736 Y38.433 E-.23431
G1 X62.652 Y37.839 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X65.921 Y43.49 Z3 F30000
G1 Z2.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13665
G1 X65.913 Y43.832 E.01135
G3 X63.8 Y41.452 I-2.083 J-.279 E.31816
G3 X64.237 Y41.492 I.015 J2.278 E.01459
G3 X65.928 Y43.432 I-.407 J2.062 E.09187
G1 X65.526 Y43.572 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.523 Y43.78 E.00638
G3 X63.809 Y41.844 I-1.694 J-.227 E.23986
G3 X64.16 Y41.876 I.006 J1.866 E.01085
G3 X65.536 Y43.477 I-.331 J1.677 E.06991
G1 X65.532 Y43.513 E.0011
; WIPE_START
M204 S10000
G1 X65.523 Y43.78 E-.10166
G1 X65.45 Y44.074 E-.11508
G1 X65.398 Y44.216 E-.0575
G1 X65.257 Y44.483 E-.11486
G1 X65.07 Y44.721 E-.11489
G1 X64.845 Y44.923 E-.11486
G1 X64.588 Y45.082 E-.11486
G1 X64.524 Y45.107 E-.0263
; WIPE_END
G1 E-.04 F1800
G1 X67.22 Y40.993 Z3 F30000
G1 Z2.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13665
G1 X68.293 Y41.511 E.03955
G2 X72.088 Y41.62 I2.027 J-4.468 E.12929
G1 X72.147 Y41.598 E.00212
G2 X73.424 Y40.993 I-6.101 J-14.531 E.04686
G1 X73.424 Y44.559 E.11828
G3 X71.452 Y45.076 I-3.395 J-8.929 E.06775
G3 X67.22 Y44.559 I-1.094 J-8.624 E.14289
G1 X67.22 Y41.053 E.11629
G1 X67.612 Y41.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X68.798 Y42.119 I3.149 J-5.799 E.03965
G2 X73.032 Y41.617 I1.518 J-5.308 E.13447
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.316 E.17009
G1 X67.612 Y41.677 E.07983
; WIPE_START
M204 S10000
G1 X68.35 Y41.962 E-.30053
G1 X68.798 Y42.119 E-.18072
G1 X69.493 Y42.278 E-.27068
G1 X69.514 Y42.28 E-.00807
; WIPE_END
G1 E-.04 F1800
G1 X74.722 Y43.583 Z3 F30000
G1 Z2.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13665
G1 X74.73 Y43.553 E.00104
G3 X76.8 Y41.452 I2.101 J0 E.10846
G3 X77.237 Y41.492 I.015 J2.278 E.01459
G3 X74.762 Y43.921 I-.407 J2.062 E.30262
G1 X74.729 Y43.643 E.0093
G1 X75.118 Y43.625 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.12 Y43.553 E.00221
G3 X76.809 Y41.844 I1.709 J0 E.08186
G3 X77.16 Y41.876 I.006 J1.866 E.01085
G3 X75.146 Y43.853 I-.331 J1.677 E.22799
G1 X75.125 Y43.684 E.00521
; WIPE_START
M204 S10000
G1 X75.12 Y43.553 E-.04992
G1 X75.138 Y43.252 E-.11463
G1 X75.237 Y42.913 E-.13403
G1 X75.429 Y42.56 E-.15282
G1 X75.626 Y42.33 E-.11487
G1 X75.86 Y42.139 E-.11489
G1 X76.041 Y42.038 E-.07884
; WIPE_END
G1 E-.04 F1800
G1 X74.262 Y40.155 Z3 F30000
G1 Z2.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13665
G1 X74.78 Y39.081 E.03955
G2 X74.889 Y35.287 I-4.468 J-2.027 E.12929
G1 X74.866 Y35.227 E.00211
G2 X74.262 Y33.951 I-14.518 J6.094 E.04686
G1 X77.827 Y33.951 E.11828
G3 X78.345 Y35.923 I-8.929 J3.395 E.06775
G3 X77.828 Y40.155 I-8.624 J1.094 E.14289
G1 X74.322 Y40.155 E.11629
G1 X74.886 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X75.488 Y38.186 I-5.694 J-3.075 E.052
G2 X74.886 Y34.343 I-5.426 J-1.12 E.12213
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.316 J2.71 E.17009
G1 X74.946 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X75.23 Y39.025 E-.30056
G1 X75.387 Y38.576 E-.18056
G1 X75.488 Y38.186 E-.1531
G1 X75.488 Y38.186 E0
G1 X75.542 Y37.86 E-.12578
; WIPE_END
G1 E-.04 F1800
G1 X78.723 Y30.922 Z3 F30000
G1 X78.921 Y30.49 Z3
G1 Z2.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13665
G1 X78.913 Y30.832 E.01134
G3 X76.8 Y28.452 I-2.083 J-.279 E.31817
G3 X77.237 Y28.492 I.014 J2.28 E.01459
G3 X78.928 Y30.432 I-.407 J2.062 E.09188
G1 X78.528 Y30.515 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.523 Y30.78 E.00814
G3 X76.809 Y28.844 I-1.694 J-.227 E.23986
G3 X77.16 Y28.876 I.005 J1.868 E.01085
G3 X78.535 Y30.456 I-.331 J1.677 E.06927
; WIPE_START
M204 S10000
G1 X78.523 Y30.78 E-.12321
G1 X78.45 Y31.074 E-.11509
G1 X78.398 Y31.216 E-.0575
G1 X78.257 Y31.483 E-.11486
G1 X78.07 Y31.721 E-.11489
G1 X77.845 Y31.923 E-.11486
G1 X77.588 Y32.082 E-.11486
G1 X77.576 Y32.086 E-.00474
; WIPE_END
G1 E-.04 F1800
G1 X71.251 Y36.357 Z3 F30000
G1 X58.22 Y45.155 Z3
G1 Z2.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13665
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.019 J-1.606 E.08238
G1 X61.424 Y30.537 E.43229
G2 X59.837 Y28.951 I-1.617 J.031 E.08223
G1 X58.22 Y28.951 E.05367
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12591
G1 X77.857 Y28.157 E.67781
G3 X79.22 Y29.564 I-.037 J1.399 E.07199
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.944 Y30.175 I.191 J1.791 E.01735
G3 X83.22 Y30.569 I-.134 J.386 E.01703
G1 X83.22 Y43.537 E.43018
G3 X82.806 Y43.951 I-.402 J.012 E.02174
G1 X82.424 Y43.951 E.01268
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.11911
G3 X77.81 Y45.951 I-1.408 J.001 E.07345
G1 X57.424 Y45.951 E.67626
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.009 J-1.213 E.05802
G1 X61.032 Y30.547 E.39979
G2 X59.827 Y29.343 I-1.222 J.018 E.0579
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X77.864 Y27.765 E.64013
G3 X79.612 Y29.557 I-.044 J1.791 E.08516
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.904 Y29.767 I.392 J8.335 E.02682
G3 X83.612 Y30.558 I-.086 J.789 E.03572
G1 X83.612 Y43.547 E.39911
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.0985
G3 X77.817 Y46.343 I-1.803 J-.008 E.08649
G1 X57.032 Y46.343 E.63869
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46247
G1 X60.073 Y44.737 E-.09404
G1 X60.314 Y44.659 E-.09613
G1 X60.427 Y44.601 E-.04818
G1 X60.553 Y44.509 E-.05918
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z3 F30000
G1 Z2.6
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.43172
G1 F13665
G1 X57.822 Y42.358 E.09505
G1 X57.822 Y45.358 F30000
; LINE_WIDTH: 0.470633
G1 F13665
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432212
G2 X59.853 Y45.553 I.913 J-71.927 E.05828
G1 X60.042 Y45.547 E.00598
; LINE_WIDTH: 0.473562
G2 X60.528 Y45.494 I-.291 J-4.893 E.01717
G1 X61.677 Y44.796 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13665
G1 X61.55 Y44.849 E.00421
G1 X61.385 Y44.759 E.00578
G1 X61.141 Y45.048 E.01161
G1 X60.887 Y45.221 E.00942
G1 X60.932 Y45.559 E.01048
G1 X62.019 Y45.559 E.0334
G1 X61.995 Y45.434 E.00389
G3 X62.086 Y45.322 I.448 J.271 E.00444
G1 X61.779 Y44.984 E.01402
G1 X61.705 Y44.849 E.00474
G1 X61.469 Y44.347 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114518
G1 F13665
G2 X61.559 Y44.17 I-.43 J-.329 E.00116
G1 X61.564 Y44.102 E.0004
G1 X61.627 Y42.635 F30000
; LINE_WIDTH: 0.146465
G1 F13665
G1 X61.758 Y42.444 E.00196
; LINE_WIDTH: 0.112272
G1 X61.827 Y42.348 E.00067
G1 X62.487 Y45.463 F30000
; LINE_WIDTH: 0.108019
G1 F13665
G1 X62.59 Y45.548 E.00071
; LINE_WIDTH: 0.138509
G1 X62.669 Y45.613 E.0008
; LINE_WIDTH: 0.170412
G1 X62.848 Y45.747 E.00232
G1 X62.99 Y45.725 F30000
; LINE_WIDTH: 0.128803
G1 F13665
G3 X62.63 Y45.652 I1.559 J-8.537 E.00257
G1 X64.757 Y45.747 F30000
; LINE_WIDTH: 0.150597
G1 F13665
G1 X64.976 Y45.591 E.00236
; LINE_WIDTH: 0.112318
G1 X65.071 Y45.52 E.00067
G1 X66.871 Y42.907 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13665
G1 X66.871 Y41.279 E.05401
G1 X66.096 Y40.503 E.03637
G1 X66.372 Y40.503 E.00915
G1 X66.573 Y40.801 E.01193
G1 X65.55 Y41.825 E.048
G2 X64.116 Y41.12 I-1.773 J1.798 E.0539
G1 X66.65 Y40.19 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.11449
G1 F13665
G1 X66.763 Y40.358 E.00118
G1 X67.016 Y40.612 F30000
; LINE_WIDTH: 0.114244
G1 F13665
G1 X67.188 Y40.726 E.0012
; WIPE_START
G1 F15000
G1 X67.016 Y40.612 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.572 Y45.177 Z3 F30000
G1 Z2.6
G1 E.8 F1800
; LINE_WIDTH: 0.549782
G1 F12429.426
G1 X68.799 Y45.485 E.01581
G1 X68.962 Y45.498 E.00675
; LINE_WIDTH: 0.528854
G1 F12964.725
G1 X69.125 Y45.511 E.00647
; LINE_WIDTH: 0.495084
G1 F13665
G1 X69.467 Y45.531 E.01263
; LINE_WIDTH: 0.446822
G1 X70.156 Y45.552 E.02266
G1 X71.167 Y45.532 E.03331
; LINE_WIDTH: 0.494007
G1 X71.509 Y45.511 E.01257
; LINE_WIDTH: 0.528132
G1 F12984.023
G1 X71.681 Y45.498 E.00683
; LINE_WIDTH: 0.554974
G1 F12303.407
G1 X71.844 Y45.485 E.00681
; LINE_WIDTH: 0.547496
G1 F12485.743
G1 X72.071 Y45.177 E.01574
G1 X75.487 Y45.463 F30000
; LINE_WIDTH: 0.108018
G1 F13665
G1 X75.59 Y45.548 E.00071
; LINE_WIDTH: 0.138509
G1 X75.669 Y45.613 E.0008
; LINE_WIDTH: 0.170412
G1 X75.848 Y45.747 E.00232
G1 X75.99 Y45.725 F30000
; LINE_WIDTH: 0.128804
G1 F13665
G3 X75.63 Y45.652 I1.56 J-8.546 E.00257
G1 X77.66 Y45.731 F30000
; LINE_WIDTH: 0.183542
G1 F13665
G2 X78.551 Y45.497 I-4.894 J-20.475 E.01056
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.335439
G1 F13665
G2 X78.733 Y45.079 I-.791 J-1.295 E.01508
G1 X78.744 Y45.064 E.00044
; LINE_WIDTH: 0.299044
M73 P63 R5
G2 X78.851 Y44.875 I-2.626 J-1.607 E.00454
G1 X78.855 Y44.865 E.00021
; LINE_WIDTH: 0.247736
G2 X78.914 Y44.717 I-1.952 J-.858 E.00266
; LINE_WIDTH: 0.19717
G1 X79.009 Y44.389 E.0043
G1 X78.994 Y44.386 F30000
; LINE_WIDTH: 0.112321
G1 F13665
G3 X78.825 Y45.199 I-17.894 J-3.302 E.0047
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.293156
G1 F13665
G3 X78.139 Y45.583 I-1.034 J-1.796 E.00317
; LINE_WIDTH: 0.260995
G1 X78.064 Y45.616 E.00146
; LINE_WIDTH: 0.235881
G1 X77.705 Y45.747 E.00602
G1 X78.994 Y42.719 F30000
; LINE_WIDTH: 0.11221
G1 F13665
G2 X78.93 Y42.392 I-8.059 J1.404 E.00188
G1 X78.907 Y42.446 F30000
; LINE_WIDTH: 0.138825
G1 F13665
G1 X78.834 Y42.353 E.00092
; LINE_WIDTH: 0.112296
G1 X78.76 Y42.26 E.00067
G1 X78.907 Y42.446 F30000
; LINE_WIDTH: 0.165128
G1 F13665
G1 X79.016 Y42.599 E.00187
G1 X76.176 Y40.503 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13665
G1 X74.547 Y40.503 E.05401
G1 X73.772 Y41.278 E.03637
G1 X73.772 Y41.002 E.00918
G1 X74.071 Y40.802 E.01193
G1 X75.089 Y41.82 E.04777
G2 X74.395 Y43.259 I2.041 J1.871 E.05374
G1 X73.455 Y40.726 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114345
G1 F13665
G1 X73.627 Y40.611 E.0012
G1 X73.81 Y40.356 F30000
; LINE_WIDTH: 0.120382
G1 F13665
G1 X73.91 Y40.315 E.00069
G1 X73.995 Y40.185 E.00098
; WIPE_START
G1 F15000
G1 X73.91 Y40.315 E-.44653
G1 X73.81 Y40.356 E-.31347
; WIPE_END
G1 E-.04 F1800
G1 X73.995 Y33.921 Z3 F30000
G1 Z2.6
G1 E.8 F1800
; LINE_WIDTH: 0.120419
G1 F13665
G1 X73.91 Y33.791 E.00098
G1 X73.81 Y33.747 E.00069
G1 X73.627 Y33.495 F30000
; LINE_WIDTH: 0.114303
G1 F13665
G1 X73.455 Y33.38 E.0012
G1 X74.395 Y30.847 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13665
G2 X75.089 Y32.285 I2.503 J-.321 E.0539
G1 X74.071 Y33.304 E.04776
G1 X73.772 Y33.104 E.01193
G1 X73.772 Y32.827 E.00918
G1 X74.547 Y33.603 E.03637
G1 X76.176 Y33.603 E.05401
G1 X78.76 Y31.845 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112291
G1 F13665
G1 X78.834 Y31.752 E.00067
; LINE_WIDTH: 0.138806
G1 X78.907 Y31.66 E.00092
; LINE_WIDTH: 0.165078
G1 X79.016 Y31.507 E.00187
G1 X78.994 Y31.386 F30000
; LINE_WIDTH: 0.11224
G1 F13665
G3 X78.929 Y31.715 I-7.001 J-1.214 E.00189
G1 X78.994 Y29.719 F30000
; LINE_WIDTH: 0.112279
G1 F13665
G2 X78.829 Y28.914 I-21.469 J3.975 E.00465
G1 X78.744 Y29.042 F30000
; LINE_WIDTH: 0.335439
G1 F13665
G1 X78.733 Y29.027 E.00044
G2 X78.277 Y28.595 I-1.248 J.864 E.01508
; LINE_WIDTH: 0.293178
G2 X78.14 Y28.523 I-1.04 J1.808 E.00317
; LINE_WIDTH: 0.260994
G1 X78.064 Y28.49 E.00146
; LINE_WIDTH: 0.235834
G1 X77.708 Y28.36 E.00597
G1 X77.663 Y28.378 F30000
; LINE_WIDTH: 0.182016
G1 F13665
G1 X78.567 Y28.621 E.01061
G1 X78.744 Y29.042 F30000
; LINE_WIDTH: 0.299034
G1 F13665
G3 X78.851 Y29.231 I-2.627 J1.608 E.00454
G1 X78.855 Y29.24 E.00021
; LINE_WIDTH: 0.247765
G3 X78.914 Y29.388 I-1.949 J.857 E.00266
; LINE_WIDTH: 0.197164
G1 X79.009 Y29.717 E.0043
G1 X75.986 Y28.382 F30000
; LINE_WIDTH: 0.12766
G1 F13665
G2 X75.629 Y28.455 I1.5 J8.219 E.00252
G1 X75.669 Y28.493 F30000
; LINE_WIDTH: 0.170046
G1 F13665
G1 X75.846 Y28.36 E.00229
G1 X75.669 Y28.493 F30000
; LINE_WIDTH: 0.138792
G1 F13665
G1 X75.578 Y28.568 E.00092
; LINE_WIDTH: 0.112303
G1 X75.487 Y28.643 E.00067
G1 X72.076 Y28.93 F30000
; LINE_WIDTH: 0.557419
G1 F12244.929
G1 X71.849 Y28.622 E.01604
; LINE_WIDTH: 0.554379
G1 F12317.721
G1 X71.684 Y28.609 E.00692
; LINE_WIDTH: 0.527089
G1 F13012
G1 X71.509 Y28.595 E.00693
; LINE_WIDTH: 0.492789
G1 F13665
G1 X71.167 Y28.574 E.01253
; LINE_WIDTH: 0.445699
G1 X70.156 Y28.554 E.03321
G1 X69.467 Y28.575 E.0226
; LINE_WIDTH: 0.494043
G1 X69.125 Y28.595 E.0126
; LINE_WIDTH: 0.528013
G1 F12987.197
G1 X68.96 Y28.609 E.00654
; LINE_WIDTH: 0.554658
G1 F12310.986
G1 X68.795 Y28.622 E.0069
G1 X68.568 Y28.93 E.01596
G1 X65.071 Y28.586 F30000
; LINE_WIDTH: 0.112266
G1 F13665
G1 X64.976 Y28.515 E.00067
; LINE_WIDTH: 0.150424
G1 X64.758 Y28.359 E.00235
G1 X62.989 Y28.381 F30000
; LINE_WIDTH: 0.128474
G1 F13665
G2 X62.63 Y28.454 I1.519 J8.326 E.00255
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.138809
G1 F13665
G1 X62.578 Y28.568 E.00092
; LINE_WIDTH: 0.1123
G1 X62.487 Y28.643 E.00067
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.17031
G1 F13665
G1 X62.847 Y28.359 E.00232
G1 X61.676 Y29.309 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13665
G1 X61.81 Y29.08 E.00817
G1 X62.093 Y28.783 E.01262
G1 X62.002 Y28.665 E.00457
G1 X62.023 Y28.547 E.00368
G1 X60.932 Y28.547 E.03352
G1 X60.888 Y28.886 E.01048
G1 X61.21 Y29.13 E.01242
G1 X61.385 Y29.346 E.00856
G1 X61.57 Y29.254 E.00634
G1 X61.623 Y29.282 E.00183
G1 X61.469 Y29.759 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114505
G1 F13665
G3 X61.559 Y29.936 I-.432 J.33 E.00116
G1 X61.564 Y30.003 E.0004
G1 X61.627 Y31.47 F30000
; LINE_WIDTH: 0.146559
G1 F13665
G1 X61.758 Y31.662 E.00196
; LINE_WIDTH: 0.112332
G1 X61.827 Y31.758 E.00067
G1 X64.116 Y32.985 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13665
G2 X65.551 Y32.283 I-.297 J-2.424 E.05401
G1 X66.573 Y33.304 E.04793
G1 X66.372 Y33.603 E.01193
G1 X66.096 Y33.603 E.00915
G1 X66.871 Y32.827 E.03637
G1 X66.871 Y31.199 E.05401
G1 X67.188 Y33.379 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114255
G1 F13665
G1 X67.016 Y33.494 E.0012
G1 X66.763 Y33.747 F30000
; LINE_WIDTH: 0.114444
G1 F13665
G1 X66.65 Y33.915 E.00118
; WIPE_START
G1 F15000
G1 X66.763 Y33.747 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.197 Y35.303 Z3 F30000
G1 Z2.6
G1 E.8 F1800
; LINE_WIDTH: 0.547519
G1 F12485.165
G1 X61.89 Y35.531 E.01573
; LINE_WIDTH: 0.554955
G1 F12303.852
G1 X61.877 Y35.694 E.00682
; LINE_WIDTH: 0.528101
G1 F12984.862
G1 X61.863 Y35.866 E.00683
; LINE_WIDTH: 0.493999
G1 F13665
G1 X61.843 Y36.207 E.01257
; LINE_WIDTH: 0.446823
G1 X61.822 Y37.219 E.03331
G1 X61.843 Y37.907 E.02266
; LINE_WIDTH: 0.495081
G1 X61.864 Y38.249 E.01263
; LINE_WIDTH: 0.528875
G1 F12964.164
G1 X61.877 Y38.412 E.00647
; LINE_WIDTH: 0.549766
G1 F12429.83
G1 X61.89 Y38.575 E.00674
G1 X62.198 Y38.802 E.01581
; WIPE_START
G1 X61.89 Y38.575 E-.53269
G1 X61.877 Y38.412 E-.22731
; WIPE_END
G1 E-.04 F1800
G1 X57.909 Y31.892 Z3 F30000
G1 X57.822 Y31.747 Z3
G1 Z2.6
G1 E.8 F1800
; LINE_WIDTH: 0.43172
G1 F13665
G1 X57.822 Y28.747 E.09505
; LINE_WIDTH: 0.470596
G1 X57.855 Y28.586 E.00573
G1 X57.935 Y28.57 E.00287
; LINE_WIDTH: 0.448311
G1 X58.016 Y28.553 E.00272
; LINE_WIDTH: 0.43202
G3 X59.853 Y28.553 I.91 J72.175 E.05825
G1 X60.042 Y28.559 E.00598
; LINE_WIDTH: 0.473333
G3 X60.528 Y28.612 I-.29 J4.875 E.01719
; WIPE_START
G1 F14637.107
G1 X60.042 Y28.559 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X67.649 Y29.177 Z3 F30000
G1 X82.962 Y30.421 Z3
G1 Z2.6
G1 E.8 F1800
; LINE_WIDTH: 0.427736
G1 F13665
G3 X82.821 Y30.553 I-.534 J-.428 E.00606
G1 X82.822 Y33.358 E.08797
G1 X82.871 Y38.227 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13665
G1 X82.871 Y39.855 E.05401
G1 X82.327 Y40.399 E.02552
G1 X82.259 Y40.399 E.00228
G3 X82.124 Y40.603 I-.169 J.034 E.00899
G1 X81.547 Y40.603 E.01913
G1 X78.738 Y37.793 E.13178
G2 X78.736 Y36.314 I-9.817 J-.728 E.04912
G1 X81.547 Y33.503 E.13186
G1 X82.124 Y33.503 E.01913
G3 X82.26 Y33.707 I-.034 J.17 E.00902
G1 X82.327 Y33.707 E.00223
G1 X82.871 Y34.251 E.02551
G1 X82.871 Y35.879 E.05401
G1 X82.822 Y40.747 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.429552
G1 F13665
G1 X82.821 Y43.556 E.08847
G2 X82.936 Y43.707 I.777 J-.472 E.00601
; CHANGE_LAYER
; Z_HEIGHT: 2.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X82.821 Y43.556 E-.07239
G1 X82.821 Y41.746 E-.68761
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 14/40
; update layer progress
M73 L14
M991 S0 P13 ;notify layer change
G17
G3 Z3 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X70.616 Y41.645
G1 Z2.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13595
G1 X70.133 Y41.65 E.01602
G3 X70.223 Y32.453 I.2 J-4.597 E.46926
G3 X70.886 Y32.485 I.092 J4.953 E.02203
G3 X70.676 Y41.642 I-.553 J4.568 E.44971
G1 X70.587 Y41.253 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.149 Y41.258 E.01346
G3 X70.229 Y32.845 I.182 J-4.205 E.39753
G3 X70.838 Y32.875 I.087 J4.532 E.01876
G3 X70.647 Y41.25 I-.507 J4.178 E.38096
; WIPE_START
M204 S10000
G1 X70.149 Y41.258 E-.18926
G1 X69.691 Y41.216 E-.17468
G1 X69.241 Y41.122 E-.17471
G1 X69.021 Y41.057 E-.08745
G1 X68.692 Y40.93 E-.1339
; WIPE_END
G1 E-.04 F1800
G1 X67.745 Y33.356 Z3.2 F30000
G1 X67.267 Y29.532 Z3.2
G1 Z2.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13595
G1 X68.24 Y29.224 E.03384
G3 X70.16 Y28.952 I2.225 J8.805 E.06444
G3 X73.424 Y29.547 I.06 J8.926 E.1107
G1 X73.424 Y33.113 E.11828
G1 X72.35 Y32.595 E.03954
G2 X68.496 Y32.508 I-2.029 J4.473 E.13141
G2 X67.22 Y33.113 I6.097 J14.522 E.04687
G1 X67.22 Y29.557 E.11796
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.813 J7.837 E.08027
G3 X73.032 Y29.83 I.081 J8.209 E.08974
G1 X73.032 Y32.488 E.08168
G2 X71.845 Y31.987 I-3.205 J5.932 E.03964
G2 X67.612 Y32.488 I-1.518 J5.307 E.13449
G1 X67.612 Y29.89 E.07984
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.2978
G1 X68.942 Y29.467 E-.23425
G1 X69.536 Y29.384 E-.22794
; WIPE_END
G1 E-.04 F1800
G1 X65.568 Y31.719 Z3.2 F30000
G1 Z2.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13595
G1 X65.361 Y31.993 E.0114
G3 X63.797 Y28.452 I-1.53 J-1.44 E.2747
G3 X64.238 Y28.492 I.019 J2.272 E.0147
G3 X65.608 Y31.675 I-.407 J2.062 E.13517
G1 X65.232 Y31.515 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.074 Y31.724 E.00806
G3 X63.805 Y28.844 I-1.245 J-1.171 E.20709
G3 X64.16 Y28.876 I.01 J1.859 E.01095
G3 X65.271 Y31.47 I-.331 J1.677 E.10201
; WIPE_START
M204 S10000
G1 X65.074 Y31.724 E-.1223
G1 X64.845 Y31.923 E-.11506
G1 X64.588 Y32.082 E-.11484
G1 X64.307 Y32.193 E-.11487
G1 X64.01 Y32.253 E-.11488
G1 X63.708 Y32.259 E-.11488
G1 X63.544 Y32.234 E-.06317
; WIPE_END
G1 E-.04 F1800
G1 X62.826 Y39.832 Z3.2 F30000
G1 X62.8 Y40.107 Z3.2
G1 Z2.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13595
G1 X62.492 Y39.135 E.03384
G3 X62.332 Y38.391 I9.276 J-2.382 E.02524
G1 X62.299 Y38.183 E.00698
G3 X62.816 Y33.951 I8.624 J-1.094 E.14289
G1 X66.381 Y33.951 E.11828
G1 X65.863 Y35.025 E.03956
G2 X65.777 Y38.879 I4.52 J2.029 E.13133
G2 X66.381 Y40.155 I15.452 J-6.536 E.04686
G1 X62.825 Y40.155 E.11795
G1 X63.099 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.392 J-2.71 E.17002
G1 X65.757 Y34.343 E.08168
G2 X65.256 Y35.529 I5.801 J3.15 E.03964
G2 X65.757 Y39.763 I5.308 J1.518 E.13448
G1 X63.159 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X62.87 Y39.034 E-.2978
G1 X62.736 Y38.433 E-.23425
G1 X62.652 Y37.839 E-.22794
; WIPE_END
G1 E-.04 F1800
G1 X65.921 Y43.49 Z3.2 F30000
G1 Z2.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13595
G1 X65.914 Y43.832 E.01135
G3 X63.797 Y41.452 I-2.083 J-.279 E.31813
G3 X64.238 Y41.492 I.019 J2.27 E.0147
G3 X65.929 Y43.432 I-.407 J2.062 E.09189
G1 X65.526 Y43.567 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.52 Y43.78 E.00654
G3 X63.805 Y41.844 I-1.691 J-.229 E.23929
G3 X64.16 Y41.876 I.01 J1.856 E.01095
G3 X65.534 Y43.477 I-.331 J1.674 E.06988
G1 X65.531 Y43.507 E.00093
; WIPE_START
M204 S10000
G1 X65.52 Y43.78 E-.10361
G1 X65.432 Y44.125 E-.13543
G1 X65.257 Y44.483 E-.1516
G1 X65.07 Y44.721 E-.11486
G1 X64.845 Y44.923 E-.1149
G1 X64.588 Y45.082 E-.11484
G1 X64.527 Y45.106 E-.02478
; WIPE_END
G1 E-.04 F1800
G1 X67.22 Y40.993 Z3.2 F30000
G1 Z2.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13595
G1 X68.293 Y41.511 E.03955
G2 X72.147 Y41.598 I2.03 J-4.52 E.13134
G2 X73.424 Y40.993 I-6.135 J-14.609 E.04686
G1 X73.424 Y44.559 E.11827
G3 X71.66 Y45.042 I-3.402 J-8.951 E.06077
G1 X71.452 Y45.076 E.00698
G3 X67.22 Y44.559 I-1.094 J-8.623 E.14289
G1 X67.22 Y41.053 E.11629
G1 X67.612 Y41.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X68.798 Y42.119 I3.15 J-5.8 E.03965
G2 X73.032 Y41.618 I1.518 J-5.309 E.13447
G1 X73.032 Y44.276 E.08167
G3 X67.612 Y44.276 I-2.71 J-7.392 E.17002
G1 X67.612 Y41.677 E.07984
; WIPE_START
M204 S10000
G1 X68.35 Y41.962 E-.30059
G1 X68.798 Y42.119 E-.18066
G1 X69.493 Y42.278 E-.27068
G1 X69.514 Y42.28 E-.00806
; WIPE_END
G1 E-.04 F1800
G1 X74.722 Y43.585 Z3.2 F30000
G1 Z2.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13595
G1 X74.729 Y43.553 E.00109
G3 X76.797 Y41.452 I2.102 J.001 E.10835
G3 X77.238 Y41.492 I.019 J2.27 E.0147
G3 X74.762 Y43.921 I-.407 J2.062 E.30269
G1 X74.729 Y43.645 E.00925
G1 X75.118 Y43.622 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.123 Y43.553 E.00213
G3 X76.805 Y41.844 I1.706 J-.002 E.0817
G3 X77.16 Y41.876 I.01 J1.856 E.01095
G3 X75.15 Y43.852 I-.331 J1.674 E.22755
G1 X75.126 Y43.681 E.00529
; WIPE_START
M204 S10000
G1 X75.123 Y43.553 E-.04888
G1 X75.118 Y43.402 E-.05744
G1 X75.171 Y43.104 E-.11489
G1 X75.276 Y42.821 E-.11488
G1 X75.429 Y42.56 E-.11484
G1 X75.626 Y42.33 E-.1149
G1 X75.86 Y42.139 E-.11487
G1 X76.042 Y42.037 E-.07929
; WIPE_END
G1 E-.04 F1800
G1 X74.262 Y40.155 Z3.2 F30000
G1 Z2.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13595
G1 X74.78 Y39.081 E.03955
G2 X74.866 Y35.227 I-4.474 J-2.029 E.1314
G2 X74.262 Y33.951 I-14.609 J6.135 E.04686
G1 X77.828 Y33.951 E.11827
G3 X78.311 Y35.715 I-8.951 J3.402 E.06077
G1 X78.345 Y35.923 E.00698
G3 X77.827 Y40.155 I-8.623 J1.094 E.14289
G1 X74.322 Y40.155 E.11629
G1 X74.886 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X75.363 Y38.651 I-7.187 J-3.741 E.03721
G1 X75.387 Y38.576 E.00241
G2 X74.886 Y34.343 I-5.309 J-1.518 E.13449
G1 X77.544 Y34.343 E.08167
G3 X77.544 Y39.763 I-7.392 J2.71 E.17002
G1 X74.946 Y39.763 E.07984
; WIPE_START
M204 S10000
G1 X75.137 Y39.243 E-.21029
G1 X75.363 Y38.651 E-.24095
G1 X75.387 Y38.576 E-.02984
G1 X75.504 Y38.115 E-.18067
G1 X75.544 Y37.86 E-.09825
; WIPE_END
G1 E-.04 F1800
G1 X78.7 Y30.91 Z3.2 F30000
G1 X78.918 Y30.43 Z3.2
G1 Z2.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13595
G1 X78.93 Y30.46 E.00106
G3 X76.797 Y28.452 I-2.099 J.093 E.33036
G3 X77.238 Y28.492 I.019 J2.272 E.0147
G3 X78.88 Y30.09 I-.407 J2.061 E.08041
G1 X78.911 Y30.37 E.00935
G1 X78.528 Y30.517 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.52 Y30.78 E.00807
G3 X76.805 Y28.844 I-1.691 J-.229 E.23928
G3 X77.16 Y28.876 I.01 J1.859 E.01095
G3 X78.533 Y30.458 I-.331 J1.674 E.06928
; WIPE_START
M204 S10000
G1 X78.52 Y30.78 E-.1225
G1 X78.45 Y31.074 E-.11497
G1 X78.398 Y31.216 E-.05749
G1 X78.257 Y31.483 E-.11488
G1 X78.07 Y31.721 E-.11488
G1 X77.845 Y31.923 E-.1149
G1 X77.588 Y32.082 E-.11484
G1 X77.574 Y32.087 E-.00555
; WIPE_END
G1 E-.04 F1800
G1 X71.249 Y36.358 Z3.2 F30000
G1 X58.22 Y45.155 Z3.2
G1 Z2.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13595
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.019 J-1.606 E.08238
G1 X61.424 Y30.537 E.43229
G2 X59.837 Y28.951 I-1.606 J.019 E.08238
G1 X58.22 Y28.951 E.05367
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12591
G1 X77.861 Y28.157 E.67793
G3 X79.22 Y29.564 I-.04 J1.399 E.07186
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.944 Y30.175 I.191 J1.79 E.01734
G3 X83.22 Y30.569 I-.134 J.386 E.01703
G1 X83.22 Y43.537 E.43018
G3 X82.806 Y43.951 I-.402 J.012 E.02175
G1 X82.424 Y43.951 E.01267
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.11911
G3 X77.81 Y45.951 I-1.408 J.001 E.07345
G1 X57.424 Y45.951 E.67626
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.009 J-1.213 E.05802
G1 X61.032 Y30.547 E.3998
G2 X59.827 Y29.343 I-1.213 J.009 E.05802
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X77.868 Y27.765 E.64024
G3 X79.612 Y29.557 I-.048 J1.791 E.08504
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.904 Y29.767 I.392 J8.335 E.02682
G3 X83.612 Y30.558 I-.095 J.797 E.03562
G1 X83.612 Y43.547 E.39911
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.0985
G3 X77.817 Y46.343 I-1.803 J-.008 E.08649
G1 X57.032 Y46.343 E.63869
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46248
G1 X60.073 Y44.737 E-.09405
G1 X60.314 Y44.659 E-.09614
G1 X60.533 Y44.532 E-.09612
G1 X60.555 Y44.512 E-.01122
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z3.2 F30000
G1 Z2.8
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.43172
G1 F13595
G1 X57.822 Y42.358 E.09505
G1 X57.822 Y45.358 F30000
; LINE_WIDTH: 0.470633
G1 F13595
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432212
G2 X59.853 Y45.553 I.913 J-71.999 E.05828
G1 X60.042 Y45.547 E.00598
; LINE_WIDTH: 0.473582
G2 X60.528 Y45.494 I-.292 J-4.894 E.01717
G1 X61.67 Y44.799 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13595
G1 X61.55 Y44.849 E.00399
G1 X61.385 Y44.759 E.00578
G1 X61.141 Y45.048 E.01162
G1 X60.887 Y45.221 E.00942
G1 X60.932 Y45.559 E.01048
G1 X62.02 Y45.559 E.03342
G1 X61.996 Y45.434 E.00391
G3 X62.086 Y45.322 I.444 J.266 E.00441
G1 X61.781 Y44.988 E.01392
G1 X61.7 Y44.85 E.00489
G1 X61.469 Y44.347 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114513
G1 F13595
G2 X61.559 Y44.17 I-.43 J-.33 E.00116
G1 X61.564 Y44.102 E.0004
G1 X61.627 Y42.635 F30000
; LINE_WIDTH: 0.146606
G1 F13595
G1 X61.759 Y42.443 E.00196
; LINE_WIDTH: 0.112337
G1 X61.828 Y42.347 E.00067
G1 X64.116 Y41.12 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13595
G3 X65.55 Y41.825 I-.34 J2.502 E.0539
G1 X66.573 Y40.801 E.048
G1 X66.372 Y40.503 E.01193
G1 X66.096 Y40.503 E.00915
G1 X66.871 Y41.279 E.03637
G1 X66.871 Y42.907 E.05401
G1 X67.188 Y40.726 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114194
G1 F13595
G1 X67.016 Y40.612 E.0012
G1 X66.763 Y40.358 F30000
; LINE_WIDTH: 0.114488
M73 P64 R5
G1 F13595
G1 X66.65 Y40.19 E.00118
; WIPE_START
G1 F15000
G1 X66.763 Y40.358 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.198 Y38.802 Z3.2 F30000
G1 Z2.8
G1 E.8 F1800
; LINE_WIDTH: 0.549427
G1 F12438.147
G1 X61.89 Y38.575 E.0158
G1 X61.877 Y38.412 E.00675
; LINE_WIDTH: 0.528866
G1 F12964.424
G1 X61.864 Y38.249 E.00647
; LINE_WIDTH: 0.495072
G1 F13595
G1 X61.843 Y37.907 E.01262
; LINE_WIDTH: 0.446823
G1 X61.822 Y37.219 E.02266
G1 X61.843 Y36.207 E.03331
; LINE_WIDTH: 0.49398
G1 X61.863 Y35.866 E.01256
; LINE_WIDTH: 0.528085
G1 F12985.275
G1 X61.877 Y35.694 E.00684
; LINE_WIDTH: 0.55495
G1 F12303.985
G1 X61.89 Y35.531 E.00682
; LINE_WIDTH: 0.547063
G1 F12496.462
G1 X62.198 Y35.304 E.01574
G1 X61.828 Y31.758 F30000
; LINE_WIDTH: 0.112292
G1 F13595
G1 X61.758 Y31.662 E.00067
; LINE_WIDTH: 0.146549
G1 X61.627 Y31.471 E.00196
G1 X61.668 Y31.382 F30000
; LINE_WIDTH: 0.125084
G1 F13595
G1 X61.668 Y31.624 E.00162
G1 X61.564 Y30.003 F30000
; LINE_WIDTH: 0.114521
G1 F13595
G1 X61.559 Y29.936 E.0004
G2 X61.469 Y29.759 I-.521 J.153 E.00116
G1 X61.676 Y29.309 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13595
G1 X61.81 Y29.08 E.00817
G1 X62.093 Y28.783 E.01262
G1 X62.002 Y28.665 E.00458
G1 X62.023 Y28.547 E.00368
G1 X60.932 Y28.547 E.03352
G1 X60.888 Y28.886 E.01048
G1 X61.21 Y29.13 E.01241
G1 X61.385 Y29.346 E.00856
G1 X61.57 Y29.254 E.00634
G1 X61.623 Y29.282 E.00183
G1 X62.487 Y28.643 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112278
G1 F13595
G1 X62.578 Y28.568 E.00067
; LINE_WIDTH: 0.138776
G1 X62.669 Y28.493 E.00092
; LINE_WIDTH: 0.170265
G1 X62.847 Y28.359 E.00232
G1 X62.989 Y28.381 F30000
; LINE_WIDTH: 0.128427
G1 F13595
G2 X62.63 Y28.454 I1.514 J8.304 E.00255
G1 X60.528 Y28.612 F30000
; LINE_WIDTH: 0.473334
G1 F13595
G2 X60.042 Y28.559 I-.779 J4.851 E.01719
; LINE_WIDTH: 0.432009
G1 X59.853 Y28.553 E.00598
G2 X58.016 Y28.553 I-.927 J72.175 E.05825
; LINE_WIDTH: 0.44829
G1 X57.935 Y28.57 E.00272
; LINE_WIDTH: 0.470593
G1 X57.855 Y28.586 E.00287
G1 X57.822 Y28.747 E.00573
; LINE_WIDTH: 0.43172
G1 X57.822 Y31.747 E.09505
; WIPE_START
G1 F15000
G1 X57.822 Y29.747 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X64.758 Y28.359 Z3.2 F30000
G1 Z2.8
G1 E.8 F1800
; LINE_WIDTH: 0.150445
G1 F13595
G1 X64.976 Y28.515 E.00235
; LINE_WIDTH: 0.112335
G1 X65.071 Y28.586 E.00067
G1 X66.871 Y31.199 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13595
G1 X66.871 Y32.827 E.05401
G1 X66.096 Y33.603 E.03637
G1 X66.372 Y33.603 E.00916
G1 X66.573 Y33.304 E.01193
G1 X65.551 Y32.283 E.04793
G3 X64.115 Y32.978 I-1.849 J-1.988 E.05372
G1 X66.65 Y33.915 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114394
G1 F13595
G1 X66.764 Y33.747 E.00118
G1 X67.016 Y33.494 F30000
; LINE_WIDTH: 0.114203
G1 F13595
G1 X67.188 Y33.38 E.0012
; WIPE_START
G1 F15000
G1 X67.016 Y33.494 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.568 Y28.93 Z3.2 F30000
G1 Z2.8
G1 E.8 F1800
; LINE_WIDTH: 0.554797
G1 F12307.645
G1 X68.795 Y28.622 E.01596
G1 X68.96 Y28.609 E.00691
; LINE_WIDTH: 0.527936
G1 F12989.267
G1 X69.125 Y28.595 E.00655
; LINE_WIDTH: 0.493949
G1 F13595
G1 X69.467 Y28.575 E.01259
; LINE_WIDTH: 0.445608
G1 X70.156 Y28.554 E.02259
G1 X71.167 Y28.574 E.03321
; LINE_WIDTH: 0.492665
G1 X71.508 Y28.595 E.01252
; LINE_WIDTH: 0.526996
G1 F13014.482
G1 X71.684 Y28.609 E.00694
; LINE_WIDTH: 0.554329
G1 F12318.918
G1 X71.85 Y28.622 E.00694
; LINE_WIDTH: 0.557834
G1 F12235.067
G1 X72.077 Y28.93 E.01605
G1 X75.487 Y28.643 F30000
; LINE_WIDTH: 0.112256
G1 F13595
G1 X75.578 Y28.568 E.00067
; LINE_WIDTH: 0.138769
G1 X75.669 Y28.493 E.00092
; LINE_WIDTH: 0.170007
G1 X75.846 Y28.36 E.00229
G1 X75.986 Y28.382 F30000
; LINE_WIDTH: 0.127554
G1 F13595
G2 X75.629 Y28.455 I1.5 J8.217 E.00251
G1 X77.664 Y28.378 F30000
; LINE_WIDTH: 0.182216
G1 F13595
G1 X78.568 Y28.621 E.01062
G1 X78.277 Y28.595 F30000
; LINE_WIDTH: 0.335442
G1 F13595
G3 X78.733 Y29.026 I-.791 J1.295 E.01509
G1 X78.744 Y29.042 E.00044
; LINE_WIDTH: 0.299049
G3 X78.851 Y29.231 I-2.631 J1.61 E.00454
G1 X78.855 Y29.241 E.00021
; LINE_WIDTH: 0.247751
G3 X78.914 Y29.388 I-1.952 J.858 E.00265
; LINE_WIDTH: 0.197159
G1 X79.009 Y29.717 E.0043
G1 X78.994 Y29.719 F30000
; LINE_WIDTH: 0.11227
G1 F13595
G2 X78.824 Y28.907 I-17.909 J3.306 E.00469
G1 X78.277 Y28.595 F30000
; LINE_WIDTH: 0.293132
G1 F13595
G2 X78.14 Y28.523 I-1.034 J1.796 E.00316
; LINE_WIDTH: 0.260966
G1 X78.064 Y28.49 E.00146
; LINE_WIDTH: 0.235822
G1 X77.708 Y28.36 E.00596
G1 X78.994 Y31.386 F30000
; LINE_WIDTH: 0.112232
G1 F13595
G3 X78.93 Y31.714 I-8.054 J-1.403 E.00188
G1 X78.907 Y31.66 F30000
; LINE_WIDTH: 0.165072
G1 F13595
G1 X79.016 Y31.507 E.00187
G1 X78.907 Y31.66 F30000
; LINE_WIDTH: 0.138802
G1 F13595
G1 X78.834 Y31.752 E.00092
; LINE_WIDTH: 0.11232
G1 X78.761 Y31.845 E.00067
G1 X76.176 Y33.603 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13595
G1 X74.547 Y33.603 E.05401
G1 X73.772 Y32.827 E.03637
G1 X73.772 Y33.104 E.00918
G1 X74.071 Y33.304 E.01192
G1 X75.089 Y32.285 E.04777
G3 X74.395 Y30.847 I2.042 J-1.871 E.05374
G1 X73.456 Y33.38 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114244
G1 F13595
G1 X73.627 Y33.495 E.0012
G1 X73.811 Y33.747 F30000
; LINE_WIDTH: 0.120482
G1 F13595
G1 X73.911 Y33.791 E.00069
G1 X73.996 Y33.922 E.00099
; WIPE_START
G1 F15000
G1 X73.911 Y33.791 E-.44777
G1 X73.811 Y33.747 E-.31223
; WIPE_END
G1 E-.04 F1800
G1 X73.995 Y40.185 Z3.2 F30000
G1 Z2.8
G1 E.8 F1800
; LINE_WIDTH: 0.120359
G1 F13595
G1 X73.91 Y40.315 E.00098
G1 X73.81 Y40.358 E.00069
G1 X73.627 Y40.611 F30000
; LINE_WIDTH: 0.114458
G1 F13595
G1 X73.455 Y40.726 E.00121
G1 X74.393 Y43.259 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13595
G3 X75.089 Y41.82 I3.183 J.653 E.05357
G1 X74.071 Y40.802 E.04776
G1 X73.772 Y41.002 E.01193
G1 X73.772 Y41.279 E.00917
G1 X74.547 Y40.503 E.03637
G1 X76.176 Y40.503 E.05401
G1 X78.76 Y42.261 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112275
G1 F13595
G1 X78.834 Y42.353 E.00067
; LINE_WIDTH: 0.1388
G1 X78.907 Y42.446 E.00092
; LINE_WIDTH: 0.165098
G1 X79.016 Y42.599 E.00187
G1 X78.994 Y42.719 F30000
; LINE_WIDTH: 0.112196
G1 F13595
G2 X78.929 Y42.391 I-7.014 J1.216 E.00189
G1 X78.994 Y44.386 F30000
; LINE_WIDTH: 0.11235
G1 F13595
G3 X78.825 Y45.199 I-18.056 J-3.336 E.0047
G1 X78.744 Y45.064 F30000
; LINE_WIDTH: 0.299062
G1 F13595
G2 X78.851 Y44.875 I-2.622 J-1.605 E.00454
G1 X78.855 Y44.865 E.00021
; LINE_WIDTH: 0.247738
G2 X78.914 Y44.717 I-1.956 J-.86 E.00266
; LINE_WIDTH: 0.197142
G1 X79.009 Y44.389 E.0043
G1 X78.744 Y45.064 F30000
; LINE_WIDTH: 0.335436
G1 F13595
G1 X78.733 Y45.079 E.00044
G3 X78.277 Y45.511 I-1.248 J-.864 E.01508
; LINE_WIDTH: 0.293111
G3 X78.139 Y45.583 I-1.035 J-1.797 E.00317
; LINE_WIDTH: 0.260977
G1 X78.064 Y45.616 E.00145
; LINE_WIDTH: 0.235886
G1 X77.705 Y45.747 E.00602
G1 X77.66 Y45.731 F30000
; LINE_WIDTH: 0.183537
G1 F13595
G2 X78.551 Y45.497 I-4.817 J-20.193 E.01056
G1 X75.99 Y45.725 F30000
; LINE_WIDTH: 0.128833
G1 F13595
G3 X75.63 Y45.652 I1.564 J-8.563 E.00257
G1 X75.669 Y45.613 F30000
; LINE_WIDTH: 0.170403
G1 F13595
G1 X75.848 Y45.747 E.00232
G1 X75.669 Y45.613 F30000
; LINE_WIDTH: 0.138526
G1 F13595
G1 X75.59 Y45.548 E.0008
; LINE_WIDTH: 0.108028
G1 X75.487 Y45.463 E.00071
G1 X72.071 Y45.177 F30000
; LINE_WIDTH: 0.54703
G1 F12497.279
G1 X71.844 Y45.485 E.01573
; LINE_WIDTH: 0.554969
G1 F12303.526
G1 X71.681 Y45.498 E.00682
; LINE_WIDTH: 0.528117
G1 F12984.423
G1 X71.508 Y45.512 E.00684
; LINE_WIDTH: 0.493987
G1 F13595
G1 X71.167 Y45.532 E.01256
; LINE_WIDTH: 0.446822
G1 X70.156 Y45.552 E.03331
G1 X69.467 Y45.531 E.02266
; LINE_WIDTH: 0.495065
G1 X69.125 Y45.511 E.01262
; LINE_WIDTH: 0.528839
G1 F12965.129
G1 X68.962 Y45.498 E.00647
; LINE_WIDTH: 0.549476
G1 F12436.933
G1 X68.799 Y45.485 E.00675
G1 X68.572 Y45.177 E.01579
G1 X65.071 Y45.52 F30000
; LINE_WIDTH: 0.11234
G1 F13595
G1 X64.976 Y45.591 E.00067
; LINE_WIDTH: 0.150626
G1 X64.757 Y45.747 E.00236
G1 X62.99 Y45.725 F30000
; LINE_WIDTH: 0.128851
G1 F13595
G3 X62.63 Y45.651 I1.429 J-7.86 E.00258
G1 X62.669 Y45.614 F30000
; LINE_WIDTH: 0.138644
G1 F13595
G1 X62.59 Y45.548 E.0008
; LINE_WIDTH: 0.10807
G1 X62.487 Y45.462 E.00071
G1 X62.669 Y45.614 F30000
; LINE_WIDTH: 0.170502
G1 F13595
G1 X62.848 Y45.747 E.00232
; WIPE_START
G1 F15000
G1 X62.669 Y45.614 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X70.262 Y44.837 Z3.2 F30000
G1 X82.82 Y43.552 Z3.2
G1 Z2.8
G1 E.8 F1800
; LINE_WIDTH: 0.408789
G1 F13595
G1 X82.899 Y43.609 E.00289
; LINE_WIDTH: 0.369293
G1 X82.977 Y43.666 E.00258
G1 X82.82 Y43.552 F30000
; LINE_WIDTH: 0.431707
G1 F13595
G1 X82.822 Y40.747 E.08885
G1 X82.871 Y35.879 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13595
G1 X82.871 Y34.251 E.05401
G1 X82.327 Y33.707 E.02551
G1 X82.259 Y33.707 E.00227
G2 X82.124 Y33.503 I-.17 J-.034 E.00901
G1 X81.547 Y33.503 E.01913
G1 X78.736 Y36.314 E.13186
G3 X78.736 Y37.792 I-8.012 J.739 E.04909
G1 X81.547 Y40.603 E.13186
G1 X82.124 Y40.603 E.01913
G2 X82.258 Y40.399 I-.035 J-.169 E.00897
G1 X82.327 Y40.399 E.00231
G1 X82.871 Y39.855 E.02552
G1 X82.871 Y38.227 E.05401
G1 X82.822 Y33.358 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.428438
G1 F13595
G1 X82.821 Y30.555 E.08805
G2 X82.996 Y30.473 I-.306 J-.878 E.00611
; CHANGE_LAYER
; Z_HEIGHT: 3
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X82.821 Y30.555 E-.07383
G1 X82.821 Y32.361 E-.68617
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 15/40
; update layer progress
M73 L15
M991 S0 P14 ;notify layer change
G17
G3 Z3.2 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X70.608 Y41.644
G1 Z3
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13854
G1 X69.978 Y41.641 E.02091
G3 X66.441 Y34.581 I.344 J-4.588 E.31485
G3 X70.229 Y32.453 I3.881 J2.472 E.15009
G3 X71.287 Y41.551 I.093 J4.6 E.45025
G3 X70.667 Y41.635 I-1.005 J-5.074 E.02077
G1 X70.604 Y41.253 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.149 Y41.258 E.01397
G3 X70.234 Y32.845 I.183 J-4.205 E.3977
G3 X70.838 Y32.875 I.082 J4.524 E.01859
G3 X70.664 Y41.249 I-.506 J4.179 E.38051
; WIPE_START
M204 S10000
G1 X70.149 Y41.258 E-.19558
G1 X69.691 Y41.216 E-.1747
G1 X69.241 Y41.122 E-.17471
G1 X69.021 Y41.057 E-.08745
G1 X68.707 Y40.936 E-.12756
; WIPE_END
G1 E-.04 F1800
G1 X67.751 Y33.364 Z3.4 F30000
G1 X67.267 Y29.532 Z3.4
G1 Z3
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13854
G1 X68.24 Y29.224 E.03384
G3 X70.16 Y28.952 I2.225 J8.804 E.06444
G3 X73.424 Y29.547 I.103 J8.691 E.11074
G1 X73.424 Y33.113 E.11828
G1 X72.35 Y32.595 E.03956
G2 X68.631 Y32.457 I-2.027 J4.467 E.12662
G1 X68.496 Y32.508 E.00478
G2 X67.22 Y33.113 I6.102 J14.533 E.04686
G1 X67.22 Y29.557 E.11795
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.813 J7.836 E.08027
G3 X73.032 Y29.83 I.131 J7.916 E.08977
G1 X73.032 Y32.488 E.08168
G2 X71.845 Y31.987 I-3.668 J7.028 E.03962
G2 X67.612 Y32.488 I-1.518 J5.307 E.13449
G1 X67.612 Y29.89 E.07983
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.2978
G1 X68.942 Y29.467 E-.23427
G1 X69.536 Y29.384 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X65.566 Y31.722 Z3.4 F30000
G1 Z3
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13854
G1 X65.361 Y31.993 E.01128
G3 X63.793 Y28.452 I-1.53 J-1.44 E.27458
G3 X64.237 Y28.492 I.023 J2.267 E.01481
G3 X65.606 Y31.678 I-.407 J2.062 E.13529
G1 X65.227 Y31.521 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.074 Y31.725 E.00781
G3 X63.802 Y28.844 I-1.245 J-1.171 E.20698
G3 X64.16 Y28.876 I.014 J1.851 E.01105
G3 X65.267 Y31.477 I-.331 J1.677 E.10226
; WIPE_START
M204 S10000
G1 X65.074 Y31.725 E-.11928
G1 X64.845 Y31.923 E-.11504
G1 X64.588 Y32.082 E-.11483
G1 X64.307 Y32.193 E-.11485
G1 X64.01 Y32.253 E-.11491
G1 X63.708 Y32.259 E-.11488
G1 X63.536 Y32.232 E-.06621
; WIPE_END
G1 E-.04 F1800
G1 X62.826 Y39.832 Z3.4 F30000
G1 X62.8 Y40.107 Z3.4
G1 Z3
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13854
G1 X62.492 Y39.135 E.03384
G3 X62.299 Y38.183 I9.254 J-2.375 E.03222
G3 X62.816 Y33.951 I8.592 J-1.098 E.14291
G1 X66.382 Y33.951 E.11829
G1 X65.863 Y35.025 E.03956
G2 X65.777 Y38.878 I4.52 J2.029 E.13133
G2 X66.381 Y40.155 I14.52 J-6.096 E.04687
G1 X62.825 Y40.155 E.11795
G1 X63.099 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.392 J-2.71 E.17002
G1 X65.757 Y34.343 E.08168
G2 X65.256 Y35.529 I5.804 J3.152 E.03964
G2 X65.757 Y39.763 I5.307 J1.518 E.13449
G1 X63.159 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X62.87 Y39.034 E-.2978
G1 X62.736 Y38.433 E-.23427
G1 X62.652 Y37.839 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X65.921 Y43.49 Z3.4 F30000
G1 Z3
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13854
G1 X65.914 Y43.832 E.01135
G3 X63.793 Y41.452 I-2.083 J-.279 E.31794
G3 X64.238 Y41.492 I.023 J2.265 E.01481
G3 X65.929 Y43.432 I-.407 J2.062 E.09188
G1 X65.526 Y43.562 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.523 Y43.78 E.00671
G3 X63.802 Y41.844 I-1.694 J-.227 E.23964
G3 X64.16 Y41.876 I.014 J1.849 E.01105
G3 X65.536 Y43.477 I-.331 J1.677 E.06992
G1 X65.533 Y43.502 E.00078
; WIPE_START
M204 S10000
G1 X65.523 Y43.78 E-.10575
G1 X65.45 Y44.074 E-.11509
G1 X65.333 Y44.353 E-.11484
G1 X65.257 Y44.483 E-.05753
G1 X65.07 Y44.721 E-.11488
G1 X64.845 Y44.923 E-.11488
G1 X64.588 Y45.082 E-.11484
G1 X64.534 Y45.103 E-.0222
; WIPE_END
G1 E-.04 F1800
G1 X72.082 Y43.977 Z3.4 F30000
G1 X74.722 Y43.583 Z3.4
G1 Z3
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13854
G1 X74.73 Y43.553 E.00104
G3 X76.793 Y41.452 I2.101 J0 E.10823
G3 X77.238 Y41.492 I.023 J2.265 E.01481
G3 X74.762 Y43.921 I-.407 J2.062 E.30262
G1 X74.729 Y43.643 E.0093
G1 X75.117 Y43.616 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.12 Y43.553 E.00195
G3 X76.802 Y41.844 I1.709 J0 E.08165
G3 X77.16 Y41.876 I.014 J1.849 E.01105
G3 X75.146 Y43.852 I-.331 J1.677 E.228
G1 X75.124 Y43.676 E.00547
; WIPE_START
M204 S10000
G1 X75.12 Y43.553 E-.04679
G1 X75.138 Y43.252 E-.11466
G1 X75.217 Y42.96 E-.11484
G1 X75.276 Y42.821 E-.05751
G1 X75.429 Y42.56 E-.11483
G1 X75.626 Y42.33 E-.11491
G1 X75.86 Y42.139 E-.11488
G1 X76.047 Y42.034 E-.08158
; WIPE_END
G1 E-.04 F1800
G1 X68.467 Y41.14 Z3.4 F30000
G1 X67.22 Y40.993 Z3.4
G1 Z3
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13854
G1 X68.294 Y41.511 E.03956
G2 X72.479 Y41.448 I2.026 J-4.465 E.14347
G1 X73.424 Y40.993 E.03477
G1 X73.424 Y44.559 E.11828
G3 X71.452 Y45.076 I-3.395 J-8.929 E.06775
G3 X67.22 Y44.559 I-1.098 J-8.592 E.14291
G1 X67.22 Y41.053 E.11629
G1 X67.612 Y41.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X68.131 Y41.868 E.01773
G2 X72.65 Y41.802 I2.189 J-4.823 E.14345
G1 X73.032 Y41.617 E.01303
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.392 E.17002
G1 X67.612 Y41.677 E.07983
; WIPE_START
M204 S10000
G1 X68.131 Y41.868 E-.21031
G1 X68.798 Y42.119 E-.27078
G1 X69.259 Y42.235 E-.1806
G1 X69.515 Y42.276 E-.0983
; WIPE_END
G1 E-.04 F1800
G1 X74.262 Y40.155 Z3.4 F30000
G1 Z3
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13854
G1 X74.78 Y39.081 E.03956
G2 X74.893 Y35.298 I-4.467 J-2.027 E.12887
G1 X74.866 Y35.227 E.00251
G2 X74.262 Y33.951 I-14.54 J6.105 E.04687
G1 X77.828 Y33.951 E.11828
G3 X78.345 Y35.923 I-8.929 J3.395 E.06775
G3 X77.828 Y40.155 I-8.592 J1.098 E.14291
G1 X74.322 Y40.155 E.11629
G1 X74.886 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X75.387 Y38.576 I-7.025 J-3.667 E.03962
G2 X74.886 Y34.343 I-5.308 J-1.518 E.13448
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.392 J2.71 E.17002
G1 X74.946 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X75.23 Y39.025 E-.30048
G1 X75.387 Y38.576 E-.18063
G1 X75.546 Y37.882 E-.27078
G1 X75.549 Y37.86 E-.0081
; WIPE_END
G1 E-.04 F1800
G1 X78.724 Y30.92 Z3.4 F30000
G1 X78.921 Y30.49 Z3.4
G1 Z3
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13854
G1 X78.914 Y30.832 E.01135
G3 X76.793 Y28.452 I-2.083 J-.279 E.31794
G3 X77.237 Y28.492 I.023 J2.267 E.01481
G3 X78.929 Y30.432 I-.407 J2.062 E.09188
G1 X78.528 Y30.519 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.523 Y30.78 E.00804
G3 X76.802 Y28.844 I-1.694 J-.227 E.23964
G3 X77.16 Y28.876 I.014 J1.851 E.01105
G3 X78.536 Y30.459 I-.331 J1.677 E.06938
; WIPE_START
M204 S10000
G1 X78.523 Y30.78 E-.12195
G1 X78.45 Y31.074 E-.11509
G1 X78.333 Y31.353 E-.11484
G1 X78.257 Y31.483 E-.05753
G1 X78.07 Y31.721 E-.11488
G1 X77.845 Y31.923 E-.11485
G1 X77.588 Y32.082 E-.11486
G1 X77.573 Y32.088 E-.006
; WIPE_END
G1 E-.04 F1800
G1 X71.248 Y36.359 Z3.4 F30000
G1 X58.22 Y45.155 Z3.4
G1 Z3
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13854
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.019 J-1.606 E.08238
G1 X61.424 Y30.537 E.43229
G2 X59.837 Y28.951 I-1.614 J.028 E.08227
G1 X58.22 Y28.951 E.05367
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12591
G1 X77.864 Y28.157 E.67806
G3 X79.22 Y29.564 I-.044 J1.398 E.07174
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.944 Y30.175 I.191 J1.789 E.01734
G3 X83.22 Y30.569 I-.134 J.386 E.01703
G1 X83.22 Y43.537 E.43018
G3 X82.806 Y43.951 I-.402 J.012 E.02175
G1 X82.424 Y43.951 E.01267
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.11911
G3 X77.81 Y45.951 I-1.401 J.008 E.07355
G1 X57.424 Y45.951 E.67626
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.009 J-1.213 E.05802
G1 X61.032 Y30.547 E.3998
G2 X59.827 Y29.343 I-1.219 J.015 E.05794
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X77.872 Y27.765 E.64036
G3 X79.612 Y29.557 I-.051 J1.79 E.08493
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.904 Y29.767 I.392 J8.325 E.02682
G3 X83.612 Y30.558 I-.086 J.789 E.03572
G1 X83.612 Y43.547 E.39911
G3 X82.816 Y44.343 I-.801 J-.006 E.03833
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.0985
G3 X77.817 Y46.343 I-1.793 J.001 E.08661
G1 X57.032 Y46.343 E.63869
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46248
G1 X60.073 Y44.737 E-.09405
G1 X60.314 Y44.659 E-.09612
G1 X60.533 Y44.532 E-.09615
G1 X60.555 Y44.512 E-.0112
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z3.4 F30000
G1 Z3
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.43172
G1 F13854
G1 X57.822 Y42.358 E.09505
G1 X57.822 Y45.358 F30000
; LINE_WIDTH: 0.470633
G1 F13854
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432212
G2 X59.853 Y45.553 I.913 J-71.999 E.05828
G1 X60.042 Y45.547 E.00598
; LINE_WIDTH: 0.473577
G2 X60.528 Y45.494 I-.293 J-4.91 E.01717
G1 X61.677 Y44.796 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13854
M73 P65 R5
G1 X61.545 Y44.848 E.00435
G1 X61.397 Y44.767 E.0052
G1 X61.018 Y45.148 E.01652
G1 X60.889 Y45.23 E.0047
G1 X60.932 Y45.559 E.01018
G1 X62.02 Y45.559 E.03342
G1 X61.996 Y45.434 E.00391
G3 X62.089 Y45.319 I.467 J.284 E.00456
G1 X61.781 Y44.986 E.01395
G1 X61.706 Y44.849 E.0048
G1 X61.494 Y45.163 F30000
; LINE_WIDTH: 0.38396
G1 F13854
G1 X61.43 Y45.2 E.00205
G1 X61.479 Y45.228 E.00157
G1 X61.469 Y44.347 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114502
G1 F13854
G2 X61.559 Y44.17 I-.431 J-.33 E.00116
G1 X61.564 Y44.102 E.00039
G1 X61.627 Y42.635 F30000
; LINE_WIDTH: 0.146548
G1 F13854
G1 X61.758 Y42.443 E.00196
; LINE_WIDTH: 0.11231
G1 X61.827 Y42.348 E.00067
G1 X62.487 Y45.462 F30000
; LINE_WIDTH: 0.108066
G1 F13854
G1 X62.59 Y45.548 E.00071
; LINE_WIDTH: 0.138609
G1 X62.669 Y45.613 E.0008
; LINE_WIDTH: 0.170471
G1 X62.848 Y45.747 E.00232
G1 X62.99 Y45.725 F30000
; LINE_WIDTH: 0.128838
G1 F13854
G3 X62.63 Y45.651 I1.465 J-8.047 E.00257
G1 X64.757 Y45.747 F30000
; LINE_WIDTH: 0.150563
G1 F13854
G1 X64.976 Y45.591 E.00236
; LINE_WIDTH: 0.11228
G1 X65.071 Y45.52 E.00067
G1 X66.871 Y42.907 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13854
G1 X66.871 Y41.279 E.05401
G1 X66.096 Y40.503 E.03637
G1 X66.372 Y40.503 E.00915
G1 X66.573 Y40.801 E.01193
G1 X65.55 Y41.825 E.048
G2 X64.116 Y41.12 I-1.773 J1.798 E.0539
G1 X66.65 Y40.19 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114447
G1 F13854
G1 X66.763 Y40.358 E.00118
G1 X67.016 Y40.612 F30000
; LINE_WIDTH: 0.114261
G1 F13854
G1 X67.188 Y40.726 E.0012
; WIPE_START
G1 F15000
G1 X67.016 Y40.612 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.572 Y45.177 Z3.4 F30000
G1 Z3
G1 E.8 F1800
; LINE_WIDTH: 0.549808
G1 F12428.779
G1 X68.799 Y45.485 E.01581
G1 X68.962 Y45.498 E.00675
; LINE_WIDTH: 0.528866
G1 F12964.413
G1 X69.125 Y45.511 E.00647
; LINE_WIDTH: 0.495085
G1 F13854
G1 X69.467 Y45.531 E.01263
; LINE_WIDTH: 0.446822
G1 X70.156 Y45.552 E.02266
G1 X71.167 Y45.532 E.03331
; LINE_WIDTH: 0.493997
G1 X71.509 Y45.511 E.01257
; LINE_WIDTH: 0.52813
G1 F12984.091
G1 X71.681 Y45.498 E.00683
; LINE_WIDTH: 0.554973
G1 F12303.426
G1 X71.844 Y45.485 E.00682
; LINE_WIDTH: 0.547241
G1 F12492.057
G1 X72.071 Y45.177 E.01574
G1 X75.487 Y45.462 F30000
; LINE_WIDTH: 0.108066
G1 F13854
G1 X75.59 Y45.548 E.00071
; LINE_WIDTH: 0.138609
G1 X75.669 Y45.613 E.0008
; LINE_WIDTH: 0.170471
G1 X75.848 Y45.747 E.00232
G1 X75.99 Y45.725 F30000
; LINE_WIDTH: 0.128838
G1 F13854
G3 X75.63 Y45.651 I1.467 J-8.056 E.00257
G1 X77.66 Y45.731 F30000
; LINE_WIDTH: 0.183565
G1 F13854
G2 X78.551 Y45.497 I-4.863 J-20.346 E.01056
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.293163
G1 F13854
G3 X78.14 Y45.583 I-1.032 J-1.793 E.00317
; LINE_WIDTH: 0.260996
G1 X78.064 Y45.616 E.00146
; LINE_WIDTH: 0.23588
G1 X77.704 Y45.747 E.00602
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.335433
G1 F13854
G2 X78.734 Y45.079 I-.791 J-1.295 E.01509
G1 X78.744 Y45.064 E.00043
; LINE_WIDTH: 0.299065
G2 X78.851 Y44.875 I-2.631 J-1.61 E.00454
G1 X78.855 Y44.865 E.00021
; LINE_WIDTH: 0.247762
G2 X78.914 Y44.717 I-1.958 J-.86 E.00266
; LINE_WIDTH: 0.197121
G1 X79.009 Y44.389 E.0043
G1 X78.994 Y44.386 F30000
; LINE_WIDTH: 0.112329
G1 F13854
G3 X78.825 Y45.199 I-18.046 J-3.334 E.0047
G1 X78.994 Y42.719 F30000
; LINE_WIDTH: 0.11226
G1 F13854
G2 X78.93 Y42.392 I-8.066 J1.405 E.00189
G1 X78.907 Y42.446 F30000
; LINE_WIDTH: 0.138808
G1 F13854
G1 X78.834 Y42.353 E.00092
; LINE_WIDTH: 0.112287
G1 X78.761 Y42.261 E.00067
G1 X78.907 Y42.446 F30000
; LINE_WIDTH: 0.165097
G1 F13854
G1 X79.016 Y42.599 E.00187
G1 X76.176 Y40.503 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13854
G1 X74.547 Y40.503 E.05401
G1 X73.772 Y41.278 E.03637
G1 X73.772 Y41.002 E.00918
G1 X74.071 Y40.802 E.01192
G1 X75.089 Y41.82 E.04777
G2 X74.393 Y43.259 I2.488 J2.092 E.05357
G1 X73.455 Y40.726 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114311
G1 F13854
G1 X73.627 Y40.611 E.0012
G1 X73.808 Y40.358 F30000
; LINE_WIDTH: 0.120469
G1 F13854
G1 X73.91 Y40.315 E.0007
G1 X73.995 Y40.185 E.00098
; WIPE_START
G1 F15000
G1 X73.91 Y40.315 E-.44262
G1 X73.808 Y40.358 E-.31738
; WIPE_END
G1 E-.04 F1800
G1 X73.995 Y33.921 Z3.4 F30000
G1 Z3
G1 E.8 F1800
; LINE_WIDTH: 0.120481
G1 F13854
G1 X73.91 Y33.791 E.00098
G1 X73.808 Y33.747 E.0007
G1 X73.627 Y33.495 F30000
; LINE_WIDTH: 0.114321
G1 F13854
G1 X73.455 Y33.38 E.0012
G1 X74.395 Y30.847 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13854
G2 X75.089 Y32.285 I2.501 J-.32 E.0539
G1 X74.071 Y33.304 E.04777
G1 X73.772 Y33.104 E.01193
G1 X73.772 Y32.827 E.00918
G1 X74.547 Y33.603 E.03637
G1 X76.176 Y33.603 E.05401
G1 X78.76 Y31.845 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112352
G1 F13854
G1 X78.834 Y31.752 E.00067
; LINE_WIDTH: 0.138909
G1 X78.907 Y31.66 E.00093
; LINE_WIDTH: 0.165172
G1 X79.016 Y31.507 E.00187
G1 X78.994 Y31.386 F30000
; LINE_WIDTH: 0.112248
G1 F13854
G3 X78.93 Y31.714 I-8.058 J-1.404 E.00189
G1 X78.994 Y29.719 F30000
; LINE_WIDTH: 0.112354
G1 F13854
G2 X78.825 Y28.907 I-18.054 J3.336 E.0047
G1 X78.744 Y29.042 F30000
; LINE_WIDTH: 0.299033
G1 F13854
G3 X78.851 Y29.231 I-2.648 J1.62 E.00454
G1 X78.855 Y29.241 E.00021
; LINE_WIDTH: 0.247772
G3 X78.914 Y29.388 I-1.952 J.858 E.00265
; LINE_WIDTH: 0.197148
G1 X79.009 Y29.717 E.0043
G1 X78.744 Y29.042 F30000
; LINE_WIDTH: 0.33544
G1 F13854
G1 X78.733 Y29.026 E.00044
G2 X78.277 Y28.595 I-1.248 J.864 E.01508
; LINE_WIDTH: 0.29317
G2 X78.139 Y28.523 I-1.04 J1.806 E.00317
; LINE_WIDTH: 0.260963
G1 X78.064 Y28.49 E.00146
; LINE_WIDTH: 0.23587
G1 X77.708 Y28.36 E.00595
G1 X77.664 Y28.378 F30000
; LINE_WIDTH: 0.182383
G1 F13854
G1 X78.567 Y28.621 E.01063
G1 X75.985 Y28.382 F30000
; LINE_WIDTH: 0.127501
G1 F13854
G2 X75.629 Y28.456 I1.431 J7.852 E.00251
G1 X75.669 Y28.493 F30000
; LINE_WIDTH: 0.138784
G1 F13854
G1 X75.578 Y28.568 E.00092
; LINE_WIDTH: 0.112281
G1 X75.487 Y28.643 E.00067
G1 X75.669 Y28.493 F30000
; LINE_WIDTH: 0.169988
G1 F13854
G1 X75.846 Y28.36 E.00229
G1 X72.077 Y28.93 F30000
; LINE_WIDTH: 0.558504
G1 F12219.162
G1 X71.849 Y28.622 E.0161
; LINE_WIDTH: 0.554222
G1 F12321.505
G1 X71.684 Y28.609 E.00693
; LINE_WIDTH: 0.526927
G1 F13016.34
G1 X71.509 Y28.595 E.00693
; LINE_WIDTH: 0.49261
G1 F13854
G1 X71.167 Y28.575 E.01253
; LINE_WIDTH: 0.445516
G1 X70.156 Y28.554 E.0332
G1 X69.467 Y28.575 E.02259
; LINE_WIDTH: 0.493875
G1 X69.125 Y28.596 E.0126
; LINE_WIDTH: 0.527881
G1 F12990.746
G1 X68.96 Y28.609 E.00655
; LINE_WIDTH: 0.555526
G1 F12290.142
G1 X68.795 Y28.622 E.00692
G1 X68.568 Y28.93 E.01599
G1 X65.071 Y28.586 F30000
; LINE_WIDTH: 0.112314
G1 F13854
G1 X64.976 Y28.515 E.00067
; LINE_WIDTH: 0.150434
G1 X64.758 Y28.359 E.00235
G1 X62.988 Y28.381 F30000
; LINE_WIDTH: 0.128453
G1 F13854
G2 X62.629 Y28.455 I1.361 J7.499 E.00256
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.170271
G1 F13854
G1 X62.847 Y28.359 E.00231
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.138796
G1 F13854
G1 X62.578 Y28.568 E.00092
; LINE_WIDTH: 0.112297
G1 X62.487 Y28.643 E.00067
G1 X61.67 Y29.307 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13854
G1 X61.807 Y29.083 E.00806
G1 X62.093 Y28.783 E.01276
G1 X62.002 Y28.666 E.00455
G1 X62.024 Y28.547 E.0037
G1 X60.932 Y28.547 E.03354
G1 X60.888 Y28.886 E.01048
G1 X61.21 Y29.13 E.01241
G1 X61.385 Y29.346 E.00856
G1 X61.566 Y29.255 E.00623
G1 X61.616 Y29.28 E.00173
G1 X61.469 Y29.759 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114504
G1 F13854
G3 X61.559 Y29.936 I-.429 J.329 E.00116
G1 X61.564 Y30.003 E.00039
G1 X61.668 Y31.382 F30000
; LINE_WIDTH: 0.123775
G1 F13854
G1 X61.668 Y31.623 E.00159
G1 X61.758 Y31.662 F30000
; LINE_WIDTH: 0.112279
G1 F13854
G1 X61.827 Y31.758 E.00067
G1 X61.758 Y31.662 F30000
; LINE_WIDTH: 0.146564
G1 F13854
G1 X61.627 Y31.471 E.00196
G1 X64.115 Y32.978 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13854
G2 X65.551 Y32.283 I-.254 J-2.357 E.05398
G1 X66.573 Y33.304 E.04793
G1 X66.372 Y33.603 E.01193
G1 X66.096 Y33.603 E.00916
G1 X66.871 Y32.827 E.03637
G1 X66.871 Y31.199 E.05401
G1 X67.188 Y33.379 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114254
G1 F13854
G1 X67.016 Y33.494 E.0012
G1 X66.764 Y33.747 F30000
; LINE_WIDTH: 0.114376
G1 F13854
G1 X66.65 Y33.915 E.00118
; WIPE_START
G1 F15000
G1 X66.764 Y33.747 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.198 Y35.303 Z3.4 F30000
G1 Z3
G1 E.8 F1800
; LINE_WIDTH: 0.547553
G1 F12484.322
G1 X61.89 Y35.531 E.01575
; LINE_WIDTH: 0.554968
G1 F12303.548
G1 X61.877 Y35.694 E.00681
; LINE_WIDTH: 0.528134
G1 F12983.985
G1 X61.863 Y35.866 E.00683
; LINE_WIDTH: 0.49401
G1 F13854
G1 X61.843 Y36.207 E.01257
; LINE_WIDTH: 0.446821
G1 X61.822 Y37.219 E.03331
G1 X61.843 Y37.907 E.02266
; LINE_WIDTH: 0.495082
G1 X61.864 Y38.249 E.01263
; LINE_WIDTH: 0.52888
G1 F12964.03
G1 X61.877 Y38.412 E.00647
; LINE_WIDTH: 0.549529
G1 F12435.638
G1 X61.89 Y38.575 E.00674
G1 X62.198 Y38.802 E.0158
; WIPE_START
G1 X61.89 Y38.575 E-.53263
G1 X61.877 Y38.412 E-.22737
; WIPE_END
G1 E-.04 F1800
G1 X57.909 Y31.892 Z3.4 F30000
G1 X57.822 Y31.747 Z3.4
G1 Z3
G1 E.8 F1800
; LINE_WIDTH: 0.43172
G1 F13854
G1 X57.822 Y28.747 E.09505
; LINE_WIDTH: 0.470593
G1 X57.855 Y28.586 E.00573
G1 X57.935 Y28.57 E.00287
; LINE_WIDTH: 0.448294
G1 X58.016 Y28.553 E.00272
; LINE_WIDTH: 0.431994
G3 X59.853 Y28.553 I.91 J72.206 E.05824
G1 X60.042 Y28.559 E.00598
; LINE_WIDTH: 0.473328
G3 X60.529 Y28.612 I-.295 J4.924 E.01719
; WIPE_START
G1 F14637.274
G1 X60.042 Y28.559 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X67.649 Y29.178 Z3.4 F30000
G1 X82.966 Y30.426 Z3.4
G1 Z3
G1 E.8 F1800
; LINE_WIDTH: 0.427764
G1 F13854
G3 X82.822 Y30.553 I-.679 J-.627 E.00604
G1 X82.822 Y33.358 E.08798
G1 X82.871 Y38.227 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13854
G1 X82.871 Y39.855 E.05401
G1 X82.327 Y40.399 E.02552
G1 X82.259 Y40.399 E.00228
G3 X82.124 Y40.603 I-.169 J.034 E.00899
G1 X81.547 Y40.603 E.01913
G1 X78.736 Y37.792 E.13186
G2 X78.735 Y36.315 I-9.094 J-.729 E.04903
G1 X81.547 Y33.503 E.13193
G1 X82.124 Y33.503 E.01913
G3 X82.26 Y33.707 I-.034 J.17 E.00902
G1 X82.327 Y33.707 E.00223
G1 X82.871 Y34.251 E.02551
G1 X82.871 Y35.879 E.05401
G1 X82.822 Y40.747 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.429563
G1 F13854
G1 X82.821 Y43.555 E.08847
G2 X82.936 Y43.707 I.79 J-.482 E.00602
; CHANGE_LAYER
; Z_HEIGHT: 3.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X82.821 Y43.555 E-.07245
G1 X82.821 Y41.746 E-.68755
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 16/40
; update layer progress
M73 L16
M991 S0 P15 ;notify layer change
G17
G3 Z3.4 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X70.635 Y41.638
G1 Z3.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13847
G1 X70.384 Y41.653 E.00832
G3 X70.234 Y32.453 I-.055 J-4.6 E.47809
G3 X71.134 Y32.523 I-.037 J6.313 E.02997
G3 X70.886 Y41.62 I-.804 J4.53 E.43415
G1 X70.695 Y41.633 E.00636
G1 X70.62 Y41.252 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.609 Y41.252 E.00036
G3 X70.24 Y32.845 I-.277 J-4.2 E.41194
G3 X70.838 Y32.875 I.077 J4.519 E.01842
G3 X70.838 Y41.231 I-.506 J4.178 E.37512
G1 X70.68 Y41.246 E.00487
; WIPE_START
M204 S10000
G1 X70.609 Y41.252 E-.02721
G1 X70.149 Y41.259 E-.17469
G1 X69.691 Y41.216 E-.17472
G1 X69.241 Y41.122 E-.17471
G1 X69.021 Y41.057 E-.08745
G1 X68.723 Y40.942 E-.12123
; WIPE_END
G1 E-.04 F1800
G1 X67.757 Y33.371 Z3.6 F30000
G1 X67.267 Y29.532 Z3.6
G1 Z3.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13847
G1 X68.24 Y29.224 E.03384
G3 X70.16 Y28.952 I2.225 J8.804 E.06444
G3 X73.424 Y29.547 I.103 J8.691 E.11074
G1 X73.424 Y33.113 E.11828
G1 X72.35 Y32.595 E.03956
G2 X68.625 Y32.46 I-2.027 J4.467 E.12682
G1 X68.496 Y32.508 E.00458
G2 X67.22 Y33.113 I6.101 J14.531 E.04686
G1 X67.22 Y29.557 E.11795
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.813 J7.836 E.08027
G3 X73.032 Y29.83 I.131 J7.915 E.08977
G1 X73.032 Y32.488 E.08168
G2 X71.473 Y31.891 I-3.081 J5.708 E.05143
G2 X67.612 Y32.488 I-1.138 J5.42 E.1227
G1 X67.612 Y29.89 E.07983
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.29781
G1 X68.942 Y29.467 E-.23426
G1 X69.536 Y29.384 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X65.567 Y31.721 Z3.6 F30000
G1 Z3.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13847
G1 X65.362 Y31.994 E.01134
G3 X63.79 Y28.452 I-1.531 J-1.44 E.27454
G3 X64.237 Y28.492 I.027 J2.262 E.01492
G3 X65.607 Y31.677 I-.407 J2.062 E.13526
G1 X65.223 Y31.526 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.074 Y31.725 E.00764
G3 X63.799 Y28.844 I-1.245 J-1.171 E.20688
G3 X64.16 Y28.876 I.018 J1.846 E.01116
G3 X65.264 Y31.482 I-.331 J1.677 E.10243
; WIPE_START
M204 S10000
G1 X65.074 Y31.725 E-.11714
G1 X64.845 Y31.923 E-.11502
G1 X64.588 Y32.082 E-.11486
G1 X64.307 Y32.193 E-.11485
G1 X64.01 Y32.253 E-.11492
G1 X63.708 Y32.259 E-.11488
G1 X63.53 Y32.232 E-.06834
; WIPE_END
G1 E-.04 F1800
G1 X62.826 Y39.831 Z3.6 F30000
G1 X62.8 Y40.107 Z3.6
G1 Z3.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13847
G1 X62.492 Y39.135 E.03384
G3 X62.33 Y38.376 I9.25 J-2.374 E.02574
G1 X62.299 Y38.183 E.00649
G3 X62.816 Y33.951 I8.624 J-1.094 E.14289
G1 X66.381 Y33.951 E.11828
G1 X65.863 Y35.025 E.03955
G2 X65.777 Y38.879 I4.52 J2.03 E.13134
G2 X66.381 Y40.155 I14.54 J-6.105 E.04686
G1 X62.825 Y40.155 E.11795
G1 X63.099 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.392 J-2.71 E.17002
G1 X65.757 Y34.343 E.08168
G2 X65.16 Y38.204 I4.811 J2.721 E.12271
G2 X65.757 Y39.763 I6.306 J-1.522 E.05143
G1 X63.159 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X62.87 Y39.034 E-.29781
G1 X62.736 Y38.433 E-.23425
G1 X62.652 Y37.839 E-.22795
; WIPE_END
G1 E-.04 F1800
G1 X65.921 Y43.49 Z3.6 F30000
G1 Z3.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13847
G1 X65.914 Y43.832 E.01134
G3 X63.79 Y41.452 I-2.083 J-.279 E.31783
G3 X64.237 Y41.492 I.027 J2.26 E.01492
G3 X65.929 Y43.432 I-.407 J2.062 E.09188
G1 X65.527 Y43.557 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.523 Y43.78 E.00686
G3 X63.799 Y41.844 I-1.694 J-.227 E.23954
G3 X64.16 Y41.876 I.018 J1.843 E.01116
G3 X65.537 Y43.477 I-.331 J1.677 E.06992
G1 X65.534 Y43.497 E.00063
; WIPE_START
M204 S10000
G1 X65.523 Y43.78 E-.10754
G1 X65.49 Y43.928 E-.05772
G1 X65.398 Y44.216 E-.11484
G1 X65.257 Y44.483 E-.1149
G1 X65.07 Y44.721 E-.11485
G1 X64.845 Y44.923 E-.11485
G1 X64.588 Y45.082 E-.11486
G1 X64.538 Y45.102 E-.02044
; WIPE_END
G1 E-.04 F1800
G1 X72.087 Y43.976 Z3.6 F30000
G1 X74.722 Y43.583 Z3.6
G1 Z3.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13847
G1 X74.729 Y43.553 E.00104
G3 X76.79 Y41.452 I2.102 J.001 E.10813
G3 X77.237 Y41.492 I.027 J2.26 E.01492
G3 X74.762 Y43.921 I-.407 J2.062 E.3027
G1 X74.729 Y43.643 E.0093
G1 X75.117 Y43.611 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.123 Y43.553 E.00181
G3 X76.799 Y41.844 I1.707 J-.002 E.0815
G3 X77.16 Y41.876 I.018 J1.843 E.01116
G3 X75.149 Y43.852 I-.33 J1.674 E.22761
G1 X75.125 Y43.671 E.00562
; WIPE_START
M204 S10000
G1 X75.123 Y43.553 E-.04484
G1 X75.138 Y43.252 E-.11459
G1 X75.241 Y42.904 E-.13775
G1 X75.429 Y42.56 E-.14907
G1 X75.626 Y42.33 E-.11486
G1 X75.86 Y42.139 E-.11489
G1 X76.053 Y42.031 E-.084
; WIPE_END
G1 E-.04 F1800
G1 X68.472 Y41.14 Z3.6 F30000
G1 X67.22 Y40.993 Z3.6
G1 Z3.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13847
G1 X68.294 Y41.511 E.03956
G2 X72.474 Y41.451 I2.026 J-4.504 E.1432
G1 X73.424 Y40.993 E.03498
G1 X73.424 Y44.559 E.11828
G3 X71.645 Y45.045 I-3.394 J-8.926 E.06126
G1 X71.452 Y45.076 E.00649
G3 X67.22 Y44.559 I-1.094 J-8.623 E.14289
G1 X67.22 Y41.053 E.11629
G1 X67.612 Y41.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X68.131 Y41.868 E.01773
G2 X72.644 Y41.804 I2.188 J-4.865 E.14319
G1 X73.032 Y41.617 E.01322
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.392 E.17002
G1 X67.612 Y41.677 E.07983
; WIPE_START
M204 S10000
G1 X68.131 Y41.868 E-.21031
G1 X68.798 Y42.119 E-.27085
G1 X69.259 Y42.235 E-.18051
G1 X69.515 Y42.276 E-.09832
; WIPE_END
G1 E-.04 F1800
G1 X74.262 Y40.155 Z3.6 F30000
G1 Z3.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13847
G1 X74.78 Y39.081 E.03955
G2 X74.895 Y35.304 I-4.467 J-2.027 E.12867
G1 X74.866 Y35.227 E.00273
G2 X74.262 Y33.951 I-14.533 J6.102 E.04686
G1 X77.828 Y33.951 E.11828
G3 X78.313 Y35.73 I-8.926 J3.394 E.06126
G1 X78.345 Y35.923 E.00649
G3 X77.827 Y40.155 I-8.623 J1.094 E.14289
G1 X74.322 Y40.155 E.11629
G1 X74.886 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X75.483 Y38.204 I-5.709 J-3.081 E.05143
G2 X74.886 Y34.343 I-5.42 J-1.138 E.1227
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.392 J2.71 E.17002
G1 X74.946 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X75.23 Y39.025 E-.30059
G1 X75.387 Y38.576 E-.18058
G1 X75.483 Y38.204 E-.14601
G1 X75.483 Y38.204 E0
G1 X75.542 Y37.86 E-.13282
; WIPE_END
G1 E-.04 F1800
G1 X78.723 Y30.922 Z3.6 F30000
G1 X78.921 Y30.49 Z3.6
G1 Z3.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13847
G1 X78.914 Y30.832 E.01135
G3 X76.79 Y28.452 I-2.083 J-.279 E.3179
G3 X77.237 Y28.492 I.027 J2.262 E.01492
G3 X78.929 Y30.432 I-.407 J2.062 E.09189
G1 X78.528 Y30.52 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.521 Y30.78 E.00799
G3 X76.799 Y28.844 I-1.691 J-.229 E.23913
G3 X77.16 Y28.876 I.018 J1.846 E.01116
G3 X78.534 Y30.461 I-.33 J1.674 E.06938
; WIPE_START
M204 S10000
G1 X78.521 Y30.78 E-.12143
G1 X78.45 Y31.074 E-.11499
G1 X78.398 Y31.216 E-.05751
G1 X78.257 Y31.483 E-.11489
G1 X78.07 Y31.721 E-.11485
G1 X77.845 Y31.923 E-.11485
G1 X77.588 Y32.082 E-.11486
G1 X77.572 Y32.088 E-.00662
; WIPE_END
G1 E-.04 F1800
G1 X71.246 Y36.359 Z3.6 F30000
G1 X58.22 Y45.155 Z3.6
G1 Z3.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13847
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.036 J-1.622 E.08216
G1 X61.424 Y30.537 E.43229
G2 X59.837 Y28.951 I-1.606 J.019 E.08238
G1 X58.22 Y28.951 E.05367
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12591
G1 X77.868 Y28.157 E.67818
G3 X79.22 Y29.564 I-.048 J1.398 E.07162
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.944 Y30.175 I.191 J1.792 E.01734
G3 X83.22 Y30.569 I-.127 J.382 E.01707
G1 X83.22 Y43.537 E.43019
G3 X82.806 Y43.951 I-.402 J.012 E.02174
G1 X82.424 Y43.951 E.01268
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.11911
M73 P66 R5
G3 X77.81 Y45.951 I-1.408 J.001 E.07345
G1 X57.424 Y45.951 E.67626
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.021 J-1.226 E.05786
G1 X61.032 Y30.547 E.39979
G2 X59.827 Y29.343 I-1.213 J.009 E.05802
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X77.875 Y27.765 E.64047
G3 X79.612 Y29.557 I-.055 J1.79 E.08481
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.904 Y29.767 I.392 J8.338 E.02682
G3 X83.612 Y30.558 I-.085 J.788 E.03573
G1 X83.612 Y43.547 E.39911
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.0985
G3 X77.817 Y46.343 I-1.803 J-.008 E.08649
G1 X57.032 Y46.343 E.63869
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46247
G1 X60.073 Y44.737 E-.09404
G1 X60.314 Y44.659 E-.09614
G1 X60.533 Y44.532 E-.09613
G1 X60.556 Y44.513 E-.01122
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z3.6 F30000
G1 Z3.2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.43172
G1 F13847
G1 X57.822 Y42.358 E.09505
G1 X57.822 Y45.358 F30000
; LINE_WIDTH: 0.470633
G1 F13847
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432212
G2 X59.853 Y45.553 I.913 J-71.998 E.05828
G1 X60.042 Y45.547 E.00598
; LINE_WIDTH: 0.47356
G2 X60.528 Y45.494 I-.291 J-4.893 E.01717
G1 X61.675 Y44.797 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13847
G1 X61.551 Y44.849 E.00415
G1 X61.388 Y44.761 E.00567
G1 X61.141 Y45.048 E.01163
G1 X60.887 Y45.221 E.00943
G1 X60.932 Y45.559 E.01048
G1 X62.02 Y45.559 E.03343
G1 X61.996 Y45.434 E.00391
G3 X62.089 Y45.319 I.466 J.283 E.00456
G1 X61.782 Y44.988 E.0139
G1 X61.704 Y44.849 E.00488
G1 X61.469 Y44.346 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.1145
G1 F13847
G2 X61.559 Y44.17 I-.432 J-.33 E.00116
G1 X61.564 Y44.102 E.0004
G1 X61.627 Y42.635 F30000
; LINE_WIDTH: 0.14648
G1 F13847
G1 X61.758 Y42.444 E.00196
; LINE_WIDTH: 0.112305
G1 X61.827 Y42.348 E.00067
G1 X64.116 Y41.12 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13847
G3 X65.55 Y41.825 I-.34 J2.502 E.0539
G1 X66.573 Y40.801 E.048
G1 X66.372 Y40.503 E.01193
G1 X66.096 Y40.503 E.00915
G1 X66.871 Y41.278 E.03637
G1 X66.871 Y42.907 E.05401
G1 X67.188 Y40.726 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114255
G1 F13847
G1 X67.016 Y40.612 E.0012
G1 X66.763 Y40.358 F30000
; LINE_WIDTH: 0.114475
G1 F13847
G1 X66.65 Y40.19 E.00118
; WIPE_START
G1 F15000
G1 X66.763 Y40.358 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.198 Y38.802 Z3.6 F30000
G1 Z3.2
G1 E.8 F1800
; LINE_WIDTH: 0.54978
G1 F12429.476
G1 X61.89 Y38.575 E.01581
G1 X61.877 Y38.412 E.00675
; LINE_WIDTH: 0.528875
G1 F12964.164
G1 X61.864 Y38.249 E.00647
; LINE_WIDTH: 0.495081
G1 F13847
G1 X61.843 Y37.907 E.01263
; LINE_WIDTH: 0.446821
G1 X61.822 Y37.219 E.02266
G1 X61.843 Y36.207 E.03331
; LINE_WIDTH: 0.49401
G1 X61.863 Y35.866 E.01257
; LINE_WIDTH: 0.528134
G1 F12983.985
G1 X61.877 Y35.694 E.00683
; LINE_WIDTH: 0.554968
G1 F12303.548
G1 X61.89 Y35.531 E.00681
; LINE_WIDTH: 0.547546
G1 F12484.494
G1 X62.198 Y35.303 E.01574
G1 X61.828 Y31.758 F30000
; LINE_WIDTH: 0.112332
G1 F13847
G1 X61.759 Y31.663 E.00067
; LINE_WIDTH: 0.146604
G1 X61.627 Y31.471 E.00196
G1 X61.564 Y30.003 F30000
; LINE_WIDTH: 0.114477
G1 F13847
G1 X61.559 Y29.936 E.00039
G2 X61.469 Y29.759 I-.52 J.153 E.00116
G1 X61.669 Y29.307 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13847
G1 X61.807 Y29.083 E.00807
G1 X62.093 Y28.783 E.01276
G1 X62.002 Y28.666 E.00457
G1 X62.023 Y28.548 E.00369
G1 X60.933 Y28.547 E.03352
G1 X60.889 Y28.876 E.01018
G1 X61.291 Y29.203 E.01592
G1 X61.395 Y29.34 E.00529
G1 X61.566 Y29.255 E.00585
G1 X61.616 Y29.28 E.00173
G1 X62.487 Y28.643 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112292
G1 F13847
G1 X62.578 Y28.568 E.00067
; LINE_WIDTH: 0.138806
G1 X62.669 Y28.493 E.00092
; LINE_WIDTH: 0.17029
G1 X62.847 Y28.359 E.00231
G1 X62.988 Y28.381 F30000
; LINE_WIDTH: 0.12835
G1 F13847
G2 X62.629 Y28.455 I1.481 J8.128 E.00255
G1 X60.529 Y28.612 F30000
; LINE_WIDTH: 0.473305
G1 F13847
G2 X60.042 Y28.559 I-.779 J4.844 E.01719
; LINE_WIDTH: 0.431981
G1 X59.853 Y28.553 E.00598
G2 X58.016 Y28.553 I-.928 J72.237 E.05824
; LINE_WIDTH: 0.448293
G1 X57.935 Y28.57 E.00272
; LINE_WIDTH: 0.470592
G1 X57.855 Y28.586 E.00287
G1 X57.822 Y28.747 E.00573
; LINE_WIDTH: 0.43172
G1 X57.822 Y31.747 E.09505
; WIPE_START
G1 F15000
G1 X57.822 Y29.747 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X64.758 Y28.359 Z3.6 F30000
G1 Z3.2
G1 E.8 F1800
; LINE_WIDTH: 0.150473
G1 F13847
G1 X64.976 Y28.515 E.00235
; LINE_WIDTH: 0.112291
G1 X65.071 Y28.586 E.00067
G1 X66.871 Y31.199 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13847
G1 X66.871 Y32.827 E.05401
G1 X66.096 Y33.603 E.03637
G1 X66.372 Y33.603 E.00916
G1 X66.573 Y33.304 E.01193
G1 X65.551 Y32.283 E.04793
G3 X64.115 Y32.978 I-1.741 J-1.765 E.05389
G1 X66.65 Y33.915 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.11439
G1 F13847
G1 X66.764 Y33.747 E.00118
G1 X67.016 Y33.494 F30000
; LINE_WIDTH: 0.114263
G1 F13847
G1 X67.188 Y33.379 E.0012
; WIPE_START
G1 F15000
G1 X67.016 Y33.494 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.567 Y28.93 Z3.6 F30000
G1 Z3.2
G1 E.8 F1800
; LINE_WIDTH: 0.555874
G1 F12281.8
G1 X68.794 Y28.622 E.01599
G1 X68.96 Y28.609 E.00693
; LINE_WIDTH: 0.527813
G1 F12992.563
G1 X69.125 Y28.596 E.00655
; LINE_WIDTH: 0.493799
G1 F13847
G1 X69.467 Y28.575 E.0126
; LINE_WIDTH: 0.44543
G1 X70.156 Y28.554 E.02258
G1 X71.167 Y28.575 E.03319
; LINE_WIDTH: 0.492508
G1 X71.509 Y28.595 E.01253
; LINE_WIDTH: 0.526835
G1 F13018.836
G1 X71.684 Y28.609 E.00693
; LINE_WIDTH: 0.55412
G1 F12323.947
G1 X71.849 Y28.622 E.00693
; LINE_WIDTH: 0.558844
G1 F12211.114
G1 X72.078 Y28.931 E.01613
G1 X75.486 Y28.643 F30000
; LINE_WIDTH: 0.112289
G1 F13847
G1 X75.578 Y28.568 E.00067
; LINE_WIDTH: 0.138824
G1 X75.669 Y28.493 E.00092
; LINE_WIDTH: 0.170008
G1 X75.845 Y28.36 E.00229
G1 X75.985 Y28.382 F30000
; LINE_WIDTH: 0.12733
G1 F13847
G2 X75.629 Y28.455 I1.562 J8.539 E.0025
G1 X77.665 Y28.373 F30000
; LINE_WIDTH: 0.177305
G1 F13847
G3 X78.572 Y28.625 I-5.275 J20.793 E.0103
G1 X78.277 Y28.595 F30000
; LINE_WIDTH: 0.335436
G1 F13847
G3 X78.733 Y29.026 I-.791 J1.295 E.01508
G1 X78.744 Y29.042 E.00044
; LINE_WIDTH: 0.299042
G3 X78.851 Y29.231 I-2.633 J1.611 E.00454
G1 X78.855 Y29.24 E.00021
; LINE_WIDTH: 0.247769
G3 X78.914 Y29.388 I-1.948 J.856 E.00266
; LINE_WIDTH: 0.197169
G1 X79.009 Y29.717 E.0043
G1 X78.994 Y29.719 F30000
; LINE_WIDTH: 0.112353
G1 F13847
G2 X78.825 Y28.907 I-18.052 J3.335 E.0047
G1 X78.277 Y28.595 F30000
; LINE_WIDTH: 0.293122
G1 F13847
G2 X78.139 Y28.523 I-1.032 J1.792 E.00317
; LINE_WIDTH: 0.260961
G1 X78.064 Y28.49 E.00146
; LINE_WIDTH: 0.236029
G1 X77.709 Y28.361 E.00595
G1 X78.994 Y31.386 F30000
; LINE_WIDTH: 0.112267
G1 F13847
G3 X78.93 Y31.714 I-8.068 J-1.406 E.00189
G1 X78.907 Y31.66 F30000
; LINE_WIDTH: 0.138841
G1 F13847
G1 X78.834 Y31.753 E.00092
; LINE_WIDTH: 0.112312
G1 X78.76 Y31.845 E.00067
G1 X78.907 Y31.66 F30000
; LINE_WIDTH: 0.165133
G1 F13847
G1 X79.016 Y31.507 E.00187
G1 X76.176 Y33.603 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13847
G1 X74.547 Y33.603 E.05401
G1 X73.772 Y32.827 E.03637
G1 X73.772 Y33.104 E.00918
G1 X74.071 Y33.304 E.01192
G1 X75.089 Y32.285 E.04777
G3 X74.395 Y30.847 I2.041 J-1.871 E.05374
G1 X73.455 Y33.38 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114318
G1 F13847
G1 X73.627 Y33.495 E.0012
G1 X73.808 Y33.748 F30000
; LINE_WIDTH: 0.120446
G1 F13847
G1 X73.91 Y33.791 E.0007
G1 X73.995 Y33.921 E.00098
; WIPE_START
G1 F15000
G1 X73.91 Y33.791 E-.44321
G1 X73.808 Y33.748 E-.31679
; WIPE_END
G1 E-.04 F1800
G1 X73.995 Y40.185 Z3.6 F30000
G1 Z3.2
G1 E.8 F1800
; LINE_WIDTH: 0.120379
G1 F13847
G1 X73.91 Y40.315 E.00098
G1 X73.81 Y40.356 E.00069
G1 X73.627 Y40.611 F30000
; LINE_WIDTH: 0.11433
G1 F13847
G1 X73.455 Y40.726 E.0012
G1 X74.393 Y43.259 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13847
G3 X75.089 Y41.82 I3.184 J.654 E.05357
G1 X74.071 Y40.802 E.04777
G1 X73.772 Y41.002 E.01193
G1 X73.772 Y41.278 E.00918
G1 X74.547 Y40.503 E.03637
G1 X76.176 Y40.503 E.05401
G1 X78.761 Y42.261 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112276
G1 F13847
G1 X78.834 Y42.353 E.00067
; LINE_WIDTH: 0.138752
G1 X78.907 Y42.446 E.00092
; LINE_WIDTH: 0.165039
G1 X79.016 Y42.599 E.00187
G1 X78.994 Y42.719 F30000
; LINE_WIDTH: 0.112258
G1 F13847
G2 X78.93 Y42.392 I-8.294 J1.446 E.00188
G1 X78.994 Y44.386 F30000
; LINE_WIDTH: 0.11235
G1 F13847
G3 X78.825 Y45.199 I-18.052 J-3.335 E.0047
G1 X78.744 Y45.064 F30000
; LINE_WIDTH: 0.299053
G1 F13847
G2 X78.851 Y44.875 I-2.623 J-1.605 E.00454
G1 X78.855 Y44.865 E.00021
; LINE_WIDTH: 0.247769
G2 X78.914 Y44.717 I-1.952 J-.858 E.00266
; LINE_WIDTH: 0.197171
G1 X79.009 Y44.389 E.0043
G1 X78.744 Y45.064 F30000
; LINE_WIDTH: 0.335435
G1 F13847
G1 X78.733 Y45.079 E.00045
G3 X78.277 Y45.511 I-1.248 J-.864 E.01508
; LINE_WIDTH: 0.293178
G3 X78.14 Y45.583 I-1.04 J-1.808 E.00317
; LINE_WIDTH: 0.261004
G1 X78.064 Y45.616 E.00146
; LINE_WIDTH: 0.235884
G1 X77.705 Y45.747 E.00602
G1 X77.66 Y45.731 F30000
; LINE_WIDTH: 0.183546
G1 F13847
G2 X78.551 Y45.497 I-4.864 J-20.352 E.01056
G1 X75.99 Y45.725 F30000
; LINE_WIDTH: 0.128845
G1 F13847
G3 X75.63 Y45.651 I1.465 J-8.048 E.00257
G1 X75.669 Y45.613 F30000
; LINE_WIDTH: 0.138523
G1 F13847
G1 X75.59 Y45.548 E.0008
; LINE_WIDTH: 0.108039
G1 X75.487 Y45.463 E.00071
G1 X75.669 Y45.613 F30000
; LINE_WIDTH: 0.170398
G1 F13847
G1 X75.848 Y45.747 E.00232
G1 X72.071 Y45.176 F30000
; LINE_WIDTH: 0.547553
G1 F12484.317
G1 X71.844 Y45.485 E.01575
; LINE_WIDTH: 0.554974
G1 F12303.407
G1 X71.681 Y45.498 E.00682
; LINE_WIDTH: 0.528131
G1 F12984.055
G1 X71.509 Y45.511 E.00683
; LINE_WIDTH: 0.493997
G1 F13847
G1 X71.167 Y45.532 E.01257
; LINE_WIDTH: 0.446821
G1 X70.156 Y45.552 E.03331
G1 X69.467 Y45.531 E.02266
; LINE_WIDTH: 0.495095
G1 X69.125 Y45.511 E.01263
; LINE_WIDTH: 0.528885
G1 F12963.904
G1 X68.962 Y45.498 E.00647
; LINE_WIDTH: 0.54988
G1 F12427.034
G1 X68.799 Y45.485 E.00675
G1 X68.572 Y45.177 E.01582
G1 X65.071 Y45.52 F30000
; LINE_WIDTH: 0.112337
G1 F13847
G1 X64.976 Y45.591 E.00067
; LINE_WIDTH: 0.150599
G1 X64.757 Y45.747 E.00236
G1 X62.99 Y45.725 F30000
; LINE_WIDTH: 0.128845
G1 F13847
G3 X62.63 Y45.651 I1.464 J-8.04 E.00257
G1 X62.669 Y45.613 F30000
; LINE_WIDTH: 0.138523
G1 F13847
G1 X62.59 Y45.548 E.0008
; LINE_WIDTH: 0.10804
G1 X62.487 Y45.463 E.00071
G1 X62.669 Y45.613 F30000
; LINE_WIDTH: 0.170398
G1 F13847
G1 X62.848 Y45.747 E.00232
; WIPE_START
G1 F15000
G1 X62.669 Y45.613 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X70.262 Y44.837 Z3.6 F30000
G1 X82.82 Y43.552 Z3.6
G1 Z3.2
G1 E.8 F1800
; LINE_WIDTH: 0.431707
G1 F13847
G1 X82.822 Y40.747 E.08885
G1 X82.82 Y43.552 F30000
; LINE_WIDTH: 0.40903
G1 F13847
G1 X82.899 Y43.609 E.0029
; LINE_WIDTH: 0.370027
G1 X82.977 Y43.666 E.00259
G1 X82.871 Y35.879 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13847
G1 X82.871 Y34.251 E.05401
G1 X82.327 Y33.707 E.02551
G1 X82.259 Y33.707 E.00227
G2 X82.124 Y33.503 I-.17 J-.034 E.009
G1 X81.547 Y33.503 E.01913
G1 X78.736 Y36.314 E.13186
G3 X78.736 Y37.792 I-8.012 J.739 E.04909
G1 X81.547 Y40.603 E.13186
G1 X82.124 Y40.603 E.01913
G2 X82.258 Y40.399 I-.035 J-.169 E.00897
G1 X82.327 Y40.399 E.00231
G1 X82.871 Y39.855 E.02552
G1 X82.871 Y38.227 E.05401
G1 X82.822 Y33.358 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.430339
G1 F13847
G1 X82.82 Y30.554 E.08854
G1 X82.982 Y30.449 E.00609
; CHANGE_LAYER
; Z_HEIGHT: 3.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X82.82 Y30.554 E-.07328
G1 X82.821 Y32.361 E-.68672
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 17/40
; update layer progress
M73 L17
M991 S0 P16 ;notify layer change
G17
G3 Z3.6 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X70.635 Y41.638
G1 Z3.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14061
G1 X70.384 Y41.654 E.00832
G3 X70.24 Y32.453 I-.054 J-4.601 E.47827
G3 X71.134 Y32.523 I-.045 J6.334 E.02979
G3 X70.886 Y41.62 I-.804 J4.53 E.43418
G1 X70.695 Y41.633 E.00636
G1 X70.637 Y41.25 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.609 Y41.254 E.00088
G3 X70.245 Y32.845 I-.276 J-4.2 E.41215
G3 X70.838 Y32.875 I.072 J4.515 E.01825
G3 X70.838 Y41.232 I-.505 J4.179 E.3752
G1 X70.697 Y41.245 E.00435
; WIPE_START
M204 S10000
G1 X70.609 Y41.254 E-.03368
G1 X70.149 Y41.259 E-.17471
G1 X69.691 Y41.216 E-.17472
G1 X69.241 Y41.122 E-.17471
G1 X69.021 Y41.057 E-.08744
G1 X68.739 Y40.948 E-.11473
; WIPE_END
G1 E-.04 F1800
G1 X67.763 Y33.378 Z3.8 F30000
G1 X67.267 Y29.532 Z3.8
G1 Z3.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14061
G1 X68.24 Y29.224 E.03384
G3 X70.16 Y28.952 I2.225 J8.804 E.06444
G3 X73.424 Y29.547 I.06 J8.926 E.1107
G1 X73.424 Y33.113 E.11828
G1 X72.35 Y32.595 E.03955
G2 X68.496 Y32.508 I-2.028 J4.474 E.1314
G2 X67.22 Y33.113 I6.112 J14.555 E.04686
G1 X67.22 Y29.557 E.11795
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.813 J7.836 E.08027
G3 X73.032 Y29.83 I.081 J8.208 E.08974
G1 X73.032 Y32.488 E.08168
G2 X71.845 Y31.987 I-3.169 J5.846 E.03965
G2 X67.612 Y32.488 I-1.518 J5.307 E.13447
G1 X67.612 Y29.89 E.07983
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.29781
G1 X68.942 Y29.467 E-.23426
G1 X69.536 Y29.384 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X65.567 Y31.721 Z3.8 F30000
G1 Z3.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14061
G1 X65.361 Y31.993 E.01134
G3 X63.787 Y28.453 I-1.53 J-1.44 E.27436
G3 X64.238 Y28.492 I.031 J2.258 E.01503
G3 X65.607 Y31.677 I-.406 J2.062 E.13524
G1 X65.219 Y31.531 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.074 Y31.725 E.00744
G3 X63.795 Y28.845 I-1.245 J-1.171 E.20677
G3 X64.16 Y28.876 I.022 J1.84 E.01126
G3 X65.261 Y31.486 I-.331 J1.677 E.10259
G1 X65.26 Y31.487 E.00004
; WIPE_START
M204 S10000
G1 X65.074 Y31.725 E-.11464
G1 X64.845 Y31.923 E-.11503
G1 X64.588 Y32.082 E-.1149
G1 X64.307 Y32.193 E-.11484
G1 X64.01 Y32.253 E-.11491
G1 X63.708 Y32.259 E-.11488
G1 X63.524 Y32.231 E-.0708
; WIPE_END
G1 E-.04 F1800
G1 X62.826 Y39.831 Z3.8 F30000
G1 X62.8 Y40.107 Z3.8
G1 Z3.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14061
G1 X62.492 Y39.135 E.03384
G3 X62.299 Y38.183 I9.255 J-2.376 E.03223
G3 X62.816 Y33.951 I8.624 J-1.094 E.1429
G1 X66.381 Y33.951 E.11828
G1 X65.864 Y35.025 E.03955
G2 X65.777 Y38.879 I4.473 J2.029 E.1314
G2 X66.381 Y40.155 I14.529 J-6.099 E.04686
G1 X62.825 Y40.155 E.11795
G1 X63.099 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.392 J-2.71 E.17002
G1 X65.757 Y34.343 E.08168
G2 X65.256 Y35.53 I5.817 J3.157 E.03965
G2 X65.757 Y39.763 I5.308 J1.518 E.13447
G1 X63.159 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X62.87 Y39.034 E-.2978
G1 X62.736 Y38.433 E-.23427
G1 X62.652 Y37.839 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X65.921 Y43.49 Z3.8 F30000
G1 Z3.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14061
G1 X65.914 Y43.832 E.01134
G3 X63.787 Y41.453 I-2.083 J-.279 E.31772
G3 X64.238 Y41.492 I.031 J2.256 E.01503
G3 X65.929 Y43.432 I-.406 J2.062 E.09189
G1 X65.527 Y43.55 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.523 Y43.78 E.00706
M73 P66 R4
G3 X63.795 Y41.845 I-1.694 J-.227 E.23944
G3 X64.16 Y41.876 I.023 J1.838 E.01126
G3 X65.537 Y43.477 I-.331 J1.677 E.06992
G1 X65.535 Y43.491 E.00043
; WIPE_START
M204 S10000
G1 X65.523 Y43.78 E-.10997
G1 X65.49 Y43.928 E-.05772
G1 X65.398 Y44.216 E-.11484
G1 X65.257 Y44.483 E-.11486
G1 X65.07 Y44.721 E-.11485
G1 X64.845 Y44.923 E-.11487
G1 X64.588 Y45.082 E-.1149
G1 X64.544 Y45.099 E-.018
; WIPE_END
G1 E-.04 F1800
G1 X67.22 Y40.993 Z3.8 F30000
G1 Z3.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14061
G1 X68.293 Y41.511 E.03955
G2 X72.147 Y41.598 I2.03 J-4.52 E.13134
G2 X73.424 Y40.993 I-6.112 J-14.556 E.04686
G1 X73.424 Y44.559 E.11828
G3 X71.452 Y45.076 I-3.395 J-8.931 E.06775
G3 X67.22 Y44.559 I-1.094 J-8.623 E.1429
G1 X67.22 Y41.053 E.11629
G1 X67.612 Y41.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X68.798 Y42.119 I3.157 J-5.817 E.03964
G2 X73.032 Y41.617 I1.518 J-5.308 E.13448
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.317 E.17009
G1 X67.612 Y41.677 E.07984
; WIPE_START
M204 S10000
G1 X68.35 Y41.962 E-.30056
G1 X68.798 Y42.119 E-.18056
G1 X69.493 Y42.278 E-.27081
G1 X69.514 Y42.28 E-.00806
; WIPE_END
G1 E-.04 F1800
G1 X74.722 Y43.583 Z3.8 F30000
G1 Z3.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14061
G1 X74.729 Y43.553 E.00104
G3 X76.787 Y41.453 I2.102 J.001 E.10801
G3 X77.237 Y41.492 I.031 J2.255 E.01503
G3 X74.762 Y43.921 I-.406 J2.062 E.3027
G1 X74.729 Y43.643 E.0093
G1 X75.116 Y43.607 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.12 Y43.553 E.00168
G3 X76.795 Y41.845 I1.709 J.001 E.08144
G3 X77.16 Y41.876 I.023 J1.838 E.01126
G3 X75.146 Y43.852 I-.331 J1.677 E.22806
G1 X75.124 Y43.667 E.00574
; WIPE_START
M204 S10000
G1 X75.12 Y43.553 E-.04338
G1 X75.138 Y43.252 E-.11466
G1 X75.217 Y42.96 E-.11484
G1 X75.276 Y42.821 E-.05751
G1 X75.429 Y42.56 E-.11484
G1 X75.626 Y42.33 E-.11491
G1 X75.86 Y42.139 E-.11488
G1 X76.055 Y42.03 E-.08499
; WIPE_END
G1 E-.04 F1800
G1 X74.262 Y40.155 Z3.8 F30000
G1 Z3.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14061
G1 X74.78 Y39.081 E.03955
G2 X74.866 Y35.227 I-4.474 J-2.029 E.1314
G2 X74.262 Y33.951 I-14.555 J6.112 E.04686
G1 X77.828 Y33.951 E.11828
G3 X78.345 Y35.923 I-8.931 J3.395 E.06775
G3 X77.827 Y40.155 I-8.623 J1.094 E.1429
G1 X74.322 Y40.155 E.11629
G1 X74.886 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X75.388 Y38.576 I-5.845 J-3.169 E.03965
G2 X74.886 Y34.343 I-5.307 J-1.518 E.13447
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.317 J2.71 E.17009
G1 X74.946 Y39.763 E.07984
; WIPE_START
M204 S10000
G1 X75.23 Y39.025 E-.30053
M73 P67 R4
G1 X75.388 Y38.576 E-.18072
G1 X75.546 Y37.882 E-.27065
G1 X75.549 Y37.86 E-.0081
; WIPE_END
G1 E-.04 F1800
G1 X78.724 Y30.92 Z3.8 F30000
G1 X78.921 Y30.49 Z3.8
G1 Z3.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14061
G1 X78.914 Y30.832 E.01135
G3 X76.787 Y28.453 I-2.083 J-.279 E.31779
G3 X77.237 Y28.492 I.031 J2.258 E.01503
G3 X78.929 Y30.432 I-.406 J2.062 E.0919
G1 X78.528 Y30.521 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.524 Y30.78 E.00795
G3 X76.795 Y28.845 I-1.694 J-.227 E.23949
G3 X77.16 Y28.876 I.022 J1.84 E.01126
G3 X78.536 Y30.462 I-.331 J1.677 E.06948
; WIPE_START
M204 S10000
G1 X78.524 Y30.78 E-.12088
G1 X78.45 Y31.074 E-.11511
G1 X78.398 Y31.216 E-.0575
G1 X78.257 Y31.483 E-.11486
G1 X78.07 Y31.721 E-.11485
G1 X77.845 Y31.923 E-.11487
G1 X77.588 Y32.082 E-.1149
G1 X77.571 Y32.089 E-.00704
; WIPE_END
G1 E-.04 F1800
G1 X71.245 Y36.36 Z3.8 F30000
G1 X58.22 Y45.155 Z3.8
G1 Z3.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14061
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.019 J-1.606 E.08238
G1 X61.424 Y30.537 E.43229
G2 X59.837 Y28.951 I-1.622 J.036 E.08216
G1 X58.22 Y28.951 E.05367
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12591
G1 X77.872 Y28.157 E.6783
G3 X79.22 Y29.564 I-.051 J1.398 E.07149
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.944 Y30.175 I.191 J1.791 E.01734
G3 X83.22 Y30.569 I-.127 J.382 E.01707
G1 X83.22 Y43.537 E.43018
G3 X82.806 Y43.951 I-.402 J.012 E.02174
G1 X82.424 Y43.951 E.01267
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.11911
G3 X77.81 Y45.951 I-1.408 J.001 E.07345
G1 X57.424 Y45.951 E.67626
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.009 J-1.213 E.05802
G1 X61.032 Y30.547 E.39979
G2 X59.827 Y29.343 I-1.226 J.021 E.05786
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X77.879 Y27.765 E.64059
G3 X79.612 Y29.557 I-.059 J1.79 E.0847
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.904 Y29.767 I.392 J8.339 E.02682
G3 X83.612 Y30.558 I-.086 J.789 E.03572
G1 X83.612 Y43.547 E.39911
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.0985
G3 X77.817 Y46.343 I-1.803 J-.008 E.08649
G1 X57.032 Y46.343 E.63869
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46247
G1 X60.073 Y44.737 E-.09405
G1 X60.314 Y44.659 E-.09611
G1 X60.533 Y44.532 E-.09616
G1 X60.555 Y44.512 E-.01121
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z3.8 F30000
G1 Z3.4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.470633
G1 F14061
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432212
G2 X59.853 Y45.553 I.913 J-71.998 E.05828
G1 X60.042 Y45.547 E.00598
; LINE_WIDTH: 0.473576
G2 X60.528 Y45.494 I-.293 J-4.906 E.01717
G1 X61.676 Y44.797 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F14061
G1 X61.55 Y44.849 E.0042
G1 X61.385 Y44.76 E.00578
G1 X61.141 Y45.048 E.01161
G1 X60.887 Y45.221 E.00943
G1 X60.932 Y45.559 E.01048
G1 X62.016 Y45.559 E.0333
G1 X61.991 Y45.437 E.00381
G1 X62.089 Y45.319 E.00472
G1 X61.779 Y44.984 E.01403
G1 X61.705 Y44.849 E.00472
G1 X61.469 Y44.347 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114516
G1 F14061
G2 X61.559 Y44.17 I-.43 J-.33 E.00116
G1 X61.564 Y44.102 E.0004
G1 X61.627 Y42.635 F30000
; LINE_WIDTH: 0.146557
G1 F14061
G1 X61.758 Y42.443 E.00196
; LINE_WIDTH: 0.112314
G1 X61.828 Y42.347 E.00067
G1 X62.487 Y45.463 F30000
; LINE_WIDTH: 0.108057
G1 F14061
G1 X62.59 Y45.548 E.00071
; LINE_WIDTH: 0.138613
G1 X62.669 Y45.614 E.0008
; LINE_WIDTH: 0.170469
G1 X62.848 Y45.747 E.00232
G1 X62.99 Y45.725 F30000
; LINE_WIDTH: 0.128811
G1 F14061
G3 X62.63 Y45.652 I1.638 J-8.953 E.00257
G1 X64.757 Y45.747 F30000
; LINE_WIDTH: 0.150603
G1 F14061
G1 X64.976 Y45.591 E.00236
; LINE_WIDTH: 0.112353
G1 X65.071 Y45.52 E.00067
G1 X66.871 Y42.907 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14061
G1 X66.871 Y41.278 E.05401
G1 X66.096 Y40.503 E.03637
G1 X66.372 Y40.503 E.00915
G1 X66.573 Y40.801 E.01193
G1 X65.553 Y41.821 E.04784
G2 X64.116 Y41.12 I-1.792 J1.851 E.05392
G1 X66.65 Y40.19 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114488
G1 F14061
G1 X66.763 Y40.358 E.00118
G1 X67.016 Y40.612 F30000
; LINE_WIDTH: 0.114186
G1 F14061
G1 X67.188 Y40.726 E.0012
; WIPE_START
G1 F15000
G1 X67.016 Y40.612 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.572 Y45.177 Z3.8 F30000
G1 Z3.4
G1 E.8 F1800
; LINE_WIDTH: 0.549525
G1 F12435.731
G1 X68.799 Y45.485 E.01581
G1 X68.962 Y45.498 E.00675
; LINE_WIDTH: 0.528853
G1 F12964.773
G1 X69.125 Y45.511 E.00647
; LINE_WIDTH: 0.495075
G1 F13933.3
G1 X69.467 Y45.531 E.01262
; LINE_WIDTH: 0.446821
G1 F14061
G1 X70.156 Y45.552 E.02266
G1 X71.167 Y45.532 E.03331
; LINE_WIDTH: 0.493996
G1 F13966.607
G1 X71.509 Y45.511 E.01257
; LINE_WIDTH: 0.528125
G1 F12984.206
G1 X71.681 Y45.498 E.00683
; LINE_WIDTH: 0.554959
G1 F12303.768
G1 X71.844 Y45.485 E.00681
; LINE_WIDTH: 0.547652
G1 F12481.89
G1 X72.071 Y45.176 E.01576
G1 X75.487 Y45.463 F30000
; LINE_WIDTH: 0.108056
G1 F14061
G1 X75.59 Y45.548 E.00071
; LINE_WIDTH: 0.138613
G1 X75.669 Y45.614 E.0008
; LINE_WIDTH: 0.170469
G1 X75.848 Y45.747 E.00232
G1 X75.99 Y45.725 F30000
; LINE_WIDTH: 0.128812
G1 F14061
G3 X75.63 Y45.652 I1.64 J-8.963 E.00257
G1 X77.66 Y45.731 F30000
; LINE_WIDTH: 0.183534
G1 F14061
G2 X78.552 Y45.497 I-4.808 J-20.123 E.01057
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.29315
G1 F14061
G3 X78.139 Y45.583 I-1.035 J-1.798 E.00317
; LINE_WIDTH: 0.260951
G1 X78.064 Y45.616 E.00146
; LINE_WIDTH: 0.235849
G1 X77.704 Y45.747 E.00602
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.335451
G1 F14061
G2 X78.733 Y45.079 I-.791 J-1.295 E.01508
G1 X78.744 Y45.064 E.00044
; LINE_WIDTH: 0.299057
G2 X78.851 Y44.874 I-2.634 J-1.612 E.00455
G1 X78.855 Y44.865 E.00021
; LINE_WIDTH: 0.247743
G2 X78.914 Y44.717 I-1.96 J-.861 E.00266
; LINE_WIDTH: 0.197156
G1 X79.009 Y44.389 E.0043
G1 X78.994 Y44.386 F30000
; LINE_WIDTH: 0.11238
G1 F14061
G3 X78.825 Y45.198 I-18.396 J-3.396 E.00469
G1 X78.994 Y42.719 F30000
; LINE_WIDTH: 0.11226
G1 F14061
G2 X78.93 Y42.392 I-8.064 J1.405 E.00189
G1 X78.907 Y42.446 F30000
; LINE_WIDTH: 0.138855
G1 F14061
G1 X78.834 Y42.353 E.00092
; LINE_WIDTH: 0.112346
G1 X78.76 Y42.26 E.00067
G1 X78.907 Y42.446 F30000
; LINE_WIDTH: 0.165149
G1 F14061
G1 X79.016 Y42.599 E.00187
G1 X76.176 Y40.503 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14061
G1 X74.547 Y40.503 E.05401
G1 X73.772 Y41.279 E.03637
G1 X73.772 Y41.002 E.00918
G1 X74.071 Y40.802 E.01193
G1 X75.089 Y41.82 E.04776
G2 X74.395 Y43.259 I1.81 J1.759 E.0539
G1 X73.455 Y40.726 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114336
G1 F14061
G1 X73.627 Y40.611 E.0012
G1 X73.811 Y40.358 F30000
; LINE_WIDTH: 0.120294
G1 F14061
G1 X73.91 Y40.315 E.00068
G1 X73.995 Y40.185 E.00098
; WIPE_START
G1 F15000
G1 X73.91 Y40.315 E-.44711
G1 X73.811 Y40.358 E-.31289
; WIPE_END
G1 E-.04 F1800
G1 X73.995 Y33.921 Z3.8 F30000
G1 Z3.4
G1 E.8 F1800
; LINE_WIDTH: 0.120359
G1 F14061
G1 X73.91 Y33.791 E.00098
G1 X73.81 Y33.747 E.00069
G1 X73.627 Y33.495 F30000
; LINE_WIDTH: 0.114224
G1 F14061
G1 X73.456 Y33.381 E.0012
G1 X74.395 Y30.847 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14061
G2 X75.089 Y32.285 I2.391 J-.267 E.054
G1 X74.071 Y33.304 E.04778
G1 X73.772 Y33.104 E.01192
G1 X73.772 Y32.827 E.00918
G1 X74.547 Y33.603 E.03637
G1 X76.176 Y33.603 E.05401
G1 X78.761 Y31.845 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112272
G1 F14061
G1 X78.834 Y31.752 E.00067
; LINE_WIDTH: 0.138783
G1 X78.907 Y31.66 E.00092
; LINE_WIDTH: 0.165065
G1 X79.016 Y31.507 E.00187
G1 X78.994 Y31.386 F30000
; LINE_WIDTH: 0.112292
G1 F14061
G3 X78.929 Y31.714 I-7.192 J-1.248 E.00189
G1 X78.994 Y29.719 F30000
; LINE_WIDTH: 0.112353
G1 F14061
G2 X78.825 Y28.907 I-18.051 J3.335 E.0047
G1 X78.744 Y29.042 F30000
; LINE_WIDTH: 0.299041
G1 F14061
G3 X78.851 Y29.231 I-2.626 J1.607 E.00454
G1 X78.855 Y29.241 E.00021
; LINE_WIDTH: 0.247767
G3 X78.914 Y29.388 I-1.934 J.851 E.00265
; LINE_WIDTH: 0.197133
G1 X79.009 Y29.717 E.0043
G1 X78.744 Y29.042 F30000
; LINE_WIDTH: 0.335427
G1 F14061
G1 X78.733 Y29.026 E.00044
G2 X78.277 Y28.595 I-1.248 J.864 E.01508
; LINE_WIDTH: 0.293119
G2 X78.139 Y28.523 I-1.036 J1.801 E.00317
; LINE_WIDTH: 0.260938
G1 X78.064 Y28.49 E.00146
; LINE_WIDTH: 0.236028
G1 X77.709 Y28.361 E.00595
G1 X77.666 Y28.373 F30000
; LINE_WIDTH: 0.177623
G1 F14061
G3 X78.572 Y28.625 I-5.338 J21.013 E.01032
G1 X75.985 Y28.383 F30000
; LINE_WIDTH: 0.127235
G1 F14061
G2 X75.628 Y28.456 I1.397 J7.675 E.0025
G1 X75.669 Y28.493 F30000
; LINE_WIDTH: 0.169899
G1 F14061
G1 X75.845 Y28.361 E.00228
G1 X75.669 Y28.493 F30000
; LINE_WIDTH: 0.138749
G1 F14061
G1 X75.578 Y28.568 E.00092
; LINE_WIDTH: 0.112287
G1 X75.487 Y28.643 E.00067
G1 X72.078 Y28.931 F30000
; LINE_WIDTH: 0.55931
G1 F12200.091
G1 X71.849 Y28.622 E.01617
; LINE_WIDTH: 0.554003
G1 F12326.769
G1 X71.684 Y28.609 E.00692
; LINE_WIDTH: 0.52672
G1 F13021.92
G1 X71.509 Y28.595 E.00692
; LINE_WIDTH: 0.492393
G1 F14016.419
G1 X71.167 Y28.575 E.01253
; LINE_WIDTH: 0.445333
G1 F14061
G1 X70.156 Y28.554 E.03318
G1 X69.467 Y28.575 E.02258
; LINE_WIDTH: 0.493705
G1 F13975.618
G1 X69.125 Y28.596 E.01259
; LINE_WIDTH: 0.527726
G1 F12994.902
G1 X68.96 Y28.609 E.00656
; LINE_WIDTH: 0.556278
G1 F12272.152
G1 X68.794 Y28.622 E.00695
G1 X68.567 Y28.93 E.01599
G1 X65.07 Y28.586 F30000
; LINE_WIDTH: 0.112329
G1 F14061
G1 X64.976 Y28.515 E.00067
; LINE_WIDTH: 0.150408
G1 X64.758 Y28.359 E.00234
G1 X62.988 Y28.381 F30000
; LINE_WIDTH: 0.128305
G1 F14061
G2 X62.629 Y28.455 I1.481 J8.126 E.00255
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.138771
G1 F14061
G1 X62.578 Y28.568 E.00092
; LINE_WIDTH: 0.112297
G1 X62.487 Y28.643 E.00067
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.170243
G1 F14061
G1 X62.847 Y28.359 E.00231
G1 X61.675 Y29.273 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F14061
G1 X62.088 Y28.776 E.01984
G1 X62 Y28.662 E.00442
G1 X62.022 Y28.548 E.00357
G1 X60.933 Y28.547 E.03348
G1 X60.888 Y28.886 E.01048
G1 X61.209 Y29.13 E.0124
G1 X61.385 Y29.346 E.00856
G1 X61.557 Y29.255 E.00598
G1 X61.616 Y29.264 E.00183
G1 X61.469 Y29.759 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114531
G1 F14061
G3 X61.559 Y29.936 I-.43 J.33 E.00116
G1 X61.564 Y30.003 E.0004
G1 X61.627 Y31.471 F30000
; LINE_WIDTH: 0.146542
G1 F14061
G1 X61.758 Y31.662 E.00196
; LINE_WIDTH: 0.112299
G1 X61.827 Y31.758 E.00067
G1 X64.115 Y32.978 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14061
G2 X65.551 Y32.283 I-.301 J-2.454 E.0539
G1 X66.573 Y33.304 E.04793
G1 X66.372 Y33.603 E.01193
G1 X66.096 Y33.603 E.00916
G1 X66.871 Y32.827 E.03637
G1 X66.871 Y31.199 E.05401
G1 X67.188 Y33.379 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114252
G1 F14061
G1 X67.016 Y33.494 E.0012
G1 X66.764 Y33.747 F30000
; LINE_WIDTH: 0.114406
G1 F14061
G1 X66.65 Y33.915 E.00118
; WIPE_START
G1 F15000
G1 X66.764 Y33.747 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.198 Y35.303 Z3.8 F30000
G1 Z3.4
G1 E.8 F1800
; LINE_WIDTH: 0.547587
G1 F12483.487
G1 X61.89 Y35.531 E.01574
; LINE_WIDTH: 0.554955
G1 F12303.851
G1 X61.877 Y35.694 E.00681
; LINE_WIDTH: 0.528116
G1 F12984.459
G1 X61.863 Y35.866 E.00683
; LINE_WIDTH: 0.494009
G1 F13966.216
G1 X61.843 Y36.207 E.01257
; LINE_WIDTH: 0.446822
G1 F14061
G1 X61.822 Y37.219 E.03331
G1 X61.843 Y37.907 E.02266
; LINE_WIDTH: 0.495081
G1 F13933.094
G1 X61.864 Y38.249 E.01263
; LINE_WIDTH: 0.528875
G1 F12964.164
G1 X61.877 Y38.412 E.00647
; LINE_WIDTH: 0.549821
G1 F12428.465
G1 X61.89 Y38.575 E.00675
G1 X62.198 Y38.802 E.01581
; WIPE_START
G1 X61.89 Y38.575 E-.53275
G1 X61.877 Y38.412 E-.22725
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y42.358 Z3.8 F30000
G1 Z3.4
G1 E.8 F1800
; LINE_WIDTH: 0.43172
G1 F14061
G1 X57.822 Y45.358 E.09505
; WIPE_START
G1 F15000
G1 X57.822 Y43.358 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y35.726 Z3.8 F30000
G1 X57.822 Y31.747 Z3.8
G1 Z3.4
G1 E.8 F1800
G1 F14061
G1 X57.822 Y28.747 E.09505
; LINE_WIDTH: 0.470585
G1 X57.855 Y28.586 E.00573
G1 X57.935 Y28.57 E.00287
; LINE_WIDTH: 0.448273
G1 X58.016 Y28.553 E.00272
; LINE_WIDTH: 0.431978
G3 X59.853 Y28.553 I.91 J67.03 E.05824
G1 X60.042 Y28.559 E.00598
; LINE_WIDTH: 0.473307
G3 X60.529 Y28.612 I-.293 J4.909 E.01719
; WIPE_START
G1 F14638.013
G1 X60.042 Y28.559 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X67.65 Y29.166 Z3.8 F30000
G1 X82.916 Y30.385 Z3.8
G1 Z3.4
G1 E.8 F1800
; LINE_WIDTH: 0.427694
G1 F14061
G3 X82.822 Y30.553 I-.684 J-.275 E.00605
G1 X82.822 Y33.358 E.08796
G1 X82.871 Y38.227 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14061
G1 X82.871 Y39.855 E.05401
G1 X82.327 Y40.399 E.02552
G1 X82.258 Y40.399 E.00231
G3 X82.124 Y40.603 I-.169 J.035 E.00897
G1 X81.547 Y40.603 E.01913
G1 X78.736 Y37.792 E.13186
G2 X78.738 Y36.312 I-9.818 J-.751 E.04912
G1 X81.547 Y33.503 E.13178
G1 X82.124 Y33.503 E.01913
G3 X82.26 Y33.707 I-.034 J.17 E.00902
G1 X82.327 Y33.707 E.00223
G1 X82.871 Y34.251 E.02551
G1 X82.871 Y35.879 E.05401
G1 X82.822 Y40.747 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.431707
G1 F14061
G1 X82.82 Y43.552 E.08885
; LINE_WIDTH: 0.408755
G1 X82.899 Y43.609 E.00289
; LINE_WIDTH: 0.369325
G1 X82.977 Y43.666 E.00258
; CHANGE_LAYER
; Z_HEIGHT: 3.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X82.899 Y43.609 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 18/40
; update layer progress
M73 L18
M991 S0 P17 ;notify layer change
G17
G3 Z3.8 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X70.635 Y41.638
G1 Z3.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13847
G1 X70.385 Y41.654 E.00832
G3 X70.245 Y32.453 I-.054 J-4.601 E.47847
G3 X71.134 Y32.523 I-.053 J6.361 E.02961
G3 X70.886 Y41.621 I-.804 J4.53 E.43421
G1 X70.695 Y41.634 E.00636
G1 X70.654 Y41.249 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.609 Y41.254 E.0014
G3 X70.25 Y32.845 I-.276 J-4.2 E.41231
G3 X70.838 Y32.875 I.067 J4.514 E.01809
G3 X70.838 Y41.232 I-.505 J4.179 E.37521
G1 X70.714 Y41.243 E.00382
; WIPE_START
M204 S10000
G1 X70.609 Y41.254 E-.04017
G1 X70.149 Y41.259 E-.17472
G1 X69.691 Y41.216 E-.17472
G1 X69.241 Y41.122 E-.17469
G1 X69.021 Y41.057 E-.08749
G1 X68.755 Y40.954 E-.10822
; WIPE_END
G1 E-.04 F1800
G1 X67.769 Y33.386 Z4 F30000
G1 X67.267 Y29.532 Z4
G1 Z3.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13847
G1 X68.24 Y29.224 E.03384
G3 X70.16 Y28.952 I2.225 J8.804 E.06444
G3 X73.424 Y29.547 I.06 J8.927 E.1107
G1 X73.424 Y33.113 E.11828
G1 X72.349 Y32.595 E.03956
G2 X68.613 Y32.464 I-2.027 J4.467 E.12723
G1 X68.496 Y32.508 E.00417
G2 X67.22 Y33.113 I6.101 J14.531 E.04686
G1 X67.22 Y29.557 E.11795
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.813 J7.836 E.08027
G3 X73.032 Y29.83 I.081 J8.209 E.08974
G1 X73.032 Y32.488 E.08168
G2 X71.845 Y31.987 I-3.667 J7.026 E.03962
G2 X67.612 Y32.488 I-1.518 J5.308 E.13448
G1 X67.612 Y29.89 E.07983
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.29781
G1 X68.942 Y29.467 E-.23426
G1 X69.536 Y29.384 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X65.567 Y31.721 Z4 F30000
G1 Z3.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13847
G1 X65.362 Y31.994 E.01134
G3 X63.783 Y28.453 I-1.531 J-1.44 E.27431
G3 X64.237 Y28.492 I.034 J2.255 E.01514
G3 X65.607 Y31.677 I-.407 J2.062 E.13526
G1 X65.214 Y31.537 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.071 Y31.722 E.00719
G3 X63.792 Y28.845 I-1.241 J-1.171 E.20632
G3 X64.16 Y28.876 I.026 J1.837 E.01136
G3 X65.258 Y31.484 I-.33 J1.674 E.10251
G1 X65.253 Y31.491 E.00027
; WIPE_START
M204 S10000
G1 X65.071 Y31.722 E-.11167
G1 X64.845 Y31.923 E-.11486
G1 X64.588 Y32.082 E-.1149
G1 X64.307 Y32.193 E-.11488
G1 X64.01 Y32.253 E-.11486
G1 X63.708 Y32.259 E-.11488
G1 X63.516 Y32.229 E-.07394
; WIPE_END
G1 E-.04 F1800
G1 X62.826 Y39.83 Z4 F30000
G1 X62.8 Y40.107 Z4
G1 Z3.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13847
G1 X62.492 Y39.135 E.03384
G3 X62.299 Y38.183 I9.255 J-2.375 E.03223
G3 X62.816 Y33.951 I8.625 J-1.094 E.1429
G1 X66.381 Y33.951 E.11828
G1 X65.863 Y35.025 E.03955
G2 X65.777 Y38.879 I4.52 J2.029 E.13133
G2 X66.381 Y40.155 I14.556 J-6.112 E.04686
G1 X62.825 Y40.155 E.11795
G1 X63.099 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.392 J-2.71 E.17002
G1 X65.757 Y34.343 E.08168
G2 X65.256 Y35.529 I5.827 J3.161 E.03964
G2 X65.757 Y39.763 I5.308 J1.518 E.13448
G1 X63.159 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X62.87 Y39.034 E-.2978
G1 X62.736 Y38.433 E-.23427
G1 X62.652 Y37.839 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X65.921 Y43.49 Z4 F30000
G1 Z3.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13847
G1 X65.914 Y43.832 E.01135
G3 X63.783 Y41.453 I-2.083 J-.279 E.31768
G3 X64.237 Y41.492 I.034 J2.253 E.01514
G3 X65.929 Y43.432 I-.407 J2.062 E.09189
G1 X65.527 Y43.543 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.521 Y43.78 E.00729
G3 X63.792 Y41.845 I-1.691 J-.229 E.23892
G3 X64.16 Y41.876 I.026 J1.835 E.01136
G3 X65.535 Y43.477 I-.33 J1.674 E.06989
G1 X65.534 Y43.483 E.00019
; WIPE_START
M204 S10000
G1 X65.521 Y43.78 E-.11283
G1 X65.45 Y44.074 E-.11499
G1 X65.398 Y44.216 E-.05751
G1 X65.257 Y44.483 E-.11489
G1 X65.07 Y44.721 E-.11485
G1 X64.845 Y44.923 E-.11483
G1 X64.588 Y45.082 E-.1149
G1 X64.551 Y45.096 E-.01519
; WIPE_END
G1 E-.04 F1800
G1 X72.1 Y43.973 Z4 F30000
M73 P68 R4
G1 X74.722 Y43.583 Z4
G1 Z3.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13847
G1 X74.73 Y43.553 E.00104
G3 X76.783 Y41.453 I2.101 J0 E.1079
G3 X77.237 Y41.492 I.034 J2.253 E.01514
G3 X74.762 Y43.921 I-.406 J2.062 E.30263
G1 X74.729 Y43.643 E.0093
G1 X75.116 Y43.602 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.12 Y43.553 E.00153
G3 X76.792 Y41.845 I1.709 J0 E.08134
G3 X77.16 Y41.876 I.026 J1.835 E.01136
G3 X75.147 Y43.852 I-.331 J1.677 E.22801
G1 X75.123 Y43.662 E.0059
; WIPE_START
M204 S10000
G1 X75.12 Y43.553 E-.04145
G1 X75.138 Y43.252 E-.11461
G1 X75.244 Y42.898 E-.1403
G1 X75.429 Y42.56 E-.14658
G1 X75.626 Y42.33 E-.11484
G1 X75.86 Y42.139 E-.11489
G1 X76.06 Y42.027 E-.08733
; WIPE_END
G1 E-.04 F1800
G1 X68.48 Y41.14 Z4 F30000
G1 X67.22 Y40.993 Z4
G1 Z3.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13847
G1 X68.294 Y41.511 E.03956
G2 X72.463 Y41.457 I2.026 J-4.465 E.14285
G1 X73.424 Y40.993 E.03539
G1 X73.424 Y44.559 E.11828
G3 X71.452 Y45.076 I-3.395 J-8.93 E.06775
G3 X67.22 Y44.559 I-1.094 J-8.624 E.1429
G1 X67.22 Y41.053 E.11629
G1 X67.612 Y41.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X68.131 Y41.868 E.01773
G2 X72.633 Y41.81 I2.189 J-4.822 E.14288
G1 X73.032 Y41.617 E.0136
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.317 E.17009
G1 X67.612 Y41.677 E.07983
; WIPE_START
M204 S10000
G1 X68.131 Y41.868 E-.21033
G1 X68.798 Y42.119 E-.27087
G1 X69.259 Y42.235 E-.1805
G1 X69.515 Y42.276 E-.0983
; WIPE_END
G1 E-.04 F1800
G1 X74.262 Y40.155 Z4 F30000
G1 Z3.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13847
G1 X74.78 Y39.081 E.03955
G2 X74.9 Y35.316 I-4.466 J-2.027 E.12826
G1 X74.866 Y35.227 E.00315
G2 X74.262 Y33.951 I-14.531 J6.101 E.04686
G1 X77.828 Y33.951 E.11828
G3 X78.345 Y35.923 I-8.93 J3.395 E.06775
G3 X77.828 Y40.155 I-8.624 J1.094 E.1429
G1 X74.322 Y40.155 E.11629
G1 X74.886 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X75.387 Y38.576 I-7.032 J-3.67 E.03962
G2 X74.886 Y34.343 I-5.307 J-1.518 E.13449
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.317 J2.71 E.17009
G1 X74.946 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X75.23 Y39.025 E-.3006
G1 X75.387 Y38.576 E-.18052
G1 X75.504 Y38.115 E-.18067
G1 X75.544 Y37.86 E-.09821
; WIPE_END
G1 E-.04 F1800
G1 X78.768 Y30.942 Z4 F30000
G1 X78.921 Y30.614 Z4
G1 Z3.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13847
G1 X78.93 Y30.646 E.00113
G3 X76.783 Y28.453 I-2.099 J-.093 E.3238
G3 X77.237 Y28.492 I.034 J2.255 E.01514
G3 X78.914 Y30.274 I-.406 J2.062 E.08661
G1 X78.919 Y30.554 E.00929
G1 X78.526 Y30.53 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.537 Y30.629 E.00307
G3 X76.792 Y28.845 I-1.707 J-.076 E.244
G3 X77.16 Y28.876 I.026 J1.837 E.01136
G3 X78.523 Y30.326 I-.331 J1.677 E.06525
G1 X78.525 Y30.47 E.00442
; WIPE_START
M204 S10000
G1 X78.537 Y30.629 E-.06066
G1 X78.517 Y30.779 E-.05769
G1 X78.45 Y31.074 E-.11484
G1 X78.398 Y31.216 E-.05751
G1 X78.257 Y31.483 E-.1149
G1 X78.07 Y31.721 E-.11481
G1 X77.845 Y31.923 E-.11489
G1 X77.588 Y32.082 E-.11487
G1 X77.564 Y32.091 E-.00982
; WIPE_END
G1 E-.04 F1800
G1 X71.239 Y36.363 Z4 F30000
G1 X58.22 Y45.155 Z4
G1 Z3.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13847
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.019 J-1.606 E.08238
G1 X61.424 Y30.537 E.43229
G2 X59.837 Y28.951 I-1.606 J.019 E.08238
G1 X58.22 Y28.951 E.05367
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12591
G1 X77.876 Y28.157 E.67843
G3 X79.22 Y29.564 I-.055 J1.398 E.07137
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.944 Y30.175 I.191 J1.79 E.01735
G3 X83.22 Y30.569 I-.134 J.386 E.01702
G1 X83.22 Y43.537 E.43019
G3 X82.806 Y43.951 I-.402 J.012 E.02174
G1 X82.424 Y43.951 E.01267
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.11911
G3 X77.81 Y45.951 I-1.401 J.008 E.07356
G1 X57.424 Y45.951 E.67626
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.009 J-1.213 E.05802
G1 X61.032 Y30.547 E.3998
G2 X59.827 Y29.343 I-1.213 J.009 E.05802
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X77.883 Y27.765 E.6407
G3 X79.612 Y29.557 I-.062 J1.79 E.08458
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.904 Y29.767 I.392 J8.338 E.02682
G3 X83.612 Y30.558 I-.096 J.797 E.03562
G1 X83.612 Y43.547 E.39911
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.0985
G3 X77.817 Y46.343 I-1.793 J.001 E.08661
G1 X57.032 Y46.343 E.63869
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46248
G1 X60.073 Y44.737 E-.09405
G1 X60.314 Y44.659 E-.09611
G1 X60.533 Y44.532 E-.09616
G1 X60.555 Y44.512 E-.01121
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z4 F30000
G1 Z3.6
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.470633
G1 F13847
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432212
G2 X59.853 Y45.553 I.913 J-71.999 E.05828
G1 X60.042 Y45.547 E.00598
; LINE_WIDTH: 0.473564
G2 X60.528 Y45.494 I-.292 J-4.905 E.01717
G1 X61.684 Y44.837 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13847
G1 X61.481 Y44.821 E.00625
G1 X61.385 Y44.759 E.00351
G1 X61.139 Y45.051 E.01172
G1 X60.888 Y45.226 E.00942
G1 X60.932 Y45.559 E.01031
G1 X62.019 Y45.559 E.03341
G1 X61.995 Y45.436 E.00385
G1 X62.076 Y45.334 E.00398
G1 X61.721 Y44.885 E.01761
G1 X61.469 Y44.346 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114476
G1 F13847
G2 X61.559 Y44.17 I-.431 J-.33 E.00116
G1 X61.564 Y44.102 E.0004
G1 X61.627 Y42.635 F30000
; LINE_WIDTH: 0.14652
G1 F13847
G1 X61.758 Y42.443 E.00196
; LINE_WIDTH: 0.112303
G1 X61.827 Y42.348 E.00067
G1 X64.116 Y41.12 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13847
G3 X65.55 Y41.825 I-.34 J2.502 E.0539
G1 X66.573 Y40.801 E.048
G1 X66.372 Y40.503 E.01193
G1 X66.096 Y40.503 E.00915
G1 X66.871 Y41.279 E.03637
G1 X66.871 Y42.907 E.05401
G1 X67.188 Y40.726 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114262
G1 F13847
G1 X67.016 Y40.612 E.0012
G1 X66.763 Y40.358 F30000
; LINE_WIDTH: 0.114486
G1 F13847
G1 X66.65 Y40.19 E.00118
; WIPE_START
G1 F15000
G1 X66.763 Y40.358 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.198 Y38.802 Z4 F30000
G1 Z3.6
G1 E.8 F1800
; LINE_WIDTH: 0.549808
G1 F12428.785
G1 X61.89 Y38.575 E.01581
G1 X61.877 Y38.412 E.00675
; LINE_WIDTH: 0.528875
G1 F12964.164
G1 X61.864 Y38.249 E.00647
; LINE_WIDTH: 0.495081
G1 F13847
G1 X61.843 Y37.907 E.01263
; LINE_WIDTH: 0.446822
G1 X61.822 Y37.219 E.02266
G1 X61.843 Y36.207 E.03331
; LINE_WIDTH: 0.493999
G1 X61.863 Y35.866 E.01257
; LINE_WIDTH: 0.528101
G1 F12984.862
G1 X61.877 Y35.694 E.00683
; LINE_WIDTH: 0.554955
G1 F12303.852
G1 X61.89 Y35.531 E.00682
; LINE_WIDTH: 0.547512
G1 F12485.353
G1 X62.198 Y35.303 E.01574
G1 X61.828 Y31.758 F30000
; LINE_WIDTH: 0.112278
G1 F13847
G1 X61.759 Y31.662 E.00067
; LINE_WIDTH: 0.146539
G1 X61.627 Y31.471 E.00196
G1 X61.564 Y30.003 F30000
; LINE_WIDTH: 0.114489
G1 F13847
G1 X61.559 Y29.936 E.0004
G2 X61.469 Y29.759 I-.521 J.154 E.00116
G1 X61.675 Y29.309 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13847
G1 X61.81 Y29.08 E.00817
G1 X62.093 Y28.783 E.01262
G1 X62.002 Y28.666 E.00456
G1 X62.024 Y28.548 E.00369
G1 X60.933 Y28.547 E.03352
G1 X60.889 Y28.876 E.01018
G1 X61.291 Y29.203 E.01592
G1 X61.395 Y29.34 E.00529
G1 X61.569 Y29.255 E.00595
G1 X61.622 Y29.282 E.00183
G1 X62.487 Y28.643 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112295
G1 F13847
G1 X62.578 Y28.568 E.00067
; LINE_WIDTH: 0.138818
G1 X62.669 Y28.493 E.00092
; LINE_WIDTH: 0.170269
G1 X62.847 Y28.359 E.00231
G1 X62.988 Y28.381 F30000
; LINE_WIDTH: 0.128332
G1 F13847
G2 X62.629 Y28.455 I1.443 J7.927 E.00255
G1 X60.529 Y28.612 F30000
; LINE_WIDTH: 0.473268
G1 F13847
G2 X60.042 Y28.559 I-.781 J4.859 E.01719
; LINE_WIDTH: 0.431954
G1 X59.853 Y28.553 E.00598
G2 X58.016 Y28.553 I-.928 J72.268 E.05824
; LINE_WIDTH: 0.448277
G1 X57.935 Y28.57 E.00272
; LINE_WIDTH: 0.470584
G1 X57.855 Y28.586 E.00287
G1 X57.822 Y28.747 E.00573
; LINE_WIDTH: 0.43172
G1 X57.822 Y31.747 E.09505
; WIPE_START
G1 F15000
G1 X57.822 Y29.747 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X64.759 Y28.359 Z4 F30000
G1 Z3.6
G1 E.8 F1800
; LINE_WIDTH: 0.150375
G1 F13847
G1 X64.976 Y28.515 E.00234
; LINE_WIDTH: 0.11229
G1 X65.07 Y28.586 E.00067
G1 X66.871 Y31.199 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13847
G1 X66.871 Y32.827 E.05401
G1 X66.096 Y33.603 E.03637
G1 X66.372 Y33.603 E.00915
G1 X66.573 Y33.304 E.01193
G1 X65.551 Y32.283 E.04792
G3 X64.115 Y32.978 I-1.738 J-1.759 E.0539
G1 X66.65 Y33.916 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114479
G1 F13847
G1 X66.763 Y33.747 E.00118
G1 X67.016 Y33.494 F30000
; LINE_WIDTH: 0.114251
G1 F13847
G1 X67.188 Y33.379 E.0012
; WIPE_START
G1 F15000
G1 X67.016 Y33.494 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.567 Y28.93 Z4 F30000
G1 Z3.6
G1 E.8 F1800
; LINE_WIDTH: 0.556674
G1 F12262.685
G1 X68.794 Y28.622 E.01602
G1 X68.959 Y28.609 E.00696
; LINE_WIDTH: 0.52768
G1 F12996.126
G1 X69.125 Y28.596 E.00657
; LINE_WIDTH: 0.49363
G1 F13847
G1 X69.467 Y28.575 E.01259
; LINE_WIDTH: 0.445258
G1 X70.156 Y28.554 E.02257
G1 X71.167 Y28.575 E.03318
; LINE_WIDTH: 0.49231
G1 X71.509 Y28.595 E.01252
; LINE_WIDTH: 0.526617
G1 F13024.7
G1 X71.684 Y28.609 E.00693
; LINE_WIDTH: 0.553917
G1 F12328.859
G1 X71.849 Y28.622 E.00692
; LINE_WIDTH: 0.559667
G1 F12191.652
G1 X72.078 Y28.931 E.01619
G1 X75.486 Y28.643 F30000
; LINE_WIDTH: 0.112305
G1 F13847
G1 X75.578 Y28.568 E.00067
; LINE_WIDTH: 0.13884
G1 X75.669 Y28.493 E.00092
; LINE_WIDTH: 0.169963
G1 X75.845 Y28.361 E.00228
G1 X75.984 Y28.383 F30000
; LINE_WIDTH: 0.127204
G1 F13847
G2 X75.628 Y28.456 I1.363 J7.498 E.0025
G1 X77.666 Y28.373 F30000
; LINE_WIDTH: 0.177911
G1 F13847
G3 X78.573 Y28.626 I-5.304 J20.806 E.01036
G1 X78.277 Y28.595 F30000
; LINE_WIDTH: 0.335428
G1 F13847
G3 X78.733 Y29.026 I-.791 J1.295 E.01508
G1 X78.744 Y29.042 E.00044
; LINE_WIDTH: 0.299034
G3 X78.851 Y29.231 I-2.635 J1.612 E.00455
G1 X78.855 Y29.241 E.00021
; LINE_WIDTH: 0.247712
G3 X78.914 Y29.389 I-1.947 J.856 E.00265
; LINE_WIDTH: 0.197173
G1 X79.009 Y29.717 E.0043
G1 X78.994 Y29.719 F30000
; LINE_WIDTH: 0.112354
G1 F13847
G2 X78.825 Y28.907 I-18.054 J3.336 E.0047
G1 X78.277 Y28.595 F30000
; LINE_WIDTH: 0.293135
G1 F13847
G2 X78.139 Y28.523 I-1.031 J1.79 E.00316
; LINE_WIDTH: 0.260951
G1 X78.064 Y28.49 E.00146
; LINE_WIDTH: 0.236005
G1 X77.709 Y28.361 E.00594
G1 X78.994 Y31.386 F30000
; LINE_WIDTH: 0.112268
G1 F13847
G3 X78.93 Y31.713 I-8.298 J-1.447 E.00188
G1 X78.907 Y31.66 F30000
; LINE_WIDTH: 0.165061
G1 F13847
G1 X79.016 Y31.507 E.00187
G1 X78.907 Y31.66 F30000
; LINE_WIDTH: 0.138802
G1 F13847
G1 X78.834 Y31.752 E.00092
; LINE_WIDTH: 0.112302
G1 X78.761 Y31.845 E.00067
G1 X76.176 Y33.603 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13847
G1 X74.547 Y33.603 E.05401
G1 X73.772 Y32.827 E.03637
G1 X73.772 Y33.104 E.00918
G1 X74.071 Y33.304 E.01193
G1 X75.089 Y32.285 E.04777
G3 X74.395 Y30.847 I1.697 J-1.705 E.054
G1 X73.455 Y33.38 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114317
G1 F13847
G1 X73.627 Y33.495 E.0012
G1 X73.81 Y33.747 F30000
; LINE_WIDTH: 0.120408
G1 F13847
G1 X73.91 Y33.791 E.00069
G1 X73.995 Y33.921 E.00098
; WIPE_START
G1 F15000
G1 X73.91 Y33.791 E-.44604
G1 X73.81 Y33.747 E-.31396
; WIPE_END
G1 E-.04 F1800
G1 X73.995 Y40.185 Z4 F30000
G1 Z3.6
G1 E.8 F1800
; LINE_WIDTH: 0.12038
G1 F13847
G1 X73.91 Y40.315 E.00098
G1 X73.81 Y40.358 E.00069
G1 X73.627 Y40.611 F30000
; LINE_WIDTH: 0.114326
G1 F13847
G1 X73.455 Y40.726 E.0012
G1 X74.395 Y43.259 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13847
G3 X75.089 Y41.82 I2.735 J.433 E.05374
G1 X74.071 Y40.802 E.04777
G1 X73.772 Y41.002 E.01193
G1 X73.772 Y41.278 E.00918
G1 X74.547 Y40.503 E.03637
G1 X76.176 Y40.503 E.05401
G1 X78.761 Y42.261 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.11229
G1 F13847
G1 X78.834 Y42.353 E.00067
; LINE_WIDTH: 0.138738
G1 X78.907 Y42.446 E.00092
; LINE_WIDTH: 0.16502
G1 X79.016 Y42.599 E.00187
G1 X78.994 Y42.719 F30000
; LINE_WIDTH: 0.112259
G1 F13847
G2 X78.93 Y42.392 I-8.061 J1.404 E.00188
G1 X78.994 Y44.386 F30000
; LINE_WIDTH: 0.11235
G1 F13847
G3 X78.825 Y45.199 I-18.05 J-3.335 E.0047
G1 X78.744 Y45.064 F30000
; LINE_WIDTH: 0.299062
G1 F13847
G2 X78.851 Y44.875 I-2.638 J-1.614 E.00454
G1 X78.855 Y44.865 E.00021
; LINE_WIDTH: 0.247754
G2 X78.914 Y44.717 I-1.957 J-.86 E.00266
; LINE_WIDTH: 0.197164
G1 X79.009 Y44.389 E.0043
G1 X78.744 Y45.064 F30000
; LINE_WIDTH: 0.335433
G1 F13847
G1 X78.733 Y45.079 E.00044
G3 X78.277 Y45.511 I-1.248 J-.863 E.01508
; LINE_WIDTH: 0.293149
G3 X78.14 Y45.583 I-1.035 J-1.797 E.00316
; LINE_WIDTH: 0.260985
G1 X78.064 Y45.616 E.00146
; LINE_WIDTH: 0.235849
G1 X77.705 Y45.747 E.00602
G1 X77.66 Y45.731 F30000
; LINE_WIDTH: 0.183538
G1 F13847
G2 X78.551 Y45.497 I-4.915 J-20.559 E.01056
G1 X75.99 Y45.725 F30000
; LINE_WIDTH: 0.128811
G1 F13847
G3 X75.63 Y45.652 I1.638 J-8.957 E.00257
G1 X75.669 Y45.613 F30000
; LINE_WIDTH: 0.138547
G1 F13847
G1 X75.59 Y45.548 E.0008
; LINE_WIDTH: 0.108038
G1 X75.487 Y45.463 E.00071
G1 X75.669 Y45.613 F30000
; LINE_WIDTH: 0.170432
G1 F13847
G1 X75.848 Y45.747 E.00232
G1 X72.071 Y45.177 F30000
; LINE_WIDTH: 0.547679
G1 F12481.207
G1 X71.844 Y45.485 E.01575
; LINE_WIDTH: 0.554959
G1 F12303.768
G1 X71.681 Y45.498 E.00681
; LINE_WIDTH: 0.528125
G1 F12984.206
G1 X71.509 Y45.511 E.00683
; LINE_WIDTH: 0.493996
G1 F13847
G1 X71.167 Y45.532 E.01257
; LINE_WIDTH: 0.446822
G1 X70.156 Y45.552 E.03331
G1 X69.467 Y45.531 E.02266
; LINE_WIDTH: 0.495084
G1 X69.125 Y45.511 E.01263
; LINE_WIDTH: 0.528855
G1 F12964.702
G1 X68.962 Y45.498 E.00647
; LINE_WIDTH: 0.549797
G1 F12429.061
G1 X68.799 Y45.485 E.00675
G1 X68.572 Y45.177 E.01581
G1 X65.071 Y45.52 F30000
; LINE_WIDTH: 0.112306
G1 F13847
G1 X64.977 Y45.591 E.00067
; LINE_WIDTH: 0.150613
G1 X64.757 Y45.747 E.00236
G1 X62.99 Y45.725 F30000
; LINE_WIDTH: 0.12881
G1 F13847
G3 X62.63 Y45.652 I1.636 J-8.946 E.00257
G1 X62.669 Y45.613 F30000
; LINE_WIDTH: 0.138547
G1 F13847
G1 X62.59 Y45.548 E.0008
; LINE_WIDTH: 0.108039
G1 X62.487 Y45.463 E.00071
G1 X62.669 Y45.613 F30000
; LINE_WIDTH: 0.170432
G1 F13847
G1 X62.848 Y45.747 E.00232
G1 X57.822 Y45.358 F30000
; LINE_WIDTH: 0.43172
G1 F13847
G1 X57.822 Y42.358 E.09505
; WIPE_START
G1 F15000
G1 X57.822 Y44.358 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X65.45 Y44.112 Z4 F30000
G1 X82.82 Y43.552 Z4
G1 Z3.6
G1 E.8 F1800
; LINE_WIDTH: 0.409106
G1 F13847
G1 X82.899 Y43.609 E.0029
; LINE_WIDTH: 0.370257
G1 X82.977 Y43.666 E.00259
G1 X82.82 Y43.552 F30000
; LINE_WIDTH: 0.431707
G1 F13847
G1 X82.822 Y40.747 E.08885
G1 X82.871 Y35.879 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13847
G1 X82.871 Y34.251 E.05401
G1 X82.327 Y33.707 E.02551
G1 X82.26 Y33.707 E.00223
G2 X82.124 Y33.503 I-.17 J-.033 E.00902
G1 X81.547 Y33.503 E.01913
G1 X78.736 Y36.314 E.13186
G3 X78.736 Y37.792 I-8.013 J.739 E.04909
G1 X81.547 Y40.603 E.13186
G1 X82.124 Y40.603 E.01913
G2 X82.258 Y40.399 I-.035 J-.169 E.00897
G1 X82.327 Y40.399 E.00231
G1 X82.871 Y39.855 E.02552
G1 X82.871 Y38.227 E.05401
G1 X82.822 Y33.358 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.42772
G1 F13847
G1 X82.821 Y30.553 E.08797
G2 X82.964 Y30.423 I-.449 J-.636 E.00605
; CHANGE_LAYER
; Z_HEIGHT: 3.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X82.821 Y30.553 E-.07313
G1 X82.822 Y32.361 E-.68688
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 19/40
; update layer progress
M73 L19
M991 S0 P18 ;notify layer change
G17
G3 Z4 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X70.404 Y41.653
G1 Z3.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13626
G1 X70.384 Y41.653 E.00066
G3 X69.999 Y41.642 I-.068 J-4.6 E.01278
G3 X70.251 Y32.453 I.322 J-4.589 E.46639
G3 X70.886 Y41.618 I.066 J4.6 E.46268
G1 X70.464 Y41.649 E.01402
G1 X70.671 Y41.243 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.379 Y41.262 E.00898
G3 X70.256 Y32.845 I-.049 J-4.209 E.40557
G3 X71.065 Y32.909 I-.056 J5.842 E.02496
G3 X70.838 Y41.232 I-.736 J4.144 E.36794
G1 X70.731 Y41.239 E.0033
; WIPE_START
M204 S10000
G1 X70.379 Y41.262 E-.13389
G1 X69.92 Y41.244 E-.17477
G1 X69.465 Y41.175 E-.17474
G1 X69.021 Y41.057 E-.17471
G1 X68.77 Y40.96 E-.10189
; WIPE_END
G1 E-.04 F1800
G1 X67.775 Y33.393 Z4.2 F30000
G1 X67.267 Y29.532 Z4.2
G1 Z3.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13626
G1 X68.24 Y29.224 E.03384
G3 X70.16 Y28.952 I2.225 J8.804 E.06444
G3 X73.424 Y29.547 I.103 J8.69 E.11074
G1 X73.424 Y33.113 E.11828
G1 X72.35 Y32.595 E.03954
G2 X68.496 Y32.508 I-2.03 J4.52 E.13134
G2 X67.22 Y33.113 I6.108 J14.548 E.04687
G1 X67.22 Y29.557 E.11795
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.813 J7.836 E.08027
G3 X73.032 Y29.83 I.131 J7.915 E.08977
G1 X73.032 Y32.488 E.08168
G2 X69.152 Y31.895 I-2.722 J4.82 E.12327
G2 X67.612 Y32.488 I1.549 J6.322 E.05086
G1 X67.612 Y29.89 E.07983
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.29781
G1 X68.942 Y29.467 E-.23426
G1 X69.536 Y29.384 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X65.472 Y31.842 Z4.2 F30000
G1 Z3.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13626
G1 X65.361 Y31.994 E.00622
G3 X63.78 Y28.453 I-1.531 J-1.44 E.2742
G3 X64.238 Y28.492 I.038 J2.253 E.01525
G3 X65.592 Y31.701 I-.407 J2.062 E.13619
G1 X65.511 Y31.797 E.00416
G1 X65.207 Y31.547 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.173 Y31.61 E.00219
G3 X63.789 Y28.845 I-1.344 J-1.056 E.21124
G3 X64.16 Y28.876 I.03 J1.834 E.01146
G3 X65.338 Y31.355 I-.331 J1.677 E.09793
G1 X65.241 Y31.498 E.0053
; WIPE_START
M204 S10000
G1 X65.173 Y31.61 E-.04977
G1 X65.07 Y31.721 E-.05764
G1 X64.845 Y31.923 E-.11486
G1 X64.588 Y32.082 E-.11487
M73 P69 R4
G1 X64.307 Y32.193 E-.11484
G1 X64.01 Y32.253 E-.11491
G1 X63.708 Y32.259 E-.11488
G1 X63.505 Y32.228 E-.07823
; WIPE_END
G1 E-.04 F1800
G1 X62.825 Y39.83 Z4.2 F30000
G1 X62.8 Y40.107 Z4.2
G1 Z3.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13626
G1 X62.492 Y39.135 E.03384
G3 X62.326 Y38.354 I9.222 J-2.365 E.02649
G1 X62.299 Y38.183 E.00574
G3 X62.816 Y33.951 I8.623 J-1.094 E.14289
G1 X66.381 Y33.951 E.11828
G1 X65.863 Y35.025 E.03955
G2 X65.816 Y38.971 I4.489 J2.027 E.13471
G1 X66.381 Y40.155 E.0435
G1 X62.825 Y40.155 E.11795
G1 X63.099 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.392 J-2.71 E.17002
G1 X65.757 Y34.343 E.08168
G2 X65.164 Y38.222 I4.82 J2.722 E.12327
G2 X65.456 Y39.126 I5.161 J-1.17 E.02921
G2 X65.757 Y39.763 I7.285 J-3.05 E.02166
G1 X63.159 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X62.87 Y39.034 E-.29781
G1 X62.736 Y38.433 E-.23425
G1 X62.652 Y37.839 E-.22794
; WIPE_END
G1 E-.04 F1800
G1 X65.921 Y43.49 Z4.2 F30000
G1 Z3.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13626
G1 X65.914 Y43.832 E.01135
G3 X63.78 Y41.453 I-2.083 J-.279 E.31757
G3 X64.238 Y41.492 I.038 J2.251 E.01525
G3 X65.929 Y43.432 I-.407 J2.062 E.09189
G1 X65.528 Y43.536 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.523 Y43.78 E.00751
G3 X63.789 Y41.845 I-1.694 J-.227 E.23923
G3 X64.16 Y41.876 I.03 J1.832 E.01146
G3 X65.537 Y43.477 I-.331 J1.677 E.06991
; WIPE_START
M204 S10000
G1 X65.523 Y43.78 E-.11545
G1 X65.426 Y44.14 E-.14185
G1 X65.257 Y44.483 E-.14533
G1 X65.07 Y44.721 E-.11485
G1 X64.845 Y44.923 E-.11488
G1 X64.588 Y45.082 E-.11485
G1 X64.557 Y45.094 E-.01279
; WIPE_END
G1 E-.04 F1800
G1 X67.22 Y40.993 Z4.2 F30000
G1 Z3.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13626
G1 X68.293 Y41.511 E.03955
G2 X72.147 Y41.598 I2.029 J-4.473 E.1314
G2 X73.424 Y40.993 I-6.108 J-14.548 E.04687
G1 X73.424 Y44.559 E.11828
G3 X71.623 Y45.048 I-3.385 J-8.896 E.06201
G1 X71.452 Y45.076 E.00574
G3 X67.22 Y44.559 I-1.094 J-8.623 E.14289
G1 X67.22 Y41.053 E.11629
G1 X67.612 Y41.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X68.798 Y42.119 I3.161 J-5.827 E.03965
G2 X73.032 Y41.617 I1.518 J-5.308 E.13447
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.392 E.17002
G1 X67.612 Y41.677 E.07983
; WIPE_START
M204 S10000
G1 X68.35 Y41.962 E-.30057
G1 X68.798 Y42.119 E-.18068
G1 X69.493 Y42.278 E-.27069
G1 X69.514 Y42.28 E-.00806
; WIPE_END
G1 E-.04 F1800
G1 X74.722 Y43.583 Z4.2 F30000
G1 Z3.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13626
G1 X74.73 Y43.553 E.00104
G3 X76.78 Y41.453 I2.101 J0 E.10779
G3 X77.238 Y41.492 I.038 J2.251 E.01525
G3 X74.762 Y43.921 I-.406 J2.062 E.30262
G1 X74.729 Y43.643 E.00931
G1 X75.115 Y43.598 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.12 Y43.553 E.00139
G3 X76.789 Y41.845 I1.709 J0 E.08124
G3 X77.16 Y41.876 I.03 J1.832 E.01146
G3 X75.147 Y43.853 I-.331 J1.677 E.228
G1 X75.123 Y43.657 E.00604
; WIPE_START
M204 S10000
G1 X75.12 Y43.553 E-.03973
G1 X75.138 Y43.252 E-.11462
G1 X75.245 Y42.895 E-.14154
G1 X75.429 Y42.56 E-.1453
G1 X75.626 Y42.33 E-.11487
G1 X75.86 Y42.139 E-.11489
G1 X76.064 Y42.025 E-.08905
; WIPE_END
G1 E-.04 F1800
G1 X74.262 Y40.155 Z4.2 F30000
G1 Z3.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13626
G1 X74.78 Y39.081 E.03955
G2 X74.866 Y35.227 I-4.52 J-2.03 E.13134
G2 X74.262 Y33.951 I-14.548 J6.108 E.04687
G1 X77.828 Y33.951 E.11828
G3 X78.317 Y35.752 I-8.896 J3.385 E.06201
G1 X78.345 Y35.923 E.00574
G3 X77.827 Y40.155 I-8.623 J1.094 E.14289
G1 X74.322 Y40.155 E.11629
G1 X74.886 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X75.275 Y38.905 I-6.89 J-3.643 E.02897
G2 X75.387 Y38.576 I-3.61 J-1.415 E.01067
G2 X74.886 Y34.343 I-5.308 J-1.518 E.13448
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.392 J2.71 E.17002
G1 X74.946 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X75.137 Y39.243 E-.21025
G1 X75.275 Y38.905 E-.13904
G1 X75.275 Y38.905 E0
G1 X75.387 Y38.576 E-.13191
G1 X75.504 Y38.115 E-.18062
G1 X75.544 Y37.86 E-.09818
; WIPE_END
G1 E-.04 F1800
G1 X78.707 Y30.914 Z4.2 F30000
G1 X78.914 Y30.46 Z4.2
G1 Z3.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13626
G1 X78.93 Y30.646 E.00619
G3 X76.78 Y28.453 I-2.099 J-.093 E.32369
G3 X77.238 Y28.492 I.038 J2.253 E.01525
G3 X78.914 Y30.274 I-.406 J2.062 E.08661
G1 X78.914 Y30.4 E.00421
G1 X78.528 Y30.524 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.523 Y30.78 E.00788
G3 X76.789 Y28.845 I-1.694 J-.227 E.23923
G3 X77.16 Y28.876 I.03 J1.834 E.01146
G3 X78.536 Y30.465 I-.331 J1.677 E.06954
; WIPE_START
M204 S10000
G1 X78.523 Y30.78 E-.11999
G1 X78.426 Y31.14 E-.14182
G1 X78.257 Y31.483 E-.14532
G1 X78.07 Y31.721 E-.11485
G1 X77.845 Y31.923 E-.11486
G1 X77.588 Y32.082 E-.11487
G1 X77.568 Y32.09 E-.00829
; WIPE_END
G1 E-.04 F1800
G1 X71.242 Y36.361 Z4.2 F30000
G1 X58.22 Y45.155 Z4.2
G1 Z3.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13626
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.036 J-1.622 E.08216
G1 X61.424 Y30.537 E.43229
G2 X59.837 Y28.951 I-1.606 J.019 E.08238
G1 X58.22 Y28.951 E.05367
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12592
G1 X77.868 Y28.157 E.67818
G3 X79.22 Y29.564 I-.055 J1.406 E.07151
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.944 Y30.175 I.191 J1.789 E.01735
G3 X83.22 Y30.569 I-.127 J.382 E.01707
G1 X83.22 Y43.537 E.43019
G3 X82.806 Y43.951 I-.402 J.012 E.02174
G1 X82.424 Y43.951 E.01268
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.11911
G3 X77.81 Y45.951 I-1.401 J.008 E.07356
G1 X57.424 Y45.951 E.67626
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.021 J-1.226 E.05786
G1 X61.032 Y30.547 E.3998
G2 X59.827 Y29.343 I-1.213 J.009 E.05802
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X77.883 Y27.765 E.6407
G3 X79.612 Y29.557 I-.072 J1.799 E.08447
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.904 Y29.767 I.392 J8.325 E.02682
G3 X83.612 Y30.558 I-.086 J.789 E.03572
G1 X83.612 Y43.547 E.39911
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.0985
G3 X77.817 Y46.343 I-1.793 J.001 E.08661
G1 X57.032 Y46.343 E.63869
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46248
G1 X60.073 Y44.737 E-.09404
G1 X60.314 Y44.659 E-.09613
G1 X60.533 Y44.532 E-.09615
G1 X60.555 Y44.512 E-.0112
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z4.2 F30000
G1 Z3.8
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.43172
G1 F13626
G1 X57.822 Y42.358 E.09505
G1 X57.822 Y45.358 F30000
; LINE_WIDTH: 0.470633
G1 F13626
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432212
G2 X59.853 Y45.553 I.913 J-71.928 E.05828
G1 X60.042 Y45.547 E.00599
; LINE_WIDTH: 0.47358
G2 X60.528 Y45.494 I-.293 J-4.904 E.01717
G1 X61.677 Y44.796 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13626
G1 X61.55 Y44.849 E.00422
G1 X61.385 Y44.759 E.00578
G1 X61.141 Y45.048 E.01162
G1 X60.887 Y45.221 E.00943
G1 X60.932 Y45.559 E.01048
G1 X62.02 Y45.559 E.03343
G1 X61.996 Y45.433 E.00392
G3 X62.089 Y45.319 I.461 J.28 E.00455
G1 X61.781 Y44.986 E.01395
G1 X61.706 Y44.849 E.0048
G1 X61.469 Y44.347 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114509
G1 F13626
G2 X61.559 Y44.17 I-.43 J-.33 E.00116
G1 X61.564 Y44.102 E.0004
G1 X61.627 Y42.635 F30000
; LINE_WIDTH: 0.146513
G1 F13626
G1 X61.758 Y42.444 E.00196
; LINE_WIDTH: 0.112292
G1 X61.827 Y42.348 E.00067
G1 X62.487 Y45.463 F30000
; LINE_WIDTH: 0.108045
G1 F13626
G1 X62.59 Y45.548 E.00071
; LINE_WIDTH: 0.138569
G1 X62.669 Y45.614 E.0008
; LINE_WIDTH: 0.170447
G1 X62.848 Y45.747 E.00232
G1 X62.99 Y45.725 F30000
; LINE_WIDTH: 0.128892
G1 F13626
G3 X62.63 Y45.651 I1.432 J-7.871 E.00258
G1 X64.757 Y45.747 F30000
; LINE_WIDTH: 0.150598
G1 F13626
G1 X64.976 Y45.591 E.00236
; LINE_WIDTH: 0.112334
G1 X65.071 Y45.52 E.00067
G1 X66.871 Y42.907 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13626
G1 X66.871 Y41.278 E.05401
G1 X66.096 Y40.503 E.03637
G1 X66.372 Y40.503 E.00915
G1 X66.573 Y40.801 E.01193
G1 X65.553 Y41.821 E.04784
G2 X64.116 Y41.12 I-1.792 J1.851 E.05392
G1 X66.65 Y40.19 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114487
G1 F13626
G1 X66.763 Y40.358 E.00118
G1 X67.016 Y40.612 F30000
; LINE_WIDTH: 0.114185
G1 F13626
G1 X67.188 Y40.726 E.0012
; WIPE_START
G1 F15000
G1 X67.016 Y40.612 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.572 Y45.177 Z4.2 F30000
G1 Z3.8
G1 E.8 F1800
; LINE_WIDTH: 0.549863
G1 F12427.43
G1 X68.799 Y45.485 E.01582
G1 X68.962 Y45.498 E.00675
; LINE_WIDTH: 0.528869
G1 F12964.326
G1 X69.125 Y45.511 E.00647
; LINE_WIDTH: 0.495104
G1 F13626
G1 X69.467 Y45.531 E.01263
; LINE_WIDTH: 0.446824
G1 X70.156 Y45.552 E.02266
G1 X71.167 Y45.532 E.03331
; LINE_WIDTH: 0.493987
G1 X71.508 Y45.512 E.01256
; LINE_WIDTH: 0.528115
G1 F12984.488
G1 X71.681 Y45.498 E.00684
; LINE_WIDTH: 0.554968
G1 F12303.544
G1 X71.844 Y45.485 E.00682
; LINE_WIDTH: 0.547149
G1 F12494.331
G1 X72.071 Y45.177 E.01573
G1 X75.487 Y45.463 F30000
; LINE_WIDTH: 0.108045
G1 F13626
G1 X75.59 Y45.548 E.00071
; LINE_WIDTH: 0.138569
G1 X75.669 Y45.614 E.0008
; LINE_WIDTH: 0.170447
G1 X75.848 Y45.747 E.00232
G1 X75.99 Y45.725 F30000
; LINE_WIDTH: 0.128892
G1 F13626
G3 X75.63 Y45.651 I1.433 J-7.879 E.00258
G1 X77.66 Y45.731 F30000
; LINE_WIDTH: 0.183571
G1 F13626
G2 X78.552 Y45.497 I-4.794 J-20.063 E.01057
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.293138
G1 F13626
G3 X78.139 Y45.583 I-1.035 J-1.797 E.00317
; LINE_WIDTH: 0.260986
G1 X78.064 Y45.616 E.00145
; LINE_WIDTH: 0.235878
G1 X77.705 Y45.747 E.00602
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.33543
G1 F13626
G2 X78.733 Y45.079 I-.792 J-1.295 E.01508
G1 X78.744 Y45.064 E.00044
; LINE_WIDTH: 0.299059
G2 X78.851 Y44.875 I-2.631 J-1.61 E.00454
G1 X78.855 Y44.865 E.00021
; LINE_WIDTH: 0.24782
G2 X78.914 Y44.717 I-1.964 J-.863 E.00266
; LINE_WIDTH: 0.197128
G1 X79.009 Y44.389 E.0043
G1 X78.994 Y44.386 F30000
; LINE_WIDTH: 0.11234
G1 F13626
G3 X78.825 Y45.199 I-18.021 J-3.329 E.0047
G1 X78.994 Y42.719 F30000
; LINE_WIDTH: 0.112258
G1 F13626
G2 X78.93 Y42.392 I-8.298 J1.447 E.00188
G1 X78.907 Y42.446 F30000
; LINE_WIDTH: 0.138797
G1 F13626
G1 X78.834 Y42.353 E.00092
; LINE_WIDTH: 0.112303
G1 X78.76 Y42.261 E.00067
G1 X78.907 Y42.446 F30000
; LINE_WIDTH: 0.165082
G1 F13626
G1 X79.016 Y42.599 E.00187
G1 X76.176 Y40.503 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13626
G1 X74.547 Y40.503 E.05401
G1 X73.772 Y41.278 E.03637
G1 X73.772 Y41.002 E.00918
G1 X74.071 Y40.802 E.01193
G1 X75.089 Y41.82 E.04777
G2 X74.395 Y43.259 I2.041 J1.871 E.05374
G1 X73.455 Y40.726 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114318
G1 F13626
G1 X73.627 Y40.611 E.0012
G1 X73.813 Y40.358 F30000
; LINE_WIDTH: 0.120258
G1 F13626
G1 X73.91 Y40.315 E.00067
G1 X73.995 Y40.185 E.00098
; WIPE_START
G1 F15000
G1 X73.91 Y40.315 E-.44964
G1 X73.813 Y40.358 E-.31036
; WIPE_END
G1 E-.04 F1800
G1 X73.995 Y33.921 Z4.2 F30000
G1 Z3.8
G1 E.8 F1800
; LINE_WIDTH: 0.120429
G1 F13626
G1 X73.91 Y33.791 E.00098
G1 X73.809 Y33.747 E.0007
G1 X73.627 Y33.495 F30000
; LINE_WIDTH: 0.11424
G1 F13626
G1 X73.456 Y33.38 E.0012
G1 X74.395 Y30.847 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13626
G2 X75.089 Y32.285 I2.391 J-.267 E.054
G1 X74.071 Y33.304 E.04778
G1 X73.772 Y33.104 E.01192
G1 X73.772 Y32.827 E.00918
G1 X74.547 Y33.603 E.03637
G1 X76.176 Y33.603 E.05401
G1 X78.76 Y31.845 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112334
G1 F13626
G1 X78.834 Y31.753 E.00067
; LINE_WIDTH: 0.13892
G1 X78.907 Y31.66 E.00093
; LINE_WIDTH: 0.165194
G1 X79.016 Y31.507 E.00187
G1 X78.994 Y31.386 F30000
; LINE_WIDTH: 0.112261
G1 F13626
G3 X78.929 Y31.715 I-7.016 J-1.217 E.00189
G1 X78.994 Y29.719 F30000
; LINE_WIDTH: 0.112346
G1 F13626
G2 X78.825 Y28.908 I-18.561 J3.431 E.00469
G1 X78.744 Y29.042 F30000
; LINE_WIDTH: 0.335433
G1 F13626
G1 X78.733 Y29.026 E.00044
G2 X78.277 Y28.595 I-1.248 J.864 E.01508
; LINE_WIDTH: 0.293115
G2 X78.139 Y28.523 I-1.036 J1.799 E.00317
; LINE_WIDTH: 0.260943
G1 X78.064 Y28.49 E.00146
; LINE_WIDTH: 0.235856
G1 X77.704 Y28.359 E.00603
G1 X77.659 Y28.377 F30000
; LINE_WIDTH: 0.182315
G1 F13626
G1 X78.568 Y28.621 E.01068
G1 X78.744 Y29.042 F30000
; LINE_WIDTH: 0.299039
G1 F13626
G3 X78.851 Y29.231 I-2.617 J1.602 E.00454
G1 X78.855 Y29.241 E.00021
; LINE_WIDTH: 0.247741
G3 X78.914 Y29.388 I-1.956 J.859 E.00265
; LINE_WIDTH: 0.197185
G1 X79.009 Y29.717 E.0043
G1 X75.99 Y28.38 F30000
; LINE_WIDTH: 0.128841
G1 F13626
G2 X75.63 Y28.454 I1.563 J8.559 E.00257
G1 X75.669 Y28.493 F30000
; LINE_WIDTH: 0.138818
G1 F13626
G1 X75.578 Y28.568 E.00092
; LINE_WIDTH: 0.112295
G1 X75.487 Y28.643 E.00067
G1 X75.669 Y28.493 F30000
; LINE_WIDTH: 0.170424
G1 F13626
G1 X75.848 Y28.358 E.00233
G1 X72.071 Y28.929 F30000
; LINE_WIDTH: 0.547502
G1 F12485.589
G1 X71.844 Y28.621 E.01574
; LINE_WIDTH: 0.554958
G1 F12303.782
G1 X71.681 Y28.608 E.00681
; LINE_WIDTH: 0.528116
G1 F12984.455
G1 X71.509 Y28.594 E.00683
; LINE_WIDTH: 0.494019
G1 F13626
G1 X71.167 Y28.574 E.01257
; LINE_WIDTH: 0.446824
G1 X70.156 Y28.554 E.03331
G1 X69.467 Y28.574 E.02266
; LINE_WIDTH: 0.495081
G1 X69.125 Y28.595 E.01263
; LINE_WIDTH: 0.528875
G1 F12964.164
G1 X68.962 Y28.608 E.00647
; LINE_WIDTH: 0.549794
G1 F12429.134
G1 X68.799 Y28.621 E.00674
G1 X68.572 Y28.929 E.01581
G1 X65.071 Y28.586 F30000
; LINE_WIDTH: 0.112332
G1 F13626
G1 X64.976 Y28.515 E.00067
; LINE_WIDTH: 0.150643
G1 X64.757 Y28.358 E.00236
G1 X62.99 Y28.38 F30000
; LINE_WIDTH: 0.12884
G1 F13626
G2 X62.63 Y28.454 I1.561 J8.55 E.00257
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.138818
G1 F13626
G1 X62.578 Y28.568 E.00092
; LINE_WIDTH: 0.112295
G1 X62.487 Y28.643 E.00067
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.170424
G1 F13626
G1 X62.848 Y28.358 E.00233
G1 X61.675 Y29.309 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13626
G1 X61.81 Y29.08 E.00817
G1 X62.093 Y28.783 E.01262
G1 X62.001 Y28.665 E.00459
G1 X62.023 Y28.548 E.00367
G1 X60.932 Y28.547 E.03353
G1 X60.889 Y28.875 E.01017
G1 X61.287 Y29.2 E.01579
G1 X61.394 Y29.341 E.00543
G1 X61.569 Y29.254 E.00602
G1 X61.622 Y29.282 E.00183
G1 X61.469 Y29.759 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114509
G1 F13626
G3 X61.559 Y29.936 I-.43 J.33 E.00116
G1 X61.564 Y30.003 E.0004
G1 X61.627 Y31.471 F30000
; LINE_WIDTH: 0.146551
G1 F13626
G1 X61.758 Y31.662 E.00196
; LINE_WIDTH: 0.112309
G1 X61.828 Y31.758 E.00067
G1 X64.115 Y32.978 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13626
G2 X65.551 Y32.283 I-.305 J-2.46 E.05389
G1 X66.573 Y33.304 E.04793
G1 X66.372 Y33.603 E.01193
G1 X66.096 Y33.603 E.00916
G1 X66.871 Y32.827 E.03637
G1 X66.871 Y31.199 E.05401
G1 X67.188 Y33.379 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114255
G1 F13626
G1 X67.016 Y33.494 E.0012
G1 X66.764 Y33.747 F30000
; LINE_WIDTH: 0.114406
G1 F13626
G1 X66.65 Y33.915 E.00118
; WIPE_START
G1 F15000
G1 X66.764 Y33.747 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.198 Y35.303 Z4.2 F30000
G1 Z3.8
G1 E.8 F1800
; LINE_WIDTH: 0.547553
G1 F12484.322
G1 X61.89 Y35.531 E.01575
; LINE_WIDTH: 0.554963
G1 F12303.669
G1 X61.877 Y35.694 E.00681
; LINE_WIDTH: 0.528117
G1 F12984.415
G1 X61.863 Y35.866 E.00683
; LINE_WIDTH: 0.494019
G1 F13626
G1 X61.843 Y36.207 E.01257
; LINE_WIDTH: 0.446824
G1 X61.822 Y37.219 E.03331
G1 X61.843 Y37.907 E.02266
; LINE_WIDTH: 0.495072
G1 X61.864 Y38.249 E.01262
; LINE_WIDTH: 0.528863
G1 F12964.488
G1 X61.877 Y38.412 E.00647
; LINE_WIDTH: 0.549455
G1 F12437.456
G1 X61.89 Y38.575 E.00675
G1 X62.198 Y38.802 E.0158
; WIPE_START
G1 X61.89 Y38.575 E-.53258
G1 X61.877 Y38.412 E-.22742
; WIPE_END
G1 E-.04 F1800
G1 X57.909 Y31.892 Z4.2 F30000
G1 X57.822 Y31.747 Z4.2
G1 Z3.8
G1 E.8 F1800
; LINE_WIDTH: 0.43172
G1 F13626
G1 X57.822 Y28.747 E.09505
; LINE_WIDTH: 0.470635
G1 X57.855 Y28.586 E.00573
G1 X57.935 Y28.57 E.00287
; LINE_WIDTH: 0.448395
G1 X58.016 Y28.553 E.00272
; LINE_WIDTH: 0.432211
G3 X59.853 Y28.553 I.913 J71.998 E.05828
G1 X60.042 Y28.558 E.00598
; LINE_WIDTH: 0.473566
G3 X60.528 Y28.612 I-.291 J4.894 E.01717
; WIPE_START
G1 F14629.211
G1 X60.042 Y28.558 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X67.648 Y29.187 Z4.2 F30000
G1 X82.987 Y30.454 Z4.2
G1 Z3.8
G1 E.8 F1800
; LINE_WIDTH: 0.427749
G1 F13626
G2 X82.822 Y30.553 I.408 J.869 E.00604
G1 X82.822 Y33.358 E.08798
G1 X82.871 Y38.227 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13626
G1 X82.871 Y39.855 E.05401
G1 X82.327 Y40.399 E.02552
G1 X82.258 Y40.399 E.00228
G3 X82.124 Y40.603 I-.169 J.034 E.00899
G1 X81.547 Y40.603 E.01913
G1 X78.736 Y37.792 E.13186
G2 X78.736 Y36.314 I-8.011 J-.739 E.04909
G1 X81.547 Y33.503 E.13186
G1 X82.124 Y33.503 E.01913
G3 X82.26 Y33.707 I-.034 J.17 E.00902
G1 X82.327 Y33.707 E.00223
G1 X82.871 Y34.251 E.02551
G1 X82.871 Y35.879 E.05401
G1 X82.822 Y40.747 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.429606
G1 F13626
M73 P70 R4
G1 X82.821 Y43.556 E.08848
G2 X82.936 Y43.707 I.774 J-.47 E.00602
; CHANGE_LAYER
; Z_HEIGHT: 4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X82.821 Y43.556 E-.07241
G1 X82.821 Y41.746 E-.6876
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 20/40
; update layer progress
M73 L20
M991 S0 P19 ;notify layer change
G17
G3 Z4.2 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X70.404 Y41.653
G1 Z4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14009
G1 X70.384 Y41.652 E.00066
G3 X70.256 Y32.453 I-.058 J-4.6 E.47899
G3 X71.26 Y41.557 I.066 J4.6 E.45028
G3 X70.886 Y41.618 I-.934 J-4.504 E.0126
G1 X70.464 Y41.649 E.01402
G1 X70.688 Y41.241 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.379 Y41.262 E.00951
G3 X70.261 Y32.845 I-.049 J-4.209 E.40571
G3 X71.065 Y32.909 I-.065 J5.875 E.0248
G3 X70.838 Y41.231 I-.735 J4.144 E.36792
G1 X70.748 Y41.237 E.00277
; WIPE_START
M204 S10000
G1 X70.379 Y41.262 E-.14042
G1 X69.92 Y41.244 E-.17476
G1 X69.691 Y41.216 E-.08736
G1 X69.241 Y41.122 E-.17471
G1 X68.804 Y40.98 E-.17472
G1 X68.785 Y40.971 E-.00802
; WIPE_END
G1 E-.04 F1800
G1 X67.781 Y33.405 Z4.4 F30000
G1 X67.267 Y29.532 Z4.4
G1 Z4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14009
G1 X68.24 Y29.224 E.03384
G3 X70.16 Y28.952 I2.225 J8.804 E.06444
G3 X73.424 Y29.547 I.06 J8.926 E.1107
G1 X73.424 Y33.113 E.11828
G1 X72.35 Y32.595 E.03956
G2 X68.392 Y32.553 I-2.027 J4.465 E.13514
G1 X67.22 Y33.113 E.0431
G1 X67.22 Y29.557 E.11795
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.813 J7.836 E.08027
G3 X73.032 Y29.83 I.081 J8.208 E.08974
G1 X73.032 Y32.488 E.08168
G1 X72.512 Y32.238 E.01772
G2 X68.238 Y32.192 I-2.189 J4.871 E.13514
G2 X67.612 Y32.488 I2.996 J7.143 E.02129
G1 X67.612 Y29.89 E.07983
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.29781
G1 X68.942 Y29.467 E-.23426
G1 X69.536 Y29.384 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X65.579 Y31.692 Z4.4 F30000
G1 Z4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14009
G1 X65.476 Y31.847 E.00618
G3 X63.777 Y28.453 I-1.655 J-1.294 E.28063
G3 X65.793 Y31.279 I.038 J2.105 E.13539
G3 X65.678 Y31.535 I-1.971 J-.727 E.0093
G1 X65.611 Y31.641 E.00414
G1 X65.208 Y31.545 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.073 Y31.724 E.00688
G3 X63.785 Y28.845 I-1.244 J-1.171 E.20642
G3 X64.16 Y28.876 I.033 J1.831 E.01156
G3 X65.261 Y31.486 I-.331 J1.676 E.10258
G1 X65.248 Y31.5 E.00059
; WIPE_START
M204 S10000
G1 X65.073 Y31.724 E-.10784
G1 X64.845 Y31.923 E-.11497
G1 X64.588 Y32.082 E-.1149
G1 X64.307 Y32.193 E-.11488
G1 X64.01 Y32.253 E-.11486
G1 X63.708 Y32.259 E-.11489
G1 X63.506 Y32.228 E-.07766
; WIPE_END
G1 E-.04 F1800
G1 X62.825 Y39.83 Z4.4 F30000
G1 X62.8 Y40.107 Z4.4
G1 Z4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14009
G1 X62.492 Y39.135 E.03384
G3 X62.299 Y38.183 I9.256 J-2.376 E.03223
G3 X62.816 Y33.951 I8.624 J-1.094 E.1429
G1 X66.381 Y33.951 E.11828
G1 X65.864 Y35.025 E.03955
G2 X65.819 Y38.977 I4.465 J2.027 E.13495
G1 X66.381 Y40.155 E.04331
G1 X62.825 Y40.155 E.11796
G1 X63.099 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.392 J-2.71 E.17002
G1 X65.757 Y34.343 E.08168
G1 X65.506 Y34.862 E.01772
G2 X65.458 Y39.131 I4.871 J2.189 E.13495
G2 X65.757 Y39.763 I7.199 J-3.016 E.02148
G1 X63.159 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X62.87 Y39.034 E-.29781
G1 X62.736 Y38.433 E-.23426
G1 X62.652 Y37.839 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X65.914 Y43.46 Z4.4 F30000
G1 Z4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14009
G1 X65.918 Y43.646 E.00615
G3 X65.793 Y44.279 I-2.103 J-.088 E.02152
G3 X63.777 Y41.453 I-1.968 J-.729 E.30173
G3 X65.901 Y43.275 I.038 J2.105 E.10156
G1 X65.91 Y43.4 E.00416
G1 X65.528 Y43.53 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.523 Y43.78 E.0077
G3 X63.785 Y41.845 I-1.694 J-.227 E.23919
G3 X64.16 Y41.876 I.034 J1.829 E.01156
G3 X65.537 Y43.47 I-.331 J1.677 E.06972
; WIPE_START
M204 S10000
G1 X65.523 Y43.78 E-.11785
G1 X65.425 Y44.144 E-.14309
G1 X65.257 Y44.483 E-.14406
G1 X65.07 Y44.721 E-.11487
G1 X64.845 Y44.923 E-.11483
G1 X64.588 Y45.082 E-.1149
G1 X64.562 Y45.092 E-.01041
; WIPE_END
G1 E-.04 F1800
G1 X72.109 Y43.949 Z4.4 F30000
G1 X74.727 Y43.553 Z4.4
G1 Z4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14009
G1 X74.734 Y43.368 E.00614
G3 X76.777 Y41.453 I2.09 J.183 E.10168
G3 X78.793 Y44.279 I.038 J2.105 E.13539
G3 X74.735 Y43.738 I-1.968 J-.729 E.18776
G1 X74.73 Y43.613 E.00415
G1 X75.115 Y43.594 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.12 Y43.553 E.00127
G3 X76.785 Y41.845 I1.709 J.001 E.08114
G3 X77.16 Y41.876 I.034 J1.829 E.01156
G3 X75.146 Y43.853 I-.331 J1.677 E.22806
G1 X75.122 Y43.653 E.00616
; WIPE_START
M204 S10000
G1 X75.12 Y43.553 E-.03819
G1 X75.138 Y43.252 E-.11463
G1 X75.217 Y42.96 E-.11492
G1 X75.347 Y42.687 E-.11481
G1 X75.429 Y42.56 E-.05755
G1 X75.626 Y42.33 E-.11484
G1 X75.86 Y42.139 E-.11491
G1 X76.067 Y42.023 E-.09015
; WIPE_END
G1 E-.04 F1800
G1 X68.486 Y41.141 Z4.4 F30000
G1 X67.22 Y40.993 Z4.4
G1 Z4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14009
G1 X68.294 Y41.511 E.03956
G2 X72.451 Y41.462 I2.026 J-4.465 E.14244
G1 X73.424 Y40.993 E.03581
G1 X73.424 Y44.559 E.11829
G3 X71.452 Y45.076 I-3.395 J-8.931 E.06775
G3 X67.22 Y44.559 I-1.094 J-8.623 E.1429
G1 X67.22 Y41.053 E.11629
G1 X67.612 Y41.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X68.131 Y41.868 E.01772
G2 X72.622 Y41.815 I2.188 J-4.866 E.14243
G1 X73.032 Y41.617 E.01398
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.317 E.17009
G1 X67.612 Y41.677 E.07983
; WIPE_START
M204 S10000
G1 X68.131 Y41.868 E-.2103
G1 X68.798 Y42.119 E-.27077
G1 X69.259 Y42.235 E-.18064
G1 X69.515 Y42.27 E-.09829
; WIPE_END
G1 E-.04 F1800
G1 X74.262 Y40.155 Z4.4 F30000
G1 Z4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14009
G1 X74.78 Y39.081 E.03956
G2 X74.822 Y35.123 I-4.465 J-2.026 E.13514
G1 X74.262 Y33.951 E.0431
G1 X77.828 Y33.951 E.11828
G3 X78.345 Y35.923 I-8.931 J3.395 E.06775
G3 X77.827 Y40.155 I-8.623 J1.094 E.1429
G1 X74.322 Y40.155 E.11629
G1 X74.886 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.137 Y39.243 E.01773
G2 X75.182 Y34.969 I-4.871 J-2.189 E.13513
G2 X74.886 Y34.343 I-7.143 J2.996 E.02129
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.317 J2.71 E.17009
G1 X74.946 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X75.137 Y39.243 E-.21033
G1 X75.387 Y38.576 E-.27074
G1 X75.504 Y38.115 E-.18063
G1 X75.544 Y37.86 E-.0983
; WIPE_END
G1 E-.04 F1800
G1 X78.723 Y30.921 Z4.4 F30000
G1 X78.921 Y30.49 Z4.4
G1 Z4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14009
G1 X78.902 Y30.831 E.01131
G3 X78.793 Y31.279 I-2.088 J-.273 E.01536
G3 X76.777 Y28.453 I-1.971 J-.727 E.30227
G3 X78.916 Y30.43 I.038 J2.105 E.10673
G1 X78.528 Y30.525 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.523 Y30.78 E.00783
G3 X76.785 Y28.845 I-1.694 J-.227 E.23907
G3 X77.16 Y28.876 I.033 J1.831 E.01156
G3 X78.536 Y30.466 I-.331 J1.676 E.06958
; WIPE_START
M204 S10000
G1 X78.523 Y30.78 E-.11947
G1 X78.425 Y31.144 E-.14305
G1 X78.257 Y31.483 E-.14406
G1 X78.07 Y31.721 E-.11487
G1 X77.845 Y31.923 E-.11483
G1 X77.588 Y32.082 E-.1149
G1 X77.566 Y32.09 E-.00882
; WIPE_END
G1 E-.04 F1800
G1 X71.241 Y36.362 Z4.4 F30000
G1 X58.22 Y45.155 Z4.4
G1 Z4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14009
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.019 J-1.606 E.08238
G1 X61.424 Y30.537 E.43229
G2 X59.837 Y28.951 I-1.615 J.029 E.08225
G1 X58.22 Y28.951 E.05367
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12592
G1 X77.872 Y28.157 E.67831
G3 X79.22 Y29.564 I-.051 J1.398 E.07149
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.944 Y30.175 I.191 J1.79 E.01735
G3 X83.22 Y30.569 I-.134 J.386 E.01703
G1 X83.22 Y43.537 E.43018
G3 X82.806 Y43.951 I-.402 J.012 E.02175
G1 X82.424 Y43.951 E.01267
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.11911
G3 X77.81 Y45.951 I-1.408 J.001 E.07345
G1 X57.424 Y45.951 E.67626
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.009 J-1.213 E.05802
G1 X61.032 Y30.547 E.39979
G2 X59.827 Y29.343 I-1.22 J.016 E.05793
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X77.887 Y27.765 E.64082
G3 X79.612 Y29.557 I-.066 J1.79 E.08447
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.904 Y29.767 I.392 J8.339 E.02682
G3 X83.612 Y30.558 I-.096 J.797 E.03562
G1 X83.612 Y43.547 E.39911
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.0985
G3 X77.817 Y46.343 I-1.803 J-.008 E.08649
G1 X57.032 Y46.343 E.63869
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46247
G1 X60.073 Y44.737 E-.09404
G1 X60.314 Y44.659 E-.09614
G1 X60.427 Y44.601 E-.04815
G1 X60.553 Y44.509 E-.0592
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z4.4 F30000
G1 Z4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.470633
G1 F14009
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432212
G2 X59.853 Y45.553 I.913 J-71.927 E.05828
G1 X60.042 Y45.547 E.00599
; LINE_WIDTH: 0.473577
G2 X60.528 Y45.494 I-.292 J-4.897 E.01717
G1 X61.67 Y44.799 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F14009
G1 X61.55 Y44.849 E.00397
G1 X61.388 Y44.761 E.00567
G1 X61.139 Y45.051 E.01173
G1 X60.888 Y45.226 E.00942
G1 X60.932 Y45.559 E.01031
G1 X62.019 Y45.559 E.03341
G1 X61.995 Y45.433 E.00394
G3 X62.089 Y45.318 I.456 J.276 E.00456
G1 X61.781 Y44.988 E.01389
G1 X61.7 Y44.85 E.0049
G1 X61.469 Y44.347 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114509
G1 F14009
G2 X61.559 Y44.17 I-.43 J-.329 E.00116
G1 X61.564 Y44.102 E.0004
G1 X61.627 Y42.635 F30000
; LINE_WIDTH: 0.146484
G1 F14009
G1 X61.758 Y42.444 E.00196
; LINE_WIDTH: 0.112296
G1 X61.827 Y42.348 E.00067
G1 X64.116 Y41.12 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14009
G3 X65.551 Y41.824 I-.345 J2.518 E.05391
G1 X66.573 Y40.801 E.04795
G1 X66.372 Y40.503 E.01193
G1 X66.096 Y40.503 E.00915
G1 X66.871 Y41.279 E.03637
G1 X66.871 Y42.907 E.05401
G1 X67.188 Y40.726 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114221
G1 F14009
G1 X67.016 Y40.612 E.0012
G1 X66.763 Y40.358 F30000
; LINE_WIDTH: 0.114444
G1 F14009
G1 X66.65 Y40.19 E.00118
; WIPE_START
G1 F15000
G1 X66.763 Y40.358 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.198 Y38.802 Z4.4 F30000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.549808
G1 F12428.785
G1 X61.89 Y38.575 E.01581
G1 X61.877 Y38.412 E.00675
; LINE_WIDTH: 0.528875
G1 F12964.164
G1 X61.864 Y38.249 E.00647
; LINE_WIDTH: 0.495081
G1 F13933.092
G1 X61.843 Y37.907 E.01263
; LINE_WIDTH: 0.446822
G1 F14009
G1 X61.822 Y37.219 E.02266
G1 X61.843 Y36.207 E.03331
; LINE_WIDTH: 0.493999
G1 F13966.508
G1 X61.863 Y35.866 E.01257
; LINE_WIDTH: 0.528101
G1 F12984.862
G1 X61.877 Y35.694 E.00683
; LINE_WIDTH: 0.554955
G1 F12303.852
G1 X61.89 Y35.531 E.00682
; LINE_WIDTH: 0.547512
G1 F12485.353
G1 X62.198 Y35.303 E.01574
G1 X61.827 Y31.758 F30000
; LINE_WIDTH: 0.112261
G1 F14009
G1 X61.758 Y31.662 E.00067
; LINE_WIDTH: 0.146513
G1 X61.627 Y31.471 E.00196
G1 X61.593 Y29.968 F30000
; LINE_WIDTH: 0.116537
G1 F14009
G1 X61.469 Y29.759 E.00145
G1 X61.678 Y29.309 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F14009
G1 X61.81 Y29.08 E.00812
G1 X62.093 Y28.783 E.01262
G1 X62.001 Y28.665 E.0046
G1 X62.023 Y28.548 E.00366
G1 X60.932 Y28.547 E.03352
G1 X60.889 Y28.875 E.01017
G1 X61.291 Y29.203 E.01595
G1 X61.395 Y29.34 E.00529
G1 X61.572 Y29.253 E.00605
G1 X61.625 Y29.281 E.00182
G1 X62.487 Y28.643 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112273
G1 F14009
G1 X62.578 Y28.568 E.00067
; LINE_WIDTH: 0.138781
G1 X62.669 Y28.493 E.00092
; LINE_WIDTH: 0.170412
G1 X62.848 Y28.358 E.00233
G1 X62.99 Y28.38 F30000
; LINE_WIDTH: 0.128805
G1 F14009
G2 X62.63 Y28.454 I1.635 J8.939 E.00257
G1 X60.528 Y28.612 F30000
; LINE_WIDTH: 0.473566
G1 F14009
G2 X60.042 Y28.558 I-.778 J4.84 E.01717
; LINE_WIDTH: 0.432211
G1 X59.853 Y28.553 E.00598
G2 X58.016 Y28.553 I-.924 J71.998 E.05828
; LINE_WIDTH: 0.448395
G1 X57.935 Y28.57 E.00272
; LINE_WIDTH: 0.470635
G1 X57.855 Y28.586 E.00287
G1 X57.822 Y28.747 E.00573
; LINE_WIDTH: 0.43172
G1 X57.822 Y31.747 E.09505
; WIPE_START
G1 F15000
G1 X57.822 Y29.747 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X64.757 Y28.358 Z4.4 F30000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.150642
G1 F14009
G1 X64.977 Y28.515 E.00236
; LINE_WIDTH: 0.112334
G1 X65.071 Y28.586 E.00067
G1 X66.871 Y31.199 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14009
G1 X66.871 Y32.827 E.05401
G1 X66.096 Y33.603 E.03637
G1 X66.372 Y33.603 E.00916
G1 X66.573 Y33.304 E.01193
G1 X65.553 Y32.285 E.04784
G3 X64.115 Y32.978 I-1.821 J-1.938 E.05378
G1 X66.65 Y33.915 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114409
G1 F14009
G1 X66.763 Y33.747 E.00118
G1 X67.016 Y33.494 F30000
; LINE_WIDTH: 0.114253
G1 F14009
G1 X67.188 Y33.379 E.0012
; WIPE_START
G1 F15000
G1 X67.016 Y33.494 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.572 Y28.929 Z4.4 F30000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.549808
G1 F12428.785
G1 X68.799 Y28.621 E.01581
G1 X68.962 Y28.608 E.00675
; LINE_WIDTH: 0.528875
G1 F12964.164
G1 X69.125 Y28.595 E.00647
; LINE_WIDTH: 0.495081
G1 F13933.092
G1 X69.467 Y28.574 E.01263
; LINE_WIDTH: 0.446822
G1 F14009
G1 X70.156 Y28.554 E.02266
G1 X71.167 Y28.574 E.03331
; LINE_WIDTH: 0.493999
G1 F13966.508
G1 X71.509 Y28.594 E.01257
; LINE_WIDTH: 0.528102
G1 F12984.82
G1 X71.681 Y28.608 E.00683
; LINE_WIDTH: 0.55496
G1 F12303.737
G1 X71.844 Y28.621 E.00682
; LINE_WIDTH: 0.547566
G1 F12484.016
G1 X72.071 Y28.929 E.01574
G1 X75.487 Y28.643 F30000
; LINE_WIDTH: 0.112273
G1 F14009
G1 X75.578 Y28.568 E.00067
; LINE_WIDTH: 0.138781
G1 X75.669 Y28.493 E.00092
; LINE_WIDTH: 0.170412
G1 X75.848 Y28.358 E.00233
G1 X75.99 Y28.38 F30000
; LINE_WIDTH: 0.128805
G1 F14009
G2 X75.63 Y28.454 I1.637 J8.949 E.00257
G1 X77.66 Y28.372 F30000
; LINE_WIDTH: 0.177267
G1 F14009
G3 X78.572 Y28.625 I-5.182 J20.483 E.01036
G1 X78.277 Y28.595 F30000
; LINE_WIDTH: 0.335436
G1 F14009
G3 X78.733 Y29.026 I-.79 J1.294 E.01509
G1 X78.744 Y29.042 E.00044
; LINE_WIDTH: 0.299051
G3 X78.851 Y29.231 I-2.625 J1.607 E.00454
G1 X78.855 Y29.241 E.00021
; LINE_WIDTH: 0.24776
G3 X78.914 Y29.388 I-1.943 J.854 E.00266
; LINE_WIDTH: 0.197157
G1 X79.009 Y29.717 E.0043
G1 X78.994 Y29.719 F30000
; LINE_WIDTH: 0.112351
G1 F14009
G2 X78.825 Y28.907 I-18.049 J3.335 E.0047
G1 X78.277 Y28.595 F30000
; LINE_WIDTH: 0.293139
G1 F14009
G2 X78.139 Y28.523 I-1.035 J1.798 E.00316
; LINE_WIDTH: 0.260989
G1 X78.064 Y28.49 E.00146
; LINE_WIDTH: 0.236046
G1 X77.704 Y28.359 E.00603
G1 X78.994 Y31.386 F30000
; LINE_WIDTH: 0.112217
G1 F14009
G3 X78.93 Y31.714 I-8.058 J-1.404 E.00188
G1 X78.907 Y31.66 F30000
; LINE_WIDTH: 0.138851
G1 F14009
M73 P71 R4
G1 X78.834 Y31.753 E.00092
; LINE_WIDTH: 0.112321
G1 X78.76 Y31.845 E.00067
G1 X78.907 Y31.66 F30000
; LINE_WIDTH: 0.165141
G1 F14009
G1 X79.016 Y31.507 E.00187
G1 X76.176 Y33.603 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14009
G1 X74.547 Y33.603 E.05401
G1 X73.772 Y32.827 E.03637
G1 X73.772 Y33.104 E.00918
G1 X74.071 Y33.304 E.01192
G1 X75.089 Y32.285 E.04777
G3 X74.395 Y30.847 I1.807 J-1.758 E.0539
G1 X73.456 Y33.38 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114278
G1 F14009
G1 X73.627 Y33.495 E.0012
G1 X73.809 Y33.747 F30000
; LINE_WIDTH: 0.120425
G1 F14009
G1 X73.91 Y33.791 E.0007
G1 X73.995 Y33.921 E.00098
; WIPE_START
G1 F15000
G1 X73.91 Y33.791 E-.44408
G1 X73.809 Y33.747 E-.31592
; WIPE_END
G1 E-.04 F1800
G1 X73.995 Y40.185 Z4.4 F30000
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.120372
G1 F14009
G1 X73.91 Y40.315 E.00098
G1 X73.809 Y40.357 E.00069
G1 X73.627 Y40.611 F30000
; LINE_WIDTH: 0.114162
G1 F14009
G1 X73.456 Y40.725 E.00119
G1 X74.395 Y43.259 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14009
G3 X75.089 Y41.82 I2.501 J.32 E.0539
G1 X74.071 Y40.802 E.04778
G1 X73.772 Y41.002 E.01192
G1 X73.772 Y41.278 E.00919
G1 X74.547 Y40.503 E.03637
G1 X76.176 Y40.503 E.05401
G1 X78.761 Y42.261 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112275
G1 F14009
G1 X78.834 Y42.353 E.00067
; LINE_WIDTH: 0.138752
G1 X78.907 Y42.446 E.00092
; LINE_WIDTH: 0.165034
G1 X79.016 Y42.599 E.00187
G1 X78.994 Y42.719 F30000
; LINE_WIDTH: 0.112259
G1 F14009
G2 X78.93 Y42.392 I-8.056 J1.403 E.00188
G1 X78.994 Y44.386 F30000
; LINE_WIDTH: 0.112291
G1 F14009
G3 X78.824 Y45.199 I-18.065 J-3.339 E.00469
G1 X78.744 Y45.064 F30000
; LINE_WIDTH: 0.299044
G1 F14009
G2 X78.851 Y44.875 I-2.633 J-1.611 E.00454
G1 X78.855 Y44.865 E.00021
; LINE_WIDTH: 0.247723
G2 X78.914 Y44.717 I-1.955 J-.859 E.00266
; LINE_WIDTH: 0.197159
G1 X79.009 Y44.389 E.0043
G1 X78.744 Y45.064 F30000
; LINE_WIDTH: 0.335448
G1 F14009
G1 X78.733 Y45.079 E.00044
G3 X78.277 Y45.511 I-1.248 J-.864 E.01508
; LINE_WIDTH: 0.2932
G3 X78.14 Y45.583 I-1.039 J-1.806 E.00317
; LINE_WIDTH: 0.261008
G1 X78.064 Y45.616 E.00146
; LINE_WIDTH: 0.235859
G1 X77.704 Y45.747 E.00602
G1 X77.66 Y45.731 F30000
; LINE_WIDTH: 0.183552
G1 F14009
G2 X78.552 Y45.497 I-4.782 J-20.019 E.01057
G1 X75.99 Y45.725 F30000
; LINE_WIDTH: 0.128892
G1 F14009
G3 X75.63 Y45.651 I1.463 J-8.036 E.00258
G1 X75.669 Y45.613 F30000
; LINE_WIDTH: 0.138599
G1 F14009
G1 X75.59 Y45.548 E.0008
; LINE_WIDTH: 0.108056
G1 X75.487 Y45.462 E.00071
G1 X75.669 Y45.613 F30000
; LINE_WIDTH: 0.170457
G1 F14009
G1 X75.848 Y45.747 E.00232
G1 X72.071 Y45.176 F30000
; LINE_WIDTH: 0.547652
G1 F12481.89
G1 X71.844 Y45.485 E.01576
; LINE_WIDTH: 0.554959
G1 F12303.768
G1 X71.681 Y45.498 E.00681
; LINE_WIDTH: 0.528125
G1 F12984.206
G1 X71.509 Y45.511 E.00683
; LINE_WIDTH: 0.493996
G1 F13966.607
G1 X71.167 Y45.532 E.01257
; LINE_WIDTH: 0.446822
G1 F14009
G1 X70.156 Y45.552 E.03331
G1 X69.467 Y45.531 E.02266
; LINE_WIDTH: 0.495084
G1 F13932.997
G1 X69.125 Y45.511 E.01263
; LINE_WIDTH: 0.528854
G1 F12964.725
G1 X68.962 Y45.498 E.00647
; LINE_WIDTH: 0.549782
G1 F12429.426
G1 X68.799 Y45.485 E.00675
G1 X68.572 Y45.177 E.01581
G1 X65.071 Y45.52 F30000
; LINE_WIDTH: 0.112278
G1 F14009
G1 X64.976 Y45.591 E.00067
; LINE_WIDTH: 0.150552
G1 X64.757 Y45.747 E.00236
G1 X62.99 Y45.725 F30000
; LINE_WIDTH: 0.128892
G1 F14009
G3 X62.63 Y45.651 I1.462 J-8.031 E.00258
G1 X62.669 Y45.613 F30000
; LINE_WIDTH: 0.170457
G1 F14009
G1 X62.848 Y45.747 E.00232
G1 X62.669 Y45.613 F30000
; LINE_WIDTH: 0.138599
G1 F14009
G1 X62.59 Y45.548 E.0008
; LINE_WIDTH: 0.108056
G1 X62.487 Y45.462 E.00071
G1 X57.822 Y45.358 F30000
; LINE_WIDTH: 0.43172
G1 F14009
G1 X57.822 Y42.358 E.09505
; WIPE_START
G1 F15000
G1 X57.822 Y44.358 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X65.45 Y44.112 Z4.4 F30000
G1 X82.82 Y43.552 Z4.4
G1 Z4
G1 E.8 F1800
; LINE_WIDTH: 0.431707
G1 F14009
G1 X82.822 Y40.747 E.08885
G1 X82.82 Y43.552 F30000
; LINE_WIDTH: 0.409039
G1 F14009
G1 X82.899 Y43.609 E.0029
; LINE_WIDTH: 0.370063
G1 X82.977 Y43.666 E.00259
G1 X82.871 Y35.879 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14009
G1 X82.871 Y34.251 E.05401
G1 X82.327 Y33.707 E.02551
G1 X82.26 Y33.707 E.00223
G2 X82.124 Y33.503 I-.17 J-.033 E.00902
G1 X81.547 Y33.503 E.01913
G1 X78.738 Y36.312 E.13178
G3 X78.736 Y37.792 I-9.82 J.728 E.04912
G1 X81.547 Y40.603 E.13186
G1 X82.124 Y40.603 E.01913
G2 X82.258 Y40.399 I-.035 J-.169 E.00897
G1 X82.327 Y40.399 E.00231
G1 X82.871 Y39.855 E.02552
G1 X82.871 Y38.227 E.05401
G1 X82.822 Y33.358 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.427764
G1 F14009
G1 X82.821 Y30.553 E.08797
G3 X82.95 Y30.41 I.655 J.462 E.00605
; CHANGE_LAYER
; Z_HEIGHT: 4.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X82.821 Y30.553 E-.07314
G1 X82.822 Y32.361 E-.68687
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 21/40
; update layer progress
M73 L21
M991 S0 P20 ;notify layer change
G17
G3 Z4.4 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X70.404 Y41.653
G1 Z4.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13650
G1 X70.385 Y41.655 E.00066
G3 X70.262 Y32.453 I-.054 J-4.601 E.47903
G3 X71.134 Y32.523 I-.081 J6.46 E.02907
G3 X70.886 Y41.621 I-.804 J4.531 E.43425
G1 X70.464 Y41.649 E.01403
G1 X70.705 Y41.24 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.379 Y41.262 E.01004
G3 X70.267 Y32.845 I-.049 J-4.209 E.40589
G3 X71.065 Y32.909 I-.074 J5.908 E.02463
G3 X70.838 Y41.232 I-.735 J4.144 E.36795
G1 X70.765 Y41.236 E.00224
; WIPE_START
M204 S10000
G1 X70.379 Y41.262 E-.14698
G1 X69.92 Y41.244 E-.17477
G1 X69.465 Y41.175 E-.17474
G1 X69.021 Y41.057 E-.17471
G1 X68.803 Y40.973 E-.0888
; WIPE_END
G1 E-.04 F1800
G1 X67.788 Y33.408 Z4.6 F30000
G1 X67.267 Y29.532 Z4.6
G1 Z4.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13650
G1 X68.24 Y29.224 E.03384
G3 X70.16 Y28.952 I2.225 J8.803 E.06444
G3 X73.424 Y29.547 I.06 J8.926 E.1107
G1 X73.424 Y33.113 E.11828
G1 X72.35 Y32.595 E.03955
G2 X68.397 Y32.55 I-2.027 J4.465 E.13495
G1 X67.22 Y33.113 E.0433
G1 X67.22 Y29.557 E.11795
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.813 J7.835 E.08027
G3 X73.032 Y29.83 I.081 J8.208 E.08974
G1 X73.032 Y32.488 E.08168
G1 X72.512 Y32.238 E.01772
G2 X68.243 Y32.19 I-2.189 J4.871 E.13495
G2 X67.612 Y32.488 I3.016 J7.199 E.02148
G1 X67.612 Y29.89 E.07983
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.29781
G1 X68.942 Y29.467 E-.23426
G1 X69.536 Y29.384 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X65.471 Y31.843 Z4.6 F30000
G1 Z4.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13650
G1 X65.353 Y31.986 E.00616
G3 X64.326 Y32.592 I-1.538 J-1.432 E.0401
G3 X61.885 Y31.366 I-.498 J-2.052 E.09855
G3 X63.774 Y28.453 I1.949 J-.805 E.13529
G3 X65.58 Y31.693 I.041 J2.101 E.15081
G1 X65.507 Y31.795 E.00415
G1 X65.199 Y31.559 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.173 Y31.609 E.00175
G3 X63.782 Y28.845 I-1.344 J-1.056 E.21104
G3 X64.16 Y28.876 I.037 J1.831 E.01167
G3 X65.338 Y31.355 I-.331 J1.677 E.09792
G1 X65.233 Y31.51 E.00574
; WIPE_START
M204 S10000
G1 X65.173 Y31.609 E-.04434
G1 X64.962 Y31.827 E-.11507
G1 X64.72 Y32.008 E-.11487
G1 X64.45 Y32.144 E-.11488
G1 X64.232 Y32.211 E-.08679
G1 X64.01 Y32.253 E-.08553
G1 X63.708 Y32.259 E-.11489
G1 X63.491 Y32.225 E-.08364
; WIPE_END
G1 E-.04 F1800
G1 X62.825 Y39.829 Z4.6 F30000
G1 X62.801 Y40.107 Z4.6
G1 Z4.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13650
G1 X62.498 Y39.133 E.03383
G3 X62.35 Y38.503 I11.569 J-3.04 E.02149
G3 X62.816 Y33.951 I8.51 J-1.429 E.15362
G1 X66.381 Y33.951 E.11828
G1 X65.863 Y35.025 E.03956
G2 X65.821 Y38.983 I4.465 J2.027 E.13514
G1 X66.381 Y40.155 E.0431
G1 X62.826 Y40.155 E.11795
G1 X63.099 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.392 J-2.71 E.17002
G1 X65.757 Y34.343 E.08168
G1 X65.506 Y34.862 E.01772
G2 X65.461 Y39.137 I4.871 J2.189 E.13514
G2 X65.757 Y39.763 I7.143 J-2.996 E.02129
G1 X63.159 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X62.87 Y39.034 E-.29781
G1 X62.736 Y38.433 E-.23426
G1 X62.652 Y37.839 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X65.921 Y43.49 Z4.6 F30000
G1 Z4.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13650
G1 X65.914 Y43.832 E.01135
G3 X63.774 Y41.453 I-2.083 J-.279 E.31728
G3 X64.237 Y41.492 I.045 J2.248 E.01547
G3 X65.929 Y43.432 I-.406 J2.062 E.09188
G1 X65.528 Y43.524 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.523 Y43.78 E.00788
G3 X63.782 Y41.845 I-1.694 J-.227 E.23903
G3 X64.16 Y41.876 I.037 J1.829 E.01167
G3 X65.536 Y43.465 I-.331 J1.677 E.06954
; WIPE_START
M204 S10000
G1 X65.523 Y43.78 E-.11996
G1 X65.45 Y44.074 E-.11512
G1 X65.333 Y44.353 E-.11485
G1 X65.169 Y44.606 E-.11488
G1 X64.962 Y44.827 E-.11486
G1 X64.845 Y44.923 E-.05756
G1 X64.588 Y45.082 E-.11482
G1 X64.568 Y45.089 E-.00795
; WIPE_END
G1 E-.04 F1800
G1 X67.22 Y40.993 Z4.6 F30000
G1 Z4.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13650
G1 X68.293 Y41.511 E.03955
G2 X72.246 Y41.556 I2.027 J-4.465 E.13495
G1 X73.424 Y40.993 E.0433
G1 X73.424 Y44.559 E.11828
G3 X71.452 Y45.076 I-3.395 J-8.928 E.06775
G3 X67.22 Y44.559 I-1.094 J-8.624 E.1429
G1 X67.22 Y41.053 E.11629
G1 X67.612 Y41.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X68.131 Y41.868 E.01772
G2 X72.4 Y41.916 I2.189 J-4.871 E.13495
G2 X73.032 Y41.617 I-3.016 J-7.199 E.02148
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.316 E.17009
G1 X67.612 Y41.677 E.07984
; WIPE_START
M204 S10000
G1 X68.131 Y41.868 E-.21029
G1 X68.798 Y42.119 E-.27078
G1 X69.259 Y42.235 E-.18063
G1 X69.515 Y42.276 E-.0983
; WIPE_END
G1 E-.04 F1800
G1 X74.722 Y43.583 Z4.6 F30000
G1 Z4.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13650
G1 X74.727 Y43.553 E.00102
G3 X76.774 Y41.453 I2.102 J.001 E.10764
G3 X76.049 Y45.506 I.043 J2.099 E.24631
G3 X74.759 Y43.922 I.781 J-1.952 E.07076
G1 X74.728 Y43.643 E.00931
G1 X75.115 Y43.589 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.12 Y43.553 E.00112
G3 X76.782 Y41.845 I1.709 J0 E.08104
G3 X77.16 Y41.876 I.037 J1.829 E.01167
G3 X75.147 Y43.852 I-.331 J1.677 E.228
G1 X75.122 Y43.648 E.00632
; WIPE_START
M204 S10000
G1 X75.12 Y43.553 E-.03628
G1 X75.138 Y43.252 E-.11465
G1 X75.247 Y42.889 E-.14402
G1 X75.429 Y42.56 E-.1428
G1 X75.626 Y42.33 E-.11487
G1 X75.86 Y42.139 E-.11485
G1 X76.072 Y42.02 E-.09253
; WIPE_END
G1 E-.04 F1800
G1 X74.262 Y40.155 Z4.6 F30000
G1 Z4.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13650
G1 X74.78 Y39.081 E.03955
G2 X74.824 Y35.129 I-4.465 J-2.027 E.13495
G1 X74.262 Y33.951 E.0433
G1 X77.827 Y33.951 E.11828
G3 X78.345 Y35.923 I-8.928 J3.395 E.06775
G3 X77.828 Y40.155 I-8.624 J1.094 E.1429
G1 X74.322 Y40.155 E.11629
G1 X74.886 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.137 Y39.244 E.01772
G2 X75.185 Y34.975 I-4.823 J-2.189 E.13502
G2 X74.886 Y34.343 I-7.199 J3.016 E.02148
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.316 J2.71 E.17009
G1 X74.946 Y39.763 E.07984
; WIPE_START
M204 S10000
G1 X75.137 Y39.244 E-.21021
G1 X75.314 Y38.802 E-.18073
G1 X75.451 Y38.347 E-.18059
G1 X75.546 Y37.882 E-.18057
G1 X75.548 Y37.861 E-.00789
; WIPE_END
G1 E-.04 F1800
G1 X78.708 Y30.913 Z4.6 F30000
G1 X78.914 Y30.46 Z4.6
G1 Z4.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13650
G1 X78.914 Y30.646 E.00615
G3 X77.326 Y32.592 I-2.099 J-.092 E.08931
G3 X74.885 Y31.366 I-.498 J-2.052 E.09855
G3 X76.774 Y28.453 I1.949 J-.805 E.13529
G3 X78.898 Y30.276 I.041 J2.101 E.10161
G1 X78.909 Y30.401 E.00416
G1 X78.528 Y30.527 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.523 Y30.78 E.00777
G3 X76.782 Y28.845 I-1.694 J-.227 E.23903
G3 X77.16 Y28.876 I.037 J1.831 E.01167
G3 X78.536 Y30.468 I-.331 J1.677 E.06965
; WIPE_START
M204 S10000
G1 X78.523 Y30.78 E-.11872
G1 X78.45 Y31.074 E-.11509
G1 X78.333 Y31.353 E-.11485
G1 X78.169 Y31.606 E-.11488
G1 X77.962 Y31.827 E-.11489
G1 X77.845 Y31.923 E-.0575
G1 X77.588 Y32.082 E-.11484
G1 X77.565 Y32.091 E-.00924
; WIPE_END
G1 E-.04 F1800
G1 X71.24 Y36.362 Z4.6 F30000
G1 X58.22 Y45.155 Z4.6
G1 Z4.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13650
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.036 J-1.622 E.08216
G1 X61.424 Y30.537 E.43229
G2 X59.837 Y28.951 I-1.615 J.029 E.08225
G1 X58.22 Y28.951 E.05367
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12592
G1 X77.876 Y28.157 E.67843
G3 X79.22 Y29.564 I-.063 J1.405 E.07126
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.944 Y30.175 I.191 J1.788 E.01735
G3 X83.22 Y30.569 I-.127 J.381 E.01707
G1 X83.22 Y43.537 E.43018
G3 X82.806 Y43.951 I-.402 J.012 E.02174
G1 X82.424 Y43.951 E.01267
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.11911
G3 X77.81 Y45.951 I-1.401 J.008 E.07356
G1 X57.424 Y45.951 E.67626
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.021 J-1.226 E.05786
G1 X61.032 Y30.547 E.3998
G2 X59.827 Y29.343 I-1.22 J.016 E.05793
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X77.89 Y27.766 E.64093
G3 X79.612 Y29.557 I-.07 J1.79 E.08435
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.904 Y29.767 I.392 J8.323 E.02682
G3 X83.612 Y30.558 I-.086 J.789 E.03572
G1 X83.612 Y43.547 E.39911
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.0985
G3 X77.817 Y46.343 I-1.793 J.001 E.08661
G1 X57.032 Y46.343 E.63869
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46248
G1 X60.073 Y44.737 E-.09405
G1 X60.314 Y44.659 E-.0961
G1 X60.479 Y44.567 E-.07165
G1 X60.554 Y44.511 E-.03573
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z4.6 F30000
G1 Z4.2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.43172
G1 F13650
G1 X57.822 Y42.358 E.09505
G1 X57.822 Y45.358 F30000
; LINE_WIDTH: 0.470633
G1 F13650
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432212
G2 X59.853 Y45.553 I.913 J-71.928 E.05828
G1 X60.042 Y45.547 E.00599
; LINE_WIDTH: 0.473573
G2 X60.528 Y45.494 I-.291 J-4.892 E.01717
G1 X61.676 Y44.798 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13650
G1 X61.552 Y44.85 E.00414
G1 X61.388 Y44.761 E.00571
G1 X61.141 Y45.048 E.01164
G1 X60.887 Y45.221 E.00943
G1 X60.932 Y45.559 E.01048
G1 X62.019 Y45.559 E.03341
G1 X61.995 Y45.433 E.00394
G3 X62.089 Y45.318 I.452 J.274 E.00455
G1 X61.781 Y44.987 E.01388
G1 X61.705 Y44.85 E.00483
G1 X61.509 Y45.165 F30000
; LINE_WIDTH: 0.3807
G1 F13650
G1 X61.445 Y45.201 E.00201
G1 X61.493 Y45.229 E.00152
G1 X61.469 Y44.346 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.116545
G1 F13650
G1 X61.593 Y44.138 E.00145
G1 X61.627 Y42.635 F30000
; LINE_WIDTH: 0.146483
G1 F13650
G1 X61.758 Y42.444 E.00196
; LINE_WIDTH: 0.112278
G1 X61.827 Y42.348 E.00067
G1 X62.487 Y45.462 F30000
; LINE_WIDTH: 0.108061
G1 F13650
G1 X62.59 Y45.548 E.00071
; LINE_WIDTH: 0.138634
G1 X62.669 Y45.614 E.0008
; LINE_WIDTH: 0.170483
G1 X62.848 Y45.747 E.00232
G1 X62.99 Y45.725 F30000
; LINE_WIDTH: 0.12888
G1 F13650
G3 X62.63 Y45.651 I1.465 J-8.045 E.00258
G1 X64.757 Y45.747 F30000
; LINE_WIDTH: 0.150652
G1 F13650
G1 X64.977 Y45.591 E.00236
; LINE_WIDTH: 0.112301
G1 X65.071 Y45.52 E.00067
G1 X66.871 Y42.907 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13650
G1 X66.871 Y41.278 E.05401
G1 X66.096 Y40.503 E.03637
G1 X66.372 Y40.503 E.00915
G1 X66.573 Y40.801 E.01193
G1 X65.55 Y41.825 E.048
G2 X64.116 Y41.12 I-1.773 J1.798 E.0539
G1 X66.65 Y40.19 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114464
G1 F13650
G1 X66.763 Y40.358 E.00118
G1 X67.016 Y40.612 F30000
; LINE_WIDTH: 0.114203
G1 F13650
G1 X67.188 Y40.726 E.0012
; WIPE_START
G1 F15000
M73 P72 R4
G1 X67.016 Y40.612 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.572 Y45.177 Z4.6 F30000
G1 Z4.2
G1 E.8 F1800
; LINE_WIDTH: 0.549782
G1 F12429.426
G1 X68.799 Y45.485 E.01581
G1 X68.962 Y45.498 E.00675
; LINE_WIDTH: 0.528854
G1 F12964.725
G1 X69.125 Y45.511 E.00647
; LINE_WIDTH: 0.495084
G1 F13650
G1 X69.467 Y45.531 E.01263
; LINE_WIDTH: 0.446822
G1 X70.156 Y45.552 E.02266
G1 X71.167 Y45.532 E.03331
; LINE_WIDTH: 0.493996
G1 X71.509 Y45.511 E.01257
; LINE_WIDTH: 0.528125
G1 F12984.206
G1 X71.681 Y45.498 E.00683
; LINE_WIDTH: 0.554959
G1 F12303.768
G1 X71.844 Y45.485 E.00681
; LINE_WIDTH: 0.547689
G1 F12480.957
G1 X72.071 Y45.177 E.01575
G1 X75.487 Y45.463 F30000
; LINE_WIDTH: 0.108052
G1 F13650
G1 X75.59 Y45.548 E.00071
; LINE_WIDTH: 0.138579
G1 X75.669 Y45.613 E.0008
; LINE_WIDTH: 0.170446
G1 X75.848 Y45.747 E.00232
G1 X75.99 Y45.725 F30000
; LINE_WIDTH: 0.128834
G1 F13650
G3 X75.63 Y45.651 I1.432 J-7.871 E.00258
G1 X77.66 Y45.731 F30000
; LINE_WIDTH: 0.183577
G1 F13650
G2 X78.551 Y45.497 I-5.288 J-21.933 E.01057
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.293124
G1 F13650
G3 X78.139 Y45.583 I-1.034 J-1.795 E.00317
; LINE_WIDTH: 0.260968
G1 X78.064 Y45.616 E.00146
; LINE_WIDTH: 0.235865
G1 X77.705 Y45.747 E.00602
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.335427
G1 F13650
G2 X78.733 Y45.079 I-.791 J-1.295 E.01508
G1 X78.744 Y45.064 E.00044
; LINE_WIDTH: 0.299049
G2 X78.851 Y44.875 I-2.632 J-1.611 E.00454
G1 X78.855 Y44.865 E.00021
; LINE_WIDTH: 0.24782
G2 X78.914 Y44.718 I-1.954 J-.859 E.00266
; LINE_WIDTH: 0.197123
G1 X79.009 Y44.389 E.0043
G1 X78.994 Y44.386 F30000
; LINE_WIDTH: 0.112354
G1 F13650
G3 X78.824 Y45.2 I-17.614 J-3.255 E.00471
G1 X78.994 Y42.719 F30000
; LINE_WIDTH: 0.112241
G1 F13650
G2 X78.93 Y42.392 I-8.058 J1.404 E.00188
G1 X78.907 Y42.446 F30000
; LINE_WIDTH: 0.138825
G1 F13650
G1 X78.834 Y42.353 E.00092
; LINE_WIDTH: 0.112329
G1 X78.761 Y42.261 E.00067
G1 X78.907 Y42.446 F30000
; LINE_WIDTH: 0.165081
G1 F13650
G1 X79.016 Y42.599 E.00187
G1 X76.176 Y40.503 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13650
G1 X74.547 Y40.503 E.05401
G1 X73.772 Y41.278 E.03637
G1 X73.772 Y41.002 E.00918
G1 X74.071 Y40.802 E.01192
G1 X75.089 Y41.82 E.04777
G2 X74.395 Y43.259 I2.042 J1.871 E.05374
G1 X73.456 Y40.725 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114282
G1 F13650
G1 X73.627 Y40.611 E.0012
G1 X73.81 Y40.358 F30000
; LINE_WIDTH: 0.120341
G1 F13650
G1 X73.91 Y40.315 E.00069
G1 X73.995 Y40.185 E.00098
; WIPE_START
G1 F15000
G1 X73.91 Y40.315 E-.44563
G1 X73.81 Y40.358 E-.31437
; WIPE_END
G1 E-.04 F1800
G1 X73.995 Y33.921 Z4.6 F30000
G1 Z4.2
G1 E.8 F1800
; LINE_WIDTH: 0.120317
G1 F13650
G1 X73.91 Y33.791 E.00098
G1 X73.812 Y33.747 E.00068
G1 X73.627 Y33.495 F30000
; LINE_WIDTH: 0.114237
G1 F13650
G1 X73.456 Y33.38 E.0012
G1 X74.395 Y30.847 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13650
G2 X75.089 Y32.285 I2.735 J-.433 E.05374
G1 X74.071 Y33.304 E.04777
G1 X73.772 Y33.104 E.01192
G1 X73.772 Y32.827 E.00918
G1 X74.547 Y33.603 E.03637
G1 X76.176 Y33.603 E.05401
G1 X78.761 Y31.845 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112255
G1 F13650
G1 X78.834 Y31.752 E.00067
; LINE_WIDTH: 0.138751
G1 X78.907 Y31.66 E.00092
; LINE_WIDTH: 0.165038
G1 X79.016 Y31.507 E.00187
G1 X78.994 Y31.386 F30000
; LINE_WIDTH: 0.112269
G1 F13650
G3 X78.93 Y31.714 I-7.843 J-1.366 E.00189
G1 X78.994 Y29.719 F30000
; LINE_WIDTH: 0.112334
G1 F13650
G2 X78.824 Y28.907 I-18.042 J3.333 E.0047
G1 X78.744 Y29.042 F30000
; LINE_WIDTH: 0.299062
G1 F13650
G3 X78.851 Y29.231 I-2.627 J1.608 E.00454
G1 X78.855 Y29.24 E.00021
; LINE_WIDTH: 0.247766
G3 X78.914 Y29.388 I-1.948 J.856 E.00266
; LINE_WIDTH: 0.197133
G1 X79.009 Y29.717 E.0043
G1 X78.744 Y29.042 F30000
; LINE_WIDTH: 0.335431
G1 F13650
G1 X78.733 Y29.026 E.00044
G2 X78.277 Y28.595 I-1.247 J.863 E.01508
; LINE_WIDTH: 0.293128
G2 X78.139 Y28.523 I-1.031 J1.79 E.00317
; LINE_WIDTH: 0.260947
G1 X78.064 Y28.49 E.00146
; LINE_WIDTH: 0.23603
G1 X77.704 Y28.359 E.00603
G1 X77.66 Y28.372 F30000
; LINE_WIDTH: 0.177574
G1 F13650
G3 X78.572 Y28.625 I-5.435 J21.378 E.01038
G1 X75.99 Y28.38 F30000
; LINE_WIDTH: 0.128857
G1 F13650
G2 X75.63 Y28.454 I1.468 J8.063 E.00258
G1 X75.669 Y28.493 F30000
; LINE_WIDTH: 0.170457
G1 F13650
G1 X75.848 Y28.358 E.00233
G1 X75.669 Y28.493 F30000
; LINE_WIDTH: 0.13886
G1 F13650
G1 X75.578 Y28.568 E.00092
; LINE_WIDTH: 0.11233
G1 X75.487 Y28.643 E.00067
G1 X72.071 Y28.929 F30000
; LINE_WIDTH: 0.547532
G1 F12484.842
G1 X71.844 Y28.621 E.01574
; LINE_WIDTH: 0.554955
G1 F12303.852
G1 X71.681 Y28.608 E.00682
; LINE_WIDTH: 0.528101
G1 F12984.862
G1 X71.509 Y28.594 E.00683
; LINE_WIDTH: 0.493999
G1 F13650
G1 X71.167 Y28.574 E.01257
; LINE_WIDTH: 0.446822
G1 X70.156 Y28.554 E.03331
G1 X69.467 Y28.574 E.02266
; LINE_WIDTH: 0.495081
G1 X69.125 Y28.595 E.01263
; LINE_WIDTH: 0.528875
G1 F12964.164
G1 X68.962 Y28.608 E.00647
; LINE_WIDTH: 0.549794
G1 F12429.134
G1 X68.799 Y28.621 E.00674
G1 X68.572 Y28.929 E.01581
G1 X65.071 Y28.586 F30000
; LINE_WIDTH: 0.112353
G1 F13650
G1 X64.976 Y28.515 E.00067
; LINE_WIDTH: 0.150646
G1 X64.757 Y28.358 E.00236
G1 X62.99 Y28.38 F30000
; LINE_WIDTH: 0.128871
G1 F13650
G2 X62.63 Y28.454 I1.464 J8.043 E.00258
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.170443
G1 F13650
G1 X62.848 Y28.358 E.00233
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.138835
G1 F13650
G1 X62.578 Y28.568 E.00092
; LINE_WIDTH: 0.112311
G1 X62.487 Y28.643 E.00067
G1 X61.675 Y29.309 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13650
G1 X61.81 Y29.08 E.00817
G1 X62.093 Y28.783 E.01262
G1 X62.002 Y28.665 E.00457
G1 X62.023 Y28.548 E.00368
G1 X60.932 Y28.547 E.03354
G1 X60.889 Y28.875 E.01017
G1 X61.287 Y29.2 E.01578
G1 X61.394 Y29.341 E.00543
G1 X61.569 Y29.254 E.00601
G1 X61.622 Y29.282 E.00183
G1 X61.514 Y28.868 F30000
; LINE_WIDTH: 0.37972
G1 F13650
G1 X61.45 Y28.904 E.002
G1 X61.498 Y28.932 E.00151
G1 X61.469 Y29.759 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114503
G1 F13650
G3 X61.559 Y29.936 I-.428 J.328 E.00116
G1 X61.564 Y30.003 E.00039
G1 X61.649 Y31.386 F30000
; LINE_WIDTH: 0.112747
G1 F13650
G3 X61.664 Y31.619 I-.57 J.153 E.00134
G1 X61.758 Y31.662 F30000
; LINE_WIDTH: 0.146598
G1 F13650
G1 X61.627 Y31.471 E.00196
G1 X61.758 Y31.662 F30000
; LINE_WIDTH: 0.11232
G1 F13650
G1 X61.828 Y31.758 E.00067
G1 X64.116 Y32.985 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13650
G2 X65.551 Y32.283 I-.297 J-2.424 E.05401
G1 X66.573 Y33.304 E.04792
G1 X66.372 Y33.603 E.01193
G1 X66.096 Y33.603 E.00915
G1 X66.871 Y32.827 E.03637
G1 X66.871 Y31.199 E.05401
G1 X67.188 Y33.38 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114231
G1 F13650
G1 X67.016 Y33.494 E.0012
G1 X66.763 Y33.747 F30000
; LINE_WIDTH: 0.11444
G1 F13650
G1 X66.65 Y33.915 E.00118
; WIPE_START
G1 F15000
G1 X66.763 Y33.747 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.198 Y35.303 Z4.6 F30000
G1 Z4.2
G1 E.8 F1800
; LINE_WIDTH: 0.547532
G1 F12484.842
G1 X61.89 Y35.531 E.01574
; LINE_WIDTH: 0.554955
G1 F12303.852
G1 X61.877 Y35.694 E.00682
; LINE_WIDTH: 0.528101
G1 F12984.862
G1 X61.863 Y35.866 E.00683
; LINE_WIDTH: 0.493999
G1 F13650
G1 X61.843 Y36.207 E.01257
; LINE_WIDTH: 0.446822
G1 X61.822 Y37.219 E.03331
G1 X61.843 Y37.907 E.02266
; LINE_WIDTH: 0.495081
G1 X61.864 Y38.249 E.01263
; LINE_WIDTH: 0.528875
G1 F12964.164
G1 X61.877 Y38.412 E.00647
; LINE_WIDTH: 0.549794
G1 F12429.134
G1 X61.89 Y38.575 E.00674
G1 X62.198 Y38.802 E.01581
; WIPE_START
G1 X61.89 Y38.575 E-.53269
G1 X61.877 Y38.412 E-.22731
; WIPE_END
G1 E-.04 F1800
G1 X57.91 Y31.892 Z4.6 F30000
G1 X57.822 Y31.747 Z4.6
G1 Z4.2
G1 E.8 F1800
; LINE_WIDTH: 0.43172
G1 F13650
G1 X57.822 Y28.747 E.09505
; LINE_WIDTH: 0.470635
G1 X57.855 Y28.586 E.00573
G1 X57.935 Y28.57 E.00287
; LINE_WIDTH: 0.448395
G1 X58.016 Y28.553 E.00272
; LINE_WIDTH: 0.432211
G3 X59.853 Y28.553 I.913 J71.927 E.05828
G1 X60.042 Y28.558 E.00598
; LINE_WIDTH: 0.47357
G3 X60.528 Y28.612 I-.293 J4.906 E.01717
; WIPE_START
G1 F14629.055
G1 X60.042 Y28.558 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X67.649 Y29.174 Z4.6 F30000
G1 X82.953 Y30.413 Z4.6
G1 Z4.2
G1 E.8 F1800
; LINE_WIDTH: 0.427765
G1 F13650
G2 X82.822 Y30.553 I.422 J.529 E.00605
G1 X82.822 Y33.358 E.08798
G1 X82.871 Y38.227 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13650
G1 X82.871 Y39.855 E.05401
G1 X82.327 Y40.399 E.02552
G1 X82.258 Y40.399 E.00231
G3 X82.124 Y40.603 I-.169 J.035 E.00897
G1 X81.547 Y40.603 E.01913
G1 X78.738 Y37.793 E.13178
G2 X78.736 Y36.314 I-9.817 J-.728 E.04912
G1 X81.547 Y33.503 E.13186
G1 X82.124 Y33.503 E.01913
G3 X82.26 Y33.707 I-.034 J.17 E.00902
G1 X82.327 Y33.707 E.00223
G1 X82.871 Y34.251 E.02551
G1 X82.871 Y35.879 E.05401
G1 X82.822 Y40.747 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.431707
G1 F13650
G1 X82.82 Y43.552 E.08885
; LINE_WIDTH: 0.409095
G1 X82.899 Y43.609 E.0029
; LINE_WIDTH: 0.370287
G1 X82.977 Y43.666 E.00259
; CHANGE_LAYER
; Z_HEIGHT: 4.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X82.899 Y43.609 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 22/40
; update layer progress
M73 L22
M991 S0 P21 ;notify layer change
G17
G3 Z4.6 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X70.404 Y41.653
G1 Z4.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13734
G1 X70.384 Y41.653 E.00066
G3 X70.016 Y41.643 I-.068 J-4.6 E.01224
G3 X70.267 Y32.453 I.306 J-4.59 E.46747
G3 X70.886 Y41.618 I.05 J4.6 E.46214
G1 X70.464 Y41.649 E.01402
G1 X70.722 Y41.239 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.379 Y41.262 E.01057
G3 X70.272 Y32.845 I-.049 J-4.209 E.40606
G3 X71.065 Y32.909 I-.084 J5.948 E.02446
G3 X70.838 Y41.232 I-.735 J4.144 E.36795
G1 X70.782 Y41.235 E.00171
; WIPE_START
M204 S10000
G1 X70.379 Y41.262 E-.15352
G1 X69.92 Y41.244 E-.17477
G1 X69.691 Y41.216 E-.08736
G1 X69.241 Y41.122 E-.17471
G1 X68.817 Y40.984 E-.16964
; WIPE_END
G1 E-.04 F1800
G1 X67.793 Y33.42 Z4.8 F30000
G1 X67.267 Y29.532 Z4.8
G1 Z4.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13734
G1 X68.24 Y29.224 E.03384
G3 X70.16 Y28.952 I2.225 J8.803 E.06444
G3 X73.424 Y29.547 I.06 J8.926 E.1107
G1 X73.424 Y33.113 E.11828
G1 X72.35 Y32.595 E.03955
G2 X68.496 Y32.508 I-2.028 J4.474 E.1314
G2 X67.22 Y33.113 I6.112 J14.556 E.04686
G1 X67.22 Y29.557 E.11795
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.813 J7.836 E.08027
G3 X73.032 Y29.83 I.081 J8.208 E.08974
G1 X73.032 Y32.488 E.08168
G2 X69.134 Y31.899 I-2.722 J4.819 E.12383
G2 X67.612 Y32.488 I1.578 J6.342 E.0503
G1 X67.612 Y29.89 E.07983
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.29781
G1 X68.942 Y29.467 E-.23426
G1 X69.536 Y29.384 E-.22794
; WIPE_END
G1 E-.04 F1800
G1 X65.566 Y31.722 Z4.8 F30000
G1 Z4.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13734
G1 X65.361 Y31.993 E.01128
G3 X63.77 Y28.453 I-1.53 J-1.44 E.27382
G3 X64.237 Y28.492 I.048 J2.249 E.01558
G3 X65.606 Y31.678 I-.407 J2.062 E.13529
G1 X65.198 Y31.559 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.074 Y31.724 E.00637
G3 X63.779 Y28.845 I-1.245 J-1.171 E.20627
G3 X64.16 Y28.876 I.04 J1.83 E.01177
G3 X65.261 Y31.486 I-.331 J1.677 E.10259
G1 X65.237 Y31.513 E.00111
; WIPE_START
M204 S10000
G1 X65.074 Y31.724 E-.1015
G1 X64.845 Y31.923 E-.11504
G1 X64.588 Y32.082 E-.11485
G1 X64.307 Y32.193 E-.11489
G1 X64.01 Y32.253 E-.11484
G1 X63.708 Y32.259 E-.11489
G1 X63.49 Y32.225 E-.08398
; WIPE_END
G1 E-.04 F1800
G1 X62.825 Y39.829 Z4.8 F30000
G1 X62.801 Y40.107 Z4.8
G1 Z4.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13734
G1 X62.498 Y39.133 E.03383
G3 X62.35 Y38.503 I11.57 J-3.04 E.02149
G3 X62.816 Y33.951 I8.514 J-1.429 E.15361
G1 X66.381 Y33.951 E.11828
G1 X65.864 Y35.025 E.03955
G2 X65.777 Y38.878 I4.52 J2.03 E.13134
G2 X66.381 Y40.155 I14.548 J-6.108 E.04687
G1 X62.826 Y40.155 E.11795
G1 X63.099 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.392 J-2.71 E.17002
G1 X65.757 Y34.343 E.08168
G2 X65.368 Y35.201 I6.89 J3.643 E.02897
G2 X65.256 Y35.53 I3.616 J1.417 E.01068
G2 X65.757 Y39.763 I5.308 J1.518 E.13447
G1 X63.159 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X62.87 Y39.034 E-.29781
G1 X62.736 Y38.433 E-.23427
G1 X62.652 Y37.839 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X65.921 Y43.49 Z4.8 F30000
G1 Z4.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13734
G1 X65.913 Y43.832 E.01135
G3 X63.77 Y41.453 I-2.083 J-.279 E.31717
G3 X64.237 Y41.492 I.048 J2.247 E.01558
G3 X65.929 Y43.432 I-.407 J2.062 E.09188
G1 X65.528 Y43.517 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.523 Y43.78 E.00807
G3 X63.779 Y41.845 I-1.694 J-.227 E.23893
G3 X64.16 Y41.876 I.04 J1.829 E.01177
G3 X65.535 Y43.458 I-.331 J1.677 E.06935
; WIPE_START
M204 S10000
G1 X65.523 Y43.78 E-.12234
G1 X65.45 Y44.074 E-.11512
G1 X65.333 Y44.353 E-.11485
G1 X65.257 Y44.483 E-.05752
G1 X65.07 Y44.721 E-.11488
G1 X64.845 Y44.923 E-.11489
G1 X64.588 Y45.082 E-.11485
G1 X64.574 Y45.087 E-.00556
; WIPE_END
G1 E-.04 F1800
G1 X67.22 Y40.993 Z4.8 F30000
G1 Z4.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13734
G1 X68.293 Y41.511 E.03955
G2 X72.24 Y41.558 I2.027 J-4.465 E.13475
G1 X73.424 Y40.993 E.0435
G1 X73.424 Y44.559 E.11828
G3 X71.452 Y45.076 I-3.395 J-8.928 E.06775
G3 X67.22 Y44.559 I-1.094 J-8.624 E.1429
G1 X67.22 Y41.053 E.11629
G1 X67.612 Y41.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X68.47 Y42.007 I3.643 J-6.89 E.02897
G2 X71.491 Y42.211 I1.859 J-5.051 E.09432
G2 X72.394 Y41.918 I-1.17 J-5.161 E.02921
G2 X73.032 Y41.617 I-3.05 J-7.285 E.02166
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.316 E.17009
G1 X67.612 Y41.677 E.07984
; WIPE_START
M204 S10000
G1 X68.131 Y41.868 E-.21025
G1 X68.47 Y42.007 E-.13904
G1 X68.47 Y42.007 E0
G1 X68.798 Y42.119 E-.13191
G1 X69.259 Y42.235 E-.18062
G1 X69.515 Y42.27 E-.09818
; WIPE_END
G1 E-.04 F1800
G1 X74.722 Y43.521 Z4.8 F30000
G1 Z4.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13734
G1 X74.762 Y43.184 E.01124
G3 X76.77 Y41.453 I2.069 J.369 E.09518
G3 X77.237 Y41.492 I.048 J2.248 E.01558
G3 X74.73 Y43.58 I-.407 J2.062 E.31401
G1 X75.113 Y43.585 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.12 Y43.553 E.00102
G3 X76.779 Y41.845 I1.709 J0 E.08094
G3 X77.16 Y41.876 I.04 J1.829 E.01177
G3 X75.127 Y43.703 I-.331 J1.677 E.23263
G1 X75.12 Y43.645 E.00181
; WIPE_START
M204 S10000
G1 X75.12 Y43.553 E-.03491
G1 X75.138 Y43.252 E-.11466
G1 X75.249 Y42.886 E-.14527
G1 X75.429 Y42.56 E-.14154
G1 X75.626 Y42.33 E-.11487
G1 X75.86 Y42.139 E-.11489
G1 X76.075 Y42.018 E-.09386
; WIPE_END
G1 E-.04 F1800
G1 X74.262 Y40.155 Z4.8 F30000
G1 Z4.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13734
G1 X74.78 Y39.081 E.03955
G2 X74.827 Y35.134 I-4.489 J-2.027 E.13471
G1 X74.262 Y33.951 E.0435
G1 X77.827 Y33.951 E.11828
G3 X78.345 Y35.923 I-8.928 J3.395 E.06775
G3 X77.828 Y40.155 I-8.624 J1.094 E.1429
G1 X74.322 Y40.155 E.11629
G1 X74.886 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X75.479 Y35.884 I-4.821 J-2.722 E.12327
G2 X75.187 Y34.98 I-5.161 J1.17 E.02921
G2 X74.886 Y34.343 I-7.285 J3.05 E.02166
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.316 J2.71 E.17009
G1 X74.946 Y39.763 E.07984
; WIPE_START
M204 S10000
G1 X75.137 Y39.244 E-.21021
G1 X75.314 Y38.802 E-.18063
G1 X75.451 Y38.347 E-.18067
G1 X75.546 Y37.882 E-.1806
G1 X75.549 Y37.861 E-.00789
; WIPE_END
G1 E-.04 F1800
G1 X78.724 Y30.92 Z4.8 F30000
G1 X78.921 Y30.49 Z4.8
G1 Z4.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13734
G1 X78.913 Y30.832 E.01135
G3 X76.77 Y28.453 I-2.083 J-.279 E.31717
G3 X77.237 Y28.492 I.048 J2.249 E.01558
G3 X78.929 Y30.432 I-.407 J2.062 E.09188
G1 X78.528 Y30.528 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.523 Y30.78 E.00775
G3 X76.779 Y28.845 I-1.694 J-.227 E.23893
G3 X77.16 Y28.876 I.04 J1.83 E.01177
G3 X78.536 Y30.469 I-.331 J1.677 E.06967
; WIPE_START
M204 S10000
G1 X78.523 Y30.78 E-.11841
G1 X78.422 Y31.15 E-.14557
G1 X78.257 Y31.483 E-.14153
G1 X78.07 Y31.721 E-.11488
G1 X77.845 Y31.923 E-.11489
G1 X77.588 Y32.082 E-.11485
G1 X77.564 Y32.091 E-.00987
; WIPE_END
G1 E-.04 F1800
G1 X71.239 Y36.363 Z4.8 F30000
G1 X58.22 Y45.155 Z4.8
G1 Z4.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13734
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.018 J-1.604 E.0824
G1 X61.424 Y30.537 E.43229
G2 X59.837 Y28.951 I-1.606 J.019 E.08238
G1 X58.22 Y28.951 E.05367
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12592
G1 X77.879 Y28.158 E.67856
G3 X79.22 Y29.564 I-.059 J1.398 E.07124
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.944 Y30.175 I.191 J1.788 E.01735
G3 X83.22 Y30.569 I-.134 J.386 E.01702
G1 X83.22 Y43.537 E.43018
G3 X82.806 Y43.951 I-.402 J.012 E.02174
G1 X82.424 Y43.951 E.01268
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.11911
G3 X77.81 Y45.951 I-1.401 J.008 E.07356
G1 X57.424 Y45.951 E.67626
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.008 J-1.213 E.05803
G1 X61.032 Y30.547 E.3998
G2 X59.827 Y29.343 I-1.213 J.009 E.05802
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X77.894 Y27.766 E.64105
G3 X79.612 Y29.557 I-.074 J1.79 E.08424
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.904 Y29.767 I.392 J8.323 E.02682
G3 X83.612 Y30.558 I-.096 J.797 E.03562
G1 X83.612 Y43.547 E.39911
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.0985
G3 X77.817 Y46.343 I-1.793 J.001 E.08661
G1 X57.032 Y46.343 E.63869
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46248
G1 X60.073 Y44.737 E-.09405
G1 X60.314 Y44.659 E-.09612
G1 X60.533 Y44.532 E-.09615
G1 X60.555 Y44.512 E-.01122
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z4.8 F30000
G1 Z4.4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.470633
G1 F13734
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432212
G2 X59.853 Y45.553 I.913 J-71.928 E.05828
G1 X60.042 Y45.547 E.00599
; LINE_WIDTH: 0.47357
G2 X60.528 Y45.494 I-.291 J-4.891 E.01717
G1 X61.676 Y44.797 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13734
G1 X61.55 Y44.849 E.00419
G1 X61.388 Y44.761 E.00567
G1 X61.139 Y45.051 E.01172
G1 X60.888 Y45.226 E.00942
G1 X60.932 Y45.559 E.0103
G1 X62.019 Y45.559 E.03341
G1 X61.996 Y45.433 E.00394
G3 X62.089 Y45.318 I.453 J.274 E.00455
G1 X61.779 Y44.984 E.01401
G1 X61.705 Y44.849 E.00472
G1 X61.469 Y44.347 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114511
G1 F13734
G2 X61.559 Y44.17 I-.432 J-.33 E.00116
G1 X61.564 Y44.102 E.0004
G1 X61.627 Y42.635 F30000
; LINE_WIDTH: 0.146512
G1 F13734
G1 X61.758 Y42.443 E.00196
; LINE_WIDTH: 0.112296
G1 X61.827 Y42.348 E.00067
G1 X64.116 Y41.12 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13734
G3 X65.551 Y41.824 I-.344 J2.517 E.05391
G1 X66.573 Y40.801 E.04795
G1 X66.372 Y40.503 E.01193
G1 X66.096 Y40.503 E.00915
G1 X66.871 Y41.278 E.03637
M73 P73 R4
G1 X66.871 Y42.907 E.05401
G1 X67.188 Y40.726 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114194
G1 F13734
G1 X67.016 Y40.612 E.0012
G1 X66.763 Y40.358 F30000
; LINE_WIDTH: 0.114459
G1 F13734
G1 X66.65 Y40.19 E.00118
; WIPE_START
G1 F15000
G1 X66.763 Y40.358 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.198 Y38.802 Z4.8 F30000
G1 Z4.4
G1 E.8 F1800
; LINE_WIDTH: 0.549808
G1 F12428.785
G1 X61.89 Y38.575 E.01581
G1 X61.877 Y38.412 E.00675
; LINE_WIDTH: 0.528875
G1 F12964.164
G1 X61.864 Y38.249 E.00647
; LINE_WIDTH: 0.495081
G1 F13734
G1 X61.843 Y37.907 E.01263
; LINE_WIDTH: 0.446822
G1 X61.822 Y37.219 E.02266
G1 X61.843 Y36.207 E.03331
; LINE_WIDTH: 0.493999
G1 X61.863 Y35.866 E.01257
; LINE_WIDTH: 0.528102
G1 F12984.839
G1 X61.877 Y35.694 E.00683
; LINE_WIDTH: 0.554958
G1 F12303.794
G1 X61.89 Y35.531 E.00682
; LINE_WIDTH: 0.547525
G1 F12485.026
G1 X62.198 Y35.303 E.01574
G1 X61.828 Y31.758 F30000
; LINE_WIDTH: 0.112344
G1 F13734
G1 X61.758 Y31.662 E.00067
; LINE_WIDTH: 0.146578
G1 X61.627 Y31.471 E.00196
G1 X61.564 Y30.003 F30000
; LINE_WIDTH: 0.114496
G1 F13734
G1 X61.559 Y29.936 E.0004
G2 X61.469 Y29.759 I-.521 J.153 E.00116
G1 X61.67 Y29.307 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13734
G1 X61.807 Y29.083 E.00807
G1 X62.093 Y28.783 E.01276
G1 X62.001 Y28.665 E.00459
G1 X62.023 Y28.548 E.00367
G1 X60.932 Y28.547 E.03353
G1 X60.889 Y28.875 E.01016
G1 X61.291 Y29.203 E.01595
G1 X61.395 Y29.34 E.00528
G1 X61.566 Y29.255 E.00586
G1 X61.616 Y29.28 E.00173
G1 X62.487 Y28.643 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.11229
G1 F13734
G1 X62.578 Y28.568 E.00067
; LINE_WIDTH: 0.138776
G1 X62.669 Y28.493 E.00092
; LINE_WIDTH: 0.170386
G1 X62.848 Y28.358 E.00233
G1 X62.99 Y28.38 F30000
; LINE_WIDTH: 0.128798
G1 F13734
G2 X62.63 Y28.454 I1.56 J8.546 E.00257
G1 X60.528 Y28.612 F30000
; LINE_WIDTH: 0.473562
G1 F13734
G2 X60.042 Y28.558 I-.777 J4.83 E.01717
; LINE_WIDTH: 0.432211
G1 X59.853 Y28.553 E.00598
G2 X58.016 Y28.553 I-.924 J71.998 E.05828
; LINE_WIDTH: 0.448395
G1 X57.935 Y28.57 E.00272
; LINE_WIDTH: 0.470635
G1 X57.855 Y28.586 E.00287
G1 X57.822 Y28.747 E.00573
; LINE_WIDTH: 0.43172
G1 X57.822 Y31.747 E.09505
; WIPE_START
G1 F15000
G1 X57.822 Y29.747 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X64.757 Y28.358 Z4.8 F30000
G1 Z4.4
G1 E.8 F1800
; LINE_WIDTH: 0.150617
G1 F13734
G1 X64.976 Y28.515 E.00236
; LINE_WIDTH: 0.112342
G1 X65.071 Y28.586 E.00067
G1 X66.871 Y31.199 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13734
G1 X66.871 Y32.827 E.05401
G1 X66.096 Y33.603 E.03637
G1 X66.372 Y33.603 E.00916
G1 X66.573 Y33.304 E.01193
G1 X65.551 Y32.283 E.04793
G3 X64.115 Y32.978 I-1.69 J-1.661 E.05399
G1 X66.65 Y33.915 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114404
G1 F13734
G1 X66.763 Y33.747 E.00118
G1 X67.016 Y33.494 F30000
; LINE_WIDTH: 0.11427
G1 F13734
G1 X67.188 Y33.379 E.0012
; WIPE_START
G1 F15000
G1 X67.016 Y33.494 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.572 Y28.929 Z4.8 F30000
G1 Z4.4
G1 E.8 F1800
; LINE_WIDTH: 0.549733
G1 F12430.639
G1 X68.799 Y28.621 E.0158
G1 X68.962 Y28.608 E.00674
; LINE_WIDTH: 0.52888
G1 F12964.03
G1 X69.125 Y28.595 E.00647
; LINE_WIDTH: 0.495092
G1 F13734
G1 X69.467 Y28.574 E.01263
; LINE_WIDTH: 0.446822
G1 X70.156 Y28.554 E.02266
G1 X71.167 Y28.574 E.03331
; LINE_WIDTH: 0.493999
G1 X71.509 Y28.594 E.01257
; LINE_WIDTH: 0.528102
G1 F12984.839
G1 X71.681 Y28.608 E.00683
; LINE_WIDTH: 0.554958
G1 F12303.794
G1 X71.844 Y28.621 E.00682
; LINE_WIDTH: 0.547525
G1 F12485.026
G1 X72.071 Y28.929 E.01574
G1 X75.487 Y28.643 F30000
; LINE_WIDTH: 0.11229
G1 F13734
G1 X75.578 Y28.568 E.00067
; LINE_WIDTH: 0.138776
G1 X75.669 Y28.493 E.00092
; LINE_WIDTH: 0.170386
G1 X75.848 Y28.358 E.00233
G1 X75.99 Y28.38 F30000
; LINE_WIDTH: 0.128798
G1 F13734
G2 X75.63 Y28.454 I1.562 J8.556 E.00257
G1 X77.661 Y28.372 F30000
; LINE_WIDTH: 0.177904
G1 F13734
G3 X78.574 Y28.626 I-5.368 J21.017 E.01043
G1 X78.277 Y28.595 F30000
; LINE_WIDTH: 0.335435
G1 F13734
G3 X78.733 Y29.026 I-.791 J1.295 E.01508
G1 X78.744 Y29.042 E.00044
; LINE_WIDTH: 0.299036
G3 X78.851 Y29.231 I-2.624 J1.607 E.00455
G1 X78.855 Y29.241 E.00021
; LINE_WIDTH: 0.247761
G3 X78.914 Y29.388 I-1.954 J.859 E.00265
; LINE_WIDTH: 0.197161
G1 X79.009 Y29.717 E.0043
G1 X78.994 Y29.719 F30000
; LINE_WIDTH: 0.112361
G1 F13734
G2 X78.825 Y28.907 I-17.889 J3.301 E.0047
G1 X78.277 Y28.595 F30000
; LINE_WIDTH: 0.293111
G1 F13734
G2 X78.139 Y28.523 I-1.038 J1.803 E.00317
; LINE_WIDTH: 0.260954
G1 X78.064 Y28.49 E.00145
; LINE_WIDTH: 0.236031
G1 X77.704 Y28.359 E.00603
G1 X78.994 Y31.386 F30000
; LINE_WIDTH: 0.112291
G1 F13734
G3 X78.929 Y31.715 I-7.018 J-1.217 E.00189
G1 X78.907 Y31.66 F30000
; LINE_WIDTH: 0.138833
G1 F13734
G1 X78.834 Y31.752 E.00092
; LINE_WIDTH: 0.112316
G1 X78.76 Y31.845 E.00067
G1 X78.907 Y31.66 F30000
; LINE_WIDTH: 0.165096
G1 F13734
G1 X79.016 Y31.507 E.00187
G1 X76.176 Y33.603 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13734
G1 X74.547 Y33.603 E.05401
G1 X73.772 Y32.827 E.03637
G1 X73.772 Y33.104 E.00918
G1 X74.071 Y33.304 E.01192
G1 X75.089 Y32.285 E.04778
G3 X74.395 Y30.847 I1.808 J-1.758 E.0539
G1 X73.456 Y33.381 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114224
G1 F13734
G1 X73.627 Y33.495 E.0012
G1 X73.81 Y33.747 F30000
; LINE_WIDTH: 0.120397
G1 F13734
G1 X73.91 Y33.791 E.00069
G1 X73.996 Y33.921 E.00098
; WIPE_START
G1 F15000
G1 X73.91 Y33.791 E-.44523
G1 X73.81 Y33.747 E-.31477
; WIPE_END
G1 E-.04 F1800
G1 X73.995 Y40.185 Z4.8 F30000
G1 Z4.4
G1 E.8 F1800
; LINE_WIDTH: 0.120383
G1 F13734
G1 X73.91 Y40.315 E.00098
G1 X73.809 Y40.358 E.00069
G1 X73.627 Y40.611 F30000
; LINE_WIDTH: 0.114352
G1 F13734
G1 X73.455 Y40.726 E.0012
G1 X74.395 Y43.259 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13734
G3 X75.089 Y41.82 I2.391 J.267 E.054
G1 X74.071 Y40.802 E.04777
G1 X73.772 Y41.002 E.01193
G1 X73.772 Y41.279 E.00918
G1 X74.547 Y40.503 E.03637
G1 X76.176 Y40.503 E.05401
G1 X78.761 Y42.261 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.11229
G1 F13734
G1 X78.834 Y42.353 E.00067
; LINE_WIDTH: 0.138816
G1 X78.907 Y42.446 E.00092
; LINE_WIDTH: 0.165091
G1 X79.016 Y42.599 E.00187
G1 X78.994 Y42.719 F30000
; LINE_WIDTH: 0.112279
G1 F13734
G2 X78.929 Y42.391 I-7.189 J1.248 E.00189
G1 X78.994 Y44.386 F30000
; LINE_WIDTH: 0.112378
G1 F13734
G3 X78.828 Y45.193 I-20.838 J-3.858 E.00466
G1 X78.744 Y45.064 F30000
; LINE_WIDTH: 0.299064
G1 F13734
G2 X78.851 Y44.875 I-2.642 J-1.617 E.00454
G1 X78.855 Y44.865 E.00021
; LINE_WIDTH: 0.247766
G2 X78.914 Y44.717 I-1.95 J-.857 E.00266
; LINE_WIDTH: 0.19712
G1 X79.009 Y44.389 E.0043
G1 X78.744 Y45.064 F30000
; LINE_WIDTH: 0.335426
G1 F13734
G1 X78.733 Y45.079 E.00044
G3 X78.277 Y45.511 I-1.248 J-.863 E.01509
; LINE_WIDTH: 0.293103
G3 X78.139 Y45.583 I-1.035 J-1.798 E.00317
; LINE_WIDTH: 0.260939
G1 X78.064 Y45.616 E.00146
; LINE_WIDTH: 0.235908
G1 X77.705 Y45.747 E.00602
G1 X77.66 Y45.731 F30000
; LINE_WIDTH: 0.183493
G1 F13734
G2 X78.551 Y45.497 I-4.873 J-20.388 E.01056
G1 X75.99 Y45.725 F30000
; LINE_WIDTH: 0.128826
G1 F13734
G3 X75.63 Y45.651 I1.435 J-7.885 E.00258
G1 X75.669 Y45.614 F30000
; LINE_WIDTH: 0.170508
G1 F13734
G1 X75.848 Y45.747 E.00232
G1 X75.669 Y45.614 F30000
; LINE_WIDTH: 0.138642
G1 F13734
G1 X75.59 Y45.548 E.0008
; LINE_WIDTH: 0.108065
G1 X75.487 Y45.462 E.00071
G1 X72.071 Y45.177 F30000
; LINE_WIDTH: 0.547689
G1 F12480.957
G1 X71.844 Y45.485 E.01575
; LINE_WIDTH: 0.554959
G1 F12303.768
G1 X71.681 Y45.498 E.00681
; LINE_WIDTH: 0.528125
G1 F12984.206
G1 X71.509 Y45.511 E.00683
; LINE_WIDTH: 0.493996
G1 F13734
G1 X71.167 Y45.532 E.01257
; LINE_WIDTH: 0.446822
G1 X70.156 Y45.552 E.03331
G1 X69.467 Y45.531 E.02266
; LINE_WIDTH: 0.495084
G1 X69.125 Y45.511 E.01263
; LINE_WIDTH: 0.528854
G1 F12964.725
G1 X68.962 Y45.498 E.00647
; LINE_WIDTH: 0.549792
G1 F12429.177
G1 X68.799 Y45.485 E.00675
G1 X68.572 Y45.177 E.01581
G1 X65.071 Y45.52 F30000
; LINE_WIDTH: 0.112327
G1 F13734
G1 X64.976 Y45.591 E.00067
; LINE_WIDTH: 0.15063
G1 X64.757 Y45.747 E.00236
G1 X62.99 Y45.725 F30000
; LINE_WIDTH: 0.128825
G1 F13734
G3 X62.63 Y45.651 I1.433 J-7.877 E.00258
G1 X62.669 Y45.614 F30000
; LINE_WIDTH: 0.138642
G1 F13734
G1 X62.59 Y45.548 E.0008
; LINE_WIDTH: 0.108066
G1 X62.487 Y45.462 E.00071
G1 X62.669 Y45.614 F30000
; LINE_WIDTH: 0.170508
G1 F13734
G1 X62.848 Y45.747 E.00232
G1 X57.822 Y45.358 F30000
; LINE_WIDTH: 0.43172
G1 F13734
G1 X57.822 Y42.358 E.09505
; WIPE_START
G1 F15000
G1 X57.822 Y44.358 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X65.376 Y43.267 Z4.8 F30000
G1 X82.822 Y40.747 Z4.8
G1 Z4.4
G1 E.8 F1800
; LINE_WIDTH: 0.429546
G1 F13734
G1 X82.821 Y43.555 E.08846
G2 X82.936 Y43.707 I.783 J-.476 E.00602
G1 X82.871 Y35.879 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13734
G1 X82.871 Y34.251 E.05401
G1 X82.327 Y33.707 E.02551
G1 X82.26 Y33.707 E.00223
G2 X82.124 Y33.503 I-.17 J-.033 E.00902
G1 X81.547 Y33.503 E.01913
G1 X78.736 Y36.314 E.13186
G3 X78.738 Y37.793 I-9.817 J.751 E.04912
G1 X81.547 Y40.603 E.13178
G1 X82.124 Y40.603 E.01913
G2 X82.259 Y40.399 I-.034 J-.169 E.00899
G1 X82.327 Y40.399 E.00228
G1 X82.871 Y39.855 E.02552
G1 X82.871 Y38.227 E.05401
G1 X82.822 Y33.358 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.42773
G1 F13734
G1 X82.822 Y30.553 E.08797
G3 X82.955 Y30.414 I.504 J.353 E.00606
; CHANGE_LAYER
; Z_HEIGHT: 4.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X82.822 Y30.553 E-.07313
G1 X82.822 Y32.361 E-.68687
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 23/40
; update layer progress
M73 L23
M991 S0 P22 ;notify layer change
G17
G3 Z4.8 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X70.635 Y41.638
G1 Z4.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14072
G1 X70.384 Y41.652 E.00833
G3 X70.272 Y32.453 I-.058 J-4.6 E.47954
G3 X71.244 Y41.56 I.049 J4.6 E.45025
G3 X70.886 Y41.618 I-.918 J-4.508 E.01205
G1 X70.695 Y41.633 E.00635
G1 X70.74 Y41.237 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.609 Y41.254 E.00405
G3 X70.278 Y32.845 I-.279 J-4.2 E.41332
G3 X71.065 Y32.909 I-.094 J5.99 E.02429
G3 X71.065 Y41.198 I-.735 J4.145 E.3609
G1 X70.799 Y41.23 E.00824
; WIPE_START
M204 S10000
G1 X70.609 Y41.254 E-.07292
G1 X70.149 Y41.259 E-.17472
G1 X69.92 Y41.244 E-.08742
G1 X69.465 Y41.175 E-.17468
G1 X69.021 Y41.057 E-.17477
G1 X68.835 Y40.985 E-.07549
; WIPE_END
G1 E-.04 F1800
G1 X67.8 Y33.423 Z5 F30000
G1 X67.267 Y29.532 Z5
G1 Z4.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14072
G1 X68.24 Y29.224 E.03384
G3 X70.16 Y28.952 I2.225 J8.804 E.06444
G3 X73.424 Y29.547 I.06 J8.926 E.1107
G1 X73.424 Y33.113 E.11828
G1 X72.35 Y32.595 E.03955
G2 X68.496 Y32.508 I-2.028 J4.473 E.1314
G2 X67.22 Y33.113 I6.112 J14.556 E.04686
G1 X67.22 Y29.557 E.11795
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.813 J7.836 E.08027
G3 X73.032 Y29.83 I.081 J8.208 E.08974
G1 X73.032 Y32.488 E.08168
G2 X71.845 Y31.987 I-3.666 J7.025 E.03963
G2 X67.612 Y32.488 I-1.518 J5.308 E.13448
G1 X67.612 Y29.89 E.07983
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.29781
M73 P73 R3
G1 X68.942 Y29.467 E-.23426
G1 X69.536 Y29.384 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X65.471 Y31.843 Z5 F30000
G1 Z4.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14072
G1 X65.361 Y31.993 E.00618
G3 X63.767 Y28.453 I-1.53 J-1.44 E.27372
G3 X64.237 Y28.492 I.052 J2.249 E.01569
G3 X65.591 Y31.7 I-.407 J2.062 E.13617
G1 X65.51 Y31.797 E.00419
G1 X65.193 Y31.57 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.169 Y31.607 E.00135
G3 X63.776 Y28.845 I-1.34 J-1.056 E.21044
G3 X64.16 Y28.876 I.043 J1.83 E.01187
G3 X65.335 Y31.354 I-.331 J1.674 E.09783
G1 X65.226 Y31.519 E.0061
; WIPE_START
M204 S10000
G1 X65.169 Y31.607 E-.03948
G1 X64.962 Y31.827 E-.11489
G1 X64.845 Y31.923 E-.05752
G1 X64.588 Y32.082 E-.11491
G1 X64.307 Y32.193 E-.11485
G1 X64.01 Y32.253 E-.11486
G1 X63.708 Y32.259 E-.11489
G1 X63.478 Y32.223 E-.08861
; WIPE_END
G1 E-.04 F1800
G1 X62.824 Y39.828 Z5 F30000
G1 X62.8 Y40.107 Z5
G1 Z4.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14072
G1 X62.492 Y39.135 E.03384
G3 X62.299 Y38.183 I9.256 J-2.376 E.03223
G3 X62.816 Y33.951 I8.624 J-1.094 E.1429
G1 X66.381 Y33.951 E.11828
G1 X65.863 Y35.025 E.03956
G2 X65.744 Y38.79 I4.467 J2.027 E.12825
G1 X65.777 Y38.879 E.00315
G2 X66.381 Y40.155 I14.531 J-6.101 E.04686
G1 X62.825 Y40.155 E.11795
G1 X63.099 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.392 J-2.71 E.17002
G1 X65.757 Y34.343 E.08168
G2 X65.256 Y35.53 I7.023 J3.666 E.03963
G2 X65.757 Y39.763 I5.307 J1.518 E.13447
G1 X63.159 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X62.87 Y39.034 E-.2978
G1 X62.736 Y38.433 E-.23427
G1 X62.652 Y37.839 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X65.921 Y43.49 Z5 F30000
G1 Z4.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14072
G1 X65.913 Y43.832 E.01135
G3 X63.767 Y41.453 I-2.083 J-.279 E.31706
G3 X64.237 Y41.492 I.052 J2.247 E.01569
G3 X65.928 Y43.432 I-.407 J2.062 E.09187
G1 X65.529 Y43.511 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.52 Y43.78 E.00827
G3 X63.776 Y41.845 I-1.691 J-.229 E.23837
G3 X64.16 Y41.876 I.044 J1.828 E.01187
G3 X65.533 Y43.451 I-.331 J1.674 E.06908
; WIPE_START
M204 S10000
G1 X65.52 Y43.78 E-.12494
G1 X65.421 Y44.153 E-.14669
G1 X65.257 Y44.483 E-.14027
G1 X65.07 Y44.721 E-.11485
G1 X64.845 Y44.923 E-.11489
G1 X64.588 Y45.082 E-.11491
G1 X64.579 Y45.085 E-.00344
; WIPE_END
G1 E-.04 F1800
G1 X67.22 Y40.993 Z5 F30000
G1 Z4.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14072
G1 X68.294 Y41.511 E.03955
G2 X72.147 Y41.598 I2.028 J-4.473 E.1314
G2 X73.424 Y40.993 I-6.112 J-14.556 E.04686
G1 X73.424 Y44.559 E.11828
G3 X71.452 Y45.076 I-3.396 J-8.931 E.06775
G3 X67.22 Y44.559 I-1.094 J-8.623 E.1429
G1 X67.22 Y41.053 E.11629
G1 X67.612 Y41.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X68.798 Y42.119 I3.169 J-5.848 E.03964
G2 X73.032 Y41.617 I1.518 J-5.308 E.13448
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.392 E.17002
G1 X67.612 Y41.677 E.07983
; WIPE_START
M204 S10000
G1 X68.35 Y41.962 E-.30053
G1 X68.798 Y42.119 E-.18058
G1 X69.259 Y42.235 E-.18063
G1 X69.514 Y42.276 E-.09826
; WIPE_END
G1 E-.04 F1800
G1 X74.722 Y43.585 Z5 F30000
G1 Z4.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14072
G1 X74.729 Y43.553 E.00109
G3 X76.767 Y41.453 I2.102 J.001 E.10737
G3 X77.237 Y41.492 I.052 J2.247 E.01569
G3 X74.761 Y43.921 I-.407 J2.062 E.30269
G1 X74.729 Y43.645 E.00925
G1 X75.114 Y43.581 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.123 Y43.553 E.0009
G3 X76.776 Y41.845 I1.706 J-.002 E.08078
G3 X77.16 Y41.876 I.044 J1.828 E.01187
G3 X75.15 Y43.852 I-.331 J1.674 E.22755
G1 X75.122 Y43.64 E.00657
; WIPE_START
M204 S10000
G1 X75.123 Y43.553 E-.03314
G1 X75.118 Y43.402 E-.05745
G1 X75.171 Y43.104 E-.11489
G1 X75.276 Y42.821 E-.11488
G1 X75.429 Y42.56 E-.11484
G1 X75.626 Y42.33 E-.1149
G1 X75.86 Y42.139 E-.11488
G1 X76.078 Y42.017 E-.09503
; WIPE_END
G1 E-.04 F1800
G1 X74.262 Y40.155 Z5 F30000
G1 Z4.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14072
G1 X74.78 Y39.081 E.03956
G2 X74.866 Y35.227 I-4.52 J-2.029 E.13133
G2 X74.262 Y33.951 I-14.556 J6.112 E.04686
G1 X77.828 Y33.951 E.11828
G3 X78.345 Y35.923 I-8.931 J3.396 E.06775
G3 X77.827 Y40.155 I-8.623 J1.094 E.1429
G1 X74.322 Y40.155 E.11629
G1 X74.886 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X75.388 Y38.576 I-5.826 J-3.16 E.03965
G2 X74.886 Y34.343 I-5.308 J-1.518 E.13447
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.392 J2.71 E.17002
G1 X74.946 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X75.23 Y39.025 E-.3005
G1 X75.388 Y38.576 E-.18074
G1 X75.546 Y37.882 E-.27067
G1 X75.549 Y37.86 E-.00809
; WIPE_END
G1 E-.04 F1800
G1 X78.724 Y30.92 Z5 F30000
G1 X78.921 Y30.49 Z5
G1 Z4.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14072
G1 X78.913 Y30.832 E.01135
G3 X76.767 Y28.453 I-2.083 J-.279 E.31707
G3 X77.237 Y28.492 I.052 J2.249 E.01569
G3 X78.928 Y30.432 I-.407 J2.062 E.09188
G1 X78.528 Y30.53 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.52 Y30.78 E.00767
G3 X76.776 Y28.845 I-1.691 J-.229 E.23837
G3 X77.16 Y28.876 I.043 J1.83 E.01187
G3 X78.534 Y30.471 I-.331 J1.674 E.06968
; WIPE_START
M204 S10000
G1 X78.52 Y30.78 E-.11762
G1 X78.45 Y31.074 E-.11497
G1 X78.333 Y31.353 E-.11484
G1 X78.169 Y31.606 E-.11487
G1 X77.962 Y31.827 E-.11487
G1 X77.845 Y31.923 E-.05752
G1 X77.588 Y32.082 E-.11491
G1 X77.562 Y32.092 E-.01039
; WIPE_END
G1 E-.04 F1800
G1 X71.237 Y36.364 Z5 F30000
G1 X58.22 Y45.155 Z5
G1 Z4.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14072
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.036 J-1.622 E.08216
G1 X61.424 Y30.537 E.43229
G2 X59.837 Y28.951 I-1.622 J.036 E.08216
G1 X58.22 Y28.951 E.05367
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12592
G1 X77.883 Y28.158 E.67868
G3 X79.22 Y29.564 I-.07 J1.405 E.07102
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.944 Y30.175 I.191 J1.791 E.01734
G3 X83.22 Y30.569 I-.133 J.386 E.01703
G1 X83.22 Y43.537 E.43018
G3 X82.806 Y43.951 I-.402 J.012 E.02174
G1 X82.424 Y43.951 E.01268
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.11911
G3 X77.81 Y45.951 I-1.401 J.008 E.07356
G1 X57.424 Y45.951 E.67626
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.021 J-1.226 E.05786
G1 X61.032 Y30.547 E.39979
G2 X59.827 Y29.343 I-1.226 J.021 E.05786
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X77.898 Y27.766 E.64116
G3 X79.612 Y29.557 I-.087 J1.799 E.08401
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.904 Y29.767 I.392 J8.324 E.02682
G3 X83.612 Y30.558 I-.096 J.797 E.03562
G1 X83.612 Y43.547 E.39911
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.0985
G3 X77.817 Y46.343 I-1.793 J.001 E.08661
G1 X57.032 Y46.343 E.63869
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46246
G1 X60.073 Y44.737 E-.09405
G1 X60.314 Y44.659 E-.09615
G1 X60.427 Y44.601 E-.04816
G1 X60.553 Y44.509 E-.05918
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z5 F30000
G1 Z4.6
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.470633
M73 P74 R3
G1 F14072
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432212
G2 X59.853 Y45.553 I.913 J-71.926 E.05828
G1 X60.042 Y45.547 E.00599
; LINE_WIDTH: 0.473564
G2 X60.528 Y45.494 I-.293 J-4.909 E.01717
G1 X61.675 Y44.796 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F14072
G1 X61.55 Y44.849 E.00417
G1 X61.385 Y44.759 E.00578
G1 X61.139 Y45.051 E.01172
G1 X60.888 Y45.226 E.00941
G1 X60.932 Y45.559 E.01031
G1 X62.02 Y45.559 E.03343
G1 X61.996 Y45.433 E.00392
G3 X62.089 Y45.319 I.462 J.28 E.00455
G1 X61.781 Y44.987 E.01391
G1 X61.705 Y44.849 E.00486
G1 X61.469 Y44.346 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114495
G1 F14072
G2 X61.559 Y44.17 I-.43 J-.329 E.00116
G1 X61.564 Y44.102 E.00039
G1 X61.627 Y42.635 F30000
; LINE_WIDTH: 0.146538
G1 F14072
G1 X61.758 Y42.443 E.00196
; LINE_WIDTH: 0.11234
G1 X61.827 Y42.348 E.00067
G1 X62.487 Y45.463 F30000
; LINE_WIDTH: 0.10806
G1 F14072
G1 X62.59 Y45.548 E.00071
; LINE_WIDTH: 0.138597
G1 X62.669 Y45.614 E.0008
; LINE_WIDTH: 0.170454
G1 X62.848 Y45.747 E.00232
G1 X62.99 Y45.725 F30000
; LINE_WIDTH: 0.128824
G1 F14072
G3 X62.63 Y45.651 I1.433 J-7.876 E.00257
G1 X64.757 Y45.747 F30000
; LINE_WIDTH: 0.150606
G1 F14072
G1 X64.976 Y45.591 E.00236
; LINE_WIDTH: 0.112337
G1 X65.071 Y45.52 E.00067
G1 X66.871 Y42.907 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14072
G1 X66.871 Y41.279 E.05401
G1 X66.096 Y40.503 E.03637
G1 X66.372 Y40.503 E.00915
G1 X66.573 Y40.801 E.01193
G1 X65.55 Y41.825 E.048
G2 X64.116 Y41.12 I-1.773 J1.798 E.0539
G1 X66.65 Y40.19 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114472
G1 F14072
G1 X66.763 Y40.358 E.00118
G1 X67.016 Y40.612 F30000
; LINE_WIDTH: 0.114267
G1 F14072
G1 X67.188 Y40.726 E.0012
; WIPE_START
G1 F15000
G1 X67.016 Y40.612 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.572 Y45.177 Z5 F30000
G1 Z4.6
G1 E.8 F1800
; LINE_WIDTH: 0.549797
G1 F12429.061
G1 X68.799 Y45.485 E.01581
G1 X68.962 Y45.498 E.00675
; LINE_WIDTH: 0.528855
G1 F12964.702
G1 X69.125 Y45.511 E.00647
; LINE_WIDTH: 0.495084
G1 F13932.997
G1 X69.467 Y45.531 E.01263
; LINE_WIDTH: 0.446822
G1 F14072
G1 X70.156 Y45.552 E.02266
G1 X71.167 Y45.532 E.03331
; LINE_WIDTH: 0.493996
G1 F13966.607
G1 X71.509 Y45.511 E.01257
; LINE_WIDTH: 0.528125
G1 F12984.206
G1 X71.681 Y45.498 E.00683
; LINE_WIDTH: 0.554959
G1 F12303.768
G1 X71.844 Y45.485 E.00681
; LINE_WIDTH: 0.547662
G1 F12481.637
G1 X72.071 Y45.176 E.01575
G1 X75.487 Y45.463 F30000
; LINE_WIDTH: 0.108045
G1 F14072
G1 X75.59 Y45.548 E.00071
; LINE_WIDTH: 0.138591
G1 X75.669 Y45.614 E.0008
; LINE_WIDTH: 0.17046
G1 X75.848 Y45.747 E.00232
G1 X75.99 Y45.725 F30000
; LINE_WIDTH: 0.128824
G1 F14072
G3 X75.63 Y45.651 I1.432 J-7.873 E.00257
G1 X77.66 Y45.731 F30000
; LINE_WIDTH: 0.183478
G1 F14072
G2 X78.552 Y45.497 I-4.647 J-19.528 E.01056
G1 X78.276 Y45.51 F30000
; LINE_WIDTH: 0.2861
G1 F14072
G3 X78.094 Y45.604 I-.99 J-1.699 E.00407
; LINE_WIDTH: 0.237213
G1 X78.085 Y45.608 E.00015
G3 X77.705 Y45.747 I-2.032 J-4.978 E.00641
G1 X78.276 Y45.51 F30000
; LINE_WIDTH: 0.335359
G1 F14072
G2 X78.733 Y45.081 I-.773 J-1.279 E.01504
G1 X78.744 Y45.064 E.00048
; LINE_WIDTH: 0.298587
G2 X78.851 Y44.875 I-2.67 J-1.636 E.00453
G1 X78.855 Y44.865 E.00021
; LINE_WIDTH: 0.247744
G2 X78.914 Y44.717 I-1.947 J-.856 E.00266
; LINE_WIDTH: 0.197131
G1 X79.009 Y44.389 E.0043
G1 X78.994 Y44.386 F30000
; LINE_WIDTH: 0.112367
G1 F14072
G3 X78.824 Y45.199 I-18.057 J-3.337 E.0047
G1 X78.994 Y42.719 F30000
; LINE_WIDTH: 0.112245
G1 F14072
G2 X78.929 Y42.391 I-7.197 J1.249 E.00189
G1 X78.907 Y42.446 F30000
; LINE_WIDTH: 0.165043
G1 F14072
G1 X79.016 Y42.599 E.00187
G1 X78.907 Y42.446 F30000
; LINE_WIDTH: 0.138757
G1 F14072
G1 X78.834 Y42.353 E.00092
; LINE_WIDTH: 0.112319
G1 X78.76 Y42.261 E.00067
G1 X76.176 Y40.503 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14072
G1 X74.547 Y40.503 E.05401
G1 X73.772 Y41.278 E.03637
G1 X73.772 Y41.002 E.00918
G1 X74.071 Y40.802 E.01193
G1 X75.089 Y41.82 E.04776
G2 X74.395 Y43.259 I1.81 J1.759 E.0539
G1 X73.455 Y40.726 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114336
G1 F14072
G1 X73.627 Y40.611 E.0012
G1 X73.808 Y40.358 F30000
; LINE_WIDTH: 0.120445
G1 F14072
G1 X73.91 Y40.315 E.0007
G1 X73.995 Y40.185 E.00098
; WIPE_START
G1 F15000
G1 X73.91 Y40.315 E-.44257
G1 X73.808 Y40.358 E-.31743
; WIPE_END
G1 E-.04 F1800
G1 X73.996 Y33.921 Z5 F30000
G1 Z4.6
G1 E.8 F1800
; LINE_WIDTH: 0.120398
G1 F14072
G1 X73.91 Y33.791 E.00098
G1 X73.811 Y33.747 E.00069
G1 X73.627 Y33.495 F30000
; LINE_WIDTH: 0.114333
G1 F14072
G1 X73.455 Y33.38 E.0012
G1 X74.395 Y30.847 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14072
G2 X75.089 Y32.285 I2.735 J-.433 E.05374
G1 X74.071 Y33.304 E.04777
G1 X73.772 Y33.104 E.01193
G1 X73.772 Y32.827 E.00918
G1 X74.547 Y33.603 E.03637
G1 X76.176 Y33.603 E.05401
G1 X78.761 Y31.845 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112301
G1 F14072
G1 X78.834 Y31.752 E.00067
; LINE_WIDTH: 0.138793
G1 X78.907 Y31.66 E.00092
; LINE_WIDTH: 0.165055
G1 X79.016 Y31.507 E.00187
G1 X78.994 Y31.386 F30000
; LINE_WIDTH: 0.112224
G1 F14072
G3 X78.929 Y31.715 I-7.006 J-1.215 E.00189
G1 X78.994 Y29.719 F30000
; LINE_WIDTH: 0.112324
G1 F14072
G2 X78.825 Y28.907 I-17.895 J3.302 E.0047
G1 X78.744 Y29.042 F30000
; LINE_WIDTH: 0.335442
G1 F14072
G1 X78.733 Y29.026 E.00044
G2 X78.277 Y28.595 I-1.248 J.864 E.01508
; LINE_WIDTH: 0.293162
G2 X78.139 Y28.523 I-1.037 J1.8 E.00317
; LINE_WIDTH: 0.260927
G1 X78.064 Y28.49 E.00146
; LINE_WIDTH: 0.235977
G1 X77.704 Y28.359 E.00603
G1 X77.661 Y28.371 F30000
; LINE_WIDTH: 0.178227
G1 F14072
G3 X78.573 Y28.625 I-5.622 J21.946 E.01044
G1 X78.744 Y29.042 F30000
; LINE_WIDTH: 0.299047
G1 F14072
G3 X78.851 Y29.231 I-2.625 J1.607 E.00454
G1 X78.855 Y29.241 E.00021
; LINE_WIDTH: 0.247797
G3 X78.914 Y29.388 I-1.94 J.853 E.00265
; LINE_WIDTH: 0.197188
G1 X79.009 Y29.717 E.0043
G1 X75.99 Y28.38 F30000
; LINE_WIDTH: 0.128841
G1 F14072
G2 X75.63 Y28.454 I1.465 J8.046 E.00257
G1 X75.669 Y28.493 F30000
; LINE_WIDTH: 0.138784
G1 F14072
G1 X75.578 Y28.568 E.00092
; LINE_WIDTH: 0.112282
G1 X75.487 Y28.643 E.00067
G1 X75.669 Y28.493 F30000
; LINE_WIDTH: 0.170409
G1 F14072
G1 X75.848 Y28.358 E.00233
G1 X72.071 Y28.929 F30000
; LINE_WIDTH: 0.547636
G1 F12482.265
G1 X71.844 Y28.621 E.01574
; LINE_WIDTH: 0.55496
G1 F12303.736
G1 X71.681 Y28.608 E.00681
; LINE_WIDTH: 0.528117
G1 F12984.419
G1 X71.509 Y28.594 E.00683
; LINE_WIDTH: 0.494009
G1 F13966.216
G1 X71.167 Y28.574 E.01257
; LINE_WIDTH: 0.446822
G1 F14072
G1 X70.156 Y28.554 E.03331
G1 X69.467 Y28.574 E.02266
; LINE_WIDTH: 0.495081
G1 F13933.092
G1 X69.125 Y28.595 E.01263
; LINE_WIDTH: 0.528875
G1 F12964.164
G1 X68.962 Y28.608 E.00647
; LINE_WIDTH: 0.549808
G1 F12428.785
G1 X68.799 Y28.621 E.00675
G1 X68.572 Y28.929 E.01581
G1 X65.071 Y28.586 F30000
; LINE_WIDTH: 0.112331
G1 F14072
G1 X64.976 Y28.515 E.00067
; LINE_WIDTH: 0.150595
G1 X64.757 Y28.358 E.00236
G1 X62.99 Y28.38 F30000
; LINE_WIDTH: 0.128841
G1 F14072
G2 X62.63 Y28.454 I1.463 J8.037 E.00257
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.170409
G1 F14072
G1 X62.848 Y28.358 E.00233
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.138784
G1 F14072
G1 X62.578 Y28.568 E.00092
; LINE_WIDTH: 0.112282
G1 X62.487 Y28.643 E.00067
G1 X61.675 Y29.272 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F14072
G1 X62.088 Y28.776 E.01983
G1 X62 Y28.662 E.00443
G1 X62.022 Y28.548 E.00357
G1 X60.932 Y28.547 E.0335
G1 X60.889 Y28.875 E.01016
G1 X61.287 Y29.2 E.01578
G1 X61.394 Y29.341 E.00545
G1 X61.557 Y29.256 E.00563
G1 X61.616 Y29.264 E.00182
G1 X61.469 Y29.759 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114493
G1 F14072
G3 X61.559 Y29.936 I-.43 J.329 E.00116
G1 X61.564 Y30.003 E.00039
G1 X61.649 Y31.386 F30000
; LINE_WIDTH: 0.110663
G1 F14072
G3 X61.662 Y31.617 I-.567 J.149 E.00129
G1 X61.759 Y31.662 F30000
; LINE_WIDTH: 0.112326
G1 F14072
G1 X61.828 Y31.758 E.00067
G1 X61.759 Y31.662 F30000
; LINE_WIDTH: 0.146579
G1 F14072
G1 X61.627 Y31.471 E.00196
G1 X64.116 Y32.985 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14072
G2 X65.551 Y32.283 I-.297 J-2.424 E.05401
G1 X66.573 Y33.304 E.04792
G1 X66.372 Y33.603 E.01193
G1 X66.096 Y33.603 E.00915
G1 X66.871 Y32.827 E.03637
G1 X66.871 Y31.199 E.05401
G1 X67.188 Y33.379 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114271
G1 F14072
G1 X67.016 Y33.494 E.0012
G1 X66.763 Y33.747 F30000
; LINE_WIDTH: 0.114469
G1 F14072
G1 X66.65 Y33.916 E.00118
; WIPE_START
G1 F15000
G1 X66.763 Y33.747 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.198 Y35.303 Z5 F30000
G1 Z4.6
G1 E.8 F1800
; LINE_WIDTH: 0.547587
G1 F12483.487
G1 X61.89 Y35.531 E.01574
; LINE_WIDTH: 0.554955
G1 F12303.851
G1 X61.877 Y35.694 E.00681
; LINE_WIDTH: 0.528116
G1 F12984.459
G1 X61.863 Y35.866 E.00683
; LINE_WIDTH: 0.494009
G1 F13966.216
G1 X61.843 Y36.207 E.01257
; LINE_WIDTH: 0.446822
G1 F14072
G1 X61.822 Y37.219 E.03331
G1 X61.843 Y37.907 E.02266
; LINE_WIDTH: 0.495081
G1 F13933.092
G1 X61.864 Y38.249 E.01263
; LINE_WIDTH: 0.528875
G1 F12964.164
G1 X61.877 Y38.412 E.00647
; LINE_WIDTH: 0.549808
G1 F12428.785
G1 X61.89 Y38.575 E.00675
G1 X62.198 Y38.802 E.01581
; WIPE_START
G1 X61.89 Y38.575 E-.53268
G1 X61.877 Y38.412 E-.22732
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y42.358 Z5 F30000
G1 Z4.6
G1 E.8 F1800
; LINE_WIDTH: 0.43172
G1 F14072
G1 X57.822 Y45.358 E.09505
; WIPE_START
G1 F15000
G1 X57.822 Y43.358 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y35.726 Z5 F30000
G1 X57.822 Y31.747 Z5
G1 Z4.6
G1 E.8 F1800
G1 F14072
G1 X57.822 Y28.747 E.09505
; LINE_WIDTH: 0.470635
G1 X57.855 Y28.586 E.00573
G1 X57.935 Y28.57 E.00287
; LINE_WIDTH: 0.448395
G1 X58.016 Y28.553 E.00272
; LINE_WIDTH: 0.432211
G3 X59.853 Y28.553 I.913 J71.998 E.05828
G1 X60.042 Y28.558 E.00598
; LINE_WIDTH: 0.473561
G3 X60.528 Y28.612 I-.291 J4.894 E.01717
; WIPE_START
G1 F14629.372
G1 X60.042 Y28.558 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X67.649 Y29.173 Z5 F30000
G1 X82.95 Y30.41 Z5
G1 Z4.6
G1 E.8 F1800
; LINE_WIDTH: 0.427756
G1 F14072
G2 X82.821 Y30.553 I.526 J.605 E.00605
G1 X82.822 Y33.358 E.08797
G1 X82.871 Y38.227 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14072
G1 X82.871 Y39.855 E.05401
G1 X82.327 Y40.399 E.02552
G1 X82.258 Y40.399 E.00231
G3 X82.124 Y40.603 I-.169 J.035 E.00897
G1 X81.547 Y40.603 E.01913
G1 X78.736 Y37.792 E.13186
G2 X78.738 Y36.312 I-9.818 J-.751 E.04912
G1 X81.547 Y33.503 E.13178
G1 X82.124 Y33.503 E.01913
G3 X82.26 Y33.707 I-.034 J.17 E.00902
G1 X82.327 Y33.707 E.00223
G1 X82.871 Y34.251 E.02551
G1 X82.871 Y35.879 E.05401
G1 X82.822 Y40.747 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.431707
G1 F14072
G1 X82.82 Y43.552 E.08885
; LINE_WIDTH: 0.409182
G1 X82.899 Y43.609 E.0029
; LINE_WIDTH: 0.370497
G1 X82.977 Y43.666 E.00259
; CHANGE_LAYER
; Z_HEIGHT: 4.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X82.899 Y43.609 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 24/40
; update layer progress
M73 L24
M991 S0 P23 ;notify layer change
G17
G3 Z5 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X70.731 Y41.631
G1 Z4.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13493
G1 X70.384 Y41.649 E.01152
G3 X65.801 Y37.909 I-.065 J-4.598 E.21316
G3 X65.801 Y36.197 I4.837 J-.856 E.05706
G3 X70.278 Y32.452 I4.52 J.856 E.20972
G3 X70.885 Y41.614 I.041 J4.598 E.46177
G1 X70.791 Y41.625 E.00315
G1 X70.757 Y41.237 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.704 Y41.246 E.00163
G3 X70.283 Y32.844 I-.375 J-4.192 E.41641
G3 X71.065 Y32.909 I-.104 J6.036 E.02413
G3 X71.065 Y41.198 I-.735 J4.144 E.36087
G1 X70.816 Y41.229 E.00771
; WIPE_START
M204 S10000
G1 X70.704 Y41.246 E-.04295
G1 X70.379 Y41.263 E-.12379
G1 X69.92 Y41.244 E-.17478
G1 X69.691 Y41.216 E-.08736
G1 X69.241 Y41.122 E-.17471
G1 X68.85 Y40.995 E-.15641
; WIPE_END
G1 E-.04 F1800
G1 X67.806 Y33.434 Z5.2 F30000
G1 X67.267 Y29.532 Z5.2
G1 Z4.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13493
G1 X68.24 Y29.224 E.03384
G3 X70.16 Y28.952 I2.225 J8.803 E.06444
G3 X73.424 Y29.547 I.06 J8.926 E.1107
G1 X73.424 Y33.113 E.11828
G1 X72.35 Y32.595 E.03956
G2 X68.496 Y32.508 I-2.028 J4.473 E.1314
G2 X67.22 Y33.113 I6.115 J14.562 E.04687
G1 X67.22 Y29.557 E.11795
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.813 J7.835 E.08027
G3 X73.032 Y29.83 I.081 J8.208 E.08974
G1 X73.032 Y32.488 E.08168
G2 X71.845 Y31.987 I-3.157 J5.817 E.03964
G2 X67.612 Y32.488 I-1.518 J5.308 E.13448
G1 X67.612 Y29.89 E.07983
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.29781
G1 X68.942 Y29.467 E-.23426
G1 X69.536 Y29.384 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X65.568 Y31.72 Z5.2 F30000
G1 Z4.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13493
G1 X65.361 Y31.994 E.01138
G3 X63.764 Y28.453 I-1.531 J-1.44 E.27369
G3 X64.237 Y28.492 I.055 J2.248 E.0158
G3 X65.608 Y31.676 I-.407 J2.062 E.13519
G1 X65.192 Y31.566 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.07 Y31.721 E.00607
G3 X63.772 Y28.845 I-1.241 J-1.171 E.20569
G3 X64.16 Y28.876 I.047 J1.831 E.01197
G3 X65.257 Y31.484 I-.331 J1.674 E.10248
G1 X65.23 Y31.519 E.00137
; WIPE_START
M204 S10000
G1 X65.07 Y31.721 E-.09786
G1 X64.845 Y31.923 E-.11489
G1 X64.588 Y32.082 E-.11489
G1 X64.307 Y32.193 E-.11486
G1 X64.01 Y32.253 E-.11487
G1 X63.708 Y32.259 E-.11488
G1 X63.48 Y32.224 E-.08776
; WIPE_END
G1 E-.04 F1800
G1 X62.825 Y39.828 Z5.2 F30000
G1 X62.801 Y40.107 Z5.2
G1 Z4.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13493
G1 X62.492 Y39.135 E.03384
G3 X62.299 Y38.183 I9.253 J-2.375 E.03223
G3 X62.816 Y33.951 I8.615 J-1.095 E.1429
G1 X66.381 Y33.951 E.11828
G1 X65.864 Y35.025 E.03955
G2 X65.777 Y38.879 I4.473 J2.029 E.13141
G2 X66.381 Y40.155 I14.556 J-6.112 E.04686
G1 X62.826 Y40.155 E.11795
G1 X63.099 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.392 J-2.71 E.17002
G1 X65.757 Y34.343 E.08168
G2 X65.256 Y35.53 I5.977 J3.224 E.03965
G2 X65.757 Y39.763 I5.308 J1.518 E.13448
G1 X63.159 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X62.87 Y39.034 E-.29781
G1 X62.736 Y38.433 E-.23426
G1 X62.652 Y37.839 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X65.921 Y43.49 Z5.2 F30000
G1 Z4.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13493
G1 X65.913 Y43.832 E.01135
G3 X63.764 Y41.453 I-2.083 J-.279 E.31696
G3 X64.237 Y41.492 I.055 J2.246 E.0158
G3 X65.928 Y43.432 I-.407 J2.061 E.09187
G1 X65.529 Y43.504 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.523 Y43.78 E.00847
G3 X63.772 Y41.845 I-1.694 J-.227 E.23874
G3 X64.16 Y41.876 I.047 J1.829 E.01197
G3 X65.534 Y43.446 I-.331 J1.677 E.06895
; WIPE_START
M204 S10000
G1 X65.523 Y43.78 E-.12718
G1 X65.42 Y44.156 E-.14811
G1 X65.257 Y44.483 E-.13906
G1 X65.07 Y44.721 E-.11482
G1 X64.845 Y44.923 E-.11489
G1 X64.588 Y45.082 E-.11489
G1 X64.585 Y45.083 E-.00105
; WIPE_END
G1 E-.04 F1800
G1 X67.22 Y40.993 Z5.2 F30000
G1 Z4.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13493
G1 X68.293 Y41.511 E.03955
G2 X72.147 Y41.598 I2.03 J-4.52 E.13134
G2 X73.424 Y40.993 I-6.099 J-14.529 E.04686
G1 X73.424 Y44.559 E.11828
G3 X71.452 Y45.076 I-3.395 J-8.927 E.06775
G3 X67.22 Y44.559 I-1.094 J-8.624 E.14289
G1 X67.22 Y41.053 E.11629
G1 X67.612 Y41.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X68.798 Y42.119 I3.169 J-5.847 E.03965
G2 X73.032 Y41.617 I1.518 J-5.308 E.13447
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.316 E.17009
G1 X67.612 Y41.677 E.07984
; WIPE_START
M204 S10000
G1 X68.35 Y41.962 E-.30053
G1 X68.798 Y42.119 E-.18072
G1 X69.493 Y42.278 E-.27066
G1 X69.514 Y42.28 E-.00809
; WIPE_END
G1 E-.04 F1800
G1 X74.722 Y43.583 Z5.2 F30000
G1 Z4.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13493
G1 X74.73 Y43.553 E.00104
G3 X76.764 Y41.453 I2.101 J0 E.10724
G3 X77.237 Y41.492 I.055 J2.247 E.0158
G3 X74.762 Y43.921 I-.407 J2.061 E.30253
G1 X74.729 Y43.643 E.00931
G1 X75.113 Y43.576 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.123 Y43.553 E.00075
G3 X76.772 Y41.845 I1.706 J-.002 E.08069
G3 X77.16 Y41.876 I.047 J1.829 E.01197
G3 X75.149 Y43.852 I-.331 J1.674 E.22754
G1 X75.121 Y43.635 E.00672
; WIPE_START
M204 S10000
G1 X75.123 Y43.553 E-.03124
G1 X75.138 Y43.252 E-.11455
G1 X75.217 Y42.96 E-.11488
G1 X75.347 Y42.687 E-.11489
G1 X75.429 Y42.56 E-.05748
G1 X75.626 Y42.33 E-.11487
G1 X75.86 Y42.139 E-.11492
G1 X76.083 Y42.014 E-.09716
; WIPE_END
G1 E-.04 F1800
G1 X74.262 Y40.155 Z5.2 F30000
G1 Z4.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13493
G1 X74.78 Y39.081 E.03956
G2 X74.866 Y35.227 I-4.52 J-2.029 E.13133
G2 X74.262 Y33.951 I-14.529 J6.099 E.04686
G1 X77.827 Y33.951 E.11828
G3 X78.293 Y35.603 I-11.254 J4.063 E.05699
G3 X77.828 Y40.155 I-8.496 J1.431 E.15362
G1 X74.322 Y40.155 E.11629
G1 X74.886 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X75.387 Y38.576 I-5.817 J-3.157 E.03964
G2 X74.886 Y34.343 I-5.308 J-1.518 E.13448
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.392 J2.71 E.17002
G1 X74.946 Y39.763 E.07984
; WIPE_START
M204 S10000
G1 X75.23 Y39.025 E-.30056
G1 X75.387 Y38.576 E-.18056
G1 X75.546 Y37.882 E-.27081
G1 X75.549 Y37.86 E-.00806
; WIPE_END
G1 E-.04 F1800
G1 X78.724 Y30.92 Z5.2 F30000
G1 X78.921 Y30.49 Z5.2
G1 Z4.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13493
G1 X78.913 Y30.832 E.01135
G3 X76.764 Y28.453 I-2.082 J-.279 E.31689
G3 X77.237 Y28.492 I.055 J2.249 E.0158
G3 X78.928 Y30.432 I-.407 J2.061 E.09186
G1 X78.528 Y30.531 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.52 Y30.78 E.00765
G3 X76.772 Y28.845 I-1.691 J-.229 E.23827
G3 X77.16 Y28.876 I.047 J1.831 E.01197
G3 X78.534 Y30.471 I-.331 J1.674 E.0697
; WIPE_START
M204 S10000
G1 X78.52 Y30.78 E-.11735
G1 X78.42 Y31.156 E-.14794
G1 X78.257 Y31.483 E-.13905
G1 X78.07 Y31.721 E-.11479
G1 X77.845 Y31.923 E-.11492
G1 X77.588 Y32.082 E-.11489
G1 X77.561 Y32.093 E-.01106
; WIPE_END
G1 E-.04 F1800
G1 X71.236 Y36.364 Z5.2 F30000
G1 X58.22 Y45.155 Z5.2
G1 Z4.8
M73 P75 R3
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13493
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.036 J-1.622 E.08216
G1 X61.424 Y30.537 E.43229
G2 X59.837 Y28.951 I-1.622 J.036 E.08216
G1 X58.22 Y28.951 E.05367
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12592
G1 X77.887 Y28.158 E.6788
G3 X79.22 Y29.564 I-.067 J1.398 E.07099
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.944 Y30.175 I.191 J1.789 E.01734
G3 X83.22 Y30.569 I-.133 J.386 E.01702
G1 X83.22 Y43.537 E.43019
G3 X82.806 Y43.951 I-.402 J.012 E.02174
G1 X82.424 Y43.951 E.01268
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.11911
G3 X77.81 Y45.951 I-1.401 J.008 E.07356
G1 X57.424 Y45.951 E.67626
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.021 J-1.226 E.05786
G1 X61.032 Y30.547 E.3998
G2 X59.827 Y29.343 I-1.226 J.021 E.05786
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X77.902 Y27.766 E.64128
G3 X79.612 Y29.557 I-.081 J1.789 E.08401
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.904 Y29.767 I.392 J8.323 E.02682
G3 X83.612 Y30.558 I-.096 J.797 E.03562
G1 X83.612 Y43.547 E.39911
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.0985
G3 X77.817 Y46.343 I-1.793 J.001 E.08661
G1 X57.032 Y46.343 E.63869
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46248
G1 X60.073 Y44.737 E-.09403
G1 X60.314 Y44.659 E-.09614
G1 X60.533 Y44.532 E-.09617
G1 X60.555 Y44.512 E-.01118
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z5.2 F30000
G1 Z4.8
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.43172
G1 F13493
G1 X57.822 Y42.358 E.09505
G1 X57.822 Y45.358 F30000
; LINE_WIDTH: 0.470633
G1 F13493
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432212
G2 X59.853 Y45.553 I.913 J-71.928 E.05828
G1 X60.042 Y45.547 E.00598
; LINE_WIDTH: 0.473564
G2 X60.528 Y45.494 I-.292 J-4.894 E.01717
G1 X61.67 Y44.8 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13493
G1 X61.547 Y44.849 E.00409
G1 X61.398 Y44.767 E.00522
G1 X61.018 Y45.148 E.01654
G1 X60.888 Y45.23 E.0047
G1 X60.932 Y45.559 E.01018
G1 X62.019 Y45.559 E.03342
G1 X61.996 Y45.434 E.0039
G3 X62.086 Y45.322 I.443 J.266 E.00442
G1 X61.781 Y44.988 E.01392
G1 X61.701 Y44.851 E.00486
G1 X61.494 Y45.163 F30000
; LINE_WIDTH: 0.38356
G1 F13493
G1 X61.43 Y45.2 E.00205
G1 X61.479 Y45.228 E.00156
G1 X61.469 Y44.346 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.116523
G1 F13493
G1 X61.593 Y44.138 E.00145
G1 X61.627 Y42.635 F30000
; LINE_WIDTH: 0.146497
G1 F13493
G1 X61.758 Y42.444 E.00196
; LINE_WIDTH: 0.112279
G1 X61.827 Y42.348 E.00067
G1 X64.116 Y41.12 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13493
G3 X65.55 Y41.825 I-.34 J2.502 E.0539
G1 X66.573 Y40.801 E.048
G1 X66.372 Y40.503 E.01193
G1 X66.096 Y40.503 E.00915
G1 X66.871 Y41.279 E.03637
G1 X66.871 Y42.907 E.05401
G1 X67.188 Y40.726 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114189
G1 F13493
G1 X67.016 Y40.612 E.0012
G1 X66.763 Y40.358 F30000
; LINE_WIDTH: 0.114489
G1 F13493
G1 X66.65 Y40.19 E.00118
; WIPE_START
G1 F15000
G1 X66.763 Y40.358 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.198 Y38.802 Z5.2 F30000
G1 Z4.8
G1 E.8 F1800
; LINE_WIDTH: 0.549794
G1 F12429.134
G1 X61.89 Y38.575 E.01581
G1 X61.877 Y38.412 E.00674
; LINE_WIDTH: 0.528875
G1 F12964.164
G1 X61.864 Y38.249 E.00647
; LINE_WIDTH: 0.495081
G1 F13493
G1 X61.843 Y37.907 E.01263
; LINE_WIDTH: 0.446822
G1 X61.822 Y37.219 E.02266
G1 X61.843 Y36.207 E.03331
; LINE_WIDTH: 0.494009
G1 X61.863 Y35.866 E.01257
; LINE_WIDTH: 0.528116
G1 F12984.44
G1 X61.877 Y35.694 E.00683
; LINE_WIDTH: 0.554958
G1 F12303.793
G1 X61.89 Y35.531 E.00681
; LINE_WIDTH: 0.547612
G1 F12482.871
G1 X62.198 Y35.303 E.01575
G1 X61.827 Y31.758 F30000
; LINE_WIDTH: 0.112306
G1 F13493
G1 X61.758 Y31.662 E.00067
; LINE_WIDTH: 0.146559
G1 X61.627 Y31.471 E.00196
G1 X61.649 Y31.386 F30000
; LINE_WIDTH: 0.109634
G1 F13493
G3 X61.662 Y31.617 I-.566 J.147 E.00126
G1 X61.564 Y30.003 F30000
; LINE_WIDTH: 0.114492
G1 F13493
G1 X61.559 Y29.936 E.00039
G2 X61.469 Y29.759 I-.52 J.153 E.00116
G1 X61.677 Y29.31 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13493
G1 X61.81 Y29.08 E.00816
G1 X62.093 Y28.783 E.01262
G1 X62.002 Y28.665 E.00457
G1 X62.023 Y28.548 E.00368
G1 X60.932 Y28.548 E.03354
G1 X60.889 Y28.875 E.01016
G1 X61.29 Y29.202 E.0159
G1 X61.397 Y29.339 E.00534
G1 X61.571 Y29.254 E.00594
G1 X61.624 Y29.282 E.00184
G1 X61.514 Y28.868 F30000
; LINE_WIDTH: 0.37982
G1 F13493
G1 X61.451 Y28.905 E.002
G1 X61.498 Y28.932 E.00151
G1 X60.528 Y28.612 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.473564
G1 F13493
G2 X60.042 Y28.558 I-.777 J4.831 E.01717
; LINE_WIDTH: 0.432211
G1 X59.853 Y28.553 E.00598
G2 X58.016 Y28.553 I-.924 J71.998 E.05828
; LINE_WIDTH: 0.448395
G1 X57.935 Y28.57 E.00272
; LINE_WIDTH: 0.470635
G1 X57.855 Y28.586 E.00287
G1 X57.822 Y28.747 E.00573
; LINE_WIDTH: 0.43172
G1 X57.822 Y31.747 E.09505
; WIPE_START
G1 F15000
G1 X57.822 Y29.747 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.487 Y28.643 Z5.2 F30000
G1 Z4.8
G1 E.8 F1800
; LINE_WIDTH: 0.112295
G1 F13493
G1 X62.578 Y28.568 E.00067
; LINE_WIDTH: 0.138789
G1 X62.669 Y28.493 E.00092
; LINE_WIDTH: 0.170401
G1 X62.848 Y28.358 E.00233
G1 X62.99 Y28.38 F30000
; LINE_WIDTH: 0.128836
G1 F13493
G2 X62.63 Y28.455 I1.429 J7.857 E.00258
G1 X64.757 Y28.358 F30000
; LINE_WIDTH: 0.150619
G1 F13493
G1 X64.976 Y28.515 E.00236
; LINE_WIDTH: 0.112336
G1 X65.071 Y28.586 E.00067
G1 X66.871 Y31.199 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13493
G1 X66.871 Y32.827 E.05401
G1 X66.096 Y33.603 E.03637
G1 X66.372 Y33.603 E.00916
G1 X66.573 Y33.304 E.01193
G1 X65.551 Y32.283 E.04793
G3 X64.116 Y32.985 I-1.732 J-1.721 E.05401
G1 X66.65 Y33.915 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114401
G1 F13493
G1 X66.764 Y33.747 E.00118
G1 X67.016 Y33.494 F30000
; LINE_WIDTH: 0.114279
G1 F13493
G1 X67.188 Y33.379 E.0012
; WIPE_START
G1 F15000
G1 X67.016 Y33.494 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.572 Y28.929 Z5.2 F30000
G1 Z4.8
G1 E.8 F1800
; LINE_WIDTH: 0.549794
G1 F12429.134
G1 X68.799 Y28.621 E.01581
G1 X68.962 Y28.608 E.00674
; LINE_WIDTH: 0.528875
G1 F12964.164
G1 X69.125 Y28.595 E.00647
; LINE_WIDTH: 0.495081
G1 F13493
G1 X69.467 Y28.574 E.01263
; LINE_WIDTH: 0.446822
G1 X70.156 Y28.554 E.02266
G1 X71.167 Y28.574 E.03331
; LINE_WIDTH: 0.494009
G1 X71.509 Y28.594 E.01257
; LINE_WIDTH: 0.528117
G1 F12984.419
G1 X71.681 Y28.608 E.00683
; LINE_WIDTH: 0.55496
G1 F12303.736
G1 X71.844 Y28.621 E.00681
; LINE_WIDTH: 0.547627
G1 F12482.492
G1 X72.071 Y28.929 E.01575
G1 X75.487 Y28.643 F30000
; LINE_WIDTH: 0.112295
G1 F13493
G1 X75.578 Y28.568 E.00067
; LINE_WIDTH: 0.138789
G1 X75.669 Y28.493 E.00092
; LINE_WIDTH: 0.170401
G1 X75.848 Y28.358 E.00233
G1 X75.99 Y28.38 F30000
; LINE_WIDTH: 0.128836
G1 F13493
G2 X75.63 Y28.455 I1.43 J7.865 E.00258
G1 X77.661 Y28.371 F30000
; LINE_WIDTH: 0.178525
G1 F13493
G3 X78.575 Y28.627 I-5.352 J20.858 E.0105
G1 X78.277 Y28.595 F30000
; LINE_WIDTH: 0.293127
G1 F13493
G2 X78.139 Y28.523 I-1.034 J1.796 E.00317
; LINE_WIDTH: 0.260972
G1 X78.064 Y28.49 E.00146
; LINE_WIDTH: 0.236007
G1 X77.704 Y28.359 E.00603
G1 X78.277 Y28.595 F30000
; LINE_WIDTH: 0.33544
G1 F13493
G3 X78.733 Y29.026 I-.79 J1.294 E.01509
G1 X78.744 Y29.042 E.00044
; LINE_WIDTH: 0.299049
G3 X78.851 Y29.231 I-2.632 J1.611 E.00454
G1 X78.855 Y29.24 E.00021
; LINE_WIDTH: 0.247791
G3 X78.914 Y29.388 I-1.953 J.859 E.00265
; LINE_WIDTH: 0.197166
G1 X79.009 Y29.717 E.0043
G1 X78.994 Y29.719 F30000
; LINE_WIDTH: 0.112333
G1 F13493
G2 X78.825 Y28.907 I-18.062 J3.338 E.0047
G1 X78.994 Y31.386 F30000
; LINE_WIDTH: 0.112287
G1 F13493
G3 X78.93 Y31.714 I-8.061 J-1.404 E.00189
G1 X78.907 Y31.66 F30000
; LINE_WIDTH: 0.138886
G1 F13493
G1 X78.834 Y31.752 E.00092
; LINE_WIDTH: 0.112348
G1 X78.76 Y31.845 E.00067
G1 X78.907 Y31.66 F30000
; LINE_WIDTH: 0.165144
G1 F13493
G1 X79.016 Y31.507 E.00187
G1 X76.176 Y33.603 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13493
G1 X74.547 Y33.603 E.05401
G1 X73.772 Y32.827 E.03637
G1 X73.772 Y33.104 E.00918
G1 X74.071 Y33.304 E.01192
G1 X75.089 Y32.285 E.04778
G3 X74.395 Y30.847 I2.041 J-1.871 E.05374
G1 X73.456 Y33.381 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114214
G1 F13493
G1 X73.627 Y33.495 E.0012
G1 X73.808 Y33.747 F30000
; LINE_WIDTH: 0.120472
G1 F13493
G1 X73.91 Y33.791 E.0007
G1 X73.996 Y33.921 E.00098
; WIPE_START
G1 F15000
G1 X73.91 Y33.791 E-.44331
G1 X73.808 Y33.747 E-.31669
; WIPE_END
G1 E-.04 F1800
G1 X73.995 Y40.185 Z5.2 F30000
G1 Z4.8
G1 E.8 F1800
; LINE_WIDTH: 0.120394
G1 F13493
G1 X73.91 Y40.315 E.00098
G1 X73.808 Y40.358 E.0007
G1 X73.627 Y40.611 F30000
; LINE_WIDTH: 0.114355
G1 F13493
G1 X73.455 Y40.726 E.0012
G1 X74.395 Y43.259 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13493
G3 X75.089 Y41.82 I2.501 J.32 E.0539
G1 X74.071 Y40.802 E.04777
G1 X73.772 Y41.002 E.01193
G1 X73.772 Y41.278 E.00918
G1 X74.547 Y40.503 E.03637
G1 X76.176 Y40.503 E.05401
G1 X78.761 Y42.261 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112301
G1 F13493
G1 X78.834 Y42.353 E.00067
; LINE_WIDTH: 0.138719
G1 X78.907 Y42.446 E.00092
; LINE_WIDTH: 0.164991
G1 X79.016 Y42.599 E.00187
G1 X78.994 Y42.719 F30000
; LINE_WIDTH: 0.112239
G1 F13493
G2 X78.93 Y42.392 I-8.299 J1.447 E.00188
G1 X78.994 Y44.386 F30000
; LINE_WIDTH: 0.112367
G1 F13493
G3 X78.824 Y45.2 I-17.677 J-3.268 E.00471
G1 X78.744 Y45.064 F30000
; LINE_WIDTH: 0.33545
G1 F13493
G1 X78.733 Y45.079 E.00044
G3 X78.277 Y45.511 I-1.248 J-.864 E.01508
; LINE_WIDTH: 0.293153
G3 X78.139 Y45.583 I-1.037 J-1.802 E.00317
; LINE_WIDTH: 0.260966
G1 X78.064 Y45.616 E.00146
; LINE_WIDTH: 0.235873
G1 X77.705 Y45.747 E.00602
G1 X77.66 Y45.731 F30000
; LINE_WIDTH: 0.183514
G1 F13493
G2 X78.552 Y45.497 I-4.797 J-20.076 E.01057
G1 X78.744 Y45.064 F30000
; LINE_WIDTH: 0.299062
G1 F13493
G2 X78.851 Y44.875 I-2.632 J-1.611 E.00454
G1 X78.855 Y44.865 E.00021
; LINE_WIDTH: 0.247792
G2 X78.914 Y44.717 I-1.949 J-.857 E.00266
; LINE_WIDTH: 0.19713
G1 X79.009 Y44.389 E.0043
G1 X75.99 Y45.725 F30000
; LINE_WIDTH: 0.128856
G1 F13493
G3 X75.63 Y45.651 I1.434 J-7.881 E.00258
G1 X75.669 Y45.613 F30000
; LINE_WIDTH: 0.17045
G1 F13493
G1 X75.848 Y45.747 E.00232
G1 X75.669 Y45.613 F30000
; LINE_WIDTH: 0.138574
G1 F13493
G1 X75.59 Y45.548 E.0008
; LINE_WIDTH: 0.108057
G1 X75.487 Y45.462 E.00071
G1 X72.071 Y45.177 F30000
; LINE_WIDTH: 0.547595
G1 F12483.293
G1 X71.844 Y45.485 E.01575
; LINE_WIDTH: 0.554974
G1 F12303.407
G1 X71.681 Y45.498 E.00682
; LINE_WIDTH: 0.528132
G1 F12984.02
G1 X71.509 Y45.511 E.00683
; LINE_WIDTH: 0.494007
G1 F13493
G1 X71.167 Y45.532 E.01257
; LINE_WIDTH: 0.446822
G1 X70.156 Y45.552 E.03331
G1 X69.467 Y45.531 E.02266
; LINE_WIDTH: 0.495094
G1 X69.125 Y45.511 E.01263
; LINE_WIDTH: 0.528868
G1 F12964.367
G1 X68.962 Y45.498 E.00647
; LINE_WIDTH: 0.549844
G1 F12427.91
G1 X68.799 Y45.485 E.00675
G1 X68.572 Y45.177 E.01582
G1 X65.071 Y45.52 F30000
; LINE_WIDTH: 0.112335
G1 F13493
G1 X64.976 Y45.591 E.00067
; LINE_WIDTH: 0.15061
G1 X64.757 Y45.747 E.00236
G1 X62.99 Y45.725 F30000
; LINE_WIDTH: 0.128856
G1 F13493
G3 X62.63 Y45.651 I1.432 J-7.873 E.00258
G1 X62.669 Y45.613 F30000
; LINE_WIDTH: 0.138574
G1 F13493
G1 X62.59 Y45.548 E.0008
; LINE_WIDTH: 0.108058
G1 X62.487 Y45.462 E.00071
G1 X62.669 Y45.613 F30000
; LINE_WIDTH: 0.17045
G1 F13493
G1 X62.848 Y45.747 E.00232
; WIPE_START
G1 F15000
G1 X62.669 Y45.613 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X70.262 Y44.837 Z5.2 F30000
G1 X82.82 Y43.552 Z5.2
G1 Z4.8
G1 E.8 F1800
; LINE_WIDTH: 0.408893
G1 F13493
G1 X82.899 Y43.609 E.0029
; LINE_WIDTH: 0.369645
G1 X82.977 Y43.666 E.00258
G1 X82.82 Y43.552 F30000
; LINE_WIDTH: 0.431707
G1 F13493
G1 X82.822 Y40.747 E.08885
G1 X82.871 Y35.879 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13493
G1 X82.871 Y34.251 E.05401
G1 X82.327 Y33.707 E.02551
G1 X82.26 Y33.707 E.00223
G2 X82.124 Y33.503 I-.17 J-.033 E.00902
G1 X81.547 Y33.503 E.01913
G1 X78.736 Y36.314 E.13186
G3 X78.736 Y37.792 I-8.012 J.739 E.04909
G1 X81.547 Y40.603 E.13186
G1 X82.124 Y40.603 E.01913
G2 X82.258 Y40.399 I-.035 J-.169 E.00897
G1 X82.327 Y40.399 E.00231
G1 X82.871 Y39.855 E.02552
G1 X82.871 Y38.227 E.05401
G1 X82.822 Y33.358 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.427689
G1 F13493
G1 X82.822 Y30.553 E.08796
G3 X82.989 Y30.458 I.458 J.611 E.00605
; CHANGE_LAYER
; Z_HEIGHT: 5
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X82.822 Y30.553 E-.07309
G1 X82.822 Y32.361 E-.68691
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 25/40
; update layer progress
M73 L25
M991 S0 P24 ;notify layer change
G17
G3 Z5.2 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X70.866 Y41.622
G1 Z5
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13620
G1 X70.385 Y41.655 E.01601
G3 X70.283 Y32.452 I-.054 J-4.601 E.47976
G3 X71.134 Y32.523 I-.121 J6.633 E.02834
G3 X70.926 Y41.616 I-.804 J4.531 E.43293
G1 X70.774 Y41.236 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.379 Y41.257 E.01216
G3 X70.289 Y32.844 I-.049 J-4.206 E.40632
G3 X71.065 Y32.909 I-.115 J6.085 E.02396
G3 X70.837 Y41.227 I-.735 J4.142 E.36773
G1 X70.834 Y41.227 E.00011
; WIPE_START
M204 S10000
G1 X70.379 Y41.257 E-.17311
G1 X69.92 Y41.244 E-.17468
G1 X69.465 Y41.175 E-.17475
G1 X69.021 Y41.057 E-.17472
G1 X68.867 Y40.997 E-.06273
; WIPE_END
G1 E-.04 F1800
G1 X67.812 Y33.438 Z5.4 F30000
G1 X67.267 Y29.532 Z5.4
G1 Z5
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13620
G1 X68.24 Y29.224 E.03384
G3 X70.16 Y28.952 I2.225 J8.803 E.06444
G3 X73.424 Y29.547 I.06 J8.926 E.1107
G1 X73.424 Y33.113 E.11828
G1 X72.35 Y32.595 E.03955
G2 X68.496 Y32.508 I-2.028 J4.473 E.1314
G2 X67.22 Y33.113 I6.108 J14.548 E.04687
G1 X67.22 Y29.557 E.11795
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.813 J7.836 E.08027
G3 X73.032 Y29.83 I.081 J8.209 E.08974
G1 X73.032 Y32.488 E.08168
G2 X69.116 Y31.903 I-2.721 J4.818 E.1244
G2 X67.612 Y32.488 I1.611 J6.372 E.04973
G1 X67.612 Y29.89 E.07983
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.29781
G1 X68.942 Y29.467 E-.23425
G1 X69.536 Y29.384 E-.22794
; WIPE_END
G1 E-.04 F1800
G1 X65.579 Y31.692 Z5.4 F30000
G1 Z5
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13620
G1 X65.482 Y31.852 E.00621
G3 X63.76 Y28.453 I-1.652 J-1.299 E.2797
G3 X64.237 Y28.492 I.058 J2.251 E.01591
G3 X65.686 Y31.539 I-.407 J2.061 E.12995
G1 X65.614 Y31.643 E.00418
G1 X65.188 Y31.571 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.073 Y31.724 E.00589
G3 X63.769 Y28.845 I-1.245 J-1.171 E.20599
G3 X64.16 Y28.876 I.05 J1.833 E.01207
G3 X65.261 Y31.486 I-.331 J1.677 E.10257
G1 X65.227 Y31.525 E.00159
; WIPE_START
M204 S10000
G1 X65.073 Y31.724 E-.09558
G1 X64.845 Y31.923 E-.11497
G1 X64.588 Y32.082 E-.1149
G1 X64.307 Y32.193 E-.11487
G1 X64.01 Y32.253 E-.11486
G1 X63.708 Y32.259 E-.11489
G1 X63.474 Y32.223 E-.08992
; WIPE_END
G1 E-.04 F1800
G1 X62.824 Y39.828 Z5.4 F30000
G1 X62.801 Y40.107 Z5.4
G1 Z5
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13620
G1 X62.492 Y39.135 E.03384
G3 X62.299 Y38.183 I9.253 J-2.375 E.03223
G3 X62.816 Y33.951 I8.617 J-1.095 E.1429
G1 X66.381 Y33.951 E.11828
G1 X65.863 Y35.025 E.03956
G2 X65.748 Y38.802 I4.467 J2.027 E.12867
G1 X65.777 Y38.879 E.00273
G2 X66.381 Y40.155 I14.54 J-6.105 E.04686
G1 X62.826 Y40.155 E.11795
G1 X63.099 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.392 J-2.71 E.17002
G1 X65.757 Y34.343 E.08168
G2 X65.16 Y35.902 I5.708 J3.081 E.05143
G2 X65.757 Y39.763 I5.42 J1.138 E.1227
G1 X63.159 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X62.87 Y39.034 E-.29781
G1 X62.736 Y38.433 E-.23426
G1 X62.652 Y37.839 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X65.918 Y43.43 Z5.4 F30000
G1 Z5
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13620
G1 X65.93 Y43.46 E.00105
G3 X63.76 Y41.453 I-2.099 J.094 E.32925
G3 X64.237 Y41.492 I.058 J2.248 E.01591
G3 X65.88 Y43.09 I-.407 J2.061 E.08041
G1 X65.911 Y43.37 E.00936
G1 X65.529 Y43.498 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.523 Y43.78 E.00867
G3 X63.769 Y41.845 I-1.694 J-.227 E.23864
G3 X64.16 Y41.876 I.05 J1.83 E.01207
G3 X65.534 Y43.439 I-.331 J1.677 E.06875
; WIPE_START
M204 S10000
G1 X65.523 Y43.78 E-.12959
G1 X65.419 Y44.159 E-.14933
G1 X65.257 Y44.483 E-.13777
G1 X65.07 Y44.721 E-.11489
G1 X64.845 Y44.923 E-.11482
G1 X64.591 Y45.08 E-.1136
; WIPE_END
G1 E-.04 F1800
G1 X67.22 Y40.993 Z5.4 F30000
G1 Z5
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13620
G1 X68.293 Y41.511 E.03955
G2 X72.147 Y41.598 I2.03 J-4.52 E.13134
G2 X73.424 Y40.993 I-6.105 J-14.54 E.04686
G1 X73.424 Y44.559 E.11828
G3 X71.452 Y45.076 I-3.395 J-8.928 E.06775
G3 X67.22 Y44.559 I-1.094 J-8.624 E.1429
G1 X67.22 Y41.053 E.11629
G1 X67.612 Y41.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X71.473 Y42.215 I2.723 J-4.822 E.1227
G2 X73.032 Y41.617 I-1.522 J-6.306 E.05143
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.316 E.17009
G1 X67.612 Y41.677 E.07984
; WIPE_START
M204 S10000
G1 X68.131 Y41.868 E-.21027
G1 X68.572 Y42.045 E-.18065
G1 X69.027 Y42.182 E-.18064
G1 X69.493 Y42.278 E-.18054
G1 X69.514 Y42.28 E-.00791
; WIPE_END
G1 E-.04 F1800
G1 X74.727 Y43.552 Z5.4 F30000
G1 Z5
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13620
G1 X74.735 Y43.368 E.00612
G3 X76.76 Y41.453 I2.092 J.184 E.10109
G3 X77.665 Y45.477 I.054 J2.101 E.19179
G3 X74.735 Y43.738 I-.838 J-1.925 E.13183
G1 X74.73 Y43.612 E.00418
G1 X75.112 Y43.571 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.12 Y43.553 E.00061
G3 X76.769 Y41.845 I1.709 J0 E.08065
G3 X77.16 Y41.876 I.05 J1.83 E.01207
G3 X75.126 Y43.703 I-.331 J1.677 E.23261
G1 X75.119 Y43.631 E.00223
; WIPE_START
M204 S10000
M73 P76 R3
G1 X75.12 Y43.553 E-.02967
G1 X75.138 Y43.252 E-.11463
G1 X75.253 Y42.877 E-.14907
G1 X75.429 Y42.56 E-.13775
G1 X75.626 Y42.33 E-.1149
G1 X75.86 Y42.139 E-.11489
G1 X76.087 Y42.012 E-.09908
; WIPE_END
G1 E-.04 F1800
G1 X74.262 Y40.155 Z5.4 F30000
G1 Z5
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13620
G1 X74.78 Y39.081 E.03955
G2 X74.866 Y35.227 I-4.52 J-2.03 E.13134
G2 X74.262 Y33.951 I-14.54 J6.105 E.04686
G1 X77.827 Y33.951 E.11828
G3 X78.345 Y35.923 I-8.928 J3.395 E.06775
G3 X77.828 Y40.155 I-8.624 J1.094 E.1429
G1 X74.322 Y40.155 E.11629
G1 X74.886 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X75.483 Y35.902 I-4.821 J-2.723 E.1227
G2 X74.886 Y34.343 I-6.306 J1.522 E.05143
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.316 J2.71 E.17009
G1 X74.946 Y39.763 E.07984
; WIPE_START
M204 S10000
G1 X75.137 Y39.243 E-.21025
G1 X75.314 Y38.802 E-.18065
G1 X75.451 Y38.347 E-.18063
G1 X75.546 Y37.882 E-.18058
G1 X75.549 Y37.861 E-.00788
; WIPE_END
G1 E-.04 F1800
G1 X78.724 Y30.92 Z5.4 F30000
G1 X78.921 Y30.49 Z5.4
G1 Z5
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13620
G1 X78.898 Y30.83 E.0113
G3 X77.665 Y32.477 I-2.084 J-.276 E.0713
G3 X76.76 Y28.453 I-.838 J-1.925 E.24522
G3 X78.913 Y30.431 I.054 J2.101 E.10722
G1 X78.528 Y30.532 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.523 Y30.78 E.00764
G3 X76.769 Y28.845 I-1.694 J-.227 E.23864
G3 X77.16 Y28.876 I.05 J1.833 E.01207
G3 X78.536 Y30.472 I-.331 J1.677 E.06976
; WIPE_START
M204 S10000
G1 X78.523 Y30.78 E-.11708
G1 X78.419 Y31.159 E-.14933
G1 X78.257 Y31.483 E-.13777
G1 X78.07 Y31.721 E-.11489
G1 X77.845 Y31.923 E-.11483
G1 X77.588 Y32.082 E-.11489
G1 X77.56 Y32.093 E-.01122
; WIPE_END
G1 E-.04 F1800
G1 X71.235 Y36.364 Z5.4 F30000
G1 X58.22 Y45.155 Z5.4
G1 Z5
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13620
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.019 J-1.606 E.08238
G1 X61.424 Y30.537 E.43229
G2 X59.837 Y28.951 I-1.606 J.019 E.08238
G1 X58.22 Y28.951 E.05367
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12592
G1 X77.891 Y28.158 E.67893
G3 X79.22 Y29.564 I-.078 J1.405 E.07077
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.944 Y30.175 I.191 J1.791 E.01734
G3 X83.22 Y30.569 I-.134 J.387 E.01703
G1 X83.22 Y43.537 E.43019
G3 X82.806 Y43.951 I-.402 J.012 E.02174
G1 X82.424 Y43.951 E.01268
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.11911
G3 X77.81 Y45.951 I-1.401 J.008 E.07356
G1 X57.424 Y45.951 E.67626
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.009 J-1.213 E.05802
G1 X61.032 Y30.547 E.3998
G2 X59.827 Y29.343 I-1.213 J.009 E.05802
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X77.905 Y27.766 E.64139
G3 X79.612 Y29.557 I-.095 J1.799 E.08378
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.904 Y29.767 I.392 J8.323 E.02682
G3 X83.612 Y30.558 I-.096 J.797 E.03562
G1 X83.612 Y43.547 E.39911
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.0985
G3 X77.817 Y46.343 I-1.793 J.001 E.08661
G1 X57.032 Y46.343 E.63869
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46248
G1 X60.073 Y44.737 E-.09405
G1 X60.314 Y44.659 E-.09614
G1 X60.533 Y44.532 E-.09614
G1 X60.555 Y44.512 E-.0112
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z5.4 F30000
G1 Z5
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.43172
G1 F13620
G1 X57.822 Y42.358 E.09505
G1 X57.822 Y45.358 F30000
; LINE_WIDTH: 0.470633
G1 F13620
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432212
G2 X59.853 Y45.553 I.913 J-71.928 E.05828
G1 X60.042 Y45.547 E.00599
; LINE_WIDTH: 0.473571
G2 X60.528 Y45.494 I-.292 J-4.9 E.01717
G1 X61.677 Y44.796 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13620
G1 X61.55 Y44.849 E.00423
G1 X61.388 Y44.762 E.00567
G1 X61.139 Y45.051 E.01172
G1 X60.888 Y45.226 E.00942
G1 X60.932 Y45.559 E.0103
G1 X62.02 Y45.559 E.03344
G1 X61.997 Y45.434 E.00389
G3 X62.09 Y45.319 I.472 J.287 E.00456
G1 X61.781 Y44.986 E.01397
G1 X61.706 Y44.849 E.0048
G1 X61.469 Y44.347 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.11453
G1 F13620
G2 X61.559 Y44.17 I-.431 J-.33 E.00116
G1 X61.564 Y44.102 E.0004
G1 X61.627 Y42.635 F30000
; LINE_WIDTH: 0.146484
G1 F13620
G1 X61.758 Y42.444 E.00196
; LINE_WIDTH: 0.112302
G1 X61.827 Y42.348 E.00067
G1 X62.487 Y45.463 F30000
; LINE_WIDTH: 0.108058
G1 F13620
G1 X62.59 Y45.548 E.00071
; LINE_WIDTH: 0.138573
G1 X62.669 Y45.613 E.0008
; LINE_WIDTH: 0.170431
G1 X62.848 Y45.747 E.00232
G1 X62.99 Y45.725 F30000
; LINE_WIDTH: 0.128849
G1 F13620
G3 X62.63 Y45.651 I1.463 J-8.035 E.00257
G1 X64.757 Y45.747 F30000
; LINE_WIDTH: 0.150554
G1 F13620
G1 X64.976 Y45.591 E.00236
; LINE_WIDTH: 0.112278
G1 X65.07 Y45.52 E.00067
G1 X66.871 Y42.907 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13620
G1 X66.871 Y41.278 E.05401
G1 X66.096 Y40.503 E.03637
G1 X66.372 Y40.503 E.00915
G1 X66.573 Y40.801 E.01193
G1 X65.55 Y41.825 E.048
G2 X64.116 Y41.12 I-1.773 J1.798 E.0539
G1 X66.65 Y40.19 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114465
G1 F13620
G1 X66.763 Y40.358 E.00118
G1 X67.016 Y40.612 F30000
; LINE_WIDTH: 0.114185
G1 F13620
G1 X67.188 Y40.726 E.0012
; WIPE_START
G1 F15000
G1 X67.016 Y40.612 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.572 Y45.177 Z5.4 F30000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.549859
G1 F12427.545
G1 X68.799 Y45.485 E.01581
G1 X68.962 Y45.498 E.00675
; LINE_WIDTH: 0.528868
G1 F12964.346
G1 X69.125 Y45.511 E.00647
; LINE_WIDTH: 0.495094
G1 F13620
G1 X69.467 Y45.531 E.01263
; LINE_WIDTH: 0.446821
G1 X70.156 Y45.552 E.02266
G1 X71.167 Y45.532 E.03331
; LINE_WIDTH: 0.493996
G1 X71.509 Y45.511 E.01257
; LINE_WIDTH: 0.528125
G1 F12984.206
G1 X71.681 Y45.498 E.00683
; LINE_WIDTH: 0.554959
G1 F12303.768
G1 X71.844 Y45.485 E.00681
; LINE_WIDTH: 0.547689
G1 F12480.957
G1 X72.071 Y45.177 E.01575
G1 X75.487 Y45.463 F30000
; LINE_WIDTH: 0.108057
G1 F13620
G1 X75.59 Y45.548 E.00071
; LINE_WIDTH: 0.138573
G1 X75.669 Y45.613 E.0008
; LINE_WIDTH: 0.170431
G1 X75.848 Y45.747 E.00232
G1 X75.99 Y45.725 F30000
; LINE_WIDTH: 0.12885
G1 F13620
G3 X75.63 Y45.651 I1.465 J-8.044 E.00257
G1 X77.66 Y45.731 F30000
; LINE_WIDTH: 0.183551
G1 F13620
G2 X78.551 Y45.497 I-4.878 J-20.406 E.01056
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.29318
G1 F13620
G3 X78.139 Y45.583 I-1.036 J-1.799 E.00317
; LINE_WIDTH: 0.260995
G1 X78.064 Y45.616 E.00146
; LINE_WIDTH: 0.235869
G1 X77.704 Y45.747 E.00602
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.335449
G1 F13620
G2 X78.733 Y45.079 I-.791 J-1.295 E.01508
G1 X78.744 Y45.064 E.00044
; LINE_WIDTH: 0.299057
G2 X78.851 Y44.875 I-2.63 J-1.61 E.00454
G1 X78.855 Y44.865 E.00021
; LINE_WIDTH: 0.247792
G2 X78.914 Y44.717 I-1.944 J-.855 E.00265
; LINE_WIDTH: 0.197118
G1 X79.009 Y44.389 E.0043
G1 X78.994 Y44.386 F30000
; LINE_WIDTH: 0.112331
G1 F13620
G3 X78.824 Y45.199 I-18.064 J-3.338 E.0047
G1 X78.994 Y42.719 F30000
; LINE_WIDTH: 0.112258
G1 F13620
G2 X78.93 Y42.392 I-8.289 J1.445 E.00188
G1 X78.907 Y42.446 F30000
; LINE_WIDTH: 0.138775
G1 F13620
G1 X78.834 Y42.353 E.00092
; LINE_WIDTH: 0.112257
G1 X78.76 Y42.261 E.00067
G1 X78.907 Y42.446 F30000
; LINE_WIDTH: 0.165086
G1 F13620
G1 X79.016 Y42.599 E.00187
G1 X76.176 Y40.503 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13620
G1 X74.547 Y40.503 E.05401
G1 X73.772 Y41.278 E.03637
G1 X73.772 Y41.002 E.00918
G1 X74.071 Y40.802 E.01193
G1 X75.089 Y41.82 E.04777
G2 X74.395 Y43.259 I2.042 J1.871 E.05374
G1 X73.455 Y40.726 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114321
G1 F13620
G1 X73.627 Y40.611 E.0012
G1 X73.809 Y40.357 F30000
; LINE_WIDTH: 0.120337
G1 F13620
G1 X73.91 Y40.315 E.00069
G1 X73.995 Y40.185 E.00098
; WIPE_START
G1 F15000
G1 X73.91 Y40.315 E-.44408
G1 X73.809 Y40.357 E-.31592
; WIPE_END
G1 E-.04 F1800
G1 X73.995 Y33.921 Z5.4 F30000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.120401
G1 F13620
G1 X73.91 Y33.791 E.00098
G1 X73.81 Y33.747 E.00069
G1 X73.627 Y33.495 F30000
; LINE_WIDTH: 0.114218
G1 F13620
G1 X73.456 Y33.381 E.0012
G1 X74.395 Y30.847 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13620
G2 X75.089 Y32.285 I2.503 J-.321 E.0539
G1 X74.071 Y33.304 E.04777
G1 X73.772 Y33.104 E.01192
G1 X73.772 Y32.827 E.00918
G1 X74.547 Y33.603 E.03637
G1 X76.176 Y33.603 E.05401
G1 X78.76 Y31.845 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112333
G1 F13620
G1 X78.834 Y31.752 E.00067
; LINE_WIDTH: 0.138842
G1 X78.907 Y31.66 E.00092
; LINE_WIDTH: 0.165121
G1 X79.016 Y31.507 E.00187
G1 X78.994 Y31.386 F30000
; LINE_WIDTH: 0.112248
G1 F13620
G3 X78.93 Y31.714 I-8.066 J-1.405 E.00189
G1 X78.994 Y29.719 F30000
; LINE_WIDTH: 0.112349
G1 F13620
G2 X78.825 Y28.908 I-18.555 J3.429 E.00469
G1 X78.744 Y29.042 F30000
; LINE_WIDTH: 0.299047
G1 F13620
G3 X78.851 Y29.231 I-2.625 J1.607 E.00454
G1 X78.855 Y29.241 E.00021
; LINE_WIDTH: 0.247798
G3 X78.914 Y29.388 I-1.951 J.857 E.00265
; LINE_WIDTH: 0.1972
G1 X79.009 Y29.717 E.0043
G1 X78.744 Y29.042 F30000
; LINE_WIDTH: 0.335432
G1 F13620
G1 X78.733 Y29.026 E.00044
G2 X78.277 Y28.595 I-1.247 J.863 E.01508
; LINE_WIDTH: 0.293153
G2 X78.139 Y28.523 I-1.032 J1.792 E.00317
; LINE_WIDTH: 0.260962
G1 X78.064 Y28.49 E.00146
; LINE_WIDTH: 0.235986
G1 X77.704 Y28.359 E.00603
G1 X77.661 Y28.371 F30000
; LINE_WIDTH: 0.178891
G1 F13620
G3 X78.575 Y28.627 I-5.44 J21.166 E.01052
G1 X75.99 Y28.38 F30000
; LINE_WIDTH: 0.128843
G1 F13620
G2 X75.63 Y28.454 I1.467 J8.056 E.00257
G1 X75.669 Y28.493 F30000
; LINE_WIDTH: 0.170449
G1 F13620
G1 X75.848 Y28.358 E.00233
G1 X75.669 Y28.493 F30000
; LINE_WIDTH: 0.13883
G1 F13620
G1 X75.578 Y28.568 E.00092
; LINE_WIDTH: 0.112321
G1 X75.486 Y28.643 E.00067
G1 X72.071 Y28.929 F30000
; LINE_WIDTH: 0.54762
G1 F12482.663
G1 X71.844 Y28.621 E.01574
; LINE_WIDTH: 0.55496
G1 F12303.736
G1 X71.681 Y28.608 E.00681
; LINE_WIDTH: 0.528117
G1 F12984.419
G1 X71.509 Y28.594 E.00683
; LINE_WIDTH: 0.494009
G1 F13620
G1 X71.167 Y28.574 E.01257
; LINE_WIDTH: 0.446822
G1 X70.156 Y28.554 E.03331
G1 X69.467 Y28.574 E.02266
; LINE_WIDTH: 0.495092
G1 X69.125 Y28.595 E.01263
; LINE_WIDTH: 0.528875
G1 F12964.164
G1 X68.962 Y28.608 E.00647
; LINE_WIDTH: 0.549721
G1 F12430.921
G1 X68.799 Y28.621 E.00674
G1 X68.572 Y28.929 E.01581
G1 X65.071 Y28.586 F30000
; LINE_WIDTH: 0.112289
G1 F13620
G1 X64.976 Y28.515 E.00067
; LINE_WIDTH: 0.150591
G1 X64.757 Y28.358 E.00236
G1 X62.99 Y28.38 F30000
; LINE_WIDTH: 0.128842
G1 F13620
G2 X62.63 Y28.454 I1.465 J8.048 E.00257
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.13883
G1 F13620
G1 X62.578 Y28.568 E.00092
; LINE_WIDTH: 0.112321
G1 X62.486 Y28.643 E.00067
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.170449
G1 F13620
G1 X62.848 Y28.358 E.00233
G1 X61.675 Y29.309 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13620
G1 X61.81 Y29.08 E.00817
G1 X62.093 Y28.783 E.01261
G1 X62.001 Y28.665 E.00458
G1 X62.023 Y28.548 E.00368
G1 X60.932 Y28.548 E.03354
G1 X60.889 Y28.875 E.01016
G1 X61.287 Y29.2 E.01579
G1 X61.394 Y29.341 E.00543
G1 X61.569 Y29.254 E.006
G1 X61.622 Y29.282 E.00182
G1 X61.469 Y29.759 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114508
G1 F13620
G3 X61.559 Y29.936 I-.43 J.33 E.00116
G1 X61.564 Y30.003 E.0004
G1 X61.627 Y31.471 F30000
; LINE_WIDTH: 0.146572
G1 F13620
G1 X61.758 Y31.662 E.00196
; LINE_WIDTH: 0.112346
G1 X61.827 Y31.758 E.00067
G1 X64.115 Y32.978 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13620
G2 X65.551 Y32.283 I-.413 J-2.683 E.05372
G1 X66.573 Y33.304 E.04792
G1 X66.372 Y33.603 E.01193
G1 X66.096 Y33.603 E.00915
G1 X66.871 Y32.827 E.03637
G1 X66.871 Y31.199 E.05401
G1 X67.188 Y33.379 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114242
G1 F13620
G1 X67.016 Y33.494 E.0012
G1 X66.763 Y33.747 F30000
; LINE_WIDTH: 0.114466
G1 F13620
G1 X66.65 Y33.916 E.00118
; WIPE_START
G1 F15000
G1 X66.763 Y33.747 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.198 Y35.303 Z5.4 F30000
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.54762
G1 F12482.663
G1 X61.89 Y35.531 E.01574
; LINE_WIDTH: 0.55496
G1 F12303.736
G1 X61.877 Y35.694 E.00681
; LINE_WIDTH: 0.528117
G1 F12984.419
G1 X61.863 Y35.866 E.00683
; LINE_WIDTH: 0.494009
G1 F13620
G1 X61.843 Y36.207 E.01257
; LINE_WIDTH: 0.446821
G1 X61.822 Y37.219 E.03331
G1 X61.843 Y37.907 E.02266
; LINE_WIDTH: 0.495081
G1 X61.864 Y38.249 E.01263
; LINE_WIDTH: 0.528875
G1 F12964.164
G1 X61.877 Y38.412 E.00647
; LINE_WIDTH: 0.549794
G1 F12429.134
G1 X61.89 Y38.575 E.00674
G1 X62.198 Y38.802 E.01581
; WIPE_START
G1 X61.89 Y38.575 E-.53269
G1 X61.877 Y38.412 E-.22731
; WIPE_END
G1 E-.04 F1800
G1 X57.91 Y31.892 Z5.4 F30000
G1 X57.822 Y31.747 Z5.4
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.43172
G1 F13620
G1 X57.822 Y28.747 E.09505
; LINE_WIDTH: 0.470635
G1 X57.855 Y28.586 E.00573
G1 X57.935 Y28.57 E.00287
; LINE_WIDTH: 0.448395
G1 X58.016 Y28.553 E.00272
; LINE_WIDTH: 0.432211
G3 X59.853 Y28.553 I.913 J71.998 E.05828
G1 X60.042 Y28.558 E.00598
; LINE_WIDTH: 0.473565
G3 X60.528 Y28.612 I-.292 J4.897 E.01717
; WIPE_START
G1 F14629.24
G1 X60.042 Y28.558 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X67.648 Y29.185 Z5.4 F30000
G1 X82.982 Y30.449 Z5.4
G1 Z5
G1 E.8 F1800
; LINE_WIDTH: 0.430317
G1 F13620
G1 X82.82 Y30.554 E.00609
G1 X82.822 Y33.358 E.08853
G1 X82.871 Y38.227 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13620
G1 X82.871 Y39.855 E.05401
G1 X82.327 Y40.399 E.02552
G1 X82.258 Y40.399 E.00231
G3 X82.124 Y40.603 I-.169 J.035 E.00897
G1 X81.547 Y40.603 E.01913
G1 X78.738 Y37.793 E.13178
G2 X78.736 Y36.314 I-9.821 J-.728 E.04912
G1 X81.547 Y33.503 E.13186
G1 X82.124 Y33.503 E.01913
G3 X82.259 Y33.707 I-.035 J.17 E.009
G1 X82.327 Y33.707 E.00227
G1 X82.871 Y34.251 E.02551
G1 X82.871 Y35.879 E.05401
G1 X82.822 Y40.747 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.431707
G1 F13620
G1 X82.82 Y43.552 E.08884
; LINE_WIDTH: 0.408906
G1 X82.899 Y43.609 E.0029
; LINE_WIDTH: 0.369666
G1 X82.977 Y43.666 E.00259
; CHANGE_LAYER
; Z_HEIGHT: 5.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X82.899 Y43.609 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 26/40
; update layer progress
M73 L26
M991 S0 P25 ;notify layer change
G17
G3 Z5.4 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X70.889 Y41.61
G1 Z5.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13516
G1 X70.635 Y41.638 E.00847
G3 X70.038 Y41.645 I-.363 J-5.302 E.01984
G3 X70.289 Y32.452 I.289 J-4.592 E.46859
G3 X71.228 Y41.563 I.033 J4.601 E.45025
G1 X70.949 Y41.602 E.00936
G1 X70.791 Y41.234 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.379 Y41.259 E.01268
G3 X70.294 Y32.844 I-.049 J-4.207 E.40657
G3 X71.065 Y32.909 I-.126 J6.139 E.02379
G3 X70.851 Y41.227 I-.736 J4.143 E.36738
; WIPE_START
M204 S10000
G1 X70.379 Y41.259 E-.17954
G1 X69.92 Y41.244 E-.17471
G1 X69.465 Y41.175 E-.17474
G1 X69.021 Y41.057 E-.17471
G1 X68.882 Y41.003 E-.0563
; WIPE_END
G1 E-.04 F1800
G1 X67.818 Y33.446 Z5.6 F30000
G1 X67.267 Y29.532 Z5.6
G1 Z5.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13516
G1 X68.24 Y29.224 E.03384
G3 X70.16 Y28.952 I2.225 J8.804 E.06444
G3 X73.424 Y29.547 I.06 J8.926 E.1107
G1 X73.424 Y33.113 E.11828
G1 X72.35 Y32.595 E.03956
G2 X68.496 Y32.508 I-2.029 J4.52 E.13132
G2 X67.22 Y33.113 I6.09 J14.508 E.04687
G1 X67.22 Y29.557 E.11795
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.813 J7.836 E.08027
G3 X73.032 Y29.83 I.081 J8.208 E.08974
G1 X73.032 Y32.488 E.08168
G2 X72.214 Y32.114 I-3.745 J7.105 E.02764
G2 X71.845 Y31.987 I-1.605 J4.054 E.012
G2 X67.612 Y32.488 I-1.518 J5.307 E.13448
G1 X67.612 Y29.89 E.07983
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.29781
G1 X68.942 Y29.467 E-.23426
G1 X69.536 Y29.384 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X65.568 Y31.72 Z5.6 F30000
G1 Z5.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13516
G1 X65.361 Y31.993 E.01137
G3 X63.757 Y28.453 I-1.53 J-1.44 E.27341
G3 X64.237 Y28.492 I.061 J2.251 E.01602
G3 X65.607 Y31.675 I-.407 J2.061 E.13516
G1 X65.184 Y31.576 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.073 Y31.724 E.00569
G3 X63.766 Y28.845 I-1.245 J-1.171 E.2059
G3 X64.16 Y28.876 I.053 J1.834 E.01217
G3 X65.26 Y31.486 I-.331 J1.677 E.10256
G1 X65.223 Y31.53 E.00178
; WIPE_START
M204 S10000
G1 X65.073 Y31.724 E-.09316
G1 X64.845 Y31.923 E-.115
G1 X64.588 Y32.082 E-.11489
G1 X64.307 Y32.193 E-.11485
G1 X64.01 Y32.253 E-.11488
G1 X63.708 Y32.259 E-.11488
G1 X63.468 Y32.222 E-.09235
; WIPE_END
G1 E-.04 F1800
G1 X62.824 Y39.827 Z5.6 F30000
G1 X62.8 Y40.107 Z5.6
G1 Z5.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13516
G1 X62.492 Y39.135 E.03384
G3 X62.299 Y38.183 I9.255 J-2.375 E.03223
G3 X62.816 Y33.951 I8.624 J-1.094 E.1429
G1 X66.381 Y33.951 E.11828
G1 X65.863 Y35.025 E.03956
G2 X65.75 Y38.807 I4.467 J2.027 E.12887
G1 X65.777 Y38.878 E.00252
G2 X66.381 Y40.155 I14.541 J-6.105 E.04687
G1 X62.825 Y40.155 E.11795
G1 X63.099 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.392 J-2.71 E.17002
G1 X65.757 Y34.343 E.08168
G2 X65.256 Y35.53 I7.025 J3.667 E.03963
G2 X65.757 Y39.763 I5.308 J1.518 E.13448
G1 X63.159 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X62.87 Y39.034 E-.29781
G1 X62.736 Y38.433 E-.23426
G1 X62.652 Y37.839 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X65.918 Y43.43 Z5.6 F30000
G1 Z5.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13516
G1 X65.93 Y43.46 E.00106
G3 X63.757 Y41.453 I-2.1 J.094 E.32923
G3 X64.237 Y41.492 I.061 J2.25 E.01602
G3 X65.88 Y43.09 I-.407 J2.062 E.08041
G1 X65.912 Y43.37 E.00936
M73 P77 R3
G1 X65.529 Y43.492 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.522 Y43.78 E.00885
G3 X63.766 Y41.845 I-1.694 J-.227 E.23855
G3 X64.16 Y41.876 I.053 J1.832 E.01217
G3 X65.533 Y43.434 I-.331 J1.677 E.06857
; WIPE_START
M204 S10000
G1 X65.522 Y43.78 E-.1317
G1 X65.418 Y44.162 E-.1506
G1 X65.257 Y44.483 E-.13655
G1 X65.07 Y44.721 E-.11485
G1 X64.845 Y44.923 E-.11486
G1 X64.596 Y45.077 E-.11144
; WIPE_END
G1 E-.04 F1800
G1 X67.22 Y40.993 Z5.6 F30000
G1 Z5.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13516
G1 X68.294 Y41.511 E.03956
G2 X72.147 Y41.598 I2.028 J-4.474 E.1314
G2 X73.424 Y40.993 I-6.096 J-14.52 E.04687
G1 X73.424 Y44.559 E.11828
G3 X71.452 Y45.076 I-3.395 J-8.931 E.06775
G3 X67.22 Y44.559 I-1.094 J-8.623 E.1429
G1 X67.22 Y41.053 E.11629
G1 X67.612 Y41.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X68.798 Y42.119 I3.17 J-5.847 E.03964
G2 X73.032 Y41.617 I1.518 J-5.307 E.13449
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.317 E.17009
G1 X67.612 Y41.677 E.07984
; WIPE_START
M204 S10000
G1 X68.349 Y41.961 E-.30047
G1 X68.798 Y42.119 E-.18066
G1 X69.259 Y42.235 E-.18065
G1 X69.514 Y42.276 E-.09823
; WIPE_END
G1 E-.04 F1800
G1 X74.722 Y43.523 Z5.6 F30000
G1 Z5.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13516
G1 X74.761 Y43.184 E.0113
G3 X76.757 Y41.453 I2.069 J.369 E.09476
G3 X77.237 Y41.492 I.061 J2.25 E.01602
G3 X74.729 Y43.582 I-.407 J2.062 E.31401
G1 X75.113 Y43.567 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.123 Y43.553 E.00053
G3 X76.766 Y41.845 I1.709 J0 E.08043
G3 X77.01 Y41.853 I.078 J1.383 E.00754
G3 X75.15 Y43.852 I-.178 J1.7 E.23282
G1 X75.12 Y43.626 E.007
; WIPE_START
M204 S10000
G1 X75.123 Y43.553 E-.02784
G1 X75.138 Y43.252 E-.11455
G1 X75.217 Y42.96 E-.11487
G1 X75.347 Y42.687 E-.11489
G1 X75.429 Y42.56 E-.05749
G1 X75.626 Y42.33 E-.11487
G1 X75.86 Y42.139 E-.11489
G1 X76.091 Y42.01 E-.1006
; WIPE_END
G1 E-.04 F1800
G1 X74.262 Y40.155 Z5.6 F30000
G1 Z5.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13516
G1 X74.78 Y39.081 E.03956
G2 X74.866 Y35.227 I-4.474 J-2.028 E.1314
G2 X74.262 Y33.951 I-14.52 J6.096 E.04687
G1 X77.828 Y33.951 E.11828
G3 X78.345 Y35.923 I-8.931 J3.395 E.06775
G3 X77.827 Y40.155 I-8.623 J1.094 E.1429
G1 X74.322 Y40.155 E.11629
G1 X74.886 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X75.387 Y38.576 I-5.803 J-3.151 E.03965
G2 X74.886 Y34.343 I-5.307 J-1.518 E.13448
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.317 J2.71 E.17009
G1 X74.946 Y39.763 E.07984
; WIPE_START
M204 S10000
G1 X75.23 Y39.025 E-.30057
G1 X75.387 Y38.576 E-.18061
G1 X75.546 Y37.882 E-.27076
G1 X75.549 Y37.86 E-.00806
; WIPE_END
G1 E-.04 F1800
G1 X78.724 Y30.92 Z5.6 F30000
G1 X78.921 Y30.49 Z5.6
G1 Z5.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13516
G1 X78.913 Y30.832 E.01135
G3 X76.757 Y28.453 I-2.083 J-.279 E.31684
G3 X77.237 Y28.492 I.061 J2.252 E.01602
G3 X78.928 Y30.432 I-.407 J2.062 E.09187
G1 X78.528 Y30.533 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.527 Y30.781 E.00761
G3 X76.766 Y28.845 I-1.694 J-.227 E.23845
G3 X77.01 Y28.853 I.078 J1.383 E.00754
G3 X78.54 Y30.474 I-.178 J1.7 E.07461
; WIPE_START
M204 S10000
G1 X78.527 Y30.781 E-.11648
G1 X78.418 Y31.162 E-.15081
G1 X78.257 Y31.483 E-.13655
G1 X78.07 Y31.721 E-.11485
G1 X77.845 Y31.923 E-.11486
G1 X77.588 Y32.082 E-.11489
G1 X77.56 Y32.093 E-.01157
; WIPE_END
G1 E-.04 F1800
G1 X71.235 Y36.365 Z5.6 F30000
G1 X58.22 Y45.155 Z5.6
G1 Z5.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13516
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.02 J-1.606 E.08238
G1 X61.424 Y30.537 E.43229
G2 X59.837 Y28.951 I-1.622 J.036 E.08216
G1 X58.22 Y28.951 E.05367
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12592
G1 X77.894 Y28.158 E.67905
G3 X79.22 Y29.564 I-.082 J1.405 E.07065
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.944 Y30.175 I.191 J1.79 E.01734
G3 X83.22 Y30.569 I-.134 J.386 E.01702
G1 X83.22 Y43.537 E.43018
G3 X82.806 Y43.951 I-.402 J.012 E.02174
G1 X82.424 Y43.951 E.01268
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.11911
G3 X77.81 Y45.951 I-1.408 J.001 E.07345
G1 X57.424 Y45.951 E.67626
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.009 J-1.213 E.05802
G1 X61.032 Y30.547 E.39979
G2 X59.827 Y29.343 I-1.226 J.021 E.05786
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X77.909 Y27.766 E.64151
G3 X79.612 Y29.557 I-.099 J1.799 E.08366
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.904 Y29.767 I.392 J8.325 E.02682
G1 X82.931 Y29.772 E.00083
G3 X83.612 Y30.558 I-.121 J.793 E.03479
G1 X83.612 Y43.547 E.39911
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.0985
G3 X77.817 Y46.343 I-1.803 J-.008 E.08649
G1 X57.032 Y46.343 E.63869
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46247
G1 X60.073 Y44.737 E-.09405
G1 X60.314 Y44.659 E-.09611
G1 X60.468 Y44.574 E-.06668
G1 X60.554 Y44.51 E-.04069
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z5.6 F30000
G1 Z5.2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.43172
G1 F13516
G1 X57.822 Y42.358 E.09505
G1 X57.822 Y45.358 F30000
; LINE_WIDTH: 0.470633
G1 F13516
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432212
G2 X59.853 Y45.553 I.913 J-71.927 E.05828
G1 X60.042 Y45.547 E.00599
; LINE_WIDTH: 0.473571
G2 X60.528 Y45.494 I-.292 J-4.896 E.01717
G1 X61.676 Y44.796 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13516
G1 X61.55 Y44.849 E.00418
G1 X61.385 Y44.759 E.00578
G1 X61.139 Y45.05 E.01172
G1 X60.888 Y45.223 E.00937
G1 X60.932 Y45.559 E.0104
G1 X62.02 Y45.559 E.03343
G1 X61.996 Y45.434 E.00391
G3 X62.089 Y45.319 I.467 J.284 E.00456
G1 X61.781 Y44.987 E.01392
G1 X61.705 Y44.849 E.00485
G1 X61.469 Y44.347 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114498
G1 F13516
G2 X61.559 Y44.17 I-.43 J-.329 E.00116
G1 X61.564 Y44.102 E.0004
G1 X61.627 Y42.635 F30000
; LINE_WIDTH: 0.146495
G1 F13516
G1 X61.758 Y42.444 E.00196
; LINE_WIDTH: 0.11227
G1 X61.827 Y42.348 E.00067
G1 X64.116 Y41.12 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13516
G3 X65.55 Y41.825 I-.34 J2.503 E.0539
G1 X66.573 Y40.801 E.048
G1 X66.372 Y40.503 E.01193
G1 X66.096 Y40.503 E.00915
G1 X66.871 Y41.279 E.03637
G1 X66.871 Y42.907 E.05401
G1 X67.188 Y40.726 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114154
G1 F13516
G1 X67.016 Y40.612 E.0012
G1 X66.763 Y40.358 F30000
; LINE_WIDTH: 0.114476
G1 F13516
G1 X66.65 Y40.19 E.00118
; WIPE_START
G1 F15000
G1 X66.763 Y40.358 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.198 Y38.802 Z5.6 F30000
G1 Z5.2
G1 E.8 F1800
; LINE_WIDTH: 0.549794
G1 F12429.134
G1 X61.89 Y38.575 E.01581
G1 X61.877 Y38.412 E.00674
; LINE_WIDTH: 0.528875
G1 F12964.164
G1 X61.864 Y38.249 E.00647
; LINE_WIDTH: 0.495081
G1 F13516
G1 X61.843 Y37.907 E.01263
; LINE_WIDTH: 0.446822
G1 X61.822 Y37.219 E.02266
G1 X61.843 Y36.207 E.03331
; LINE_WIDTH: 0.494009
G1 X61.863 Y35.866 E.01257
; LINE_WIDTH: 0.528116
G1 F12984.459
G1 X61.877 Y35.694 E.00683
; LINE_WIDTH: 0.554955
G1 F12303.851
G1 X61.89 Y35.531 E.00681
; LINE_WIDTH: 0.547587
G1 F12483.487
G1 X62.198 Y35.303 E.01574
G1 X61.827 Y31.758 F30000
; LINE_WIDTH: 0.112339
G1 F13516
G1 X61.758 Y31.662 E.00067
; LINE_WIDTH: 0.146571
G1 X61.627 Y31.471 E.00196
G1 X61.649 Y31.386 F30000
; LINE_WIDTH: 0.107495
G1 F13516
G3 X61.66 Y31.615 I-.563 J.143 E.00122
G1 X61.564 Y30.003 F30000
; LINE_WIDTH: 0.114514
G1 F13516
G1 X61.559 Y29.936 E.0004
G2 X61.469 Y29.759 I-.52 J.153 E.00116
G1 X61.677 Y29.31 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13516
G1 X61.81 Y29.08 E.00815
G1 X62.093 Y28.783 E.01261
G1 X62.002 Y28.666 E.00457
G1 X62.023 Y28.548 E.00368
G1 X60.932 Y28.548 E.03354
G1 X60.889 Y28.875 E.01016
G1 X61.287 Y29.2 E.01579
G1 X61.394 Y29.341 E.00543
G1 X61.571 Y29.254 E.00606
G1 X61.624 Y29.282 E.00184
G1 X62.487 Y28.643 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112305
G1 F13516
G1 X62.578 Y28.568 E.00067
; LINE_WIDTH: 0.13884
G1 X62.669 Y28.493 E.00092
; LINE_WIDTH: 0.170456
G1 X62.848 Y28.358 E.00233
G1 X62.99 Y28.38 F30000
; LINE_WIDTH: 0.128889
G1 F13516
G2 X62.63 Y28.455 I1.431 J7.87 E.00258
G1 X60.528 Y28.612 F30000
; LINE_WIDTH: 0.47357
G1 F13516
G2 X60.042 Y28.558 I-.779 J4.851 E.01717
; LINE_WIDTH: 0.432211
G1 X59.853 Y28.553 E.00598
G2 X58.016 Y28.553 I-.924 J71.928 E.05828
; LINE_WIDTH: 0.448395
G1 X57.935 Y28.57 E.00272
; LINE_WIDTH: 0.470635
G1 X57.855 Y28.586 E.00287
G1 X57.822 Y28.747 E.00573
; LINE_WIDTH: 0.43172
G1 X57.822 Y31.747 E.09505
; WIPE_START
G1 F15000
G1 X57.822 Y29.747 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X64.757 Y28.358 Z5.6 F30000
G1 Z5.2
G1 E.8 F1800
; LINE_WIDTH: 0.150571
G1 F13516
G1 X64.976 Y28.515 E.00236
; LINE_WIDTH: 0.112278
G1 X65.071 Y28.586 E.00067
G1 X66.871 Y31.199 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13516
G1 X66.871 Y32.827 E.05401
G1 X66.096 Y33.603 E.03637
G1 X66.372 Y33.603 E.00915
G1 X66.573 Y33.304 E.01193
G1 X65.551 Y32.283 E.04792
G3 X64.116 Y32.985 I-2.103 J-2.48 E.05357
G1 X66.65 Y33.916 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114471
G1 F13516
G1 X66.763 Y33.747 E.00118
G1 X67.016 Y33.494 F30000
; LINE_WIDTH: 0.114234
G1 F13516
G1 X67.188 Y33.38 E.0012
; WIPE_START
G1 F15000
G1 X67.016 Y33.494 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.572 Y28.929 Z5.6 F30000
G1 Z5.2
G1 E.8 F1800
; LINE_WIDTH: 0.549808
G1 F12428.785
G1 X68.799 Y28.621 E.01581
G1 X68.962 Y28.608 E.00675
; LINE_WIDTH: 0.528875
G1 F12964.164
G1 X69.125 Y28.595 E.00647
; LINE_WIDTH: 0.495081
G1 F13516
G1 X69.467 Y28.574 E.01263
; LINE_WIDTH: 0.446822
G1 X70.156 Y28.554 E.02266
G1 X71.167 Y28.574 E.03331
; LINE_WIDTH: 0.494009
G1 X71.509 Y28.594 E.01257
; LINE_WIDTH: 0.528118
G1 F12984.397
G1 X71.681 Y28.608 E.00683
; LINE_WIDTH: 0.554962
G1 F12303.679
G1 X71.844 Y28.621 E.00681
; LINE_WIDTH: 0.547645
G1 F12482.045
G1 X72.071 Y28.929 E.01575
G1 X75.486 Y28.643 F30000
; LINE_WIDTH: 0.112305
G1 F13516
G1 X75.578 Y28.568 E.00067
; LINE_WIDTH: 0.13884
G1 X75.669 Y28.493 E.00092
; LINE_WIDTH: 0.170456
G1 X75.848 Y28.358 E.00233
G1 X75.99 Y28.38 F30000
; LINE_WIDTH: 0.128889
G1 F13516
G2 X75.63 Y28.455 I1.433 J7.878 E.00258
G1 X77.659 Y28.378 F30000
; LINE_WIDTH: 0.179338
G1 F13516
G3 X78.579 Y28.631 I-1.704 J8.016 E.01061
G1 X78.277 Y28.595 F30000
; LINE_WIDTH: 0.293148
G1 F13516
G2 X78.139 Y28.523 I-1.034 J1.796 E.00317
; LINE_WIDTH: 0.26096
G1 X78.064 Y28.49 E.00146
; LINE_WIDTH: 0.235977
G1 X77.704 Y28.359 E.00603
G1 X78.277 Y28.595 F30000
; LINE_WIDTH: 0.335455
G1 F13516
G3 X78.733 Y29.026 I-.791 J1.295 E.01508
G1 X78.744 Y29.042 E.00044
; LINE_WIDTH: 0.299042
G3 X78.851 Y29.231 I-2.645 J1.618 E.00454
G1 X78.855 Y29.241 E.00021
; LINE_WIDTH: 0.247735
G3 X78.914 Y29.388 I-1.955 J.859 E.00266
; LINE_WIDTH: 0.197179
G1 X79.009 Y29.717 E.0043
G1 X78.994 Y29.719 F30000
; LINE_WIDTH: 0.112304
G1 F13516
G2 X78.825 Y28.907 I-17.907 J3.305 E.00469
G1 X78.994 Y31.386 F30000
; LINE_WIDTH: 0.112275
G1 F13516
G3 X78.929 Y31.715 I-7.004 J-1.215 E.00189
G1 X78.907 Y31.66 F30000
; LINE_WIDTH: 0.138848
G1 F13516
G1 X78.834 Y31.752 E.00092
; LINE_WIDTH: 0.112314
G1 X78.761 Y31.845 E.00067
G1 X78.907 Y31.66 F30000
; LINE_WIDTH: 0.165112
G1 F13516
G1 X79.016 Y31.507 E.00187
G1 X76.176 Y33.603 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13516
G1 X74.547 Y33.603 E.05401
G1 X73.772 Y32.827 E.03637
G1 X73.772 Y33.104 E.00918
G1 X74.071 Y33.304 E.01192
G1 X75.089 Y32.285 E.04778
G3 X74.395 Y30.847 I1.807 J-1.758 E.05391
G1 X73.456 Y33.381 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114192
G1 F13516
G1 X73.627 Y33.495 E.00119
G1 X73.812 Y33.747 F30000
; LINE_WIDTH: 0.120323
G1 F13516
G1 X73.91 Y33.791 E.00068
G1 X73.995 Y33.921 E.00098
; WIPE_START
G1 F15000
G1 X73.91 Y33.791 E-.44819
G1 X73.812 Y33.747 E-.31181
; WIPE_END
G1 E-.04 F1800
G1 X73.995 Y40.185 Z5.6 F30000
G1 Z5.2
G1 E.8 F1800
; LINE_WIDTH: 0.120321
G1 F13516
G1 X73.91 Y40.315 E.00098
G1 X73.809 Y40.357 E.00069
G1 X73.627 Y40.611 F30000
; LINE_WIDTH: 0.11429
G1 F13516
G1 X73.455 Y40.726 E.0012
G1 X74.395 Y43.259 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13516
G3 X75.089 Y41.82 I2.501 J.32 E.0539
G1 X74.071 Y40.802 E.04777
G1 X73.772 Y41.002 E.01192
G1 X73.772 Y41.279 E.00918
G1 X74.547 Y40.503 E.03637
G1 X76.176 Y40.503 E.05401
G1 X78.761 Y42.261 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112292
G1 F13516
G1 X78.834 Y42.353 E.00067
; LINE_WIDTH: 0.138764
G1 X78.907 Y42.446 E.00092
; LINE_WIDTH: 0.165056
G1 X79.016 Y42.599 E.00187
G1 X78.994 Y42.719 F30000
; LINE_WIDTH: 0.11223
G1 F13516
G2 X78.929 Y42.391 I-7.012 J1.216 E.00189
G1 X78.994 Y44.386 F30000
; LINE_WIDTH: 0.112358
G1 F13516
G3 X78.825 Y45.199 I-17.89 J-3.301 E.0047
G1 X78.744 Y45.064 F30000
; LINE_WIDTH: 0.299053
G1 F13516
G2 X78.851 Y44.875 I-2.64 J-1.615 E.00454
G1 X78.855 Y44.865 E.00021
; LINE_WIDTH: 0.247774
G2 X78.914 Y44.717 I-1.956 J-.86 E.00266
; LINE_WIDTH: 0.19713
G1 X79.009 Y44.389 E.0043
G1 X78.744 Y45.064 F30000
; LINE_WIDTH: 0.335437
G1 F13516
G1 X78.733 Y45.079 E.00044
G3 X78.277 Y45.511 I-1.248 J-.864 E.01508
; LINE_WIDTH: 0.293128
G3 X78.139 Y45.583 I-1.035 J-1.798 E.00317
; LINE_WIDTH: 0.260964
G1 X78.064 Y45.616 E.00146
; LINE_WIDTH: 0.235859
G1 X77.704 Y45.747 E.00602
G1 X77.66 Y45.731 F30000
; LINE_WIDTH: 0.183541
G1 F13516
G2 X78.551 Y45.497 I-5.18 J-21.527 E.01056
G1 X75.99 Y45.725 F30000
; LINE_WIDTH: 0.128875
G1 F13516
G3 X75.63 Y45.651 I1.461 J-8.028 E.00258
G1 X75.669 Y45.613 F30000
; LINE_WIDTH: 0.170446
G1 F13516
G1 X75.848 Y45.747 E.00232
G1 X75.669 Y45.613 F30000
; LINE_WIDTH: 0.138589
G1 F13516
G1 X75.59 Y45.548 E.0008
; LINE_WIDTH: 0.108051
G1 X75.487 Y45.462 E.00071
G1 X72.071 Y45.176 F30000
; LINE_WIDTH: 0.547652
G1 F12481.89
G1 X71.844 Y45.485 E.01576
; LINE_WIDTH: 0.554959
G1 F12303.768
G1 X71.681 Y45.498 E.00681
; LINE_WIDTH: 0.528125
G1 F12984.206
G1 X71.509 Y45.511 E.00683
; LINE_WIDTH: 0.493996
G1 F13516
G1 X71.167 Y45.532 E.01257
; LINE_WIDTH: 0.446822
G1 X70.156 Y45.552 E.03331
G1 X69.467 Y45.531 E.02266
; LINE_WIDTH: 0.495094
G1 X69.125 Y45.511 E.01263
; LINE_WIDTH: 0.528868
G1 F12964.346
G1 X68.962 Y45.498 E.00647
; LINE_WIDTH: 0.549853
G1 F12427.682
G1 X68.799 Y45.485 E.00675
G1 X68.572 Y45.177 E.01582
G1 X65.071 Y45.52 F30000
; LINE_WIDTH: 0.11228
G1 F13516
G1 X64.976 Y45.591 E.00067
; LINE_WIDTH: 0.150596
G1 X64.757 Y45.747 E.00236
G1 X62.99 Y45.725 F30000
; LINE_WIDTH: 0.128873
G1 F13516
G3 X62.63 Y45.651 I1.46 J-8.021 E.00258
G1 X62.669 Y45.613 F30000
; LINE_WIDTH: 0.170431
G1 F13516
G1 X62.848 Y45.747 E.00232
G1 X62.669 Y45.613 F30000
; LINE_WIDTH: 0.138562
G1 F13516
G1 X62.59 Y45.548 E.0008
; LINE_WIDTH: 0.108045
G1 X62.487 Y45.463 E.00071
; WIPE_START
G1 F15000
G1 X62.59 Y45.548 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X70.191 Y44.86 Z5.6 F30000
G1 X82.936 Y43.707 Z5.6
G1 Z5.2
G1 E.8 F1800
; LINE_WIDTH: 0.429561
G1 F13516
G3 X82.821 Y43.555 I.674 J-.633 E.00602
G1 X82.822 Y40.747 E.08847
G1 X82.871 Y35.879 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13516
G1 X82.871 Y34.251 E.05401
G1 X82.327 Y33.707 E.02551
G1 X82.259 Y33.707 E.00227
G2 X82.124 Y33.503 I-.17 J-.034 E.00901
G1 X81.547 Y33.503 E.01913
G1 X78.736 Y36.314 E.13186
G3 X78.736 Y37.792 I-8.013 J.739 E.04909
G1 X81.547 Y40.603 E.13186
G1 X82.124 Y40.603 E.01913
G2 X82.259 Y40.399 I-.034 J-.169 E.00899
G1 X82.327 Y40.399 E.00228
G1 X82.871 Y39.855 E.02552
G1 X82.871 Y38.227 E.05401
G1 X82.822 Y33.358 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.428546
G1 F13516
G1 X82.821 Y30.555 E.08808
G2 X82.996 Y30.473 I-.303 J-.87 E.00612
; CHANGE_LAYER
; Z_HEIGHT: 5.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X82.821 Y30.555 E-.07382
G1 X82.821 Y32.361 E-.68619
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 27/40
; update layer progress
M73 L27
M991 S0 P26 ;notify layer change
G17
G3 Z5.6 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X71.133 Y41.576
G1 Z5.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14082
G1 X70.886 Y41.621 E.00833
G3 X70.294 Y32.452 I-.556 J-4.568 E.49683
G3 X71.134 Y32.523 I-.144 J6.744 E.02798
G3 X71.381 Y41.533 I-.804 J4.531 E.41754
G1 X71.192 Y41.566 E.00636
G1 X70.808 Y41.229 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.609 Y41.254 E.00616
G3 X70.3 Y32.844 I-.276 J-4.2 E.41382
G3 X70.838 Y32.875 I.011 J4.597 E.01658
G3 X71.065 Y41.199 I-.505 J4.179 E.36814
G1 X70.867 Y41.222 E.00613
; WIPE_START
M204 S10000
G1 X70.609 Y41.254 E-.09893
G1 X70.149 Y41.259 E-.17472
G1 X69.691 Y41.216 E-.17472
G1 X69.465 Y41.175 E-.08745
G1 X69.021 Y41.057 E-.17473
G1 X68.899 Y41.01 E-.04945
; WIPE_END
G1 E-.04 F1800
G1 X67.825 Y33.453 Z5.8 F30000
G1 X67.267 Y29.532 Z5.8
G1 Z5.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14082
G1 X68.24 Y29.224 E.03384
G3 X70.16 Y28.952 I2.225 J8.804 E.06444
G3 X73.424 Y29.547 I.099 J8.714 E.11073
G1 X73.424 Y33.113 E.11828
G1 X72.35 Y32.595 E.03956
G2 X68.496 Y32.508 I-2.028 J4.473 E.13139
G2 X67.22 Y33.113 I6.515 J15.407 E.04687
G1 X67.22 Y29.557 E.11795
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.813 J7.836 E.08027
G3 X73.032 Y29.83 I.081 J8.209 E.08974
G1 X73.032 Y32.488 E.08168
G2 X71.845 Y31.987 I-3.664 J7.017 E.03963
G2 X67.612 Y32.488 I-1.518 J5.308 E.13447
G1 X67.612 Y29.89 E.07983
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.29781
G1 X68.942 Y29.467 E-.23425
G1 X69.536 Y29.384 E-.22794
; WIPE_END
G1 E-.04 F1800
G1 X65.579 Y31.692 Z5.8 F30000
G1 Z5.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14082
G1 X65.483 Y31.852 E.0062
G3 X63.754 Y28.453 I-1.653 J-1.298 E.27958
G3 X64.238 Y28.492 I.064 J2.253 E.01613
G3 X65.686 Y31.54 I-.407 J2.062 E.12995
M73 P78 R3
G1 X65.614 Y31.643 E.00418
G1 X65.18 Y31.581 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.076 Y31.726 E.00551
G3 X63.762 Y28.845 I-1.243 J-1.173 E.20566
G3 X64.01 Y28.853 I.08 J1.403 E.00764
G3 X65.264 Y31.488 I-.178 J1.7 E.10741
G1 X65.22 Y31.536 E.00199
; WIPE_START
M204 S10000
G1 X65.076 Y31.726 E-.09086
G1 X64.845 Y31.923 E-.11513
G1 X64.588 Y32.082 E-.11488
G1 X64.307 Y32.193 E-.11484
G1 X64.01 Y32.253 E-.11491
G1 X63.708 Y32.259 E-.11488
G1 X63.462 Y32.221 E-.09451
; WIPE_END
G1 E-.04 F1800
G1 X62.824 Y39.827 Z5.8 F30000
G1 X62.8 Y40.107 Z5.8
G1 Z5.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14082
G1 X62.492 Y39.135 E.03384
G3 X62.317 Y38.295 I9.191 J-2.356 E.02848
G1 X62.299 Y38.183 E.00376
G3 X62.816 Y33.951 I8.625 J-1.094 E.14289
G1 X66.381 Y33.951 E.11828
G1 X65.864 Y35.025 E.03955
G2 X65.777 Y38.879 I4.509 J2.029 E.13135
G2 X66.381 Y40.155 I14.609 J-6.135 E.04686
G1 X62.825 Y40.155 E.11795
G1 X63.099 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.392 J-2.71 E.17002
G1 X65.757 Y34.343 E.08168
G2 X65.256 Y35.53 I7.019 J3.664 E.03963
G2 X65.757 Y39.763 I5.309 J1.518 E.13447
G1 X63.159 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X62.87 Y39.034 E-.29781
G1 X62.736 Y38.433 E-.23425
G1 X62.652 Y37.839 E-.22795
; WIPE_END
G1 E-.04 F1800
G1 X65.918 Y43.43 Z5.8 F30000
G1 Z5.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14082
G1 X65.93 Y43.46 E.00105
G3 X63.754 Y41.453 I-2.1 J.094 E.32913
G3 X64.237 Y41.492 I.064 J2.251 E.01613
G3 X65.88 Y43.09 I-.407 J2.062 E.0804
G1 X65.911 Y43.37 E.00936
G1 X65.53 Y43.486 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.527 Y43.781 E.00905
G3 X63.762 Y41.845 I-1.694 J-.227 E.23839
G3 X64.01 Y41.853 I.08 J1.403 E.00764
G3 X65.537 Y43.431 I-.178 J1.7 E.07326
; WIPE_START
M204 S10000
G1 X65.527 Y43.781 E-.13295
G1 X65.417 Y44.165 E-.15209
G1 X65.257 Y44.483 E-.13527
G1 X65.07 Y44.721 E-.11488
G1 X64.845 Y44.923 E-.11486
G1 X64.599 Y45.075 E-.10996
; WIPE_END
G1 E-.04 F1800
G1 X67.22 Y40.993 Z5.8 F30000
G1 Z5.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14082
G1 X68.294 Y41.511 E.03956
G2 X72.147 Y41.598 I2.028 J-4.474 E.13139
G2 X73.424 Y40.993 I-6.516 J-15.408 E.04687
G1 X73.424 Y44.559 E.11828
G3 X71.563 Y45.058 I-3.375 J-8.865 E.064
G1 X71.452 Y45.076 E.00375
G3 X67.22 Y44.559 I-1.094 J-8.624 E.14289
G1 X67.22 Y41.053 E.11629
G1 X67.612 Y41.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X68.723 Y42.094 I3.741 J-7.186 E.03721
G1 X68.798 Y42.119 E.00241
G2 X73.032 Y41.617 I1.518 J-5.308 E.13449
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.392 E.17002
G1 X67.612 Y41.677 E.07984
; WIPE_START
M204 S10000
G1 X68.131 Y41.868 E-.2103
G1 X68.723 Y42.094 E-.24095
G1 X68.798 Y42.119 E-.02984
G1 X69.259 Y42.235 E-.18067
G1 X69.514 Y42.276 E-.09824
; WIPE_END
G1 E-.04 F1800
G1 X74.722 Y43.583 Z5.8 F30000
G1 Z5.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14082
G1 X74.729 Y43.553 E.00103
G3 X76.754 Y41.453 I2.101 J0 E.10694
G3 X77.237 Y41.492 I.064 J2.251 E.01613
G3 X74.761 Y43.921 I-.407 J2.061 E.30259
G1 X74.729 Y43.643 E.00931
G1 X75.112 Y43.562 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.123 Y43.553 E.00043
G3 X76.762 Y41.845 I1.71 J0 E.08035
G3 X77.01 Y41.853 I.08 J1.403 E.00764
G3 X75.149 Y43.852 I-.178 J1.7 E.23283
G1 X75.12 Y43.621 E.00714
; WIPE_START
M204 S10000
G1 X75.123 Y43.553 E-.02608
G1 X75.138 Y43.252 E-.1146
G1 X75.255 Y42.87 E-.15155
G1 X75.429 Y42.56 E-.13524
G1 X75.626 Y42.33 E-.11491
G1 X75.86 Y42.139 E-.11487
G1 X76.096 Y42.007 E-.10275
; WIPE_END
G1 E-.04 F1800
G1 X74.262 Y40.155 Z5.8 F30000
G1 Z5.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14082
G1 X74.78 Y39.081 E.03955
G2 X74.866 Y35.227 I-4.473 J-2.028 E.1314
G2 X74.262 Y33.951 I-15.407 J6.515 E.04687
G1 X77.828 Y33.951 E.11828
G3 X78.327 Y35.811 I-8.865 J3.375 E.064
G1 X78.345 Y35.923 E.00375
G3 X77.828 Y40.155 I-8.624 J1.094 E.14289
G1 X74.322 Y40.155 E.11629
G1 X74.886 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X75.388 Y38.576 I-5.798 J-3.149 E.03965
G2 X74.886 Y34.343 I-5.308 J-1.518 E.13447
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.392 J2.71 E.17002
G1 X74.946 Y39.763 E.07984
; WIPE_START
M204 S10000
G1 X75.23 Y39.025 E-.30055
G1 X75.388 Y38.576 E-.1807
G1 X75.546 Y37.882 E-.27065
G1 X75.549 Y37.86 E-.0081
; WIPE_END
G1 E-.04 F1800
G1 X78.724 Y30.92 Z5.8 F30000
G1 X78.921 Y30.49 Z5.8
G1 Z5.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14082
G1 X78.913 Y30.832 E.01135
G3 X76.754 Y28.453 I-2.083 J-.279 E.31665
G3 X77.238 Y28.492 I.064 J2.253 E.01613
G3 X78.928 Y30.431 I-.407 J2.061 E.09185
G1 X78.528 Y30.534 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.527 Y30.781 E.00757
G3 X76.762 Y28.845 I-1.694 J-.227 E.23838
G3 X77.01 Y28.853 I.08 J1.403 E.00764
G3 X78.54 Y30.476 I-.178 J1.7 E.07464
; WIPE_START
M204 S10000
G1 X78.527 Y30.781 E-.11598
G1 X78.417 Y31.165 E-.15205
G1 X78.257 Y31.483 E-.13527
G1 X78.07 Y31.721 E-.11488
G1 X77.845 Y31.923 E-.11486
G1 X77.588 Y32.082 E-.11488
G1 X77.558 Y32.093 E-.01209
; WIPE_END
G1 E-.04 F1800
G1 X71.233 Y36.365 Z5.8 F30000
G1 X58.22 Y45.155 Z5.8
G1 Z5.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14082
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.031 J-1.617 E.08223
G1 X61.424 Y30.537 E.43229
G2 X59.837 Y28.951 I-1.606 J.019 E.08238
G1 X58.22 Y28.951 E.05367
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12592
G1 X77.898 Y28.158 E.67918
G3 X79.22 Y29.564 I-.078 J1.397 E.07062
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.944 Y30.175 I.191 J1.792 E.01734
G3 X83.22 Y30.569 I-.133 J.386 E.01703
G1 X83.22 Y43.537 E.43018
G3 X82.806 Y43.951 I-.402 J.012 E.02174
G1 X82.424 Y43.951 E.01267
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.11911
G3 X77.81 Y45.951 I-1.401 J.008 E.07356
G1 X57.424 Y45.951 E.67626
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.018 J-1.222 E.05791
G1 X61.032 Y30.547 E.39979
G2 X59.827 Y29.343 I-1.213 J.009 E.05802
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X77.913 Y27.766 E.64162
G3 X79.612 Y29.557 I-.093 J1.789 E.08366
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.904 Y29.767 I.392 J8.326 E.02682
G1 X82.928 Y29.771 E.00075
G3 X83.612 Y30.558 I-.108 J.784 E.03497
G1 X83.612 Y43.547 E.39911
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.0985
G3 X77.817 Y46.343 I-1.793 J.001 E.08661
G1 X57.032 Y46.343 E.63869
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46246
G1 X60.073 Y44.737 E-.09404
G1 X60.314 Y44.659 E-.09616
G1 X60.533 Y44.532 E-.09615
G1 X60.556 Y44.513 E-.01119
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z5.8 F30000
G1 Z5.4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.470633
G1 F14082
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432212
G2 X59.853 Y45.553 I.913 J-71.926 E.05828
G1 X60.042 Y45.547 E.00599
; LINE_WIDTH: 0.473561
G2 X60.528 Y45.494 I-.291 J-4.894 E.01717
G1 X61.67 Y44.799 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F14082
G1 X61.547 Y44.849 E.00407
G1 X61.398 Y44.768 E.00522
G1 X61.004 Y45.153 E.01693
G1 X60.888 Y45.229 E.00425
G1 X60.932 Y45.559 E.01021
G1 X62.019 Y45.559 E.03341
G1 X61.996 Y45.433 E.00393
G3 X62.089 Y45.318 I.461 J.279 E.00456
G1 X61.781 Y44.988 E.01389
G1 X61.7 Y44.851 E.00489
G1 X61.499 Y45.164 F30000
; LINE_WIDTH: 0.38262
G1 F14082
G1 X61.436 Y45.2 E.00204
G1 X61.484 Y45.228 E.00155
G1 X61.469 Y44.347 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114545
G1 F14082
G2 X61.559 Y44.17 I-.43 J-.33 E.00116
G1 X61.564 Y44.102 E.0004
G1 X61.627 Y42.635 F30000
; LINE_WIDTH: 0.146603
G1 F14082
G1 X61.759 Y42.443 E.00196
; LINE_WIDTH: 0.11232
G1 X61.828 Y42.347 E.00067
G1 X62.487 Y45.462 F30000
; LINE_WIDTH: 0.108077
G1 F14082
G1 X62.59 Y45.548 E.00071
; LINE_WIDTH: 0.138649
G1 X62.669 Y45.613 E.0008
; LINE_WIDTH: 0.170513
G1 X62.848 Y45.747 E.00232
G1 X62.99 Y45.725 F30000
; LINE_WIDTH: 0.12884
G1 F14082
G3 X62.63 Y45.651 I1.463 J-8.037 E.00258
G1 X64.757 Y45.747 F30000
; LINE_WIDTH: 0.150591
G1 F14082
G1 X64.976 Y45.591 E.00236
; LINE_WIDTH: 0.112324
G1 X65.071 Y45.52 E.00067
G1 X66.871 Y42.907 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14082
G1 X66.871 Y41.278 E.05401
G1 X66.096 Y40.503 E.03637
G1 X66.372 Y40.503 E.00914
G1 X66.573 Y40.802 E.01194
G1 X65.55 Y41.825 E.04799
G2 X64.116 Y41.12 I-1.773 J1.798 E.0539
G1 X66.649 Y40.19 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114574
G1 F14082
G1 X66.763 Y40.358 E.00119
G1 X67.016 Y40.612 F30000
; LINE_WIDTH: 0.11418
G1 F14082
G1 X67.188 Y40.726 E.0012
; WIPE_START
G1 F15000
G1 X67.016 Y40.612 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.572 Y45.177 Z5.8 F30000
G1 Z5.4
G1 E.8 F1800
; LINE_WIDTH: 0.549853
G1 F12427.682
G1 X68.799 Y45.485 E.01582
G1 X68.962 Y45.498 E.00675
; LINE_WIDTH: 0.528868
G1 F12964.346
G1 X69.125 Y45.511 E.00647
; LINE_WIDTH: 0.495094
G1 F13932.69
G1 X69.467 Y45.531 E.01263
; LINE_WIDTH: 0.446822
G1 F14082
G1 X70.156 Y45.552 E.02266
G1 X71.167 Y45.532 E.03331
; LINE_WIDTH: 0.493976
G1 F13967.227
G1 X71.508 Y45.512 E.01256
; LINE_WIDTH: 0.5281
G1 F12984.868
G1 X71.681 Y45.498 E.00684
; LINE_WIDTH: 0.554964
G1 F12303.643
G1 X71.844 Y45.485 E.00682
; LINE_WIDTH: 0.547059
G1 F12496.567
G1 X72.071 Y45.177 E.01573
G1 X75.487 Y45.462 F30000
; LINE_WIDTH: 0.108077
G1 F14082
G1 X75.59 Y45.548 E.00071
; LINE_WIDTH: 0.138649
G1 X75.669 Y45.613 E.0008
; LINE_WIDTH: 0.170513
G1 X75.848 Y45.747 E.00232
G1 X75.99 Y45.725 F30000
; LINE_WIDTH: 0.12884
G1 F14082
G3 X75.63 Y45.651 I1.465 J-8.045 E.00258
G1 X77.66 Y45.731 F30000
; LINE_WIDTH: 0.183544
G1 F14082
G2 X78.551 Y45.497 I-4.873 J-20.385 E.01056
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.335438
G1 F14082
G2 X78.733 Y45.079 I-.791 J-1.295 E.01508
G1 X78.744 Y45.064 E.00044
; LINE_WIDTH: 0.299067
G2 X78.851 Y44.875 I-2.625 J-1.607 E.00454
G1 X78.855 Y44.865 E.00021
; LINE_WIDTH: 0.247776
G2 X78.914 Y44.717 I-1.958 J-.86 E.00266
; LINE_WIDTH: 0.19712
G1 X79.009 Y44.389 E.0043
G1 X78.994 Y44.386 F30000
; LINE_WIDTH: 0.112323
G1 F14082
G3 X78.825 Y45.199 I-17.92 J-3.308 E.0047
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.293164
G1 F14082
G3 X78.139 Y45.583 I-1.036 J-1.8 E.00317
; LINE_WIDTH: 0.260954
G1 X78.064 Y45.616 E.00146
; LINE_WIDTH: 0.23583
G1 X77.704 Y45.747 E.00602
G1 X78.994 Y42.719 F30000
; LINE_WIDTH: 0.112226
G1 F14082
G2 X78.93 Y42.392 I-8.062 J1.404 E.00188
G1 X78.907 Y42.446 F30000
; LINE_WIDTH: 0.165135
G1 F14082
G1 X79.016 Y42.599 E.00187
G1 X78.907 Y42.446 F30000
; LINE_WIDTH: 0.138843
G1 F14082
G1 X78.834 Y42.353 E.00092
; LINE_WIDTH: 0.112342
G1 X78.76 Y42.26 E.00067
G1 X76.176 Y40.503 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14082
G1 X74.547 Y40.503 E.05401
G1 X73.772 Y41.278 E.03637
G1 X73.772 Y41.002 E.00918
G1 X74.071 Y40.802 E.01193
G1 X75.089 Y41.82 E.04777
G2 X74.395 Y43.259 I2.042 J1.871 E.05374
G1 X73.455 Y40.726 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114319
G1 F14082
G1 X73.627 Y40.611 E.0012
G1 X73.81 Y40.356 F30000
; LINE_WIDTH: 0.120261
G1 F14082
G1 X73.91 Y40.315 E.00068
G1 X73.995 Y40.185 E.00098
; WIPE_START
G1 F15000
G1 X73.91 Y40.315 E-.44742
G1 X73.81 Y40.356 E-.31258
; WIPE_END
G1 E-.04 F1800
G1 X73.996 Y33.921 Z5.8 F30000
G1 Z5.4
G1 E.8 F1800
; LINE_WIDTH: 0.120438
G1 F14082
G1 X73.91 Y33.791 E.00098
G1 X73.809 Y33.748 E.0007
G1 X73.627 Y33.495 F30000
; LINE_WIDTH: 0.114224
G1 F14082
G1 X73.456 Y33.381 E.0012
G1 X74.395 Y30.847 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14082
G2 X75.089 Y32.285 I2.502 J-.32 E.0539
G1 X74.071 Y33.304 E.04778
G1 X73.772 Y33.104 E.01192
G1 X73.772 Y32.827 E.00918
G1 X74.547 Y33.603 E.03637
G1 X76.176 Y33.603 E.05401
G1 X78.76 Y31.845 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112317
G1 F14082
G1 X78.834 Y31.752 E.00067
; LINE_WIDTH: 0.138856
G1 X78.907 Y31.66 E.00092
; LINE_WIDTH: 0.165131
G1 X79.016 Y31.507 E.00187
G1 X78.994 Y31.386 F30000
; LINE_WIDTH: 0.112241
G1 F14082
G3 X78.929 Y31.715 I-7.012 J-1.216 E.00189
G1 X78.994 Y29.719 F30000
; LINE_WIDTH: 0.112314
G1 F14082
G2 X78.825 Y28.907 I-18.053 J3.336 E.0047
G1 X78.744 Y29.042 F30000
; LINE_WIDTH: 0.335433
G1 F14082
G1 X78.733 Y29.026 E.00045
G2 X78.277 Y28.595 I-1.247 J.863 E.01508
; LINE_WIDTH: 0.29315
G2 X78.139 Y28.523 I-1.034 J1.797 E.00317
; LINE_WIDTH: 0.260981
G1 X78.064 Y28.49 E.00146
; LINE_WIDTH: 0.235965
G1 X77.704 Y28.359 E.00603
G1 X77.66 Y28.376 F30000
; LINE_WIDTH: 0.180173
G1 F14082
G3 X78.598 Y28.647 I-1.683 J7.587 E.01094
G1 X78.744 Y29.042 F30000
; LINE_WIDTH: 0.299025
G1 F14082
G3 X78.851 Y29.231 I-2.629 J1.609 E.00454
G1 X78.855 Y29.241 E.00021
; LINE_WIDTH: 0.247711
G3 X78.914 Y29.389 I-1.951 J.857 E.00266
; LINE_WIDTH: 0.197175
G1 X79.009 Y29.717 E.0043
G1 X75.99 Y28.38 F30000
; LINE_WIDTH: 0.128804
G1 F14082
G2 X75.63 Y28.454 I1.639 J8.961 E.00257
G1 X75.669 Y28.493 F30000
; LINE_WIDTH: 0.170382
G1 F14082
G1 X75.848 Y28.358 E.00233
G1 X75.669 Y28.493 F30000
; LINE_WIDTH: 0.13877
G1 F14082
G1 X75.578 Y28.568 E.00092
; LINE_WIDTH: 0.112307
G1 X75.487 Y28.643 E.00067
G1 X72.071 Y28.929 F30000
; LINE_WIDTH: 0.547594
G1 F12483.327
G1 X71.844 Y28.621 E.01573
; LINE_WIDTH: 0.554955
G1 F12303.851
G1 X71.681 Y28.608 E.00681
; LINE_WIDTH: 0.528116
G1 F12984.459
G1 X71.509 Y28.594 E.00683
; LINE_WIDTH: 0.494009
G1 F13966.216
G1 X71.167 Y28.574 E.01257
; LINE_WIDTH: 0.446822
G1 F14082
G1 X70.156 Y28.554 E.03331
G1 X69.467 Y28.574 E.02266
; LINE_WIDTH: 0.495091
G1 F13932.78
G1 X69.125 Y28.595 E.01263
; LINE_WIDTH: 0.528875
G1 F12964.164
G1 X68.962 Y28.608 E.00647
; LINE_WIDTH: 0.549721
G1 F12430.924
G1 X68.8 Y28.621 E.00674
G1 X68.572 Y28.929 E.01581
G1 X65.071 Y28.586 F30000
; LINE_WIDTH: 0.112288
G1 F14082
G1 X64.976 Y28.515 E.00067
; LINE_WIDTH: 0.150568
G1 X64.757 Y28.358 E.00236
G1 X62.99 Y28.38 F30000
; LINE_WIDTH: 0.128803
G1 F14082
G2 X62.63 Y28.454 I1.637 J8.951 E.00257
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.13877
G1 F14082
G1 X62.578 Y28.568 E.00092
; LINE_WIDTH: 0.112307
G1 X62.487 Y28.643 E.00067
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.170382
G1 F14082
G1 X62.848 Y28.358 E.00233
G1 X61.675 Y29.273 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F14082
G1 X62.014 Y28.846 E.01673
G1 X62.088 Y28.776 E.00314
G1 X61.999 Y28.661 E.00446
G1 X62.022 Y28.548 E.00355
G1 X60.932 Y28.548 E.03349
G1 X60.889 Y28.875 E.01016
G1 X61.291 Y29.203 E.01596
G1 X61.395 Y29.34 E.00528
G1 X61.557 Y29.256 E.0056
G1 X61.616 Y29.264 E.00182
G1 X61.469 Y29.759 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114499
G1 F14082
G3 X61.559 Y29.936 I-.431 J.33 E.00116
G1 X61.564 Y30.003 E.0004
G1 X61.627 Y31.471 F30000
; LINE_WIDTH: 0.14647
G1 F14082
G1 X61.758 Y31.662 E.00196
; LINE_WIDTH: 0.112255
G1 X61.827 Y31.758 E.00067
G1 X64.115 Y32.978 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14082
G2 X65.551 Y32.283 I-.301 J-2.454 E.0539
G1 X66.573 Y33.304 E.04793
G1 X66.372 Y33.603 E.01193
G1 X66.096 Y33.603 E.00916
G1 X66.871 Y32.827 E.03637
G1 X66.871 Y31.199 E.05401
G1 X67.188 Y33.379 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114292
G1 F14082
G1 X67.016 Y33.494 E.0012
G1 X66.764 Y33.747 F30000
; LINE_WIDTH: 0.114401
G1 F14082
G1 X66.65 Y33.915 E.00118
; WIPE_START
G1 F15000
G1 X66.764 Y33.747 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.198 Y35.303 Z5.8 F30000
G1 Z5.4
G1 E.8 F1800
; LINE_WIDTH: 0.547587
G1 F12483.487
G1 X61.89 Y35.531 E.01574
; LINE_WIDTH: 0.554955
G1 F12303.851
G1 X61.877 Y35.694 E.00681
; LINE_WIDTH: 0.528116
G1 F12984.459
G1 X61.863 Y35.866 E.00683
; LINE_WIDTH: 0.494009
G1 F13966.216
G1 X61.843 Y36.207 E.01257
; LINE_WIDTH: 0.446822
G1 F14082
G1 X61.822 Y37.219 E.03331
G1 X61.843 Y37.907 E.02266
; LINE_WIDTH: 0.495051
G1 F13934.017
G1 X61.864 Y38.249 E.01261
; LINE_WIDTH: 0.528836
G1 F12965.215
G1 X61.877 Y38.412 E.00648
; LINE_WIDTH: 0.549389
G1 F12439.07
G1 X61.89 Y38.575 E.00675
G1 X62.198 Y38.802 E.0158
; WIPE_START
G1 X61.89 Y38.575 E-.53251
G1 X61.877 Y38.412 E-.22749
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y42.358 Z5.8 F30000
G1 Z5.4
G1 E.8 F1800
; LINE_WIDTH: 0.43172
G1 F14082
G1 X57.822 Y45.358 E.09505
; WIPE_START
G1 F15000
G1 X57.822 Y43.358 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y35.726 Z5.8 F30000
G1 X57.822 Y31.747 Z5.8
G1 Z5.4
G1 E.8 F1800
G1 F14082
G1 X57.822 Y28.747 E.09505
; LINE_WIDTH: 0.470635
G1 X57.855 Y28.586 E.00573
G1 X57.935 Y28.57 E.00287
; LINE_WIDTH: 0.448395
M73 P79 R3
G1 X58.016 Y28.553 E.00272
; LINE_WIDTH: 0.432211
G3 X59.853 Y28.553 I.913 J71.998 E.05828
G1 X60.042 Y28.558 E.00598
; LINE_WIDTH: 0.473562
G3 X60.528 Y28.612 I-.292 J4.897 E.01717
; WIPE_START
G1 F14629.321
G1 X60.042 Y28.558 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X67.648 Y29.193 Z5.8 F30000
G1 X82.996 Y30.473 Z5.8
G1 Z5.4
G1 E.8 F1800
; LINE_WIDTH: 0.428516
G1 F14082
G3 X82.821 Y30.555 I-.484 J-.801 E.00612
G1 X82.822 Y33.358 E.08807
G1 X82.871 Y38.227 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14082
G1 X82.871 Y39.855 E.05401
G1 X82.327 Y40.399 E.02552
G1 X82.258 Y40.399 E.00231
G3 X82.124 Y40.603 I-.169 J.035 E.00897
G1 X81.547 Y40.603 E.01913
G1 X78.736 Y37.792 E.13186
G2 X78.736 Y36.314 I-8.012 J-.739 E.04909
G1 X81.547 Y33.503 E.13186
G1 X82.124 Y33.503 E.01913
G3 X82.259 Y33.707 I-.034 J.17 E.00901
G1 X82.327 Y33.707 E.00227
G1 X82.871 Y34.251 E.02551
G1 X82.871 Y35.879 E.05401
G1 X82.822 Y40.747 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.431707
G1 F14082
G1 X82.82 Y43.552 E.08885
; LINE_WIDTH: 0.409334
G1 X82.899 Y43.609 E.0029
; LINE_WIDTH: 0.370913
G1 X82.977 Y43.666 E.00259
; CHANGE_LAYER
; Z_HEIGHT: 5.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X82.899 Y43.609 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 28/40
; update layer progress
M73 L28
M991 S0 P27 ;notify layer change
G17
G3 Z5.8 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X70.885 Y41.614
G1 Z5.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13705
G1 X70.636 Y41.643 E.00834
G3 X67.062 Y40.299 I-.314 J-4.59 E.1306
G3 X65.797 Y36.219 I3.261 J-3.247 E.14737
G3 X70.3 Y32.452 I4.539 J.852 E.21102
G3 X71.134 Y41.581 I.022 J4.601 E.45307
G1 X70.945 Y41.606 E.00633
G1 X70.824 Y41.232 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.609 Y41.254 E.00665
G3 X70.305 Y32.844 I-.277 J-4.2 E.414
G3 X70.838 Y32.875 I.004 J4.622 E.01641
G3 X70.884 Y41.226 I-.506 J4.179 E.37377
; WIPE_START
M204 S10000
G1 X70.609 Y41.254 E-.105
G1 X70.149 Y41.259 E-.17472
G1 X69.691 Y41.216 E-.17472
G1 X69.241 Y41.122 E-.17471
G1 X69.021 Y41.057 E-.08745
G1 X68.914 Y41.016 E-.04341
; WIPE_END
G1 E-.04 F1800
G1 X67.831 Y33.461 Z6 F30000
G1 X67.267 Y29.532 Z6
G1 Z5.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13705
G1 X68.24 Y29.224 E.03383
G3 X70.16 Y28.952 I2.225 J8.804 E.06444
G3 X73.424 Y29.547 I.06 J8.925 E.1107
G1 X73.424 Y33.113 E.11828
G1 X72.35 Y32.595 E.03956
G2 X68.496 Y32.508 I-2.028 J4.473 E.13139
G2 X67.22 Y33.113 I6.545 J15.471 E.04687
G1 X67.22 Y29.557 E.11795
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.813 J7.836 E.08027
G3 X73.032 Y29.83 I.081 J8.208 E.08974
G1 X73.032 Y32.488 E.08168
G2 X71.845 Y31.987 I-3.149 J5.798 E.03965
G2 X67.612 Y32.488 I-1.518 J5.308 E.13447
G1 X67.612 Y29.89 E.07983
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.29778
G1 X68.942 Y29.467 E-.23429
G1 X69.536 Y29.384 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X65.472 Y31.843 Z6 F30000
G1 Z5.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13705
G1 X65.36 Y31.993 E.00621
G3 X63.75 Y28.453 I-1.531 J-1.44 E.27323
G3 X64.237 Y28.492 I.067 J2.254 E.01624
G3 X65.591 Y31.7 I-.408 J2.061 E.13612
G1 X65.51 Y31.796 E.00417
G1 X65.175 Y31.597 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.175 Y31.611 E.00044
G3 X63.759 Y28.845 I-1.343 J-1.058 E.21025
G3 X64.01 Y28.853 I.082 J1.421 E.00774
G3 X65.341 Y31.357 I-.179 J1.7 E.10272
G1 X65.209 Y31.548 E.00713
; WIPE_START
M204 S10000
G1 X65.175 Y31.611 E-.02747
G1 X65.07 Y31.721 E-.05769
G1 X64.845 Y31.923 E-.11482
G1 X64.588 Y32.082 E-.11491
G1 X64.307 Y32.193 E-.11488
G1 X64.01 Y32.253 E-.11486
G1 X63.708 Y32.259 E-.11489
G1 X63.447 Y32.219 E-.10048
; WIPE_END
G1 E-.04 F1800
G1 X62.824 Y39.825 Z6 F30000
G1 X62.8 Y40.107 Z6
G1 Z5.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13705
G1 X62.492 Y39.135 E.03384
G3 X62.299 Y38.183 I9.254 J-2.375 E.03223
G3 X62.816 Y33.951 I8.623 J-1.094 E.1429
G1 X66.381 Y33.951 E.11828
G1 X65.864 Y35.025 E.03955
G2 X65.754 Y38.819 I4.517 J2.029 E.12922
G1 X65.777 Y38.879 E.00212
G2 X66.381 Y40.155 I14.531 J-6.101 E.04686
G1 X62.825 Y40.155 E.11795
G1 X63.099 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.392 J-2.71 E.17002
G1 X65.757 Y34.343 E.08168
G2 X65.156 Y35.92 I5.357 J2.946 E.05202
G2 X65.757 Y39.763 I5.426 J1.12 E.12213
G1 X63.159 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X62.871 Y39.034 E-.29778
G1 X62.736 Y38.433 E-.23429
G1 X62.652 Y37.839 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X65.921 Y43.49 Z6 F30000
G1 Z5.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13705
G1 X65.913 Y43.832 E.01135
G3 X63.75 Y41.453 I-2.083 J-.279 E.31657
G3 X64.237 Y41.492 I.067 J2.253 E.01624
G3 X65.928 Y43.431 I-.408 J2.061 E.09184
G1 X65.53 Y43.48 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.526 Y43.781 E.00924
G3 X63.759 Y41.845 I-1.694 J-.227 E.2383
G3 X64.01 Y41.853 I.082 J1.421 E.00774
G3 X65.537 Y43.427 I-.179 J1.7 E.07314
; WIPE_START
M204 S10000
G1 X65.526 Y43.781 E-.13431
G1 X65.45 Y44.074 E-.11523
G1 X65.333 Y44.353 E-.11484
G1 X65.169 Y44.606 E-.11492
G1 X65.07 Y44.721 E-.0575
G1 X64.845 Y44.923 E-.11482
G1 X64.602 Y45.073 E-.10839
; WIPE_END
G1 E-.04 F1800
G1 X67.22 Y40.993 Z6 F30000
G1 Z5.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13705
G1 X68.293 Y41.511 E.03955
G2 X72.147 Y41.598 I2.028 J-4.473 E.1314
G2 X73.424 Y40.993 I-6.544 J-15.469 E.04686
G1 X73.424 Y44.559 E.11828
G3 X71.452 Y45.076 I-3.395 J-8.93 E.06775
G3 X67.22 Y44.559 I-1.094 J-8.623 E.1429
G1 X67.22 Y41.053 E.11629
G1 X67.612 Y41.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X71.455 Y42.219 I2.724 J-4.824 E.12213
G2 X73.032 Y41.617 I-1.37 J-5.96 E.05202
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.392 E.17002
G1 X67.612 Y41.677 E.07983
; WIPE_START
M204 S10000
G1 X68.131 Y41.868 E-.21029
G1 X68.572 Y42.045 E-.1807
G1 X69.027 Y42.182 E-.18055
G1 X69.493 Y42.278 E-.18054
G1 X69.514 Y42.28 E-.00793
; WIPE_END
G1 E-.04 F1800
G1 X74.722 Y43.583 Z6 F30000
G1 Z5.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13705
G1 X74.729 Y43.553 E.00103
G3 X76.75 Y41.453 I2.101 J0 E.10684
G3 X77.237 Y41.492 I.067 J2.253 E.01624
G3 X74.761 Y43.921 I-.408 J2.061 E.30259
G1 X74.729 Y43.643 E.00931
G1 X75.112 Y43.558 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.122 Y43.553 E.00035
G3 X76.759 Y41.845 I1.71 J0 E.08026
G3 X77.01 Y41.853 I.082 J1.421 E.00774
G3 X75.149 Y43.852 I-.179 J1.7 E.23282
G1 X75.119 Y43.617 E.00727
; WIPE_START
M204 S10000
G1 X75.122 Y43.553 E-.02446
G1 X75.138 Y43.252 E-.11457
G1 X75.256 Y42.867 E-.15283
G1 X75.429 Y42.56 E-.13403
G1 X75.626 Y42.33 E-.11486
G1 X75.86 Y42.139 E-.11487
G1 X76.1 Y42.005 E-.10437
; WIPE_END
G1 E-.04 F1800
G1 X74.262 Y40.155 Z6 F30000
G1 Z5.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13705
G1 X74.78 Y39.081 E.03956
G2 X74.866 Y35.227 I-4.473 J-2.028 E.1314
G2 X74.262 Y33.951 I-15.469 J6.544 E.04686
G1 X77.828 Y33.951 E.11828
G3 X78.345 Y35.923 I-8.93 J3.395 E.06775
G3 X77.827 Y40.155 I-8.623 J1.094 E.1429
G1 X74.322 Y40.155 E.11629
G1 X74.886 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X75.488 Y35.92 I-4.824 J-2.724 E.12213
G2 X74.886 Y34.343 I-5.96 J1.37 E.05202
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.392 J2.71 E.17002
G1 X74.946 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X75.137 Y39.243 E-.21029
G1 X75.314 Y38.802 E-.18055
G1 X75.451 Y38.347 E-.18067
G1 X75.546 Y37.882 E-.18056
G1 X75.549 Y37.861 E-.00793
; WIPE_END
G1 E-.04 F1800
G1 X78.724 Y30.92 Z6 F30000
G1 X78.921 Y30.49 Z6
G1 Z5.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13705
G1 X78.913 Y30.832 E.01135
G3 X76.75 Y28.453 I-2.083 J-.279 E.31655
G3 X77.237 Y28.492 I.067 J2.254 E.01624
G3 X78.928 Y30.431 I-.408 J2.061 E.09184
G1 X78.528 Y30.536 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.526 Y30.781 E.00752
G3 X76.759 Y28.845 I-1.694 J-.227 E.2383
G3 X77.01 Y28.853 I.082 J1.421 E.00774
G3 X78.54 Y30.477 I-.179 J1.7 E.07466
G1 X78.54 Y30.477 E0
; WIPE_START
M204 S10000
G1 X78.526 Y30.781 E-.11548
G1 X78.416 Y31.168 E-.15329
G1 X78.257 Y31.483 E-.13401
G1 X78.07 Y31.721 E-.11489
G1 X77.845 Y31.923 E-.11482
G1 X77.588 Y32.082 E-.11491
G1 X77.557 Y32.094 E-.01261
; WIPE_END
G1 E-.04 F1800
G1 X71.232 Y36.366 Z6 F30000
G1 X58.22 Y45.155 Z6
G1 Z5.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13705
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.019 J-1.606 E.08238
G1 X61.424 Y30.537 E.43229
G2 X59.837 Y28.951 I-1.606 J.02 E.08238
G1 X58.22 Y28.951 E.05367
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12592
G1 X77.902 Y28.158 E.6793
G3 X79.22 Y29.564 I-.082 J1.397 E.0705
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.944 Y30.175 I.191 J1.792 E.01734
G3 X83.22 Y30.569 I-.134 J.386 E.01702
G1 X83.22 Y43.537 E.43018
G3 X82.806 Y43.951 I-.402 J.012 E.02174
G1 X82.424 Y43.951 E.01268
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.11911
G3 X77.81 Y45.951 I-1.401 J.008 E.07356
G1 X57.424 Y45.951 E.67626
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.009 J-1.213 E.05802
G1 X61.032 Y30.547 E.3998
G2 X59.827 Y29.343 I-1.213 J.009 E.05802
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X77.916 Y27.767 E.64174
G3 X79.612 Y29.557 I-.096 J1.789 E.08355
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.904 Y29.767 I.392 J8.336 E.02682
G3 X83.612 Y30.558 I-.096 J.797 E.03562
G1 X83.612 Y43.547 E.39911
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.0985
G3 X77.817 Y46.343 I-1.793 J.001 E.08661
G1 X57.032 Y46.343 E.63869
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46248
G1 X60.073 Y44.737 E-.09404
G1 X60.314 Y44.659 E-.09615
G1 X60.533 Y44.532 E-.09613
G1 X60.555 Y44.512 E-.01121
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z6 F30000
G1 Z5.6
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.470633
G1 F13705
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432212
G2 X59.853 Y45.553 I.913 J-71.999 E.05828
G1 X60.042 Y45.547 E.00598
; LINE_WIDTH: 0.473561
G2 X60.528 Y45.494 I-.291 J-4.888 E.01717
G1 X61.676 Y44.796 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13705
G1 X61.547 Y44.849 E.00428
G1 X61.397 Y44.768 E.00522
G1 X61.045 Y45.126 E.01543
G1 X60.888 Y45.23 E.00578
G1 X60.932 Y45.559 E.0102
G1 X62.02 Y45.559 E.03343
G1 X61.996 Y45.434 E.00391
G3 X62.089 Y45.319 I.467 J.284 E.00456
G1 X61.781 Y44.987 E.01392
G1 X61.705 Y44.849 E.00484
G1 X61.499 Y45.164 F30000
; LINE_WIDTH: 0.3827
G1 F13705
G1 X61.435 Y45.2 E.00204
G1 X61.484 Y45.228 E.00155
G1 X61.469 Y44.347 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114528
G1 F13705
G2 X61.559 Y44.17 I-.43 J-.33 E.00116
G1 X61.564 Y44.102 E.0004
G1 X61.627 Y42.635 F30000
; LINE_WIDTH: 0.146493
G1 F13705
G1 X61.758 Y42.444 E.00196
; LINE_WIDTH: 0.112273
G1 X61.827 Y42.348 E.00067
G1 X64.116 Y41.12 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13705
G3 X65.55 Y41.825 I-.34 J2.502 E.0539
G1 X66.573 Y40.801 E.048
G1 X66.372 Y40.503 E.01193
G1 X66.096 Y40.503 E.00915
G1 X66.871 Y41.279 E.03637
G1 X66.871 Y42.907 E.05401
G1 X67.188 Y40.726 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114237
G1 F13705
G1 X67.016 Y40.612 E.0012
G1 X66.763 Y40.358 F30000
; LINE_WIDTH: 0.114477
G1 F13705
G1 X66.65 Y40.19 E.00118
; WIPE_START
G1 F15000
G1 X66.763 Y40.358 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.198 Y38.802 Z6 F30000
G1 Z5.6
G1 E.8 F1800
; LINE_WIDTH: 0.549793
G1 F12429.162
G1 X61.89 Y38.575 E.01581
G1 X61.877 Y38.412 E.00674
; LINE_WIDTH: 0.528875
G1 F12964.164
G1 X61.864 Y38.249 E.00647
; LINE_WIDTH: 0.495081
G1 F13705
G1 X61.843 Y37.907 E.01263
; LINE_WIDTH: 0.446822
G1 X61.822 Y37.219 E.02266
G1 X61.843 Y36.207 E.03331
; LINE_WIDTH: 0.494009
G1 X61.863 Y35.866 E.01257
; LINE_WIDTH: 0.528116
G1 F12984.459
G1 X61.877 Y35.694 E.00683
; LINE_WIDTH: 0.554955
G1 F12303.851
G1 X61.89 Y35.531 E.00681
; LINE_WIDTH: 0.547596
G1 F12483.261
G1 X62.198 Y35.303 E.01574
G1 X61.822 Y31.762 F30000
; LINE_WIDTH: 0.105742
G1 F13705
G1 X61.649 Y31.386 E.00212
G1 X61.627 Y31.471 F30000
; LINE_WIDTH: 0.146549
G1 F13705
G1 X61.758 Y31.662 E.00196
; LINE_WIDTH: 0.112289
G1 X61.827 Y31.758 E.00067
G1 X61.564 Y30.003 F30000
; LINE_WIDTH: 0.114492
G1 F13705
G1 X61.559 Y29.936 E.0004
G2 X61.469 Y29.759 I-.52 J.153 E.00116
G1 X61.675 Y29.309 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13705
G1 X61.81 Y29.08 E.00818
G1 X62.093 Y28.783 E.01261
G1 X61.998 Y28.663 E.00471
G1 X62.015 Y28.548 E.00357
G1 X60.932 Y28.548 E.03329
G1 X60.889 Y28.875 E.01016
G1 X61.291 Y29.203 E.01596
G1 X61.395 Y29.34 E.00527
G1 X61.569 Y29.254 E.00593
G1 X61.621 Y29.282 E.00182
G1 X62.486 Y28.643 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112309
G1 F13705
G1 X62.578 Y28.568 E.00067
; LINE_WIDTH: 0.138853
G1 X62.669 Y28.493 E.00092
; LINE_WIDTH: 0.170471
G1 X62.848 Y28.358 E.00233
G1 X62.99 Y28.38 F30000
; LINE_WIDTH: 0.128857
G1 F13705
G2 X62.63 Y28.454 I1.464 J8.041 E.00258
G1 X60.528 Y28.612 F30000
; LINE_WIDTH: 0.473568
G1 F13705
G2 X60.042 Y28.558 I-.779 J4.854 E.01717
; LINE_WIDTH: 0.432211
G1 X59.853 Y28.553 E.00598
G2 X58.016 Y28.553 I-.924 J71.998 E.05828
; LINE_WIDTH: 0.448395
G1 X57.935 Y28.57 E.00272
; LINE_WIDTH: 0.470635
G1 X57.855 Y28.586 E.00287
G1 X57.822 Y28.747 E.00573
; LINE_WIDTH: 0.43172
G1 X57.822 Y31.747 E.09505
; WIPE_START
G1 F15000
G1 X57.822 Y29.747 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X64.757 Y28.358 Z6 F30000
G1 Z5.6
G1 E.8 F1800
; LINE_WIDTH: 0.150623
G1 F13705
G1 X64.976 Y28.515 E.00236
; LINE_WIDTH: 0.112341
G1 X65.071 Y28.586 E.00067
G1 X66.871 Y31.199 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13705
G1 X66.871 Y32.827 E.05401
G1 X66.096 Y33.603 E.03637
G1 X66.372 Y33.603 E.00915
G1 X66.573 Y33.304 E.01193
G1 X65.553 Y32.285 E.04784
G3 X64.115 Y32.978 I-1.805 J-1.905 E.0538
G1 X66.65 Y33.916 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114457
G1 F13705
G1 X66.763 Y33.747 E.00118
G1 X67.016 Y33.494 F30000
; LINE_WIDTH: 0.11427
G1 F13705
G1 X67.188 Y33.379 E.0012
; WIPE_START
G1 F15000
G1 X67.016 Y33.494 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.572 Y28.929 Z6 F30000
G1 Z5.6
G1 E.8 F1800
; LINE_WIDTH: 0.549794
G1 F12429.134
G1 X68.799 Y28.621 E.01581
G1 X68.962 Y28.608 E.00674
; LINE_WIDTH: 0.528875
G1 F12964.164
G1 X69.125 Y28.595 E.00647
; LINE_WIDTH: 0.495081
G1 F13705
G1 X69.467 Y28.574 E.01263
; LINE_WIDTH: 0.446822
G1 X70.156 Y28.554 E.02266
G1 X71.167 Y28.574 E.03331
; LINE_WIDTH: 0.494009
G1 X71.509 Y28.594 E.01257
; LINE_WIDTH: 0.528116
G1 F12984.44
G1 X71.681 Y28.608 E.00683
; LINE_WIDTH: 0.554958
G1 F12303.793
G1 X71.844 Y28.621 E.00681
; LINE_WIDTH: 0.547614
G1 F12482.828
M73 P80 R3
G1 X72.071 Y28.929 E.01574
G1 X75.486 Y28.643 F30000
; LINE_WIDTH: 0.112295
G1 F13705
G1 X75.578 Y28.568 E.00067
; LINE_WIDTH: 0.138844
G1 X75.669 Y28.493 E.00092
; LINE_WIDTH: 0.170464
G1 X75.848 Y28.358 E.00233
G1 X75.99 Y28.38 F30000
; LINE_WIDTH: 0.128856
G1 F13705
G2 X75.629 Y28.455 I1.4 J7.705 E.00258
G1 X77.66 Y28.375 F30000
; LINE_WIDTH: 0.180911
G1 F13705
G3 X78.544 Y28.603 I-5.807 J24.322 E.01027
G1 X78.277 Y28.595 F30000
; LINE_WIDTH: 0.335435
G1 F13705
G3 X78.733 Y29.026 I-.791 J1.294 E.01508
G1 X78.744 Y29.042 E.00044
; LINE_WIDTH: 0.299043
G3 X78.851 Y29.231 I-2.64 J1.615 E.00455
G1 X78.855 Y29.241 E.00021
; LINE_WIDTH: 0.247748
G3 X78.914 Y29.388 I-1.944 J.854 E.00265
; LINE_WIDTH: 0.19714
G1 X79.009 Y29.717 E.0043
G1 X78.994 Y29.719 F30000
; LINE_WIDTH: 0.112349
G1 F13705
G2 X78.825 Y28.908 I-18.563 J3.431 E.00469
G1 X78.277 Y28.595 F30000
; LINE_WIDTH: 0.293144
G1 F13705
G2 X78.139 Y28.523 I-1.032 J1.792 E.00317
; LINE_WIDTH: 0.260969
G1 X78.064 Y28.49 E.00146
; LINE_WIDTH: 0.235977
G1 X77.704 Y28.359 E.00603
G1 X78.994 Y31.386 F30000
; LINE_WIDTH: 0.112271
G1 F13705
G3 X78.93 Y31.714 I-7.84 J-1.365 E.00189
G1 X78.907 Y31.66 F30000
; LINE_WIDTH: 0.138894
G1 F13705
G1 X78.834 Y31.753 E.00093
; LINE_WIDTH: 0.112315
G1 X78.76 Y31.846 E.00067
G1 X78.907 Y31.66 F30000
; LINE_WIDTH: 0.165188
G1 F13705
G1 X79.016 Y31.507 E.00187
G1 X76.176 Y33.603 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13705
G1 X74.547 Y33.603 E.05401
G1 X73.772 Y32.827 E.03637
G1 X73.772 Y33.104 E.00918
G1 X74.071 Y33.304 E.01192
G1 X75.089 Y32.285 E.04777
G3 X74.395 Y30.847 I2.042 J-1.871 E.05374
G1 X73.456 Y33.38 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114278
G1 F13705
G1 X73.627 Y33.495 E.0012
G1 X73.809 Y33.747 F30000
; LINE_WIDTH: 0.120459
G1 F13705
G1 X73.91 Y33.791 E.0007
G1 X73.996 Y33.921 E.00098
; WIPE_START
G1 F15000
G1 X73.91 Y33.791 E-.4442
G1 X73.809 Y33.747 E-.3158
; WIPE_END
G1 E-.04 F1800
G1 X73.995 Y40.185 Z6 F30000
G1 Z5.6
G1 E.8 F1800
; LINE_WIDTH: 0.120371
G1 F13705
G1 X73.91 Y40.315 E.00098
G1 X73.809 Y40.358 E.00069
G1 X73.627 Y40.611 F30000
; LINE_WIDTH: 0.114351
G1 F13705
G1 X73.455 Y40.726 E.0012
G1 X74.395 Y43.259 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13705
G3 X75.089 Y41.82 I2.501 J.32 E.0539
G1 X74.071 Y40.802 E.04777
G1 X73.772 Y41.002 E.01193
G1 X73.772 Y41.279 E.00918
G1 X74.547 Y40.503 E.03637
G1 X76.176 Y40.503 E.05401
G1 X78.761 Y42.261 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112303
G1 F13705
G1 X78.834 Y42.353 E.00067
; LINE_WIDTH: 0.13875
G1 X78.907 Y42.446 E.00092
; LINE_WIDTH: 0.165018
G1 X79.016 Y42.599 E.00187
G1 X78.994 Y42.719 F30000
; LINE_WIDTH: 0.112258
G1 F13705
G2 X78.93 Y42.392 I-8.045 J1.401 E.00188
G1 X78.994 Y44.386 F30000
; LINE_WIDTH: 0.112348
G1 F13705
G3 X78.824 Y45.2 I-17.607 J-3.253 E.00471
G1 X78.744 Y45.064 F30000
; LINE_WIDTH: 0.299063
G1 F13705
G2 X78.851 Y44.875 I-2.625 J-1.607 E.00454
G1 X78.855 Y44.865 E.00021
; LINE_WIDTH: 0.24776
G2 X78.914 Y44.717 I-1.949 J-.857 E.00266
; LINE_WIDTH: 0.197142
G1 X79.009 Y44.389 E.0043
G1 X78.744 Y45.064 F30000
; LINE_WIDTH: 0.335434
G1 F13705
G1 X78.733 Y45.079 E.00044
G3 X78.277 Y45.511 I-1.248 J-.864 E.01508
; LINE_WIDTH: 0.293158
G3 X78.139 Y45.583 I-1.043 J-1.813 E.00317
; LINE_WIDTH: 0.260985
G1 X78.064 Y45.616 E.00146
; LINE_WIDTH: 0.235894
G1 X77.705 Y45.747 E.00602
G1 X77.66 Y45.731 F30000
; LINE_WIDTH: 0.183527
G1 F13705
G2 X78.551 Y45.497 I-4.775 J-20.018 E.01056
G1 X75.99 Y45.725 F30000
; LINE_WIDTH: 0.128851
G1 F13705
G3 X75.63 Y45.651 I1.465 J-8.048 E.00257
G1 X75.669 Y45.614 F30000
; LINE_WIDTH: 0.170448
G1 F13705
G1 X75.848 Y45.747 E.00232
G1 X75.669 Y45.614 F30000
; LINE_WIDTH: 0.13858
G1 F13705
G1 X75.59 Y45.548 E.0008
; LINE_WIDTH: 0.108041
M73 P80 R2
G1 X75.487 Y45.462 E.00071
G1 X72.071 Y45.177 F30000
; LINE_WIDTH: 0.54759
G1 F12483.412
G1 X71.844 Y45.485 E.01574
; LINE_WIDTH: 0.554959
G1 F12303.768
G1 X71.681 Y45.498 E.00681
; LINE_WIDTH: 0.528125
G1 F12984.208
G1 X71.509 Y45.511 E.00683
; LINE_WIDTH: 0.493996
G1 F13705
G1 X71.167 Y45.532 E.01257
; LINE_WIDTH: 0.446822
G1 X70.156 Y45.552 E.03331
G1 X69.467 Y45.531 E.02266
; LINE_WIDTH: 0.495094
G1 X69.125 Y45.511 E.01263
; LINE_WIDTH: 0.528868
G1 F12964.346
G1 X68.962 Y45.498 E.00647
; LINE_WIDTH: 0.549848
G1 F12427.797
G1 X68.799 Y45.485 E.00675
G1 X68.572 Y45.177 E.01582
G1 X65.071 Y45.52 F30000
; LINE_WIDTH: 0.11231
G1 F13705
G1 X64.976 Y45.591 E.00067
; LINE_WIDTH: 0.150555
G1 X64.757 Y45.747 E.00236
G1 X62.99 Y45.725 F30000
; LINE_WIDTH: 0.128837
G1 F13705
G3 X62.63 Y45.651 I1.465 J-8.043 E.00257
G1 X62.669 Y45.613 F30000
; LINE_WIDTH: 0.170423
G1 F13705
G1 X62.848 Y45.747 E.00232
G1 X62.669 Y45.613 F30000
; LINE_WIDTH: 0.138557
G1 F13705
G1 X62.59 Y45.548 E.0008
; LINE_WIDTH: 0.10804
G1 X62.487 Y45.463 E.00071
G1 X57.822 Y45.358 F30000
; LINE_WIDTH: 0.43172
G1 F13705
G1 X57.822 Y42.358 E.09505
; WIPE_START
G1 F15000
G1 X57.822 Y44.358 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X65.45 Y44.112 Z6 F30000
G1 X82.82 Y43.552 Z6
G1 Z5.6
G1 E.8 F1800
; LINE_WIDTH: 0.408972
G1 F13705
G1 X82.899 Y43.609 E.0029
; LINE_WIDTH: 0.369822
G1 X82.977 Y43.666 E.00259
G1 X82.82 Y43.552 F30000
; LINE_WIDTH: 0.431707
G1 F13705
G1 X82.822 Y40.747 E.08884
G1 X82.871 Y35.879 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13705
G1 X82.871 Y34.251 E.05401
G1 X82.327 Y33.707 E.02551
G1 X82.259 Y33.707 E.00227
G2 X82.124 Y33.503 I-.17 J-.034 E.009
G1 X81.547 Y33.503 E.01913
G1 X78.736 Y36.314 E.13186
G3 X78.736 Y37.792 I-8.013 J.739 E.04909
G1 X81.547 Y40.603 E.13186
G1 X82.124 Y40.603 E.01913
G2 X82.258 Y40.399 I-.035 J-.169 E.00897
G1 X82.327 Y40.399 E.00231
G1 X82.871 Y39.855 E.02552
G1 X82.871 Y38.227 E.05401
G1 X82.822 Y33.358 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.430324
G1 F13705
G1 X82.82 Y30.554 E.08853
G1 X82.982 Y30.449 E.00609
; CHANGE_LAYER
; Z_HEIGHT: 5.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X82.82 Y30.554 E-.07328
G1 X82.821 Y32.361 E-.68672
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 29/40
; update layer progress
M73 L29
M991 S0 P28 ;notify layer change
G17
G3 Z6 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X71.154 Y41.578
G1 Z5.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14153
G1 X71.134 Y41.581 E.00065
G3 X65.796 Y37.882 I-.813 J-4.528 E.23918
G3 X70.305 Y32.452 I4.526 J-.828 E.26682
G3 X71.623 Y41.466 I.016 J4.601 E.43621
G1 X71.212 Y41.564 E.01403
G1 X70.84 Y41.225 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.609 Y41.253 E.00716
G3 X70.311 Y32.844 I-.277 J-4.2 E.41416
G3 X70.838 Y32.875 I-.004 J4.657 E.01624
G3 X71.065 Y41.198 I-.506 J4.179 E.36807
G1 X70.9 Y41.217 E.00512
; WIPE_START
M204 S10000
G1 X70.609 Y41.253 E-.11139
G1 X70.149 Y41.259 E-.1747
G1 X69.691 Y41.216 E-.17472
G1 X69.241 Y41.122 E-.17471
G1 X69.021 Y41.057 E-.08744
G1 X68.93 Y41.022 E-.03703
; WIPE_END
G1 E-.04 F1800
G1 X67.837 Y33.468 Z6.2 F30000
G1 X67.267 Y29.532 Z6.2
G1 Z5.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14153
G1 X68.24 Y29.224 E.03383
G3 X70.16 Y28.952 I2.225 J8.804 E.06444
G3 X73.424 Y29.547 I.06 J8.926 E.1107
G1 X73.424 Y33.113 E.11828
G1 X72.352 Y32.596 E.03946
G2 X68.433 Y32.535 I-2.031 J4.536 E.13364
G2 X67.22 Y33.113 I5.853 J13.862 E.04461
G1 X67.22 Y29.557 E.11795
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.813 J7.836 E.08027
G3 X73.032 Y29.83 I.081 J8.208 E.08974
G1 X73.032 Y32.488 E.08168
G2 X71.845 Y31.987 I-3.67 J7.033 E.03962
G2 X67.612 Y32.488 I-1.518 J5.308 E.13448
G1 X67.612 Y29.89 E.07983
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.29778
G1 X68.942 Y29.467 E-.23429
G1 X69.536 Y29.384 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X65.495 Y31.821 Z6.2 F30000
G1 Z5.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14153
G1 X65.483 Y31.852 E.0011
G3 X63.747 Y28.453 I-1.653 J-1.298 E.27939
G3 X64.238 Y28.492 I.07 J2.258 E.01635
G3 X65.686 Y31.539 I-.408 J2.062 E.12994
G1 X65.529 Y31.771 E.00929
G1 X65.171 Y31.602 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.174 Y31.61 E.00026
G3 X63.756 Y28.845 I-1.342 J-1.058 E.21009
G3 X64.01 Y28.853 I.084 J1.44 E.00784
G3 X65.34 Y31.356 I-.179 J1.7 E.10268
G1 X65.205 Y31.553 E.00731
; WIPE_START
M204 S10000
G1 X65.174 Y31.61 E-.02498
G1 X65.07 Y31.721 E-.05764
G1 X64.845 Y31.923 E-.11486
G1 X64.588 Y32.082 E-.11489
G1 X64.307 Y32.193 E-.1149
G1 X64.01 Y32.253 E-.11485
G1 X63.708 Y32.259 E-.1149
G1 X63.44 Y32.218 E-.10298
; WIPE_END
G1 E-.04 F1800
G1 X62.823 Y39.825 Z6.2 F30000
G1 X62.8 Y40.107 Z6.2
G1 Z5.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14153
G1 X62.492 Y39.135 E.03384
G3 X62.299 Y38.183 I9.255 J-2.376 E.03223
G3 X62.816 Y33.951 I8.624 J-1.094 E.1429
G1 X66.381 Y33.951 E.11828
G1 X65.863 Y35.025 E.03955
G2 X65.777 Y38.878 I4.52 J2.03 E.13133
G2 X66.381 Y40.155 I14.548 J-6.108 E.04687
G1 X62.825 Y40.155 E.11795
G1 X63.099 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.392 J-2.71 E.17002
G1 X65.757 Y34.343 E.08168
G2 X65.255 Y35.531 I6.806 J3.574 E.03967
G2 X65.757 Y39.763 I5.308 J1.517 E.13444
G1 X63.159 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X62.871 Y39.034 E-.29778
G1 X62.736 Y38.433 E-.23429
G1 X62.652 Y37.839 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X65.918 Y43.43 Z6.2 F30000
G1 Z5.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14153
G1 X65.929 Y43.46 E.00105
G3 X63.747 Y41.453 I-2.1 J.094 E.32893
G3 X64.238 Y41.492 I.07 J2.256 E.01635
G3 X65.88 Y43.09 I-.408 J2.062 E.08039
G1 X65.911 Y43.37 E.00936
G1 X65.53 Y43.474 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.539 Y43.477 E.00029
G3 X63.756 Y41.845 I-1.707 J.076 E.24746
G3 X64.01 Y41.853 I.084 J1.44 E.00784
G3 X65.498 Y43.176 I-.179 J1.7 E.06529
G1 X65.523 Y43.414 E.00736
; WIPE_START
M204 S10000
G1 X65.539 Y43.477 E-.0246
G1 X65.517 Y43.779 E-.11519
G1 X65.45 Y44.074 E-.11488
G1 X65.333 Y44.353 E-.11488
G1 X65.169 Y44.606 E-.11484
G1 X65.07 Y44.721 E-.05749
G1 X64.845 Y44.923 E-.11486
G1 X64.614 Y45.066 E-.10326
; WIPE_END
G1 E-.04 F1800
G1 X72.166 Y43.959 Z6.2 F30000
G1 X74.722 Y43.585 Z6.2
G1 Z5.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14153
G1 X74.728 Y43.553 E.00108
G3 X76.747 Y41.453 I2.102 J.001 E.10675
G3 X77.238 Y41.492 I.07 J2.256 E.01635
G3 X74.76 Y43.922 I-.408 J2.062 E.30266
G1 X74.729 Y43.645 E.00925
G1 X75.122 Y43.553 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X76.756 Y41.845 I1.709 J0 E.08016
G3 X77.01 Y41.853 I.084 J1.44 E.00784
G3 X75.123 Y43.613 I-.179 J1.7 E.24009
; WIPE_START
M204 S10000
G1 X75.118 Y43.402 E-.08024
G1 X75.171 Y43.104 E-.11489
G1 X75.276 Y42.821 E-.11484
G1 X75.429 Y42.56 E-.1149
G1 X75.626 Y42.33 E-.11488
G1 X75.86 Y42.139 E-.1149
G1 X76.102 Y42.004 E-.10535
; WIPE_END
G1 E-.04 F1800
G1 X68.518 Y41.141 Z6.2 F30000
G1 X67.22 Y40.993 Z6.2
G1 Z5.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14153
G1 X68.294 Y41.511 E.03956
G2 X72.411 Y41.481 I2.027 J-4.466 E.14096
G1 X73.424 Y40.993 E.03729
G1 X73.424 Y44.559 E.11829
G3 X71.452 Y45.076 I-3.396 J-8.931 E.06775
G3 X67.22 Y44.559 I-1.094 J-8.623 E.1429
G1 X67.22 Y41.053 E.11629
G1 X67.612 Y41.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X68.131 Y41.868 E.01773
G2 X72.575 Y41.838 I2.189 J-4.824 E.14091
G1 X73.032 Y41.617 E.01557
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.317 E.17009
G1 X67.612 Y41.677 E.07983
; WIPE_START
M204 S10000
G1 X68.131 Y41.868 E-.21036
G1 X68.799 Y42.119 E-.2712
G1 X69.258 Y42.235 E-.17974
G1 X69.515 Y42.276 E-.09871
; WIPE_END
G1 E-.04 F1800
G1 X74.262 Y40.155 Z6.2 F30000
G1 Z5.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14153
G1 X74.778 Y39.084 E.03946
G2 X74.84 Y35.165 I-4.536 J-2.031 E.13364
G2 X74.262 Y33.951 I-13.834 J5.84 E.04461
G1 X77.828 Y33.951 E.11828
G3 X78.345 Y35.923 I-8.931 J3.396 E.06775
G3 X77.827 Y40.155 I-8.623 J1.094 E.1429
G1 X74.322 Y40.155 E.11629
G1 X74.886 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X75.387 Y38.576 I-7.033 J-3.67 E.03962
G2 X74.886 Y34.343 I-5.308 J-1.518 E.13448
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.317 J2.71 E.17009
G1 X74.946 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X75.136 Y39.244 E-.20995
G1 X75.387 Y38.576 E-.27112
G1 X75.546 Y37.882 E-.27077
G1 X75.549 Y37.86 E-.00816
; WIPE_END
G1 E-.04 F1800
G1 X78.724 Y30.92 Z6.2 F30000
G1 X78.921 Y30.49 Z6.2
G1 Z5.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14153
G1 X78.913 Y30.832 E.01135
G3 X76.747 Y28.453 I-2.083 J-.279 E.31654
G3 X77.238 Y28.492 I.07 J2.258 E.01635
G3 X78.928 Y30.431 I-.408 J2.062 E.09185
G1 X78.527 Y30.538 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.525 Y30.78 E.00744
G3 X76.756 Y28.845 I-1.694 J-.228 E.23811
G3 X77.01 Y28.853 I.084 J1.44 E.00784
G3 X78.539 Y30.477 I-.179 J1.7 E.07464
G1 X78.538 Y30.479 E.00007
; WIPE_START
M204 S10000
G1 X78.525 Y30.78 E-.1146
G1 X78.45 Y31.074 E-.11519
G1 X78.333 Y31.353 E-.11487
G1 X78.169 Y31.606 E-.11484
G1 X78.07 Y31.721 E-.05749
G1 X77.845 Y31.923 E-.11486
G1 X77.588 Y32.082 E-.11489
G1 X77.555 Y32.095 E-.01327
; WIPE_END
G1 E-.04 F1800
G1 X71.231 Y36.367 Z6.2 F30000
G1 X58.22 Y45.155 Z6.2
G1 Z5.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14153
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.019 J-1.606 E.08238
G1 X61.424 Y30.537 E.43229
G2 X59.837 Y28.951 I-1.606 J.019 E.08238
G1 X58.22 Y28.951 E.05367
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12592
G1 X77.906 Y28.159 E.67942
G3 X79.22 Y29.564 I-.086 J1.397 E.07038
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.944 Y30.175 I.191 J1.791 E.01734
G3 X83.22 Y30.569 I-.134 J.386 E.01703
G1 X83.22 Y43.537 E.43018
G3 X82.806 Y43.951 I-.402 J.012 E.02174
G1 X82.424 Y43.951 E.01268
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.11911
G3 X77.81 Y45.951 I-1.408 J.001 E.07345
G1 X57.424 Y45.951 E.67626
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.009 J-1.213 E.05802
G1 X61.032 Y30.547 E.3998
G2 X59.827 Y29.343 I-1.213 J.009 E.05802
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X77.92 Y27.767 E.64185
G3 X79.612 Y29.557 I-.1 J1.789 E.08344
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.904 Y29.767 I.392 J8.336 E.02682
G3 X83.612 Y30.558 I-.096 J.797 E.03562
G1 X83.612 Y43.547 E.39911
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.0985
G3 X77.817 Y46.343 I-1.803 J-.008 E.08649
G1 X57.032 Y46.343 E.63869
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46248
G1 X60.073 Y44.737 E-.09405
G1 X60.314 Y44.658 E-.09615
G1 X60.427 Y44.601 E-.04809
G1 X60.553 Y44.509 E-.05924
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z6.2 F30000
G1 Z5.8
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.470633
G1 F14153
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432212
G2 X59.853 Y45.553 I.913 J-71.999 E.05828
G1 X60.042 Y45.547 E.00598
; LINE_WIDTH: 0.473583
G2 X60.528 Y45.494 I-.292 J-4.898 E.01717
G1 X61.67 Y44.799 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F14153
G1 X61.55 Y44.849 E.00399
G1 X61.385 Y44.76 E.00578
G1 X61.141 Y45.048 E.01162
G1 X60.887 Y45.221 E.00942
G1 X60.932 Y45.559 E.01048
G1 X62.02 Y45.559 E.03345
G1 X61.997 Y45.434 E.00389
G3 X62.09 Y45.319 I.475 J.289 E.00456
G1 X61.781 Y44.988 E.01394
G1 X61.7 Y44.851 E.00489
G1 X61.469 Y44.347 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114522
G1 F14153
G2 X61.559 Y44.17 I-.43 J-.33 E.00116
G1 X61.564 Y44.102 E.0004
G1 X61.627 Y42.635 F30000
; LINE_WIDTH: 0.146563
G1 F14153
G1 X61.758 Y42.443 E.00196
; LINE_WIDTH: 0.112306
G1 X61.828 Y42.348 E.00067
G1 X62.487 Y45.463 F30000
; LINE_WIDTH: 0.10802
G1 F14153
G1 X62.59 Y45.548 E.00071
; LINE_WIDTH: 0.138525
G1 X62.669 Y45.613 E.0008
; LINE_WIDTH: 0.170403
G1 X62.848 Y45.747 E.00232
G1 X62.99 Y45.725 F30000
; LINE_WIDTH: 0.128835
G1 F14153
G3 X62.63 Y45.651 I1.462 J-8.033 E.00257
G1 X64.757 Y45.747 F30000
; LINE_WIDTH: 0.150603
G1 F14153
G1 X64.976 Y45.591 E.00236
; LINE_WIDTH: 0.112328
G1 X65.071 Y45.52 E.00067
G1 X66.871 Y42.907 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14153
G1 X66.871 Y41.279 E.05401
G1 X66.096 Y40.503 E.03637
G1 X66.372 Y40.503 E.00915
G1 X66.573 Y40.801 E.01193
G1 X65.55 Y41.825 E.048
G2 X64.116 Y41.12 I-1.773 J1.798 E.0539
G1 X66.65 Y40.19 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114464
G1 F14153
G1 X66.763 Y40.358 E.00118
G1 X67.016 Y40.612 F30000
; LINE_WIDTH: 0.114226
M73 P81 R2
G1 F14153
G1 X67.188 Y40.726 E.0012
; WIPE_START
G1 F15000
G1 X67.016 Y40.612 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.572 Y45.177 Z6.2 F30000
G1 Z5.8
G1 E.8 F1800
; LINE_WIDTH: 0.549853
G1 F12427.682
G1 X68.799 Y45.485 E.01582
G1 X68.962 Y45.498 E.00675
; LINE_WIDTH: 0.528868
G1 F12964.346
G1 X69.125 Y45.511 E.00647
; LINE_WIDTH: 0.495094
G1 F13932.69
G1 X69.467 Y45.531 E.01263
; LINE_WIDTH: 0.446822
G1 F14153
G1 X70.156 Y45.552 E.02266
G1 X71.167 Y45.532 E.03331
; LINE_WIDTH: 0.493996
G1 F13966.607
G1 X71.509 Y45.511 E.01257
; LINE_WIDTH: 0.528125
G1 F12984.208
G1 X71.681 Y45.498 E.00683
; LINE_WIDTH: 0.554959
G1 F12303.768
G1 X71.844 Y45.485 E.00681
; LINE_WIDTH: 0.54759
G1 F12483.412
G1 X72.071 Y45.177 E.01574
G1 X75.487 Y45.463 F30000
; LINE_WIDTH: 0.108019
G1 F14153
G1 X75.59 Y45.548 E.00071
; LINE_WIDTH: 0.138525
G1 X75.669 Y45.613 E.0008
; LINE_WIDTH: 0.170403
G1 X75.848 Y45.747 E.00232
G1 X75.99 Y45.725 F30000
; LINE_WIDTH: 0.128836
G1 F14153
G3 X75.63 Y45.651 I1.464 J-8.041 E.00257
G1 X77.66 Y45.731 F30000
; LINE_WIDTH: 0.183553
G1 F14153
G2 X78.551 Y45.497 I-5.021 J-20.958 E.01056
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.335211
G1 F14153
G2 X78.733 Y45.079 I-.791 J-1.295 E.01507
G1 X78.744 Y45.064 E.00044
; LINE_WIDTH: 0.299038
G2 X78.851 Y44.874 I-2.634 J-1.612 E.00454
G1 X78.855 Y44.865 E.00021
; LINE_WIDTH: 0.247739
G2 X78.914 Y44.717 I-1.962 J-.861 E.00266
; LINE_WIDTH: 0.197147
G1 X79.009 Y44.389 E.0043
G1 X78.994 Y44.386 F30000
; LINE_WIDTH: 0.112377
G1 F14153
G3 X78.828 Y45.193 I-20.835 J-3.857 E.00466
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.293151
G1 F14153
G3 X78.139 Y45.583 I-1.041 J-1.808 E.00317
; LINE_WIDTH: 0.260957
G1 X78.064 Y45.616 E.00146
; LINE_WIDTH: 0.235855
G1 X77.704 Y45.747 E.00602
G1 X78.994 Y42.719 F30000
; LINE_WIDTH: 0.112239
G1 F14153
G2 X78.93 Y42.392 I-8.302 J1.448 E.00188
G1 X78.907 Y42.446 F30000
; LINE_WIDTH: 0.16502
G1 F14153
G1 X79.016 Y42.599 E.00187
G1 X78.907 Y42.446 F30000
; LINE_WIDTH: 0.138739
G1 F14153
G1 X78.834 Y42.353 E.00092
; LINE_WIDTH: 0.112271
G1 X78.761 Y42.261 E.00067
G1 X76.176 Y40.503 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14153
G1 X74.547 Y40.503 E.05401
G1 X73.772 Y41.279 E.03637
G1 X73.772 Y41.002 E.00918
G1 X74.071 Y40.802 E.01192
G1 X75.089 Y41.82 E.04778
G2 X74.393 Y43.259 I2.488 J2.092 E.05357
G1 X73.456 Y40.725 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114207
G1 F14153
G1 X73.627 Y40.611 E.0012
G1 X73.811 Y40.358 F30000
; LINE_WIDTH: 0.120337
G1 F14153
G1 X73.91 Y40.315 E.00068
G1 X73.995 Y40.185 E.00098
; WIPE_START
G1 F15000
G1 X73.91 Y40.315 E-.44789
G1 X73.811 Y40.358 E-.31211
; WIPE_END
G1 E-.04 F1800
G1 X73.996 Y33.921 Z6.2 F30000
G1 Z5.8
G1 E.8 F1800
; LINE_WIDTH: 0.120452
G1 F14153
G1 X73.91 Y33.791 E.00098
G1 X73.809 Y33.747 E.0007
G1 X73.627 Y33.495 F30000
; LINE_WIDTH: 0.114282
G1 F14153
G1 X73.456 Y33.38 E.0012
G1 X74.395 Y30.847 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14153
G2 X75.089 Y32.285 I2.391 J-.267 E.054
G1 X74.071 Y33.304 E.04777
G1 X73.772 Y33.104 E.01192
G1 X73.772 Y32.827 E.00918
G1 X74.547 Y33.603 E.03637
G1 X76.176 Y33.603 E.05401
G1 X78.76 Y31.845 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112333
G1 F14153
G1 X78.834 Y31.753 E.00067
; LINE_WIDTH: 0.138831
G1 X78.907 Y31.66 E.00092
; LINE_WIDTH: 0.165112
G1 X79.016 Y31.507 E.00187
G1 X78.994 Y31.386 F30000
; LINE_WIDTH: 0.112293
G1 F14153
G3 X78.929 Y31.715 I-7.198 J-1.249 E.00189
G1 X78.994 Y29.719 F30000
; LINE_WIDTH: 0.112333
G1 F14153
G2 X78.825 Y28.907 I-18.062 J3.338 E.0047
G1 X78.744 Y29.042 F30000
; LINE_WIDTH: 0.335436
G1 F14153
G1 X78.733 Y29.026 E.00044
G2 X78.277 Y28.595 I-1.248 J.864 E.01508
; LINE_WIDTH: 0.293167
G2 X78.139 Y28.523 I-1.033 J1.794 E.00317
; LINE_WIDTH: 0.260964
G1 X78.064 Y28.49 E.00146
; LINE_WIDTH: 0.235941
G1 X77.705 Y28.359 E.00602
G1 X77.66 Y28.375 F30000
; LINE_WIDTH: 0.181473
G1 F14153
G3 X78.549 Y28.607 I-5.138 J21.504 E.01037
G1 X78.744 Y29.042 F30000
; LINE_WIDTH: 0.299049
G1 F14153
G3 X78.851 Y29.231 I-2.638 J1.614 E.00454
G1 X78.855 Y29.24 E.00021
; LINE_WIDTH: 0.247779
G3 X78.914 Y29.388 I-1.954 J.859 E.00266
; LINE_WIDTH: 0.197129
G1 X79.009 Y29.717 E.0043
G1 X75.99 Y28.38 F30000
; LINE_WIDTH: 0.128858
G1 F14153
G2 X75.63 Y28.455 I1.435 J7.886 E.00258
G1 X75.669 Y28.493 F30000
; LINE_WIDTH: 0.138771
G1 F14153
G1 X75.578 Y28.568 E.00092
; LINE_WIDTH: 0.112297
G1 X75.487 Y28.643 E.00067
G1 X75.669 Y28.493 F30000
; LINE_WIDTH: 0.170391
G1 F14153
G1 X75.848 Y28.358 E.00233
G1 X72.071 Y28.929 F30000
; LINE_WIDTH: 0.547599
G1 F12483.19
G1 X71.844 Y28.621 E.01575
; LINE_WIDTH: 0.55495
G1 F12303.978
G1 X71.681 Y28.608 E.00682
; LINE_WIDTH: 0.528099
G1 F12984.903
G1 X71.509 Y28.594 E.00683
; LINE_WIDTH: 0.493999
G1 F13966.508
G1 X71.167 Y28.574 E.01257
; LINE_WIDTH: 0.446822
G1 F14153
G1 X70.156 Y28.554 E.03331
G1 X69.467 Y28.574 E.02266
; LINE_WIDTH: 0.495081
G1 F13933.094
G1 X69.125 Y28.595 E.01263
; LINE_WIDTH: 0.528875
G1 F12964.164
G1 X68.962 Y28.608 E.00647
; LINE_WIDTH: 0.549794
G1 F12429.134
G1 X68.799 Y28.621 E.00674
G1 X68.572 Y28.929 E.01581
G1 X65.071 Y28.586 F30000
; LINE_WIDTH: 0.112318
G1 F14153
G1 X64.976 Y28.515 E.00067
; LINE_WIDTH: 0.150633
G1 X64.757 Y28.358 E.00236
G1 X62.99 Y28.38 F30000
; LINE_WIDTH: 0.12886
G1 F14153
G2 X62.63 Y28.455 I1.433 J7.879 E.00258
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.170427
G1 F14153
G1 X62.848 Y28.358 E.00233
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.138818
G1 F14153
G1 X62.578 Y28.568 E.00092
; LINE_WIDTH: 0.112327
G1 X62.487 Y28.643 E.00067
G1 X61.532 Y29.575 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F14153
G1 X61.781 Y29.118 E.01599
G1 X62.093 Y28.783 E.01408
G1 X62.002 Y28.665 E.00457
G1 X62.023 Y28.548 E.00368
G1 X60.932 Y28.548 E.03354
G1 X60.889 Y28.875 E.01016
G1 X61.391 Y29.325 E.02072
G1 X61.503 Y29.523 E.00697
G1 X61.506 Y28.872 F30000
; LINE_WIDTH: 0.38976
G1 F14153
G1 X61.441 Y28.91 E.00212
G1 X61.491 Y28.939 E.00165
G1 X60.528 Y28.612 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.473567
G1 F14153
G2 X60.042 Y28.558 I-.779 J4.852 E.01717
; LINE_WIDTH: 0.432211
G1 X59.853 Y28.553 E.00598
G2 X58.016 Y28.553 I-.924 J71.999 E.05828
; LINE_WIDTH: 0.448395
G1 X57.935 Y28.57 E.00272
; LINE_WIDTH: 0.470635
G1 X57.855 Y28.586 E.00287
G1 X57.822 Y28.747 E.00573
; LINE_WIDTH: 0.43172
G1 X57.822 Y31.747 E.09505
; WIPE_START
G1 F15000
G1 X57.822 Y29.747 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X61.627 Y31.471 Z6.2 F30000
G1 Z5.8
G1 E.8 F1800
; LINE_WIDTH: 0.146547
G1 F14153
G1 X61.759 Y31.662 E.00196
; LINE_WIDTH: 0.112308
G1 X61.828 Y31.758 E.00067
G1 X64.114 Y32.974 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14153
G2 X65.551 Y32.283 I-.232 J-2.321 E.05399
G1 X66.573 Y33.304 E.04793
G1 X66.372 Y33.603 E.01193
G1 X66.096 Y33.603 E.00916
G1 X66.871 Y32.827 E.03637
G1 X66.871 Y31.199 E.05401
G1 X67.188 Y33.379 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114288
G1 F14153
G1 X67.016 Y33.494 E.0012
G1 X66.764 Y33.747 F30000
; LINE_WIDTH: 0.114403
G1 F14153
G1 X66.65 Y33.915 E.00118
; WIPE_START
G1 F15000
G1 X66.764 Y33.747 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.198 Y35.303 Z6.2 F30000
G1 Z5.8
G1 E.8 F1800
; LINE_WIDTH: 0.547503
G1 F12485.577
G1 X61.89 Y35.531 E.01574
; LINE_WIDTH: 0.554955
G1 F12303.852
G1 X61.877 Y35.694 E.00682
; LINE_WIDTH: 0.528101
G1 F12984.862
G1 X61.863 Y35.866 E.00683
; LINE_WIDTH: 0.493999
G1 F13966.508
G1 X61.843 Y36.207 E.01257
; LINE_WIDTH: 0.446822
G1 F14153
G1 X61.822 Y37.219 E.03331
G1 X61.843 Y37.907 E.02266
; LINE_WIDTH: 0.495081
G1 F13933.094
G1 X61.864 Y38.249 E.01263
; LINE_WIDTH: 0.528875
G1 F12964.164
G1 X61.877 Y38.412 E.00647
; LINE_WIDTH: 0.549808
G1 F12428.785
G1 X61.89 Y38.575 E.00675
G1 X62.198 Y38.802 E.01581
; WIPE_START
G1 X61.89 Y38.575 E-.53268
G1 X61.877 Y38.412 E-.22732
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y42.358 Z6.2 F30000
G1 Z5.8
G1 E.8 F1800
; LINE_WIDTH: 0.43172
G1 F14153
G1 X57.822 Y45.358 E.09505
; WIPE_START
G1 F15000
G1 X57.822 Y43.358 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X65.453 Y43.452 Z6.2 F30000
G1 X82.975 Y43.668 Z6.2
G1 Z5.8
G1 E.8 F1800
; LINE_WIDTH: 0.431024
G1 F14153
G1 X82.82 Y43.553 E.0061
G1 X82.822 Y40.747 E.08872
G1 X82.871 Y38.227 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14153
G1 X82.871 Y39.855 E.05401
G1 X82.327 Y40.399 E.02552
G1 X82.259 Y40.399 E.00227
G3 X82.124 Y40.603 I-.17 J.034 E.00899
G1 X81.547 Y40.603 E.01913
G1 X78.736 Y37.792 E.13186
G2 X78.738 Y36.312 I-9.818 J-.751 E.04912
G1 X81.547 Y33.503 E.13178
G1 X82.124 Y33.503 E.01913
G3 X82.26 Y33.707 I-.034 J.17 E.00902
G1 X82.327 Y33.707 E.00224
G1 X82.871 Y34.251 E.02551
G1 X82.871 Y35.879 E.05401
G1 X82.822 Y33.358 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.428321
G1 F14153
G1 X82.823 Y30.551 E.08817
G3 X82.989 Y30.459 I.348 J.433 E.00601
; CHANGE_LAYER
; Z_HEIGHT: 6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X82.823 Y30.551 E-.07232
G1 X82.822 Y32.361 E-.68768
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 30/40
; update layer progress
M73 L30
M991 S0 P29 ;notify layer change
G17
G3 Z6.2 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X70.905 Y41.617
G1 Z6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14017
G1 X70.886 Y41.617 E.00066
G3 X70.133 Y32.454 I-.563 J-4.566 E.49189
G3 X70.632 Y32.461 I.174 J5.775 E.01657
G3 X71.38 Y41.529 I-.31 J4.59 E.43377
G1 X70.964 Y41.606 E.01403
G1 X70.857 Y41.228 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.837 Y41.228 E.00059
G3 X70.149 Y32.846 I-.516 J-4.177 E.41684
G3 X70.608 Y32.853 I.158 J5.297 E.0141
G3 X71.29 Y41.147 I-.286 J4.199 E.36746
G1 X70.916 Y41.217 E.01169
; WIPE_START
M204 S10000
G1 X70.837 Y41.228 E-.03007
G1 X70.379 Y41.263 E-.17466
G1 X70.091 Y41.255 E-.10965
G1 X69.691 Y41.216 E-.15248
G1 X69.241 Y41.122 E-.17476
G1 X68.945 Y41.026 E-.11839
; WIPE_END
G1 E-.04 F1800
G1 X67.843 Y33.473 Z6.4 F30000
G1 X67.267 Y29.532 Z6.4
G1 Z6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14017
G1 X68.24 Y29.224 E.03383
G3 X70.16 Y28.952 I2.225 J8.804 E.06444
G3 X73.424 Y29.547 I.103 J8.692 E.11074
G1 X73.424 Y33.113 E.11828
G1 X72.349 Y32.595 E.03956
G2 X68.439 Y32.532 I-2.028 J4.537 E.13334
G2 X67.22 Y33.113 I5.866 J13.902 E.04481
G1 X67.22 Y29.557 E.11795
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.813 J7.837 E.08027
G3 X73.032 Y29.83 I.131 J7.915 E.08977
G1 X73.032 Y32.488 E.08168
G2 X71.845 Y31.987 I-3.667 J7.025 E.03963
G2 X67.612 Y32.488 I-1.518 J5.308 E.13448
G1 X67.612 Y29.89 E.07983
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.29778
G1 X68.942 Y29.467 E-.23428
G1 X69.536 Y29.384 E-.22794
; WIPE_END
G1 E-.04 F1800
G1 X65.376 Y31.966 Z6.4 F30000
G1 Z6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14017
G1 X65.36 Y31.993 E.00103
G3 X63.723 Y28.454 I-1.53 J-1.44 E.27224
G3 X64.054 Y28.463 I.114 J1.872 E.011
G3 X65.591 Y31.7 I-.223 J2.089 E.14233
G1 X65.413 Y31.919 E.00936
G1 X65.158 Y31.61 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.074 Y31.724 E.00437
G3 X63.745 Y28.846 I-1.244 J-1.172 E.20519
G3 X64.01 Y28.853 I.09 J1.501 E.00817
G3 X65.261 Y31.486 I-.181 J1.699 E.10727
G1 X65.196 Y31.564 E.00311
; WIPE_START
M204 S10000
G1 X65.074 Y31.724 E-.07676
G1 X64.845 Y31.923 E-.11502
G1 X64.588 Y32.082 E-.11489
G1 X64.307 Y32.193 E-.11488
G1 X64.012 Y32.252 E-.11414
G1 X63.708 Y32.259 E-.11562
G1 X63.426 Y32.215 E-.10869
; WIPE_END
G1 E-.04 F1800
G1 X62.823 Y39.824 Z6.4 F30000
G1 X62.8 Y40.107 Z6.4
G1 Z6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14017
G1 X62.492 Y39.135 E.03384
G3 X62.299 Y38.183 I9.255 J-2.376 E.03223
G3 X62.816 Y33.951 I8.624 J-1.094 E.1429
G1 X66.381 Y33.951 E.11828
G1 X65.864 Y35.025 E.03955
G2 X65.777 Y38.878 I4.52 J2.03 E.13134
G2 X66.381 Y40.155 I14.548 J-6.108 E.04687
G1 X62.825 Y40.155 E.11795
G1 X63.099 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.317 J-2.71 E.17009
G1 X65.757 Y34.343 E.08168
G2 X65.255 Y35.53 I6.824 J3.582 E.03966
G2 X65.757 Y39.763 I5.308 J1.517 E.13446
G1 X63.159 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X62.871 Y39.034 E-.29778
G1 X62.736 Y38.433 E-.23429
G1 X62.652 Y37.839 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X65.921 Y43.614 Z6.4 F30000
G1 Z6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14017
G1 X65.93 Y43.646 E.00112
G3 X63.723 Y41.454 I-2.099 J-.094 E.32177
G3 X64.054 Y41.463 I.114 J1.872 E.011
G3 X65.913 Y43.274 I-.223 J2.089 E.09279
G1 X65.919 Y43.554 E.00929
G1 X65.523 Y43.476 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.537 Y43.629 E.00472
G3 X63.745 Y41.846 I-1.707 J-.076 E.24252
G3 X64.01 Y41.853 I.09 J1.501 E.00817
G3 X65.523 Y43.326 I-.181 J1.699 E.06993
G1 X65.523 Y43.416 E.00277
; WIPE_START
M204 S10000
G1 X65.537 Y43.629 E-.08115
G1 X65.517 Y43.779 E-.0577
G1 X65.49 Y43.928 E-.05747
G1 X65.399 Y44.214 E-.11416
G1 X65.257 Y44.483 E-.11556
G1 X65.07 Y44.721 E-.11489
G1 X64.845 Y44.923 E-.11487
G1 X64.612 Y45.067 E-.10421
; WIPE_END
G1 E-.04 F1800
G1 X72.163 Y43.959 Z6.4 F30000
G1 X74.722 Y43.583 Z6.4
G1 Z6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14017
G1 X74.729 Y43.553 E.00103
G3 X76.723 Y41.454 I2.101 J0 E.10592
G3 X77.054 Y41.463 I.114 J1.872 E.011
G3 X74.762 Y43.921 I-.223 J2.089 E.30875
G1 X74.729 Y43.643 E.00931
G1 X75.112 Y43.549 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.147 Y43.253 E.00914
G3 X76.745 Y41.846 I1.683 J.299 E.07065
G3 X77.01 Y41.853 I.09 J1.501 E.00817
G3 X75.121 Y43.603 I-.181 J1.699 E.24034
; WIPE_START
M204 S10000
G1 X75.147 Y43.253 E-.13329
G1 X75.171 Y43.104 E-.05745
G1 X75.262 Y42.855 E-.10091
G1 X75.429 Y42.56 E-.12875
G1 X75.626 Y42.33 E-.11486
G1 X75.86 Y42.139 E-.11489
G1 X76.112 Y41.998 E-.10984
; WIPE_END
G1 E-.04 F1800
G1 X68.528 Y41.141 Z6.4 F30000
G1 X67.22 Y40.993 Z6.4
G1 Z6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14017
G1 X68.294 Y41.511 E.03956
G2 X72.405 Y41.484 I2.027 J-4.466 E.14074
G1 X73.424 Y40.993 E.0375
G1 X73.424 Y44.559 E.11828
G3 X71.452 Y45.076 I-3.395 J-8.931 E.06775
G3 X67.22 Y44.559 I-1.094 J-8.623 E.1429
G1 X67.22 Y41.053 E.11629
G1 X67.612 Y41.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X68.131 Y41.868 E.01773
G2 X72.57 Y41.84 I2.189 J-4.824 E.14072
G1 X73.032 Y41.617 E.01576
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.317 E.17009
G1 X67.612 Y41.677 E.07983
; WIPE_START
M204 S10000
G1 X68.131 Y41.868 E-.21033
G1 X68.799 Y42.119 E-.27108
G1 X69.258 Y42.235 E-.17995
G1 X69.515 Y42.276 E-.09865
; WIPE_END
G1 E-.04 F1800
G1 X74.262 Y40.155 Z6.4 F30000
G1 Z6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14017
G1 X74.78 Y39.081 E.03955
G2 X74.842 Y35.17 I-4.536 J-2.028 E.13335
G2 X74.262 Y33.951 I-13.91 J5.869 E.04481
G1 X77.828 Y33.951 E.11828
G3 X78.345 Y35.923 I-8.931 J3.395 E.06775
G3 X77.827 Y40.155 I-8.623 J1.094 E.1429
G1 X74.322 Y40.155 E.11629
G1 X74.886 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X75.388 Y38.576 I-7.039 J-3.673 E.03963
G2 X74.886 Y34.343 I-5.308 J-1.518 E.13448
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.317 J2.71 E.17009
G1 X74.946 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X75.205 Y39.083 E-.27631
G1 X75.388 Y38.576 E-.20486
G1 X75.546 Y37.882 E-.2707
G1 X75.549 Y37.86 E-.00814
; WIPE_END
G1 E-.04 F1800
G1 X78.769 Y30.94 Z6.4 F30000
G1 X78.921 Y30.614 Z6.4
G1 Z6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14017
G1 X78.93 Y30.646 E.00112
G3 X76.723 Y28.454 I-2.099 J-.094 E.32177
G3 X77.054 Y28.463 I.114 J1.872 E.011
G3 X78.913 Y30.274 I-.223 J2.089 E.09279
G1 X78.919 Y30.554 E.00929
G1 X78.527 Y30.548 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.537 Y30.629 E.00251
G3 X76.745 Y28.846 I-1.707 J-.076 E.24252
G3 X77.01 Y28.853 I.09 J1.501 E.00817
G3 X78.523 Y30.326 I-.181 J1.699 E.06993
G1 X78.526 Y30.488 E.00498
; WIPE_START
M204 S10000
G1 X78.537 Y30.629 E-.05382
G1 X78.517 Y30.779 E-.0577
G1 X78.49 Y30.928 E-.05747
G1 X78.399 Y31.214 E-.11415
G1 X78.257 Y31.483 E-.11556
G1 X78.07 Y31.721 E-.11489
G1 X77.845 Y31.923 E-.11486
G1 X77.588 Y32.082 E-.11489
G1 X77.547 Y32.098 E-.01666
; WIPE_END
G1 E-.04 F1800
G1 X71.223 Y36.37 Z6.4 F30000
G1 X58.22 Y45.155 Z6.4
G1 Z6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F14017
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.019 J-1.606 E.08238
G1 X61.424 Y30.537 E.43229
G2 X59.837 Y28.951 I-1.606 J.019 E.08238
G1 X58.22 Y28.951 E.05367
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12592
G1 X77.892 Y28.158 E.67896
G3 X79.22 Y29.564 I-.079 J1.405 E.07074
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.944 Y30.175 I.191 J1.791 E.01734
G3 X83.22 Y30.569 I-.131 J.384 E.01705
G1 X83.22 Y43.537 E.43018
G3 X82.806 Y43.951 I-.402 J.012 E.02175
G1 X82.424 Y43.951 E.01267
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.11911
G3 X77.81 Y45.951 I-1.401 J.008 E.07356
G1 X57.424 Y45.951 E.67626
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.009 J-1.213 E.05802
G1 X61.032 Y30.547 E.39979
G2 X59.827 Y29.343 I-1.213 J.009 E.05802
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X77.918 Y27.767 E.64178
G3 X79.612 Y29.557 I-.108 J1.798 E.08339
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.904 Y29.767 I.392 J8.337 E.02682
G3 X83.612 Y30.558 I-.096 J.798 E.03562
G1 X83.612 Y43.547 E.39911
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.0985
G3 X77.817 Y46.343 I-1.793 J.001 E.08661
G1 X57.032 Y46.343 E.63869
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46247
G1 X60.102 Y44.729 E-.10523
G1 X60.314 Y44.659 E-.08486
G1 X60.533 Y44.532 E-.09614
G1 X60.556 Y44.513 E-.01131
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z6.4 F30000
G1 Z6
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.470633
G1 F14017
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432151
G2 X59.853 Y45.553 I.913 J-72.069 E.05827
G1 X60.03 Y45.548 E.0056
; LINE_WIDTH: 0.475484
G2 X60.271 Y45.527 I-.21 J-3.845 E.00855
G1 X60.528 Y45.494 E.00912
G1 X61.677 Y44.796 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F14017
G1 X61.55 Y44.849 E.00421
G1 X61.385 Y44.76 E.00578
G1 X61.141 Y45.048 E.01161
G1 X60.887 Y45.221 E.00943
G1 X60.932 Y45.559 E.01048
G1 X62.02 Y45.559 E.03343
G1 X61.996 Y45.432 E.00396
G3 X62.089 Y45.318 I.443 J.266 E.00452
G1 X61.781 Y44.987 E.01391
M73 P82 R2
G1 X61.705 Y44.849 E.00482
G1 X61.469 Y44.347 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114694
G1 F14017
G1 X61.558 Y44.199 E.00101
G1 X61.564 Y44.102 E.00057
G1 X61.647 Y42.719 F30000
; LINE_WIDTH: 0.143031
G1 F14017
G3 X61.744 Y42.464 I.411 J.01 E.00228
; LINE_WIDTH: 0.113813
G1 X61.804 Y42.379 E.0006
; LINE_WIDTH: 0.0977675
G1 X61.827 Y42.348 E.00017
G1 X64.116 Y41.12 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14017
G3 X65.553 Y41.821 I-.355 J2.552 E.05392
G1 X66.573 Y40.801 E.04784
G1 X66.372 Y40.503 E.01193
G1 X66.096 Y40.503 E.00915
G1 X66.871 Y41.279 E.03637
G1 X66.871 Y42.907 E.05401
G1 X67.188 Y40.726 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114246
G1 F14017
G1 X67.016 Y40.612 E.0012
G1 X66.763 Y40.358 F30000
; LINE_WIDTH: 0.114464
G1 F14017
G1 X66.65 Y40.19 E.00118
; WIPE_START
G1 F15000
G1 X66.763 Y40.358 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.198 Y38.802 Z6.4 F30000
G1 Z6
G1 E.8 F1800
; LINE_WIDTH: 0.549794
G1 F12429.134
G1 X61.89 Y38.575 E.01581
G1 X61.877 Y38.412 E.00674
; LINE_WIDTH: 0.528875
G1 F12964.164
G1 X61.864 Y38.249 E.00647
; LINE_WIDTH: 0.495081
G1 F13933.092
G1 X61.843 Y37.907 E.01263
; LINE_WIDTH: 0.446822
G1 F14017
G1 X61.822 Y37.219 E.02266
G1 X61.843 Y36.207 E.03331
; LINE_WIDTH: 0.494009
G1 F13966.218
G1 X61.863 Y35.866 E.01257
; LINE_WIDTH: 0.528116
G1 F12984.44
G1 X61.877 Y35.694 E.00683
; LINE_WIDTH: 0.554958
G1 F12303.794
G1 X61.89 Y35.531 E.00681
; LINE_WIDTH: 0.547616
G1 F12482.763
G1 X62.198 Y35.303 E.01574
G1 X61.828 Y31.758 F30000
; LINE_WIDTH: 0.112309
G1 F14017
G1 X61.758 Y31.662 E.00067
; LINE_WIDTH: 0.146552
G1 X61.627 Y31.471 E.00196
G1 X61.531 Y29.572 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F14017
G1 X61.779 Y29.121 E.01582
G1 X62.093 Y28.783 E.01419
G1 X61.998 Y28.663 E.00471
G1 X62.015 Y28.548 E.00357
G1 X60.932 Y28.548 E.0333
G1 X60.889 Y28.875 E.01016
G3 X61.428 Y29.375 I-2.227 J2.948 E.02264
G1 X61.504 Y29.519 E.005
G1 X61.506 Y28.872 F30000
; LINE_WIDTH: 0.38988
G1 F14017
G1 X61.441 Y28.91 E.00212
G1 X61.491 Y28.939 E.00165
G1 X60.528 Y28.612 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.473578
G1 F14017
G2 X60.042 Y28.558 I-.779 J4.851 E.01717
; LINE_WIDTH: 0.432211
G1 X59.853 Y28.553 E.00598
G2 X58.016 Y28.553 I-.924 J71.998 E.05828
; LINE_WIDTH: 0.448395
G1 X57.935 Y28.57 E.00272
; LINE_WIDTH: 0.470635
G1 X57.855 Y28.586 E.00287
G1 X57.822 Y28.747 E.00573
; LINE_WIDTH: 0.43172
G1 X57.822 Y31.747 E.09505
; WIPE_START
G1 F15000
G1 X57.822 Y29.747 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.486 Y28.643 Z6.4 F30000
G1 Z6
G1 E.8 F1800
; LINE_WIDTH: 0.11228
G1 F14017
G1 X62.578 Y28.568 E.00067
; LINE_WIDTH: 0.138802
G1 X62.669 Y28.493 E.00092
; LINE_WIDTH: 0.170436
G1 X62.848 Y28.358 E.00233
G1 X62.99 Y28.38 F30000
; LINE_WIDTH: 0.128851
G1 F14017
G2 X62.63 Y28.455 I1.431 J7.868 E.00258
G1 X64.757 Y28.358 F30000
; LINE_WIDTH: 0.150624
G1 F14017
G1 X64.977 Y28.515 E.00236
; LINE_WIDTH: 0.112327
G1 X65.071 Y28.586 E.00067
G1 X66.871 Y31.199 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14017
G1 X66.871 Y32.827 E.05401
G1 X66.096 Y33.603 E.03637
G1 X66.372 Y33.603 E.00916
G1 X66.573 Y33.304 E.01193
G1 X65.551 Y32.283 E.04793
G3 X64.115 Y32.975 I-1.676 J-1.64 E.05399
G1 X66.65 Y33.915 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114404
G1 F14017
G1 X66.764 Y33.747 E.00118
G1 X67.016 Y33.494 F30000
; LINE_WIDTH: 0.114273
G1 F14017
G1 X67.188 Y33.379 E.0012
; WIPE_START
G1 F15000
G1 X67.016 Y33.494 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.572 Y28.929 Z6.4 F30000
G1 Z6
G1 E.8 F1800
; LINE_WIDTH: 0.549739
G1 F12430.471
G1 X68.799 Y28.621 E.01581
G1 X68.962 Y28.608 E.00675
; LINE_WIDTH: 0.52888
G1 F12964.03
G1 X69.125 Y28.595 E.00647
; LINE_WIDTH: 0.495091
G1 F13932.78
G1 X69.467 Y28.574 E.01263
; LINE_WIDTH: 0.446822
G1 F14017
G1 X70.156 Y28.554 E.02266
G1 X71.167 Y28.574 E.03331
; LINE_WIDTH: 0.494009
G1 F13966.218
G1 X71.509 Y28.594 E.01257
; LINE_WIDTH: 0.528116
G1 F12984.44
G1 X71.681 Y28.608 E.00683
; LINE_WIDTH: 0.554957
G1 F12303.806
G1 X71.844 Y28.621 E.00681
; LINE_WIDTH: 0.547729
G1 F12479.974
G1 X72.071 Y28.929 E.01574
G1 X75.486 Y28.643 F30000
; LINE_WIDTH: 0.11228
G1 F14017
G1 X75.578 Y28.568 E.00067
; LINE_WIDTH: 0.138802
G1 X75.669 Y28.493 E.00092
; LINE_WIDTH: 0.170436
G1 X75.848 Y28.358 E.00233
G1 X75.99 Y28.38 F30000
; LINE_WIDTH: 0.128852
G1 F14017
G2 X75.63 Y28.455 I1.433 J7.876 E.00258
G1 X77.661 Y28.371 F30000
; LINE_WIDTH: 0.178388
G1 F14017
G3 X78.577 Y28.629 I-5.686 J21.919 E.01051
G1 X78.586 Y28.844 F30000
; LINE_WIDTH: 0.334874
G1 F14017
G2 X78.277 Y28.595 I-1.101 J1.052 E.00946
; LINE_WIDTH: 0.293127
G2 X78.139 Y28.523 I-1.038 J1.804 E.00317
; LINE_WIDTH: 0.241229
G1 X78.085 Y28.498 E.00097
G2 X77.704 Y28.359 I-2.05 J5.027 E.00655
G1 X78.586 Y28.844 F30000
; LINE_WIDTH: 0.327379
G1 F14017
G3 X78.815 Y29.163 I-1.105 J1.036 E.00913
; LINE_WIDTH: 0.272531
G1 X78.884 Y29.31 E.00305
; LINE_WIDTH: 0.236113
G1 X78.914 Y29.388 E.00131
; LINE_WIDTH: 0.197182
G1 X79.009 Y29.717 E.0043
G1 X78.994 Y29.719 F30000
; LINE_WIDTH: 0.112338
G1 F14017
G2 X78.825 Y28.908 I-18.532 J3.425 E.00469
G1 X78.994 Y31.386 F30000
; LINE_WIDTH: 0.109351
G1 F14017
G3 X78.931 Y31.712 I-6.42 J-1.053 E.0018
G1 X78.907 Y31.66 F30000
; LINE_WIDTH: 0.16505
G1 F14017
G1 X79.016 Y31.507 E.00187
G1 X78.907 Y31.66 F30000
; LINE_WIDTH: 0.13876
G1 F14017
G1 X78.834 Y31.752 E.00092
; LINE_WIDTH: 0.112262
G1 X78.761 Y31.845 E.00067
G1 X76.176 Y33.603 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14017
G1 X74.547 Y33.603 E.05401
G1 X73.772 Y32.827 E.03637
G1 X73.772 Y33.104 E.00918
G1 X74.071 Y33.304 E.01193
G1 X75.089 Y32.285 E.04777
G3 X74.395 Y30.847 I1.792 J-1.751 E.05392
G1 X73.455 Y33.38 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114307
G1 F14017
G1 X73.627 Y33.495 E.0012
G1 X73.808 Y33.747 F30000
; LINE_WIDTH: 0.12048
G1 F14017
G1 X73.91 Y33.791 E.0007
G1 X73.996 Y33.921 E.00098
; WIPE_START
G1 F15000
G1 X73.91 Y33.791 E-.44329
G1 X73.808 Y33.747 E-.31671
; WIPE_END
G1 E-.04 F1800
G1 X73.995 Y40.185 Z6.4 F30000
G1 Z6
G1 E.8 F1800
; LINE_WIDTH: 0.120422
G1 F14017
G1 X73.91 Y40.315 E.00098
G1 X73.81 Y40.358 E.00069
G1 X73.627 Y40.61 F30000
; LINE_WIDTH: 0.114569
G1 F14017
G1 X73.456 Y40.725 E.0012
G1 X74.395 Y43.259 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14017
G3 X75.089 Y41.82 I2.474 J.306 E.05393
G1 X74.07 Y40.801 E.04781
G1 X73.772 Y41.002 E.01191
G1 X73.772 Y41.279 E.00919
G1 X74.547 Y40.503 E.03637
G1 X76.176 Y40.503 E.05401
G1 X78.762 Y42.261 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.110722
G1 F14017
G1 X78.835 Y42.354 E.00065
; LINE_WIDTH: 0.138313
G1 X78.907 Y42.446 E.00092
; LINE_WIDTH: 0.165058
G1 X79.016 Y42.599 E.00186
G1 X78.994 Y42.719 F30000
; LINE_WIDTH: 0.112264
G1 F14017
G2 X78.929 Y42.391 I-7.005 J1.215 E.00189
G1 X78.994 Y44.386 F30000
; LINE_WIDTH: 0.109213
G1 F14017
G3 X78.832 Y45.184 I-15.203 J-2.66 E.0044
G1 X78.744 Y45.064 F30000
; LINE_WIDTH: 0.299028
G1 F14017
G2 X78.851 Y44.874 I-2.624 J-1.606 E.00455
G1 X78.855 Y44.865 E.00021
; LINE_WIDTH: 0.247676
G2 X78.914 Y44.717 I-1.959 J-.86 E.00266
; LINE_WIDTH: 0.197151
G1 X79.01 Y44.389 E.0043
G1 X78.744 Y45.064 F30000
; LINE_WIDTH: 0.334932
G1 F14017
G3 X78.277 Y45.511 I-1.258 J-.848 E.0155
; LINE_WIDTH: 0.293137
G3 X78.139 Y45.583 I-1.042 J-1.812 E.00317
; LINE_WIDTH: 0.260939
G1 X78.064 Y45.616 E.00146
; LINE_WIDTH: 0.235884
G1 X77.705 Y45.747 E.00601
G1 X77.66 Y45.731 F30000
; LINE_WIDTH: 0.183494
G1 F14017
G2 X78.551 Y45.497 I-5.084 J-21.176 E.01056
G1 X75.99 Y45.725 F30000
; LINE_WIDTH: 0.116719
G1 F14017
G3 X75.63 Y45.652 I1.857 J-9.993 E.00221
G1 X75.675 Y45.618 F30000
; LINE_WIDTH: 0.17201
G1 F14017
G1 X75.851 Y45.747 E.00229
G1 X75.675 Y45.618 F30000
; LINE_WIDTH: 0.140063
G1 F14017
G1 X75.592 Y45.551 E.00084
; LINE_WIDTH: 0.108516
G1 X75.487 Y45.462 E.00074
G1 X72.071 Y45.176 F30000
; LINE_WIDTH: 0.547652
G1 F12481.89
G1 X71.844 Y45.485 E.01576
; LINE_WIDTH: 0.554959
G1 F12303.768
G1 X71.681 Y45.498 E.00681
; LINE_WIDTH: 0.528125
G1 F12984.206
G1 X71.509 Y45.511 E.00683
; LINE_WIDTH: 0.493996
G1 F13966.607
G1 X71.167 Y45.532 E.01257
; LINE_WIDTH: 0.446822
G1 F14017
G1 X70.156 Y45.552 E.03331
G1 X69.467 Y45.531 E.02266
; LINE_WIDTH: 0.495094
G1 F13932.69
G1 X69.125 Y45.511 E.01263
; LINE_WIDTH: 0.528869
G1 F12964.326
G1 X68.962 Y45.498 E.00647
; LINE_WIDTH: 0.549863
G1 F12427.433
G1 X68.799 Y45.485 E.00675
G1 X68.572 Y45.177 E.01582
G1 X65.071 Y45.52 F30000
; LINE_WIDTH: 0.112273
G1 F14017
G1 X64.976 Y45.591 E.00067
; LINE_WIDTH: 0.150573
G1 X64.757 Y45.747 E.00236
G1 X62.99 Y45.725 F30000
; LINE_WIDTH: 0.116718
G1 F14017
G3 X62.63 Y45.652 I1.854 J-9.977 E.00221
G1 X62.675 Y45.618 F30000
; LINE_WIDTH: 0.17201
G1 F14017
G1 X62.851 Y45.747 E.00229
G1 X62.675 Y45.618 F30000
; LINE_WIDTH: 0.140063
G1 F14017
G1 X62.592 Y45.551 E.00084
; LINE_WIDTH: 0.108517
G1 X62.487 Y45.462 E.00074
G1 X57.822 Y45.358 F30000
; LINE_WIDTH: 0.43172
G1 F14017
G1 X57.822 Y42.358 E.09505
; WIPE_START
G1 F15000
G1 X57.822 Y44.358 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X65.45 Y44.112 Z6.4 F30000
G1 X82.82 Y43.552 Z6.4
G1 Z6
G1 E.8 F1800
; LINE_WIDTH: 0.431707
G1 F14017
G1 X82.822 Y40.747 E.08885
G1 X82.82 Y43.552 F30000
; LINE_WIDTH: 0.408844
G1 F14017
G1 X82.899 Y43.609 E.00289
; LINE_WIDTH: 0.369503
G1 X82.977 Y43.666 E.00258
G1 X82.871 Y35.879 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F14017
G1 X82.871 Y34.251 E.05401
G1 X82.327 Y33.707 E.02551
G1 X82.258 Y33.707 E.00229
G2 X82.124 Y33.503 I-.169 J-.034 E.00899
G1 X81.547 Y33.503 E.01913
G1 X78.738 Y36.312 E.13178
G3 X78.736 Y37.792 I-9.821 J.728 E.04912
G1 X81.547 Y40.603 E.13186
G1 X82.124 Y40.603 E.01913
G2 X82.258 Y40.399 I-.035 J-.169 E.00897
G1 X82.327 Y40.399 E.00231
G1 X82.871 Y39.855 E.02552
G1 X82.871 Y38.227 E.05401
G1 X82.822 Y33.358 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.429873
G1 F14017
G1 X82.82 Y30.555 E.08839
G1 X82.92 Y30.388 E.00611
; CHANGE_LAYER
; Z_HEIGHT: 6.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X82.82 Y30.555 E-.07367
G1 X82.821 Y32.361 E-.68633
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 31/40
; update layer progress
M73 L31
M991 S0 P30 ;notify layer change
G17
G3 Z6.4 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X70.867 Y41.622
G1 Z6.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13870
G1 X70.384 Y41.653 E.01604
G3 X70.133 Y32.454 I-.062 J-4.601 E.4753
G3 X70.632 Y32.461 I.176 J5.65 E.01658
G3 X70.926 Y41.614 I-.31 J4.591 E.44914
G1 X70.872 Y41.226 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.839 Y41.23 E.00104
G3 X70.149 Y32.846 I-.517 J-4.177 E.41695
G3 X70.608 Y32.853 I.159 J5.188 E.0141
G3 X71.117 Y41.186 I-.286 J4.2 E.37296
G1 X70.931 Y41.216 E.00578
; WIPE_START
M204 S10000
G1 X70.839 Y41.23 E-.03561
G1 X70.379 Y41.263 E-.1751
G1 X70.149 Y41.259 E-.08742
G1 X69.691 Y41.216 E-.17472
G1 X69.241 Y41.122 E-.17471
G1 X68.96 Y41.031 E-.11244
; WIPE_END
G1 E-.04 F1800
G1 X67.848 Y33.479 Z6.6 F30000
G1 X67.267 Y29.532 Z6.6
G1 Z6.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13870
G1 X68.24 Y29.224 E.03383
G3 X70.16 Y28.952 I2.225 J8.803 E.06444
G3 X73.424 Y29.547 I.103 J8.691 E.11074
G1 X73.424 Y33.113 E.11828
G1 X72.349 Y32.595 E.03957
G2 X68.291 Y32.596 I-2.028 J4.472 E.13878
G1 X67.22 Y33.113 E.03946
G1 X67.22 Y29.557 E.11796
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.813 J7.835 E.08027
G3 X73.032 Y29.83 I.131 J7.915 E.08977
G1 X73.032 Y32.488 E.08168
G2 X71.846 Y31.987 I-3.666 J7.022 E.03961
G2 X67.612 Y32.488 I-1.519 J5.307 E.1345
G1 X67.612 Y29.89 E.07983
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.29779
G1 X68.942 Y29.467 E-.23429
G1 X69.536 Y29.384 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X65.376 Y31.966 Z6.6 F30000
G1 Z6.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13870
G1 X65.36 Y31.992 E.00103
G3 X63.719 Y28.454 I-1.53 J-1.44 E.27216
G3 X64.054 Y28.463 I.117 J1.892 E.01113
G3 X65.59 Y31.7 I-.224 J2.089 E.14231
G1 X65.413 Y31.919 E.00935
G1 X65.154 Y31.615 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.073 Y31.724 E.00418
G3 X63.741 Y28.846 I-1.244 J-1.172 E.20512
G3 X64.01 Y28.853 I.093 J1.52 E.00828
G3 X65.261 Y31.486 I-.181 J1.699 E.10724
G1 X65.192 Y31.568 E.00329
; WIPE_START
M204 S10000
G1 X65.073 Y31.724 E-.07444
G1 X64.845 Y31.923 E-.11507
G1 X64.588 Y32.082 E-.11483
G1 X64.307 Y32.193 E-.11488
G1 X64.012 Y32.253 E-.11419
G1 X63.708 Y32.259 E-.11557
G1 X63.419 Y32.214 E-.11102
; WIPE_END
G1 E-.04 F1800
G1 X62.823 Y39.823 Z6.6 F30000
G1 X62.801 Y40.107 Z6.6
G1 Z6.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13870
G1 X62.492 Y39.135 E.03384
G3 X62.299 Y38.183 I9.251 J-2.375 E.03223
G3 X62.816 Y33.951 I8.629 J-1.094 E.14289
G1 X66.381 Y33.951 E.11828
G1 X65.864 Y35.025 E.03954
G2 X65.865 Y39.083 I4.471 J2.028 E.1388
G1 X66.381 Y40.155 E.03947
G1 X62.826 Y40.155 E.11795
G1 X63.099 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.316 J-2.71 E.17009
G1 X65.757 Y34.343 E.08168
G2 X65.256 Y35.53 I7.037 J3.672 E.03963
G2 X65.757 Y39.763 I5.308 J1.518 E.13448
G1 X63.159 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X62.871 Y39.034 E-.29779
G1 X62.736 Y38.433 E-.23429
G1 X62.652 Y37.839 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X65.914 Y43.46 Z6.6 F30000
G1 Z6.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13870
G1 X65.929 Y43.646 E.00619
G3 X63.719 Y41.454 I-2.099 J-.094 E.32167
G3 X64.054 Y41.463 I.117 J1.892 E.01113
G3 X65.913 Y43.274 I-.224 J2.089 E.09278
G1 X65.914 Y43.4 E.0042
G1 X65.528 Y43.461 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.536 Y43.477 E.00054
G3 X63.741 Y41.846 I-1.707 J.076 E.2471
G3 X64.01 Y41.853 I.093 J1.52 E.00828
G3 X65.496 Y43.176 I-.181 J1.699 E.06525
G1 X65.521 Y43.402 E.00698
; WIPE_START
M204 S10000
G1 X65.536 Y43.477 E-.0291
G1 X65.517 Y43.779 E-.11513
G1 X65.49 Y43.928 E-.05746
G1 X65.399 Y44.214 E-.11421
G1 X65.257 Y44.483 E-.11554
G1 X65.07 Y44.721 E-.11485
G1 X64.845 Y44.923 E-.11493
G1 X64.624 Y45.06 E-.09878
; WIPE_END
G1 E-.04 F1800
G1 X72.176 Y43.955 Z6.6 F30000
G1 X74.722 Y43.583 Z6.6
G1 Z6.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13870
G1 X74.729 Y43.553 E.00103
G3 X76.719 Y41.454 I2.101 J0 E.10582
G3 X77.054 Y41.463 I.117 J1.892 E.01113
G3 X74.761 Y43.921 I-.224 J2.089 E.30873
G1 X74.729 Y43.643 E.00931
G1 X75.112 Y43.545 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.146 Y43.253 E.00901
G3 X76.741 Y41.846 I1.683 J.299 E.07056
G3 X77.01 Y41.853 I.093 J1.52 E.00828
G3 X75.121 Y43.601 I-.181 J1.699 E.24038
; WIPE_START
M204 S10000
G1 X75.146 Y43.253 E-.13267
G1 X75.171 Y43.104 E-.05746
G1 X75.263 Y42.851 E-.10224
G1 X75.429 Y42.56 E-.12742
G1 X75.626 Y42.33 E-.11488
G1 X75.86 Y42.139 E-.11488
G1 X76.114 Y41.997 E-.11045
; WIPE_END
G1 E-.04 F1800
G1 X68.529 Y41.141 Z6.6 F30000
G1 X67.22 Y40.993 Z6.6
G1 Z6.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13870
G1 X68.294 Y41.511 E.03957
G2 X72.4 Y41.487 I2.027 J-4.467 E.14054
G1 X73.424 Y40.993 E.0377
G1 X73.424 Y44.559 E.11828
G3 X71.452 Y45.076 I-3.395 J-8.929 E.06775
G3 X67.22 Y44.559 I-1.094 J-8.624 E.1429
G1 X67.22 Y41.053 E.11629
G1 X67.612 Y41.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X68.131 Y41.868 E.01773
G2 X72.564 Y41.843 I2.189 J-4.824 E.14053
G1 X73.032 Y41.617 E.01595
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.316 E.17009
G1 X67.612 Y41.677 E.07983
; WIPE_START
M204 S10000
G1 X68.131 Y41.868 E-.2104
G1 X68.799 Y42.119 E-.271
G1 X69.258 Y42.235 E-.17993
G1 X69.515 Y42.276 E-.09867
; WIPE_END
G1 E-.04 F1800
G1 X74.262 Y40.155 Z6.6 F30000
G1 Z6.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13870
G1 X74.78 Y39.081 E.03956
G2 X74.866 Y35.227 I-4.511 J-2.029 E.13135
G2 X74.262 Y33.951 I-14.493 J6.085 E.04686
G1 X77.827 Y33.951 E.11828
G3 X78.345 Y35.923 I-8.929 J3.395 E.06775
G3 X77.828 Y40.155 I-8.624 J1.094 E.1429
G1 X74.322 Y40.155 E.11629
G1 X74.886 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X75.504 Y38.115 I-5.891 J-3.148 E.05422
G2 X74.886 Y34.343 I-5.489 J-1.038 E.11988
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.316 J2.71 E.17009
G1 X74.946 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X75.137 Y39.243 E-.21036
G1 X75.314 Y38.801 E-.18091
G1 X75.504 Y38.115 E-.27048
G1 X75.544 Y37.86 E-.09825
; WIPE_END
G1 E-.04 F1800
G1 X78.768 Y30.942 Z6.6 F30000
G1 X78.921 Y30.614 Z6.6
G1 Z6.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13870
G1 X78.929 Y30.646 E.00111
G3 X76.719 Y28.454 I-2.099 J-.094 E.32168
G3 X77.054 Y28.463 I.117 J1.892 E.01113
G3 X78.913 Y30.274 I-.224 J2.089 E.09278
G1 X78.919 Y30.554 E.00929
G1 X78.527 Y30.549 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.536 Y30.629 E.00247
G3 X76.741 Y28.846 I-1.707 J-.076 E.24244
G3 X77.01 Y28.853 I.093 J1.52 E.00828
G3 X78.523 Y30.326 I-.181 J1.699 E.06991
G1 X78.526 Y30.489 E.00502
; WIPE_START
M204 S10000
G1 X78.536 Y30.629 E-.05331
G1 X78.517 Y30.779 E-.05768
G1 X78.49 Y30.928 E-.05747
G1 X78.399 Y31.214 E-.11421
G1 X78.257 Y31.483 E-.11554
G1 X78.07 Y31.721 E-.11485
G1 X77.845 Y31.923 E-.11492
G1 X77.588 Y32.082 E-.11484
G1 X77.546 Y32.098 E-.01718
; WIPE_END
G1 E-.04 F1800
G1 X71.221 Y36.371 Z6.6 F30000
G1 X58.22 Y45.155 Z6.6
G1 Z6.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13870
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.019 J-1.606 E.08238
G1 X61.424 Y30.537 E.43229
G2 X59.837 Y28.951 I-1.606 J.019 E.08238
G1 X58.22 Y28.951 E.05367
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12592
G1 X77.895 Y28.158 E.67907
G3 X79.22 Y29.564 I-.083 J1.405 E.07063
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.944 Y30.175 I.191 J1.79 E.01734
G3 X83.22 Y30.569 I-.134 J.386 E.01703
G1 X83.22 Y43.537 E.43018
G3 X82.806 Y43.951 I-.402 J.012 E.02174
G1 X82.424 Y43.951 E.01268
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.11911
G3 X77.81 Y45.951 I-1.401 J.008 E.07356
G1 X57.424 Y45.951 E.67626
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
M73 P83 R2
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.009 J-1.213 E.05802
G1 X61.032 Y30.547 E.3998
G2 X59.827 Y29.343 I-1.213 J.009 E.05802
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X77.921 Y27.767 E.64189
G3 X79.612 Y29.557 I-.112 J1.798 E.08329
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.904 Y29.767 I.392 J8.337 E.02682
G3 X83.612 Y30.558 I-.096 J.797 E.03562
G1 X83.612 Y43.547 E.39911
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.0985
G3 X77.817 Y46.343 I-1.793 J.001 E.08661
G1 X57.032 Y46.343 E.63869
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46248
G1 X60.073 Y44.737 E-.09404
G1 X60.316 Y44.658 E-.09695
G1 X60.533 Y44.532 E-.09533
G1 X60.555 Y44.512 E-.0112
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z6.6 F30000
G1 Z6.2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.43172
G1 F13870
G1 X57.822 Y42.358 E.09505
G1 X57.822 Y45.358 F30000
; LINE_WIDTH: 0.470633
G1 F13870
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432112
G2 X59.853 Y45.553 I.913 J-71.999 E.05826
G1 X60.021 Y45.548 E.00532
; LINE_WIDTH: 0.471879
G2 X60.523 Y45.494 I-.415 J-6.237 E.01768
G1 X61.656 Y44.759 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13870
G3 X61.415 Y44.716 I-.092 J-.18 E.00808
G1 X61.142 Y45.047 E.01319
G1 X60.883 Y45.224 E.00962
G1 X60.927 Y45.559 E.01039
G1 X62.019 Y45.559 E.03355
G1 X61.995 Y45.434 E.00389
G3 X62.086 Y45.323 I.451 J.272 E.00443
G1 X61.754 Y44.938 E.01561
G1 X61.685 Y44.811 E.00443
G1 X61.512 Y45.163 F30000
; LINE_WIDTH: 0.38432
G1 F13870
G1 X61.448 Y45.2 E.00206
G1 X61.497 Y45.228 E.00157
G1 X61.489 Y44.307 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114013
G1 F13870
G2 X61.564 Y44.102 I-.171 J-.178 E.00131
G1 X61.646 Y42.719 F30000
; LINE_WIDTH: 0.143799
G1 F13870
G3 X61.744 Y42.463 I.405 J.008 E.0023
; LINE_WIDTH: 0.113749
G1 X61.804 Y42.378 E.0006
; LINE_WIDTH: 0.0977509
G1 X61.828 Y42.348 E.00017
G1 X62.487 Y45.462 F30000
; LINE_WIDTH: 0.108071
G1 F13870
G1 X62.59 Y45.548 E.00071
; LINE_WIDTH: 0.138625
G1 X62.669 Y45.614 E.0008
; LINE_WIDTH: 0.170488
G1 X62.848 Y45.747 E.00232
G1 X62.99 Y45.725 F30000
; LINE_WIDTH: 0.128835
G1 F13870
G3 X62.63 Y45.652 I1.559 J-8.539 E.00257
G1 X64.757 Y45.747 F30000
; LINE_WIDTH: 0.150594
G1 F13870
G1 X64.976 Y45.591 E.00236
; LINE_WIDTH: 0.112318
G1 X65.071 Y45.52 E.00067
G1 X66.871 Y42.907 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13870
G1 X66.871 Y41.279 E.05401
G1 X66.096 Y40.503 E.03637
G1 X66.372 Y40.503 E.00915
G1 X66.573 Y40.801 E.01193
G1 X65.55 Y41.824 E.04798
G2 X64.116 Y41.12 I-1.775 J1.803 E.0539
G1 X66.65 Y40.19 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114473
G1 F13870
G1 X66.763 Y40.358 E.00118
G1 X67.016 Y40.612 F30000
; LINE_WIDTH: 0.114226
G1 F13870
G1 X67.188 Y40.726 E.0012
; WIPE_START
G1 F15000
G1 X67.016 Y40.612 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.572 Y45.177 Z6.6 F30000
G1 Z6.2
G1 E.8 F1800
; LINE_WIDTH: 0.549834
G1 F12428.159
G1 X68.799 Y45.485 E.01582
G1 X68.962 Y45.498 E.00675
; LINE_WIDTH: 0.528868
G1 F12964.367
G1 X69.125 Y45.511 E.00647
; LINE_WIDTH: 0.495094
G1 F13870
G1 X69.467 Y45.531 E.01263
; LINE_WIDTH: 0.446822
G1 X70.156 Y45.552 E.02266
G1 X71.167 Y45.532 E.03331
; LINE_WIDTH: 0.493996
G1 X71.509 Y45.511 E.01257
; LINE_WIDTH: 0.528125
G1 F12984.208
G1 X71.681 Y45.498 E.00683
; LINE_WIDTH: 0.554959
G1 F12303.768
G1 X71.844 Y45.485 E.00681
; LINE_WIDTH: 0.547589
G1 F12483.428
G1 X72.071 Y45.177 E.01574
G1 X75.487 Y45.462 F30000
; LINE_WIDTH: 0.108071
G1 F13870
G1 X75.59 Y45.548 E.00071
; LINE_WIDTH: 0.138625
G1 X75.669 Y45.614 E.0008
; LINE_WIDTH: 0.170488
G1 X75.848 Y45.747 E.00232
G1 X75.99 Y45.725 F30000
; LINE_WIDTH: 0.128835
G1 F13870
G3 X75.63 Y45.652 I1.561 J-8.548 E.00257
G1 X77.66 Y45.731 F30000
; LINE_WIDTH: 0.183546
G1 F13870
G2 X78.551 Y45.497 I-4.893 J-20.467 E.01056
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.335257
G1 F13870
G2 X78.733 Y45.079 I-.791 J-1.295 E.01507
G1 X78.744 Y45.064 E.00044
; LINE_WIDTH: 0.299064
G2 X78.851 Y44.875 I-2.634 J-1.612 E.00454
G1 X78.855 Y44.865 E.00021
; LINE_WIDTH: 0.247775
G2 X78.914 Y44.717 I-1.954 J-.859 E.00265
; LINE_WIDTH: 0.197176
G1 X79.009 Y44.389 E.0043
G1 X78.994 Y44.386 F30000
; LINE_WIDTH: 0.109492
G1 F13870
G3 X78.832 Y45.188 I-16.082 J-2.829 E.00444
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.293096
G1 F13870
G3 X78.139 Y45.583 I-1.035 J-1.798 E.00317
; LINE_WIDTH: 0.260963
G1 X78.064 Y45.616 E.00145
; LINE_WIDTH: 0.235895
G1 X77.705 Y45.747 E.00602
G1 X78.994 Y42.719 F30000
; LINE_WIDTH: 0.11226
G1 F13870
G2 X78.93 Y42.392 I-8.068 J1.406 E.00189
G1 X78.907 Y42.446 F30000
; LINE_WIDTH: 0.165124
G1 F13870
G1 X79.016 Y42.599 E.00186
G1 X78.907 Y42.446 F30000
; LINE_WIDTH: 0.138385
G1 F13870
G1 X78.835 Y42.353 E.00092
; LINE_WIDTH: 0.11074
G1 X78.762 Y42.261 E.00065
G1 X76.176 Y40.503 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13870
G1 X74.547 Y40.503 E.05401
G1 X73.772 Y41.279 E.03637
G1 X73.772 Y41.002 E.00919
G1 X74.07 Y40.801 E.01191
G1 X75.089 Y41.82 E.04781
G2 X74.395 Y43.259 I1.802 J1.755 E.05391
G1 X73.456 Y40.725 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114549
G1 F13870
G1 X73.627 Y40.61 E.0012
G1 X73.811 Y40.358 F30000
; LINE_WIDTH: 0.120337
G1 F13870
G1 X73.91 Y40.315 E.00068
G1 X73.995 Y40.185 E.00098
; WIPE_START
G1 F15000
G1 X73.91 Y40.315 E-.44789
G1 X73.811 Y40.358 E-.31211
; WIPE_END
G1 E-.04 F1800
G1 X73.995 Y33.921 Z6.6 F30000
G1 Z6.2
G1 E.8 F1800
; LINE_WIDTH: 0.120384
G1 F13870
G1 X73.91 Y33.791 E.00098
G1 X73.809 Y33.747 E.00069
G1 X73.627 Y33.495 F30000
; LINE_WIDTH: 0.114282
G1 F13870
G1 X73.456 Y33.38 E.0012
G1 X74.395 Y30.847 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13870
G2 X75.089 Y32.285 I2.487 J-.313 E.05392
G1 X74.071 Y33.304 E.04777
G1 X73.772 Y33.104 E.01192
G1 X73.772 Y32.827 E.00918
G1 X74.547 Y33.603 E.03637
G1 X76.176 Y33.603 E.05401
G1 X78.76 Y31.845 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112298
G1 F13870
G1 X78.834 Y31.753 E.00067
; LINE_WIDTH: 0.138799
G1 X78.907 Y31.66 E.00092
; LINE_WIDTH: 0.165097
G1 X79.016 Y31.507 E.00187
G1 X78.994 Y31.386 F30000
; LINE_WIDTH: 0.109605
G1 F13870
G3 X78.931 Y31.713 I-6.118 J-1.006 E.00181
G1 X78.994 Y29.719 F30000
; LINE_WIDTH: 0.112389
G1 F13870
G2 X78.825 Y28.908 I-18.336 J3.384 E.00469
G1 X78.715 Y28.762 F30000
; LINE_WIDTH: 0.197654
G1 F13870
G3 X79.011 Y29.716 I-21.017 J7.035 E.01259
G1 X79.015 Y29.659 F30000
; LINE_WIDTH: 0.245668
G1 F13870
G2 X78.847 Y29.223 I-4.567 J1.512 E.00772
; LINE_WIDTH: 0.296053
G2 X78.775 Y29.094 I-1.771 J.899 E.00305
; LINE_WIDTH: 0.334045
G1 X78.722 Y29.01 E.00235
G2 X78.277 Y28.595 I-1.23 J.872 E.01454
; LINE_WIDTH: 0.293109
G2 X78.139 Y28.523 I-1.037 J1.803 E.00316
; LINE_WIDTH: 0.241166
G1 X78.085 Y28.498 E.00097
G2 X77.704 Y28.359 I-2.04 J4.998 E.00655
G1 X77.661 Y28.37 F30000
; LINE_WIDTH: 0.17869
G1 F13870
G3 X78.578 Y28.63 I-6.069 J23.198 E.01054
G1 X75.99 Y28.38 F30000
; LINE_WIDTH: 0.128845
G1 F13870
G2 X75.63 Y28.454 I1.462 J8.031 E.00257
G1 X75.669 Y28.493 F30000
; LINE_WIDTH: 0.138783
G1 F13870
G1 X75.578 Y28.568 E.00092
; LINE_WIDTH: 0.1123
G1 X75.487 Y28.643 E.00067
G1 X75.669 Y28.493 F30000
; LINE_WIDTH: 0.17039
G1 F13870
G1 X75.848 Y28.358 E.00233
G1 X72.071 Y28.929 F30000
; LINE_WIDTH: 0.547729
G1 F12479.974
G1 X71.844 Y28.621 E.01574
; LINE_WIDTH: 0.554957
G1 F12303.805
G1 X71.681 Y28.608 E.00682
; LINE_WIDTH: 0.528116
G1 F12984.44
G1 X71.509 Y28.594 E.00683
; LINE_WIDTH: 0.494009
G1 F13870
G1 X71.167 Y28.574 E.01257
; LINE_WIDTH: 0.446822
G1 X70.156 Y28.554 E.03331
G1 X69.467 Y28.574 E.02266
; LINE_WIDTH: 0.495081
G1 X69.125 Y28.595 E.01263
; LINE_WIDTH: 0.528875
G1 F12964.164
G1 X68.962 Y28.608 E.00647
; LINE_WIDTH: 0.549794
G1 F12429.134
G1 X68.799 Y28.621 E.00674
G1 X68.572 Y28.929 E.01581
G1 X65.071 Y28.586 F30000
; LINE_WIDTH: 0.112303
G1 F13870
G1 X64.976 Y28.515 E.00067
; LINE_WIDTH: 0.150587
G1 X64.757 Y28.358 E.00236
G1 X62.99 Y28.38 F30000
; LINE_WIDTH: 0.128844
G1 F13870
G2 X62.63 Y28.454 I1.46 J8.023 E.00257
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.138783
G1 F13870
G1 X62.578 Y28.568 E.00092
; LINE_WIDTH: 0.1123
G1 X62.487 Y28.643 E.00067
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.17039
G1 F13870
G1 X62.848 Y28.358 E.00233
G1 X61.677 Y29.31 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13870
G1 X61.81 Y29.08 E.00816
G1 X62.093 Y28.783 E.01262
G1 X62.002 Y28.665 E.00458
G1 X62.023 Y28.548 E.00367
G1 X60.932 Y28.548 E.03355
G1 X60.889 Y28.875 E.01016
G1 X61.287 Y29.2 E.01579
G1 X61.394 Y29.342 E.00547
G1 X61.571 Y29.254 E.00605
G1 X61.624 Y29.282 E.00184
G1 X61.471 Y29.762 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114458
G1 F13870
G1 X61.558 Y29.907 E.00099
G1 X61.564 Y30.003 E.00056
G1 X61.627 Y31.471 F30000
; LINE_WIDTH: 0.146555
G1 F13870
G1 X61.758 Y31.662 E.00196
; LINE_WIDTH: 0.11233
G1 X61.828 Y31.758 E.00067
G1 X64.115 Y32.976 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13870
G2 X65.551 Y32.283 I-.24 J-2.335 E.05399
G1 X66.573 Y33.304 E.04792
G1 X66.372 Y33.603 E.01193
G1 X66.096 Y33.603 E.00915
G1 X66.871 Y32.827 E.03637
G1 X66.871 Y31.199 E.05401
G1 X67.188 Y33.38 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114191
G1 F13870
G1 X67.016 Y33.494 E.0012
G1 X66.763 Y33.747 F30000
; LINE_WIDTH: 0.114462
G1 F13870
G1 X66.65 Y33.916 E.00118
; WIPE_START
G1 F15000
G1 X66.763 Y33.747 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.198 Y35.303 Z6.6 F30000
G1 Z6.2
G1 E.8 F1800
; LINE_WIDTH: 0.547729
G1 F12479.974
G1 X61.89 Y35.531 E.01574
; LINE_WIDTH: 0.554957
G1 F12303.805
G1 X61.877 Y35.694 E.00682
; LINE_WIDTH: 0.528116
G1 F12984.44
G1 X61.863 Y35.866 E.00683
; LINE_WIDTH: 0.494009
G1 F13870
G1 X61.843 Y36.207 E.01257
; LINE_WIDTH: 0.446822
G1 X61.822 Y37.219 E.03331
G1 X61.843 Y37.907 E.02266
; LINE_WIDTH: 0.495081
G1 X61.864 Y38.249 E.01263
; LINE_WIDTH: 0.528875
G1 F12964.164
G1 X61.877 Y38.412 E.00647
; LINE_WIDTH: 0.549794
G1 F12429.134
G1 X61.89 Y38.575 E.00674
G1 X62.198 Y38.802 E.01581
; WIPE_START
G1 X61.89 Y38.575 E-.53269
G1 X61.877 Y38.412 E-.22731
; WIPE_END
G1 E-.04 F1800
G1 X57.91 Y31.892 Z6.6 F30000
G1 X57.822 Y31.747 Z6.6
G1 Z6.2
G1 E.8 F1800
; LINE_WIDTH: 0.43172
G1 F13870
G1 X57.822 Y28.747 E.09505
; LINE_WIDTH: 0.470635
G1 X57.855 Y28.586 E.00573
G1 X57.935 Y28.57 E.00287
; LINE_WIDTH: 0.448395
G1 X58.016 Y28.553 E.00272
; LINE_WIDTH: 0.432211
G3 X59.853 Y28.553 I.913 J71.998 E.05828
G1 X60.042 Y28.558 E.00598
; LINE_WIDTH: 0.473582
G3 X60.528 Y28.612 I-.293 J4.91 E.01717
; WIPE_START
G1 F14628.659
G1 X60.042 Y28.558 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X67.65 Y29.168 Z6.6 F30000
G1 X82.926 Y30.393 Z6.6
G1 Z6.2
G1 E.8 F1800
; LINE_WIDTH: 0.430305
G1 F13870
G1 X82.82 Y30.555 E.0061
G1 X82.822 Y33.358 E.0885
G1 X82.871 Y38.227 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13870
G1 X82.871 Y39.855 E.05401
G1 X82.327 Y40.399 E.02552
G1 X82.259 Y40.399 E.00228
G3 X82.124 Y40.603 I-.169 J.034 E.00899
G1 X81.547 Y40.603 E.01913
G1 X78.736 Y37.792 E.13186
G2 X78.736 Y36.314 I-8.013 J-.739 E.04909
G1 X81.547 Y33.503 E.13186
G1 X82.124 Y33.503 E.01913
G3 X82.258 Y33.707 I-.035 J.169 E.00899
G1 X82.327 Y33.707 E.0023
G1 X82.871 Y34.251 E.02551
G1 X82.871 Y35.879 E.05401
G1 X82.822 Y40.747 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.429546
G1 F13870
G1 X82.821 Y43.555 E.08847
G2 X82.936 Y43.707 I.772 J-.468 E.00602
; CHANGE_LAYER
; Z_HEIGHT: 6.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X82.821 Y43.555 E-.07243
G1 X82.821 Y41.746 E-.68757
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 32/40
; update layer progress
M73 L32
M991 S0 P31 ;notify layer change
G17
G3 Z6.6 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X70.905 Y41.617
G1 Z6.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13996
G1 X70.886 Y41.619 E.00065
G3 X70.133 Y32.454 I-.564 J-4.567 E.49198
G3 X70.633 Y32.461 I.177 J5.547 E.01659
G3 X71.381 Y41.53 I-.311 J4.591 E.4338
G1 X70.964 Y41.606 E.01403
G1 X70.887 Y41.222 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.838 Y41.23 E.00155
G3 X70.149 Y32.846 I-.516 J-4.178 E.41692
G3 X70.608 Y32.853 I.161 J5.091 E.0141
G3 X71.29 Y41.148 I-.286 J4.2 E.36751
G1 X70.947 Y41.211 E.01074
; WIPE_START
M204 S10000
G1 X70.838 Y41.23 E-.04192
G1 X70.379 Y41.263 E-.1747
G1 X70.149 Y41.259 E-.08742
G1 X69.691 Y41.216 E-.17472
G1 X69.241 Y41.122 E-.17471
G1 X68.975 Y41.035 E-.10654
; WIPE_END
G1 E-.04 F1800
G1 X67.854 Y33.486 Z6.8 F30000
G1 X67.267 Y29.532 Z6.8
G1 Z6.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13996
G1 X68.24 Y29.224 E.03384
G3 X70.16 Y28.952 I2.225 J8.804 E.06444
G3 X73.424 Y29.547 I.103 J8.691 E.11074
G1 X73.424 Y33.113 E.11828
G1 X72.352 Y32.596 E.03948
G2 X68.45 Y32.528 I-2.03 J4.512 E.13307
G2 X67.22 Y33.113 I5.906 J14.012 E.0452
G1 X67.22 Y29.557 E.11795
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.813 J7.836 E.08027
G3 X73.032 Y29.83 I.131 J7.915 E.08977
G1 X73.032 Y32.488 E.08168
G2 X71.845 Y31.987 I-3.67 J7.033 E.03963
G2 X67.612 Y32.488 I-1.518 J5.308 E.13448
G1 X67.612 Y29.89 E.07983
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.2978
G1 X68.942 Y29.467 E-.23427
G1 X69.536 Y29.384 E-.22792
; WIPE_END
G1 E-.04 F1800
G1 X65.494 Y31.823 Z6.8 F30000
G1 Z6.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13996
G1 X65.481 Y31.851 E.00102
G3 X63.715 Y28.454 I-1.652 J-1.298 E.27826
G3 X64.054 Y28.463 I.119 J1.913 E.01125
G3 X65.685 Y31.539 I-.225 J2.089 E.13609
G1 X65.528 Y31.773 E.00935
G1 X65.159 Y31.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X64.964 Y31.829 E.00885
G3 X63.738 Y28.846 I-1.136 J-1.277 E.20039
G3 X64.01 Y28.853 I.095 J1.539 E.00838
G3 X65.199 Y31.574 I-.182 J1.699 E.11051
; WIPE_START
M204 S10000
G1 X64.964 Y31.829 E-.13187
G1 X64.72 Y32.008 E-.11503
G1 X64.588 Y32.082 E-.05747
G1 X64.308 Y32.192 E-.11427
G1 X64.01 Y32.253 E-.11548
G1 X63.708 Y32.259 E-.11488
G1 X63.42 Y32.214 E-.111
; WIPE_END
G1 E-.04 F1800
G1 X62.823 Y39.823 Z6.8 F30000
G1 X62.8 Y40.107 Z6.8
G1 Z6.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13996
G1 X62.492 Y39.135 E.03384
G3 X62.299 Y38.183 I9.275 J-2.381 E.03223
G3 X62.816 Y33.951 I8.624 J-1.094 E.14289
G1 X66.381 Y33.951 E.11828
G1 X65.864 Y35.025 E.03955
G2 X65.777 Y38.878 I4.52 J2.03 E.13134
G2 X66.381 Y40.155 I14.548 J-6.108 E.04687
G1 X62.825 Y40.155 E.11795
G1 X63.099 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.316 J-2.71 E.17009
G1 X65.757 Y34.343 E.08168
G2 X65.256 Y35.53 I6.861 J3.598 E.03965
G2 X65.757 Y39.763 I5.308 J1.517 E.13446
G1 X63.159 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X62.87 Y39.034 E-.2978
G1 X62.736 Y38.433 E-.23399
G1 X62.652 Y37.839 E-.22821
; WIPE_END
G1 E-.04 F1800
G1 X65.921 Y43.614 Z6.8 F30000
G1 Z6.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13996
G1 X65.928 Y43.646 E.00111
G3 X63.715 Y41.454 I-2.099 J-.094 E.32158
G3 X64.054 Y41.463 I.119 J1.913 E.01125
G3 X65.912 Y43.274 I-.225 J2.089 E.09276
G1 X65.919 Y43.554 E.00929
G1 X65.523 Y43.461 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.536 Y43.629 E.00517
G3 X63.738 Y41.846 I-1.707 J-.076 E.24235
G3 X64.01 Y41.853 I.095 J1.539 E.00838
G3 X65.522 Y43.326 I-.182 J1.699 E.0699
G1 X65.523 Y43.401 E.00231
; WIPE_START
M204 S10000
G1 X65.536 Y43.629 E-.0867
G1 X65.517 Y43.779 E-.05767
G1 X65.458 Y44.045 E-.10352
G1 X65.333 Y44.353 E-.12615
G1 X65.169 Y44.606 E-.11482
G1 X64.962 Y44.827 E-.11487
G1 X64.72 Y45.008 E-.11492
G1 X64.625 Y45.061 E-.04135
; WIPE_END
G1 E-.04 F1800
G1 X72.177 Y43.956 Z6.8 F30000
G1 X74.722 Y43.583 Z6.8
G1 Z6.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13996
G1 X74.728 Y43.553 E.00102
G3 X76.715 Y41.454 I2.101 J-.001 E.10572
G3 X77.054 Y41.463 I.119 J1.913 E.01125
G3 X74.76 Y43.921 I-.225 J2.089 E.3087
G1 X74.728 Y43.643 E.00931
G1 X75.112 Y43.54 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.146 Y43.253 E.00889
G3 X76.738 Y41.846 I1.683 J.299 E.07047
G3 X77.01 Y41.853 I.095 J1.539 E.00838
G3 X75.12 Y43.599 I-.182 J1.699 E.24045
; WIPE_START
M204 S10000
G1 X75.146 Y43.253 E-.13168
G1 X75.171 Y43.104 E-.05741
G1 X75.265 Y42.848 E-.10355
G1 X75.429 Y42.56 E-.12612
G1 X75.626 Y42.33 E-.11487
G1 X75.86 Y42.139 E-.11486
G1 X76.116 Y41.996 E-.11151
; WIPE_END
G1 E-.04 F1800
G1 X68.531 Y41.141 Z6.8 F30000
G1 X67.22 Y40.993 Z6.8
G1 Z6.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13996
G1 X68.294 Y41.511 E.03955
G2 X72.395 Y41.489 I2.027 J-4.467 E.14036
G1 X73.424 Y40.993 E.03789
G1 X73.424 Y44.559 E.11829
G3 X71.517 Y45.065 I-3.379 J-8.878 E.06557
G3 X67.22 Y44.559 I-1.165 J-8.593 E.14507
G1 X67.22 Y41.053 E.11629
G1 X67.612 Y41.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X68.131 Y41.868 E.01773
G2 X72.559 Y41.846 I2.189 J-4.825 E.14035
G1 X73.032 Y41.617 E.01614
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.316 E.17009
G1 X67.612 Y41.677 E.07983
; WIPE_START
M204 S10000
G1 X68.131 Y41.868 E-.21033
G1 X68.799 Y42.119 E-.27103
G1 X69.258 Y42.235 E-.18001
G1 X69.515 Y42.276 E-.09863
; WIPE_END
G1 E-.04 F1800
G1 X74.262 Y40.155 Z6.8 F30000
G1 Z6.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13996
G1 X74.779 Y39.083 E.03947
G2 X74.847 Y35.181 I-4.511 J-2.03 E.13307
G2 X74.262 Y33.951 I-14.015 J5.907 E.04521
G1 X77.828 Y33.951 E.11828
G3 X78.334 Y35.858 I-8.877 J3.379 E.06557
G3 X77.827 Y40.155 I-8.593 J1.165 E.14507
G1 X74.322 Y40.155 E.11629
G1 X74.886 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X75.387 Y38.576 I-7.034 J-3.671 E.03963
G2 X74.886 Y34.343 I-5.307 J-1.518 E.13448
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.316 J2.71 E.17009
G1 X74.946 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X75.136 Y39.244 E-.20997
G1 X75.387 Y38.576 E-.27113
G1 X75.546 Y37.882 E-.27075
G1 X75.549 Y37.86 E-.00816
; WIPE_END
G1 E-.04 F1800
G1 X78.769 Y30.94 Z6.8 F30000
G1 X78.921 Y30.614 Z6.8
G1 Z6.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
M73 P84 R2
G1 F13996
G1 X78.928 Y30.646 E.00111
G3 X76.715 Y28.454 I-2.099 J-.094 E.32158
G3 X77.054 Y28.463 I.119 J1.913 E.01125
G3 X78.912 Y30.274 I-.225 J2.089 E.09276
G1 X78.919 Y30.554 E.00929
G1 X78.527 Y30.549 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.536 Y30.629 E.00248
G3 X76.738 Y28.846 I-1.707 J-.076 E.24235
G3 X77.01 Y28.853 I.095 J1.539 E.00838
G3 X78.522 Y30.326 I-.182 J1.699 E.0699
G1 X78.525 Y30.489 E.00501
; WIPE_START
M204 S10000
G1 X78.536 Y30.629 E-.05338
G1 X78.517 Y30.779 E-.05766
G1 X78.458 Y31.045 E-.10353
G1 X78.333 Y31.353 E-.12615
G1 X78.169 Y31.606 E-.11482
G1 X77.962 Y31.827 E-.11487
G1 X77.72 Y32.008 E-.11492
G1 X77.588 Y32.082 E-.05747
G1 X77.546 Y32.098 E-.01721
; WIPE_END
G1 E-.04 F1800
G1 X71.221 Y36.371 Z6.8 F30000
G1 X58.22 Y45.155 Z6.8
G1 Z6.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13996
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.019 J-1.606 E.08238
G1 X61.424 Y30.537 E.43229
G2 X59.837 Y28.951 I-1.606 J.019 E.08238
G1 X58.22 Y28.951 E.05367
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12592
G1 X77.898 Y28.158 E.67918
G3 X79.22 Y29.564 I-.086 J1.405 E.07052
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.939 Y30.174 I.195 J1.719 E.01717
G3 X83.22 Y30.569 I-.127 J.388 E.01721
G1 X83.22 Y43.537 E.43018
G3 X82.806 Y43.951 I-.402 J.012 E.02174
G1 X82.424 Y43.951 E.01268
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.11911
G3 X77.81 Y45.951 I-1.401 J.008 E.07356
G1 X57.424 Y45.951 E.67626
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.009 J-1.213 E.05802
G1 X61.032 Y30.547 E.3998
G2 X59.827 Y29.343 I-1.213 J.009 E.05802
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X77.925 Y27.767 E.642
G3 X79.612 Y29.557 I-.115 J1.798 E.08317
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G1 X82.814 Y29.763 E.02405
G3 X83.612 Y30.558 I.004 J.793 E.03849
G1 X83.612 Y43.547 E.39911
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.0985
G3 X77.817 Y46.343 I-1.793 J.001 E.08661
G1 X57.032 Y46.343 E.63869
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46248
G1 X60.073 Y44.737 E-.09404
G1 X60.314 Y44.659 E-.09614
G1 X60.533 Y44.532 E-.09615
G1 X60.555 Y44.512 E-.0112
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z6.8 F30000
G1 Z6.4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.470633
G1 F13996
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432212
G2 X59.853 Y45.553 I.913 J-71.999 E.05828
G1 X60.042 Y45.547 E.00598
; LINE_WIDTH: 0.473575
G2 X60.528 Y45.494 I-.292 J-4.896 E.01717
G1 X61.677 Y44.796 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13996
G1 X61.545 Y44.848 E.00434
G1 X61.397 Y44.767 E.0052
G1 X61.018 Y45.148 E.01652
G1 X60.889 Y45.23 E.0047
G1 X60.932 Y45.559 E.01018
G1 X62.008 Y45.559 E.03308
G1 X61.99 Y45.437 E.00378
G1 X62.085 Y45.322 E.00458
G1 X61.781 Y44.986 E.01393
G1 X61.705 Y44.849 E.00482
G1 X61.494 Y45.163 F30000
; LINE_WIDTH: 0.38384
G1 F13996
G1 X61.43 Y45.2 E.00205
G1 X61.479 Y45.228 E.00157
G1 X61.469 Y44.347 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114659
G1 F13996
G1 X61.558 Y44.199 E.00101
G1 X61.564 Y44.102 E.00056
G1 X61.627 Y42.635 F30000
; LINE_WIDTH: 0.146437
G1 F13996
G1 X61.758 Y42.444 E.00196
; LINE_WIDTH: 0.112247
G1 X61.827 Y42.348 E.00067
G1 X64.116 Y41.12 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13996
G3 X65.553 Y41.821 I-.355 J2.552 E.05392
G1 X66.574 Y40.8 E.0479
G1 X66.372 Y40.503 E.01192
G1 X66.096 Y40.503 E.00915
G1 X66.871 Y41.279 E.03637
G1 X66.871 Y42.907 E.05401
G1 X67.188 Y40.726 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114234
G1 F13996
G1 X67.016 Y40.612 E.0012
G1 X66.764 Y40.358 F30000
; LINE_WIDTH: 0.114932
G1 F13996
G1 X66.65 Y40.191 E.00119
; WIPE_START
G1 F15000
G1 X66.764 Y40.358 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.199 Y38.802 Z6.8 F30000
G1 Z6.4
G1 E.8 F1800
; LINE_WIDTH: 0.545144
G1 F12544.201
G1 X61.89 Y38.575 E.0157
G1 X61.877 Y38.412 E.00668
; LINE_WIDTH: 0.52888
G1 F12964.03
G1 X61.864 Y38.249 E.00647
; LINE_WIDTH: 0.495092
G1 F13932.764
G1 X61.843 Y37.907 E.01263
; LINE_WIDTH: 0.446822
G1 F13996
G1 X61.822 Y37.219 E.02266
G1 X61.843 Y36.207 E.03331
; LINE_WIDTH: 0.494009
G1 F13966.216
G1 X61.863 Y35.866 E.01257
; LINE_WIDTH: 0.528115
G1 F12984.482
G1 X61.877 Y35.694 E.00683
; LINE_WIDTH: 0.554953
G1 F12303.909
G1 X61.89 Y35.531 E.00681
; LINE_WIDTH: 0.547576
G1 F12483.76
G1 X62.198 Y35.303 E.01574
G1 X61.827 Y31.758 F30000
; LINE_WIDTH: 0.112322
G1 F13996
G1 X61.758 Y31.662 E.00067
; LINE_WIDTH: 0.146514
G1 X61.627 Y31.47 E.00196
G1 X61.596 Y29.961 F30000
; LINE_WIDTH: 0.129078
G1 F13996
G1 X61.502 Y29.803 E.00129
; LINE_WIDTH: 0.103711
G1 X61.454 Y29.73 E.00043
G1 X61.679 Y29.292 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13996
G1 X61.807 Y29.083 E.00751
G1 X62.093 Y28.783 E.01275
G1 X62.002 Y28.666 E.00457
G1 X62.023 Y28.548 E.00368
G1 X60.932 Y28.548 E.03354
G1 X60.887 Y28.885 E.01046
G1 X61.197 Y29.114 E.01183
G1 X61.366 Y29.318 E.00816
G1 X61.567 Y29.231 E.00672
G1 X61.626 Y29.263 E.00206
G1 X62.487 Y28.643 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112331
G1 F13996
G1 X62.578 Y28.568 E.00067
; LINE_WIDTH: 0.138833
G1 X62.669 Y28.493 E.00092
; LINE_WIDTH: 0.170447
G1 X62.848 Y28.358 E.00233
G1 X62.99 Y28.38 F30000
; LINE_WIDTH: 0.128873
G1 F13996
G2 X62.63 Y28.455 I1.432 J7.875 E.00258
G1 X60.528 Y28.612 F30000
; LINE_WIDTH: 0.473562
G1 F13996
G2 X60.042 Y28.558 I-.777 J4.83 E.01717
; LINE_WIDTH: 0.432211
G1 X59.853 Y28.553 E.00598
G2 X58.016 Y28.553 I-.924 J71.999 E.05828
; LINE_WIDTH: 0.448395
G1 X57.935 Y28.57 E.00272
; LINE_WIDTH: 0.470635
G1 X57.855 Y28.586 E.00287
G1 X57.822 Y28.747 E.00573
; LINE_WIDTH: 0.43172
G1 X57.822 Y31.747 E.09505
; WIPE_START
G1 F15000
G1 X57.822 Y29.747 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X64.757 Y28.358 Z6.8 F30000
G1 Z6.4
G1 E.8 F1800
; LINE_WIDTH: 0.150602
G1 F13996
G1 X64.976 Y28.515 E.00236
; LINE_WIDTH: 0.112334
G1 X65.071 Y28.586 E.00067
G1 X66.871 Y31.199 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13996
G1 X66.871 Y32.827 E.05401
G1 X66.096 Y33.603 E.03637
G1 X66.372 Y33.603 E.00916
G1 X66.573 Y33.304 E.01193
G1 X65.551 Y32.283 E.04793
G3 X64.115 Y32.978 I-1.735 J-1.753 E.05391
G1 X66.65 Y33.915 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114406
G1 F13996
G1 X66.764 Y33.747 E.00118
G1 X67.016 Y33.494 F30000
; LINE_WIDTH: 0.11424
G1 F13996
G1 X67.188 Y33.38 E.0012
; WIPE_START
G1 F15000
G1 X67.016 Y33.494 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.572 Y28.929 Z6.8 F30000
G1 Z6.4
G1 E.8 F1800
; LINE_WIDTH: 0.549844
G1 F12427.901
G1 X68.799 Y28.621 E.01582
G1 X68.962 Y28.608 E.00675
; LINE_WIDTH: 0.528875
G1 F12964.164
G1 X69.125 Y28.595 E.00647
; LINE_WIDTH: 0.495081
G1 F13933.108
G1 X69.467 Y28.574 E.01263
; LINE_WIDTH: 0.446822
G1 F13996
G1 X70.156 Y28.554 E.02266
G1 X71.167 Y28.574 E.03331
; LINE_WIDTH: 0.494009
G1 F13966.216
G1 X71.509 Y28.594 E.01257
; LINE_WIDTH: 0.528119
G1 F12984.377
G1 X71.681 Y28.608 E.00683
; LINE_WIDTH: 0.554965
G1 F12303.622
G1 X71.844 Y28.621 E.00681
; LINE_WIDTH: 0.547666
G1 F12481.528
G1 X72.071 Y28.929 E.01575
G1 X75.487 Y28.643 F30000
; LINE_WIDTH: 0.112297
G1 F13996
G1 X75.578 Y28.568 E.00067
; LINE_WIDTH: 0.138819
G1 X75.669 Y28.493 E.00092
; LINE_WIDTH: 0.170436
G1 X75.848 Y28.358 E.00233
G1 X75.99 Y28.38 F30000
; LINE_WIDTH: 0.128873
G1 F13996
G2 X75.63 Y28.455 I1.435 J7.887 E.00258
G1 X77.661 Y28.37 F30000
; LINE_WIDTH: 0.178987
G1 F13996
G3 X78.578 Y28.63 I-6.389 J24.268 E.01057
G1 X78.61 Y28.87 F30000
; LINE_WIDTH: 0.335607
G1 F13996
G2 X78.277 Y28.595 I-1.133 J1.034 E.01035
; LINE_WIDTH: 0.293148
G2 X78.139 Y28.523 I-1.033 J1.794 E.00317
; LINE_WIDTH: 0.241113
G1 X78.085 Y28.498 E.00097
G2 X77.704 Y28.359 I-2.029 J4.968 E.00654
G1 X78.61 Y28.87 F30000
; LINE_WIDTH: 0.324839
G1 F13996
G3 X78.815 Y29.163 I-1.192 J1.052 E.00823
; LINE_WIDTH: 0.273888
G1 X78.884 Y29.31 E.00306
; LINE_WIDTH: 0.236833
G1 X78.914 Y29.389 E.00132
; LINE_WIDTH: 0.197902
G1 X79.009 Y29.717 E.00432
G1 X78.994 Y29.719 F30000
; LINE_WIDTH: 0.112351
G1 F13996
G2 X78.825 Y28.907 I-18.054 J3.336 E.0047
G1 X78.994 Y31.386 F30000
; LINE_WIDTH: 0.109813
G1 F13996
G3 X78.93 Y31.713 I-5.905 J-.973 E.00182
G1 X78.907 Y31.66 F30000
; LINE_WIDTH: 0.13882
G1 F13996
G1 X78.834 Y31.753 E.00092
; LINE_WIDTH: 0.112329
G1 X78.76 Y31.845 E.00067
G1 X78.907 Y31.66 F30000
; LINE_WIDTH: 0.165104
G1 F13996
G1 X79.016 Y31.507 E.00187
G1 X76.176 Y33.603 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13996
G1 X74.547 Y33.603 E.05401
G1 X73.772 Y32.827 E.03637
G1 X73.772 Y33.104 E.00918
G1 X74.071 Y33.304 E.01192
G1 X75.089 Y32.285 E.04778
G3 X74.395 Y30.847 I1.792 J-1.751 E.05391
G1 X73.456 Y33.38 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114282
G1 F13996
G1 X73.627 Y33.495 E.0012
G1 X73.81 Y33.747 F30000
; LINE_WIDTH: 0.120377
G1 F13996
G1 X73.91 Y33.791 E.00069
G1 X73.995 Y33.921 E.00098
; WIPE_START
G1 F15000
G1 X73.91 Y33.791 E-.44568
G1 X73.81 Y33.747 E-.31432
; WIPE_END
G1 E-.04 F1800
G1 X73.995 Y40.185 Z6.8 F30000
G1 Z6.4
G1 E.8 F1800
; LINE_WIDTH: 0.120384
G1 F13996
G1 X73.91 Y40.315 E.00098
G1 X73.809 Y40.358 E.00069
G1 X73.627 Y40.61 F30000
; LINE_WIDTH: 0.114491
G1 F13996
G1 X73.456 Y40.725 E.0012
G1 X74.395 Y43.259 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13996
G3 X75.089 Y41.82 I2.496 J.317 E.05391
G1 X74.07 Y40.801 E.04781
G1 X73.772 Y41.002 E.01191
G1 X73.772 Y41.279 E.00919
G1 X74.547 Y40.503 E.03637
G1 X76.176 Y40.503 E.05401
G1 X78.754 Y42.254 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.110138
G1 F13996
G1 X78.829 Y42.347 E.00065
; LINE_WIDTH: 0.13657
G1 X78.903 Y42.441 E.00091
; LINE_WIDTH: 0.163939
G1 X79.016 Y42.599 E.00192
G1 X78.994 Y42.719 F30000
; LINE_WIDTH: 0.11226
G1 F13996
G2 X78.93 Y42.392 I-8.066 J1.405 E.00189
G1 X78.994 Y44.386 F30000
; LINE_WIDTH: 0.109713
G1 F13996
G3 X78.83 Y45.191 I-15.538 J-2.743 E.00447
G1 X78.744 Y45.064 F30000
; LINE_WIDTH: 0.335225
G1 F13996
G1 X78.733 Y45.079 E.00045
G3 X78.276 Y45.51 I-1.232 J-.85 E.01507
; LINE_WIDTH: 0.292618
G3 X78.139 Y45.583 I-.903 J-1.53 E.00316
; LINE_WIDTH: 0.260983
G1 X78.064 Y45.616 E.00145
; LINE_WIDTH: 0.235848
G1 X77.705 Y45.747 E.00602
G1 X77.654 Y45.732 F30000
; LINE_WIDTH: 0.183519
G1 F13996
G2 X78.552 Y45.497 I-4.565 J-19.244 E.01064
G1 X78.457 Y45.563 F30000
; LINE_WIDTH: 0.107336
G1 F13996
G3 X77.653 Y45.725 I-4.543 J-20.424 E.00431
G1 X78.744 Y45.064 F30000
; LINE_WIDTH: 0.299049
G1 F13996
G2 X78.851 Y44.875 I-2.637 J-1.614 E.00454
G1 X78.855 Y44.865 E.00021
; LINE_WIDTH: 0.24776
G2 X78.914 Y44.717 I-1.952 J-.858 E.00266
; LINE_WIDTH: 0.197126
G1 X79.01 Y44.389 E.0043
G1 X75.99 Y45.725 F30000
; LINE_WIDTH: 0.128833
G1 F13996
G3 X75.63 Y45.652 I1.562 J-8.556 E.00257
G1 X75.669 Y45.613 F30000
; LINE_WIDTH: 0.138555
G1 F13996
G1 X75.59 Y45.548 E.0008
; LINE_WIDTH: 0.108032
G1 X75.487 Y45.462 E.00071
G1 X75.669 Y45.613 F30000
; LINE_WIDTH: 0.170425
G1 F13996
G1 X75.848 Y45.747 E.00232
G1 X72.071 Y45.177 F30000
; LINE_WIDTH: 0.547082
G1 F12495.988
G1 X71.844 Y45.485 E.01572
G1 X71.576 Y45.506 E.01101
; LINE_WIDTH: 0.512719
G1 F13410.005
G1 X71.378 Y45.519 E.0076
; LINE_WIDTH: 0.486919
G1 F13996
G1 X71.17 Y45.532 E.00755
; LINE_WIDTH: 0.44687
G1 X70.156 Y45.552 E.03341
G1 X69.467 Y45.531 E.02267
; LINE_WIDTH: 0.495094
G1 F13932.691
G1 X69.125 Y45.511 E.01263
; LINE_WIDTH: 0.528868
G1 F12964.346
G1 X68.962 Y45.498 E.00647
; LINE_WIDTH: 0.549853
G1 F12427.682
G1 X68.799 Y45.485 E.00675
G1 X68.572 Y45.177 E.01582
G1 X65.071 Y45.52 F30000
; LINE_WIDTH: 0.112318
G1 F13996
G1 X64.976 Y45.591 E.00067
; LINE_WIDTH: 0.150639
G1 X64.757 Y45.747 E.00236
G1 X64.653 Y45.725 F30000
; LINE_WIDTH: 0.107479
G1 F13996
G2 X64.955 Y45.667 I-1.311 J-7.652 E.00162
G1 X62.99 Y45.725 F30000
; LINE_WIDTH: 0.128833
G1 F13996
G3 X62.63 Y45.652 I1.56 J-8.547 E.00257
G1 X62.669 Y45.613 F30000
; LINE_WIDTH: 0.170425
G1 F13996
G1 X62.848 Y45.747 E.00232
G1 X62.669 Y45.613 F30000
; LINE_WIDTH: 0.138555
G1 F13996
G1 X62.59 Y45.548 E.0008
; LINE_WIDTH: 0.108033
G1 X62.487 Y45.462 E.00071
G1 X57.822 Y45.358 F30000
; LINE_WIDTH: 0.43172
G1 F13996
G1 X57.822 Y42.358 E.09505
; WIPE_START
G1 F15000
G1 X57.822 Y44.358 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X65.45 Y44.112 Z6.8 F30000
G1 X82.82 Y43.552 Z6.8
G1 Z6.4
G1 E.8 F1800
; LINE_WIDTH: 0.409122
G1 F13996
G1 X82.899 Y43.609 E.0029
; LINE_WIDTH: 0.370242
G1 X82.977 Y43.666 E.00259
G1 X82.82 Y43.552 F30000
; LINE_WIDTH: 0.431707
G1 F13996
G1 X82.822 Y40.747 E.08884
G1 X82.871 Y35.879 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13996
G1 X82.871 Y34.251 E.05401
G1 X82.327 Y33.707 E.02551
G1 X82.259 Y33.707 E.00226
G2 X82.124 Y33.503 I-.17 J-.034 E.009
G1 X81.547 Y33.503 E.01913
G1 X78.738 Y36.312 E.13178
G3 X78.736 Y37.792 I-9.82 J.728 E.04912
G1 X81.547 Y40.603 E.13186
G1 X82.124 Y40.603 E.01913
G2 X82.258 Y40.399 I-.035 J-.169 E.00897
G1 X82.327 Y40.399 E.00231
G1 X82.871 Y39.855 E.02552
G1 X82.871 Y38.227 E.05401
G1 X82.822 Y33.358 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.429763
G1 F13996
G1 X82.82 Y30.555 E.08837
G2 X82.941 Y30.404 I-.413 J-.455 E.00613
; CHANGE_LAYER
; Z_HEIGHT: 6.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X82.82 Y30.555 E-.07354
G1 X82.821 Y32.362 E-.68646
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 33/40
; update layer progress
M73 L33
M991 S0 P32 ;notify layer change
G17
G3 Z6.8 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X70.867 Y41.622
G1 Z6.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13767
G1 X70.382 Y41.652 E.01611
G3 X70.133 Y32.454 I-.06 J-4.601 E.47517
G3 X70.633 Y32.461 I.178 J5.432 E.0166
G3 X70.926 Y41.613 I-.311 J4.59 E.44906
G1 X70.902 Y41.221 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.838 Y41.228 E.00198
G3 X70.149 Y32.846 I-.517 J-4.177 E.41689
G3 X70.608 Y32.853 I.162 J4.982 E.01411
G3 X71.106 Y41.187 I-.286 J4.199 E.37324
G1 X70.962 Y41.211 E.0045
; WIPE_START
M204 S10000
G1 X70.838 Y41.228 E-.04724
G1 X70.378 Y41.263 E-.17536
G1 X69.92 Y41.244 E-.17444
G1 X69.465 Y41.175 E-.17467
G1 X69.241 Y41.122 E-.08747
G1 X68.989 Y41.04 E-.10083
; WIPE_END
G1 E-.04 F1800
G1 X67.86 Y33.491 Z7 F30000
G1 X67.267 Y29.532 Z7
G1 Z6.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13767
G1 X68.24 Y29.224 E.03384
G3 X70.16 Y28.952 I2.225 J8.805 E.06444
G3 X73.424 Y29.547 I.103 J8.692 E.11074
G1 X73.424 Y33.113 E.11828
G1 X72.352 Y32.596 E.03948
G2 X68.496 Y32.508 I-2.031 J4.519 E.1314
G2 X67.22 Y33.113 I6.096 J14.521 E.04687
G1 X67.22 Y29.557 E.11795
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.813 J7.836 E.08027
G3 X73.032 Y29.83 I.131 J7.915 E.08977
G1 X73.032 Y32.488 E.08168
G2 X71.845 Y31.987 I-3.672 J7.037 E.03963
G2 X67.612 Y32.488 I-1.518 J5.308 E.13448
G1 X67.612 Y29.89 E.07983
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.29781
G1 X68.942 Y29.467 E-.23427
G1 X69.536 Y29.384 E-.22792
; WIPE_END
G1 E-.04 F1800
G1 X72.602 Y36.373 Z7 F30000
G1 X74.262 Y40.155 Z7
G1 Z6.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13767
G1 X74.779 Y39.083 E.03948
G2 X74.866 Y35.227 I-4.519 J-2.032 E.13141
G2 X74.262 Y33.951 I-14.525 J6.098 E.04686
G1 X77.828 Y33.951 E.11828
G3 X78.345 Y35.923 I-8.951 J3.401 E.06775
G3 X77.827 Y40.155 I-8.623 J1.094 E.14289
G1 X74.322 Y40.155 E.11629
G1 X74.886 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X75.387 Y38.576 I-7.038 J-3.672 E.03962
G2 X74.886 Y34.343 I-5.308 J-1.518 E.13448
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.317 J2.71 E.17009
G1 X74.946 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X75.136 Y39.244 E-.21001
G1 X75.387 Y38.576 E-.27108
G1 X75.546 Y37.882 E-.27054
G1 X75.549 Y37.86 E-.00837
; WIPE_END
G1 E-.04 F1800
G1 X78.769 Y30.94 Z7 F30000
G1 X78.921 Y30.614 Z7
G1 Z6.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13767
G1 X78.928 Y30.646 E.0011
G3 X76.711 Y28.454 I-2.099 J-.094 E.32148
G3 X77.054 Y28.463 I.121 J1.935 E.01138
G3 X78.911 Y30.274 I-.225 J2.089 E.09274
G1 X78.919 Y30.554 E.00929
G1 X78.527 Y30.55 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.535 Y30.629 E.00243
G3 X76.735 Y28.846 I-1.707 J-.076 E.24227
G3 X77.01 Y28.853 I.097 J1.559 E.00849
G3 X78.522 Y30.326 I-.183 J1.699 E.06988
G1 X78.525 Y30.49 E.00505
; WIPE_START
M204 S10000
G1 X78.535 Y30.629 E-.05282
G1 X78.517 Y30.779 E-.05763
G1 X78.45 Y31.074 E-.11486
G1 X78.334 Y31.351 E-.11427
G1 X78.169 Y31.606 E-.11548
G1 X77.962 Y31.827 E-.11487
G1 X77.72 Y32.008 E-.1149
G1 X77.543 Y32.097 E-.07517
; WIPE_END
G1 E-.04 F1800
G1 X75.722 Y39.509 Z7 F30000
G1 X74.722 Y43.583 Z7
G1 Z6.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13767
G1 X74.727 Y43.553 E.00102
G3 X76.711 Y41.454 I2.101 J-.001 E.10563
G3 X77.054 Y41.463 I.121 J1.935 E.01138
G3 X74.76 Y43.922 I-.225 J2.089 E.30867
G1 X74.728 Y43.643 E.00932
G1 X75.113 Y43.537 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.145 Y43.253 E.00877
G3 X76.735 Y41.846 I1.683 J.299 E.07038
G3 X77.01 Y41.853 I.097 J1.559 E.00849
G3 X75.119 Y43.596 I-.183 J1.699 E.24052
; WIPE_START
M204 S10000
G1 X75.145 Y43.253 E-.13054
G1 X75.217 Y42.96 E-.11468
G1 X75.346 Y42.688 E-.11432
G1 X75.429 Y42.56 E-.05806
G1 X75.626 Y42.33 E-.11487
G1 X75.86 Y42.139 E-.11491
G1 X76.119 Y41.994 E-.11262
; WIPE_END
G1 E-.04 F1800
G1 X68.534 Y41.141 Z7 F30000
G1 X67.22 Y40.993 Z7
G1 Z6.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13767
G1 X68.294 Y41.511 E.03955
G2 X72.147 Y41.598 I2.029 J-4.52 E.13133
G2 X73.424 Y40.993 I-6.098 J-14.525 E.04686
M73 P85 R2
G1 X73.424 Y44.559 E.11828
G3 X71.452 Y45.076 I-3.401 J-8.951 E.06775
G3 X67.22 Y44.559 I-1.094 J-8.623 E.14289
G1 X67.22 Y41.053 E.11629
G1 X67.612 Y41.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X68.799 Y42.119 I3.608 J-6.887 E.03965
G2 X73.032 Y41.617 I1.517 J-5.308 E.13446
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.317 E.17009
G1 X67.612 Y41.677 E.07983
; WIPE_START
M204 S10000
G1 X68.35 Y41.962 E-.3005
G1 X68.799 Y42.119 E-.1809
G1 X69.258 Y42.235 E-.18006
G1 X69.515 Y42.27 E-.09854
; WIPE_END
G1 E-.04 F1800
G1 X65.914 Y43.46 Z7 F30000
G1 Z6.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13767
G1 X65.928 Y43.646 E.00618
G3 X63.711 Y41.454 I-2.099 J-.094 E.32148
G3 X64.054 Y41.463 I.121 J1.935 E.01138
G3 X65.911 Y43.274 I-.225 J2.089 E.09274
G1 X65.913 Y43.4 E.00419
G1 X65.527 Y43.45 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.535 Y43.477 E.00086
G3 X63.735 Y41.846 I-1.707 J.075 E.24693
G3 X64.01 Y41.853 I.097 J1.559 E.00849
G3 X65.495 Y43.177 I-.183 J1.699 E.06522
G1 X65.52 Y43.391 E.00663
; WIPE_START
M204 S10000
G1 X65.535 Y43.477 E-.0333
G1 X65.517 Y43.779 E-.11506
G1 X65.49 Y43.928 E-.05747
G1 X65.407 Y44.191 E-.10488
G1 X65.257 Y44.483 E-.12479
G1 X65.07 Y44.721 E-.11489
G1 X64.845 Y44.923 E-.11484
G1 X64.633 Y45.054 E-.09477
; WIPE_END
G1 E-.04 F1800
G1 X62.8 Y40.107 Z7 F30000
G1 Z6.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13767
G1 X62.492 Y39.135 E.03384
G3 X62.299 Y38.183 I9.276 J-2.381 E.03223
G3 X62.816 Y33.951 I8.625 J-1.094 E.14289
G1 X66.381 Y33.951 E.11828
G1 X65.864 Y35.025 E.03955
G2 X65.777 Y38.879 I4.521 J2.03 E.13134
G2 X66.381 Y40.155 I14.549 J-6.11 E.04686
G1 X62.825 Y40.155 E.11795
G1 X63.099 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.317 J-2.71 E.17009
G1 X65.757 Y34.343 E.08168
G2 X65.256 Y35.53 I7.025 J3.667 E.03963
G2 X65.757 Y39.763 I5.307 J1.518 E.13448
G1 X63.159 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X62.87 Y39.034 E-.2978
G1 X62.736 Y38.433 E-.23402
G1 X62.652 Y37.839 E-.22818
; WIPE_END
G1 E-.04 F1800
G1 X65.601 Y31.667 Z7 F30000
G1 Z6.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13767
G1 X65.589 Y31.699 E.00113
G3 X63.711 Y28.454 I-1.761 J-1.147 E.28436
G3 X64.054 Y28.463 I.121 J1.935 E.01138
G3 X65.775 Y31.343 I-.225 J2.089 E.1289
G1 X65.63 Y31.614 E.0102
G1 X65.156 Y31.612 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.072 Y31.723 E.00428
G3 X63.735 Y28.846 I-1.245 J-1.171 E.20498
G3 X64.01 Y28.853 I.097 J1.559 E.00849
G3 X65.26 Y31.485 I-.183 J1.699 E.10718
G1 X65.194 Y31.565 E.00319
; WIPE_START
M204 S10000
G1 X65.072 Y31.723 E-.07574
G1 X64.845 Y31.923 E-.11494
G1 X64.588 Y32.082 E-.1149
G1 X64.307 Y32.193 E-.11487
G1 X64.012 Y32.253 E-.11431
G1 X63.708 Y32.259 E-.11544
G1 X63.423 Y32.215 E-.1098
; WIPE_END
G1 E-.04 F1800
G1 X60.575 Y39.296 Z7 F30000
G1 X58.22 Y45.155 Z7
G1 Z6.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13767
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.019 J-1.606 E.08238
G1 X61.424 Y30.537 E.43229
G2 X59.837 Y28.951 I-1.606 J.019 E.08238
G1 X58.22 Y28.951 E.05367
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12592
G1 X77.902 Y28.158 E.67929
G3 X79.22 Y29.564 I-.089 J1.405 E.07041
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.944 Y30.175 I.191 J1.792 E.01734
G3 X83.22 Y30.569 I-.135 J.388 E.01702
G1 X83.22 Y43.537 E.43018
G3 X82.806 Y43.951 I-.402 J.012 E.02174
G1 X82.424 Y43.951 E.01268
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.11911
G3 X77.81 Y45.951 I-1.401 J.008 E.07356
G1 X57.424 Y45.951 E.67626
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.009 J-1.213 E.05802
G1 X61.032 Y30.547 E.39979
G2 X59.827 Y29.343 I-1.213 J.009 E.05802
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X77.929 Y27.767 E.64211
G3 X79.612 Y29.557 I-.119 J1.798 E.08307
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.904 Y29.767 I.392 J8.336 E.02682
G3 X83.612 Y30.558 I-.1 J.801 E.03558
G1 X83.612 Y43.547 E.39911
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.0985
G3 X77.817 Y46.343 I-1.793 J.001 E.08661
G1 X57.032 Y46.343 E.63869
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46247
G1 X60.073 Y44.737 E-.09406
G1 X60.316 Y44.658 E-.0968
G1 X60.533 Y44.532 E-.09547
G1 X60.556 Y44.513 E-.01121
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z7 F30000
G1 Z6.6
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.43172
G1 F13767
G1 X57.822 Y42.358 E.09505
G1 X57.822 Y45.358 F30000
; LINE_WIDTH: 0.470633
G1 F13767
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432112
G2 X59.853 Y45.553 I.913 J-71.927 E.05826
G1 X60.021 Y45.548 E.00532
; LINE_WIDTH: 0.471942
G2 X60.524 Y45.494 I-.415 J-6.243 E.0177
G1 X61.659 Y44.764 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13767
G1 X61.569 Y44.803 E.00301
G1 X61.411 Y44.722 E.00544
G1 X61.142 Y45.047 E.01299
G1 X60.884 Y45.223 E.00959
G1 X60.928 Y45.559 E.0104
G1 X62.016 Y45.559 E.03343
G1 X61.992 Y45.437 E.0038
G1 X62.09 Y45.319 E.00472
G1 X61.761 Y44.95 E.0152
G1 X61.688 Y44.816 E.00467
G1 X61.512 Y45.163 F30000
; LINE_WIDTH: 0.38428
G1 F13767
G1 X61.448 Y45.2 E.00206
G1 X61.497 Y45.228 E.00157
G1 X61.487 Y44.314 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.11469
G1 F13767
G1 X61.591 Y44.13 E.00123
G1 X61.646 Y42.719 F30000
; LINE_WIDTH: 0.145222
G1 F13767
G3 X61.745 Y42.463 I.391 J.003 E.00234
; LINE_WIDTH: 0.113361
G1 X61.805 Y42.377 E.0006
; LINE_WIDTH: 0.0975828
G1 X61.827 Y42.348 E.00016
G1 X62.487 Y45.463 F30000
; LINE_WIDTH: 0.10804
G1 F13767
G1 X62.59 Y45.548 E.00071
; LINE_WIDTH: 0.138552
G1 X62.669 Y45.613 E.0008
; LINE_WIDTH: 0.170422
G1 X62.848 Y45.747 E.00232
G1 X62.992 Y45.725 F30000
; LINE_WIDTH: 0.126786
G1 F13767
G3 X62.631 Y45.653 I1.221 J-7.017 E.00252
G1 X64.757 Y45.747 F30000
; LINE_WIDTH: 0.150629
G1 F13767
G1 X64.976 Y45.591 E.00236
; LINE_WIDTH: 0.112305
G1 X65.071 Y45.52 E.00067
G1 X66.871 Y42.907 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13767
G1 X66.871 Y41.278 E.05401
G1 X66.096 Y40.503 E.03637
G1 X66.372 Y40.503 E.00915
G1 X66.574 Y40.8 E.01192
G1 X65.55 Y41.825 E.04806
G2 X64.116 Y41.12 I-1.773 J1.798 E.0539
G1 X66.65 Y40.191 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114891
G1 F13767
G1 X66.764 Y40.358 E.00119
G1 X67.016 Y40.612 F30000
; LINE_WIDTH: 0.114252
G1 F13767
G1 X67.188 Y40.726 E.0012
; WIPE_START
G1 F15000
G1 X67.016 Y40.612 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.572 Y45.177 Z7 F30000
G1 Z6.6
G1 E.8 F1800
; LINE_WIDTH: 0.549848
G1 F12427.797
G1 X68.799 Y45.485 E.01582
G1 X68.962 Y45.498 E.00675
; LINE_WIDTH: 0.528868
G1 F12964.346
G1 X69.125 Y45.511 E.00647
; LINE_WIDTH: 0.495094
G1 F13767
G1 X69.467 Y45.531 E.01263
; LINE_WIDTH: 0.446822
G1 X70.156 Y45.552 E.02266
G1 X71.167 Y45.532 E.03331
; LINE_WIDTH: 0.493987
G1 X71.508 Y45.512 E.01256
; LINE_WIDTH: 0.528116
G1 F12984.448
G1 X71.681 Y45.498 E.00684
; LINE_WIDTH: 0.554969
G1 F12303.526
G1 X71.844 Y45.485 E.00682
; LINE_WIDTH: 0.541136
G1 F12645.117
G1 X72.071 Y45.176 E.01557
G1 X75.487 Y45.463 F30000
; LINE_WIDTH: 0.108039
G1 F13767
G1 X75.59 Y45.548 E.00071
; LINE_WIDTH: 0.138552
G1 X75.669 Y45.613 E.0008
; LINE_WIDTH: 0.170422
G1 X75.848 Y45.747 E.00232
G1 X75.992 Y45.725 F30000
; LINE_WIDTH: 0.126786
G1 F13767
G3 X75.631 Y45.653 I1.223 J-7.023 E.00252
G1 X77.66 Y45.731 F30000
; LINE_WIDTH: 0.183543
G1 F13767
G2 X78.552 Y45.497 I-4.817 J-20.159 E.01057
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.3353
G1 F13767
G2 X78.733 Y45.08 I-.791 J-1.295 E.01507
G1 X78.744 Y45.064 E.00045
; LINE_WIDTH: 0.29906
G2 X78.851 Y44.875 I-2.629 J-1.609 E.00454
G1 X78.855 Y44.865 E.00021
; LINE_WIDTH: 0.247727
G2 X78.914 Y44.717 I-1.964 J-.862 E.00266
; LINE_WIDTH: 0.196005
G1 X79.008 Y44.389 E.00426
G1 X78.994 Y44.386 F30000
; LINE_WIDTH: 0.10231
G1 F13767
G3 X78.826 Y45.197 I-19.496 J-3.613 E.00401
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.29314
G1 F13767
G3 X78.139 Y45.583 I-1.035 J-1.797 E.00317
; LINE_WIDTH: 0.260965
G1 X78.064 Y45.616 E.00146
; LINE_WIDTH: 0.235847
G1 X77.705 Y45.747 E.00602
G1 X78.994 Y42.724 F30000
; LINE_WIDTH: 0.12282
G1 F13767
G2 X78.927 Y42.39 I-9.11 J1.638 E.00222
G1 X78.907 Y42.446 F30000
; LINE_WIDTH: 0.165043
G1 F13767
G1 X79.016 Y42.599 E.00187
G1 X78.907 Y42.446 F30000
; LINE_WIDTH: 0.138759
G1 F13767
G1 X78.834 Y42.353 E.00092
; LINE_WIDTH: 0.112298
G1 X78.761 Y42.261 E.00067
G1 X76.176 Y40.503 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13767
G1 X74.547 Y40.503 E.05401
G1 X73.772 Y41.279 E.03637
G1 X73.772 Y41.002 E.00918
G1 X74.07 Y40.802 E.01192
G1 X75.089 Y41.82 E.0478
G2 X74.395 Y43.259 I1.802 J1.756 E.05391
G1 X73.455 Y40.726 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.11459
G1 F13767
G1 X73.627 Y40.61 E.00121
G1 X73.809 Y40.358 F30000
; LINE_WIDTH: 0.120448
G1 F13767
G1 X73.91 Y40.315 E.0007
G1 X73.995 Y40.185 E.00098
; WIPE_START
G1 F15000
G1 X73.91 Y40.315 E-.44432
G1 X73.809 Y40.358 E-.31568
; WIPE_END
G1 E-.04 F1800
G1 X73.995 Y33.921 Z7 F30000
G1 Z6.6
G1 E.8 F1800
; LINE_WIDTH: 0.120413
G1 F13767
G1 X73.91 Y33.791 E.00098
G1 X73.81 Y33.747 E.00069
G1 X73.627 Y33.495 F30000
; LINE_WIDTH: 0.114308
G1 F13767
G1 X73.455 Y33.38 E.0012
G1 X74.395 Y30.847 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13767
G2 X75.089 Y32.285 I2.49 J-.314 E.05392
G1 X74.071 Y33.304 E.04777
G1 X73.772 Y33.104 E.01192
G1 X73.772 Y32.827 E.00918
G1 X74.547 Y33.603 E.03637
G1 X76.176 Y33.603 E.05401
G1 X78.761 Y31.845 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112684
G1 F13767
G1 X78.835 Y31.75 E.00069
; LINE_WIDTH: 0.139929
G1 X78.91 Y31.655 E.00096
; LINE_WIDTH: 0.166088
G1 X79.016 Y31.505 E.00184
G1 X78.994 Y31.386 F30000
; LINE_WIDTH: 0.102692
G1 F13767
G3 X78.929 Y31.715 I-7.7 J-1.354 E.00163
G1 X78.994 Y29.724 F30000
; LINE_WIDTH: 0.124265
G1 F13767
G2 X78.821 Y28.901 I-22.709 J4.349 E.00558
G1 X78.744 Y29.042 F30000
; LINE_WIDTH: 0.335438
G1 F13767
G1 X78.734 Y29.027 E.00044
G2 X78.277 Y28.595 I-1.247 J.863 E.01509
; LINE_WIDTH: 0.293168
G2 X78.14 Y28.523 I-1.031 J1.79 E.00316
; LINE_WIDTH: 0.260952
G1 X78.064 Y28.49 E.00146
; LINE_WIDTH: 0.236717
G1 X77.704 Y28.359 E.00605
G1 X77.659 Y28.377 F30000
; LINE_WIDTH: 0.179422
G1 F13767
G3 X78.584 Y28.635 I-1.749 J8.063 E.01069
G1 X78.744 Y29.042 F30000
; LINE_WIDTH: 0.299033
G1 F13767
G3 X78.851 Y29.231 I-2.621 J1.604 E.00454
G1 X78.855 Y29.241 E.00021
; LINE_WIDTH: 0.247713
G3 X78.914 Y29.389 I-1.956 J.859 E.00266
; LINE_WIDTH: 0.197126
G1 X79.011 Y29.721 E.00435
G1 X75.99 Y28.38 F30000
; LINE_WIDTH: 0.128849
G1 F13767
G2 X75.63 Y28.454 I1.465 J8.047 E.00258
G1 X75.669 Y28.493 F30000
; LINE_WIDTH: 0.170463
G1 F13767
G1 X75.848 Y28.358 E.00233
G1 X75.669 Y28.493 F30000
; LINE_WIDTH: 0.138843
G1 F13767
G1 X75.578 Y28.568 E.00092
; LINE_WIDTH: 0.112315
G1 X75.486 Y28.643 E.00067
G1 X72.071 Y28.929 F30000
; LINE_WIDTH: 0.547646
G1 F12482.026
G1 X71.844 Y28.621 E.01575
; LINE_WIDTH: 0.554962
G1 F12303.68
G1 X71.681 Y28.608 E.00681
; LINE_WIDTH: 0.528118
G1 F12984.399
G1 X71.509 Y28.594 E.00683
; LINE_WIDTH: 0.494009
G1 F13767
G1 X71.167 Y28.574 E.01257
; LINE_WIDTH: 0.446822
G1 X70.156 Y28.554 E.03331
G1 X69.467 Y28.574 E.02266
; LINE_WIDTH: 0.495072
G1 X69.125 Y28.595 E.01262
; LINE_WIDTH: 0.528866
G1 F12964.424
G1 X68.962 Y28.608 E.00647
; LINE_WIDTH: 0.549492
G1 F12436.533
G1 X68.799 Y28.621 E.00675
G1 X68.572 Y28.929 E.0158
G1 X65.071 Y28.586 F30000
; LINE_WIDTH: 0.112321
G1 F13767
G1 X64.977 Y28.515 E.00067
; LINE_WIDTH: 0.150642
G1 X64.757 Y28.358 E.00236
G1 X62.99 Y28.38 F30000
; LINE_WIDTH: 0.128848
G1 F13767
G2 X62.63 Y28.454 I1.463 J8.038 E.00258
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.170463
G1 F13767
G1 X62.848 Y28.358 E.00233
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.138843
G1 F13767
G1 X62.578 Y28.568 E.00092
; LINE_WIDTH: 0.112315
G1 X62.486 Y28.643 E.00067
G1 X61.677 Y29.31 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13767
G1 X61.81 Y29.08 E.00815
G1 X62.093 Y28.783 E.01261
G1 X62.002 Y28.665 E.00457
G1 X62.023 Y28.548 E.00368
G1 X60.932 Y28.548 E.03354
G1 X60.887 Y28.885 E.01046
G1 X61.208 Y29.129 E.01237
G1 X61.383 Y29.347 E.00861
G1 X61.571 Y29.254 E.00643
G1 X61.624 Y29.282 E.00185
G1 X61.469 Y29.759 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114529
G1 F13767
G3 X61.559 Y29.936 I-.43 J.33 E.00116
G1 X61.564 Y30.003 E.0004
G1 X61.627 Y31.471 F30000
; LINE_WIDTH: 0.146548
G1 F13767
G1 X61.758 Y31.662 E.00196
; LINE_WIDTH: 0.112299
G1 X61.827 Y31.758 E.00067
G1 X64.115 Y32.976 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13767
G2 X65.551 Y32.283 I-.243 J-2.339 E.05399
G1 X66.573 Y33.304 E.04792
G1 X66.372 Y33.603 E.01193
G1 X66.096 Y33.603 E.00915
G1 X66.871 Y32.827 E.03637
G1 X66.871 Y31.199 E.05401
G1 X67.188 Y33.379 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.11426
G1 F13767
G1 X67.016 Y33.494 E.0012
G1 X66.763 Y33.747 F30000
; LINE_WIDTH: 0.114453
G1 F13767
G1 X66.65 Y33.915 E.00118
; WIPE_START
G1 F15000
G1 X66.763 Y33.747 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.198 Y35.303 Z7 F30000
G1 Z6.6
G1 E.8 F1800
; LINE_WIDTH: 0.547616
G1 F12482.763
G1 X61.89 Y35.531 E.01574
; LINE_WIDTH: 0.554958
G1 F12303.794
G1 X61.877 Y35.694 E.00681
; LINE_WIDTH: 0.528116
G1 F12984.44
G1 X61.863 Y35.866 E.00683
; LINE_WIDTH: 0.494009
G1 F13767
G1 X61.843 Y36.207 E.01257
; LINE_WIDTH: 0.446822
G1 X61.822 Y37.219 E.03331
G1 X61.843 Y37.907 E.02266
; LINE_WIDTH: 0.495072
G1 X61.864 Y38.249 E.01262
; LINE_WIDTH: 0.528866
G1 F12964.424
G1 X61.877 Y38.412 E.00647
; LINE_WIDTH: 0.545277
G1 F12540.887
G1 X61.89 Y38.575 E.00669
G1 X62.199 Y38.802 E.01569
; WIPE_START
G1 X61.89 Y38.575 E-.53284
G1 X61.877 Y38.412 E-.22716
; WIPE_END
G1 E-.04 F1800
G1 X57.909 Y31.892 Z7 F30000
G1 X57.822 Y31.747 Z7
G1 Z6.6
G1 E.8 F1800
; LINE_WIDTH: 0.43172
G1 F13767
G1 X57.822 Y28.747 E.09505
; LINE_WIDTH: 0.470635
G1 X57.855 Y28.586 E.00573
G1 X57.935 Y28.57 E.00287
; LINE_WIDTH: 0.448395
G1 X58.016 Y28.553 E.00272
; LINE_WIDTH: 0.432212
G3 X59.853 Y28.553 I.913 J71.999 E.05828
G1 X60.042 Y28.558 E.00599
; LINE_WIDTH: 0.473584
G3 X60.528 Y28.612 I-.292 J4.9 E.01717
; WIPE_START
G1 F14628.596
G1 X60.042 Y28.558 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X67.65 Y29.168 Z7 F30000
G1 X82.926 Y30.393 Z7
G1 Z6.6
G1 E.8 F1800
; LINE_WIDTH: 0.430335
G1 F13767
G1 X82.82 Y30.555 E.0061
G1 X82.822 Y33.358 E.0885
G1 X82.871 Y38.227 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13767
G1 X82.871 Y39.855 E.05401
G1 X82.327 Y40.399 E.02552
G1 X82.258 Y40.399 E.00231
G3 X82.124 Y40.603 I-.169 J.035 E.00897
G1 X81.547 Y40.603 E.01913
G1 X78.736 Y37.792 E.13186
G2 X78.736 Y36.314 I-8.013 J-.739 E.04909
G1 X81.547 Y33.503 E.13186
G1 X82.124 Y33.503 E.01913
G3 X82.258 Y33.707 I-.035 J.169 E.00899
G1 X82.327 Y33.707 E.0023
G1 X82.871 Y34.251 E.02551
G1 X82.871 Y35.879 E.05401
G1 X82.822 Y40.747 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.431707
G1 F13767
G1 X82.82 Y43.552 E.08884
; LINE_WIDTH: 0.409177
G1 X82.899 Y43.609 E.0029
; LINE_WIDTH: 0.370435
G1 X82.977 Y43.666 E.00259
; CHANGE_LAYER
; Z_HEIGHT: 6.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X82.899 Y43.609 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 34/40
; update layer progress
M73 L34
M991 S0 P33 ;notify layer change
G17
G3 Z7 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X70.905 Y41.617
G1 Z6.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13666
G1 X70.886 Y41.619 E.00065
G3 X70.133 Y32.454 I-.564 J-4.567 E.49199
G3 X70.633 Y32.461 I.18 J5.323 E.01661
G3 X71.38 Y41.53 I-.311 J4.591 E.43378
G1 X70.964 Y41.606 E.01403
G1 X70.917 Y41.217 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.838 Y41.23 E.00246
G3 X70.149 Y32.846 I-.516 J-4.178 E.41692
G3 X70.608 Y32.853 I.163 J4.884 E.01411
G3 X71.29 Y41.148 I-.286 J4.2 E.3675
G1 X70.976 Y41.206 E.00982
; WIPE_START
M204 S10000
G1 X70.838 Y41.23 E-.05325
G1 X70.379 Y41.263 E-.17468
G1 X69.92 Y41.244 E-.17478
G1 X69.465 Y41.175 E-.17473
G1 X69.02 Y41.057 E-.17502
G1 X69.001 Y41.05 E-.00754
; WIPE_END
G1 E-.04 F1800
G1 X67.865 Y33.502 Z7.2 F30000
G1 X67.267 Y29.532 Z7.2
G1 Z6.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13666
G1 X68.24 Y29.224 E.03384
G3 X70.16 Y28.952 I2.225 J8.803 E.06443
G3 X73.424 Y29.547 I.103 J8.693 E.11074
G1 X73.424 Y33.113 E.11828
G1 X72.349 Y32.595 E.03957
G2 X68.292 Y32.596 I-2.028 J4.472 E.13875
G1 X67.22 Y33.113 E.03949
G1 X67.22 Y29.557 E.11796
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.813 J7.835 E.08027
G3 X73.032 Y29.83 I.131 J7.916 E.08977
G1 X73.032 Y32.488 E.08168
G2 X71.846 Y31.987 I-3.666 J7.023 E.03961
G2 X67.612 Y32.488 I-1.519 J5.306 E.1345
G1 X67.612 Y29.89 E.07984
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.29788
G1 X68.942 Y29.467 E-.23422
G1 X69.536 Y29.384 E-.22791
; WIPE_END
G1 E-.04 F1800
G1 X72.602 Y36.373 Z7.2 F30000
G1 X74.262 Y40.155 Z7.2
G1 Z6.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13666
G1 X74.78 Y39.081 E.03956
G2 X74.866 Y35.227 I-4.52 J-2.029 E.13134
G2 X74.262 Y33.951 I-14.473 J6.075 E.04686
G1 X77.827 Y33.951 E.11828
G3 X78.345 Y35.923 I-8.928 J3.395 E.06775
G3 X77.828 Y40.155 I-8.624 J1.094 E.1429
G1 X74.322 Y40.155 E.11629
G1 X74.886 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X75.46 Y38.309 I-5.584 J-3.042 E.04816
G2 X74.886 Y34.343 I-5.416 J-1.241 E.12596
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.316 J2.71 E.17009
G1 X74.946 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X75.215 Y39.061 E-.28555
G1 X75.387 Y38.577 E-.19532
G1 X75.46 Y38.309 E-.10559
G1 X75.54 Y37.859 E-.17354
; WIPE_END
G1 E-.04 F1800
G1 X78.773 Y30.945 Z7.2 F30000
G1 X78.914 Y30.645 Z7.2
G1 Z6.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13666
G1 X78.91 Y30.832 E.00621
G3 X76.707 Y28.454 I-2.083 J-.28 E.3152
M73 P86 R2
G3 X77.054 Y28.463 I.124 J1.955 E.01151
G3 X78.927 Y30.46 I-.226 J2.089 E.09891
G1 X78.918 Y30.585 E.00416
G1 X78.527 Y30.552 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.534 Y30.629 E.00236
G3 X76.731 Y28.846 I-1.707 J-.076 E.24219
G3 X77.01 Y28.853 I.099 J1.578 E.0086
G3 X78.521 Y30.326 I-.184 J1.699 E.06986
G1 X78.525 Y30.492 E.00512
; WIPE_START
M204 S10000
G1 X78.534 Y30.629 E-.0519
G1 X78.517 Y30.779 E-.05761
G1 X78.49 Y30.928 E-.05748
G1 X78.406 Y31.195 E-.1062
G1 X78.257 Y31.483 E-.1235
G1 X78.07 Y31.721 E-.11487
G1 X77.845 Y31.923 E-.11486
G1 X77.588 Y32.082 E-.11487
G1 X77.542 Y32.1 E-.01872
; WIPE_END
G1 E-.04 F1800
G1 X69.915 Y31.824 Z7.2 F30000
G1 X65.601 Y31.667 Z7.2
G1 Z6.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13666
G1 X65.589 Y31.699 E.00111
G3 X63.707 Y28.454 I-1.761 J-1.146 E.28428
G3 X64.054 Y28.463 I.124 J1.955 E.01151
G3 X65.773 Y31.346 I-.226 J2.089 E.12899
G1 X65.629 Y31.615 E.01009
G1 X65.153 Y31.616 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.072 Y31.723 E.00411
G3 X63.731 Y28.846 I-1.245 J-1.171 E.20491
G3 X64.01 Y28.853 I.099 J1.578 E.0086
G3 X65.259 Y31.485 I-.184 J1.699 E.10716
G1 X65.19 Y31.57 E.00336
; WIPE_START
M204 S10000
G1 X65.072 Y31.723 E-.07357
G1 X64.845 Y31.923 E-.11494
G1 X64.588 Y32.082 E-.11487
G1 X64.307 Y32.193 E-.11488
G1 X64.012 Y32.253 E-.1144
G1 X63.708 Y32.259 E-.11535
G1 X63.417 Y32.214 E-.11198
; WIPE_END
G1 E-.04 F1800
G1 X62.823 Y39.823 Z7.2 F30000
G1 X62.801 Y40.107 Z7.2
G1 Z6.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13666
G1 X62.492 Y39.135 E.03384
G3 X62.299 Y38.183 I9.252 J-2.375 E.03222
G3 X62.816 Y33.951 I8.624 J-1.094 E.1429
G1 X66.381 Y33.951 E.11828
G1 X65.864 Y35.025 E.03955
G2 X65.777 Y38.879 I4.52 J2.03 E.13135
G2 X66.375 Y40.155 I16.804 J-7.094 E.04676
G1 X62.826 Y40.155 E.11773
G1 X63.099 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.316 J-2.71 E.17009
G1 X65.757 Y34.343 E.08168
G2 X65.044 Y36.697 I4.931 J2.78 E.07618
G2 X65.755 Y39.763 I5.761 J.28 E.09796
G1 X63.159 Y39.763 E.07976
; WIPE_START
M204 S10000
G1 X62.87 Y39.034 E-.29788
G1 X62.736 Y38.433 E-.2342
G1 X62.652 Y37.839 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X65.921 Y43.614 Z7.2 F30000
G1 Z6.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13666
G1 X65.927 Y43.646 E.00109
G3 X63.707 Y41.454 I-2.099 J-.094 E.32138
G3 X64.054 Y41.463 I.124 J1.955 E.01151
G3 X65.91 Y43.274 I-.226 J2.089 E.09272
G1 X65.919 Y43.554 E.00928
G1 X65.522 Y43.453 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.534 Y43.629 E.00542
G3 X63.731 Y41.846 I-1.707 J-.076 E.24219
G3 X64.01 Y41.853 I.099 J1.578 E.0086
G3 X65.521 Y43.326 I-.184 J1.699 E.06987
G1 X65.522 Y43.393 E.00205
; WIPE_START
M204 S10000
G1 X65.534 Y43.629 E-.08979
G1 X65.517 Y43.779 E-.05759
G1 X65.49 Y43.928 E-.05753
G1 X65.406 Y44.195 E-.10617
G1 X65.257 Y44.483 E-.1235
G1 X65.07 Y44.721 E-.11486
G1 X64.845 Y44.923 E-.11486
G1 X64.631 Y45.055 E-.09569
; WIPE_END
G1 E-.04 F1800
G1 X67.22 Y40.993 Z7.2 F30000
G1 Z6.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13666
G1 X68.294 Y41.511 E.03956
G2 X72.384 Y41.494 I2.027 J-4.468 E.13996
G1 X73.424 Y40.993 E.03828
G1 X73.424 Y44.559 E.11828
G3 X71.452 Y45.076 I-3.395 J-8.928 E.06775
G3 X67.22 Y44.559 I-1.094 J-8.623 E.1429
G1 X67.22 Y41.053 E.11629
G1 X67.612 Y41.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X68.131 Y41.868 E.01773
G2 X72.547 Y41.851 I2.189 J-4.826 E.13996
G1 X73.032 Y41.617 E.01652
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.316 E.17009
G1 X67.612 Y41.677 E.07983
; WIPE_START
M204 S10000
G1 X68.131 Y41.868 E-.2104
G1 X68.799 Y42.119 E-.27093
G1 X69.259 Y42.235 E-.18039
G1 X69.515 Y42.27 E-.09829
; WIPE_END
G1 E-.04 F1800
G1 X74.722 Y43.583 Z7.2 F30000
G1 Z6.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13666
G1 X74.726 Y43.553 E.00101
G3 X76.707 Y41.454 I2.101 J-.001 E.10553
G3 X77.054 Y41.463 I.124 J1.955 E.01151
G3 X74.759 Y43.922 I-.226 J2.089 E.30864
G1 X74.728 Y43.643 E.00932
G1 X75.113 Y43.532 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.144 Y43.253 E.00864
G3 X76.731 Y41.846 I1.683 J.3 E.0703
G3 X77.01 Y41.853 I.099 J1.578 E.0086
G3 X75.118 Y43.592 I-.184 J1.699 E.24062
; WIPE_START
M204 S10000
G1 X75.144 Y43.253 E-.12912
G1 X75.171 Y43.104 E-.05748
G1 X75.276 Y42.821 E-.11485
G1 X75.429 Y42.56 E-.11482
G1 X75.626 Y42.33 E-.11491
G1 X75.86 Y42.139 E-.1149
G1 X76.122 Y41.993 E-.11392
; WIPE_END
G1 E-.04 F1800
G1 X68.605 Y43.32 Z7.2 F30000
G1 X58.22 Y45.155 Z7.2
G1 Z6.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13666
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.019 J-1.606 E.08238
G1 X61.424 Y30.537 E.43229
G2 X59.837 Y28.951 I-1.606 J.019 E.08238
G1 X58.22 Y28.951 E.05367
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12592
G1 X77.926 Y28.159 E.6801
G3 X79.22 Y29.564 I-.116 J1.404 E.0696
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.944 Y30.175 I.191 J1.79 E.01734
G3 X83.22 Y30.569 I-.133 J.386 E.01703
G1 X83.22 Y43.537 E.43019
G3 X82.806 Y43.951 I-.402 J.012 E.02174
G1 X82.424 Y43.951 E.01268
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.11911
G3 X77.81 Y45.951 I-1.401 J.008 E.07356
G1 X57.424 Y45.951 E.67626
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.009 J-1.213 E.05802
G1 X61.032 Y30.547 E.3998
G2 X59.827 Y29.343 I-1.213 J.009 E.05802
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X77.955 Y27.768 E.64293
G3 X79.612 Y29.557 I-.148 J1.798 E.08225
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.904 Y29.767 I.392 J8.323 E.02682
G3 X83.612 Y30.558 I-.094 J.796 E.03563
G1 X83.612 Y43.547 E.39911
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.0985
G3 X77.817 Y46.343 I-1.793 J.001 E.08661
G1 X57.032 Y46.343 E.63869
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46248
G1 X60.091 Y44.732 E-.101
G1 X60.314 Y44.659 E-.08912
G1 X60.427 Y44.601 E-.04814
G1 X60.553 Y44.509 E-.05927
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z7.2 F30000
G1 Z6.8
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.43172
G1 F13666
G1 X57.822 Y42.358 E.09505
G1 X57.822 Y45.358 F30000
; LINE_WIDTH: 0.470633
G1 F13666
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432138
G2 X59.853 Y45.553 I.913 J-71.999 E.05827
G1 X60.027 Y45.548 E.00551
; LINE_WIDTH: 0.474326
G2 X60.528 Y45.494 I-.52 J-7.142 E.01772
G1 X61.677 Y44.796 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13666
G1 X61.55 Y44.849 E.00422
G1 X61.385 Y44.759 E.00578
G1 X61.139 Y45.051 E.01171
G1 X60.888 Y45.226 E.00941
G1 X60.932 Y45.559 E.01031
G1 X62.02 Y45.559 E.03344
G1 X61.997 Y45.433 E.00394
G3 X62.089 Y45.319 I.45 J.27 E.00452
G1 X61.781 Y44.986 E.01393
G1 X61.706 Y44.849 E.00482
G1 X61.469 Y44.347 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114632
G1 F13666
G1 X61.558 Y44.199 E.00101
G1 X61.564 Y44.102 E.00056
G1 X61.627 Y42.635 F30000
; LINE_WIDTH: 0.146588
G1 F13666
G1 X61.759 Y42.443 E.00196
; LINE_WIDTH: 0.112324
G1 X61.828 Y42.347 E.00067
G1 X64.116 Y41.12 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13666
G3 X65.55 Y41.825 I-.34 J2.502 E.0539
G1 X66.571 Y40.803 E.04793
G3 X66.367 Y40.503 I.253 J-.392 E.01236
G1 X66.096 Y40.503 E.009
G1 X66.871 Y41.279 E.03637
G1 X66.871 Y42.907 E.05401
G1 X67.188 Y40.726 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114229
G1 F13666
G1 X67.016 Y40.612 E.0012
G1 X66.758 Y40.358 F30000
; LINE_WIDTH: 0.115492
G1 F13666
G1 X66.633 Y40.169 E.00134
; WIPE_START
G1 F15000
G1 X66.758 Y40.358 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.198 Y38.802 Z7.2 F30000
G1 Z6.8
G1 E.8 F1800
; LINE_WIDTH: 0.549808
G1 F12428.785
G1 X61.89 Y38.575 E.01581
G1 X61.877 Y38.412 E.00675
; LINE_WIDTH: 0.528875
G1 F12964.164
G1 X61.864 Y38.249 E.00647
; LINE_WIDTH: 0.495081
G1 F13666
G1 X61.843 Y37.907 E.01263
; LINE_WIDTH: 0.446822
G1 X61.822 Y37.219 E.02266
G1 X61.843 Y36.207 E.03331
; LINE_WIDTH: 0.494009
G1 X61.863 Y35.866 E.01257
; LINE_WIDTH: 0.52812
G1 F12984.336
G1 X61.877 Y35.694 E.00683
; LINE_WIDTH: 0.554969
G1 F12303.507
G1 X61.89 Y35.531 E.00682
; LINE_WIDTH: 0.547707
G1 F12480.532
G1 X62.198 Y35.303 E.01575
G1 X61.828 Y31.758 F30000
; LINE_WIDTH: 0.112309
G1 F13666
G1 X61.758 Y31.662 E.00067
; LINE_WIDTH: 0.146595
G1 X61.627 Y31.471 E.00196
G1 X61.593 Y29.968 F30000
; LINE_WIDTH: 0.116558
G1 F13666
G1 X61.469 Y29.759 E.00145
G1 X61.67 Y29.306 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13666
G1 X61.807 Y29.083 E.00802
G1 X62.093 Y28.783 E.01277
G1 X62.002 Y28.665 E.00457
G1 X62.024 Y28.548 E.00367
G1 X60.932 Y28.548 E.03355
G1 X60.888 Y28.875 E.01015
G1 X61.291 Y29.203 E.01596
G1 X61.395 Y29.34 E.00528
G1 X61.567 Y29.254 E.00591
G1 X61.617 Y29.279 E.0017
G1 X62.487 Y28.643 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112268
G1 F13666
G1 X62.578 Y28.568 E.00067
; LINE_WIDTH: 0.13875
G1 X62.669 Y28.493 E.00092
; LINE_WIDTH: 0.170361
G1 X62.848 Y28.358 E.00233
G1 X62.99 Y28.38 F30000
; LINE_WIDTH: 0.128819
G1 F13666
G2 X62.63 Y28.455 I1.429 J7.859 E.00257
G1 X60.528 Y28.612 F30000
; LINE_WIDTH: 0.473554
G1 F13666
G2 X60.042 Y28.558 I-.777 J4.832 E.01717
; LINE_WIDTH: 0.432211
G1 X59.853 Y28.553 E.00598
G2 X58.016 Y28.553 I-.924 J71.999 E.05828
; LINE_WIDTH: 0.448395
G1 X57.935 Y28.57 E.00272
; LINE_WIDTH: 0.470635
G1 X57.855 Y28.586 E.00287
M73 P86 R1
G1 X57.822 Y28.747 E.00573
; LINE_WIDTH: 0.43172
G1 X57.822 Y31.747 E.09505
; WIPE_START
G1 F15000
G1 X57.822 Y29.747 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X64.757 Y28.358 Z7.2 F30000
G1 Z6.8
G1 E.8 F1800
; LINE_WIDTH: 0.150624
G1 F13666
G1 X64.977 Y28.515 E.00236
; LINE_WIDTH: 0.112311
G1 X65.071 Y28.586 E.00067
G1 X66.871 Y31.199 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13666
G1 X66.871 Y32.827 E.05401
G1 X66.096 Y33.603 E.03637
G1 X66.372 Y33.603 E.00916
G1 X66.573 Y33.304 E.01193
G1 X65.551 Y32.283 E.04793
G3 X64.115 Y32.976 I-1.681 J-1.647 E.05399
G1 X66.65 Y33.915 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114403
G1 F13666
G1 X66.764 Y33.747 E.00118
G1 X67.016 Y33.494 F30000
; LINE_WIDTH: 0.114178
G1 F13666
G1 X67.188 Y33.38 E.0012
; WIPE_START
G1 F15000
G1 X67.016 Y33.494 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.572 Y28.929 Z7.2 F30000
G1 Z6.8
G1 E.8 F1800
; LINE_WIDTH: 0.549872
G1 F12427.209
G1 X68.799 Y28.621 E.01582
G1 X68.962 Y28.608 E.00675
; LINE_WIDTH: 0.528875
G1 F12964.164
G1 X69.125 Y28.595 E.00647
; LINE_WIDTH: 0.495081
G1 F13666
G1 X69.467 Y28.574 E.01263
; LINE_WIDTH: 0.446822
G1 X70.156 Y28.554 E.02266
G1 X71.167 Y28.574 E.03331
; LINE_WIDTH: 0.494009
G1 X71.509 Y28.594 E.01257
; LINE_WIDTH: 0.52812
G1 F12984.358
G1 X71.681 Y28.608 E.00683
; LINE_WIDTH: 0.554967
G1 F12303.564
G1 X71.844 Y28.621 E.00682
; LINE_WIDTH: 0.547686
G1 F12481.03
G1 X72.071 Y28.929 E.01575
G1 X75.487 Y28.643 F30000
; LINE_WIDTH: 0.112268
G1 F13666
G1 X75.578 Y28.568 E.00067
; LINE_WIDTH: 0.13875
G1 X75.669 Y28.493 E.00092
; LINE_WIDTH: 0.170361
G1 X75.848 Y28.358 E.00233
G1 X75.99 Y28.38 F30000
; LINE_WIDTH: 0.12882
G1 F13666
G2 X75.63 Y28.455 I1.431 J7.867 E.00257
G1 X77.66 Y28.374 F30000
; LINE_WIDTH: 0.183555
G1 F13666
G3 X78.551 Y28.609 I-5.34 J22.146 E.01056
G1 X78.277 Y28.595 F30000
; LINE_WIDTH: 0.335438
G1 F13666
G3 X78.733 Y29.026 I-.791 J1.295 E.01508
G1 X78.744 Y29.042 E.00044
; LINE_WIDTH: 0.299057
G3 X78.851 Y29.231 I-2.633 J1.611 E.00454
G1 X78.855 Y29.24 E.00021
; LINE_WIDTH: 0.247748
G3 X78.914 Y29.388 I-1.946 J.855 E.00266
; LINE_WIDTH: 0.197121
G1 X79.01 Y29.72 E.00434
G1 X78.994 Y29.723 F30000
; LINE_WIDTH: 0.122781
G1 F13666
G2 X78.822 Y28.902 I-22.274 J4.245 E.00546
G1 X78.277 Y28.595 F30000
; LINE_WIDTH: 0.29314
G1 F13666
G2 X78.139 Y28.523 I-1.039 J1.805 E.00317
; LINE_WIDTH: 0.260974
G1 X78.064 Y28.49 E.00146
; LINE_WIDTH: 0.235875
G1 X77.705 Y28.359 E.00602
G1 X78.994 Y31.386 F30000
; LINE_WIDTH: 0.103995
G1 F13666
G3 X78.929 Y31.715 I-7.632 J-1.338 E.00167
G1 X78.91 Y31.656 F30000
; LINE_WIDTH: 0.165941
G1 F13666
G1 X79.016 Y31.505 E.00184
G1 X78.91 Y31.656 F30000
; LINE_WIDTH: 0.139769
G1 F13666
G1 X78.835 Y31.75 E.00095
; LINE_WIDTH: 0.112643
G1 X78.761 Y31.845 E.00068
G1 X76.176 Y33.603 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13666
G1 X74.547 Y33.603 E.05401
G1 X73.772 Y32.827 E.03637
G1 X73.772 Y33.104 E.00918
G1 X74.071 Y33.304 E.01192
G1 X75.089 Y32.285 E.04777
G3 X74.395 Y30.847 I1.798 J-1.754 E.05392
G1 X73.456 Y33.38 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114273
G1 F13666
G1 X73.627 Y33.495 E.0012
G1 X73.81 Y33.747 F30000
; LINE_WIDTH: 0.120285
G1 F13666
G1 X73.91 Y33.791 E.00069
G1 X73.995 Y33.921 E.00098
; WIPE_START
G1 F15000
G1 X73.91 Y33.791 E-.44587
G1 X73.81 Y33.747 E-.31413
; WIPE_END
G1 E-.04 F1800
G1 X73.995 Y40.185 Z7.2 F30000
G1 Z6.8
G1 E.8 F1800
; LINE_WIDTH: 0.120309
G1 F13666
G1 X73.91 Y40.315 E.00098
G1 X73.811 Y40.358 E.00069
G1 X73.627 Y40.611 F30000
; LINE_WIDTH: 0.114197
G1 F13666
G1 X73.456 Y40.725 E.0012
G1 X74.395 Y43.259 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13666
G3 X75.089 Y41.82 I2.493 J.316 E.05391
G1 X74.071 Y40.802 E.04778
G1 X73.772 Y41.002 E.01192
G1 X73.772 Y41.279 E.00918
G1 X74.547 Y40.503 E.03637
G1 X76.176 Y40.503 E.05401
G1 X78.761 Y42.261 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112265
G1 F13666
G1 X78.834 Y42.353 E.00067
; LINE_WIDTH: 0.138753
G1 X78.907 Y42.446 E.00092
; LINE_WIDTH: 0.165037
G1 X79.016 Y42.599 E.00187
G1 X78.994 Y42.723 F30000
; LINE_WIDTH: 0.121559
G1 F13666
G2 X78.928 Y42.39 I-8.753 J1.568 E.00218
G1 X78.994 Y44.386 F30000
; LINE_WIDTH: 0.103644
G1 F13666
G3 X78.831 Y45.188 I-25.162 J-4.679 E.00405
G1 X78.744 Y45.064 F30000
; LINE_WIDTH: 0.299024
G1 F13666
G2 X78.851 Y44.875 I-2.617 J-1.602 E.00453
G1 X78.855 Y44.865 E.00021
; LINE_WIDTH: 0.247772
G2 X78.914 Y44.717 I-1.947 J-.856 E.00266
; LINE_WIDTH: 0.19617
G1 X79.008 Y44.389 E.00427
G1 X78.744 Y45.064 F30000
; LINE_WIDTH: 0.335306
G1 F13666
G1 X78.733 Y45.079 E.00045
G3 X78.277 Y45.511 I-1.248 J-.863 E.01508
; LINE_WIDTH: 0.293141
G3 X78.139 Y45.583 I-1.036 J-1.8 E.00317
; LINE_WIDTH: 0.260995
G1 X78.064 Y45.616 E.00146
; LINE_WIDTH: 0.235866
G1 X77.705 Y45.747 E.00602
G1 X77.66 Y45.731 F30000
; LINE_WIDTH: 0.183553
G1 F13666
G2 X78.552 Y45.497 I-4.75 J-19.917 E.01057
G1 X75.99 Y45.725 F30000
; LINE_WIDTH: 0.121401
G1 F13666
G3 X75.629 Y45.651 I1.531 J-8.323 E.00235
G1 X75.673 Y45.617 F30000
; LINE_WIDTH: 0.171533
G1 F13666
G1 X75.85 Y45.747 E.0023
G1 X75.673 Y45.617 F30000
; LINE_WIDTH: 0.139619
G1 F13666
G1 X75.592 Y45.55 E.00083
; LINE_WIDTH: 0.108374
G1 X75.487 Y45.463 E.00073
G1 X72.071 Y45.177 F30000
; LINE_WIDTH: 0.547649
G1 F12481.96
G1 X71.844 Y45.485 E.01575
; LINE_WIDTH: 0.554959
G1 F12303.768
G1 X71.681 Y45.498 E.00681
; LINE_WIDTH: 0.528125
G1 F12984.206
G1 X71.509 Y45.511 E.00683
; LINE_WIDTH: 0.493996
G1 F13666
G1 X71.167 Y45.532 E.01257
; LINE_WIDTH: 0.446822
G1 X70.156 Y45.552 E.03331
G1 X69.467 Y45.531 E.02266
; LINE_WIDTH: 0.495094
G1 X69.125 Y45.511 E.01263
; LINE_WIDTH: 0.528869
G1 F12964.326
G1 X68.962 Y45.498 E.00647
; LINE_WIDTH: 0.549859
G1 F12427.545
G1 X68.799 Y45.485 E.00675
G1 X68.572 Y45.177 E.01581
G1 X65.071 Y45.52 F30000
; LINE_WIDTH: 0.112306
G1 F13666
G1 X64.977 Y45.591 E.00067
; LINE_WIDTH: 0.150612
G1 X64.757 Y45.747 E.00236
G1 X62.99 Y45.725 F30000
; LINE_WIDTH: 0.121401
G1 F13666
G3 X62.629 Y45.651 I1.528 J-8.313 E.00235
G1 X62.673 Y45.617 F30000
; LINE_WIDTH: 0.139619
G1 F13666
G1 X62.592 Y45.55 E.00083
; LINE_WIDTH: 0.108375
G1 X62.487 Y45.463 E.00073
G1 X62.673 Y45.617 F30000
; LINE_WIDTH: 0.171533
G1 F13666
G1 X62.85 Y45.747 E.0023
; WIPE_START
G1 F15000
G1 X62.673 Y45.617 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X70.272 Y44.901 Z7.2 F30000
G1 X82.936 Y43.707 Z7.2
G1 Z6.8
G1 E.8 F1800
; LINE_WIDTH: 0.429583
G1 F13666
G3 X82.821 Y43.555 I.663 J-.625 E.00602
G1 X82.822 Y40.747 E.08847
G1 X82.871 Y35.879 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13666
G1 X82.871 Y34.251 E.05401
G1 X82.327 Y33.707 E.02551
G1 X82.259 Y33.707 E.00228
G2 X82.124 Y33.503 I-.17 J-.034 E.009
G1 X81.547 Y33.503 E.01913
G1 X78.736 Y36.314 E.13186
G3 X78.736 Y37.792 I-8.013 J.739 E.04909
G1 X81.547 Y40.603 E.13186
G1 X82.124 Y40.603 E.01913
G2 X82.259 Y40.399 I-.034 J-.169 E.00899
G1 X82.327 Y40.399 E.00228
G1 X82.871 Y39.855 E.02552
G1 X82.871 Y38.227 E.05401
G1 X82.822 Y33.358 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.43044
G1 F13666
G1 X82.82 Y30.554 E.08854
G1 X82.835 Y30.542 E.00062
; LINE_WIDTH: 0.383928
G1 X82.969 Y30.429 E.00486
; CHANGE_LAYER
; Z_HEIGHT: 7
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X82.835 Y30.542 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 35/40
; update layer progress
M73 L35
M991 S0 P34 ;notify layer change
G17
G3 Z7.2 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X70.866 Y41.622
G1 Z7
M73 P87 R1
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13676
G1 X70.384 Y41.653 E.01599
G3 X70.133 Y32.454 I-.062 J-4.601 E.47532
G3 X70.634 Y32.461 I.181 J5.209 E.01662
G3 X70.925 Y41.614 I-.312 J4.591 E.44912
G1 X70.931 Y41.217 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.838 Y41.23 E.00289
G3 X70.149 Y32.846 I-.516 J-4.178 E.41692
G3 X70.608 Y32.853 I.165 J4.776 E.01411
G3 X71.065 Y41.195 I-.286 J4.2 E.37456
G1 X70.99 Y41.207 E.00233
; WIPE_START
M204 S10000
G1 X70.838 Y41.23 E-.05859
G1 X70.379 Y41.263 E-.17468
G1 X70.149 Y41.259 E-.08742
G1 X69.691 Y41.216 E-.17472
G1 X69.241 Y41.122 E-.17471
G1 X69.016 Y41.049 E-.08988
; WIPE_END
G1 E-.04 F1800
G1 X67.87 Y33.503 Z7.4 F30000
G1 X67.267 Y29.532 Z7.4
G1 Z7
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13676
G1 X68.24 Y29.224 E.03384
G3 X70.16 Y28.952 I2.225 J8.804 E.06444
G3 X73.424 Y29.547 I.103 J8.691 E.11074
G1 X73.424 Y33.107 E.11809
G1 X72.32 Y32.582 E.04054
G2 X68.466 Y32.521 I-1.999 J4.525 E.13132
G2 X67.22 Y33.113 I5.986 J14.219 E.0458
G1 X67.22 Y29.557 E.11795
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.813 J7.837 E.08027
G3 X73.032 Y29.83 I.131 J7.915 E.08977
G1 X73.032 Y32.486 E.08162
G2 X71.845 Y31.987 I-3.677 J7.078 E.03961
G2 X67.612 Y32.488 I-1.518 J5.308 E.13448
G1 X67.612 Y29.89 E.07983
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.29781
G1 X68.942 Y29.467 E-.23425
G1 X69.536 Y29.384 E-.22794
; WIPE_END
G1 E-.04 F1800
G1 X72.602 Y36.373 Z7.4 F30000
G1 X74.262 Y40.155 Z7.4
G1 Z7
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13676
G1 X74.779 Y39.083 E.03949
G2 X74.854 Y35.197 I-4.514 J-2.03 E.13246
G2 X74.262 Y33.951 I-14.208 J5.981 E.04579
G1 X77.828 Y33.951 E.11828
G3 X78.345 Y35.923 I-8.931 J3.396 E.06775
G3 X77.827 Y40.155 I-8.623 J1.094 E.1429
G1 X74.322 Y40.155 E.11629
G1 X74.886 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X75.388 Y38.576 I-7.035 J-3.671 E.03963
G2 X74.886 Y34.343 I-5.308 J-1.518 E.13448
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.316 J2.71 E.17009
G1 X74.946 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X75.136 Y39.244 E-.21003
G1 X75.388 Y38.576 E-.27112
G1 X75.546 Y37.882 E-.27049
G1 X75.549 Y37.86 E-.00837
; WIPE_END
G1 E-.04 F1800
G1 X78.708 Y30.913 Z7.4 F30000
G1 X78.914 Y30.46 Z7.4
G1 Z7
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13676
G1 X78.926 Y30.646 E.00618
G3 X76.704 Y28.454 I-2.099 J-.094 E.32129
G3 X77.054 Y28.463 I.126 J1.978 E.01163
G3 X78.91 Y30.274 I-.227 J2.089 E.0927
G1 X78.913 Y30.4 E.00419
G1 X78.527 Y30.547 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.526 Y30.78 E.00716
G3 X76.728 Y28.846 I-1.694 J-.228 E.23733
G1 X76.859 Y28.843 E.00405
G3 X78.539 Y30.477 I-.028 J1.709 E.07933
G1 X78.537 Y30.488 E.00036
; WIPE_START
M204 S10000
G1 X78.526 Y30.78 E-.11109
G1 X78.49 Y30.928 E-.05772
G1 X78.405 Y31.198 E-.10752
G1 X78.257 Y31.483 E-.12216
G1 X78.07 Y31.721 E-.11486
G1 X77.845 Y31.923 E-.11487
G1 X77.72 Y32.008 E-.05752
G1 X77.546 Y32.096 E-.07426
; WIPE_END
G1 E-.04 F1800
G1 X69.917 Y31.838 Z7.4 F30000
G1 X65.579 Y31.692 Z7.4
G1 Z7
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13676
G1 X65.48 Y31.85 E.00619
G3 X63.704 Y28.454 I-1.653 J-1.298 E.27801
G3 X64.054 Y28.463 I.126 J1.978 E.01163
G3 X65.684 Y31.535 I-.227 J2.089 E.13587
G1 X65.612 Y31.642 E.00428
G1 X65.149 Y31.621 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.075 Y31.726 E.00395
G3 X63.728 Y28.846 I-1.244 J-1.173 E.20463
G1 X63.859 Y28.843 E.00405
G3 X65.263 Y31.487 I-.028 J1.709 E.11204
G1 X65.188 Y31.575 E.00354
; WIPE_START
M204 S10000
G1 X65.075 Y31.726 E-.07157
G1 X64.845 Y31.923 E-.11509
G1 X64.72 Y32.008 E-.05754
G1 X64.467 Y32.136 E-.10749
G1 X64.16 Y32.229 E-.12219
G1 X63.859 Y32.263 E-.11485
G1 X63.558 Y32.243 E-.1149
G1 X63.412 Y32.213 E-.05638
; WIPE_END
G1 E-.04 F1800
G1 X62.822 Y39.823 Z7.4 F30000
G1 X62.8 Y40.107 Z7.4
G1 Z7
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13676
G1 X62.492 Y39.135 E.03384
G3 X62.299 Y38.183 I9.273 J-2.38 E.03223
G3 X62.816 Y33.951 I8.624 J-1.094 E.1429
G1 X66.381 Y33.951 E.11828
G1 X65.863 Y35.025 E.03955
G2 X65.864 Y39.082 I4.472 J2.028 E.13876
G1 X66.381 Y40.155 E.0395
G1 X62.825 Y40.155 E.11795
G1 X63.099 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.316 J-2.71 E.17009
G1 X65.757 Y34.343 E.08168
G2 X65.256 Y35.53 I7.028 J3.668 E.03963
G2 X65.757 Y39.763 I5.308 J1.518 E.13448
G1 X63.159 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X62.87 Y39.034 E-.29781
G1 X62.736 Y38.433 E-.23407
G1 X62.652 Y37.839 E-.22812
; WIPE_END
G1 E-.04 F1800
G1 X65.914 Y43.46 Z7.4 F30000
G1 Z7
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13676
G1 X65.926 Y43.646 E.00618
G3 X63.704 Y41.454 I-2.099 J-.094 E.32129
G3 X64.054 Y41.463 I.126 J1.978 E.01163
G3 X65.91 Y43.274 I-.227 J2.089 E.0927
G1 X65.913 Y43.4 E.00419
G1 X65.525 Y43.44 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.539 Y43.477 E.00121
G3 X63.728 Y41.846 I-1.708 J.076 E.24668
G1 X63.859 Y41.843 E.00405
G3 X65.499 Y43.176 I-.028 J1.709 E.06998
G1 X65.519 Y43.38 E.00632
; WIPE_START
M204 S10000
G1 X65.539 Y43.477 E-.03744
G1 X65.517 Y43.779 E-.11526
G1 X65.45 Y44.074 E-.11484
G1 X65.334 Y44.352 E-.11442
G1 X65.257 Y44.483 E-.05793
G1 X65.07 Y44.721 E-.11484
G1 X64.845 Y44.923 E-.1149
G1 X64.72 Y45.008 E-.05754
G1 X64.643 Y45.047 E-.03284
; WIPE_END
G1 E-.04 F1800
G1 X67.22 Y40.999 Z7.4 F30000
G1 Z7
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13676
G1 X68.323 Y41.524 E.04054
G2 X72.35 Y41.511 I1.999 J-4.481 E.13763
G1 X73.424 Y40.993 E.03954
G1 X73.424 Y44.559 E.11828
G3 X71.452 Y45.076 I-3.396 J-8.931 E.06775
G3 X67.22 Y44.559 I-1.094 J-8.622 E.1429
G1 X67.22 Y41.059 E.1161
G1 X67.612 Y41.619 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X68.162 Y41.881 E.01873
G2 X72.512 Y41.868 I2.16 J-4.84 E.13774
G1 X73.032 Y41.617 E.01772
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.316 E.17009
G1 X67.612 Y41.679 E.07977
; WIPE_START
M204 S10000
G1 X68.162 Y41.881 E-.22276
G1 X68.798 Y42.119 E-.25814
G1 X69.259 Y42.235 E-.18052
G1 X69.515 Y42.276 E-.09858
; WIPE_END
G1 E-.04 F1800
G1 X74.722 Y43.583 Z7.4 F30000
G1 Z7
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13676
G1 X74.725 Y43.553 E.00101
G3 X76.704 Y41.454 I2.101 J-.001 E.10543
G3 X77.054 Y41.463 I.126 J1.978 E.01163
G3 X74.759 Y43.925 I-.227 J2.089 E.3085
G1 X74.728 Y43.643 E.00942
G1 X75.114 Y43.529 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.148 Y43.254 E.00852
G3 X76.728 Y41.846 I1.683 J.299 E.07009
G1 X76.859 Y41.843 E.00405
G3 X75.122 Y43.587 I-.028 J1.709 E.24561
; WIPE_START
M204 S10000
G1 X75.148 Y43.254 E-.12719
G1 X75.217 Y42.96 E-.11459
G1 X75.347 Y42.686 E-.11531
G1 X75.522 Y42.441 E-.1145
G1 X75.626 Y42.33 E-.05743
G1 X75.86 Y42.139 E-.11488
G1 X76.124 Y41.992 E-.11487
G1 X76.127 Y41.991 E-.00123
; WIPE_END
G1 E-.04 F1800
G1 X68.611 Y43.319 Z7.4 F30000
G1 X58.22 Y45.155 Z7.4
G1 Z7
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F13676
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.019 J-1.606 E.08238
G1 X61.424 Y30.537 E.43229
G2 X59.837 Y28.951 I-1.606 J.019 E.08238
G1 X58.22 Y28.951 E.05367
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12592
G1 X77.908 Y28.159 E.67951
G3 X79.22 Y29.564 I-.096 J1.405 E.07019
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.944 Y30.175 I.191 J1.788 E.01735
G3 X83.22 Y30.569 I-.134 J.386 E.01702
G1 X83.22 Y43.537 E.43018
G3 X82.806 Y43.951 I-.402 J.012 E.02174
G1 X82.424 Y43.951 E.01268
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.11911
G3 X77.81 Y45.951 I-1.401 J.008 E.07356
G1 X57.424 Y45.951 E.67626
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.009 J-1.213 E.05802
G1 X61.032 Y30.547 E.3998
G2 X59.827 Y29.343 I-1.213 J.009 E.05802
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X77.936 Y27.767 E.64233
G3 X79.612 Y29.557 I-.127 J1.798 E.08285
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.904 Y29.767 I.392 J8.321 E.02682
G3 X83.612 Y30.558 I-.094 J.796 E.03563
G1 X83.612 Y43.547 E.39911
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.0985
G3 X77.817 Y46.343 I-1.793 J.001 E.08661
G1 X57.032 Y46.343 E.63869
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46248
G1 X60.073 Y44.737 E-.09403
G1 X60.314 Y44.659 E-.09616
G1 X60.533 Y44.532 E-.09614
G1 X60.555 Y44.512 E-.0112
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z7.4 F30000
G1 Z7
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.43172
G1 F13676
G1 X57.822 Y42.358 E.09505
G1 X57.822 Y45.358 F30000
; LINE_WIDTH: 0.470633
G1 F13676
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432212
G2 X59.853 Y45.553 I.913 J-71.999 E.05828
G1 X60.042 Y45.547 E.00598
; LINE_WIDTH: 0.473571
G2 X60.528 Y45.494 I-.291 J-4.891 E.01717
G1 X61.654 Y44.772 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13676
G1 X61.567 Y44.809 E.00291
G1 X61.408 Y44.727 E.00551
G1 X61.141 Y45.047 E.01279
G1 X60.887 Y45.221 E.00945
G1 X60.932 Y45.559 E.01048
G1 X62.018 Y45.559 E.03338
G1 X61.994 Y45.433 E.00392
G3 X62.089 Y45.318 I.464 J.283 E.00459
G1 X61.76 Y44.952 E.01513
G1 X61.684 Y44.824 E.00458
G1 X61.511 Y45.163 F30000
; LINE_WIDTH: 0.384
G1 F13676
G1 X61.447 Y45.2 E.00205
G1 X61.496 Y45.228 E.00157
G1 X61.484 Y44.32 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.115557
G1 F13676
G1 X61.591 Y44.132 E.00128
G1 X61.627 Y42.635 F30000
; LINE_WIDTH: 0.146345
G1 F13676
G1 X61.757 Y42.444 E.00195
; LINE_WIDTH: 0.110759
G1 X61.826 Y42.348 E.00065
G1 X62.487 Y45.462 F30000
; LINE_WIDTH: 0.108073
G1 F13676
G1 X62.59 Y45.548 E.00071
; LINE_WIDTH: 0.138631
G1 X62.669 Y45.614 E.0008
; LINE_WIDTH: 0.170493
G1 X62.848 Y45.747 E.00232
G1 X62.992 Y45.725 F30000
; LINE_WIDTH: 0.127302
G1 F13676
G3 X62.63 Y45.652 I1.256 J-7.143 E.00253
G1 X64.655 Y45.725 F30000
; LINE_WIDTH: 0.103022
G1 F13676
G2 X64.954 Y45.668 I-1.224 J-7.225 E.00149
G1 X64.976 Y45.591 F30000
; LINE_WIDTH: 0.112325
G1 F13676
G1 X65.071 Y45.52 E.00067
G1 X64.976 Y45.591 F30000
; LINE_WIDTH: 0.150576
G1 F13676
G1 X64.757 Y45.747 E.00236
G1 X66.247 Y43.259 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13676
G2 X65.55 Y41.825 I-2.436 J.297 E.05389
G1 X66.574 Y40.801 E.04805
G2 X66.871 Y41.008 I.401 J-.258 E.01233
G1 X66.871 Y41.279 E.00898
G1 X66.096 Y40.503 E.03637
G1 X64.468 Y40.503 E.05401
G1 X66.65 Y40.191 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.11478
G1 F13676
G1 X66.764 Y40.358 E.00119
G1 X67.016 Y40.616 F30000
; LINE_WIDTH: 0.116851
G1 F13676
G1 X67.205 Y40.741 E.00136
; WIPE_START
G1 F15000
G1 X67.016 Y40.616 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.572 Y45.177 Z7.4 F30000
G1 Z7
G1 E.8 F1800
; LINE_WIDTH: 0.549848
G1 F12427.797
G1 X68.799 Y45.485 E.01582
G1 X68.962 Y45.498 E.00675
; LINE_WIDTH: 0.528868
G1 F12964.346
G1 X69.125 Y45.511 E.00647
; LINE_WIDTH: 0.495094
G1 F13676
G1 X69.467 Y45.531 E.01263
; LINE_WIDTH: 0.446822
G1 X70.156 Y45.552 E.02266
G1 X71.167 Y45.532 E.03331
; LINE_WIDTH: 0.493996
G1 X71.509 Y45.511 E.01257
; LINE_WIDTH: 0.528125
G1 F12984.206
G1 X71.681 Y45.498 E.00683
; LINE_WIDTH: 0.554959
G1 F12303.768
G1 X71.844 Y45.485 E.00681
; LINE_WIDTH: 0.547652
G1 F12481.89
G1 X72.071 Y45.176 E.01576
G1 X75.487 Y45.462 F30000
; LINE_WIDTH: 0.108072
G1 F13676
G1 X75.59 Y45.548 E.00071
; LINE_WIDTH: 0.138632
G1 X75.669 Y45.614 E.0008
; LINE_WIDTH: 0.170494
G1 X75.848 Y45.747 E.00232
G1 X75.992 Y45.725 F30000
; LINE_WIDTH: 0.127303
G1 F13676
G3 X75.63 Y45.652 I1.257 J-7.152 E.00253
G1 X77.655 Y45.725 F30000
; LINE_WIDTH: 0.102682
G1 F13676
G2 X78.454 Y45.565 I-3.554 J-19.79 E.00397
G1 X78.552 Y45.497 F30000
; LINE_WIDTH: 0.183531
G1 F13676
G3 X77.656 Y45.732 I-5.701 J-19.884 E.01061
G1 X77.705 Y45.747 F30000
; LINE_WIDTH: 0.235883
G1 F13676
G1 X78.064 Y45.616 E.00602
; LINE_WIDTH: 0.260975
G1 X78.139 Y45.583 E.00146
; LINE_WIDTH: 0.29282
G2 X78.277 Y45.51 I-.804 J-1.679 E.00317
; LINE_WIDTH: 0.335325
G2 X78.733 Y45.079 I-.781 J-1.285 E.01507
G1 X78.744 Y45.064 E.00044
; LINE_WIDTH: 0.299064
G2 X78.851 Y44.875 I-2.635 J-1.613 E.00455
G1 X78.855 Y44.865 E.00021
; LINE_WIDTH: 0.24776
G2 X78.914 Y44.717 I-1.947 J-.856 E.00265
; LINE_WIDTH: 0.196261
G1 X79.008 Y44.389 E.00427
G1 X78.994 Y44.386 F30000
; LINE_WIDTH: 0.105016
G1 F13676
G3 X78.827 Y45.195 I-20.411 J-3.787 E.00418
G1 X78.994 Y42.719 F30000
; LINE_WIDTH: 0.113611
G1 F13676
G2 X78.928 Y42.391 I-6.578 J1.137 E.00193
G1 X78.893 Y42.428 F30000
; LINE_WIDTH: 0.162467
G1 F13676
G1 X79.016 Y42.599 E.00205
G1 X78.893 Y42.428 F30000
; LINE_WIDTH: 0.122539
G1 F13676
G1 X78.76 Y42.26 E.00139
G1 X76.176 Y40.503 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13676
G1 X74.547 Y40.503 E.05401
G1 X73.772 Y41.278 E.03637
G1 X73.772 Y41.002 E.00918
G1 X74.071 Y40.802 E.01192
G1 X75.089 Y41.82 E.04776
G2 X74.395 Y43.259 I1.811 J1.76 E.0539
G1 X73.455 Y40.726 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114304
G1 F13676
G1 X73.627 Y40.611 E.0012
G1 X73.808 Y40.358 F30000
; LINE_WIDTH: 0.120441
G1 F13676
G1 X73.91 Y40.315 E.0007
G1 X73.995 Y40.185 E.00098
; WIPE_START
G1 F15000
G1 X73.91 Y40.315 E-.4424
G1 X73.808 Y40.358 E-.3176
; WIPE_END
G1 E-.04 F1800
G1 X73.995 Y33.921 Z7.4 F30000
G1 Z7
G1 E.8 F1800
; LINE_WIDTH: 0.120411
G1 F13676
G1 X73.91 Y33.791 E.00098
G1 X73.809 Y33.748 E.00069
G1 X73.627 Y33.491 F30000
; LINE_WIDTH: 0.11769
G1 F13676
G1 X73.437 Y33.365 E.00139
G1 X74.395 Y30.847 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13676
G2 X75.089 Y32.285 I2.39 J-.266 E.054
G1 X74.076 Y33.299 E.04755
G1 X73.772 Y33.098 E.01207
G1 X73.772 Y32.827 E.00899
G1 X74.547 Y33.603 E.03637
G1 X75.542 Y33.603 E.033
G1 X75.99 Y33.155 E.02101
G1 X78.76 Y31.845 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112618
G1 F13676
G1 X78.835 Y31.751 E.00068
; LINE_WIDTH: 0.139707
G1 X78.91 Y31.656 E.00095
; LINE_WIDTH: 0.165883
G1 X79.016 Y31.506 E.00185
G1 X78.994 Y31.386 F30000
; LINE_WIDTH: 0.105337
G1 F13676
G3 X78.929 Y31.714 I-8.078 J-1.419 E.0017
G1 X78.994 Y29.719 F30000
; LINE_WIDTH: 0.113836
G1 F13676
G2 X78.823 Y28.904 I-16.856 J3.106 E.00481
G1 X78.744 Y29.042 F30000
; LINE_WIDTH: 0.300311
G1 F13676
G3 X78.851 Y29.231 I-2.634 J1.611 E.00456
; LINE_WIDTH: 0.25197
G3 X78.908 Y29.373 I-2.324 J1.018 E.0026
; LINE_WIDTH: 0.201489
G1 X79.011 Y29.716 E.00464
G1 X78.744 Y29.042 F30000
; LINE_WIDTH: 0.335432
G1 F13676
G1 X78.733 Y29.026 E.00044
G2 X78.277 Y28.595 I-1.248 J.864 E.01508
; LINE_WIDTH: 0.293097
G2 X78.139 Y28.523 I-1.04 J1.807 E.00317
; LINE_WIDTH: 0.260981
G1 X78.065 Y28.49 E.00145
; LINE_WIDTH: 0.23656
G1 X77.704 Y28.359 E.00605
G1 X77.66 Y28.375 F30000
; LINE_WIDTH: 0.180815
G1 F13676
G3 X78.55 Y28.608 I-4.786 J20.1 E.01034
G1 X75.99 Y28.38 F30000
; LINE_WIDTH: 0.128837
G1 F13676
G2 X75.63 Y28.455 I1.431 J7.867 E.00258
G1 X75.669 Y28.493 F30000
; LINE_WIDTH: 0.138824
G1 F13676
G1 X75.578 Y28.568 E.00092
; LINE_WIDTH: 0.112277
G1 X75.486 Y28.643 E.00067
G1 X75.669 Y28.493 F30000
; LINE_WIDTH: 0.170443
G1 F13676
G1 X75.848 Y28.358 E.00233
G1 X72.071 Y28.929 F30000
; LINE_WIDTH: 0.54774
G1 F12479.714
G1 X71.844 Y28.621 E.01575
; LINE_WIDTH: 0.554959
G1 F12303.749
G1 X71.681 Y28.608 E.00682
; LINE_WIDTH: 0.528117
G1 F12984.421
G1 X71.509 Y28.594 E.00683
; LINE_WIDTH: 0.494009
G1 F13676
G1 X71.167 Y28.574 E.01257
; LINE_WIDTH: 0.446822
G1 X70.156 Y28.554 E.03331
G1 X69.467 Y28.574 E.02266
; LINE_WIDTH: 0.495092
G1 X69.125 Y28.595 E.01263
; LINE_WIDTH: 0.52888
G1 F12964.03
G1 X68.962 Y28.608 E.00647
; LINE_WIDTH: 0.549747
M73 P88 R1
G1 F12430.293
G1 X68.799 Y28.621 E.00675
G1 X68.572 Y28.929 E.01581
G1 X65.071 Y28.586 F30000
; LINE_WIDTH: 0.112321
G1 F13676
G1 X64.976 Y28.515 E.00067
; LINE_WIDTH: 0.150603
G1 X64.757 Y28.358 E.00236
G1 X62.99 Y28.38 F30000
; LINE_WIDTH: 0.128846
G1 F13676
G2 X62.63 Y28.454 I1.461 J8.027 E.00257
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.170404
G1 F13676
G1 X62.848 Y28.358 E.00233
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.138792
G1 F13676
G1 X62.578 Y28.568 E.00092
; LINE_WIDTH: 0.112306
G1 X62.487 Y28.643 E.00067
G1 X61.682 Y29.27 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F13676
G1 X62.015 Y28.845 E.01659
G1 X62.088 Y28.776 E.00309
G1 X62 Y28.662 E.00443
G1 X62.022 Y28.548 E.00356
G1 X60.932 Y28.548 E.0335
G1 X60.887 Y28.885 E.01046
G1 X61.199 Y29.116 E.01192
G1 X61.372 Y29.327 E.00838
G1 X61.557 Y29.233 E.00637
G1 X61.624 Y29.253 E.00216
G1 X61.459 Y29.739 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.116559
G1 F13676
G3 X61.559 Y29.936 I-.381 J.318 E.00134
G1 X61.564 Y30.003 E.00041
G1 X61.627 Y31.471 F30000
; LINE_WIDTH: 0.146538
G1 F13676
G1 X61.758 Y31.662 E.00196
; LINE_WIDTH: 0.112278
G1 X61.828 Y31.758 E.00067
G1 X64.115 Y32.978 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13676
G2 X65.551 Y32.283 I-.301 J-2.453 E.0539
G1 X66.573 Y33.304 E.04793
G1 X66.372 Y33.603 E.01193
G1 X66.096 Y33.603 E.00915
G1 X66.871 Y32.827 E.03637
G1 X66.871 Y31.199 E.05401
G1 X67.188 Y33.38 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114229
G1 F13676
G1 X67.016 Y33.494 E.0012
G1 X66.763 Y33.747 F30000
; LINE_WIDTH: 0.114445
G1 F13676
G1 X66.65 Y33.915 E.00118
; WIPE_START
G1 F15000
G1 X66.763 Y33.747 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.198 Y35.303 Z7.4 F30000
G1 Z7
G1 E.8 F1800
; LINE_WIDTH: 0.547626
G1 F12482.527
G1 X61.89 Y35.531 E.01574
; LINE_WIDTH: 0.55496
G1 F12303.737
G1 X61.877 Y35.694 E.00681
; LINE_WIDTH: 0.528117
G1 F12984.419
G1 X61.863 Y35.866 E.00683
; LINE_WIDTH: 0.494009
G1 F13676
G1 X61.843 Y36.207 E.01257
; LINE_WIDTH: 0.446822
G1 X61.822 Y37.219 E.03331
G1 X61.843 Y37.907 E.02266
; LINE_WIDTH: 0.495082
G1 X61.864 Y38.249 E.01263
; LINE_WIDTH: 0.528878
G1 F12964.1
G1 X61.877 Y38.412 E.00647
; LINE_WIDTH: 0.546734
G1 F12504.634
G1 X61.89 Y38.575 E.0067
G1 X62.198 Y38.802 E.01573
; WIPE_START
G1 X61.89 Y38.575 E-.53291
G1 X61.877 Y38.412 E-.22709
; WIPE_END
G1 E-.04 F1800
G1 X57.91 Y31.892 Z7.4 F30000
G1 X57.822 Y31.747 Z7.4
G1 Z7
G1 E.8 F1800
; LINE_WIDTH: 0.43172
G1 F13676
G1 X57.822 Y28.747 E.09505
; LINE_WIDTH: 0.470635
G1 X57.855 Y28.586 E.00573
G1 X57.935 Y28.57 E.00287
; LINE_WIDTH: 0.448395
G1 X58.016 Y28.553 E.00272
; LINE_WIDTH: 0.432211
G3 X59.853 Y28.553 I.913 J71.999 E.05828
G1 X60.042 Y28.558 E.00598
; LINE_WIDTH: 0.473555
G3 X60.528 Y28.612 I-.29 J4.881 E.01717
; WIPE_START
G1 F14629.572
G1 X60.042 Y28.558 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X67.65 Y29.164 Z7.4 F30000
G1 X82.67 Y30.359 Z7.4
G1 Z7
G1 E.8 F1800
; LINE_WIDTH: 0.43009
G1 F13676
G1 X82.821 Y30.558 E.00789
G1 X82.822 Y33.358 E.08834
G1 X82.494 Y39.921 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F13676
G1 X82.494 Y40.022 E.00335
G1 X81.881 Y40.022 E.02036
G1 X81.881 Y40.226 E.00675
G1 X81.17 Y40.226 E.02356
G1 X79.078 Y38.133 E.09818
G2 X79.078 Y35.973 I-8.94 J-1.08 E.07182
G1 X81.17 Y33.88 E.09818
G1 X81.882 Y33.88 E.02362
G1 X81.884 Y34.084 E.00676
G1 X82.494 Y34.084 E.02026
G1 X82.494 Y34.185 E.00337
G1 X82.822 Y40.747 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.431707
G1 F13676
G1 X82.82 Y43.552 E.08884
; LINE_WIDTH: 0.40901
G1 X82.899 Y43.609 E.0029
; LINE_WIDTH: 0.369971
G1 X82.977 Y43.666 E.00259
; CHANGE_LAYER
; Z_HEIGHT: 7.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X82.899 Y43.609 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 36/40
; update layer progress
M73 L36
M991 S0 P35 ;notify layer change
G17
G3 Z7.4 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X70.867 Y41.622
G1 Z7.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X70.384 Y41.653 E.01604
G3 X70.133 Y32.454 I-.062 J-4.601 E.47533
G3 X70.634 Y32.461 I.182 J5.098 E.01663
G3 X70.926 Y41.614 I-.312 J4.591 E.44907
G1 X70.945 Y41.212 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.838 Y41.23 E.00331
G3 X70.149 Y32.846 I-.517 J-4.177 E.41694
G3 X70.608 Y32.853 I.166 J4.67 E.01412
G3 X71.29 Y41.148 I-.287 J4.2 E.36749
G1 X71.004 Y41.201 E.00895
; WIPE_START
M204 S10000
G1 X70.838 Y41.23 E-.06372
G1 X70.379 Y41.263 E-.17491
G1 X70.149 Y41.259 E-.08742
G1 X69.691 Y41.216 E-.17472
G1 X69.241 Y41.122 E-.17469
G1 X69.03 Y41.053 E-.08454
; WIPE_END
G1 E-.04 F1800
G1 X67.876 Y33.509 Z7.6 F30000
G1 X67.267 Y29.532 Z7.6
G1 Z7.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X68.24 Y29.224 E.03384
G3 X70.16 Y28.952 I2.225 J8.804 E.06443
G3 X73.424 Y29.547 I.103 J8.691 E.11074
G1 X73.424 Y33.108 E.11812
G1 X72.325 Y32.584 E.04037
G2 X68.472 Y32.518 I-2.005 J4.524 E.13132
G2 X67.22 Y33.113 I5.985 J14.228 E.04599
G1 X67.22 Y29.557 E.11796
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.813 J7.836 E.08027
G3 X73.032 Y29.83 I.131 J7.915 E.08977
G1 X73.032 Y32.487 E.08163
G2 X71.845 Y31.987 I-3.678 J7.077 E.03959
G2 X67.612 Y32.488 I-1.518 J5.307 E.13449
G1 X67.612 Y29.89 E.07984
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.29785
G1 X68.942 Y29.467 E-.2342
G1 X69.536 Y29.384 E-.22796
; WIPE_END
G1 E-.04 F1800
G1 X72.602 Y36.373 Z7.6 F30000
G1 X74.262 Y40.155 Z7.6
G1 Z7.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X74.78 Y39.081 E.03955
G2 X74.856 Y35.203 I-4.516 J-2.029 E.13221
G2 X74.262 Y33.951 I-14.228 J5.985 E.04599
G1 X77.828 Y33.951 E.11828
G3 X78.345 Y35.923 I-8.929 J3.395 E.06775
G3 X77.827 Y40.155 I-8.623 J1.094 E.1429
G1 X74.322 Y40.155 E.11629
G1 X74.886 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X75.387 Y38.577 I-7.027 J-3.668 E.03961
G2 X74.886 Y34.343 I-5.307 J-1.518 E.13449
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.317 J2.71 E.17009
G1 X74.946 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X75.22 Y39.05 E-.29019
G1 X75.387 Y38.577 E-.1908
G1 X75.504 Y38.115 E-.18078
G1 X75.544 Y37.86 E-.09823
; WIPE_END
G1 E-.04 F1800
G1 X78.769 Y30.942 Z7.6 F30000
G1 X78.921 Y30.616 Z7.6
G1 Z7.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X78.93 Y30.646 E.00106
G3 X76.7 Y28.454 I-2.1 J-.094 E.32116
G1 X76.868 Y28.451 E.00559
G3 X78.914 Y30.273 I-.038 J2.102 E.099
G1 X78.92 Y30.556 E.00936
G1 X78.527 Y30.554 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.537 Y30.629 E.00234
G3 X76.724 Y28.846 I-1.708 J-.076 E.24198
G1 X76.859 Y28.843 E.00416
G3 X78.524 Y30.325 I-.03 J1.709 E.0746
G1 X78.526 Y30.494 E.00516
; WIPE_START
M204 S10000
G1 X78.537 Y30.629 E-.05159
G1 X78.49 Y30.928 E-.11516
G1 X78.45 Y31.074 E-.0575
G1 X78.334 Y31.352 E-.11452
G1 X78.169 Y31.606 E-.11523
G1 X77.962 Y31.827 E-.11487
G1 X77.72 Y32.008 E-.11486
G1 X77.541 Y32.098 E-.07627
; WIPE_END
G1 E-.04 F1800
G1 X69.91 Y31.924 Z7.6 F30000
G1 X65.494 Y31.823 Z7.6
G1 Z7.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X65.483 Y31.852 E.00104
G3 X63.7 Y28.454 I-1.652 J-1.3 E.2778
G1 X63.868 Y28.451 E.00559
G3 X65.688 Y31.537 I-.038 J2.102 E.14228
G1 X65.528 Y31.773 E.00945
G1 X65.143 Y31.634 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X64.965 Y31.831 E.00816
G3 X63.724 Y28.846 I-1.136 J-1.278 E.19997
G1 X63.859 Y28.843 E.00416
G3 X65.186 Y31.593 I-.03 J1.709 E.11595
; WIPE_START
M204 S10000
G1 X64.965 Y31.831 E-.12348
G1 X64.72 Y32.008 E-.11502
G1 X64.45 Y32.144 E-.11486
G1 X64.175 Y32.225 E-.10887
G1 X63.859 Y32.263 E-.12083
G1 X63.558 Y32.243 E-.1149
G1 X63.41 Y32.213 E-.05746
G1 X63.398 Y32.209 E-.00458
; WIPE_END
G1 E-.04 F1800
G1 X62.822 Y39.819 Z7.6 F30000
G1 X62.8 Y40.107 Z7.6
G1 Z7.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X62.492 Y39.135 E.03384
G3 X62.299 Y38.183 I9.269 J-2.379 E.03222
G3 X62.816 Y33.951 I8.623 J-1.094 E.1429
G1 X66.381 Y33.951 E.11828
G1 X65.863 Y35.025 E.03955
G2 X65.777 Y38.879 I4.52 J2.03 E.13134
G2 X66.381 Y40.155 I14.521 J-6.096 E.04686
G1 X62.825 Y40.155 E.11795
G1 X63.099 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.317 J-2.71 E.17009
G1 X65.757 Y34.343 E.08168
G2 X65.256 Y35.53 I6.931 J3.627 E.03965
G2 X65.757 Y39.763 I5.308 J1.517 E.13446
G1 X63.159 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X62.87 Y39.034 E-.29785
G1 X62.736 Y38.433 E-.23414
G1 X62.652 Y37.839 E-.22801
; WIPE_END
G1 E-.04 F1800
G1 X65.914 Y43.459 Z7.6 F30000
G1 Z7.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X65.93 Y43.646 E.00622
G3 X63.7 Y41.454 I-2.1 J-.094 E.32108
G1 X63.868 Y41.451 E.00559
G3 X65.914 Y43.274 I-.038 J2.101 E.09899
G1 X65.914 Y43.399 E.00418
G1 X65.524 Y43.434 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.535 Y43.477 E.00135
G3 X63.724 Y41.846 I-1.705 J.072 E.24612
G1 X63.859 Y41.843 E.00416
G3 X65.495 Y43.177 I-.03 J1.706 E.0699
G1 X65.518 Y43.375 E.00613
; WIPE_START
M204 S10000
G1 X65.535 Y43.477 E-.03944
G1 X65.53 Y43.628 E-.05757
G1 X65.49 Y43.928 E-.11488
G1 X65.45 Y44.074 E-.05751
G1 X65.334 Y44.352 E-.11452
G1 X65.169 Y44.606 E-.11523
G1 X64.962 Y44.827 E-.11487
G1 X64.72 Y45.008 E-.11485
G1 X64.647 Y45.045 E-.03114
; WIPE_END
G1 E-.04 F1800
G1 X67.22 Y40.993 Z7.6 F30000
G1 Z7.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X68.294 Y41.511 E.03956
G2 X72.373 Y41.5 I2.027 J-4.469 E.13956
G1 X73.424 Y40.993 E.03868
G1 X73.424 Y44.559 E.11828
G3 X71.452 Y45.076 I-3.395 J-8.929 E.06775
G3 X67.22 Y44.559 I-1.094 J-8.623 E.1429
G1 X67.22 Y41.053 E.11629
G1 X67.612 Y41.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X68.131 Y41.868 E.01773
G2 X72.537 Y41.856 I2.19 J-4.827 E.1396
G1 X73.032 Y41.617 E.01688
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.317 E.17009
G1 X67.612 Y41.677 E.07983
; WIPE_START
M204 S10000
G1 X68.131 Y41.868 E-.21037
G1 X68.799 Y42.119 E-.27085
G1 X69.259 Y42.235 E-.18053
G1 X69.515 Y42.27 E-.09825
; WIPE_END
G1 E-.04 F1800
G1 X74.722 Y43.585 Z7.6 F30000
G1 Z7.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X74.729 Y43.553 E.00109
G3 X76.7 Y41.454 I2.102 J-.001 E.1052
G1 X76.868 Y41.451 E.00559
G3 X74.765 Y43.939 I-.038 J2.101 E.31438
G1 X74.729 Y43.645 E.00982
G1 X75.114 Y43.525 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.149 Y43.254 E.0084
G3 X76.724 Y41.846 I1.681 J.296 E.07
G1 X76.859 Y41.843 E.00416
G3 X75.123 Y43.584 I-.03 J1.706 E.24516
; WIPE_START
M204 S10000
G1 X75.149 Y43.254 E-.12571
G1 X75.217 Y42.96 E-.1146
G1 X75.276 Y42.821 E-.05753
G1 X75.421 Y42.573 E-.10884
G1 X75.626 Y42.33 E-.12086
G1 X75.86 Y42.139 E-.1149
G1 X76.124 Y41.992 E-.11483
G1 X76.131 Y41.989 E-.00275
; WIPE_END
G1 E-.04 F1800
G1 X68.615 Y43.318 Z7.6 F30000
G1 X58.22 Y45.155 Z7.6
G1 Z7.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.021 J-1.607 E.08236
G1 X61.424 Y30.537 E.43229
G2 X59.837 Y28.951 I-1.606 J.019 E.08238
G1 X58.22 Y28.951 E.05367
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12592
G1 X77.912 Y28.159 E.67962
G3 X79.22 Y29.564 I-.1 J1.405 E.07008
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.944 Y30.175 I.191 J1.793 E.01734
G3 X83.22 Y30.569 I-.134 J.386 E.01703
G1 X83.22 Y43.537 E.43018
G3 X82.806 Y43.951 I-.402 J.012 E.02174
G1 X82.424 Y43.951 E.01268
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.11911
G3 X77.81 Y45.951 I-1.401 J.008 E.07356
G1 X57.424 Y45.951 E.67626
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.01 J-1.215 E.058
G1 X61.032 Y30.547 E.39979
G2 X59.827 Y29.343 I-1.213 J.009 E.05802
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X77.939 Y27.767 E.64244
G3 X79.612 Y29.557 I-.131 J1.798 E.08274
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.904 Y29.767 I.392 J8.326 E.02682
G3 X83.612 Y30.558 I-.095 J.797 E.03563
G1 X83.612 Y43.547 E.39911
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.0985
G3 X77.817 Y46.343 I-1.793 J.001 E.08661
G1 X57.032 Y46.343 E.63869
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46247
G1 X60.086 Y44.733 E-.09889
G1 X60.314 Y44.659 E-.09124
G1 X60.533 Y44.532 E-.09617
G1 X60.556 Y44.513 E-.01123
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z7.6 F30000
G1 Z7.2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.470633
G1 F14729.502
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 F15000
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432131
G2 X59.853 Y45.553 I.913 J-72.069 E.05826
G1 X60.025 Y45.548 E.00546
; LINE_WIDTH: 0.47372
G1 F14623.967
G2 X60.528 Y45.494 I-.487 J-6.852 E.01775
G1 X61.684 Y44.837 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F15000
G1 X61.483 Y44.822 E.0062
G1 X61.385 Y44.759 E.00356
G1 X61.143 Y45.046 E.01153
G1 X60.887 Y45.221 E.00953
G1 X60.932 Y45.559 E.01048
G1 X62.018 Y45.559 E.03337
G1 X61.994 Y45.435 E.00387
G1 X62.076 Y45.334 E.004
G1 X61.721 Y44.885 E.01758
G1 X61.469 Y44.346 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.116535
G1 F15000
G1 X61.593 Y44.138 E.00145
G1 X61.627 Y42.635 F30000
; LINE_WIDTH: 0.146416
G1 F15000
G1 X61.758 Y42.444 E.00196
; LINE_WIDTH: 0.112214
G1 X61.827 Y42.348 E.00066
G1 X62.487 Y45.463 F30000
; LINE_WIDTH: 0.108033
G1 F15000
G1 X62.59 Y45.548 E.00071
; LINE_WIDTH: 0.138558
G1 X62.669 Y45.613 E.0008
; LINE_WIDTH: 0.170434
G1 X62.848 Y45.747 E.00232
G1 X62.991 Y45.725 F30000
; LINE_WIDTH: 0.127465
G1 F15000
G3 X62.631 Y45.653 I1.395 J-7.863 E.00253
G1 X64.756 Y45.747 F30000
; LINE_WIDTH: 0.150815
G1 F15000
G1 X64.976 Y45.591 E.00238
; LINE_WIDTH: 0.11233
G1 X65.071 Y45.52 E.00067
G1 X68.572 Y45.176 F30000
; LINE_WIDTH: 0.549754
G1 F12430.12
G1 X68.799 Y45.485 E.01582
G1 X68.962 Y45.498 E.00675
; LINE_WIDTH: 0.528868
G1 F12964.364
G1 X69.125 Y45.511 E.00647
; LINE_WIDTH: 0.495094
G1 F13932.691
G1 X69.467 Y45.531 E.01263
; LINE_WIDTH: 0.446822
G1 F15000
G1 X70.156 Y45.552 E.02266
G1 X71.167 Y45.532 E.03331
; LINE_WIDTH: 0.494007
G1 F13966.288
G1 X71.509 Y45.511 E.01257
; LINE_WIDTH: 0.528131
G1 F12984.044
G1 X71.681 Y45.498 E.00683
; LINE_WIDTH: 0.554974
G1 F12303.407
G1 X71.844 Y45.485 E.00681
; LINE_WIDTH: 0.547894
G1 F12475.891
G1 X72.071 Y45.177 E.01576
G1 X75.487 Y45.463 F30000
; LINE_WIDTH: 0.108032
G1 F15000
G1 X75.59 Y45.548 E.00071
; LINE_WIDTH: 0.138558
G1 X75.669 Y45.613 E.0008
; LINE_WIDTH: 0.170434
G1 X75.848 Y45.747 E.00232
G1 X75.991 Y45.725 F30000
; LINE_WIDTH: 0.127466
G1 F15000
G3 X75.631 Y45.653 I1.397 J-7.871 E.00253
G1 X77.656 Y45.725 F30000
; LINE_WIDTH: 0.118079
G1 F15000
G1 X77.769 Y45.701 E.00071
; LINE_WIDTH: 0.157648
G1 X77.882 Y45.677 E.00108
; LINE_WIDTH: 0.184935
G2 X78.551 Y45.497 I-3.183 J-13.207 E.00803
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.293128
G1 F15000
G3 X78.139 Y45.583 I-1.042 J-1.812 E.00317
; LINE_WIDTH: 0.260965
G1 X78.064 Y45.616 E.00146
; LINE_WIDTH: 0.235908
G1 X77.705 Y45.747 E.00602
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.335271
G1 F15000
G2 X78.733 Y45.079 I-.791 J-1.295 E.01508
G1 X78.744 Y45.064 E.00044
; LINE_WIDTH: 0.299046
M73 P89 R1
G2 X78.851 Y44.875 I-2.638 J-1.614 E.00454
G1 X78.855 Y44.865 E.00021
; LINE_WIDTH: 0.247726
G2 X78.914 Y44.717 I-1.948 J-.856 E.00266
; LINE_WIDTH: 0.19643
G1 X79.008 Y44.389 E.00427
G1 X78.994 Y44.386 F30000
; LINE_WIDTH: 0.106301
G1 F15000
G3 X78.828 Y45.193 I-21.616 J-4.012 E.00425
G1 X78.994 Y42.719 F30000
; LINE_WIDTH: 0.112239
G1 F15000
G2 X78.93 Y42.392 I-8.294 J1.446 E.00188
G1 X78.907 Y42.446 F30000
; LINE_WIDTH: 0.138771
G1 F15000
G1 X78.834 Y42.353 E.00092
; LINE_WIDTH: 0.112311
G1 X78.761 Y42.261 E.00067
G1 X78.622 Y42.142 F30000
; FEATURE: Bridge
; LINE_WIDTH: 0.40785
; LAYER_HEIGHT: 0.4
G1 F3000
G1 X78.85 Y41.914 E.01715
G1 X78.85 Y41.266 E.03447
G1 X78.434 Y41.682 E.03127
G1 X78.054 Y41.414 E.02474
G1 X82.85 Y36.619 E.36099
G1 X82.85 Y37.266 E.03447
G1 X79.535 Y40.581 E.24952
G1 X80.183 Y40.581 E.03447
G1 X82.85 Y37.914 E.20078
G1 X82.85 Y38.561 E.03447
G1 X80.83 Y40.581 E.15204
G1 X81.478 Y40.581 E.03447
G1 X82.85 Y39.209 E.1033
G1 X82.85 Y39.856 E.03447
G1 X81.923 Y40.784 E.0698
G1 X82.822 Y40.747 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.431707
; LAYER_HEIGHT: 0.2
G1 F15000
G1 X82.82 Y43.552 E.08885
; LINE_WIDTH: 0.408978
G1 X82.899 Y43.609 E.0029
; LINE_WIDTH: 0.369868
G1 X82.977 Y43.666 E.00259
; WIPE_START
G1 X82.899 Y43.609 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X79.016 Y42.599 Z7.6 F30000
G1 Z7.2
G1 E.8 F1800
; LINE_WIDTH: 0.165042
G1 F15000
G1 X78.907 Y42.446 E.00187
G1 X77.443 Y41.378 F30000
; FEATURE: Bridge
; LINE_WIDTH: 0.40785
; LAYER_HEIGHT: 0.4
G1 F3000
G1 X82.85 Y35.971 E.40701
G1 X82.85 Y35.324 E.03447
G1 X78.307 Y39.867 E.34197
G2 X78.571 Y38.955 I-5.042 J-1.953 E.05055
G1 X82.85 Y34.676 E.32212
G1 X82.85 Y34.029 E.03447
G1 X78.714 Y38.165 E.31133
G2 X78.778 Y37.453 I-4.408 J-.757 E.03808
G1 X82.503 Y33.728 E.28039
G1 X82.238 Y33.728 E.01412
G1 X82.237 Y33.525 E.01084
G1 X82.059 Y33.525 E.00948
G1 X78.784 Y36.8 E.24656
G2 X78.749 Y36.187 I-7.531 J.123 E.03267
G1 X81.412 Y33.525 E.20045
G1 X80.764 Y33.525 E.03447
G1 X78.669 Y35.62 E.15772
G2 X78.556 Y35.085 I-3.396 J.436 E.02912
G1 X80.117 Y33.525 E.11747
G1 X79.469 Y33.525 E.03447
G1 X78.415 Y34.579 E.07934
G1 X78.259 Y34.087 E.02744
G1 X78.85 Y33.496 E.04449
G1 X78.85 Y32.849 E.03447
G1 X78.103 Y33.596 E.05624
G1 X78.098 Y33.581 E.00083
G1 X77.47 Y33.581 E.03342
G1 X78.85 Y32.201 E.10386
G1 X78.85 Y32.045 E.00835
G1 X78.302 Y32.535 E.03913
G3 X77.473 Y32.93 I-1.42 J-1.909 E.04919
G1 X76.823 Y33.581 E.04899
G1 X76.175 Y33.581 E.03447
G1 X76.941 Y32.815 E.05768
G1 X75.607 Y33.559 F30000
; Slow Down Start
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.41999
; LAYER_HEIGHT: 0.2
G1 F3000;_EXTRUDE_SET_SPEED
G1 X74.299 Y33.559 E.0402
G2 X74.123 Y33.396 I-.296 J.143 E.00753
G1 X74.116 Y33.309 E.00268
G1 X73.816 Y33.076 E.01168
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.44254
;_EXTRUDE_SET_SPEED
G1 X73.816 Y32.398 E.02206
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.470637
;_EXTRUDE_SET_SPEED
G3 X73.861 Y31.058 I9.874 J-.339 E.04677
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.49901
;_EXTRUDE_SET_SPEED
G1 X73.849 Y30.553 E.01875
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.469955
;_EXTRUDE_SET_SPEED
G1 X73.849 Y30.288 E.00922
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.449227
;_EXTRUDE_SET_SPEED
G2 X73.796 Y29.313 I-6.355 J-.14 E.03236
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.41999
;_EXTRUDE_SET_SPEED
G1 X73.684 Y29.218 E.00452
G1 X72.71 Y28.911 E.03137
G1 X72.764 Y28.79 E.00406
G1 X72.619 Y28.55 E.00861
G1 X75.021 Y28.55 E.07381
G1 X75 Y28.663 E.00352
G1 X75.087 Y28.777 E.00442
G1 X75.014 Y28.846 E.0031
G1 X74.679 Y29.275 E.01675
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.43695
;_EXTRUDE_SET_SPEED
G1 X74.609 Y29.418 E.00509
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.457483
;_EXTRUDE_SET_SPEED
G2 X74.336 Y30.088 I3.925 J1.992 E.02448
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.49149
;_EXTRUDE_SET_SPEED
G1 X74.293 Y30.534 E.01636
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.4706
;_EXTRUDE_SET_SPEED
G1 X74.316 Y30.79 E.00898
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.451333
;_EXTRUDE_SET_SPEED
G1 X74.34 Y31.047 E.00858
G1 X74.56 Y31.603 E.0199
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.41999
;_EXTRUDE_SET_SPEED
G2 X75.405 Y32.606 I2.472 J-1.224 E.04069
G1 X75.791 Y32.825 E.01364
G1 X76.212 Y32.953 E.01354
G1 X75.649 Y33.516 E.02446
; Slow Down End
G1 X74.51 Y33.122 F30000
; Slow Down Start
; LINE_WIDTH: 0.53784
G1 F3000;_EXTRUDE_SET_SPEED
G1 X74.45 Y33.02 E.00478
G1 X74.252 Y32.841 E.01077
G1 X74.252 Y31.948 E.03604
G1 X74.405 Y32.208 E.01219
G2 X75.426 Y33.122 I2.652 J-1.938 E.05567
G3 X74.57 Y33.122 I-.551 J-276.47 E.03452
; Slow Down End
G1 X74.161 Y29.561 F30000
; Slow Down Start
; LINE_WIDTH: 0.35699
G1 F3000;_EXTRUDE_SET_SPEED
G1 X74.397 Y29.075 E.01384
G1 X74.525 Y28.896 E.00563
G1 X73.797 Y28.896 E.01863
G1 X74.105 Y29.159 E.01036
G1 X74.153 Y29.502 E.00888
; Slow Down End
G1 X75.486 Y28.643 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112299
G1 F15000
G1 X75.577 Y28.568 E.00067
; LINE_WIDTH: 0.138845
G1 X75.669 Y28.493 E.00092
; LINE_WIDTH: 0.170488
G1 X75.848 Y28.358 E.00233
G1 X75.99 Y28.38 F30000
; LINE_WIDTH: 0.12886
G1 F15000
G2 X75.63 Y28.454 I1.498 J8.221 E.00258
G1 X77.66 Y28.375 F30000
; LINE_WIDTH: 0.181375
G1 F15000
G3 X78.549 Y28.607 I-5.038 J21.133 E.01037
G1 X78.277 Y28.595 F30000
; LINE_WIDTH: 0.335424
G1 F15000
G3 X78.733 Y29.026 I-.791 J1.295 E.01508
G1 X78.744 Y29.042 E.00044
; LINE_WIDTH: 0.299033
G3 X78.851 Y29.231 I-2.624 J1.606 E.00454
G1 X78.855 Y29.241 E.00021
; LINE_WIDTH: 0.247781
G3 X78.914 Y29.388 I-1.955 J.859 E.00265
; LINE_WIDTH: 0.197161
G1 X79.009 Y29.717 E.0043
G1 X78.994 Y29.719 F30000
; LINE_WIDTH: 0.112333
G1 F15000
G2 X78.825 Y28.907 I-18.06 J3.337 E.0047
G1 X78.277 Y28.595 F30000
; LINE_WIDTH: 0.293099
G1 F15000
G2 X78.139 Y28.523 I-1.038 J1.803 E.00316
; LINE_WIDTH: 0.260968
G1 X78.064 Y28.49 E.00146
; LINE_WIDTH: 0.236403
G1 X77.704 Y28.359 E.00604
G1 X78.994 Y31.386 F30000
; LINE_WIDTH: 0.106574
G1 F15000
G3 X78.928 Y31.715 I-7.024 J-1.227 E.00174
G1 X78.909 Y31.657 F30000
; LINE_WIDTH: 0.139556
G1 F15000
G1 X78.835 Y31.751 E.00094
; LINE_WIDTH: 0.112567
G1 X78.76 Y31.845 E.00068
G1 X78.909 Y31.657 F30000
; LINE_WIDTH: 0.165755
G1 F15000
G1 X79.016 Y31.506 E.00185
; WIPE_START
G1 X78.909 Y31.657 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X82.982 Y30.449 Z7.6 F30000
G1 Z7.2
G1 E.8 F1800
; LINE_WIDTH: 0.430333
G1 F15000
G1 X82.82 Y30.554 E.00609
G1 X82.822 Y33.358 E.08853
G1 X73.995 Y33.921 F30000
; LINE_WIDTH: 0.120406
G1 F15000
G1 X73.91 Y33.791 E.00098
G1 X73.808 Y33.748 E.0007
G1 X73.627 Y33.491 F30000
; LINE_WIDTH: 0.117156
G1 F15000
G1 X73.44 Y33.367 E.00136
; WIPE_START
G1 X73.627 Y33.491 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X72.071 Y28.929 Z7.6 F30000
G1 Z7.2
G1 E.8 F1800
; LINE_WIDTH: 0.547582
G1 F12483.614
G1 X71.844 Y28.621 E.01574
; LINE_WIDTH: 0.554968
G1 F12303.553
G1 X71.681 Y28.608 E.00682
; LINE_WIDTH: 0.52812
G1 F12984.352
G1 X71.509 Y28.594 E.00683
; LINE_WIDTH: 0.494009
G1 F13966.216
G1 X71.167 Y28.574 E.01257
; LINE_WIDTH: 0.446822
G1 F15000
G1 X70.156 Y28.554 E.03331
G1 X69.467 Y28.574 E.02266
; LINE_WIDTH: 0.495081
G1 F13933.094
G1 X69.125 Y28.595 E.01263
; LINE_WIDTH: 0.528875
G1 F12964.164
G1 X68.962 Y28.608 E.00647
; LINE_WIDTH: 0.549728
G1 F12430.746
G1 X68.799 Y28.621 E.00674
G1 X68.572 Y28.929 E.0158
; WIPE_START
G1 X68.799 Y28.621 E-.53268
G1 X68.962 Y28.608 E-.22732
; WIPE_END
G1 E-.04 F1800
G1 X66.827 Y31.569 Z7.6 F30000
G1 Z7.2
G1 E.8 F1800
; Slow Down Start
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.41999
G1 F3000;_EXTRUDE_SET_SPEED
G1 X66.827 Y33.08 E.04641
G1 X66.576 Y33.247 E.00928
G1 X66.349 Y33.559 E.01185
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.4433
;_EXTRUDE_SET_SPEED
G1 X65.7 Y33.559 E.02116
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.471074
;_EXTRUDE_SET_SPEED
G3 X64.351 Y33.512 I-.324 J-10.174 E.04715
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.496765
;_EXTRUDE_SET_SPEED
G1 X63.844 Y33.525 E.01874
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.470525
;_EXTRUDE_SET_SPEED
G1 X63.591 Y33.527 E.0088
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.446851
;_EXTRUDE_SET_SPEED
G2 X62.573 Y33.584 I-.071 J7.895 E.03359
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.41999
;_EXTRUDE_SET_SPEED
G1 X62.487 Y33.69 E.00421
G1 X62.178 Y34.664 E.03138
G1 X62.058 Y34.611 E.00402
G1 X61.816 Y34.758 E.0087
G1 X61.816 Y32.223 E.07788
G1 X61.93 Y32.167 E.00392
G1 X62.405 Y32.606 E.01985
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.435068
;_EXTRUDE_SET_SPEED
G1 X62.617 Y32.724 E.00776
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.456784
;_EXTRUDE_SET_SPEED
G1 X62.83 Y32.841 E.00819
G1 X63.409 Y33.042 E.02067
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.48844
;_EXTRUDE_SET_SPEED
G1 X63.873 Y33.081 E.01693
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.470165
;_EXTRUDE_SET_SPEED
G1 X64.122 Y33.053 E.00872
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.45192
;_EXTRUDE_SET_SPEED
G1 X64.371 Y33.024 E.00834
G1 X64.921 Y32.791 E.01993
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.41999
;_EXTRUDE_SET_SPEED
G2 X65.538 Y32.354 I-.91 J-1.936 E.02334
G1 X65.906 Y31.923 E.0174
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.437998
;_EXTRUDE_SET_SPEED
G1 X66.021 Y31.701 E.00806
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.459899
;_EXTRUDE_SET_SPEED
G1 X66.137 Y31.479 E.00851
G1 X66.325 Y30.912 E.02031
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.504415
;_EXTRUDE_SET_SPEED
G1 X66.349 Y30.461 E.01699
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.470983
;_EXTRUDE_SET_SPEED
G1 X66.328 Y30.238 E.0078
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.45861
;_EXTRUDE_SET_SPEED
G1 X66.307 Y30.015 E.00757
G1 X66.11 Y29.563 E.01673
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.41999
;_EXTRUDE_SET_SPEED
G1 X65.798 Y29.033 E.0189
G1 X65.47 Y28.708 E.01418
G1 X65.54 Y28.615 E.00358
G1 X65.534 Y28.549 E.00205
G1 X68.023 Y28.549 E.07648
G1 X67.879 Y28.789 E.00861
G1 X67.932 Y28.909 E.00404
G1 X66.959 Y29.218 E.03136
G1 X66.851 Y29.306 E.00427
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.439043
;_EXTRUDE_SET_SPEED
G1 X66.839 Y29.352 E.00153
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.455978
;_EXTRUDE_SET_SPEED
G1 X66.789 Y29.899 E.01849
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.49411
;_EXTRUDE_SET_SPEED
G1 X66.793 Y30.47 E.02099
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.470983
;_EXTRUDE_SET_SPEED
G1 X66.792 Y30.722 E.00876
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.449949
;_EXTRUDE_SET_SPEED
G2 X66.824 Y31.51 I6.132 J.15 E.02617
; Slow Down End
G1 X66.838 Y28.898 F30000
; Slow Down Start
; LINE_WIDTH: 0.36436
G1 F3000;_EXTRUDE_SET_SPEED
G1 X66.546 Y29.137 E.00988
G1 X66.478 Y29.492 E.00946
G3 X66.124 Y28.898 I10.296 J-6.542 E.01811
G1 X66.778 Y28.898 E.01712
; Slow Down End
G1 X66.393 Y32.847 F30000
; Slow Down Start
; LINE_WIDTH: 0.537033
G1 F3000;_EXTRUDE_SET_SPEED
G1 X66.335 Y32.885 E.00277
G1 X66.116 Y33.122 E.01298
G1 X65.226 Y33.122 E.03583
G1 X65.531 Y32.933 E.01442
G2 X66.393 Y31.938 I-2.015 J-2.615 E.05337
G1 X66.393 Y32.787 E.03418
; Slow Down End
G1 X62.856 Y33.211 F30000
; Slow Down Start
; LINE_WIDTH: 0.36091
G1 F3000;_EXTRUDE_SET_SPEED
G1 X62.727 Y33.211 E.00336
G1 X62.401 Y33.282 E.00863
G1 X62.163 Y33.576 E.0098
G1 X62.184 Y32.875 E.01816
G1 X62.622 Y33.129 E.01309
G1 X62.8 Y33.191 E.00489
; Slow Down End
G1 X61.828 Y31.758 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112321
G1 F15000
G1 X61.758 Y31.662 E.00067
; LINE_WIDTH: 0.146549
G1 X61.627 Y31.471 E.00196
G1 X61.564 Y30.003 F30000
; LINE_WIDTH: 0.114496
G1 F15000
G1 X61.559 Y29.936 E.0004
G2 X61.469 Y29.759 I-.52 J.153 E.00116
G1 X61.675 Y29.273 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F15000
G1 X62.087 Y28.777 E.01983
G1 X61.999 Y28.662 E.00444
G1 X62.022 Y28.548 E.00357
G1 X60.932 Y28.548 E.03349
G1 X60.887 Y28.885 E.01046
G1 X61.209 Y29.129 E.01241
G1 X61.384 Y29.347 E.00859
G1 X61.557 Y29.256 E.006
G1 X61.616 Y29.264 E.00183
G1 X62.486 Y28.643 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112299
G1 F15000
G1 X62.577 Y28.568 E.00067
; LINE_WIDTH: 0.138845
G1 X62.669 Y28.493 E.00092
; LINE_WIDTH: 0.170488
G1 X62.848 Y28.358 E.00233
G1 X62.99 Y28.38 F30000
; LINE_WIDTH: 0.128859
G1 F15000
G2 X62.63 Y28.454 I1.496 J8.213 E.00258
G1 X60.528 Y28.612 F30000
; LINE_WIDTH: 0.47356
G1 F14629.386
G2 X60.042 Y28.558 I-.777 J4.836 E.01717
; LINE_WIDTH: 0.432211
G1 F15000
G1 X59.853 Y28.553 E.00598
G2 X58.016 Y28.553 I-.924 J71.999 E.05828
; LINE_WIDTH: 0.448395
G1 X57.935 Y28.57 E.00272
; LINE_WIDTH: 0.470635
G1 F14729.449
G1 X57.855 Y28.586 E.00287
G1 X57.822 Y28.747 E.00573
; LINE_WIDTH: 0.43172
G1 F15000
G1 X57.822 Y31.747 E.09505
; WIPE_START
G1 X57.822 Y29.747 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X61.89 Y35.531 Z7.6 F30000
G1 Z7.2
G1 E.8 F1800
; LINE_WIDTH: 0.55496
G1 F12303.725
G1 X61.877 Y35.694 E.00681
; LINE_WIDTH: 0.528117
G1 F12984.413
G1 X61.863 Y35.866 E.00683
; LINE_WIDTH: 0.494009
G1 F13966.216
G1 X61.843 Y36.207 E.01257
; LINE_WIDTH: 0.446822
G1 F15000
G1 X61.822 Y37.219 E.03331
G1 X61.843 Y37.907 E.02266
; LINE_WIDTH: 0.495082
G1 F13933.076
G1 X61.864 Y38.249 E.01263
; LINE_WIDTH: 0.528883
G1 F12963.967
G1 X61.877 Y38.412 E.00647
; LINE_WIDTH: 0.547388
G1 F12488.412
G1 X61.89 Y38.575 E.00671
G1 X62.198 Y38.802 E.01575
; WIPE_START
G1 X61.89 Y38.575 E-.53292
G1 X61.877 Y38.412 E-.22708
; WIPE_END
G1 E-.04 F1800
G1 X64.796 Y40.547 Z7.6 F30000
G1 Z7.2
G1 E.8 F1800
; Slow Down Start
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.41999
G1 F3000;_EXTRUDE_SET_SPEED
G1 X66.349 Y40.547 E.04769
G1 X66.526 Y40.809 E.00972
G1 X66.827 Y41.026 E.0114
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.439043
;_EXTRUDE_SET_SPEED
G1 X66.827 Y41.696 E.02164
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.466881
;_EXTRUDE_SET_SPEED
G3 X66.789 Y42.899 I-8.426 J.335 E.04162
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.49411
;_EXTRUDE_SET_SPEED
G1 X66.793 Y43.47 E.02099
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.470983
;_EXTRUDE_SET_SPEED
G1 X66.792 Y43.722 E.00876
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.451589
;_EXTRUDE_SET_SPEED
G1 X66.791 Y43.973 E.00837
G1 X66.852 Y44.801 E.02766
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.41999
;_EXTRUDE_SET_SPEED
G1 X66.959 Y44.887 E.00421
G1 X67.931 Y45.196 E.03135
G1 X67.878 Y45.317 E.00404
G1 X68.025 Y45.559 E.0087
G1 X65.537 Y45.559 E.07647
G1 X65.547 Y45.5 E.00183
G1 X65.477 Y45.408 E.00354
G1 X65.568 Y45.327 E.00375
G1 X65.906 Y44.924 E.01616
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.437998
;_EXTRUDE_SET_SPEED
G1 X66.021 Y44.701 E.00806
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.459899
;_EXTRUDE_SET_SPEED
G1 X66.137 Y44.479 E.00851
G1 X66.325 Y43.912 E.02031
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.504415
;_EXTRUDE_SET_SPEED
G1 X66.349 Y43.461 E.01699
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.470983
;_EXTRUDE_SET_SPEED
G1 X66.328 Y43.238 E.0078
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.45861
;_EXTRUDE_SET_SPEED
G1 X66.307 Y43.015 E.00757
G1 X66.11 Y42.563 E.01672
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.41999
;_EXTRUDE_SET_SPEED
G1 X65.798 Y42.033 E.0189
G2 X65.146 Y41.439 I-2.199 J1.759 E.0272
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.440063
;_EXTRUDE_SET_SPEED
G1 X64.93 Y41.331 E.00781
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.461715
;_EXTRUDE_SET_SPEED
G1 X64.714 Y41.224 E.00823
G1 X64.127 Y41.038 E.02103
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.502125
;_EXTRUDE_SET_SPEED
G1 X63.687 Y41.028 E.01645
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.471718
;_EXTRUDE_SET_SPEED
G1 X63.439 Y41.062 E.00875
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.45656
;_EXTRUDE_SET_SPEED
G1 X63.191 Y41.096 E.00844
G1 X62.398 Y41.505 E.03008
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.41999
;_EXTRUDE_SET_SPEED
G1 X61.938 Y41.918 E.01899
G1 X61.816 Y41.883 E.00392
G1 X61.816 Y39.347 E.07791
G1 X62.058 Y39.495 E.00872
G1 X62.178 Y39.443 E.00401
G1 X62.487 Y40.416 E.03137
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.440985
;_EXTRUDE_SET_SPEED
G1 X62.53 Y40.469 E.00222
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.458801
;_EXTRUDE_SET_SPEED
G1 X62.573 Y40.522 E.00232
G1 X63.106 Y40.589 E.0182
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.502125
;_EXTRUDE_SET_SPEED
G1 X63.621 Y40.583 E.01925
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.473578
;_EXTRUDE_SET_SPEED
G1 X63.901 Y40.585 E.00984
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.452667
;_EXTRUDE_SET_SPEED
G2 X64.737 Y40.551 I.186 J-5.72 E.02795
; Slow Down End
G1 X66.845 Y45.211 F30000
; Slow Down Start
; LINE_WIDTH: 0.36043
G1 F3000;_EXTRUDE_SET_SPEED
G1 X66.122 Y45.211 E.01871
G1 X66.233 Y45.055 E.00496
G1 X66.476 Y44.569 E.01405
G1 X66.551 Y44.974 E.01064
G1 X66.799 Y45.174 E.00823
; Slow Down End
G1 X66.39 Y41.26 F30000
; Slow Down Start
; LINE_WIDTH: 0.53845
G1 F3000;_EXTRUDE_SET_SPEED
G1 X66.166 Y41.054 E.01232
G1 X66.118 Y40.983 E.00346
G1 X65.215 Y40.983 E.03644
G1 X65.734 Y41.334 E.02529
G1 X66.092 Y41.701 E.02072
G1 X66.39 Y42.177 E.02267
G1 X66.39 Y41.32 E.03459
; Slow Down End
G1 X62.837 Y40.895 F30000
; Slow Down Start
; LINE_WIDTH: 0.36088
G1 F3000;_EXTRUDE_SET_SPEED
G1 X62.619 Y40.979 E.00606
G1 X62.165 Y41.245 E.01365
G3 X62.163 Y40.53 I28.898 J-.421 E.01854
G1 X62.401 Y40.824 E.0098
G2 X62.777 Y40.894 I.299 J-.566 E.01006
; Slow Down End
G1 X66.65 Y40.19 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114741
G1 F15000
G1 X66.764 Y40.358 E.00119
G1 X67.016 Y40.612 F30000
; LINE_WIDTH: 0.114237
G1 F15000
G1 X67.188 Y40.726 E.0012
; WIPE_START
G1 X67.016 Y40.612 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X73.456 Y40.725 Z7.6 F30000
G1 Z7.2
G1 E.8 F1800
; LINE_WIDTH: 0.114395
G1 F15000
G1 X73.627 Y40.61 E.0012
G1 X73.811 Y40.358 F30000
; LINE_WIDTH: 0.120337
G1 F15000
G1 X73.91 Y40.315 E.00068
G1 X73.995 Y40.185 E.00098
G1 X74.962 Y41.897 F30000
; Slow Down Start
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.43695
G1 F3000;_EXTRUDE_SET_SPEED
G1 X74.812 Y42.101 E.00811
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.457661
;_EXTRUDE_SET_SPEED
G1 X74.662 Y42.304 E.00854
G1 X74.336 Y43.088 E.02871
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.493995
;_EXTRUDE_SET_SPEED
G1 X74.293 Y43.534 E.01645
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.4706
;_EXTRUDE_SET_SPEED
G1 X74.314 Y43.786 E.00881
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.454863
;_EXTRUDE_SET_SPEED
G1 X74.334 Y44.038 E.00848
G1 X74.684 Y44.837 E.0293
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.41999
;_EXTRUDE_SET_SPEED
G1 X75.064 Y45.321 E.0189
G1 X74.994 Y45.435 E.0041
G1 X75.018 Y45.559 E.00387
G1 X72.617 Y45.559 E.07378
G1 X72.764 Y45.317 E.0087
G1 X72.711 Y45.197 E.00402
G1 X73.684 Y44.887 E.03138
G1 X73.79 Y44.802 E.00418
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.44192
;_EXTRUDE_SET_SPEED
G1 X73.803 Y44.693 E.00356
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.458934
;_EXTRUDE_SET_SPEED
G2 X73.86 Y44.021 I-8.642 J-1.066 E.02288
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.48578
;_EXTRUDE_SET_SPEED
G1 X73.855 Y43.768 E.00915
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.451133
;_EXTRUDE_SET_SPEED
G2 X73.816 Y42.616 I-32.806 J.528 E.03834
; Slow Down End
; Slow Down Start
; LINE_WIDTH: 0.41999
;_EXTRUDE_SET_SPEED
G1 X73.816 Y41.025 E.04887
G1 X74.095 Y40.825 E.01055
G1 X74.122 Y40.71 E.00362
G1 X74.177 Y40.684 E.00188
G1 X74.299 Y40.547 E.00562
G1 X76.256 Y40.547 E.06012
G1 X75.602 Y41.23 E.02904
G1 X75.67 Y41.348 E.00418
G1 X75.398 Y41.505 E.00966
G1 X75.006 Y41.857 E.01618
; Slow Down End
G1 X74.253 Y41.259 F30000
; Slow Down Start
; LINE_WIDTH: 0.544807
G1 F3000;_EXTRUDE_SET_SPEED
G1 X74.344 Y41.194 E.00453
G1 X74.51 Y40.989 E.01082
G1 X75.246 Y40.989 E.03011
G3 X75.103 Y41.176 I-.277 J-.063 E.00997
G1 X74.554 Y41.695 E.03088
G1 X74.253 Y42.144 E.02208
G1 X74.253 Y41.319 E.03374
; Slow Down End
G1 X74.162 Y44.547 F30000
; Slow Down Start
; LINE_WIDTH: 0.35807
G1 F3000;_EXTRUDE_SET_SPEED
G1 X74.349 Y44.95 E.01141
G1 X74.538 Y45.213 E.00831
G1 X73.795 Y45.213 E.0191
G1 X74.105 Y44.947 E.01048
G1 X74.153 Y44.607 E.00883
; Slow Down End
G1 X76.25 Y41.276 F30000
; FEATURE: Bridge
; LINE_WIDTH: 0.40785
; LAYER_HEIGHT: 0.4
G1 F3000
G1 X77.001 Y40.525 E.05658
G1 X77.649 Y40.525 E.03447
G1 X76.882 Y41.292 E.05773
; WIPE_START
G1 X77.649 Y40.525 E-.41216
G1 X77.001 Y40.525 E-.24605
G1 X76.812 Y40.714 E-.10179
; WIPE_END
G1 E-.04 F1800
G1 X70.741 Y36.088 Z7.6 F30000
G1 X67.188 Y33.38 Z7.6
G1 Z7.2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.114195
; LAYER_HEIGHT: 0.2
G1 F15000
G1 X67.016 Y33.494 E.0012
G1 X66.763 Y33.747 F30000
; LINE_WIDTH: 0.114407
G1 F15000
G1 X66.65 Y33.915 E.00118
; WIPE_START
G1 X66.763 Y33.747 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.198 Y35.303 Z7.6 F30000
G1 Z7.2
G1 E.8 F1800
; LINE_WIDTH: 0.547513
G1 F12485.316
G1 X61.89 Y35.531 E.01574
; WIPE_START
G1 X62.198 Y35.303 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X65.071 Y28.586 Z7.6 F30000
G1 Z7.2
G1 E.8 F1800
; LINE_WIDTH: 0.112295
G1 F15000
G1 X64.976 Y28.515 E.00067
; LINE_WIDTH: 0.150621
G1 X64.757 Y28.358 E.00236
; WIPE_START
G1 X64.976 Y28.515 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X61.472 Y35.295 Z7.6 F30000
G1 X57.822 Y42.358 Z7.6
G1 Z7.2
G1 E.8 F1800
; LINE_WIDTH: 0.43172
G1 F15000
G1 X57.822 Y45.358 E.09505
; CHANGE_LAYER
; Z_HEIGHT: 7.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X57.822 Y43.358 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 37/40
; update layer progress
M73 L37
M991 S0 P36 ;notify layer change
G17
G3 Z7.6 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X71.154 Y41.578
G1 Z7.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X71.134 Y41.58 E.00066
G3 X70.133 Y32.454 I-.822 J-4.528 E.50104
G1 X70.364 Y32.451 E.00767
G3 X71.623 Y41.463 I-.052 J4.601 E.4337
G1 X71.212 Y41.564 E.01402
G1 X70.958 Y41.21 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.609 Y41.252 E.0108
G3 X70.149 Y32.846 I-.297 J-4.199 E.41048
G1 X70.36 Y32.843 E.00647
G3 X71.065 Y41.194 I-.048 J4.209 E.38162
G1 X71.017 Y41.201 E.00148
; WIPE_START
M204 S10000
G1 X70.609 Y41.252 E-.15636
G1 X70.379 Y41.263 E-.08758
G1 X69.92 Y41.244 E-.1746
G1 X69.465 Y41.175 E-.17467
G1 X69.041 Y41.062 E-.1668
; WIPE_END
G1 E-.04 F1800
G1 X67.881 Y33.519 Z7.8 F30000
G1 X67.267 Y29.532 Z7.8
G1 Z7.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X68.24 Y29.224 E.03384
G3 X70.16 Y28.952 I2.225 J8.804 E.06443
G3 X73.424 Y29.547 I.103 J8.691 E.11074
G1 X73.424 Y33.113 E.11828
G1 X72.35 Y32.595 E.03953
G2 X68.496 Y32.508 I-2.03 J4.528 E.13135
G2 X67.22 Y33.113 I6.091 J14.509 E.04686
G1 X67.22 Y29.557 E.11796
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.813 J7.836 E.08027
G3 X73.032 Y29.83 I.131 J7.915 E.08977
G1 X73.032 Y32.488 E.08168
G2 X71.845 Y31.987 I-3.666 J7.024 E.03963
G2 X67.612 Y32.488 I-1.518 J5.307 E.13447
G1 X67.612 Y29.89 E.07983
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.29784
G1 X68.942 Y29.467 E-.23422
G1 X69.536 Y29.384 E-.22794
; WIPE_END
G1 E-.04 F1800
G1 X72.602 Y36.373 Z7.8 F30000
G1 X74.262 Y40.155 Z7.8
G1 Z7.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X74.779 Y39.082 E.03953
G2 X74.858 Y35.208 I-4.525 J-2.03 E.13202
G2 X74.262 Y33.951 I-14.294 J6.01 E.04619
G1 X77.828 Y33.951 E.11828
G3 X78.345 Y35.923 I-8.93 J3.395 E.06775
G3 X77.827 Y40.155 I-8.623 J1.094 E.1429
G1 X74.322 Y40.155 E.11629
G1 X74.886 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X75.388 Y38.576 I-7.024 J-3.666 E.03963
G2 X74.886 Y34.343 I-5.307 J-1.518 E.13448
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.316 J2.71 E.17009
G1 X74.946 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X75.238 Y39.005 E-.30856
G1 X75.388 Y38.576 E-.17269
G1 X75.546 Y37.882 E-.27068
G1 X75.549 Y37.86 E-.00808
; WIPE_END
G1 E-.04 F1800
G1 X78.725 Y30.92 Z7.8 F30000
G1 X78.921 Y30.492 Z7.8
G1 Z7.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X78.911 Y30.832 E.01128
G3 X76.696 Y28.455 I-2.083 J-.28 E.3148
G1 X76.868 Y28.451 E.00571
G3 X78.927 Y30.433 I-.04 J2.101 E.10425
G1 X78.527 Y30.551 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.519 Y30.78 E.00703
G3 X76.721 Y28.846 I-1.691 J-.23 E.23674
G1 X76.859 Y28.843 E.00427
G3 X78.533 Y30.477 I-.032 J1.706 E.07918
G1 X78.532 Y30.491 E.00043
; WIPE_START
M204 S10000
G1 X78.519 Y30.78 E-.10976
G1 X78.49 Y30.928 E-.05754
G1 X78.402 Y31.204 E-.11015
G1 X78.257 Y31.483 E-.11953
G1 X78.07 Y31.721 E-.11489
G1 X77.962 Y31.827 E-.05748
G1 X77.72 Y32.008 E-.11487
G1 X77.542 Y32.097 E-.07577
; WIPE_END
G1 E-.04 F1800
G1 X75.722 Y39.51 Z7.8 F30000
G1 X74.722 Y43.583 Z7.8
G1 Z7.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
M73 P90 R1
G1 X74.727 Y43.553 E.00102
G3 X76.696 Y41.455 I2.102 J-.001 E.10513
G1 X76.868 Y41.451 E.00571
G3 X74.76 Y43.922 I-.04 J2.101 E.31488
G1 X74.728 Y43.643 E.00931
G1 X75.114 Y43.521 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.147 Y43.253 E.00828
G3 X76.721 Y41.846 I1.681 J.296 E.06993
G1 X76.859 Y41.843 E.00427
G3 X75.121 Y43.58 I-.032 J1.706 E.24522
; WIPE_START
M204 S10000
G1 X75.147 Y43.253 E-.1245
G1 X75.171 Y43.104 E-.05745
G1 X75.276 Y42.821 E-.11491
G1 X75.429 Y42.56 E-.11484
G1 X75.626 Y42.33 E-.11491
G1 X75.86 Y42.139 E-.11489
G1 X76.124 Y41.992 E-.11482
G1 X76.133 Y41.988 E-.00368
; WIPE_END
G1 E-.04 F1800
G1 X68.547 Y41.141 Z7.8 F30000
G1 X67.22 Y40.993 Z7.8
G1 Z7.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X68.294 Y41.511 E.03956
G2 X72.166 Y41.59 I2.029 J-4.517 E.132
G2 X73.424 Y40.993 I-6.01 J-14.294 E.04619
G1 X73.424 Y44.559 E.11828
G3 X71.452 Y45.076 I-3.395 J-8.928 E.06775
G3 X67.22 Y44.559 I-1.094 J-8.623 E.1429
G1 X67.22 Y41.053 E.11629
G1 X67.612 Y41.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X68.798 Y42.119 I3.639 J-6.959 E.03964
G2 X73.032 Y41.617 I1.518 J-5.307 E.13447
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.316 E.17009
G1 X67.612 Y41.677 E.07983
; WIPE_START
M204 S10000
G1 X68.35 Y41.962 E-.30051
G1 X68.798 Y42.119 E-.18074
G1 X69.493 Y42.278 E-.27068
G1 X69.514 Y42.28 E-.00807
; WIPE_END
G1 E-.04 F1800
G1 X65.921 Y43.492 Z7.8 F30000
G1 Z7.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X65.911 Y43.832 E.01128
G3 X63.696 Y41.455 I-2.083 J-.28 E.3148
G1 X63.868 Y41.451 E.00571
G3 X65.927 Y43.433 I-.04 J2.101 E.10424
G1 X65.526 Y43.428 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.533 Y43.477 E.00151
G3 X63.721 Y41.846 I-1.705 J.072 E.24606
G1 X63.859 Y41.843 E.00427
G3 X65.52 Y43.326 I-.032 J1.706 E.07452
G1 X65.522 Y43.368 E.0013
; WIPE_START
M204 S10000
G1 X65.533 Y43.477 E-.04147
G1 X65.517 Y43.779 E-.11501
G1 X65.49 Y43.928 E-.05749
G1 X65.402 Y44.204 E-.11015
G1 X65.257 Y44.483 E-.11953
G1 X65.07 Y44.721 E-.11489
G1 X64.962 Y44.827 E-.05748
G1 X64.72 Y45.008 E-.11487
G1 X64.652 Y45.042 E-.02911
; WIPE_END
G1 E-.04 F1800
G1 X62.8 Y40.107 Z7.8 F30000
G1 Z7.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X62.492 Y39.135 E.03384
G3 X62.299 Y38.183 I9.254 J-2.375 E.03222
G3 X62.816 Y33.951 I8.623 J-1.094 E.1429
G1 X66.381 Y33.951 E.11828
G1 X65.863 Y35.025 E.03956
G2 X65.777 Y38.878 I4.52 J2.029 E.13133
G2 X66.381 Y40.155 I14.518 J-6.095 E.04687
G1 X62.825 Y40.155 E.11796
G1 X63.099 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.316 J-2.71 E.17009
G1 X65.757 Y34.343 E.08168
G2 X65.256 Y35.53 I6.95 J3.636 E.03964
G2 X65.757 Y39.763 I5.307 J1.517 E.13447
G1 X63.159 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X62.87 Y39.034 E-.29785
G1 X62.736 Y38.433 E-.23422
G1 X62.652 Y37.839 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X65.377 Y31.964 Z7.8 F30000
G1 Z7.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X65.359 Y31.992 E.00109
G3 X63.696 Y28.455 I-1.531 J-1.44 E.27149
G1 X63.868 Y28.451 E.00571
G3 X65.59 Y31.699 I-.04 J2.101 E.14844
G1 X65.414 Y31.917 E.00929
G1 X65.134 Y31.64 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.069 Y31.721 E.00319
G3 X63.721 Y28.846 I-1.242 J-1.171 E.20418
G1 X63.859 Y28.843 E.00427
G3 X65.256 Y31.483 I-.032 J1.706 E.11176
G1 X65.171 Y31.592 E.00425
; WIPE_START
M204 S10000
G1 X65.069 Y31.721 E-.06223
G1 X64.962 Y31.827 E-.05746
G1 X64.72 Y32.008 E-.11487
G1 X64.45 Y32.144 E-.11487
G1 X64.172 Y32.226 E-.11018
G1 X63.859 Y32.263 E-.11951
G1 X63.558 Y32.243 E-.1149
G1 X63.409 Y32.213 E-.05749
G1 X63.388 Y32.205 E-.0085
; WIPE_END
G1 E-.04 F1800
G1 X60.559 Y39.294 Z7.8 F30000
G1 X58.22 Y45.155 Z7.8
G1 Z7.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.019 J-1.606 E.08238
G1 X61.424 Y30.537 E.43229
G2 X59.837 Y28.951 I-1.606 J.019 E.08238
G1 X58.22 Y28.951 E.05367
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12592
G1 X77.915 Y28.159 E.67973
G3 X79.22 Y29.564 I-.104 J1.404 E.06998
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.944 Y30.175 I.191 J1.789 E.01734
G3 X83.22 Y30.569 I-.136 J.388 E.01701
G1 X83.22 Y43.537 E.43019
G3 X82.806 Y43.951 I-.402 J.012 E.02174
G1 X82.424 Y43.951 E.01268
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.11911
G3 X77.81 Y45.951 I-1.401 J.008 E.07356
G1 X57.424 Y45.951 E.67626
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.009 J-1.213 E.05802
G1 X61.032 Y30.547 E.39979
G2 X59.827 Y29.343 I-1.213 J.009 E.05802
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X77.943 Y27.768 E.64255
G3 X79.612 Y29.557 I-.134 J1.798 E.08263
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.904 Y29.767 I.392 J8.323 E.02682
G3 X83.612 Y30.558 I-.095 J.797 E.03562
G1 X83.612 Y43.547 E.39911
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.0985
G3 X77.817 Y46.343 I-1.793 J.001 E.08661
G1 X57.032 Y46.343 E.63869
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46246
G1 X60.073 Y44.737 E-.09406
G1 X60.315 Y44.658 E-.09651
G1 X60.533 Y44.532 E-.09579
G1 X60.556 Y44.513 E-.01119
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z7.8 F30000
G1 Z7.4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.470633
G1 F14729.502
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 F15000
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432112
G2 X59.853 Y45.553 I.913 J-71.926 E.05826
G1 X60.021 Y45.548 E.00532
; LINE_WIDTH: 0.472093
G1 F14679.414
G2 X60.526 Y45.494 I-.416 J-6.252 E.01777
G1 X61.677 Y44.796 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F15000
G1 X61.55 Y44.849 E.00422
G1 X61.385 Y44.759 E.00578
G1 X61.141 Y45.048 E.01162
G1 X60.885 Y45.222 E.00949
G1 X60.93 Y45.559 E.01044
G1 X62.02 Y45.559 E.03349
G1 X61.996 Y45.434 E.00391
G3 X62.09 Y45.319 I.466 J.283 E.00455
G1 X61.781 Y44.986 E.01395
G1 X61.706 Y44.849 E.00481
G1 X61.469 Y44.347 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114577
G1 F15000
G1 X61.558 Y44.199 E.00101
G1 X61.564 Y44.102 E.00056
G1 X61.627 Y42.635 F30000
; LINE_WIDTH: 0.146532
G1 F15000
G1 X61.759 Y42.443 E.00196
; LINE_WIDTH: 0.112287
G1 X61.828 Y42.347 E.00067
G1 X62.487 Y45.463 F30000
; LINE_WIDTH: 0.108022
G1 F15000
G1 X62.59 Y45.548 E.00071
; LINE_WIDTH: 0.138504
G1 X62.669 Y45.613 E.0008
; LINE_WIDTH: 0.170382
G1 X62.848 Y45.747 E.00232
G1 X62.99 Y45.725 F30000
; LINE_WIDTH: 0.128779
G1 F15000
G3 X62.63 Y45.651 I1.425 J-7.84 E.00257
G1 X64.757 Y45.747 F30000
; LINE_WIDTH: 0.150601
G1 F15000
G1 X64.976 Y45.591 E.00236
; LINE_WIDTH: 0.112318
G1 X65.071 Y45.52 E.00067
G1 X66.48 Y44.542 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.36067
G1 F15000
G1 X66.283 Y44.961 E.01198
G1 X66.105 Y45.211 E.00796
G1 X66.845 Y45.211 E.01915
G1 X66.54 Y44.953 E.01036
G3 X66.48 Y44.602 I.695 J-.298 E.00931
G1 X66.827 Y41.026 F30000
; LINE_WIDTH: 0.41999
G1 F15000
G1 X66.524 Y40.807 E.01149
G1 X66.349 Y40.547 E.00964
G1 X64.796 Y40.547 E.04769
; LINE_WIDTH: 0.440063
G1 X64.489 Y40.567 E.00997
; LINE_WIDTH: 0.49309
G1 F13994.711
G3 X63.106 Y40.589 I-1.126 J-27.43 E.05073
; LINE_WIDTH: 0.482983
G1 F14316.148
G1 X62.84 Y40.556 E.00963
; LINE_WIDTH: 0.421047
G1 F15000
G1 X62.573 Y40.522 E.00827
G1 X62.487 Y40.416 E.00423
G1 X62.178 Y39.443 E.03145
G1 X62.057 Y39.496 E.00406
G1 X61.816 Y39.35 E.0087
G1 X61.816 Y41.882 E.07804
G1 X61.931 Y41.938 E.00394
G1 X62.089 Y41.758 E.0074
G1 X62.569 Y41.404 E.01836
; LINE_WIDTH: 0.440988
G1 X62.88 Y41.25 E.01126
; LINE_WIDTH: 0.49224
G1 F14021.194
G1 X63.191 Y41.096 E.01271
G3 X64.127 Y41.038 I.648 J2.88 E.03447
; LINE_WIDTH: 0.480208
G1 F14406.998
G1 X64.42 Y41.131 E.01098
; LINE_WIDTH: 0.422916
G1 F15000
G3 X65.146 Y41.439 I-.628 J2.492 E.02451
G3 X66.035 Y42.402 I-1.541 J2.313 E.04096
; LINE_WIDTH: 0.440688
G1 X66.183 Y42.798 E.0137
; LINE_WIDTH: 0.492902
G1 F14000.572
G1 X66.332 Y43.193 E.01549
G1 X66.335 Y43.858 E.02437
; LINE_WIDTH: 0.477583
G1 F14494.004
G1 X66.215 Y44.209 E.01314
; LINE_WIDTH: 0.421237
G1 F15000
G3 X66 Y44.759 I-2.416 J-.628 E.01826
G1 X65.663 Y45.235 E.01797
G1 X65.475 Y45.405 E.0078
G1 X65.546 Y45.499 E.00365
G1 X65.536 Y45.559 E.00186
G1 X68.025 Y45.559 E.07673
G1 X67.878 Y45.317 E.00872
G1 X67.932 Y45.196 E.00406
G1 X66.959 Y44.887 E.03146
G1 X66.834 Y44.755 E.00561
; LINE_WIDTH: 0.438943
G1 X66.812 Y44.357 E.01287
; LINE_WIDTH: 0.489493
G1 F14107.449
G3 X66.789 Y43.243 I10.25 J-.767 E.04059
; LINE_WIDTH: 0.477943
G1 F14482.009
G1 X66.808 Y42.954 E.01025
; LINE_WIDTH: 0.422979
G1 F15000
G1 X66.827 Y42.666 E.00895
G1 X66.827 Y41.086 E.04893
G1 X66.117 Y40.983 F30000
; LINE_WIDTH: 0.538327
G1 F12716.817
G1 X65.215 Y40.983 E.03643
G1 X65.734 Y41.334 E.0253
G3 X66.388 Y42.132 I-1.931 J2.25 E.04189
G2 X66.39 Y41.26 I-93.547 J-.709 E.03522
G1 X66.151 Y41.032 E.01335
G1 X62.837 Y40.895 F30000
; LINE_WIDTH: 0.36088
G1 F15000
G3 X62.401 Y40.824 I-.105 J-.732 E.01162
G1 X62.163 Y40.53 E.0098
G1 X62.163 Y41.248 E.01861
G1 X62.619 Y40.979 E.01371
G1 X62.781 Y40.916 E.00451
G1 X62.198 Y38.802 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.549808
G1 F12428.785
G1 X61.89 Y38.575 E.01581
G1 X61.877 Y38.412 E.00675
; LINE_WIDTH: 0.528875
G1 F12964.164
G1 X61.864 Y38.249 E.00647
; LINE_WIDTH: 0.495081
G1 F13933.094
G1 X61.843 Y37.907 E.01263
; LINE_WIDTH: 0.446822
G1 F15000
G1 X61.822 Y37.219 E.02266
G1 X61.843 Y36.207 E.03331
; LINE_WIDTH: 0.494009
G1 F13966.216
G1 X61.863 Y35.866 E.01257
; LINE_WIDTH: 0.528119
G1 F12984.379
G1 X61.877 Y35.694 E.00683
; LINE_WIDTH: 0.554965
G1 F12303.623
G1 X61.89 Y35.531 E.00681
; LINE_WIDTH: 0.547666
G1 F12481.528
G1 X62.198 Y35.303 E.01575
G1 X62.858 Y33.211 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.36089
G1 F15000
G1 X62.619 Y33.127 E.00655
G1 X62.185 Y32.875 E.01301
G1 X62.163 Y33.576 E.01816
G1 X62.401 Y33.282 E.0098
G1 X62.724 Y33.211 E.00856
G1 X62.798 Y33.211 E.00192
G1 X66.349 Y33.559 F30000
; LINE_WIDTH: 0.41999
G1 F15000
G1 X66.576 Y33.247 E.01186
G1 X66.827 Y33.08 E.00927
G1 X66.827 Y31.367 E.05264
; LINE_WIDTH: 0.43919
G1 X66.808 Y31.113 E.00823
; LINE_WIDTH: 0.491335
G1 F14049.488
G3 X66.789 Y30.243 I5.778 J-.564 E.03182
; LINE_WIDTH: 0.477943
G1 F14482.009
G1 X66.808 Y29.954 E.01025
; LINE_WIDTH: 0.42093
G1 F15000
G3 X66.852 Y29.304 I160.848 J10.627 E.02006
G1 X66.959 Y29.218 E.00422
G1 X67.932 Y28.909 E.03144
G1 X67.878 Y28.789 E.00405
G1 X68.023 Y28.549 E.00863
G1 X65.536 Y28.549 E.07662
G1 X65.544 Y28.611 E.00193
G1 X65.47 Y28.708 E.00376
G1 X65.797 Y29.029 E.01412
G1 X66.094 Y29.544 E.01832
; LINE_WIDTH: 0.440688
G1 X66.213 Y29.869 E.0112
; LINE_WIDTH: 0.493731
G1 F13974.838
G1 X66.332 Y30.193 E.01269
G1 X66.335 Y30.858 E.02442
; LINE_WIDTH: 0.47759
G1 F14493.753
G1 X66.264 Y31.093 E.00871
; LINE_WIDTH: 0.422393
G1 F15000
G3 X65.663 Y32.235 I-2.926 J-.813 E.0402
G1 X65.153 Y32.662 E.02055
; LINE_WIDTH: 0.440393
G1 X64.755 Y32.846 E.01421
; LINE_WIDTH: 0.486831
G1 F14192.032
G1 X64.357 Y33.031 E.01587
G1 X63.858 Y33.081 E.01813
G1 X63.409 Y33.042 E.01633
; LINE_WIDTH: 0.465163
G1 F14920.336
G1 X63.118 Y32.941 E.01059
; LINE_WIDTH: 0.420808
G1 F15000
G1 X62.827 Y32.84 E.00948
G1 X62.405 Y32.606 E.01486
G1 X61.931 Y32.168 E.01988
G1 X61.816 Y32.224 E.00394
G1 X61.816 Y34.758 E.07803
G1 X62.058 Y34.611 E.00872
G1 X62.178 Y34.664 E.00403
G1 X62.487 Y33.69 E.03145
G1 X62.573 Y33.584 E.00422
; LINE_WIDTH: 0.435048
G1 X62.956 Y33.556 E.01226
; LINE_WIDTH: 0.475756
G1 F14555.179
G3 X63.844 Y33.525 I.684 J6.851 E.03135
; LINE_WIDTH: 0.500035
G1 F13782.09
G1 X64.346 Y33.512 E.01871
; LINE_WIDTH: 0.489515
G1 F14106.741
G1 X64.632 Y33.536 E.01043
; LINE_WIDTH: 0.423996
G1 F15000
G1 X64.917 Y33.559 E.0089
G1 X66.289 Y33.559 E.04259
G1 X66.393 Y32.847 F30000
; LINE_WIDTH: 0.538951
G1 F12700.841
G1 X66.393 Y31.95 E.03626
G1 X66.017 Y32.487 E.02648
G1 X65.431 Y33.001 E.0315
G1 X65.228 Y33.12 E.00955
G1 X66.116 Y33.12 E.03589
G1 X66.343 Y32.88 E.01336
G1 X66.481 Y29.572 F30000
; LINE_WIDTH: 0.35914
G1 F15000
G1 X66.499 Y29.26 E.00806
G1 X66.552 Y29.132 E.00355
G1 X66.845 Y28.895 E.00971
G1 X66.123 Y28.895 E.01859
G1 X66.458 Y29.516 E.01817
G1 X65.071 Y28.586 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.112318
G1 F15000
G1 X64.976 Y28.515 E.00067
; LINE_WIDTH: 0.150628
G1 X64.757 Y28.358 E.00236
G1 X62.99 Y28.38 F30000
; LINE_WIDTH: 0.128844
G1 F15000
G2 X62.63 Y28.454 I1.461 J8.028 E.00257
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.13877
G1 F15000
G1 X62.578 Y28.568 E.00092
; LINE_WIDTH: 0.112305
G1 X62.487 Y28.643 E.00067
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.170364
G1 F15000
G1 X62.848 Y28.358 E.00233
G1 X61.67 Y29.306 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F15000
G1 X61.807 Y29.083 E.00802
G1 X62.093 Y28.783 E.01277
G1 X62.002 Y28.665 E.00458
G1 X62.023 Y28.548 E.00367
G1 X60.932 Y28.548 E.03354
G1 X60.888 Y28.875 E.01016
G1 X61.287 Y29.2 E.01579
G1 X61.394 Y29.341 E.00545
G1 X61.567 Y29.254 E.00597
G1 X61.617 Y29.279 E.0017
G1 X61.47 Y29.76 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.116336
G1 F15000
G1 X61.593 Y29.968 E.00144
G1 X61.627 Y31.471 F30000
; LINE_WIDTH: 0.14662
G1 F15000
G1 X61.759 Y31.663 E.00196
; LINE_WIDTH: 0.112332
G1 X61.828 Y31.759 E.00067
G1 X60.528 Y28.612 F30000
; LINE_WIDTH: 0.473563
G1 F14629.305
G2 X60.042 Y28.558 I-.777 J4.836 E.01717
; LINE_WIDTH: 0.432211
G1 F15000
G1 X59.853 Y28.553 E.00598
G2 X58.016 Y28.553 I-.924 J71.998 E.05828
; LINE_WIDTH: 0.448395
G1 X57.935 Y28.57 E.00272
; LINE_WIDTH: 0.470635
G1 F14729.449
G1 X57.855 Y28.586 E.00287
G1 X57.822 Y28.747 E.00573
; LINE_WIDTH: 0.43172
G1 F15000
G1 X57.822 Y31.747 E.09505
; WIPE_START
G1 X57.822 Y29.747 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X64.724 Y33.006 Z7.8 F30000
G1 X66.65 Y33.915 Z7.8
G1 Z7.4
G1 E.8 F1800
; LINE_WIDTH: 0.114397
G1 F15000
G1 X66.764 Y33.747 E.00118
G1 X67.016 Y33.494 F30000
; LINE_WIDTH: 0.114226
G1 F15000
G1 X67.188 Y33.38 E.0012
; WIPE_START
G1 X67.016 Y33.494 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.572 Y28.929 Z7.8 F30000
G1 Z7.4
G1 E.8 F1800
; LINE_WIDTH: 0.549773
G1 F12429.657
G1 X68.799 Y28.621 E.01581
G1 X68.962 Y28.608 E.00675
; LINE_WIDTH: 0.52888
G1 F12964.03
G1 X69.125 Y28.595 E.00647
; LINE_WIDTH: 0.495091
G1 F13932.78
G1 X69.467 Y28.574 E.01263
; LINE_WIDTH: 0.446822
G1 F15000
G1 X70.156 Y28.554 E.02266
G1 X71.167 Y28.574 E.03331
; LINE_WIDTH: 0.494009
G1 F13966.216
G1 X71.509 Y28.594 E.01257
; LINE_WIDTH: 0.52812
G1 F12984.337
G1 X71.681 Y28.608 E.00683
; LINE_WIDTH: 0.554969
G1 F12303.508
G1 X71.844 Y28.621 E.00682
; LINE_WIDTH: 0.5477
G1 F12480.704
G1 X72.071 Y28.929 E.01575
G1 X75.487 Y28.643 F30000
; LINE_WIDTH: 0.112305
G1 F15000
G1 X75.578 Y28.568 E.00067
; LINE_WIDTH: 0.13877
G1 X75.669 Y28.493 E.00092
; LINE_WIDTH: 0.170364
G1 X75.848 Y28.358 E.00233
G1 X75.99 Y28.38 F30000
; LINE_WIDTH: 0.128844
G1 F15000
G2 X75.63 Y28.454 I1.463 J8.036 E.00257
G1 X77.66 Y28.375 F30000
; LINE_WIDTH: 0.181811
G1 F15000
G3 X78.55 Y28.608 I-4.836 J20.305 E.01042
G1 X78.721 Y28.77 F30000
; LINE_WIDTH: 0.198359
G1 F15000
G3 X79.01 Y29.717 I-21.733 J7.142 E.01254
G1 X78.994 Y29.72 F30000
; LINE_WIDTH: 0.111165
G1 F15000
G2 X78.828 Y28.912 I-17.26 J3.121 E.00458
G1 X78.744 Y29.042 F30000
; LINE_WIDTH: 0.335446
G1 F15000
G1 X78.734 Y29.027 E.00044
G2 X78.277 Y28.595 I-1.248 J.863 E.01509
; LINE_WIDTH: 0.293171
G2 X78.14 Y28.523 I-1.034 J1.796 E.00316
; LINE_WIDTH: 0.260974
G1 X78.064 Y28.49 E.00147
; LINE_WIDTH: 0.236303
G1 X77.704 Y28.359 E.00603
G1 X78.744 Y29.042 F30000
; LINE_WIDTH: 0.300309
G1 F15000
G3 X78.851 Y29.231 I-2.639 J1.615 E.00457
; LINE_WIDTH: 0.24245
G3 X79.015 Y29.659 I-5.155 J2.226 E.00745
G1 X78.994 Y31.386 F30000
; LINE_WIDTH: 0.10789
G1 F15000
G3 X78.929 Y31.714 I-8.022 J-1.404 E.00177
G1 X78.909 Y31.658 F30000
; LINE_WIDTH: 0.165623
G1 F15000
G1 X79.016 Y31.506 E.00186
G1 X78.909 Y31.658 F30000
; LINE_WIDTH: 0.139392
G1 F15000
G1 X78.834 Y31.751 E.00094
; LINE_WIDTH: 0.112505
G1 X78.76 Y31.845 E.00068
; WIPE_START
G1 X78.834 Y31.751 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X82.822 Y33.358 Z7.8 F30000
G1 Z7.4
G1 E.8 F1800
; LINE_WIDTH: 0.427742
G1 F15000
G1 X82.822 Y30.553 E.08797
G3 X82.955 Y30.415 I.504 J.353 E.00606
; WIPE_START
G1 X82.822 Y30.553 E-.07311
G1 X82.822 Y32.361 E-.68689
; WIPE_END
G1 E-.04 F1800
G1 X75.306 Y33.689 Z7.8 F30000
G1 X73.995 Y33.921 Z7.8
G1 Z7.4
G1 E.8 F1800
; LINE_WIDTH: 0.120445
G1 F15000
G1 X73.91 Y33.791 E.00098
G1 X73.808 Y33.748 E.0007
G1 X73.627 Y33.495 F30000
; LINE_WIDTH: 0.114288
G1 F15000
G1 X73.456 Y33.38 E.0012
; WIPE_START
G1 X73.627 Y33.495 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X73.995 Y40.185 Z7.8 F30000
G1 Z7.4
G1 E.8 F1800
; LINE_WIDTH: 0.120381
G1 F15000
G1 X73.91 Y40.315 E.00098
G1 X73.81 Y40.358 E.00069
G1 X73.627 Y40.611 F30000
; LINE_WIDTH: 0.114286
G1 F15000
G1 X73.456 Y40.725 E.0012
G1 X74.165 Y44.559 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.36416
G1 F15000
G1 X74.096 Y44.97 E.01092
G1 X73.803 Y45.21 E.00991
G1 X74.516 Y45.21 E.01866
G3 X74.191 Y44.613 I4.38 J-2.775 E.01779
G1 X74.509 Y40.986 F30000
; LINE_WIDTH: 0.540151
G1 F12670.172
G1 X74.291 Y41.233 E.01333
G1 X74.253 Y41.305 E.00331
G1 X74.253 Y42.154 E.0344
G1 X74.468 Y41.807 E.01656
G3 X75.424 Y40.984 I2.577 J2.03 E.05143
G2 X74.569 Y40.986 I-.389 J27.99 E.03466
G1 X74.122 Y40.711 F30000
; LINE_WIDTH: 0.41999
G1 F15000
G1 X74.095 Y40.825 E.00361
G1 X73.816 Y41.025 E.01056
G1 X73.816 Y42.393 E.04202
; LINE_WIDTH: 0.43583
G1 X73.832 Y42.7 E.00986
; LINE_WIDTH: 0.47864
G1 F14458.824
G3 X73.849 Y43.514 I-8.567 J.596 E.02889
; LINE_WIDTH: 0.49783
G1 F13848.894
G1 X73.86 Y44.04 E.01951
; LINE_WIDTH: 0.486125
G1 F14214.642
G1 X73.838 Y44.332 E.0106
; LINE_WIDTH: 0.421113
G1 F15000
G3 X73.792 Y44.8 I-3.805 J-.139 E.01448
G1 X73.684 Y44.887 E.00427
G1 X72.711 Y45.197 E.03147
G1 X72.764 Y45.317 E.00404
G1 X72.617 Y45.559 E.00873
G1 X75.01 Y45.559 E.07375
G1 X75.018 Y45.399 E.00493
G1 X75.09 Y45.319 E.0033
G1 X74.78 Y44.985 E.01405
G1 X74.497 Y44.455 E.01851
; LINE_WIDTH: 0.441385
G1 X74.409 Y44.217 E.00822
; LINE_WIDTH: 0.489463
G1 F14108.405
G1 X74.32 Y43.98 E.00921
G3 X74.34 Y43.084 I2.694 J-.387 E.03274
; LINE_WIDTH: 0.46751
G1 F14837.844
G1 X74.449 Y42.796 E.01066
; LINE_WIDTH: 0.422907
G1 F15000
G1 X74.557 Y42.508 E.00954
G3 X75.432 Y41.481 I2.477 J1.224 E.04221
; LINE_WIDTH: 0.440988
M73 P91 R1
G1 X75.812 Y41.288 E.0138
; LINE_WIDTH: 0.49171
G1 F14037.755
G1 X76.191 Y41.096 E.01556
G3 X77.127 Y41.038 I.648 J2.88 E.03443
; LINE_WIDTH: 0.480208
G1 F14406.998
G1 X77.42 Y41.131 E.01098
; LINE_WIDTH: 0.420306
G1 F15000
G3 X78.64 Y41.857 I-.595 J2.387 E.04427
G1 X78.74 Y41.782 E.00384
G1 X78.827 Y41.797 E.00274
G1 X78.827 Y40.747 E.03228
G1 X78.843 Y40.672 E.00235
G1 X79.016 Y40.559 E.00637
G1 X82.214 Y40.559 E.09833
G1 X82.302 Y40.384 E.006
G1 X82.827 Y40.355 E.0162
G1 X82.827 Y33.75 E.20312
G1 X82.304 Y33.721 E.01613
G1 X82.201 Y33.547 E.00623
G1 X79.016 Y33.547 E.09793
G1 X78.843 Y33.433 E.00637
G3 X78.827 Y32.316 I34.455 J-1.036 E.03436
G3 X78.628 Y32.271 I-.048 J-.251 E.00645
G1 X78.153 Y32.662 E.01891
; LINE_WIDTH: 0.440393
G1 X77.755 Y32.846 E.01421
; LINE_WIDTH: 0.486831
G1 F14192.032
G1 X77.357 Y33.031 E.01587
G1 X76.858 Y33.081 E.01813
G1 X76.409 Y33.042 E.01633
; LINE_WIDTH: 0.465163
G1 F14920.336
G1 X76.118 Y32.941 E.01059
; LINE_WIDTH: 0.422028
G1 F15000
G1 X75.827 Y32.84 E.00951
G1 X75.405 Y32.606 E.01491
G3 X74.78 Y31.985 I1.616 J-2.249 E.02735
G1 X74.497 Y31.455 E.01856
; LINE_WIDTH: 0.441385
G1 X74.409 Y31.217 E.00822
; LINE_WIDTH: 0.489463
G1 F14108.399
G1 X74.32 Y30.98 E.00921
G3 X74.34 Y30.084 I2.694 J-.388 E.03274
; LINE_WIDTH: 0.46751
G1 F14837.844
G1 X74.448 Y29.799 E.01057
; LINE_WIDTH: 0.42087
G1 F15000
G1 X74.556 Y29.513 E.00941
G1 X74.807 Y29.083 E.01532
G1 X75.093 Y28.783 E.0128
G1 X74.999 Y28.663 E.00469
G1 X75.015 Y28.55 E.00351
G1 X72.619 Y28.55 E.07379
G1 X72.764 Y28.79 E.00863
G1 X72.71 Y28.91 E.00406
G1 X73.684 Y29.218 E.03144
G1 X73.811 Y29.355 E.00573
; LINE_WIDTH: 0.43583
G1 X73.829 Y29.681 E.01048
; LINE_WIDTH: 0.478384
G1 F14467.333
G3 X73.849 Y30.514 I-7.974 J.612 E.02956
; LINE_WIDTH: 0.49783
G1 F13848.894
G1 X73.86 Y31.04 E.01951
; LINE_WIDTH: 0.486125
G1 F14214.642
G1 X73.838 Y31.333 E.0106
; LINE_WIDTH: 0.421658
G1 F15000
G1 X73.816 Y31.625 E.00906
G1 X73.816 Y33.081 E.04492
G1 X74.113 Y33.31 E.0116
G1 X74.122 Y33.395 E.00263
G3 X74.299 Y33.559 I-.119 J.307 E.00761
G1 X75.724 Y33.559 E.04397
; LINE_WIDTH: 0.435048
G1 X76.031 Y33.544 E.00984
; LINE_WIDTH: 0.476743
G1 F14522.066
G3 X76.844 Y33.525 I.629 J9.694 E.02874
; LINE_WIDTH: 0.500035
G1 F13782.09
G1 X77.346 Y33.512 E.01871
; LINE_WIDTH: 0.489515
G1 F14106.741
G1 X77.632 Y33.536 E.01043
; LINE_WIDTH: 0.420864
G1 F15000
G3 X78.071 Y33.584 I-.075 J2.698 E.01362
G1 X78.168 Y33.729 E.00539
G1 X78.528 Y34.861 E.03657
G3 X78.814 Y37.213 I-8.956 J2.282 E.07319
G3 X78.532 Y39.229 I-9.522 J-.303 E.0628
G1 X78.156 Y40.416 E.03834
G1 X78.071 Y40.522 E.0042
; LINE_WIDTH: 0.440063
G1 X77.626 Y40.554 E.01443
; LINE_WIDTH: 0.491925
G1 F14031.037
G3 X76.106 Y40.589 I-1.229 J-20.629 E.05563
; LINE_WIDTH: 0.482983
G1 F14316.148
G1 X75.852 Y40.568 E.00916
; LINE_WIDTH: 0.423076
G1 F15000
G1 X75.597 Y40.547 E.00791
G1 X74.299 Y40.547 E.04022
G1 X74.176 Y40.685 E.00572
G1 X78.323 Y40.959 F30000
; LINE_WIDTH: 0.652555
G1 F10334.052
G1 X78.349 Y40.896 E.00339
; LINE_WIDTH: 0.606665
G1 F11175.267
G1 X78.376 Y40.833 E.00314
; LINE_WIDTH: 0.560775
G1 F12165.568
G1 X78.403 Y40.771 E.00288
; LINE_WIDTH: 0.514885
G1 F13348.447
G1 X78.429 Y40.708 E.00263
; LINE_WIDTH: 0.468995
G1 F14786.13
G1 X78.456 Y40.645 E.00237
; LINE_WIDTH: 0.423105
G1 F15000
G1 X78.483 Y40.582 E.00211
G1 X78.744 Y39.81 F30000
; LINE_WIDTH: 0.418909
G1 F15000
G1 X78.506 Y40.527 E.02314
G1 X79.016 Y40.182 E.01887
G1 X82.036 Y40.182 E.09253
G1 X82.1 Y40.066 E.00406
G1 X82.45 Y39.978 E.01106
G1 X82.45 Y34.128 E.17925
G1 X82.102 Y34.04 E.011
G1 X82.038 Y33.924 E.00406
G1 X79.016 Y33.924 E.09259
G1 X78.521 Y33.617 E.01785
G3 X79.045 Y35.443 I-12.682 J4.63 E.05826
G1 X79.146 Y36.145 E.02173
G1 X79.191 Y37.198 E.0323
G3 X78.762 Y39.753 I-8.532 J-.119 E.07966
G1 X79.142 Y39.805 F30000
; LINE_WIDTH: 0.41999
G1 F15000
G1 X81.867 Y39.805 E.08374
G1 X81.899 Y39.747 E.00203
G1 X82.073 Y39.696 E.00558
G1 X82.073 Y34.409 E.16247
G1 X81.901 Y34.359 E.00553
G1 X81.869 Y34.301 E.00202
G1 X79.142 Y34.301 E.0838
G1 X79.413 Y35.361 E.03362
G1 X79.52 Y36.093 E.02272
G1 X79.568 Y37.184 E.03355
G3 X79.159 Y39.747 I-8.874 J-.099 E.08006
G1 X79.647 Y39.428 F30000
G1 F15000
G1 X81.696 Y39.428 E.06296
G1 X81.696 Y34.678 E.14593
G1 X79.647 Y34.678 E.06296
G3 X79.944 Y37.169 I-10.154 J2.475 E.07725
G3 X79.66 Y39.369 I-10.478 J-.236 E.0683
G1 X80.665 Y37.14 F30000
; LINE_WIDTH: 0.364065
G1 F15000
G1 X80.634 Y38.004 E.02264
; LINE_WIDTH: 0.393185
G1 X80.56 Y38.681 E.01942
G1 X80.95 Y38.681 E.01111
G1 X80.965 Y38.014 E.01903
; LINE_WIDTH: 0.364261
G2 X80.965 Y36.136 I-41.378 J-.951 E.04919
; LINE_WIDTH: 0.396379
G3 X80.95 Y35.425 I11.942 J-.621 E.02049
G1 X80.56 Y35.425 E.01122
G1 X80.622 Y35.938 E.01487
; LINE_WIDTH: 0.36851
G1 X80.663 Y37.08 E.03033
G1 X80.223 Y35.683 F30000
; LINE_WIDTH: 0.41999
G1 F15000
G1 X80.282 Y36.157 E.01468
G1 X80.321 Y37.154 E.03065
G3 X80.118 Y39.05 I-11.363 J-.259 E.05869
G1 X81.319 Y39.05 E.03691
G1 X81.319 Y35.055 E.12276
G1 X80.118 Y35.055 E.03691
G1 X80.213 Y35.624 E.01771
G1 X77.822 Y33.212 F30000
; LINE_WIDTH: 0.368108
G1 F15000
G3 X78.387 Y33.391 I.076 J.742 E.01614
G1 X78.506 Y33.579 E.00591
G3 X78.481 Y32.841 I8.762 J-.668 E.01957
G3 X77.876 Y33.186 I-1.285 J-1.553 E.01854
G1 X74.51 Y33.118 F30000
; LINE_WIDTH: 0.539499
G1 F12686.816
G2 X75.424 Y33.121 I.735 J-67.99 E.037
G1 X75.128 Y32.945 E.01397
G1 X74.735 Y32.607 E.02095
G1 X74.395 Y32.19 E.02178
G1 X74.253 Y31.925 E.01218
G1 X74.253 Y32.847 E.03731
G1 X74.447 Y33.021 E.01054
G1 X74.477 Y33.067 E.00226
G1 X74.163 Y29.603 F30000
; LINE_WIDTH: 0.35989
G1 F15000
G1 X74.275 Y29.294 E.00849
G1 X74.515 Y28.897 E.01198
G1 X73.801 Y28.897 E.01846
G1 X74.093 Y29.134 E.00972
G3 X74.163 Y29.543 I-.741 J.337 E.01083
; WIPE_START
G1 X74.163 Y29.398 E-.05508
G1 X74.093 Y29.134 E-.10376
G1 X73.801 Y28.897 E-.14293
G1 X74.515 Y28.897 E-.27153
G1 X74.275 Y29.294 E-.1762
G1 X74.266 Y29.32 E-.01051
; WIPE_END
G1 E-.04 F1800
G1 X69.886 Y35.571 Z7.8 F30000
G1 X66.65 Y40.19 Z7.8
G1 Z7.4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.114444
G1 F15000
G1 X66.763 Y40.358 E.00118
G1 X67.016 Y40.612 F30000
; LINE_WIDTH: 0.114226
G1 F15000
G1 X67.188 Y40.726 E.0012
; WIPE_START
G1 X67.016 Y40.612 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.572 Y45.177 Z7.8 F30000
G1 Z7.4
G1 E.8 F1800
; LINE_WIDTH: 0.549848
G1 F12427.797
G1 X68.799 Y45.485 E.01582
G1 X68.962 Y45.498 E.00675
; LINE_WIDTH: 0.528868
G1 F12964.346
G1 X69.125 Y45.511 E.00647
; LINE_WIDTH: 0.495094
G1 F13932.691
G1 X69.467 Y45.531 E.01263
; LINE_WIDTH: 0.446822
G1 F15000
G1 X70.156 Y45.552 E.02266
G1 X71.167 Y45.532 E.03331
; LINE_WIDTH: 0.493996
G1 F13966.607
G1 X71.509 Y45.511 E.01257
; LINE_WIDTH: 0.528125
G1 F12984.204
G1 X71.681 Y45.498 E.00683
; LINE_WIDTH: 0.554959
G1 F12303.768
G1 X71.844 Y45.485 E.00681
; LINE_WIDTH: 0.54771
G1 F12480.456
G1 X72.071 Y45.177 E.01575
G1 X75.487 Y45.463 F30000
; LINE_WIDTH: 0.108022
G1 F15000
G1 X75.59 Y45.548 E.00071
; LINE_WIDTH: 0.138504
G1 X75.669 Y45.613 E.0008
; LINE_WIDTH: 0.170382
G1 X75.848 Y45.747 E.00232
G1 X75.99 Y45.725 F30000
; LINE_WIDTH: 0.128779
G1 F15000
G3 X75.63 Y45.651 I1.427 J-7.848 E.00257
G1 X77.66 Y45.731 F30000
; LINE_WIDTH: 0.183535
G1 F15000
G2 X78.551 Y45.497 I-4.986 J-20.814 E.01056
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.335367
G1 F15000
G2 X78.733 Y45.079 I-.791 J-1.295 E.01508
G1 X78.744 Y45.064 E.00044
; LINE_WIDTH: 0.299023
G2 X78.851 Y44.874 I-2.617 J-1.602 E.00454
G1 X78.855 Y44.865 E.00021
; LINE_WIDTH: 0.247739
G2 X78.914 Y44.717 I-1.936 J-.851 E.00265
; LINE_WIDTH: 0.196591
G1 X79.009 Y44.389 E.00428
G1 X78.994 Y44.386 F30000
; LINE_WIDTH: 0.10767
G1 F15000
G3 X78.823 Y45.202 I-17.188 J-3.176 E.0044
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.29315
G1 F15000
G3 X78.139 Y45.583 I-1.035 J-1.797 E.00316
; LINE_WIDTH: 0.260988
G1 X78.064 Y45.616 E.00146
; LINE_WIDTH: 0.235891
G1 X77.705 Y45.747 E.00602
G1 X78.994 Y42.72 F30000
; LINE_WIDTH: 0.111159
G1 F15000
G2 X78.93 Y42.392 I-6.721 J1.142 E.00186
G1 X78.907 Y42.446 F30000
; LINE_WIDTH: 0.164983
G1 F15000
G1 X79.016 Y42.599 E.00187
G1 X78.907 Y42.446 F30000
; LINE_WIDTH: 0.138706
G1 F15000
G1 X78.834 Y42.353 E.00092
; LINE_WIDTH: 0.112248
G1 X78.761 Y42.261 E.00067
; WIPE_START
G1 X78.834 Y42.353 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X82.82 Y43.552 Z7.8 F30000
G1 Z7.4
G1 E.8 F1800
; LINE_WIDTH: 0.431707
G1 F15000
G1 X82.822 Y40.747 E.08884
G1 X82.82 Y43.552 F30000
; LINE_WIDTH: 0.408802
G1 F15000
G1 X82.899 Y43.609 E.0029
; LINE_WIDTH: 0.369293
G1 X82.977 Y43.666 E.00258
; WIPE_START
G1 X82.899 Y43.609 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X75.276 Y43.229 Z7.8 F30000
G1 X57.822 Y42.358 Z7.8
G1 Z7.4
G1 E.8 F1800
; LINE_WIDTH: 0.43172
G1 F15000
G1 X57.822 Y45.358 E.09505
; CHANGE_LAYER
; Z_HEIGHT: 7.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X57.822 Y43.358 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 38/40
; update layer progress
M73 L38
M991 S0 P37 ;notify layer change
G17
G3 Z7.8 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X71.169 Y41.575
G1 Z7.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X71.149 Y41.578 E.00067
G3 X70.133 Y32.454 I-.834 J-4.525 E.50136
G1 X70.37 Y32.451 E.00786
G3 X71.623 Y41.464 I-.056 J4.601 E.43368
G1 X71.227 Y41.561 E.01352
G1 X70.971 Y41.211 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.837 Y41.224 E.00414
G3 X70.149 Y32.846 I-.523 J-4.174 E.41709
G1 X70.365 Y32.843 E.00664
G3 X71.078 Y41.186 I-.051 J4.206 E.38094
G1 X71.03 Y41.197 E.0015
; WIPE_START
M204 S10000
G1 X70.837 Y41.224 E-.07385
G1 X70.379 Y41.263 E-.17484
G1 X70.135 Y41.258 E-.0926
G1 X69.691 Y41.216 E-.16939
G1 X69.241 Y41.122 E-.17479
G1 X69.055 Y41.061 E-.07452
; WIPE_END
G1 E-.04 F1800
G1 X67.885 Y33.519 Z8 F30000
G1 X67.267 Y29.532 Z8
G1 Z7.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X68.24 Y29.224 E.03384
G3 X70.16 Y28.952 I2.225 J8.805 E.06443
G3 X73.424 Y29.547 I.103 J8.691 E.11074
G1 X73.424 Y33.113 E.11828
G1 X72.35 Y32.595 E.03953
G2 X68.482 Y32.514 I-2.03 J4.523 E.13183
G2 X67.22 Y33.113 I6.038 J14.367 E.04638
G1 X67.22 Y29.557 E.11795
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.814 J7.837 E.08027
G3 X73.032 Y29.83 I.131 J7.915 E.08977
G1 X73.032 Y32.488 E.08168
G2 X71.845 Y31.987 I-3.667 J7.025 E.03963
G2 X67.612 Y32.488 I-1.518 J5.308 E.13448
G1 X67.612 Y29.89 E.07983
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.29784
G1 X68.942 Y29.467 E-.2343
G1 X69.536 Y29.384 E-.22786
; WIPE_END
G1 E-.04 F1800
G1 X72.602 Y36.373 Z8 F30000
G1 X74.262 Y40.155 Z8
G1 Z7.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X74.78 Y39.081 E.03953
G2 X74.866 Y35.227 I-4.526 J-2.03 E.13134
G2 X74.262 Y33.951 I-14.549 J6.109 E.04687
G1 X77.828 Y33.951 E.11828
G3 X78.341 Y35.903 I-8.91 J3.389 E.06711
G3 X77.827 Y40.155 I-8.613 J1.115 E.14354
G1 X74.322 Y40.155 E.11629
G1 X74.886 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X75.387 Y38.576 I-7.026 J-3.667 E.03963
G2 X74.886 Y34.343 I-5.307 J-1.518 E.13448
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.316 J2.71 E.17009
G1 X74.946 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X75.236 Y39.011 E-.30632
G1 X75.387 Y38.576 E-.17484
G1 X75.504 Y38.115 E-.18057
G1 X75.544 Y37.86 E-.09827
; WIPE_END
G1 E-.04 F1800
G1 X78.7 Y30.911 Z8 F30000
G1 X78.918 Y30.43 Z8
G1 Z7.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X78.923 Y30.46 E.00101
G3 X76.692 Y28.455 I-2.097 J.089 E.32651
G1 X76.868 Y28.451 E.00584
G3 X78.874 Y30.091 I-.042 J2.098 E.09266
G1 X78.91 Y30.37 E.00934
G1 X78.527 Y30.551 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.517 Y30.779 E.00702
G3 X76.717 Y28.846 I-1.691 J-.23 E.23671
G1 X76.859 Y28.843 E.00438
G3 X78.531 Y30.477 I-.034 J1.706 E.07913
G1 X78.53 Y30.491 E.00043
; WIPE_START
M204 S10000
G1 X78.517 Y30.779 E-.10966
G1 X78.49 Y30.928 E-.05752
G1 X78.401 Y31.208 E-.11148
G1 X78.257 Y31.483 E-.11817
G1 X78.07 Y31.721 E-.1149
G1 X77.845 Y31.923 E-.11489
G1 X77.588 Y32.082 E-.11489
G1 X77.543 Y32.102 E-.0185
; WIPE_END
G1 E-.04 F1800
G1 X75.713 Y39.511 Z8 F30000
G1 X74.722 Y43.523 Z8
G1 Z7.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X74.76 Y43.184 E.0113
G3 X76.692 Y41.455 I2.066 J.365 E.09272
G1 X76.868 Y41.451 E.00584
G3 X74.728 Y43.582 I-.042 J2.098 E.32554
G1 X75.115 Y43.517 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.145 Y43.253 E.00816
G3 X76.717 Y41.846 I1.681 J.296 E.06988
G1 X76.859 Y41.843 E.00438
G3 X75.119 Y43.576 I-.034 J1.706 E.24528
; WIPE_START
M204 S10000
G1 X75.145 Y43.253 E-.12326
G1 X75.171 Y43.104 E-.05748
G1 X75.273 Y42.829 E-.11152
G1 X75.429 Y42.56 E-.11821
G1 X75.626 Y42.33 E-.11487
G1 X75.86 Y42.139 E-.11488
G1 X76.124 Y41.992 E-.11483
G1 X76.136 Y41.987 E-.00496
; WIPE_END
G1 E-.04 F1800
G1 X68.551 Y41.141 Z8 F30000
G1 X67.22 Y40.993 Z8
G1 Z7.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X68.294 Y41.511 E.03956
G2 X72.147 Y41.598 I2.029 J-4.52 E.13132
G2 X73.424 Y40.993 I-6.109 J-14.549 E.04687
G1 X73.424 Y44.559 E.11828
G3 X71.471 Y45.073 I-3.389 J-8.91 E.06711
G3 X67.22 Y44.559 I-1.116 J-8.613 E.14354
G1 X67.22 Y41.053 E.11629
G1 X67.612 Y41.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X68.799 Y42.119 I3.645 J-6.974 E.03964
G2 X73.032 Y41.617 I1.518 J-5.307 E.13447
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.316 E.17009
G1 X67.612 Y41.677 E.07983
; WIPE_START
M204 S10000
G1 X68.35 Y41.962 E-.30053
G1 X68.799 Y42.119 E-.18074
G1 X69.493 Y42.278 E-.27066
G1 X69.514 Y42.28 E-.00807
; WIPE_END
G1 E-.04 F1800
G1 X65.921 Y43.49 Z8 F30000
G1 Z7.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X65.906 Y43.831 E.01132
G3 X63.692 Y41.455 I-2.079 J-.282 E.31416
G1 X63.868 Y41.451 E.00584
G3 X65.922 Y43.43 I-.042 J2.098 E.10403
G1 X65.523 Y43.425 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.531 Y43.477 E.00161
G3 X63.717 Y41.846 I-1.705 J.072 E.24601
G1 X63.859 Y41.843 E.00438
G3 X65.492 Y43.177 I-.034 J1.706 E.06982
G1 X65.516 Y43.366 E.00584
; WIPE_START
M204 S10000
G1 X65.531 Y43.477 E-.04273
G1 X65.517 Y43.779 E-.11491
G1 X65.45 Y44.074 E-.11489
G1 X65.333 Y44.352 E-.11467
G1 X65.257 Y44.483 E-.05763
G1 X65.07 Y44.721 E-.1149
G1 X64.845 Y44.923 E-.11489
G1 X64.654 Y45.041 E-.08538
; WIPE_END
G1 E-.04 F1800
G1 X62.8 Y40.107 Z8 F30000
G1 Z7.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X62.492 Y39.135 E.03385
G3 X62.302 Y38.202 I9.234 J-2.369 E.03158
G3 X62.816 Y33.951 I8.613 J-1.116 E.14354
G1 X66.381 Y33.951 E.11828
G1 X65.863 Y35.025 E.03955
G2 X65.777 Y38.878 I4.52 J2.03 E.13133
G2 X66.381 Y40.155 I14.537 J-6.104 E.04687
G1 X62.825 Y40.155 E.11795
G1 X63.099 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.316 J-2.71 E.17009
G1 X65.757 Y34.343 E.08168
G2 X65.256 Y35.53 I7.026 J3.667 E.03963
G2 X65.757 Y39.763 I5.307 J1.518 E.13448
G1 X63.159 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X62.87 Y39.034 E-.29785
G1 X62.736 Y38.433 E-.23423
G1 X62.652 Y37.839 E-.22793
; WIPE_END
G1 E-.04 F1800
G1 X65.376 Y31.966 Z8 F30000
G1 Z7.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X65.354 Y31.987 E.001
G3 X63.692 Y28.455 I-1.528 J-1.438 E.27099
G1 X63.868 Y28.451 E.00584
G3 X65.584 Y31.695 I-.042 J2.098 E.1482
G1 X65.412 Y31.918 E.00933
G1 X65.131 Y31.643 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.069 Y31.72 E.00303
G3 X63.717 Y28.846 I-1.243 J-1.17 E.20417
G1 X63.859 Y28.843 E.00438
G3 X65.255 Y31.482 I-.034 J1.706 E.11167
G1 X65.168 Y31.596 E.0044
; WIPE_START
M204 S10000
G1 X65.069 Y31.72 E-.06029
G1 X64.845 Y31.923 E-.11481
G1 X64.588 Y32.082 E-.11489
G1 X64.45 Y32.144 E-.05747
G1 X64.16 Y32.229 E-.11487
G1 X63.859 Y32.263 E-.11487
G1 X63.558 Y32.243 E-.11488
G1 X63.384 Y32.2 E-.06792
; WIPE_END
G1 E-.04 F1800
G1 X60.558 Y39.289 Z8 F30000
G1 X58.22 Y45.155 Z8
G1 Z7.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.02 J-1.606 E.08238
G1 X61.424 Y30.537 E.43229
G2 X59.837 Y28.951 I-1.606 J.019 E.08238
G1 X58.22 Y28.951 E.05367
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12592
G1 X77.918 Y28.159 E.67983
G3 X79.22 Y29.564 I-.107 J1.404 E.06987
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.944 Y30.175 I.197 J1.633 E.01736
G3 X83.22 Y30.569 I-.134 J.386 E.01702
G1 X83.22 Y43.537 E.43019
G3 X82.806 Y43.951 I-.402 J.012 E.02174
G1 X82.424 Y43.951 E.01268
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.11911
G3 X77.81 Y45.951 I-1.401 J.008 E.07356
G1 X57.424 Y45.951 E.67626
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.009 J-1.213 E.05802
G1 X61.032 Y30.547 E.3998
G2 X59.827 Y29.343 I-1.213 J.009 E.05802
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X77.946 Y27.768 E.64265
G3 X79.612 Y29.557 I-.138 J1.798 E.08252
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.91 Y29.768 I.392 J7.494 E.02701
G3 X83.612 Y30.558 I-.1 J.796 E.03544
G1 X83.612 Y43.547 E.39911
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.0985
G3 X77.817 Y46.343 I-1.793 J.001 E.08661
G1 X57.032 Y46.343 E.63869
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46248
G1 X60.073 Y44.737 E-.09401
G1 X60.314 Y44.658 E-.09619
G1 X60.533 Y44.532 E-.09613
G1 X60.555 Y44.512 E-.01119
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z8 F30000
G1 Z7.6
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.43172
G1 F15000
G1 X57.822 Y42.358 E.09505
G1 X57.822 Y45.358 F30000
; LINE_WIDTH: 0.470633
G1 F14729.502
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 F15000
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432212
G2 X59.853 Y45.553 I.913 J-72.071 E.05828
G1 X60.042 Y45.547 E.00598
; LINE_WIDTH: 0.473578
G1 F14628.788
G2 X60.528 Y45.494 I-.292 J-4.9 E.01717
G1 X61.663 Y44.788 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F15000
G1 X61.556 Y44.835 E.0036
G1 X61.394 Y44.747 E.00568
G1 X61.141 Y45.048 E.01207
G1 X60.887 Y45.221 E.00944
G1 X60.932 Y45.559 E.01048
M73 P92 R1
G1 X62.019 Y45.559 E.0334
G1 X61.995 Y45.434 E.00389
G3 X62.086 Y45.323 I.449 J.272 E.00444
G1 X61.781 Y44.988 E.01392
G1 X61.694 Y44.84 E.00528
G1 X61.511 Y45.163 F30000
; LINE_WIDTH: 0.38392
G1 F15000
G1 X61.447 Y45.2 E.00205
G1 X61.496 Y45.228 E.00157
G1 X61.476 Y44.333 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.113448
G1 F15000
G1 X61.558 Y44.194 E.00093
G1 X61.564 Y44.102 E.00053
G1 X61.645 Y42.719 F30000
; LINE_WIDTH: 0.149207
G1 F15000
G1 X61.684 Y42.548 E.00152
G1 X61.756 Y42.448 E.00107
; LINE_WIDTH: 0.113311
G1 X61.828 Y42.347 E.00071
G1 X62.487 Y45.463 F30000
; LINE_WIDTH: 0.10804
G1 F15000
G1 X62.59 Y45.548 E.00071
; LINE_WIDTH: 0.138536
G1 X62.669 Y45.613 E.0008
; LINE_WIDTH: 0.170409
G1 X62.848 Y45.747 E.00232
G1 X62.99 Y45.725 F30000
; LINE_WIDTH: 0.128803
G1 F15000
G3 X62.63 Y45.652 I1.558 J-8.533 E.00257
G1 X64.757 Y45.747 F30000
; LINE_WIDTH: 0.150513
G1 F15000
G1 X64.976 Y45.591 E.00236
; LINE_WIDTH: 0.112287
G1 X65.07 Y45.52 E.00067
G1 X66.48 Y44.542 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.36064
G1 F15000
G1 X66.283 Y44.96 E.01198
G1 X66.105 Y45.211 E.00797
G1 X66.845 Y45.211 E.01915
G1 X66.54 Y44.954 E.01034
G3 X66.48 Y44.602 I.694 J-.299 E.00933
G1 X66.349 Y40.547 F30000
; LINE_WIDTH: 0.41999
G1 F15000
G1 X64.796 Y40.547 E.04769
; LINE_WIDTH: 0.44006
G1 X64.489 Y40.567 E.00997
; LINE_WIDTH: 0.492213
G1 F14022.034
G3 X63.106 Y40.589 I-1.126 J-27.388 E.05064
; LINE_WIDTH: 0.48299
G1 F14315.903
G1 X62.84 Y40.556 E.00963
; LINE_WIDTH: 0.421046
G1 F15000
G1 X62.573 Y40.522 E.00827
G1 X62.487 Y40.416 E.00422
G1 X62.178 Y39.442 E.03148
G1 X62.058 Y39.494 E.00403
G1 X61.816 Y39.347 E.00874
G1 X61.816 Y41.882 E.07811
G1 X61.93 Y41.939 E.00394
G1 X62.089 Y41.758 E.00741
G1 X62.569 Y41.404 E.01836
; LINE_WIDTH: 0.44099
G1 X62.88 Y41.25 E.01126
; LINE_WIDTH: 0.492255
G1 F14020.728
G1 X63.191 Y41.096 E.01271
G3 X64.127 Y41.038 I.647 J2.868 E.03447
; LINE_WIDTH: 0.4802
G1 F14407.246
G1 X64.42 Y41.131 E.01098
; LINE_WIDTH: 0.422409
G1 F15000
G3 X65.146 Y41.439 I-.628 J2.491 E.02448
G3 X66.034 Y42.401 I-1.541 J2.313 E.04087
G1 X66.203 Y42.812 E.01374
; LINE_WIDTH: 0.437825
G1 X66.275 Y43.111 E.00991
; LINE_WIDTH: 0.485889
G1 F14222.217
G1 X66.347 Y43.411 E.01112
G1 X66.329 Y43.908 E.01795
; LINE_WIDTH: 0.476848
G1 F14518.555
G1 X66.212 Y44.234 E.01225
; LINE_WIDTH: 0.421145
G1 F15000
G3 X66 Y44.759 I-2.651 J-.766 E.01749
G1 X65.66 Y45.238 E.01811
G1 X65.477 Y45.408 E.00769
G1 X65.546 Y45.5 E.00353
G1 X65.536 Y45.559 E.00184
G1 X68.025 Y45.559 E.07672
G1 X67.879 Y45.317 E.00872
G1 X67.932 Y45.196 E.00406
G1 X66.959 Y44.887 E.03146
G1 X66.834 Y44.756 E.0056
; LINE_WIDTH: 0.438943
G1 X66.812 Y44.357 E.01287
; LINE_WIDTH: 0.485215
G1 F14243.893
G3 X66.794 Y43.451 I7.149 J-.596 E.0327
; LINE_WIDTH: 0.470818
G1 F14723.152
G1 X66.811 Y43.103 E.01213
; LINE_WIDTH: 0.422168
G1 F15000
G1 X66.827 Y42.756 E.01075
G1 X66.827 Y41.026 E.05347
G1 X66.525 Y40.808 E.01151
G1 X66.382 Y40.597 E.00789
G1 X66.118 Y40.983 F30000
; LINE_WIDTH: 0.538455
G1 F12713.55
G1 X65.215 Y40.983 E.03644
G1 X65.734 Y41.334 E.0253
G3 X66.388 Y42.132 I-1.934 J2.252 E.04188
G2 X66.39 Y41.26 I-90.274 J-.708 E.03521
G1 X66.151 Y41.032 E.01334
G1 X62.837 Y40.895 F30000
; LINE_WIDTH: 0.36088
G1 F15000
G3 X62.401 Y40.824 I-.105 J-.732 E.01162
G1 X62.163 Y40.53 E.0098
G1 X62.163 Y41.248 E.01861
G1 X62.619 Y40.979 E.01371
G1 X62.781 Y40.916 E.00451
G1 X62.198 Y38.802 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.54583
G1 F12527.089
G1 X61.89 Y38.575 E.01569
G1 X61.865 Y38.269 E.01258
; LINE_WIDTH: 0.496733
G1 F13882.376
G1 X61.843 Y37.909 E.01335
; LINE_WIDTH: 0.446845
G1 F15000
G1 X61.822 Y37.219 E.02271
G1 X61.843 Y36.207 E.03331
; LINE_WIDTH: 0.493999
G1 F13966.535
G1 X61.863 Y35.866 E.01257
; LINE_WIDTH: 0.528118
G1 F12984.407
G1 X61.877 Y35.694 E.00683
; LINE_WIDTH: 0.554965
G1 F12303.613
G1 X61.89 Y35.531 E.00682
; LINE_WIDTH: 0.547552
G1 F12484.352
G1 X62.198 Y35.303 E.01575
G1 X62.823 Y33.21 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.36306
G1 F15000
G2 X62.164 Y32.885 I-6.086 J11.519 E.01917
G1 X62.164 Y33.573 E.01794
G1 X62.403 Y33.279 E.00987
G1 X62.667 Y33.21 E.00712
G1 X62.763 Y33.21 E.00252
G1 X66.827 Y33.08 F30000
; LINE_WIDTH: 0.41999
G1 F15000
G1 X66.827 Y31.367 E.05264
; LINE_WIDTH: 0.436988
G1 X66.81 Y30.919 E.0144
; LINE_WIDTH: 0.460537
G3 X66.827 Y29.756 I6.793 J-.482 E.03962
; LINE_WIDTH: 0.41999
G1 X66.852 Y29.304 E.0139
G1 X66.959 Y29.218 E.00421
G1 X67.931 Y28.909 E.03136
G1 X67.878 Y28.789 E.00404
G1 X68.023 Y28.549 E.00861
G1 X65.534 Y28.549 E.07649
G1 X65.54 Y28.615 E.00204
G1 X65.47 Y28.708 E.00358
G1 X65.797 Y29.029 E.01409
G1 X66.095 Y29.546 E.01834
G1 X66.203 Y29.812 E.00882
; LINE_WIDTH: 0.437825
G1 X66.275 Y30.111 E.00991
; LINE_WIDTH: 0.485889
G1 F14222.216
G1 X66.347 Y30.411 E.01112
G1 X66.329 Y30.908 E.01795
; LINE_WIDTH: 0.476848
G1 F14518.555
G1 X66.183 Y31.304 E.01492
; LINE_WIDTH: 0.423975
G1 F15000
G1 X66.037 Y31.7 E.0131
G1 X65.66 Y32.238 E.02042
G3 X64.921 Y32.791 I-1.801 J-1.637 E.02883
; LINE_WIDTH: 0.438793
G1 X64.636 Y32.91 E.00993
; LINE_WIDTH: 0.489794
G1 F14097.948
G1 X64.352 Y33.028 E.01121
G3 X63.41 Y33.058 I-.563 J-2.917 E.03447
; LINE_WIDTH: 0.485443
G1 F14236.564
G1 X63.124 Y32.943 E.01109
; LINE_WIDTH: 0.421172
G1 F15000
G3 X62.405 Y32.606 I1.493 J-4.131 E.02453
G1 X61.931 Y32.167 E.01991
G1 X61.816 Y32.223 E.00394
G1 X61.816 Y34.758 E.07812
G1 X62.058 Y34.611 E.00873
G1 X62.178 Y34.664 E.00404
G1 X62.487 Y33.69 E.03148
G1 X62.574 Y33.583 E.00426
; LINE_WIDTH: 0.441808
G1 X62.964 Y33.549 E.01272
; LINE_WIDTH: 0.491689
G1 F14038.426
G3 X63.873 Y33.525 I.566 J4.236 E.0333
G1 X64.435 Y33.521 E.02056
; LINE_WIDTH: 0.476398
G1 F14533.626
G1 X64.742 Y33.54 E.01088
; LINE_WIDTH: 0.422582
G1 F15000
G1 X65.05 Y33.559 E.00953
G1 X66.349 Y33.559 E.04018
G1 X66.576 Y33.247 E.01194
G1 X66.777 Y33.113 E.00748
G1 X66.393 Y32.847 F30000
; LINE_WIDTH: 0.537654
G1 F12734.117
G1 X66.393 Y31.949 E.03618
G1 X66.014 Y32.49 E.02661
G1 X65.62 Y32.867 E.02201
G1 X65.226 Y33.122 E.01889
G1 X66.116 Y33.122 E.03588
G1 X66.343 Y32.88 E.01335
G1 X66.481 Y29.568 F30000
; LINE_WIDTH: 0.35913
G1 F15000
G1 X66.5 Y29.257 E.00803
G1 X66.552 Y29.132 E.00348
G1 X66.845 Y28.895 E.00971
G1 X66.123 Y28.895 E.01858
G1 X66.458 Y29.513 E.01808
G1 X65.071 Y28.586 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.11229
G1 F15000
G1 X64.976 Y28.515 E.00067
; LINE_WIDTH: 0.15057
G1 X64.757 Y28.358 E.00236
G1 X62.99 Y28.38 F30000
; LINE_WIDTH: 0.128882
G1 F15000
G2 X62.63 Y28.454 I1.465 J8.044 E.00258
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.170371
G1 F15000
G1 X62.848 Y28.358 E.00233
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.138763
G1 F15000
G1 X62.578 Y28.568 E.00092
; LINE_WIDTH: 0.112285
G1 X62.487 Y28.643 E.00067
G1 X61.67 Y29.307 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F15000
G1 X61.807 Y29.084 E.00805
G1 X62.093 Y28.783 E.01277
G1 X62.002 Y28.665 E.00458
G1 X62.023 Y28.548 E.00367
G1 X60.932 Y28.548 E.03354
G1 X60.887 Y28.885 E.01046
G1 X61.209 Y29.13 E.01242
G1 X61.385 Y29.347 E.00858
G1 X61.567 Y29.255 E.00627
G1 X61.617 Y29.28 E.00173
G1 X61.469 Y29.759 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.114512
G1 F15000
G3 X61.559 Y29.936 I-.43 J.329 E.00116
G1 X61.564 Y30.003 E.00039
G1 X61.627 Y31.471 F30000
; LINE_WIDTH: 0.14659
G1 F15000
G1 X61.758 Y31.662 E.00196
; LINE_WIDTH: 0.112301
G1 X61.828 Y31.758 E.00067
G1 X60.528 Y28.612 F30000
; LINE_WIDTH: 0.473558
G1 F14629.479
G2 X60.042 Y28.558 I-.777 J4.831 E.01717
; LINE_WIDTH: 0.432211
G1 F15000
G1 X59.853 Y28.553 E.00598
G2 X58.016 Y28.553 I-.924 J71.998 E.05828
; LINE_WIDTH: 0.448395
G1 X57.935 Y28.57 E.00272
; LINE_WIDTH: 0.470635
G1 F14729.449
G1 X57.855 Y28.586 E.00287
G1 X57.822 Y28.747 E.00573
; LINE_WIDTH: 0.43172
G1 F15000
G1 X57.822 Y31.747 E.09505
; WIPE_START
G1 X57.822 Y29.747 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X64.723 Y33.006 Z8 F30000
G1 X66.65 Y33.915 Z8
G1 Z7.6
G1 E.8 F1800
; LINE_WIDTH: 0.114455
G1 F15000
G1 X66.763 Y33.747 E.00118
G1 X67.016 Y33.494 F30000
; LINE_WIDTH: 0.11423
G1 F15000
G1 X67.188 Y33.38 E.0012
; WIPE_START
G1 X67.016 Y33.494 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.572 Y28.929 Z8 F30000
G1 Z7.6
G1 E.8 F1800
; LINE_WIDTH: 0.550033
G1 F12423.278
G1 X68.799 Y28.621 E.01582
G1 X68.962 Y28.608 E.00675
; LINE_WIDTH: 0.528875
G1 F12964.164
G1 X69.125 Y28.595 E.00647
; LINE_WIDTH: 0.495081
G1 F13933.092
G1 X69.467 Y28.574 E.01263
; LINE_WIDTH: 0.446822
G1 F15000
G1 X70.156 Y28.554 E.02266
G1 X71.167 Y28.574 E.03331
; LINE_WIDTH: 0.493999
G1 F13966.535
G1 X71.509 Y28.594 E.01257
; LINE_WIDTH: 0.528117
G1 F12984.427
G1 X71.681 Y28.608 E.00683
; LINE_WIDTH: 0.554963
G1 F12303.67
G1 X71.844 Y28.621 E.00681
; LINE_WIDTH: 0.547532
G1 F12484.849
G1 X72.071 Y28.929 E.01574
G1 X75.487 Y28.643 F30000
; LINE_WIDTH: 0.112285
G1 F15000
G1 X75.578 Y28.568 E.00067
; LINE_WIDTH: 0.138763
G1 X75.669 Y28.493 E.00092
; LINE_WIDTH: 0.170371
G1 X75.848 Y28.358 E.00233
G1 X75.99 Y28.38 F30000
; LINE_WIDTH: 0.128882
G1 F15000
G2 X75.63 Y28.454 I1.466 J8.052 E.00258
G1 X77.66 Y28.375 F30000
; LINE_WIDTH: 0.182294
G1 F15000
G3 X78.55 Y28.608 I-4.91 J20.571 E.01046
G1 X78.277 Y28.595 F30000
; LINE_WIDTH: 0.33543
G1 F15000
G3 X78.733 Y29.026 I-.791 J1.295 E.01508
G1 X78.744 Y29.042 E.00044
; LINE_WIDTH: 0.299048
G3 X78.851 Y29.231 I-2.633 J1.612 E.00454
G1 X78.855 Y29.241 E.00021
; LINE_WIDTH: 0.24774
G3 X78.914 Y29.389 I-1.946 J.855 E.00266
; LINE_WIDTH: 0.19714
G1 X79.009 Y29.717 E.0043
G1 X78.994 Y29.719 F30000
; LINE_WIDTH: 0.112363
G1 F15000
G2 X78.828 Y28.912 I-20.835 J3.857 E.00466
G1 X78.277 Y28.595 F30000
; LINE_WIDTH: 0.293111
G1 F15000
G2 X78.139 Y28.523 I-1.032 J1.793 E.00316
; LINE_WIDTH: 0.260953
G1 X78.064 Y28.49 E.00146
; LINE_WIDTH: 0.236188
G1 X77.704 Y28.359 E.00603
G1 X78.994 Y31.386 F30000
; LINE_WIDTH: 0.109087
G1 F15000
G3 X78.929 Y31.715 I-7.315 J-1.275 E.00181
G1 X78.908 Y31.658 F30000
; LINE_WIDTH: 0.165526
G1 F15000
G1 X79.016 Y31.506 E.00186
G1 X78.908 Y31.658 F30000
; LINE_WIDTH: 0.139254
G1 F15000
G1 X78.834 Y31.752 E.00094
; LINE_WIDTH: 0.11244
G1 X78.76 Y31.845 E.00068
; WIPE_START
G1 X78.834 Y31.752 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X82.822 Y33.358 Z8 F30000
G1 Z7.6
G1 E.8 F1800
; LINE_WIDTH: 0.430317
G1 F15000
G1 X82.82 Y30.554 E.08853
G1 X82.982 Y30.449 E.00609
; WIPE_START
G1 X82.82 Y30.554 E-.07329
G1 X82.821 Y32.361 E-.68671
; WIPE_END
G1 E-.04 F1800
G1 X75.305 Y33.689 Z8 F30000
G1 X73.995 Y33.921 Z8
G1 Z7.6
G1 E.8 F1800
; LINE_WIDTH: 0.12043
G1 F15000
G1 X73.91 Y33.791 E.00098
G1 X73.809 Y33.748 E.0007
G1 X73.627 Y33.495 F30000
; LINE_WIDTH: 0.114267
G1 F15000
G1 X73.456 Y33.38 E.0012
; WIPE_START
G1 X73.627 Y33.495 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X73.995 Y40.185 Z8 F30000
G1 Z7.6
G1 E.8 F1800
; LINE_WIDTH: 0.120415
G1 F15000
G1 X73.91 Y40.315 E.00098
G1 X73.809 Y40.358 E.0007
G1 X73.627 Y40.611 F30000
; LINE_WIDTH: 0.114419
G1 F15000
G1 X73.455 Y40.726 E.0012
G1 X74.163 Y44.536 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.36098
G1 F15000
G1 X74.149 Y44.831 E.00766
G1 X74.093 Y44.973 E.00396
G1 X73.799 Y45.211 E.0098
G1 X74.516 Y45.211 E.0186
G1 X74.234 Y44.727 E.01453
G1 X74.184 Y44.592 E.00372
G1 X74.509 Y40.987 F30000
; LINE_WIDTH: 0.540209
G1 F12668.708
G1 X74.292 Y41.232 E.01329
G1 X74.253 Y41.306 E.00337
G1 X74.253 Y42.156 E.03445
G1 X74.468 Y41.807 E.01661
G3 X75.424 Y40.984 I2.578 J2.031 E.05144
G2 X74.569 Y40.986 I-.389 J24.555 E.03465
G1 X74.122 Y40.71 F30000
; LINE_WIDTH: 0.41999
G1 F15000
G1 X74.095 Y40.825 E.00361
G1 X73.816 Y41.025 E.01057
G1 X73.816 Y42.404 E.04236
; LINE_WIDTH: 0.435868
G1 X73.832 Y42.706 E.0097
; LINE_WIDTH: 0.478795
G1 F14453.709
G3 X73.849 Y43.514 I-8.31 J.588 E.0287
; LINE_WIDTH: 0.50885
G1 F13521.345
G1 X73.871 Y44.229 E.02719
; LINE_WIDTH: 0.51184
G1 F13435.128
G1 X73.851 Y44.403 E.00669
; LINE_WIDTH: 0.4751
G1 F14577.26
G1 X73.831 Y44.577 E.00616
; LINE_WIDTH: 0.420646
G1 F15000
G1 X73.811 Y44.751 E.00539
G1 X73.684 Y44.887 E.00572
G1 X72.711 Y45.197 E.03145
G1 X72.763 Y45.316 E.00402
G1 X72.616 Y45.559 E.00873
G1 X75.009 Y45.559 E.07366
G1 X75.018 Y45.398 E.00495
G1 X75.086 Y45.323 E.00313
G1 X74.781 Y44.988 E.01395
; LINE_WIDTH: 0.441623
G1 X74.58 Y44.616 E.01372
; LINE_WIDTH: 0.490588
G1 F14072.933
G1 X74.38 Y44.245 E.0154
G1 X74.294 Y43.583 E.02434
G1 X74.34 Y43.085 E.01825
; LINE_WIDTH: 0.467623
G1 F14833.913
G1 X74.447 Y42.801 E.01048
; LINE_WIDTH: 0.422856
G1 F15000
G1 X74.553 Y42.518 E.00938
G1 X74.8 Y42.091 E.01526
G3 X75.432 Y41.481 I2.022 J1.463 E.02736
; LINE_WIDTH: 0.44099
G1 X75.812 Y41.288 E.0138
; LINE_WIDTH: 0.491724
G1 F14037.31
G1 X76.191 Y41.096 E.01556
G3 X77.127 Y41.038 I.647 J2.868 E.03443
; LINE_WIDTH: 0.4802
G1 F14407.246
G1 X77.42 Y41.131 E.01098
; LINE_WIDTH: 0.4203
G1 F15000
G3 X78.146 Y41.439 I-.628 J2.491 E.02435
G1 X78.639 Y41.856 E.01986
G1 X78.739 Y41.781 E.00385
G1 X78.827 Y41.796 E.00276
G1 X78.827 Y40.747 E.03226
G1 X78.843 Y40.672 E.00235
G1 X79.016 Y40.559 E.00637
G1 X82.214 Y40.559 E.09833
G1 X82.302 Y40.384 E.006
G1 X82.827 Y40.355 E.0162
G1 X82.827 Y33.75 E.20311
G1 X82.303 Y33.721 E.01616
G1 X82.199 Y33.547 E.00623
G1 X79.016 Y33.547 E.09789
G1 X78.843 Y33.433 E.00637
G3 X78.827 Y32.308 I21.032 J-.852 E.03462
G3 X78.629 Y32.242 I-.056 J-.161 E.00691
G1 X78.301 Y32.561 E.01409
G1 X77.851 Y32.815 E.01589
; LINE_WIDTH: 0.438793
G1 X77.602 Y32.922 E.00875
; LINE_WIDTH: 0.490197
G1 F14085.239
G1 X77.352 Y33.028 E.00989
G3 X76.41 Y33.058 I-.563 J-2.916 E.0345
; LINE_WIDTH: 0.485443
G1 F14236.564
G1 X76.2 Y32.981 E.00806
; LINE_WIDTH: 0.422049
G1 F15000
G1 X75.99 Y32.904 E.00691
G1 X75.44 Y32.629 E.019
G1 X75.022 Y32.274 E.01695
G1 X74.78 Y31.984 E.01166
G1 X74.495 Y31.451 E.01868
; LINE_WIDTH: 0.441385
G1 X74.408 Y31.215 E.00816
; LINE_WIDTH: 0.489502
G1 F14107.178
G1 X74.32 Y30.98 E.00914
G3 X74.34 Y30.085 I2.698 J-.388 E.03273
; LINE_WIDTH: 0.467623
G1 F14833.913
G1 X74.447 Y29.801 E.01048
; LINE_WIDTH: 0.420863
G1 F15000
G1 X74.553 Y29.518 E.00933
G1 X74.807 Y29.084 E.01548
G1 X75.093 Y28.783 E.0128
G1 X75.002 Y28.666 E.00456
G1 X75.023 Y28.55 E.00362
G1 X72.619 Y28.55 E.07404
G1 X72.764 Y28.79 E.00863
G1 X72.711 Y28.91 E.00404
G1 X73.684 Y29.218 E.03145
G1 X73.812 Y29.358 E.00584
; LINE_WIDTH: 0.435868
G1 X73.83 Y29.684 E.01043
; LINE_WIDTH: 0.478489
G1 F14463.838
G3 X73.849 Y30.514 I-8.079 J.61 E.02948
; LINE_WIDTH: 0.49783
G1 F13848.894
G1 X73.86 Y31.04 E.01951
; LINE_WIDTH: 0.486125
G1 F14214.642
G1 X73.838 Y31.33 E.01052
; LINE_WIDTH: 0.421553
G1 F15000
G1 X73.816 Y31.621 E.00899
G1 X73.816 Y33.081 E.04504
G1 X74.113 Y33.31 E.0116
G1 X74.122 Y33.395 E.00264
G3 X74.299 Y33.559 I-.119 J.306 E.0076
G1 X75.951 Y33.559 E.05096
; LINE_WIDTH: 0.440223
G1 X76.193 Y33.539 E.00788
; LINE_WIDTH: 0.480688
G1 F14391.201
G1 X76.435 Y33.518 E.00868
; LINE_WIDTH: 0.505885
G1 F13607.94
G1 X77.33 Y33.513 E.03373
; LINE_WIDTH: 0.488135
G1 F14150.467
G1 X77.653 Y33.536 E.01176
; LINE_WIDTH: 0.420962
G1 F15000
G1 X77.976 Y33.559 E.00999
G1 X78.119 Y33.624 E.00482
G3 X78.677 Y35.526 I-13.312 J4.944 E.06112
G1 X78.8 Y36.535 E.03131
G3 X78.532 Y39.229 I-8.473 J.52 E.08377
G1 X78.156 Y40.416 E.03835
G1 X78.071 Y40.522 E.0042
; LINE_WIDTH: 0.44006
G1 X77.626 Y40.554 E.01443
; LINE_WIDTH: 0.491127
G1 F14056.024
G3 X76.106 Y40.589 I-1.224 J-20.39 E.05554
; LINE_WIDTH: 0.48299
G1 F14315.903
G1 X75.851 Y40.568 E.00916
; LINE_WIDTH: 0.423077
G1 F15000
G1 X75.597 Y40.547 E.00791
G1 X74.299 Y40.547 E.04021
G1 X74.176 Y40.684 E.00571
G1 X78.323 Y40.959 F30000
; LINE_WIDTH: 0.652574
G1 F10333.742
G1 X78.349 Y40.896 E.00339
; LINE_WIDTH: 0.60668
G1 F11174.968
G1 X78.376 Y40.833 E.00314
; LINE_WIDTH: 0.560787
G1 F12165.294
G1 X78.403 Y40.771 E.00288
; LINE_WIDTH: 0.514894
G1 F13348.212
G1 X78.429 Y40.708 E.00263
; LINE_WIDTH: 0.469
G1 F14785.957
G1 X78.456 Y40.645 E.00237
; LINE_WIDTH: 0.423107
G1 F15000
G1 X78.483 Y40.582 E.00211
G1 X78.744 Y39.81 F30000
; LINE_WIDTH: 0.418909
G1 F15000
G1 X78.506 Y40.527 E.02314
G1 X79.016 Y40.182 E.01887
G1 X82.036 Y40.182 E.09253
G1 X82.1 Y40.066 E.00406
G1 X82.45 Y39.978 E.01106
G1 X82.45 Y34.128 E.17925
G1 X82.101 Y34.04 E.01103
G1 X82.037 Y33.924 E.00406
G1 X79.016 Y33.924 E.09256
G1 X78.521 Y33.617 E.01785
G3 X79.045 Y35.443 I-12.68 J4.63 E.05826
G1 X79.174 Y36.489 E.0323
G3 X78.762 Y39.753 I-8.955 J.527 E.10135
G1 X79.142 Y39.805 F30000
; LINE_WIDTH: 0.41999
G1 F15000
G1 X81.867 Y39.805 E.08374
G1 X81.899 Y39.747 E.00203
G1 X82.073 Y39.696 E.00558
G1 X82.073 Y34.409 E.16246
G1 X81.9 Y34.359 E.00556
G1 X81.868 Y34.301 E.00203
G1 X79.142 Y34.301 E.08377
G1 X79.413 Y35.361 E.03362
G1 X79.549 Y36.444 E.03355
G3 X79.159 Y39.747 I-9.36 J.571 E.10273
G1 X79.647 Y39.428 F30000
G1 F15000
G1 X81.696 Y39.428 E.06296
G1 X81.696 Y34.678 E.14593
G1 X79.647 Y34.678 E.06296
G1 X79.781 Y35.279 E.01891
G1 X79.923 Y36.399 E.03471
G3 X79.66 Y39.369 I-9.411 J.663 E.09198
G1 X80.666 Y37.178 F30000
; LINE_WIDTH: 0.36371
G1 F15000
G1 X80.634 Y38.004 E.02161
; LINE_WIDTH: 0.393185
G1 X80.56 Y38.681 E.01942
G1 X80.95 Y38.681 E.01111
G1 X80.965 Y38.014 E.01903
; LINE_WIDTH: 0.360398
G2 X80.972 Y36.513 I-41.922 J-.96 E.03884
; LINE_WIDTH: 0.391173
G3 X80.948 Y35.426 I20.164 J-.995 E.03085
G1 X80.559 Y35.426 E.01103
G1 X80.645 Y36.312 E.02526
; LINE_WIDTH: 0.360035
G1 X80.664 Y37.118 E.02083
G1 X80.216 Y35.675 F30000
; LINE_WIDTH: 0.41999
G1 F15000
G3 X80.118 Y39.05 I-9.934 J1.401 E.10425
G1 X81.319 Y39.05 E.03691
G1 X81.319 Y35.055 E.12276
G1 X80.118 Y35.055 E.03691
G1 X80.206 Y35.616 E.01744
G1 X77.769 Y33.211 F30000
; LINE_WIDTH: 0.37028
G1 F15000
G1 X78.158 Y33.243 E.01043
G1 X78.387 Y33.39 E.00725
G1 X78.506 Y33.579 E.00595
G1 X78.48 Y32.859 E.01921
G1 X78.034 Y33.119 E.01377
G1 X77.826 Y33.192 E.00589
G1 X74.51 Y33.117 F30000
; LINE_WIDTH: 0.539513
G1 F12686.444
G2 X75.447 Y33.121 I.742 J-57.162 E.0379
G1 X75.128 Y32.945 E.01476
G1 X74.735 Y32.608 E.02094
G1 X74.394 Y32.19 E.02181
G1 X74.253 Y31.925 E.01217
G1 X74.253 Y32.847 E.03732
G1 X74.477 Y33.067 E.01272
G1 X74.163 Y29.6 F30000
; LINE_WIDTH: 0.3601
G1 F15000
G1 X74.27 Y29.305 E.00812
G1 X74.515 Y28.897 E.01229
G1 X73.801 Y28.897 E.01845
G1 X74.093 Y29.134 E.00972
G3 X74.163 Y29.54 I-.753 J.338 E.01076
; WIPE_START
G1 X74.163 Y29.404 E-.05179
G1 X74.093 Y29.134 E-.10579
G1 X73.801 Y28.897 E-.14287
G1 X74.515 Y28.897 E-.27127
G1 X74.27 Y29.305 E-.18068
G1 X74.263 Y29.324 E-.00759
; WIPE_END
G1 E-.04 F1800
G1 X69.884 Y35.575 Z8 F30000
G1 X66.65 Y40.19 Z8
G1 Z7.6
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.114617
G1 F15000
G1 X66.764 Y40.358 E.00119
G1 X67.016 Y40.612 F30000
; LINE_WIDTH: 0.11423
G1 F15000
G1 X67.188 Y40.726 E.0012
; WIPE_START
G1 X67.016 Y40.612 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.572 Y45.177 Z8 F30000
G1 Z7.6
G1 E.8 F1800
; LINE_WIDTH: 0.549739
G1 F12430.48
G1 X68.799 Y45.485 E.01581
G1 X68.962 Y45.498 E.00675
; LINE_WIDTH: 0.528867
G1 F12964.386
G1 X69.125 Y45.511 E.00647
; LINE_WIDTH: 0.495084
G1 F13933.015
G1 X69.467 Y45.531 E.01263
; LINE_WIDTH: 0.446836
G1 F15000
G1 X70.156 Y45.552 E.02266
G1 X71.168 Y45.532 E.03334
; LINE_WIDTH: 0.496177
G1 F13899.404
G1 X71.538 Y45.509 E.01367
; LINE_WIDTH: 0.545819
G1 F12527.369
G1 X71.844 Y45.485 E.01258
G1 X72.071 Y45.177 E.01569
G1 X75.487 Y45.463 F30000
; LINE_WIDTH: 0.108039
G1 F15000
G1 X75.59 Y45.548 E.00071
; LINE_WIDTH: 0.138536
G1 X75.669 Y45.613 E.0008
; LINE_WIDTH: 0.170409
G1 X75.848 Y45.747 E.00232
G1 X75.99 Y45.725 F30000
; LINE_WIDTH: 0.128804
G1 F15000
G3 X75.63 Y45.652 I1.56 J-8.543 E.00257
G1 X77.66 Y45.731 F30000
; LINE_WIDTH: 0.183467
G1 F15000
G2 X78.551 Y45.497 I-4.758 J-19.953 E.01056
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.335355
G1 F15000
G2 X78.733 Y45.079 I-.791 J-1.295 E.01508
G1 X78.744 Y45.064 E.00044
; LINE_WIDTH: 0.299055
G2 X78.851 Y44.874 I-2.627 J-1.608 E.00455
G1 X78.855 Y44.865 E.00021
; LINE_WIDTH: 0.247728
G2 X78.914 Y44.717 I-1.955 J-.859 E.00265
; LINE_WIDTH: 0.196763
G1 X79.009 Y44.389 E.00429
G1 X78.994 Y44.386 F30000
; LINE_WIDTH: 0.108939
G1 F15000
G3 X78.828 Y45.193 I-21.418 J-3.971 E.00443
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.293137
G1 F15000
G3 X78.139 Y45.583 I-1.034 J-1.796 E.00317
; LINE_WIDTH: 0.260984
G1 X78.064 Y45.616 E.00146
; LINE_WIDTH: 0.235885
G1 X77.705 Y45.747 E.00602
G1 X78.994 Y42.719 F30000
; LINE_WIDTH: 0.112296
G1 F15000
G2 X78.929 Y42.391 I-7.206 J1.251 E.00189
G1 X78.907 Y42.446 F30000
; LINE_WIDTH: 0.138853
G1 F15000
G1 X78.834 Y42.353 E.00092
; LINE_WIDTH: 0.112305
G1 X78.76 Y42.26 E.00067
G1 X78.907 Y42.446 F30000
; LINE_WIDTH: 0.165138
G1 F15000
G1 X79.016 Y42.599 E.00187
; WIPE_START
G1 X78.907 Y42.446 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X82.82 Y43.552 Z8 F30000
G1 Z7.6
G1 E.8 F1800
; LINE_WIDTH: 0.431707
G1 F15000
G1 X82.822 Y40.747 E.08884
G1 X82.82 Y43.552 F30000
; LINE_WIDTH: 0.409302
G1 F15000
G1 X82.899 Y43.609 E.0029
; LINE_WIDTH: 0.370771
G1 X82.977 Y43.666 E.00259
; CHANGE_LAYER
; Z_HEIGHT: 7.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X82.899 Y43.609 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 39/40
; update layer progress
M73 L39
M991 S0 P38 ;notify layer change
G17
G3 Z8 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X71.163 Y41.576
G1 Z7.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X71.142 Y41.574 E.0007
G3 X70.133 Y32.454 I-.825 J-4.524 E.50066
G1 X70.376 Y32.451 E.00805
G3 X71.621 Y41.459 I-.059 J4.598 E.43343
G1 X71.221 Y41.562 E.01371
G1 X70.984 Y41.209 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.837 Y41.224 E.00452
G3 X70.149 Y32.846 I-.52 J-4.175 E.41696
G1 X70.371 Y32.843 E.00681
G3 X71.072 Y41.188 I-.054 J4.207 E.38112
G1 X71.042 Y41.195 E.00095
; WIPE_START
M204 S10000
G1 X70.837 Y41.224 E-.07858
G1 X70.379 Y41.263 E-.17469
G1 X70.149 Y41.259 E-.0874
G1 X69.692 Y41.216 E-.1747
G1 X69.241 Y41.122 E-.17471
G1 X69.066 Y41.065 E-.06991
; WIPE_END
G1 E-.04 F1800
G1 X67.89 Y33.524 Z8.2 F30000
G1 X67.267 Y29.532 Z8.2
G1 Z7.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X68.24 Y29.224 E.03384
G3 X70.16 Y28.952 I2.225 J8.804 E.06443
G3 X73.424 Y29.547 I.103 J8.692 E.11074
G1 X73.424 Y33.113 E.11828
G1 X72.35 Y32.595 E.03956
G2 X68.504 Y32.505 I-2.029 J4.518 E.13104
G2 X67.22 Y33.113 I5.87 J14.07 E.04716
G1 X67.22 Y29.557 E.11796
G1 X67.612 Y29.83 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.814 J7.837 E.08027
G3 X73.032 Y29.83 I.131 J7.915 E.08977
G1 X73.032 Y32.488 E.08168
G2 X71.845 Y31.987 I-3.667 J7.024 E.03962
G2 X67.612 Y32.488 I-1.518 J5.307 E.13449
G1 X67.612 Y29.89 E.07984
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.29782
G1 X68.942 Y29.467 E-.23416
G1 X69.536 Y29.384 E-.22803
; WIPE_END
G1 E-.04 F1800
G1 X72.602 Y36.373 Z8.2 F30000
G1 X74.262 Y40.155 Z8.2
G1 Z7.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X74.78 Y39.081 E.03955
G2 X74.866 Y35.227 I-4.519 J-2.03 E.13134
G2 X74.262 Y33.951 I-14.489 J6.083 E.04687
G1 X77.828 Y33.951 E.11828
G3 X78.345 Y35.923 I-8.931 J3.396 E.06775
G3 X77.827 Y40.155 I-8.623 J1.094 E.14289
G1 X74.322 Y40.155 E.11629
G1 X74.886 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X75.387 Y38.576 I-7.028 J-3.668 E.03962
G2 X74.886 Y34.343 I-5.306 J-1.518 E.13449
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.317 J2.71 E.17009
G1 X74.946 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X75.23 Y39.025 E-.30057
G1 X75.387 Y38.576 E-.18054
G1 X75.504 Y38.115 E-.18067
G1 X75.544 Y37.86 E-.09823
; WIPE_END
G1 E-.04 F1800
G1 X78.769 Y30.942 Z8.2 F30000
G1 X78.921 Y30.616 Z8.2
G1 Z7.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X78.921 Y30.646 E.001
G3 X76.688 Y28.455 I-2.096 J-.097 E.32029
G1 X76.868 Y28.451 E.00597
G3 X78.905 Y30.275 I-.044 J2.098 E.09878
G1 X78.918 Y30.556 E.00933
G1 X78.527 Y30.558 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X78.529 Y30.628 E.00217
G3 X76.713 Y28.846 I-1.705 J-.079 E.24132
G1 X76.859 Y28.843 E.00449
G3 X78.516 Y30.327 I-.035 J1.706 E.07442
G1 X78.524 Y30.498 E.00527
; WIPE_START
M204 S10000
G1 X78.529 Y30.628 E-.0496
G1 X78.49 Y30.928 E-.11488
G1 X78.398 Y31.216 E-.11485
M73 P93 R1
G1 X78.333 Y31.353 E-.05749
G1 X78.169 Y31.606 E-.11477
G1 X77.962 Y31.827 E-.11496
G1 X77.72 Y32.008 E-.11485
G1 X77.535 Y32.101 E-.0786
; WIPE_END
G1 E-.04 F1800
G1 X69.903 Y32.099 Z8.2 F30000
G1 X65.245 Y32.098 Z8.2
G1 Z7.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X65.22 Y32.116 E.001
G3 X63.688 Y28.455 I-1.396 J-1.567 E.26483
G1 X63.868 Y28.451 E.00597
G3 X65.475 Y31.845 I-.044 J2.098 E.15423
G1 X65.285 Y32.053 E.00935
G1 X65.123 Y31.656 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X64.959 Y31.824 E.00721
G3 X63.713 Y28.846 I-1.135 J-1.274 E.19953
G1 X63.859 Y28.843 E.00449
G3 X65.166 Y31.604 I-.035 J1.706 E.11622
G1 X65.161 Y31.61 E.00023
; WIPE_START
M204 S10000
G1 X64.959 Y31.824 E-.1119
G1 X64.72 Y32.008 E-.11472
G1 X64.45 Y32.144 E-.11487
G1 X64.16 Y32.229 E-.11476
G1 X63.859 Y32.263 E-.11501
G1 X63.558 Y32.243 E-.11488
G1 X63.369 Y32.196 E-.07385
; WIPE_END
G1 E-.04 F1800
G1 X62.822 Y39.809 Z8.2 F30000
G1 X62.8 Y40.107 Z8.2
G1 Z7.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X62.492 Y39.135 E.03384
G3 X62.299 Y38.183 I9.26 J-2.377 E.03222
G3 X62.816 Y33.951 I8.623 J-1.094 E.1429
G1 X66.381 Y33.951 E.11828
G1 X65.863 Y35.025 E.03955
G2 X65.777 Y38.879 I4.52 J2.03 E.13134
G2 X66.38 Y40.155 I15.042 J-6.324 E.04684
G1 X62.825 Y40.155 E.1179
G1 X63.099 Y39.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.317 J-2.71 E.17009
G1 X65.757 Y34.343 E.08168
G2 X65.192 Y35.759 I5.542 J3.031 E.04695
G2 X65.756 Y39.763 I5.391 J1.282 E.12719
G1 X63.159 Y39.763 E.07982
; WIPE_START
M204 S10000
G1 X62.87 Y39.034 E-.29782
G1 X62.736 Y38.432 E-.23427
G1 X62.687 Y38.128 E-.11703
G1 X62.658 Y37.838 E-.11088
; WIPE_END
G1 E-.04 F1800
G1 X65.899 Y43.245 Z8.2 F30000
G1 Z7.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X65.905 Y43.275 E.001
G3 X63.688 Y41.455 I-2.081 J.274 E.33262
G1 X63.868 Y41.451 E.00597
G3 X65.824 Y42.911 I-.044 J2.098 E.0864
G1 X65.886 Y43.187 E.00936
G1 X65.521 Y43.413 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X65.529 Y43.628 E.00662
G3 X63.713 Y41.846 I-1.705 J-.079 E.24132
G1 X63.859 Y41.843 E.00449
G3 X65.516 Y43.327 I-.035 J1.706 E.07443
G1 X65.518 Y43.353 E.00082
; WIPE_START
M204 S10000
G1 X65.529 Y43.628 E-.10466
G1 X65.49 Y43.928 E-.11487
G1 X65.398 Y44.216 E-.11486
G1 X65.333 Y44.353 E-.05749
G1 X65.169 Y44.606 E-.11477
G1 X64.962 Y44.827 E-.11496
G1 X64.72 Y45.008 E-.11485
G1 X64.665 Y45.036 E-.02354
; WIPE_END
G1 E-.04 F1800
G1 X67.22 Y40.993 Z8.2 F30000
G1 Z7.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X68.294 Y41.511 E.03956
G2 X72.358 Y41.507 I2.028 J-4.471 E.13899
G1 X73.424 Y40.993 E.03927
G1 X73.424 Y44.559 E.11828
G3 X71.452 Y45.076 I-3.395 J-8.93 E.06775
G3 X67.22 Y44.559 I-1.094 J-8.623 E.14289
G1 X67.22 Y41.053 E.11629
G1 X67.612 Y41.617 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X68.131 Y41.868 E.01773
G2 X72.52 Y41.864 I2.19 J-4.829 E.13904
G1 X73.032 Y41.617 E.01744
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.317 E.17009
G1 X67.612 Y41.677 E.07983
; WIPE_START
M204 S10000
G1 X68.131 Y41.868 E-.21036
G1 X68.798 Y42.119 E-.27069
G1 X69.259 Y42.235 E-.18074
G1 X69.515 Y42.276 E-.09822
; WIPE_END
G1 E-.04 F1800
G1 X74.722 Y43.529 Z8.2 F30000
G1 Z7.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X74.758 Y43.184 E.01151
G3 X76.688 Y41.455 I2.066 J.365 E.09265
G1 X76.868 Y41.451 E.00597
G3 X74.726 Y43.588 I-.044 J2.098 E.32527
G1 X75.115 Y43.514 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X75.143 Y43.253 E.00808
G3 X76.713 Y41.846 I1.681 J.297 E.06981
G1 X76.859 Y41.843 E.00449
G3 X75.117 Y43.574 I-.035 J1.706 E.2453
; WIPE_START
M204 S10000
G1 X75.143 Y43.253 E-.12247
G1 X75.217 Y42.96 E-.11473
G1 X75.276 Y42.821 E-.05751
G1 X75.426 Y42.564 E-.11284
G1 X75.626 Y42.33 E-.11689
G1 X75.86 Y42.139 E-.11485
G1 X76.124 Y41.992 E-.11486
G1 X76.138 Y41.987 E-.00586
; WIPE_END
G1 E-.04 F1800
G1 X68.622 Y43.316 Z8.2 F30000
G1 X58.22 Y45.155 Z8.2
G1 Z7.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X59.837 Y45.155 E.05367
G2 X61.424 Y43.569 I-.019 J-1.606 E.08238
G1 X61.424 Y30.537 E.43229
G2 X59.837 Y28.951 I-1.606 J.019 E.08238
G1 X58.22 Y28.951 E.05367
G1 X58.22 Y31.951 E.09952
G1 X57.424 Y31.951 E.0264
G1 X57.424 Y28.155 E.12592
G1 X77.921 Y28.159 E.67994
G3 X79.22 Y29.564 I-.11 J1.404 E.06976
G1 X79.22 Y33.155 E.11911
G1 X82.424 Y33.155 E.10629
G1 X82.424 Y30.155 E.09952
G3 X82.944 Y30.175 I.197 J1.627 E.01736
G3 X83.22 Y30.569 I-.134 J.386 E.01702
G1 X83.22 Y43.537 E.43018
G3 X82.806 Y43.951 I-.402 J.012 E.02174
G1 X82.424 Y43.951 E.01267
G1 X82.424 Y40.951 E.09952
G1 X79.22 Y40.951 E.10629
G1 X79.22 Y44.541 E.1191
G3 X77.81 Y45.951 I-1.401 J.008 E.07356
G1 X57.424 Y45.951 E.67626
G1 X57.424 Y42.155 E.12592
G1 X58.22 Y42.155 E.0264
G1 X58.22 Y45.095 E.09753
G1 X58.612 Y44.763 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.009 J-1.213 E.05802
G1 X61.032 Y30.547 E.39979
G2 X59.827 Y29.343 I-1.213 J.009 E.05802
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X77.95 Y27.768 E.64276
G3 X79.612 Y29.557 I-.142 J1.798 E.08242
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.908 Y29.768 I.392 J7.804 E.02693
G3 X83.612 Y30.558 I-.098 J.796 E.03552
G1 X83.612 Y43.547 E.39911
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.0985
G3 X77.817 Y46.343 I-1.793 J.001 E.08661
M73 P93 R0
G1 X57.032 Y46.343 E.63869
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46245
G1 X60.073 Y44.737 E-.09403
G1 X60.314 Y44.658 E-.09623
G1 X60.533 Y44.532 E-.09614
G1 X60.555 Y44.512 E-.01115
; WIPE_END
G1 E-.04 F1800
G1 X57.822 Y45.358 Z8.2 F30000
G1 Z7.8
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.470633
G1 F14729.502
G1 X57.855 Y45.52 E.00573
G1 X57.935 Y45.536 E.00287
; LINE_WIDTH: 0.4484
G1 F15000
G1 X58.016 Y45.553 E.00272
; LINE_WIDTH: 0.432213
G2 X59.853 Y45.553 I.913 J-71.997 E.05828
G1 X60.042 Y45.547 E.00599
; LINE_WIDTH: 0.473579
G1 F14628.766
G2 X60.528 Y45.494 I-.293 J-4.91 E.01717
G1 X61.67 Y44.8 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F15000
G1 X61.546 Y44.849 E.0041
G1 X61.397 Y44.767 E.00523
G1 X61.018 Y45.148 E.01651
G1 X60.889 Y45.23 E.00471
G1 X60.932 Y45.559 E.01018
G1 X62.019 Y45.559 E.03342
G1 X61.996 Y45.432 E.00395
G3 X62.089 Y45.318 I.451 J.271 E.00453
G1 X61.781 Y44.988 E.01388
G1 X61.701 Y44.852 E.00485
G1 X61.494 Y45.163 F30000
; LINE_WIDTH: 0.38334
G1 F15000
G1 X61.43 Y45.2 E.00204
G1 X61.478 Y45.228 E.00156
G1 X61.469 Y44.347 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.116549
G1 F15000
G1 X61.593 Y44.138 E.00146
G1 X61.627 Y42.635 F30000
; LINE_WIDTH: 0.146449
G1 F15000
G1 X61.758 Y42.444 E.00196
; LINE_WIDTH: 0.112256
G1 X61.827 Y42.348 E.00067
G1 X62.486 Y45.462 F30000
; LINE_WIDTH: 0.108188
G1 F15000
G1 X62.59 Y45.549 E.00072
; LINE_WIDTH: 0.138984
G1 X62.67 Y45.614 E.00081
; LINE_WIDTH: 0.170851
G1 X62.848 Y45.747 E.00232
G1 X62.99 Y45.725 F30000
; LINE_WIDTH: 0.127185
G1 F15000
G3 X62.63 Y45.652 I1.585 J-8.661 E.00252
G1 X64.757 Y45.747 F30000
; LINE_WIDTH: 0.150694
G1 F15000
G1 X64.977 Y45.591 E.00237
; LINE_WIDTH: 0.11236
G1 X65.071 Y45.519 E.00067
G1 X66.48 Y44.534 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.36128
G1 F15000
G1 X66.246 Y45.031 E.01426
G1 X66.122 Y45.211 E.00567
G1 X66.844 Y45.211 E.01873
G1 X66.55 Y44.973 E.00981
G1 X66.48 Y44.708 E.00712
G1 X66.48 Y44.594 E.00296
G1 X66.827 Y41.026 F30000
; LINE_WIDTH: 0.41999
G1 F15000
G1 X66.52 Y40.805 E.01163
G1 X66.347 Y40.547 E.00955
G1 X64.796 Y40.547 E.04764
; LINE_WIDTH: 0.44006
G1 X64.489 Y40.567 E.00998
; LINE_WIDTH: 0.492233
G1 F14021.408
G3 X63.106 Y40.589 I-1.129 J-27.537 E.05064
; LINE_WIDTH: 0.483028
G1 F14314.684
G1 X62.84 Y40.556 E.00963
; LINE_WIDTH: 0.421047
G1 F15000
G1 X62.573 Y40.522 E.00827
G1 X62.487 Y40.416 E.00423
G1 X62.178 Y39.443 E.03145
G1 X62.058 Y39.496 E.00405
G1 X61.816 Y39.349 E.00872
G1 X61.816 Y41.883 E.07808
G1 X61.931 Y41.939 E.00394
G1 X62.089 Y41.758 E.00741
G1 X62.569 Y41.404 E.01837
; LINE_WIDTH: 0.441003
G1 X62.88 Y41.25 E.01126
; LINE_WIDTH: 0.492284
G1 F14019.83
G1 X63.191 Y41.096 E.01271
G3 X64.127 Y41.038 I.646 J2.854 E.03447
; LINE_WIDTH: 0.4802
G1 F14407.246
G1 X64.42 Y41.131 E.01098
; LINE_WIDTH: 0.422699
G1 F15000
G3 X65.798 Y42.032 I-.657 J2.507 E.05185
G1 X66.108 Y42.557 E.01884
; LINE_WIDTH: 0.4442
G1 X66.207 Y42.786 E.00818
; LINE_WIDTH: 0.49616
G1 F13899.945
G1 X66.307 Y43.015 E.00923
G3 X66.329 Y43.908 I-3.248 J.527 E.03309
; LINE_WIDTH: 0.476855
G1 F14518.305
G1 X66.21 Y44.225 E.01199
; LINE_WIDTH: 0.421129
G1 F15000
G3 X65.909 Y44.918 I-3.897 J-1.281 E.02332
G1 X65.569 Y45.326 E.01636
G1 X65.478 Y45.407 E.00377
G1 X65.547 Y45.499 E.00355
G1 X65.537 Y45.559 E.00186
G1 X68.025 Y45.559 E.07668
G1 X67.878 Y45.317 E.00872
G1 X67.931 Y45.196 E.00406
G1 X66.959 Y44.887 E.03145
G1 X66.852 Y44.801 E.00423
; LINE_WIDTH: 0.438945
G1 X66.821 Y44.38 E.01362
; LINE_WIDTH: 0.487566
G1 F14168.6
G3 X66.789 Y42.898 I18.141 J-1.126 E.05372
; LINE_WIDTH: 0.476975
G1 F14514.289
G1 X66.808 Y42.629 E.00954
; LINE_WIDTH: 0.42331
G1 F15000
G1 X66.827 Y42.36 E.00836
G1 X66.827 Y41.086 E.03949
G1 X66.115 Y40.982 F30000
; LINE_WIDTH: 0.537983
G1 F12725.651
G1 X65.213 Y40.982 E.03639
G1 X65.734 Y41.334 E.02534
G1 X66.092 Y41.701 E.0207
G1 X66.391 Y42.176 E.02264
G1 X66.391 Y41.26 E.03697
G1 X66.149 Y41.032 E.01341
G1 X62.837 Y40.895 F30000
; LINE_WIDTH: 0.36089
G1 F15000
G3 X62.401 Y40.824 I-.106 J-.732 E.01163
G1 X62.163 Y40.53 E.0098
G1 X62.163 Y41.248 E.01861
G1 X62.619 Y40.979 E.01371
G1 X62.781 Y40.916 E.00451
G1 X62.198 Y38.802 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.548869
G1 F12451.856
G1 X61.89 Y38.575 E.01579
G1 X61.877 Y38.412 E.00673
; LINE_WIDTH: 0.528883
G1 F12963.967
G1 X61.864 Y38.249 E.00647
; LINE_WIDTH: 0.495082
G1 F13933.077
G1 X61.843 Y37.907 E.01263
; LINE_WIDTH: 0.446822
G1 F15000
G1 X61.822 Y37.219 E.02266
G1 X61.843 Y36.207 E.03331
; LINE_WIDTH: 0.493999
G1 F13966.508
G1 X61.863 Y35.866 E.01256
; LINE_WIDTH: 0.528118
G1 F12984.407
G1 X61.877 Y35.694 E.00683
; LINE_WIDTH: 0.55496
G1 F12303.743
G1 X61.89 Y35.531 E.00682
; LINE_WIDTH: 0.54719
G1 F12493.307
G1 X62.198 Y35.303 E.01573
G1 X62.829 Y33.212 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.35867
G1 F15000
G1 X62.382 Y32.998 E.01275
G1 X62.162 Y32.835 E.00706
G1 X62.162 Y33.579 E.01915
G1 X62.399 Y33.284 E.00973
G1 X62.667 Y33.212 E.00713
G1 X62.769 Y33.212 E.00264
G1 X66.349 Y33.559 F30000
; LINE_WIDTH: 0.41999
G1 F15000
G1 X66.575 Y33.248 E.01183
G1 X66.827 Y33.08 E.0093
G1 X66.827 Y31.362 E.05278
; LINE_WIDTH: 0.436988
G1 X66.81 Y30.916 E.01433
; LINE_WIDTH: 0.482778
G1 F14322.822
G3 X66.789 Y29.898 I16.336 J-.846 E.03651
; LINE_WIDTH: 0.476975
G1 F14514.289
G1 X66.808 Y29.648 E.00887
; LINE_WIDTH: 0.420832
G1 F15000
G3 X66.851 Y29.306 I.971 J-.052 E.01066
G1 X66.959 Y29.218 E.00428
G1 X67.932 Y28.909 E.03143
G1 X67.879 Y28.789 E.00404
G1 X68.024 Y28.549 E.00865
G1 X65.534 Y28.549 E.07667
G1 X65.54 Y28.615 E.00204
G1 X65.47 Y28.708 E.00359
G1 X65.798 Y29.032 E.01422
G1 X66.108 Y29.557 E.01875
; LINE_WIDTH: 0.4442
G1 X66.207 Y29.786 E.00818
; LINE_WIDTH: 0.496159
G1 F13899.948
G1 X66.307 Y30.015 E.00923
G3 X66.329 Y30.908 I-3.248 J.527 E.03309
; LINE_WIDTH: 0.476855
G1 F14518.305
G1 X66.26 Y31.12 E.00789
; LINE_WIDTH: 0.421908
G1 F15000
G1 X66.19 Y31.332 E.00689
G1 X65.931 Y31.883 E.01881
G1 X65.537 Y32.354 E.01897
G3 X64.921 Y32.791 I-1.524 J-1.497 E.02345
; LINE_WIDTH: 0.438803
G1 X64.637 Y32.909 E.00992
; LINE_WIDTH: 0.489817
G1 F14097.216
G1 X64.353 Y33.028 E.0112
G3 X63.41 Y33.058 I-.564 J-2.919 E.03452
; LINE_WIDTH: 0.48545
G1 F14236.324
G1 X63.116 Y32.944 E.01136
; LINE_WIDTH: 0.421196
G1 F15000
G3 X62.589 Y32.721 I1.376 J-3.984 E.01765
G1 X62.096 Y32.353 E.01895
G1 X61.93 Y32.167 E.00769
G1 X61.816 Y32.223 E.00393
G1 X61.816 Y34.758 E.07814
G1 X62.058 Y34.611 E.00872
G1 X62.178 Y34.664 E.00404
G1 X62.487 Y33.69 E.03149
G1 X62.6 Y33.571 E.00507
; LINE_WIDTH: 0.44181
G1 X62.977 Y33.543 E.01228
; LINE_WIDTH: 0.491758
G1 F14036.257
G3 X64.436 Y33.521 I1.026 J19.723 E.05339
; LINE_WIDTH: 0.476428
G1 F14532.621
G1 X64.743 Y33.54 E.01087
; LINE_WIDTH: 0.423733
G1 F15000
G1 X65.05 Y33.559 E.00954
G1 X66.289 Y33.559 E.03843
G1 X66.393 Y32.847 F30000
; LINE_WIDTH: 0.537098
G1 F12748.459
G1 X66.393 Y31.923 E.0372
G1 X66.252 Y32.186 E.01198
G3 X65.226 Y33.122 I-2.718 J-1.949 E.05634
G1 X66.116 Y33.122 E.03584
G1 X66.343 Y32.88 E.01333
G1 X66.478 Y29.553 F30000
; LINE_WIDTH: 0.36422
G1 F15000
G3 X66.546 Y29.137 I.755 J-.091 E.01119
G1 X66.838 Y28.898 E.00987
G1 X66.124 Y28.898 E.01869
G1 X66.408 Y29.379 E.01463
G1 X66.456 Y29.497 E.00334
G1 X65.071 Y28.586 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.11229
G1 F15000
G1 X64.976 Y28.515 E.00067
; LINE_WIDTH: 0.150562
G1 X64.757 Y28.358 E.00236
G1 X62.99 Y28.38 F30000
; LINE_WIDTH: 0.128874
G1 F15000
G2 X62.63 Y28.454 I1.46 J8.022 E.00258
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.170432
G1 F15000
G1 X62.848 Y28.358 E.00233
G1 X62.669 Y28.493 F30000
; LINE_WIDTH: 0.138835
G1 F15000
G1 X62.578 Y28.568 E.00092
; LINE_WIDTH: 0.112322
G1 X62.487 Y28.643 E.00067
G1 X61.673 Y29.302 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F15000
G1 X61.803 Y29.089 E.00768
G1 X62.093 Y28.783 E.01296
G1 X62.002 Y28.666 E.00458
G1 X62.023 Y28.548 E.00368
G1 X60.932 Y28.548 E.03355
G1 X60.887 Y28.885 E.01046
G1 X61.206 Y29.126 E.01228
G1 X61.381 Y29.34 E.0085
G1 X61.571 Y29.248 E.0065
G1 X61.62 Y29.274 E.00169
G1 X61.466 Y29.753 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.115099
G1 F15000
G3 X61.559 Y29.936 I-.413 J.325 E.00121
G1 X61.564 Y30.003 E.0004
G1 X61.627 Y31.471 F30000
; LINE_WIDTH: 0.146482
G1 F15000
G1 X61.758 Y31.662 E.00196
; LINE_WIDTH: 0.112279
G1 X61.827 Y31.758 E.00067
G1 X60.528 Y28.612 F30000
; LINE_WIDTH: 0.473587
G1 F14628.468
G2 X60.042 Y28.558 I-.778 J4.848 E.01717
; LINE_WIDTH: 0.432212
G1 F15000
G1 X59.853 Y28.553 E.00599
G2 X58.016 Y28.553 I-.924 J71.999 E.05828
; LINE_WIDTH: 0.448395
G1 X57.935 Y28.57 E.00272
; LINE_WIDTH: 0.470635
G1 F14729.449
G1 X57.855 Y28.586 E.00287
G1 X57.822 Y28.747 E.00573
; LINE_WIDTH: 0.43172
G1 F15000
G1 X57.822 Y31.747 E.09505
; WIPE_START
G1 X57.822 Y29.747 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X64.723 Y33.007 Z8.2 F30000
G1 X66.65 Y33.917 Z8.2
G1 Z7.8
G1 E.8 F1800
; LINE_WIDTH: 0.114496
G1 F15000
G1 X66.764 Y33.747 E.00119
G1 X67.016 Y33.494 F30000
; LINE_WIDTH: 0.11418
G1 F15000
G1 X67.188 Y33.38 E.0012
; WIPE_START
G1 X67.016 Y33.494 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.572 Y28.929 Z8.2 F30000
G1 Z7.8
G1 E.8 F1800
; LINE_WIDTH: 0.54944
G1 F12437.821
G1 X68.799 Y28.621 E.01581
G1 X68.962 Y28.608 E.00675
; LINE_WIDTH: 0.528838
G1 F12965.151
G1 X69.125 Y28.595 E.00647
; LINE_WIDTH: 0.495061
G1 F13933.722
G1 X69.467 Y28.574 E.01262
; LINE_WIDTH: 0.446821
G1 F15000
G1 X70.156 Y28.554 E.02266
G1 X71.167 Y28.574 E.03331
; LINE_WIDTH: 0.493999
G1 F13966.508
G1 X71.509 Y28.594 E.01256
; LINE_WIDTH: 0.528119
G1 F12984.364
G1 X71.681 Y28.608 E.00683
; LINE_WIDTH: 0.554964
G1 F12303.629
G1 X71.844 Y28.621 E.00682
; LINE_WIDTH: 0.547221
G1 F12492.545
G1 X72.071 Y28.929 E.01574
G1 X75.487 Y28.643 F30000
; LINE_WIDTH: 0.112322
G1 F15000
G1 X75.578 Y28.568 E.00067
; LINE_WIDTH: 0.138835
G1 X75.669 Y28.493 E.00092
; LINE_WIDTH: 0.170432
G1 X75.848 Y28.358 E.00233
G1 X75.99 Y28.38 F30000
; LINE_WIDTH: 0.128875
G1 F15000
G2 X75.63 Y28.454 I1.461 J8.03 E.00258
G1 X77.66 Y28.375 F30000
; LINE_WIDTH: 0.182782
G1 F15000
G3 X78.551 Y28.608 I-4.848 J20.317 E.0105
G1 X78.277 Y28.595 F30000
; LINE_WIDTH: 0.335439
G1 F15000
G3 X78.733 Y29.027 I-.791 J1.295 E.01509
G1 X78.744 Y29.042 E.00044
; LINE_WIDTH: 0.299805
G3 X78.851 Y29.231 I-2.646 J1.619 E.00455
G1 X78.853 Y29.235 E.00008
; LINE_WIDTH: 0.24938
G3 X78.912 Y29.384 I-2.72 J1.168 E.0027
; LINE_WIDTH: 0.197163
G1 X79.01 Y29.718 E.00437
G1 X78.994 Y29.721 F30000
; LINE_WIDTH: 0.114844
G1 F15000
G2 X78.825 Y28.908 I-19.8 J3.686 E.00487
G1 X78.277 Y28.595 F30000
; LINE_WIDTH: 0.293147
G1 F15000
G2 X78.139 Y28.523 I-1.038 J1.803 E.00316
; LINE_WIDTH: 0.260985
G1 X78.064 Y28.49 E.00146
; LINE_WIDTH: 0.236081
G1 X77.704 Y28.359 E.00603
G1 X78.994 Y31.386 F30000
; LINE_WIDTH: 0.112266
G1 F15000
G3 X78.93 Y31.714 I-8.044 J-1.401 E.00188
G1 X78.907 Y31.659 F30000
; LINE_WIDTH: 0.16502
G1 F15000
G1 X79.016 Y31.507 E.00186
G1 X78.907 Y31.659 F30000
; LINE_WIDTH: 0.138879
G1 F15000
G1 X78.846 Y31.738 E.00078
; LINE_WIDTH: 0.108344
G1 X78.759 Y31.847 E.00074
; WIPE_START
G1 X78.846 Y31.738 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X82.822 Y33.358 Z8.2 F30000
G1 Z7.8
G1 E.8 F1800
; LINE_WIDTH: 0.430341
G1 F15000
G1 X82.82 Y30.554 E.08854
G1 X82.982 Y30.449 E.00609
; WIPE_START
G1 X82.82 Y30.554 E-.07328
G1 X82.821 Y32.361 E-.68672
; WIPE_END
G1 E-.04 F1800
G1 X75.305 Y33.689 Z8.2 F30000
G1 X73.995 Y33.92 Z8.2
G1 Z7.8
G1 E.8 F1800
; LINE_WIDTH: 0.120392
G1 F15000
G1 X73.91 Y33.791 E.00098
G1 X73.808 Y33.747 E.0007
G1 X73.627 Y33.495 F30000
; LINE_WIDTH: 0.114285
G1 F15000
G1 X73.456 Y33.38 E.0012
; WIPE_START
G1 X73.627 Y33.495 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X73.995 Y40.185 Z8.2 F30000
G1 Z7.8
G1 E.8 F1800
; LINE_WIDTH: 0.120326
G1 F15000
G1 X73.91 Y40.315 E.00098
G1 X73.812 Y40.358 E.00068
G1 X73.627 Y40.611 F30000
; LINE_WIDTH: 0.114206
G1 F15000
G1 X73.456 Y40.725 E.0012
G1 X74.163 Y44.535 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.36099
G1 F15000
G1 X74.149 Y44.831 E.00767
G1 X74.093 Y44.973 E.00396
G1 X73.799 Y45.211 E.0098
G1 X74.517 Y45.211 E.01861
G1 X74.234 Y44.727 E.01454
G1 X74.184 Y44.592 E.00373
G1 X74.508 Y40.985 F30000
; LINE_WIDTH: 0.540214
G1 F12668.583
G1 X74.343 Y41.195 E.01081
G1 X74.253 Y41.259 E.00448
G1 X74.253 Y42.181 E.03739
G1 X74.464 Y41.813 E.0172
G3 X75.424 Y40.984 I2.576 J2.015 E.05173
G2 X74.568 Y40.985 I-.389 J62.281 E.03469
G1 X74.121 Y40.711 F30000
; LINE_WIDTH: 0.41999
G1 F15000
G1 X74.095 Y40.825 E.0036
G1 X73.816 Y41.025 E.01056
G1 X73.816 Y42.62 E.04901
; LINE_WIDTH: 0.436888
G1 X73.833 Y43.07 E.01447
; LINE_WIDTH: 0.470683
G1 F14727.799
G1 X73.85 Y43.521 E.01571
; LINE_WIDTH: 0.508825
G1 F13522.07
G1 X73.871 Y44.228 E.02687
; LINE_WIDTH: 0.511724
G1 F13438.471
G1 X73.851 Y44.403 E.0067
; LINE_WIDTH: 0.47503
G1 F14579.62
G1 X73.831 Y44.577 E.00618
; LINE_WIDTH: 0.420644
G1 F15000
G1 X73.811 Y44.751 E.0054
G1 X73.684 Y44.887 E.00572
G1 X72.711 Y45.197 E.03143
G1 X72.764 Y45.317 E.00403
G1 X72.617 Y45.559 E.00871
G1 X75.019 Y45.559 E.07395
M73 P94 R0
G1 X74.996 Y45.432 E.00395
G1 X75.089 Y45.318 E.00453
G1 X74.781 Y44.988 E.01391
; LINE_WIDTH: 0.44161
G1 X74.58 Y44.615 E.01374
; LINE_WIDTH: 0.491221
G1 F14053.076
G1 X74.38 Y44.243 E.01545
G1 X74.294 Y43.589 E.02408
G1 X74.336 Y43.088 E.01836
; LINE_WIDTH: 0.470683
G1 F14727.799
G1 X74.413 Y42.879 E.00777
; LINE_WIDTH: 0.422128
G1 F15000
G1 X74.49 Y42.67 E.00689
G1 X74.773 Y42.131 E.01882
G1 X75.089 Y41.758 E.01511
G1 X75.432 Y41.481 E.01363
; LINE_WIDTH: 0.441003
G1 X75.812 Y41.288 E.0138
; LINE_WIDTH: 0.491753
G1 F14036.411
G1 X76.191 Y41.096 E.01556
G3 X77.127 Y41.038 I.646 J2.854 E.03443
; LINE_WIDTH: 0.4802
G1 F14407.246
G1 X77.42 Y41.131 E.01098
; LINE_WIDTH: 0.420301
G1 F15000
G3 X78.146 Y41.439 I-.628 J2.491 E.02435
G1 X78.64 Y41.856 E.01987
G1 X78.739 Y41.781 E.00384
G1 X78.827 Y41.797 E.00275
G1 X78.827 Y40.747 E.03227
G1 X78.843 Y40.672 E.00235
G1 X79.016 Y40.559 E.00637
G1 X82.214 Y40.559 E.09833
G1 X82.302 Y40.384 E.006
G1 X82.827 Y40.355 E.0162
G1 X82.827 Y33.75 E.20311
G1 X82.303 Y33.721 E.01617
G1 X82.199 Y33.547 E.00623
G1 X79.016 Y33.547 E.09789
G1 X78.843 Y33.433 E.00637
G3 X78.827 Y32.324 I20.735 J-.844 E.03413
G3 X78.624 Y32.247 I-.051 J-.173 E.00718
G1 X78.301 Y32.561 E.01385
G1 X77.851 Y32.815 E.01589
; LINE_WIDTH: 0.438803
G1 X77.602 Y32.922 E.00873
; LINE_WIDTH: 0.490222
G1 F14084.441
G1 X77.353 Y33.028 E.00987
G3 X76.41 Y33.058 I-.565 J-2.918 E.03455
; LINE_WIDTH: 0.48545
G1 F14236.324
G1 X76.017 Y32.9 E.01526
; LINE_WIDTH: 0.425901
G1 F15000
G1 X75.625 Y32.741 E.0132
G1 X75.096 Y32.353 E.02047
G1 X74.781 Y31.988 E.01506
; LINE_WIDTH: 0.44161
G1 X74.58 Y31.615 E.01374
; LINE_WIDTH: 0.49122
G1 F14053.088
G1 X74.38 Y31.243 E.01545
G1 X74.294 Y30.589 E.02408
G1 X74.336 Y30.088 E.01836
; LINE_WIDTH: 0.470683
G1 F14727.799
G1 X74.437 Y29.832 E.0096
; LINE_WIDTH: 0.420837
G1 F15000
G3 X74.773 Y29.131 I3.426 J1.208 E.024
G1 X75.093 Y28.783 E.01457
G1 X75.002 Y28.666 E.00456
G1 X75.023 Y28.551 E.00362
G1 X72.619 Y28.55 E.07405
G1 X72.764 Y28.79 E.00864
G1 X72.711 Y28.91 E.00402
G1 X73.684 Y29.218 E.03144
G1 X73.792 Y29.306 E.00428
; LINE_WIDTH: 0.436888
G1 X73.821 Y29.665 E.01155
; LINE_WIDTH: 0.480546
G1 F14395.866
G3 X73.849 Y30.559 I-5.497 J.622 E.03194
; LINE_WIDTH: 0.508415
G1 F13533.98
G1 X73.871 Y31.228 E.0254
; LINE_WIDTH: 0.511724
G1 F13438.471
G1 X73.852 Y31.399 E.00654
; LINE_WIDTH: 0.47503
G1 F14579.62
G1 X73.834 Y31.569 E.00603
; LINE_WIDTH: 0.420803
G1 F15000
G1 X73.816 Y31.739 E.00527
G1 X73.816 Y33.081 E.0413
G1 X74.113 Y33.311 E.01158
G1 X74.122 Y33.395 E.00262
G3 X74.299 Y33.559 I-.12 J.307 E.00759
G1 X75.946 Y33.559 E.05073
; LINE_WIDTH: 0.44022
G1 X76.191 Y33.539 E.00795
; LINE_WIDTH: 0.48068
G1 F14391.448
G1 X76.435 Y33.518 E.00876
; LINE_WIDTH: 0.505925
G1 F13606.764
G1 X77.331 Y33.513 E.03378
; LINE_WIDTH: 0.488203
G1 F14148.322
G1 X77.654 Y33.536 E.01174
; LINE_WIDTH: 0.42096
G1 F15000
G1 X77.976 Y33.559 E.00997
G1 X78.119 Y33.624 E.00482
G3 X78.731 Y35.859 I-10.733 J4.143 E.07152
G3 X78.532 Y39.229 I-8.758 J1.174 E.10464
G1 X78.156 Y40.416 E.03835
G1 X78.071 Y40.522 E.0042
; LINE_WIDTH: 0.44006
G1 X77.626 Y40.554 E.01443
; LINE_WIDTH: 0.491145
G1 F14055.449
G3 X76.106 Y40.589 I-1.226 J-20.464 E.05554
; LINE_WIDTH: 0.483028
G1 F14314.684
G1 X75.851 Y40.568 E.00916
; LINE_WIDTH: 0.423078
G1 F15000
G1 X75.597 Y40.547 E.00791
G1 X74.299 Y40.547 E.04022
G1 X74.175 Y40.685 E.00572
G1 X78.323 Y40.959 F30000
; LINE_WIDTH: 0.65257
G1 F10333.799
G1 X78.349 Y40.896 E.00339
; LINE_WIDTH: 0.60667
G1 F11175.167
G1 X78.376 Y40.833 E.00314
; LINE_WIDTH: 0.56077
G1 F12165.686
G1 X78.403 Y40.771 E.00288
; LINE_WIDTH: 0.51487
G1 F13348.872
G1 X78.429 Y40.708 E.00263
; LINE_WIDTH: 0.46897
G1 F14786.996
G1 X78.456 Y40.645 E.00237
; LINE_WIDTH: 0.42307
G1 F15000
G1 X78.483 Y40.582 E.00211
G1 X78.744 Y39.81 F30000
; LINE_WIDTH: 0.418907
G1 F15000
G1 X78.506 Y40.527 E.02314
G1 X79.016 Y40.182 E.01887
G1 X82.036 Y40.182 E.09253
G1 X82.1 Y40.066 E.00406
G1 X82.45 Y39.978 E.01106
G1 X82.45 Y34.128 E.17925
G1 X82.101 Y34.04 E.01103
G1 X82.037 Y33.924 E.00406
G1 X79.016 Y33.924 E.09256
G1 X78.521 Y33.617 E.01785
G3 X79.101 Y35.784 I-11.438 J4.222 E.06883
G3 X78.762 Y39.753 I-8.638 J1.262 E.12312
G1 X79.142 Y39.805 F30000
; LINE_WIDTH: 0.41999
G1 F15000
G1 X81.867 Y39.805 E.08374
G1 X81.899 Y39.747 E.00203
G1 X82.073 Y39.696 E.00558
G1 X82.073 Y34.409 E.16246
G1 X81.9 Y34.359 E.00556
G1 X81.868 Y34.301 E.00203
G1 X79.142 Y34.301 E.08377
G1 X79.272 Y34.731 E.0138
G1 X79.47 Y35.709 E.03067
G3 X79.159 Y39.747 I-8.991 J1.338 E.1255
G1 X80.666 Y37.178 F30000
; LINE_WIDTH: 0.36372
G1 F15000
G1 X80.633 Y38.005 E.02162
; LINE_WIDTH: 0.393194
G1 X80.56 Y38.681 E.01941
G1 X80.95 Y38.681 E.01111
G1 X80.965 Y38.015 E.01902
; LINE_WIDTH: 0.373595
G2 X80.951 Y35.423 I-115.597 J-.685 E.06983
G1 X80.557 Y35.423 E.01061
G3 X80.664 Y37.118 I-10.892 J1.539 E.04581
G1 X80.107 Y35.055 F30000
; LINE_WIDTH: 0.41999
G1 F15000
G3 X80.118 Y39.05 I-9.394 J2.022 E.12366
G1 X81.319 Y39.05 E.03691
G1 X81.319 Y35.055 E.12276
G1 X80.167 Y35.055 E.03539
G1 X79.646 Y34.678 F30000
G1 F15000
G1 X79.84 Y35.634 E.02998
G3 X79.647 Y39.428 I-9.85 J1.401 E.11742
G1 X81.696 Y39.428 E.06296
G1 X81.696 Y34.678 E.14593
G1 X79.706 Y34.678 E.06114
G1 X77.769 Y33.211 F30000
; LINE_WIDTH: 0.370275
G1 F15000
G1 X78.159 Y33.243 E.01043
G1 X78.387 Y33.39 E.00724
G1 X78.506 Y33.579 E.00595
G1 X78.48 Y32.859 E.01921
G1 X78.035 Y33.119 E.01375
G1 X77.826 Y33.192 E.0059
G1 X74.509 Y33.119 F30000
; LINE_WIDTH: 0.54015
G1 F12670.203
G2 X75.413 Y33.121 I.829 J-120.936 E.03663
G1 X74.835 Y32.704 E.0289
G1 X74.468 Y32.299 E.02214
G1 X74.253 Y31.952 E.01657
G1 X74.253 Y32.847 E.03628
G1 X74.447 Y33.021 E.01055
G1 X74.477 Y33.068 E.00228
G1 X74.164 Y29.55 F30000
; LINE_WIDTH: 0.36292
G1 F15000
G1 X74.514 Y28.899 E.01928
G1 X73.805 Y28.899 E.01849
G1 X74.096 Y29.137 E.00981
G1 X74.155 Y29.491 E.00936
; WIPE_START
G1 X74.096 Y29.137 E-.13647
G1 X73.805 Y28.899 E-.14291
G1 X74.514 Y28.899 E-.26952
G1 X74.251 Y29.388 E-.2111
; WIPE_END
G1 E-.04 F1800
G1 X69.856 Y35.628 Z8.2 F30000
G1 X66.646 Y40.186 Z8.2
G1 Z7.8
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.115209
G1 F15000
G1 X66.762 Y40.358 E.00123
G1 X67.016 Y40.612 F30000
; LINE_WIDTH: 0.114226
G1 F15000
G1 X67.188 Y40.726 E.0012
; WIPE_START
G1 X67.016 Y40.612 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.572 Y45.177 Z8.2 F30000
G1 Z7.8
G1 E.8 F1800
; LINE_WIDTH: 0.549865
G1 F12427.401
G1 X68.799 Y45.485 E.01582
G1 X68.962 Y45.498 E.00675
; LINE_WIDTH: 0.528884
G1 F12963.925
G1 X69.125 Y45.511 E.00647
; LINE_WIDTH: 0.495105
G1 F13932.376
G1 X69.467 Y45.531 E.01263
; LINE_WIDTH: 0.446826
G1 F15000
G1 X70.156 Y45.552 E.02267
G1 X71.167 Y45.532 E.03331
; LINE_WIDTH: 0.493986
G1 F13966.91
G1 X71.509 Y45.512 E.01257
; LINE_WIDTH: 0.528116
G1 F12984.461
G1 X71.681 Y45.498 E.00683
; LINE_WIDTH: 0.554969
G1 F12303.507
G1 X71.844 Y45.485 E.00682
; LINE_WIDTH: 0.54791
G1 F12475.492
G1 X72.071 Y45.177 E.01575
G1 X75.486 Y45.462 F30000
; LINE_WIDTH: 0.108188
G1 F15000
G1 X75.59 Y45.549 E.00072
; LINE_WIDTH: 0.138984
G1 X75.67 Y45.614 E.00081
; LINE_WIDTH: 0.170851
G1 X75.848 Y45.747 E.00232
G1 X75.99 Y45.725 F30000
; LINE_WIDTH: 0.127185
G1 F15000
G3 X75.63 Y45.652 I1.587 J-8.671 E.00252
G1 X77.66 Y45.731 F30000
; LINE_WIDTH: 0.183547
G1 F15000
G2 X78.552 Y45.497 I-5.151 J-21.413 E.01057
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.33507
G1 F15000
G2 X78.733 Y45.079 I-.788 J-1.292 E.01507
G1 X78.751 Y45.052 E.00077
; LINE_WIDTH: 0.297168
G2 X78.852 Y44.871 I-1.962 J-1.211 E.00431
G1 X78.857 Y44.859 E.00026
; LINE_WIDTH: 0.246846
G2 X78.914 Y44.717 I-1.864 J-.818 E.00254
; LINE_WIDTH: 0.197133
G1 X79.009 Y44.389 E.0043
G1 X78.994 Y44.386 F30000
; LINE_WIDTH: 0.112348
G1 F15000
G3 X78.825 Y45.198 I-18.556 J-3.43 E.00469
G1 X78.277 Y45.511 F30000
; LINE_WIDTH: 0.293039
G1 F15000
G3 X78.139 Y45.583 I-1.009 J-1.744 E.00317
; LINE_WIDTH: 0.260963
G1 X78.064 Y45.616 E.00146
; LINE_WIDTH: 0.235898
G1 X77.705 Y45.747 E.00602
G1 X78.994 Y42.721 F30000
; LINE_WIDTH: 0.114544
G1 F15000
G2 X78.929 Y42.391 I-7.776 J1.362 E.00196
G1 X78.907 Y42.446 F30000
; LINE_WIDTH: 0.165095
G1 F15000
G1 X79.016 Y42.599 E.00187
G1 X78.907 Y42.446 F30000
; LINE_WIDTH: 0.138817
G1 F15000
G1 X78.834 Y42.353 E.00092
; LINE_WIDTH: 0.112341
G1 X78.76 Y42.261 E.00067
; WIPE_START
G1 X78.834 Y42.353 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X82.82 Y43.552 Z8.2 F30000
G1 Z7.8
G1 E.8 F1800
; LINE_WIDTH: 0.409131
G1 F15000
G1 X82.899 Y43.609 E.0029
; LINE_WIDTH: 0.370292
G1 X82.977 Y43.666 E.00259
G1 X82.82 Y43.552 F30000
; LINE_WIDTH: 0.431707
G1 F15000
G1 X82.822 Y40.747 E.08884
; WIPE_START
G1 X82.82 Y42.747 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X75.189 Y42.629 Z8.2 F30000
G1 X57.822 Y42.358 Z8.2
G1 Z7.8
G1 E.8 F1800
; LINE_WIDTH: 0.43172
G1 F15000
G1 X57.822 Y45.358 E.09505
; CHANGE_LAYER
; Z_HEIGHT: 8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X57.822 Y43.358 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 40/40
; update layer progress
M73 L40
M991 S0 P39 ;notify layer change
G17
G3 Z8.2 I1.217 J0 P1  F30000
;========Date 20250206========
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
; OBJECT_ID: 249
G1 X70.995 Y41.203
G1 Z8
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X70.837 Y41.225 E.00489
G3 X70.149 Y32.846 I-.517 J-4.175 E.41679
G1 X70.376 Y32.843 E.00699
G3 X71.289 Y41.144 I-.057 J4.207 E.37431
G1 X71.054 Y41.191 E.00738
; WIPE_START
M204 S10000
G1 X70.837 Y41.225 E-.08327
G1 X70.379 Y41.263 E-.17461
G1 X69.92 Y41.244 E-.17478
G1 X69.465 Y41.175 E-.17469
G1 X69.077 Y41.072 E-.15264
; WIPE_END
G1 E-.04 F1800
G1 X68.09 Y33.503 Z8.4 F30000
G1 X67.612 Y29.83 Z8.4
G1 Z8
G1 E.8 F1800
G1 F12000
M204 S5000
G3 X70.167 Y29.344 I2.813 J7.836 E.08027
G3 X73.032 Y29.83 I.131 J7.915 E.08977
G1 X73.032 Y32.488 E.08168
G2 X71.845 Y31.987 I-3.665 J7.022 E.03963
G2 X67.612 Y32.488 I-1.518 J5.307 E.13448
G1 X67.612 Y29.89 E.07984
; WIPE_START
M204 S10000
G1 X68.34 Y29.602 E-.29785
G1 X68.942 Y29.467 E-.23412
G1 X69.536 Y29.384 E-.22803
; WIPE_END
G1 E-.04 F1800
G1 X65.122 Y31.656 Z8.4 F30000
G1 Z8
G1 E.8 F1800
G1 F12000
M204 S5000
G1 X64.958 Y31.823 E.00719
G3 X63.708 Y28.846 I-1.137 J-1.273 E.1995
G1 X63.859 Y28.843 E.00465
G3 X65.164 Y31.603 I-.038 J1.706 E.11611
G1 X65.16 Y31.609 E.00024
; WIPE_START
M204 S10000
G1 X64.958 Y31.823 E-.1116
G1 X64.72 Y32.008 E-.11474
G1 X64.45 Y32.143 E-.11478
G1 X64.16 Y32.229 E-.11497
G1 X63.859 Y32.263 E-.11483
G1 X63.708 Y32.259 E-.05754
G1 X63.41 Y32.213 E-.11481
G1 X63.368 Y32.198 E-.01674
; WIPE_END
G1 E-.04 F1800
G1 X63.099 Y39.763 Z8.4 F30000
G1 Z8
G1 E.8 F1800
G1 F12000
M204 S5000
G3 X63.099 Y34.343 I7.316 J-2.71 E.17009
G1 X65.757 Y34.343 E.08168
G2 X65.256 Y35.53 I7.01 J3.661 E.03963
G2 X65.757 Y39.763 I5.307 J1.518 E.13448
G1 X63.159 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X62.87 Y39.034 E-.29786
G1 X62.736 Y38.432 E-.23427
G1 X62.652 Y37.839 E-.22787
; WIPE_END
G1 E-.04 F1800
G1 X65.52 Y43.409 Z8.4 F30000
G1 Z8
G1 E.8 F1800
G1 F12000
M204 S5000
G1 X65.527 Y43.628 E.00675
G3 X63.708 Y41.846 I-1.705 J-.079 E.24124
G1 X63.859 Y41.843 E.00465
G3 X65.514 Y43.327 I-.038 J1.706 E.07436
G1 X65.516 Y43.349 E.00068
; WIPE_START
M204 S10000
G1 X65.527 Y43.628 E-.10623
G1 X65.49 Y43.928 E-.1148
G1 X65.398 Y44.216 E-.11481
G1 X65.257 Y44.483 E-.11487
G1 X65.169 Y44.606 E-.05753
G1 X64.962 Y44.827 E-.11487
G1 X64.72 Y45.008 E-.11491
G1 X64.668 Y45.034 E-.02198
; WIPE_END
G1 E-.04 F1800
G1 X67.612 Y41.617 Z8.4 F30000
G1 Z8
G1 E.8 F1800
G1 F12000
M204 S5000
G1 X68.131 Y41.868 E.01772
G2 X72.515 Y41.867 I2.19 J-4.83 E.13886
G1 X73.032 Y41.617 E.01763
G1 X73.032 Y44.276 E.08168
G3 X67.612 Y44.276 I-2.71 J-7.316 E.17009
G1 X67.612 Y41.677 E.07983
; WIPE_START
M204 S10000
G1 X68.131 Y41.868 E-.21029
G1 X68.798 Y42.119 E-.27082
G1 X69.259 Y42.235 E-.18068
G1 X69.515 Y42.27 E-.09822
; WIPE_END
G1 E-.04 F1800
G1 X75.115 Y43.511 Z8.4 F30000
G1 Z8
G1 E.8 F1800
G1 F12000
M204 S5000
G1 X75.141 Y43.252 E.00798
G3 X76.708 Y41.846 I1.681 J.297 E.06972
G1 X76.859 Y41.843 E.00465
G3 X75.115 Y43.571 I-.038 J1.706 E.24534
; WIPE_START
M204 S10000
G1 X75.141 Y43.252 E-.12134
G1 X75.217 Y42.96 E-.1148
G1 X75.347 Y42.687 E-.11489
G1 X75.522 Y42.441 E-.11488
G1 X75.738 Y42.229 E-.11486
G1 X75.86 Y42.139 E-.05755
G1 X76.124 Y41.992 E-.11484
G1 X76.141 Y41.986 E-.00685
; WIPE_END
G1 E-.04 F1800
G1 X74.886 Y39.763 Z8.4 F30000
G1 Z8
G1 E.8 F1800
G1 F12000
M204 S5000
G2 X75.387 Y38.576 I-7.024 J-3.666 E.03963
G2 X74.886 Y34.343 I-5.307 J-1.518 E.13448
G1 X77.544 Y34.343 E.08168
G3 X77.544 Y39.763 I-7.316 J2.71 E.17009
G1 X74.946 Y39.763 E.07983
; WIPE_START
M204 S10000
G1 X75.23 Y39.025 E-.30061
G1 X75.387 Y38.576 E-.18058
G1 X75.546 Y37.882 E-.27072
G1 X75.549 Y37.86 E-.00809
; WIPE_END
G1 E-.04 F1800
G1 X78.431 Y30.793 Z8.4 F30000
G1 X78.527 Y30.559 Z8.4
G1 Z8
G1 E.8 F1800
G1 F12000
M204 S5000
G1 X78.527 Y30.628 E.00213
G3 X76.708 Y28.846 I-1.705 J-.079 E.24124
G1 X76.859 Y28.843 E.00465
G3 X78.514 Y30.327 I-.038 J1.706 E.07436
G1 X78.524 Y30.499 E.00529
; WIPE_START
M204 S10000
G1 X78.527 Y30.628 E-.04916
G1 X78.49 Y30.928 E-.11481
G1 X78.398 Y31.216 E-.11479
G1 X78.257 Y31.483 E-.11487
G1 X78.169 Y31.606 E-.05753
G1 X77.962 Y31.827 E-.11487
G1 X77.72 Y32.008 E-.11491
G1 X77.534 Y32.101 E-.07905
; WIPE_END
G1 E-.04 F1800
G1 X71.191 Y36.346 Z8.4 F30000
G1 X58.612 Y44.763 Z8.4
G1 Z8
G1 E.8 F1800
G1 F12000
M204 S5000
G1 X59.827 Y44.763 E.03735
G2 X61.032 Y43.558 I-.009 J-1.213 E.05802
G1 X61.032 Y30.547 E.39979
G2 X59.827 Y29.343 I-1.213 J.009 E.05802
G1 X58.612 Y29.343 E.03735
G1 X58.612 Y32.343 E.09218
G1 X57.032 Y32.343 E.04855
G1 X57.032 Y27.763 E.14073
G1 X77.954 Y27.768 E.64287
G3 X79.612 Y29.557 I-.146 J1.798 E.08231
G1 X79.612 Y32.763 E.09851
G1 X82.032 Y32.763 E.07436
G1 X82.032 Y29.763 E.09218
G3 X82.905 Y29.768 I.392 J8.141 E.02686
G3 X83.612 Y30.558 I-.097 J.797 E.03559
G1 X83.612 Y43.547 E.39911
G3 X82.816 Y44.343 I-.793 J.002 E.03843
G1 X82.032 Y44.343 E.0241
G1 X82.032 Y41.343 E.09218
G1 X79.612 Y41.343 E.07436
G1 X79.612 Y44.549 E.09851
G3 X77.817 Y46.343 I-1.793 J.001 E.08661
G1 X57.032 Y46.343 E.63869
G1 X57.032 Y41.763 E.14073
G1 X58.612 Y41.763 E.04855
G1 X58.612 Y44.703 E.09034
; WIPE_START
M204 S10000
G1 X59.827 Y44.763 E-.46245
G1 X60.073 Y44.737 E-.09409
G1 X60.314 Y44.659 E-.0961
G1 X60.533 Y44.532 E-.09613
G1 X60.556 Y44.513 E-.01124
; WIPE_END
G1 E-.04 F1800
G1 X68.188 Y44.624 Z8.4 F30000
G1 X79.386 Y44.786 Z8.4
G1 Z8
G1 E.8 F1800
; FEATURE: Top surface
G1 F12000
M204 S2000
G1 X78.066 Y46.106 E.05738
G1 X77.503 Y46.136
G1 X79.404 Y44.235 E.08261
G1 X79.404 Y43.701
G1 X76.97 Y46.136 E.10578
G1 X77.133 Y45.44
G1 X76.437 Y46.136 E.03024
G1 X75.903 Y46.135
G1 X76.588 Y45.451 E.02977
G1 X76.16 Y45.346
G1 X75.37 Y46.135 E.03431
G1 X74.837 Y46.135
G1 X75.802 Y45.17 E.04194
G1 X75.503 Y44.936
G1 X74.304 Y46.135 E.05212
G1 X73.77 Y46.135
G1 X75.257 Y44.649 E.06458
G1 X75.065 Y44.308
G1 X73.237 Y46.135 E.07942
G1 X72.704 Y46.135
G1 X74.942 Y43.897 E.09725
G1 X74.911 Y43.395
G1 X72.171 Y46.135 E.11907
G1 X71.637 Y46.135
G1 X75.146 Y42.627 E.15245
; WIPE_START
M204 S10000
G1 X73.731 Y44.042 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X72.617 Y44.623 Z8.4 F30000
G1 Z8
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X71.104 Y46.135 E.06573
G1 X70.571 Y46.135
G1 X71.9 Y44.807 E.05775
G1 X71.264 Y44.909
G1 X70.038 Y46.135 E.05328
G1 X69.504 Y46.135
G1 X70.681 Y44.959 E.05114
G1 X70.139 Y44.967
G1 X68.971 Y46.135 E.05076
G1 X68.438 Y46.135
G1 X69.636 Y44.937 E.05207
G1 X69.161 Y44.879
G1 X67.905 Y46.135 E.05461
G1 X67.371 Y46.136
G1 X68.708 Y44.799 E.05809
G1 X68.273 Y44.7
G1 X66.838 Y46.136 E.06237
G1 X66.305 Y46.136
G1 X67.867 Y44.573 E.0679
G1 X67.461 Y44.446
G1 X65.772 Y46.136 E.07343
G1 X65.238 Y46.136
G1 X67.404 Y43.97 E.09412
G1 X67.404 Y43.436
G1 X64.705 Y46.136 E.11729
G1 X64.172 Y46.136
G1 X67.404 Y42.903 E.14046
G1 X67.404 Y42.37
G1 X65.652 Y44.122 E.07613
G1 X65.737 Y43.504
G1 X67.404 Y41.837 E.07247
G1 X67.404 Y41.303
G1 X65.665 Y43.042 E.07556
; WIPE_START
M204 S10000
G1 X67.08 Y41.628 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X64.391 Y45.383 Z8.4 F30000
G1 Z8
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X63.639 Y46.136 E.03269
G1 X63.105 Y46.136
G1 X63.776 Y45.465 E.02913
G1 X63.31 Y45.398
G1 X62.572 Y46.136 E.03206
M73 P95 R0
G1 X62.039 Y46.136
G1 X62.927 Y45.247 E.03859
G1 X62.605 Y45.036
G1 X61.506 Y46.136 E.04778
G1 X60.972 Y46.136
G1 X62.341 Y44.767 E.05946
G1 X62.13 Y44.445
G1 X60.439 Y46.136 E.07347
G1 X59.906 Y46.136
G1 X61.974 Y44.067 E.08989
G1 X61.911 Y43.597
G1 X59.372 Y46.136 E.1103
G1 X58.839 Y46.136
G1 X60.022 Y44.953 E.05139
G1 X59.475 Y44.966
G1 X58.306 Y46.136 E.05081
G1 X57.773 Y46.136
G1 X58.94 Y44.969 E.0507
G1 X58.404 Y44.971
G1 X57.239 Y46.136 E.05061
G1 X57.239 Y45.603
G1 X58.404 Y44.438 E.05064
G1 X58.404 Y43.904
G1 X57.239 Y45.069 E.05064
G1 X57.239 Y44.536
G1 X58.404 Y43.371 E.05063
G1 X58.404 Y42.838
G1 X57.239 Y44.003 E.05064
G1 X57.239 Y43.47
G1 X58.404 Y42.304 E.05064
G1 X58.205 Y41.97
G1 X57.239 Y42.936 E.04199
G1 X57.239 Y42.403
G1 X57.672 Y41.97 E.01881
; WIPE_START
M204 S10000
G1 X57.239 Y42.403 E-.23267
G1 X57.239 Y42.936 E-.20264
G1 X57.843 Y42.332 E-.3247
; WIPE_END
G1 E-.04 F1800
G1 X61.219 Y43.756 Z8.4 F30000
G1 Z8
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X61.998 Y42.977 E.03384
; WIPE_START
M204 S10000
G1 X61.219 Y43.756 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X59.128 Y36.415 Z8.4 F30000
G1 X57.908 Y32.135 Z8.4
G1 Z8
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X58.404 Y31.639 E.02156
G1 X58.404 Y31.106
G1 X57.375 Y32.135 E.04473
G1 X57.239 Y31.738
G1 X58.404 Y30.573 E.05064
G1 X58.404 Y30.04
G1 X57.239 Y31.205 E.05064
G1 X57.239 Y30.672
G1 X58.404 Y29.506 E.05064
; WIPE_START
M204 S10000
G1 X57.239 Y30.672 E-.6262
G1 X57.239 Y31.024 E-.1338
; WIPE_END
G1 E-.04 F1800
G1 X63.79 Y34.94 Z8.4 F30000
G1 X78.711 Y43.861 Z8.4
G1 Z8
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X79.404 Y43.168 E.03013
G1 X79.404 Y42.635
G1 X78.724 Y43.315 E.02957
G1 X78.616 Y42.89
G1 X79.404 Y42.102 E.03426
G1 X79.404 Y41.568
G1 X78.438 Y42.534 E.04197
; WIPE_START
M204 S10000
G1 X79.404 Y41.568 E-.51903
G1 X79.404 Y42.102 E-.20264
G1 X79.333 Y42.173 E-.03834
; WIPE_END
G1 E-.04 F1800
G1 X83.404 Y43.434 Z8.4 F30000
G1 Z8
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X82.706 Y44.132 E.03032
G1 X82.239 Y44.066
G1 X83.404 Y42.901 E.05064
G1 X83.404 Y42.368
G1 X82.239 Y43.533 E.05064
G1 X82.239 Y43
G1 X83.404 Y41.834 E.05064
G1 X83.404 Y41.301
G1 X82.239 Y42.466 E.05064
G1 X82.239 Y41.933
G1 X83.404 Y40.768 E.05064
G1 X83.404 Y40.235
G1 X82.239 Y41.4 E.05064
G1 X81.97 Y41.135
G1 X83.404 Y39.701 E.06232
G1 X83.404 Y39.168
G1 X81.437 Y41.135 E.0855
G1 X80.903 Y41.135
G1 X83.404 Y38.635 E.10867
G1 X83.404 Y38.102
G1 X80.37 Y41.135 E.13184
G1 X79.837 Y41.135
G1 X83.404 Y37.568 E.15501
G1 X83.404 Y37.035
G1 X78.205 Y42.234 E.22594
G1 X77.919 Y41.987
G1 X83.404 Y36.502 E.23837
G1 X83.404 Y35.968
G1 X77.578 Y41.795 E.25317
G1 X77.17 Y41.669
G1 X83.404 Y35.435 E.27089
G1 X83.404 Y34.902
G1 X76.663 Y41.644 E.29296
G1 X75.887 Y41.886
G1 X83.404 Y34.369 E.32668
G1 X83.404 Y33.835
G1 X77.892 Y39.348 E.23955
G1 X78.075 Y38.631
G1 X83.404 Y33.302 E.23157
G1 X83.404 Y32.769
G1 X78.178 Y37.995 E.22709
G1 X78.225 Y37.415
G1 X83.404 Y32.236 E.22505
G1 X83.404 Y31.702
G1 X82.239 Y32.868 E.05064
G1 X82.239 Y32.334
G1 X83.404 Y31.169 E.05064
G1 X83.404 Y30.636
G1 X82.239 Y31.801 E.05064
G1 X82.239 Y31.268
G1 X83.292 Y30.215 E.04576
G1 X82.976 Y29.998
G1 X82.239 Y30.735 E.03202
; WIPE_START
M204 S10000
G1 X82.976 Y29.998 E-.39604
G1 X83.292 Y30.215 E-.14573
G1 X82.886 Y30.621 E-.21823
; WIPE_END
G1 E-.04 F1800
G1 X82.136 Y32.97 Z8.4 F30000
G1 Z8
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X78.231 Y36.876 E.16971
G1 X78.204 Y36.369
G1 X81.603 Y32.97 E.14771
G1 X81.07 Y32.97
G1 X78.152 Y35.888 E.1268
G1 X78.067 Y35.439
G1 X80.537 Y32.97 E.1073
G1 X80.003 Y32.97
G1 X77.969 Y35.005 E.0884
G1 X77.842 Y34.599
G1 X79.47 Y32.97 E.07076
G1 X79.404 Y32.503
G1 X77.715 Y34.193 E.07342
G1 X77.238 Y34.135
G1 X79.404 Y31.97 E.09412
G1 X79.404 Y31.436
G1 X76.705 Y34.135 E.11729
G1 X76.172 Y34.135
G1 X79.404 Y30.903 E.14046
G1 X78.652 Y31.122
G1 X79.404 Y30.37 E.03268
G1 X79.404 Y29.837
G1 X78.732 Y30.508 E.02919
G1 X78.665 Y30.042
G1 X79.386 Y29.321 E.03132
G1 X79.264 Y28.91
G1 X78.518 Y29.657 E.03243
G1 X78.302 Y29.339
G1 X79.062 Y28.579 E.03302
G1 X78.798 Y28.31
G1 X78.034 Y29.074 E.0332
G1 X77.713 Y28.862
G1 X78.463 Y28.111 E.03263
G1 X78.049 Y27.992
G1 X77.331 Y28.711 E.03123
G1 X76.872 Y28.636
G1 X77.533 Y27.975 E.02871
G1 X77 Y27.975
G1 X76.244 Y28.731 E.03284
; WIPE_START
M204 S10000
G1 X77 Y27.975 E-.40608
G1 X77.533 Y27.975 E-.20259
G1 X77.251 Y28.257 E-.15133
; WIPE_END
G1 E-.04 F1800
G1 X77.391 Y32.383 Z8.4 F30000
G1 Z8
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X75.639 Y34.135 E.07615
G1 X75.105 Y34.135
G1 X76.776 Y32.465 E.07258
G1 X76.31 Y32.398
G1 X74.572 Y34.135 E.07552
; WIPE_START
M204 S10000
G1 X75.986 Y32.721 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X77.269 Y39.97 Z8.4 F30000
G1 Z8
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X73.239 Y44.001 E.17514
G1 X73.239 Y43.467
G1 X76.736 Y39.97 E.15197
G1 X76.203 Y39.97
G1 X73.239 Y42.934 E.1288
G1 X73.239 Y42.401
G1 X75.67 Y39.97 E.10562
G1 X75.136 Y39.97
G1 X73.239 Y41.868 E.08245
G1 X73.239 Y41.334
G1 X74.603 Y39.97 E.05928
G1 X74.989 Y39.051
G1 X72.318 Y41.722 E.1161
G1 X72.798 Y40.709
G1 X71.526 Y41.981 E.05524
G1 X70.879 Y42.094
G1 X71.74 Y41.234 E.0374
G1 X71.03 Y41.41
G1 X70.317 Y42.123 E.031
G1 X69.803 Y42.104
G1 X70.444 Y41.463 E.02786
G1 X69.927 Y41.446
G1 X69.343 Y42.031 E.02538
G1 X68.909 Y41.931
G1 X69.461 Y41.379 E.02398
G1 X69.031 Y41.276
G1 X68.51 Y41.798 E.02267
G1 X68.139 Y41.635
G1 X68.641 Y41.133 E.02182
G1 X68.278 Y40.962
G1 X67.776 Y41.465 E.02185
G1 X67.412 Y41.296
G1 X67.937 Y40.77 E.02283
M73 P96 R0
G1 X67.628 Y40.547
G1 X65.518 Y42.657 E.09169
G1 X65.302 Y42.339
G1 X67.338 Y40.303 E.08848
G1 X67.07 Y40.037
G1 X65.034 Y42.074 E.08848
G1 X64.713 Y41.862
G1 X66.824 Y39.751 E.09174
G1 X66.606 Y39.435
G1 X66.079 Y39.962 E.02292
G1 X65.909 Y39.599
G1 X66.412 Y39.096 E.02184
G1 X66.242 Y38.732
G1 X65.74 Y39.235 E.02185
G1 X65.578 Y38.863
G1 X66.101 Y38.34 E.02272
G1 X65.993 Y37.915
G1 X65.447 Y38.461 E.02371
G1 X65.345 Y38.029
G1 X65.924 Y37.451 E.02512
G1 X65.91 Y36.931
G1 X65.269 Y37.572 E.02786
G1 X65.246 Y37.062
G1 X65.962 Y36.347 E.03108
G1 X66.147 Y35.629
G1 X65.281 Y36.494 E.03763
G1 X65.396 Y35.846
G1 X66.683 Y34.559 E.05593
; WIPE_START
M204 S10000
G1 X65.396 Y35.846 E-.69169
G1 X65.365 Y36.023 E-.06831
; WIPE_END
G1 E-.04 F1800
G1 X66.071 Y39.97 Z8.4 F30000
G1 Z8
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X64.331 Y41.711 E.07563
G1 X63.872 Y41.636
G1 X65.538 Y39.97 E.07238
G1 X65.004 Y39.97
G1 X63.244 Y41.731 E.0765
; WIPE_START
M204 S10000
G1 X64.658 Y40.317 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X64.471 Y39.97 Z8.4 F30000
G1 Z8
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X61.239 Y43.203 E.14046
G1 X61.239 Y42.669
G1 X63.938 Y39.97 E.11729
G1 X63.405 Y39.97
G1 X61.239 Y42.136 E.09411
G1 X61.239 Y41.603
G1 X62.929 Y39.913 E.07342
G1 X62.801 Y39.507
G1 X61.239 Y41.069 E.06789
G1 X61.239 Y40.536
G1 X62.674 Y39.101 E.06237
G1 X62.576 Y38.666
G1 X61.239 Y40.003 E.05809
G1 X61.239 Y39.47
G1 X62.496 Y38.213 E.05461
G1 X62.437 Y37.738
G1 X61.239 Y38.936 E.05207
G1 X61.239 Y38.403
G1 X62.407 Y37.235 E.05076
G1 X62.418 Y36.691
G1 X61.239 Y37.87 E.05123
G1 X61.239 Y37.337
G1 X62.465 Y36.111 E.05328
G1 X62.568 Y35.474
G1 X61.239 Y36.803 E.05775
G1 X61.239 Y36.27
G1 X62.752 Y34.758 E.06573
; WIPE_START
M204 S10000
G1 X61.337 Y36.172 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.712 Y38.139 Z8.4 F30000
G1 X73.966 Y39.541 Z8.4
G1 Z8
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X75.258 Y38.249 E.05615
G1 X75.373 Y37.601
G1 X74.499 Y38.474 E.03795
G1 X74.677 Y37.763
G1 X75.398 Y37.043 E.03131
G1 X75.367 Y36.541
G1 X74.737 Y37.17 E.02734
G1 X74.715 Y36.659
G1 X75.299 Y36.075 E.02538
G1 X75.2 Y35.64
G1 X74.648 Y36.192 E.02399
G1 X74.541 Y35.766
G1 X75.067 Y35.241 E.02284
G1 X74.903 Y34.871
G1 X74.404 Y35.37 E.02169
G1 X74.232 Y35.009
G1 X74.734 Y34.507 E.02183
G1 X74.564 Y34.143
G1 X74.035 Y34.672 E.02299
G1 X73.816 Y34.358
G1 X75.93 Y32.244 E.09189
G1 X75.605 Y32.036
G1 X73.575 Y34.066 E.08823
G1 X73.307 Y33.801
G1 X75.341 Y31.767 E.08839
G1 X75.13 Y31.445
G1 X73.015 Y33.559 E.09188
G1 X72.702 Y33.339
G1 X73.231 Y32.81 E.02298
G1 X72.867 Y32.641
G1 X72.368 Y33.14 E.0217
G1 X72.001 Y32.974
G1 X72.504 Y32.471 E.02185
G1 X72.132 Y32.31
G1 X71.608 Y32.833 E.02275
G1 X71.183 Y32.726
G1 X71.729 Y32.179 E.02377
G1 X71.298 Y32.077
G1 X70.72 Y32.655 E.02513
G1 X70.202 Y32.64
G1 X70.841 Y32.001 E.02777
G1 X70.331 Y31.978
G1 X69.614 Y32.695 E.03115
G1 X68.903 Y32.872
G1 X69.763 Y32.012 E.03736
G1 X69.114 Y32.128
G1 X67.829 Y33.413 E.05586
G1 X68.323 Y32.386
G1 X65.654 Y35.055 E.11599
G1 X66.04 Y34.135
G1 X67.404 Y32.771 E.05929
G1 X67.404 Y32.238
G1 X65.507 Y34.135 E.08246
G1 X64.973 Y34.135
G1 X67.404 Y31.705 E.10563
G1 X67.404 Y31.171
G1 X64.44 Y34.135 E.1288
G1 X63.907 Y34.135
G1 X67.404 Y30.638 E.15198
G1 X67.404 Y30.105
G1 X63.374 Y34.135 E.17515
; WIPE_START
M204 S10000
G1 X64.788 Y32.721 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X64.752 Y32.224 Z8.4 F30000
G1 Z8
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X61.239 Y35.737 E.15264
G1 X61.239 Y35.204
G1 X63.982 Y32.461 E.1192
G1 X63.476 Y32.433
G1 X61.239 Y34.67 E.09723
G1 X61.239 Y34.137
G1 X63.063 Y32.313 E.07928
G1 X62.721 Y32.122
G1 X61.239 Y33.604 E.06439
G1 X61.239 Y33.071
G1 X62.438 Y31.872 E.05208
G1 X62.203 Y31.574
G1 X61.239 Y32.537 E.04187
G1 X61.239 Y32.004
G1 X62.023 Y31.22 E.03409
G1 X61.922 Y30.787
G1 X61.239 Y31.471 E.0297
G1 X61.239 Y30.938
G1 X61.93 Y30.247 E.03001
; WIPE_START
M204 S10000
G1 X61.239 Y30.938 E-.3711
G1 X61.239 Y31.471 E-.20264
G1 X61.586 Y31.124 E-.18627
; WIPE_END
G1 E-.04 F1800
G1 X69.14 Y32.212 Z8.4 F30000
G1 X73.239 Y32.802 Z8.4
G1 Z8
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X74.974 Y31.067 E.07541
G1 X74.911 Y30.597
G1 X73.239 Y32.269 E.07264
G1 X73.239 Y31.736
G1 X74.998 Y29.977 E.07644
; WIPE_START
M204 S10000
G1 X73.584 Y31.391 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X73.239 Y31.203 Z8.4 F30000
G1 Z8
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X76.467 Y27.975 E.14025
G1 X75.933 Y27.975
G1 X73.239 Y30.669 E.11709
G1 X73.239 Y30.136
G1 X75.4 Y27.975 E.09392
G1 X74.867 Y27.975
G1 X73.182 Y29.66 E.07323
G1 X72.776 Y29.533
G1 X74.334 Y27.974 E.06771
G1 X73.801 Y27.974
G1 X72.37 Y29.406 E.0622
G1 X71.935 Y29.307
G1 X73.268 Y27.974 E.05792
G1 X72.735 Y27.974
G1 X71.482 Y29.227 E.05444
G1 X71.007 Y29.169
G1 X72.201 Y27.974 E.05191
G1 X71.668 Y27.974
G1 X70.504 Y29.138 E.0506
G1 X69.96 Y29.149
G1 X71.135 Y27.974 E.05108
G1 X70.602 Y27.974
G1 X69.379 Y29.196 E.05313
G1 X68.743 Y29.299
G1 X70.069 Y27.973 E.05761
G1 X69.536 Y27.973
G1 X68.026 Y29.483 E.0656
; WIPE_START
M204 S10000
G1 X69.441 Y28.069 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X69.003 Y27.973 Z8.4 F30000
G1 Z8
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X65.502 Y31.474 E.15214
G1 X65.727 Y30.715
G1 X68.47 Y27.973 E.11917
G1 X67.936 Y27.973
G1 X65.702 Y30.207 E.09708
G1 X65.577 Y29.799
G1 X67.403 Y27.973 E.07935
G1 X66.87 Y27.973
G1 X65.387 Y29.455 E.06443
G1 X65.142 Y29.167
G1 X66.337 Y27.973 E.05192
G1 X65.804 Y27.972
G1 X64.845 Y28.932 E.04169
G1 X64.486 Y28.757
G1 X65.271 Y27.972 E.03409
G1 X64.738 Y27.972
G1 X64.054 Y28.656 E.02972
G1 X63.509 Y28.668
G1 X64.205 Y27.972 E.03023
G1 X63.671 Y27.972
G1 X61.226 Y30.417 E.10625
G1 X61.122 Y29.988
G1 X63.138 Y27.972 E.08763
G1 X62.605 Y27.972
G1 X60.919 Y29.658 E.07328
G1 X60.645 Y29.399
G1 X62.072 Y27.971 E.06202
G1 X61.539 Y27.971
G1 X60.293 Y29.217 E.05414
G1 X59.836 Y29.141
G1 X61.006 Y27.971 E.05085
G1 X60.473 Y27.971
G1 X59.305 Y29.139 E.05074
G1 X58.774 Y29.136
G1 X59.94 Y27.971 E.05064
G1 X59.406 Y27.971
G1 X57.239 Y30.138 E.09419
G1 X57.239 Y29.605
G1 X58.873 Y27.971 E.07102
G1 X58.34 Y27.971
G1 X57.239 Y29.072 E.04785
G1 X57.239 Y28.539
M73 P97 R0
G1 X57.807 Y27.97 E.02469
; WIPE_START
M204 S10000
G1 X57.239 Y28.539 E-.30528
G1 X57.239 Y29.072 E-.20264
G1 X57.708 Y28.603 E-.25208
; WIPE_END
G1 E-.04 F1800
G1 X64.969 Y30.955 Z8.4 F30000
G1 X70.217 Y32.654 Z8.4
G1 Z8
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.109506
G1 F15000
G1 X70.004 Y32.572 E.00124
; WIPE_START
G1 X70.217 Y32.654 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X67.744 Y33.372 Z8.4 F30000
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.207031
G1 F15000
G1 X67.446 Y33.63 E.00527
; LINE_WIDTH: 0.183043
G1 X67.1 Y33.965 E.00551
G2 X66.767 Y34.325 I6.409 J6.272 E.00559
; LINE_WIDTH: 0.219255
G1 X66.623 Y34.498 E.00324
; WIPE_START
G1 X66.767 Y34.325 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X67.774 Y32.641 Z8.4 F30000
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.111467
G1 F15000
G1 X67.64 Y32.735 E.00092
G1 X67.625 Y32.771 E.00022
G1 X67.515 Y32.882 E.00087
; WIPE_START
G1 X67.625 Y32.771 E-.33047
G1 X67.64 Y32.735 E-.08263
G1 X67.774 Y32.641 E-.3469
; WIPE_END
G1 E-.04 F1800
G1 X65.787 Y30.389 Z8.4 F30000
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.108064
G1 F15000
G2 X65.706 Y30.233 I-2.317 J1.112 E.00093
; WIPE_START
G1 X65.787 Y30.389 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X65.562 Y31.535 Z8.4 F30000
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.206947
G1 F15000
G3 X65.37 Y31.772 I-2.765 J-2.049 E.00408
; LINE_WIDTH: 0.188423
G3 X64.885 Y32.231 I-2.878 J-2.551 E.00793
G3 X64.743 Y32.216 I.109 J-1.656 E.00169
G1 X64.186 Y32.524 F30000
; LINE_WIDTH: 0.103531
G1 F15000
G1 X63.969 Y32.448 E.00113
; WIPE_START
G1 X64.186 Y32.524 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X62.694 Y40.009 Z8.4 F30000
G1 X62.187 Y42.551 Z8.4
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.089349
G1 F15000
G1 X62.162 Y42.581 E.00015
; LINE_WIDTH: 0.109572
G1 X62.1 Y42.668 E.00058
; LINE_WIDTH: 0.146166
G1 X62.038 Y42.756 E.0009
; LINE_WIDTH: 0.175757
G1 X61.977 Y42.844 E.00116
G2 X62.006 Y42.985 I1.66 J-.276 E.00157
G1 X61.92 Y43.343 F30000
; LINE_WIDTH: 0.103153
G1 F15000
G2 X61.837 Y43.523 I2.813 J1.415 E.00097
G1 X61.292 Y43.829 F30000
; LINE_WIDTH: 0.120558
G1 F15000
G1 X61.137 Y44.083 E.00189
; WIPE_START
G1 X61.292 Y43.829 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X60.352 Y44.869 Z8.4 F30000
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.123404
G1 F15000
G1 X60.093 Y45.024 E.00198
; WIPE_START
G1 X60.352 Y44.869 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X58.423 Y44.779 Z8.4 F30000
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.101156
G1 F15000
G1 X58.394 Y44.755 E.00018
G1 X58.301 Y44.867 E.00069
; WIPE_START
G1 X58.394 Y44.755 E-.60505
G1 X58.423 Y44.779 E-.15495
; WIPE_END
G1 E-.04 F1800
G1 X64.827 Y45.187 Z8.4 F30000
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.113093
G1 F15000
G1 X64.691 Y45.285 E.00096
; LINE_WIDTH: 0.162927
G1 X64.556 Y45.382 E.00164
; LINE_WIDTH: 0.197176
G1 X64.454 Y45.446 E.00151
; WIPE_START
G1 X64.556 Y45.382 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X72.174 Y45.847 Z8.4 F30000
G1 X76.877 Y46.134 Z8.4
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.0985589
G1 F15000
G1 X76.723 Y46.117 E.0007
; WIPE_START
G1 X76.877 Y46.134 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X77.456 Y45.363 Z8.4 F30000
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.130479
G1 F15000
G3 X77.263 Y45.47 I-1.664 J-2.758 E.00157
; WIPE_START
G1 X77.456 Y45.363 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X79.262 Y45.202 Z8.4 F30000
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.0919007
G1 F15000
G1 X79.24 Y45.236 E.00016
; LINE_WIDTH: 0.110668
G1 X79.17 Y45.327 E.00064
; LINE_WIDTH: 0.140727
G1 X79.1 Y45.419 E.00092
; LINE_WIDTH: 0.162201
G3 X78.596 Y45.904 I-2.404 J-1.992 E.00681
; LINE_WIDTH: 0.108787
G1 X78.478 Y45.988 E.00078
; WIPE_START
G1 X78.596 Y45.904 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X78.784 Y43.934 Z8.4 F30000
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.0989763
G1 F15000
G3 X78.628 Y44.185 I-2.913 J-1.635 E.00135
; WIPE_START
G1 X78.784 Y43.934 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X74.964 Y43.094 Z8.4 F30000
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.141507
G1 F15000
G1 X74.84 Y43.325 E.00211
; WIPE_START
G1 X74.964 Y43.094 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X75.825 Y41.825 Z8.4 F30000
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.194618
G1 F15000
G1 X75.574 Y42.03 E.00401
G2 X75.082 Y42.564 I4.093 J4.269 E.00898
; WIPE_START
G1 X75.324 Y42.278 E-.27043
G1 X75.574 Y42.03 E-.25494
G1 X75.825 Y41.825 E-.23463
; WIPE_END
G1 E-.04 F1800
G1 X83.216 Y43.733 Z8.4 F30000
G1 X83.362 Y43.77 Z8.4
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.109561
G1 F15000
G3 X83.045 Y44.089 I-1.046 J-.726 E.00246
; WIPE_START
G1 X83.2 Y43.964 E-.33521
G1 X83.362 Y43.77 E-.42479
; WIPE_END
G1 E-.04 F1800
G1 X81.129 Y36.472 Z8.4 F30000
G1 X79.404 Y30.832 Z8.4
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.10265
G1 F15000
G1 X79.379 Y30.661 E.00084
G1 X78.684 Y31.232 F30000
; LINE_WIDTH: 0.166703
G1 F15000
G1 X78.609 Y31.344 E.00136
; LINE_WIDTH: 0.131706
G1 X78.53 Y31.46 E.00102
; LINE_WIDTH: 0.100846
G1 X78.44 Y31.572 E.00068
G1 X77.827 Y32.187 F30000
; LINE_WIDTH: 0.113092
G1 F15000
G1 X77.691 Y32.285 E.00096
; LINE_WIDTH: 0.162927
G1 X77.556 Y32.382 E.00164
; LINE_WIDTH: 0.197164
G1 X77.454 Y32.446 E.00151
; WIPE_START
G1 X77.556 Y32.382 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X74.92 Y30.343 Z8.4 F30000
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.103157
G1 F15000
G2 X74.837 Y30.523 I2.605 J1.314 E.00098
; WIPE_START
G1 X74.92 Y30.343 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X75.187 Y29.551 Z8.4 F30000
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.0893491
G1 F15000
G1 X75.162 Y29.581 E.00015
; LINE_WIDTH: 0.109572
G1 X75.1 Y29.668 E.00058
; LINE_WIDTH: 0.146166
G1 X75.038 Y29.756 E.0009
; LINE_WIDTH: 0.175771
G1 X74.977 Y29.844 E.00116
G2 X75.006 Y29.985 I1.672 J-.278 E.00157
; WIPE_START
G1 X74.977 Y29.844 E-.43658
G1 X75.038 Y29.756 E-.32342
; WIPE_END
G1 E-.04 F1800
G1 X79.243 Y28.861 Z8.4 F30000
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.100065
G1 F15000
G1 X79.158 Y28.75 E.00065
G1 X78.649 Y28.185 F30000
; LINE_WIDTH: 0.103546
G1 F15000
G1 X78.597 Y28.194 E.00026
G1 X78.515 Y28.136 E.0005
; WIPE_START
G1 X78.597 Y28.194 E-.49686
G1 X78.649 Y28.185 E-.26314
; WIPE_END
G1 E-.04 F1800
G1 X76.799 Y28.563 Z8.4 F30000
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.129603
G1 F15000
G1 X76.607 Y28.653 E.0015
G1 X76.175 Y28.662 F30000
; LINE_WIDTH: 0.157951
G1 F15000
G1 X76.019 Y28.769 E.00178
; LINE_WIDTH: 0.139095
G1 X75.912 Y28.85 E.00105
; LINE_WIDTH: 0.10514
G1 X75.804 Y28.931 E.00068
; WIPE_START
G1 X75.912 Y28.85 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X69.159 Y28.084 Z8.4 F30000
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.107603
G1 F15000
G1 X69.03 Y27.954 E.00096
; WIPE_START
G1 X69.159 Y28.084 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X63.443 Y28.601 Z8.4 F30000
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.171038
G1 F15000
G2 X63.177 Y28.747 I1.512 J3.085 E.00317
; WIPE_START
G1 X63.443 Y28.601 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X61.921 Y30.764 Z8.4 F30000
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.100428
G1 F15000
G3 X61.843 Y30.601 I1.814 J-.972 E.00085
G1 X61.875 Y30.035 F30000
; LINE_WIDTH: 0.094007
G1 F15000
G1 X61.944 Y30.261 E.00098
; WIPE_START
G1 X61.875 Y30.035 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X66.304 Y35.231 Z8.4 F30000
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.102912
G1 F15000
G1 X66.249 Y35.31 E.00047
; LINE_WIDTH: 0.143265
G2 X66.079 Y35.561 I4.545 J3.244 E.00248
; WIPE_START
G1 X66.249 Y35.31 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X65.993 Y37.892 Z8.4 F30000
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.097185
G1 F15000
G1 X65.91 Y37.732 E.0008
; WIPE_START
G1 X65.993 Y37.892 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X63.175 Y41.662 Z8.4 F30000
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.157951
G1 F15000
G1 X63.019 Y41.769 E.00178
; LINE_WIDTH: 0.139095
G1 X62.912 Y41.85 E.00105
; LINE_WIDTH: 0.10514
G1 X62.804 Y41.931 E.00068
; WIPE_START
G1 X62.912 Y41.85 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X63.799 Y41.563 Z8.4 F30000
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.129612
G1 F15000
G1 X63.607 Y41.653 E.0015
; WIPE_START
G1 X63.799 Y41.563 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X65.716 Y44.185 Z8.4 F30000
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.185083
G1 F15000
G1 X65.625 Y44.32 E.00189
; LINE_WIDTH: 0.137737
G1 X65.53 Y44.46 E.00131
; LINE_WIDTH: 0.100848
G1 X65.44 Y44.572 E.00068
; WIPE_START
G1 X65.53 Y44.46 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X70.706 Y41.449 Z8.4 F30000
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.131911
G1 F15000
G1 X70.517 Y41.535 E.00151
; WIPE_START
G1 X70.706 Y41.449 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.882 Y41.928 Z8.4 F30000
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.0898717
G1 F15000
G1 X68.73 Y41.844 E.00067
; WIPE_START
G1 X68.882 Y41.928 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X68.116 Y40.858 Z8.4 F30000
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.0917234
G1 F15000
G1 X68.071 Y40.864 E.00018
G1 X68.017 Y40.822 E.00027
; WIPE_START
G1 X68.071 Y40.864 E-.45431
G1 X68.116 Y40.858 E-.30569
; WIPE_END
G1 E-.04 F1800
G1 X73.129 Y41.224 Z8.4 F30000
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.11125
G1 F15000
G1 X73.004 Y41.37 E.00107
G1 X72.867 Y41.467 E.00093
G1 X72.142 Y41.072 F30000
; LINE_WIDTH: 0.107573
G1 F15000
G1 X72.03 Y41.148 E.00071
; LINE_WIDTH: 0.14637
G1 X71.917 Y41.223 E.00114
; LINE_WIDTH: 0.185166
M73 P98 R0
G1 X71.805 Y41.298 E.00157
; WIPE_START
G1 X71.917 Y41.223 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X74.57 Y38.545 Z8.4 F30000
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.0985734
G1 F15000
G3 X74.347 Y38.866 I-7.584 J-5.023 E.00177
G1 X74.35 Y38.868 F30000
; LINE_WIDTH: 0.199725
G1 F15000
G1 X74.521 Y38.608 E.00398
G1 X74.487 Y38.462 E.00191
; WIPE_START
G1 X74.521 Y38.608 E-.24624
G1 X74.35 Y38.868 E-.51376
; WIPE_END
G1 E-.04 F1800
G1 X74.026 Y39.602 Z8.4 F30000
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.226527
G1 F15000
G1 X73.95 Y39.695 E.0018
; LINE_WIDTH: 0.186894
G1 X73.623 Y40.058 E.00573
G1 X73.277 Y40.401 E.00572
; LINE_WIDTH: 0.202127
G1 X72.885 Y40.751 E.00682
; WIPE_START
G1 X73.277 Y40.401 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X78.233 Y36.074 Z8.4 F30000
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.0993909
G1 F15000
G1 X78.152 Y35.911 E.00084
; WIPE_START
G1 X78.233 Y36.074 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X75.197 Y35.614 Z8.4 F30000
G1 Z8
G1 E.8 F1800
; LINE_WIDTH: 0.0898595
G1 F15000
G1 X75.112 Y35.462 E.00066
; close powerlost recovery
M1003 S0
; WIPE_START
G1 F15000
G1 X75.197 Y35.614 E-.76
; WIPE_END
G1 E-.04 F1800
M106 S0
M106 P2 S0
M981 S0 P20000 ; close spaghetti detector
; FEATURE: Custom
; MACHINE_END_GCODE_START
; filament end gcode 

;===== date: 20240402 =====================
M400 ; wait for buffer to clear
G92 E0 ; zero the extruder
G1 E-0.8 F1800 ; retract
G1 Z8.5 F900 ; lower z a little
G1 X65 Y245 F12000 ; move to safe pos 
G1 Y265 F3000

G1 X65 Y245 F12000
G1 Y265 F3000
M141 S0 ; turn off chamber 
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

    G1 Z108 F600
    G1 Z106

M400 P100
M17 R ; restore z current

M220 S100  ; Reset feedrate magnitude
M201.2 K1.0 ; Reset acc magnitude
M73.2   R1.0 ;Reset left time magnitude
M1002 set_gcode_claim_speed_level : 0

M17 X0.8 Y0.8 Z0.5 ; lower motor current to 45% power
M960 S5 P0 ; turn off logo lamp

M73 P100 R0
; EXECUTABLE_BLOCK_END

