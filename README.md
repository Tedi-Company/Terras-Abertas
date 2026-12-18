# Terras-Abertas

## About

Terras Abertas is an open-world sandbox game developed with the Luanti engine.

## Status

🚧 In early development.

## External API Mods

[Mobs REDO api](https://content.luanti.org/packages/TenPlus1/mobs/)  MIT

[multidimensions](https://content.luanti.org/packages/AiTechEye/multidimensions/)  LGPL-2.1-only

[Draconis](https://content.luanti.org/packages/ElCeejo/draconis/)  MIT

[Animalia](https://content.luanti.org/packages/ElCeejo/animalia/)  MIT

[Creatura](https://content.luanti.org/packages/ElCeejo/creatura/)  MIT

[3d_armor](https://content.luanti.org/packages/stu/3d_armor/) LGPL 2.1-Only

[ambience](https://content.luanti.org/packages/TenPlus1/ambience/) MIT

[automobiles_pck](https://content.luanti.org/packages/apercy/automobiles_pck/) MIT

[everness](https://content.luanti.org/packages/SaKeL/everness/) LGPL 2.1-or-later

[fake_lib](https://content.luanti.org/packages/OgelGames/fakelib/) MIT

[sounds](https://content.luanti.org/packages/AntumDeluge/sounds/) MIT

[tmo](https://content.luanti.org/packages/TeufloV/tmo/) LGPL 2.1-Only

[I3](https://content.luanti.org/packages/mt-mods/i3/) MIT

[voxelibre_shader_preset_port](https://content.luanti.org/packages/QBSteve/voxelibre_shader_preset_port/) MIT

[Baunilha](https://content.luanti.org/packages/Mirtilo/baunilha/) CC-BY-SA-4.0.

[Awards](https://content.luanti.org/packages/rubenwardy/awards) MIT

[X Farming](https://content.luanti.org/packages/SaKeL/x_farming/) CC-BY-SA-4.0

[X Mob Core](content.luanti.org/packages/SaKeL/x_mob_core/) MIT

[X Player API](https://content.luanti.org/packages/SaKeL/x_player_api/) LGPL-2.1-or-later  CC-BY-4.0

[X Tumbleweed](https://content.luanti.org/packages/SaKeL/x_tumbleweed/) LGPL-2.1-or-later

· Note: Minor modifications may be made to the [MODS](https://content.luanti.org/packages/?type=mod) to improve game compatibility.

## Minetest Mods (4.0.0PreDev)

The game includes some blocks and items from the default mods: saplings, clay, stairs, player_api, xpanes, mese, doors, flowers, essencial_default_minerals_with_stone, essencial_default_minerals_itens, essencial_default_minerals, essencial_default_blocks_of_minerals, and basic_default_craftitens.

It also utilizes some textures from the default mod, typically prefixed with default_

## Compatibility with the External API Mods

The mod compatibility features were primarily used to eliminate the need for external mod dependencies. I am currently working on compatibility with other mods to improve the player experience, though this is still in the testing phase. I initially relied on AI to help write the compatibility code when I was unsure, but later I shifted to asking the AI questions without having it generate the actual code; now, I am implementing compatibility while removing any dependencies that are difficult to integrate into the game. This text was translated with the help of Google Translate.

## Ultra Shaders

If you think you have a very good mobile phone or PC, change the lines in the game's minetest.conf file to:

fundamentais
enable_shaders = true
enable_bumpmapping = true
enable_generate_normalmaps = false

enable_dynamic_shadows = true
shadow_filters = 2
shadow_map_max_distance = 160
shadow_map_texture_size = 1024

enable_bloom = true
enable_volumetric_lighting = true
tone_mapping = 1

# Musics

"ZigZag" Kevin MacLeod (incompetech.com)
Licenciado sob Creative Commons: Atribuição 4.0
http://creativecommons.org/licenses/by/4.0/