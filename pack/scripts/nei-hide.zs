// ====================================================================================
// NEI: SPRYATAT' VYREZANNOE
// Predmety bez retsepta i bez luta - tol'ko zasoryayut spisok NEI i poisk.
// Na igru ne vliyaet: tvorcheskiy rezhim i komandy /give ikh po-prezhnemu vidyat.
// ====================================================================================

// IC2: teleporter, starye vodyanaya mel'nitsa i vetryak (EU v obkhod kinetiki), obychnyy Miner
mods.nei.NEI.hide(<IC2:blockMachine2:0>);
mods.nei.NEI.hide(<IC2:blockGenerator:2>);
mods.nei.NEI.hide(<IC2:blockGenerator:4>);
mods.nei.NEI.hide(<IC2:blockMachine:7>);
// IC2: generator na tvyordom toplive (pechka -> EU) - vyrezan v 1.28.0
mods.nei.NEI.hide(<IC2:blockGenerator>);
// IC2: ekstraktor - vyrezan v 1.57.66 (retsepty - musor ili zakryty drugimi mashinami)
mods.nei.NEI.hide(<IC2:blockMachine:4>);
mods.nei.NEI.hide(<IC2:blockMachine2:10>);  // razlivshchik IC2 (1.57.81)
mods.nei.NEI.hide(<IC2:blockMachine3:1>);   // domennaya pech' IC2 (marten, 1.57.127)
// IC2: vsya vetka tepla HU i parovaya turbina (1.57.190, SPEC A52)
mods.nei.NEI.hide(<IC2:blockHeatGenerator>);
mods.nei.NEI.hide(<IC2:blockHeatGenerator:1>);
mods.nei.NEI.hide(<IC2:blockHeatGenerator:2>);
mods.nei.NEI.hide(<IC2:blockHeatGenerator:3>);
mods.nei.NEI.hide(<IC2:blockMachine2:12>);
mods.nei.NEI.hide(<IC2:blockMachine2:13>);
mods.nei.NEI.hide(<IC2:blockMachine3:0>);
mods.nei.NEI.hide(<IC2:blockKineticGenerator:1>);
mods.nei.NEI.hide(<IC2:itemRecipePart:5>);
mods.nei.NEI.hide(<IC2:itemRecipePart:6>);
mods.nei.NEI.hide(<IC2:itemSteamTurbineBlade>);
mods.nei.NEI.hide(<IC2:itemSteamTurbine>);
// IC2: olovyannye i zolotye kabeli (1.57.190) - prolozhennye stanovyatsya mednymi pri zagruzke mira (zavod.jar, Cables)
mods.nei.NEI.hide(<IC2:itemCable:2>);
mods.nei.NEI.hide(<IC2:itemCable:3>);
mods.nei.NEI.hide(<IC2:itemCable:4>);
mods.nei.NEI.hide(<IC2:itemCable:10>);
mods.nei.NEI.hide(<IC2:itemCable:13>);

// Railcraft: ognennyy kamen' (vechnoe toplivo)
mods.nei.NEI.hide(<Railcraft:firestone.cut>);
mods.nei.NEI.hide(<Railcraft:firestone.refined>);

// TE: tesserakt i ego rama, teleportatsionnaya plita, rezonansnyy taynik

// BiblioCraft: vechnaya pila (zamenena nozhovkoy Zavod)
mods.nei.NEI.hide(<BiblioCraft:item.FramingSaw>);

// Pam's HarvestCraft: rynok (zhivotnye i sazhentsy za izumrudy) - vyrezan (harvestcraft.zs). Obe lovushki est' (silki - s 1.56.83).
// Olenina: silki olenya ne berut, istochnika net (harvestcraft.zs).
// (V KONTsE FAYLA: esli ID Pam's ne sovpadut, upadyot tol'ko etot blok)
mods.nei.NEI.hide(<harvestcraft:market>);
mods.nei.NEI.hide(<harvestcraft:venisonrawItem>);
mods.nei.NEI.hide(<harvestcraft:venisoncookedItem>);

// Flan's WW2: pustynnaya i zimnaya forma v sborku ne vkhodyat (v pake tol'ko pyat' osnovnykh armiy, MobGear).
// BYLO: skrytie 16 nesuschestvuyuschikh predmetov - NPE, ostatok fayla ne vypolnyalsya.
// Armeyskaya forma WW2 (Zavod 1.56.52, A17): retseptov net, tol'ko trofey (MobGear, gvardiya forta) - skryta.
// Kaska russianHelmet - tozhe (zamenena shlemom spetsnaza, flans.zs). Neytral'naya forma - spetsnaz (Flan/zavod_uniform).
mods.nei.NEI.hide(<flansmod:russianHelmet>); mods.nei.NEI.hide(<flansmod:russianCoat>); mods.nei.NEI.hide(<flansmod:russianPants>); mods.nei.NEI.hide(<flansmod:russianBoots>);
mods.nei.NEI.hide(<flansmod:germanHelmet>); mods.nei.NEI.hide(<flansmod:germanCoat>); mods.nei.NEI.hide(<flansmod:germanPants>); mods.nei.NEI.hide(<flansmod:germanBoots>);
mods.nei.NEI.hide(<flansmod:americanHelmet>); mods.nei.NEI.hide(<flansmod:americanCoat>); mods.nei.NEI.hide(<flansmod:americanPants>); mods.nei.NEI.hide(<flansmod:americanBoots>);
mods.nei.NEI.hide(<flansmod:britishHelmet>); mods.nei.NEI.hide(<flansmod:britishCoat>); mods.nei.NEI.hide(<flansmod:britishPants>); mods.nei.NEI.hide(<flansmod:britishBoots>);
mods.nei.NEI.hide(<flansmod:japaneseHelmet>); mods.nei.NEI.hide(<flansmod:japaneseCoat>); mods.nei.NEI.hide(<flansmod:japanesePants>); mods.nei.NEI.hide(<flansmod:japaneseBoots>);

// Zavod: rasstrelyannoe oruzhie (vnutri - samo oruzhie s NBT; bez NBT v spiske NEI - pustyshka)
mods.nei.NEI.hide(<zavod:worn_weapon>);
mods.nei.NEI.hide(<zavod:siege_dirt>);
mods.nei.NEI.hide(<zavod:pulley_belt_0>);
mods.nei.NEI.hide(<zavod:pulley_belt_1>);
mods.nei.NEI.hide(<zavod:pulley_belt_2>);
mods.nei.NEI.hide(<zavod:pulley_belt_3>);
// A53: krashenye konstruktsii, chto ne vlezli v metu
mods.nei.NEI.hide(<zavod:ibeam_green>);
mods.nei.NEI.hide(<zavod:grating_rail_1>);
mods.nei.NEI.hide(<zavod:grating_rail_2>);
mods.nei.NEI.hide(<zavod:grating_rail_3>);
mods.nei.NEI.hide(<zavod:grating_rail_4>);

// B1 (Zavod 1.56.53): generatory bez svoey nishi - retsepty snyaty (v svoikh faylakh), tut skryty.
// IC2: geotermal'nyy, Stirling, kineticheskiy Stirling (teplo -> EU v obkhod para)
mods.nei.NEI.hide(<IC2:blockGenerator:1>);
mods.nei.NEI.hide(<IC2:blockGenerator:8>);
mods.nei.NEI.hide(<IC2:blockKineticGenerator:5>);
// BuildCraft: Stirling. Forestry: torfyanoy i biogazovyy dvigateli, biogenerator
mods.nei.NEI.hide(<BuildCraft|Core:engineBlock:1>);
mods.nei.NEI.hide(<Forestry:engine:1>);
mods.nei.NEI.hide(<Forestry:engine:2>);
mods.nei.NEI.hide(<Forestry:engine:3>);
// Forestry: peregonnyy kub, dozhdevik i ego zaryady (yodnyy, razgonyayuschiy) - vyrezany v 1.57.67
mods.nei.NEI.hide(<Forestry:factory:6>);
mods.nei.NEI.hide(<Forestry:factory:7>);
mods.nei.NEI.hide(<Forestry:iodineCapsule>);
mods.nei.NEI.hide(<Forestry:craftingMaterial:4>);
// Railcraft: parovye dvigateli (dubl' para -> privoda) i parovaya turbina s detalyami (par -> EU - turbina Zavod)
mods.nei.NEI.hide(<Railcraft:machine.beta:7>);
mods.nei.NEI.hide(<Railcraft:machine.beta:8>);
mods.nei.NEI.hide(<Railcraft:machine.beta:9>);
mods.nei.NEI.hide(<Railcraft:machine.alpha:1>);
mods.nei.NEI.hide(<Railcraft:part.turbine.blade>);
mods.nei.NEI.hide(<Railcraft:part.turbine.disk>);
mods.nei.NEI.hide(<Railcraft:part.turbine.rotor>);
// Railcraft: plastiny (prokatka vyrezana v 1.57.217, est' plastiny IC2)
mods.nei.NEI.hide(<Railcraft:part.plate:0>);
mods.nei.NEI.hide(<Railcraft:part.plate:1>);
mods.nei.NEI.hide(<Railcraft:part.plate:2>);
mods.nei.NEI.hide(<Railcraft:part.plate:3>);
mods.nei.NEI.hide(<Railcraft:part.plate:4>);
// Zavod: reduktor parovoy turbiny RC (M35) - bez turbiny RC ne nuzhen
mods.nei.NEI.hide(<zavod:turbine_gear>);
// Zavod: bunker skipa (M22) - vmesto skipa klet' (1.57.112)
mods.nei.NEI.hide(<zavod:skip_loader>);

// Hi-Power (1.56.64): tekstura i rol' = Colt -> ostaetsya Colt; retseptov net (flans.zs)
mods.nei.NEI.hide(<flansmod:hipower>); mods.nei.NEI.hide(<flansmod:hipowerAmmo>);

// Yadovityy poroshok IC2 (1.57.121): shyol tol'ko v Weed-EX, teper' tot na mednom kuporose
mods.nei.NEI.hide(<IC2:itemGrinPowder>);
