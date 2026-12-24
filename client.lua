-- ZOMBURG startup, shared by both game editions. Keep all object definitions
-- available for exports and observers even when their defaults are opt-in.
local function loadClubExterior(club)
    club.Barrier.Enable(true)
    club.Posters.Enable(AfterHoursNightclubs.Posters, true)
    club.Posters.Enable(AfterHoursNightclubs.Posters.forSale, false)
end

CreateThread(function()
    -- Street-level interiors and the ship at the raid docks.
    Simeon.LoadDefault()
    FranklinAunt.LoadDefault()
    PillboxHospital.Enable(true)
    Ammunations.Details.Enable(Ammunations.Details.hooksClub, true, true)
    StripClub.LoadDefault()
    CargoShip.LoadDefault()

    -- Preserve cleanup of conflicting world states.
    UFO.Hippie.Enable(false)
    UFO.Chiliad.Enable(false)
    UFO.Zancudo.Enable(false)
    RedCarpet.Enable(false)
    NorthYankton.Enable(false)

    -- DevWorldService still has a spawn in Gunrunning. Shelter uses Facility.
    GunrunningBunker.LoadDefault()
    DoomsdayFacility.LoadDefault()

    -- Keep barriers and signs in the raid areas and on nearby approaches.
    loadClubExterior(AfterHoursNightclubs.Mesa)
    loadClubExterior(AfterHoursNightclubs.MissionRow)
    loadClubExterior(AfterHoursNightclubs.Strawberry)
    loadClubExterior(AfterHoursNightclubs.Cypress)
    loadClubExterior(AfterHoursNightclubs.Airport)
    loadClubExterior(AfterHoursNightclubs.Elysian)

    -- Keep street geometry and collision fixes without furnishing remote rooms.
    local build = GetGameBuildNumber()
    if build >= 2060 then
        DiamondCasino.Ipl.Building.Load()
    end
    if build >= 2372 then
        TunerGarage.Ipl.Load()
        TunerMeetup.Ipl.Load()
    end
    if build >= 2699 then
        CriminalEnterpriseSmeonFix.LoadDefault()
    end
    if build >= 2802 then
        DrugWarsFreakshop.Ipl.Exterior.Load()
        DrugWarsGarage.Ipl.Exterior.Load()
        DrugWarsGarage.Banner.Hide()
    end
    if build >= 2944 then
        MercenariesFixes.LoadDefault()
    end
    if build >= 3095 then
        ChopShopCargoShip.LoadDefault()
        ChopShopSalvage.Ipl.Exterior.Load()
    end
    if build >= 3258 then
        SummerOffice.Ipl.Exterior.Load()
    end
    if build >= 3407 then
        AgentsFactory.Ipl.Exterior.Load()
    end
    if build >= 3570 then
        MoneyCarwash.Ipl.Exterior.Load()
        MoneyOffice.Ipl.Exterior.Load()
    end
end)
