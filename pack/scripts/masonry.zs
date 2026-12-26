// ====================================================================================
// A53 (docs/masonry.md): kirpich i poly. Krasnyy silikatnyy i shlakovyy - v parovom avtoklave (kod moda).
// Stupeni, plity, sklony - Carpenter's Blocks (oblozhka lyubym blokom), svoikh ne zavodim.
// ====================================================================================
val hammer = <ore:craftingToolForgeHammer>;

// Ryadovoy kirpich: glina s peskom (otoshchitel'), vchetvero men'she gliny, chem u vanil'nogo. Tol'ko steny - v pechi ne idyot.
recipes.addShapeless(<zavod:raw_common_brick> * 4, [<minecraft:clay_ball>, <minecraft:clay_ball>, <minecraft:clay_ball>, <minecraft:clay_ball>, <ore:sand>, <ore:sand>, <ore:sand>, <ore:sand>]);
furnace.addRecipe(<zavod:common_brick>, <zavod:raw_common_brick>);

// Bruschatka: bulyzhnik kolyut molotom
recipes.addShapeless(<zavod:sett> * 4, [<minecraft:cobblestone>, <minecraft:cobblestone>, <minecraft:cobblestone>, <minecraft:cobblestone>, hammer]);
// Trotuarnaya plitka: ta zhe izvestkovo-peschanaya massa, chto silikatnyy kirpich
recipes.addShaped(<zavod:paving_slab> * 4, [[<zavod:silicate_brick>, <zavod:silicate_brick>], [<zavod:silicate_brick>, <zavod:silicate_brick>]]);
// Metlakhskaya: terrakota - obozhzhyonnaya glina, krem - silikatnyy kirpich
recipes.addShaped(<zavod:metlakh> * 4, [[<minecraft:brick>, <zavod:silicate_brick>], [<zavod:silicate_brick>, <minecraft:brick>]]);
// Riflyonyy list: nasechka po stal'nomu listu
recipes.addShapeless(<zavod:checker_plate>, [<zavod:sheet_metal:1>, hammer]);
