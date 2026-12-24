-- Shared city fixes, docks, approaches and the Lost safehouse gap fix.
CreateThread(function()
    -- Heist Jewel: -637.20159 -239.16250 38.1
    RequestIpl("post_hiest_unload")

    -- Max Renda: -585.8247, -282.72, 35.45475
    RequestIpl("refit_unload")

    -- Heist Union Depository: 2.69689322, -667.0166, 16.1306286
    RequestIpl("FINBANK")

    -- Morgue: 239.75195, -1360.64965, 39.53437
    RequestIpl("Coroner_Int_on")
    RequestIpl("coronertrash")

    -- FIB lobby: 105.4557, -745.4835, 44.7548
    RequestIpl("FIBlobby")

    -- FIB Roof: 134.33, -745.95, 266.98
    RequestIpl("atriumglmission")

    -- FIB Fountain 174.184, -667.902, 43.140
    RemoveIpl('dt1_05_hc_end')
    RemoveIpl('dt1_05_hc_req')
    RequestIpl('dt1_05_hc_remove')

    -- Billboard: iFruit
    RequestIpl("FruitBB")
    RequestIpl("sc1_01_newbill")
    RequestIpl("hw1_02_newbill")
    RequestIpl("hw1_emissive_newbill")
    RequestIpl("sc1_14_newbill")
    RequestIpl("dt1_17_newbill")

    -- Lester's factory: 716.84, -962.05, 31.59
    RequestIpl("id2_14_during_door")
    RequestIpl("id2_14_during1")

    -- Tunnels
    RequestIpl("v_tunnel_hole")

    -- Carwash: 55.7, -1391.3, 30.5
    RequestIpl("Carwash_with_spinners")

    -- Stadium "Fame or Shame": -248.49159240722656, -2010.509033203125, 34.57429885864258
    RequestIpl("sp1_10_real_interior")
    RequestIpl("sp1_10_real_interior_lod")

    -- Garage in La Mesa (autoshop): 970.27453, -1826.56982, 31.11477
    RequestIpl("bkr_bi_id1_23_door")

    -- Lost safehouse: 984.1552, -95.3662, 74.50
    RequestIpl("bkr_bi_hw1_13_int")

    -- Ferris wheel
    RequestIpl("ferris_finale_anim")

    -- Train track: 2626.374, 2949.869, 39.1409
    RequestIpl("ld_rail_01_track")
    RequestIpl("ld_rail_02_track")

    -- Docks cranes: 887.7344, -2922.285, 34.000
    RequestIpl("dockcrane1")
    RequestIpl("pcranecont")

    -- Construction lift: -180.5771, -1016.9276, 28.2893
    RequestIpl("dt1_21_prop_lift_on")
end)
