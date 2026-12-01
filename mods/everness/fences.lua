--[[
    Everness. Never ending discovery in Everness mapgen.
    Copyright (C) 2025 SaKeL

    This library is free software; you can redistribute it and/or
    modify it under the terms of the GNU Lesser General Public
    License as published by the Free Software Foundation; either
    version 2.1 of the License, or (at your option) any later version.

    This library is distributed in the hope that it will be useful,
    but WITHOUT ANY WARRANTY; without even the implied warranty of
    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
    Lesser General Public License for more details.

--]]

local S = core.get_translator(core.get_current_modname())

-- DIMENSÕES PADRÃO DE CAIXA DE NÓ PARA TRILHOS (FENCE RAILS)
local fence_rail_box = {
    type = "fixed",
    fixed = {-1/2, 1/8, -1/16, 1/2, 1/4, 1/16},
}

-- DIMENSÕES PADRÃO DE CAIXA DE NÓ PARA POSTES DE LUZ (MESE POST LIGHTS)
local mese_post_box = {
    type = "fixed",
    fixed = {-2/16, -8/16, -2/16, 2/16, 8/16, 2/16},
}

-- ==========================================
-- 1. DRY WOOD
-- ==========================================

minetest.register_node("everness:fence_dry_wood", {
    description = S("Dry Wood Fence"),
    drawtype = "fencelike",
    tiles = {"everness_fence_dry_wood.png"},
    inventory_image = "default_fence_overlay.png^everness_dry_wood.png^default_fence_overlay.png^[makealpha:255,126,126",
    wield_image = "default_fence_overlay.png^everness_dry_wood.png^default_fence_overlay.png^[makealpha:255,126,126",
    paramtype = "light",
    is_ground_content = false,
    selection_box = {
        type = "fixed",
        fixed = {-1/8, -1/2, -1/8, 1/8, 1/2, 1/8},
    },
    collision_box = {
        type = "fixed",
        fixed = {-1/8, -1/2, -1/8, 1/8, 1/2, 1/8},
    },
    groups = { choppy = 2, oddly_breakable_by_hand = 2, flammable = 2, fence = 1 },
    sounds = Everness.node_sound_wood_defaults()
})

minetest.register_node('everness:fence_rail_dry_wood', {
    description = S('Dry Wood Fence Rail'),
    drawtype = "nodebox",
    paramtype = "light",
    tiles = {'everness_fence_rail_dry_wood.png^[transformR90'},
    inventory_image = 'default_fence_rail_overlay.png^everness_dry_wood.png^default_fence_rail_overlay.png^[makealpha:255,126,126',
    wield_image = 'default_fence_rail_overlay.png^everness_dry_wood.png^default_fence_rail_overlay.png^[makealpha:255,126,126',
    node_box = fence_rail_box,
    groups = { choppy = 2, oddly_breakable_by_hand = 2, flammable = 2, fence_rail = 1 },
    sounds = Everness.node_sound_wood_defaults()
})

minetest.register_node('everness:mese_post_light_dry_wood', {
    description = S('Dry Wood Mese Post Light'),
    drawtype = "nodebox",
    paramtype = "light",
    tiles = {
        "default_mese_post_light_top.png",
        "everness_fence_dry_wood.png^[transformFY",
        "default_mese_post_light_side.png",
        "default_mese_post_light_side.png",
        "everness_fence_dry_wood.png^[transformFY",
        "everness_fence_dry_wood.png^[transformFY",
    },
    node_box = mese_post_box,
    light_source = minetest.LIGHT_MAX,
    sunlight_propagates = true,
    groups = {choppy = 2, oddly_breakable_by_hand = 2, flammable = 2},
})

-- ==========================================
-- 2. BAMBOO WOOD
-- ==========================================

minetest.register_node('everness:fence_bamboo_wood', {
    description = S('Bamboo Wood Fence'),
    drawtype = "fencelike",
    tiles = {'everness_fence_bamboo_wood.png'},
    inventory_image = 'default_fence_overlay.png^everness_dry_bamboo_block_side.png^default_fence_overlay.png^[makealpha:255,126,126',
    wield_image = 'default_fence_overlay.png^everness_dry_bamboo_block_side.png^default_fence_overlay.png^[makealpha:255,126,126',
    paramtype = "light",
    is_ground_content = false,
    selection_box = {
        type = "fixed",
        fixed = {-1/8, -1/2, -1/8, 1/8, 1/2, 1/8},
    },
    collision_box = {
        type = "fixed",
        fixed = {-1/8, -1/2, -1/8, 1/8, 1/2, 1/8},
    },
    groups = { choppy = 2, oddly_breakable_by_hand = 2, flammable = 2, fence = 1 },
    sounds = Everness.node_sound_wood_defaults()
})

minetest.register_node('everness:fence_rail_bamboo_wood', {
    description = S('Bamboo Wood Fence Rail'),
    drawtype = "nodebox",
    paramtype = "light",
    tiles = {'everness_fence_rail_bamboo_wood.png^[transformR90'},
    inventory_image = 'default_fence_rail_overlay.png^everness_dry_bamboo_block_side.png^default_fence_rail_overlay.png^[makealpha:255,126,126',
    wield_image = 'default_fence_rail_overlay.png^everness_dry_bamboo_block_side.png^default_fence_rail_overlay.png^[makealpha:255,126,126',
    node_box = fence_rail_box,
    groups = { choppy = 2, oddly_breakable_by_hand = 2, flammable = 2, fence_rail = 1 },
    sounds = Everness.node_sound_wood_defaults()
})

minetest.register_node('everness:mese_post_light_bamboo_wood', {
    description = S('Bamboo Wood Mese Post Light'),
    drawtype = "nodebox",
    paramtype = "light",
    tiles = {
        "default_mese_post_light_top.png",
        "everness_fence_bamboo_wood.png^[transformFY",
        "default_mese_post_light_side.png",
        "default_mese_post_light_side.png",
        "everness_fence_bamboo_wood.png^[transformFY",
        "everness_fence_bamboo_wood.png^[transformFY",
    },
    node_box = mese_post_box,
    light_source = minetest.LIGHT_MAX,
    sunlight_propagates = true,
    groups = { choppy = 2, oddly_breakable_by_hand = 2, flammable = 2 },
})

-- ==========================================
-- 3. CRYSTAL WOOD
-- ==========================================

minetest.register_node('everness:fence_crystal_wood', {
    description = S('Crystal Wood Fence'),
    drawtype = "fencelike",
    tiles = {'everness_fence_crystal_wood.png'},
    inventory_image = 'default_fence_overlay.png^everness_crystal_wood.png^default_fence_overlay.png^[makealpha:255,126,126',
    wield_image = 'default_fence_overlay.png^everness_crystal_wood.png^default_fence_overlay.png^[makealpha:255,126,126',
    paramtype = "light",
    is_ground_content = false,
    selection_box = {
        type = "fixed",
        fixed = {-1/8, -1/2, -1/8, 1/8, 1/2, 1/8},
    },
    collision_box = {
        type = "fixed",
        fixed = {-1/8, -1/2, -1/8, 1/8, 1/2, 1/8},
    },
    groups = { choppy = 2, oddly_breakable_by_hand = 2, flammable = 2, fence = 1 },
    sounds = Everness.node_sound_wood_defaults()
})

minetest.register_node('everness:fence_rail_crystal_wood', {
    description = S('Crystal Wood Fence Rail'),
    drawtype = "nodebox",
    paramtype = "light",
    tiles = {'everness_fence_rail_crystal_wood.png^[transformR90'},
    inventory_image = 'default_fence_rail_overlay.png^everness_crystal_wood.png^default_fence_rail_overlay.png^[makealpha:255,126,126',
    wield_image = 'default_fence_rail_overlay.png^everness_crystal_wood.png^default_fence_rail_overlay.png^[makealpha:255,126,126',
    node_box = fence_rail_box,
    groups = { choppy = 2, oddly_breakable_by_hand = 2, flammable = 2, fence_rail = 1 },
    sounds = Everness.node_sound_wood_defaults()
})

minetest.register_node('everness:mese_post_light_crystal_wood', {
    description = S('Crystal Wood Mese Post Light'),
    drawtype = "nodebox",
    paramtype = "light",
    tiles = {
        "default_mese_post_light_top.png",
        "everness_fence_crystal_wood.png^[transformFY",
        "default_mese_post_light_side.png",
        "default_mese_post_light_side.png",
        "everness_fence_crystal_wood.png^[transformFY",
        "everness_fence_crystal_wood.png^[transformFY",
    },
    node_box = mese_post_box,
    light_source = minetest.LIGHT_MAX,
    sunlight_propagates = true,
    groups = { choppy = 2, oddly_breakable_by_hand = 2, flammable = 2 },
})

-- ==========================================
-- 4. PALM WOOD
-- ==========================================

minetest.register_node('everness:fence_palm_wood', {
    description = S('Palm Wood Fence'),
    drawtype = "fencelike",
    tiles = {'everness_fence_palm_wood.png'},
    inventory_image = 'default_fence_overlay.png^everness_palm_tree_wood.png^default_fence_overlay.png^[makealpha:255,126,126',
    wield_image = 'default_fence_overlay.png^everness_palm_tree_wood.png^default_fence_overlay.png^[makealpha:255,126,126',
    paramtype = "light",
    is_ground_content = false,
    selection_box = {
        type = "fixed",
        fixed = {-1/8, -1/2, -1/8, 1/8, 1/2, 1/8},
    },
    collision_box = {
        type = "fixed",
        fixed = {-1/8, -1/2, -1/8, 1/8, 1/2, 1/8},
    },
    groups = { choppy = 2, oddly_breakable_by_hand = 2, flammable = 2, fence = 1 },
    sounds = Everness.node_sound_wood_defaults()
})

minetest.register_node('everness:fence_rail_palm_wood', {
    description = S('Palm Wood Fence Rail'),
    drawtype = "nodebox",
    paramtype = "light",
    tiles = {'everness_fence_rail_palm_wood.png^[transformR90'},
    inventory_image = 'default_fence_rail_overlay.png^everness_palm_tree_wood.png^default_fence_rail_overlay.png^[makealpha:255,126,126',
    wield_image = 'default_fence_rail_overlay.png^everness_palm_tree_wood.png^default_fence_rail_overlay.png^[makealpha:255,126,126',
    node_box = fence_rail_box,
    groups = { choppy = 2, oddly_breakable_by_hand = 2, flammable = 2, fence_rail = 1 },
    sounds = Everness.node_sound_wood_defaults()
})

minetest.register_node('everness:mese_post_light_palm_wood', {
    description = S('Palm Wood Mese Post Light'),
    drawtype = "nodebox",
    paramtype = "light",
    tiles = {
        "default_mese_post_light_top.png",
        "everness_fence_palm_wood.png^[transformFY",
        "default_mese_post_light_side.png",
        "default_mese_post_light_side.png",
        "everness_fence_palm_wood.png^[transformFY",
        "everness_fence_palm_wood.png^[transformFY",
    },
    node_box = mese_post_box,
    light_source = minetest.LIGHT_MAX,
    sunlight_propagates = true,
    groups = { choppy = 2, oddly_breakable_by_hand = 2, flammable = 2 },
})
-- ==========================================
-- 5. CORAL WOOD
-- ==========================================

minetest.register_node('everness:fence_coral_wood', {
    description = S('Coral Wood Fence'),
    drawtype = "fencelike",
    tiles = {'everness_fence_coral_wood.png'},
    inventory_image = 'default_fence_overlay.png^everness_fence_coral_wood.png^default_fence_overlay.png^[makealpha:255,126,126',
    wield_image = 'default_fence_overlay.png^everness_fence_coral_wood.png^default_fence_overlay.png^[makealpha:255,126,126',
    paramtype = "light",
    is_ground_content = false,
    selection_box = {
        type = "fixed",
        fixed = {-1/8, -1/2, -1/8, 1/8, 1/2, 1/8},
    },
    collision_box = {
        type = "fixed",
        fixed = {-1/8, -1/2, -1/8, 1/8, 1/2, 1/8},
    },
    groups = { choppy = 2, oddly_breakable_by_hand = 2, flammable = 2, fence = 1 },
    sounds = Everness.node_sound_wood_defaults()
})
minetest.register_node('everness:fence_rail_coral_wood', {
    description = S('Coral Wood Fence Rail'),
    drawtype = "nodebox",
    paramtype = "light",
    tiles = {'everness_fence_rail_coral_wood.png^[transformR90'},
    inventory_image = 'default_fence_rail_overlay.png^everness_fence_coral_wood.png^default_fence_rail_overlay.png^[makealpha:255,126,126',
    wield_image = 'default_fence_rail_overlay.png^everness_fence_coral_wood.png^default_fence_rail_overlay.png^[makealpha:255,126,126',
    node_box = fence_rail_box,
    groups = { choppy = 2, oddly_breakable_by_hand = 2, flammable = 2, fence_rail = 1 },
    sounds = Everness.node_sound_wood_defaults()
})
minetest.register_node('everness:mese_post_light_coral_wood', {
    description = S('Coral Wood Mese Post Light'),
    drawtype = "nodebox",
    paramtype = "light",
    tiles = {
        "default_mese_post_light_top.png",
        "everness_fence_coral_wood.png^[transformFY",
        "default_mese_post_light_side.png",
        "default_mese_post_light_side.png",
        "everness_fence_coral_wood.png^[transformFY",
        "everness_fence_coral_wood.png^[transformFY",
    },
    node_box = mese_post_box,
    light_source = minetest.LIGHT_MAX,
    sunlight_propagates = true,
    groups = { choppy = 2, oddly_breakable_by_hand = 2, flammable = 2 },
})
-- ==========================================
-- 6. LAVA TREE WOOD
-- ==========================================
minetest.register_node('everness:fence_lava_tree_wood', {
    description = S('Lava Tree Wood Fence'),
    drawtype = "fencelike",
    tiles = {'everness_lava_tree_wood.png'},
    inventory_image = 'default_fence_overlay.png^everness_lava_tree_wood.png^default_fence_overlay.png^[makealpha:255,126,126',
    wield_image = 'default_fence_overlay.png^everness_lava_tree_wood.png^default_fence_overlay.png^[makealpha:255,126,126',
    paramtype = "light",
    is_ground_content = false,
    selection_box = {
        type = "fixed",
        fixed = {-1/8, -1/2, -1/8, 1/8, 1/2, 1/8},
    },
    collision_box = {
        type = "fixed",
        fixed = {-1/8, -1/2, -1/8, 1/8, 1/2, 1/8},
    },
    groups = { choppy = 2, oddly_breakable_by_hand = 2, flammable = 2, fence = 1 },
    sounds = Everness.node_sound_wood_defaults()
})
minetest.register_node('everness:fence_rail_lava_tree_wood', {
    description = S('Lava Tree Wood Fence Rail'),
    drawtype = "nodebox",
    paramtype = "light",
    tiles = {'everness_lava_tree_wood.png^[transformR90'},
    inventory_image = 'default_fence_rail_overlay.png^everness_lava_tree_wood.png^default_fence_rail_overlay.png^[makealpha:255,126,126',
    wield_image = 'default_fence_rail_overlay.png^everness_lava_tree_wood.png^default_fence_rail_overlay.png^[makealpha:255,126,126',
    node_box = fence_rail_box,
    groups = { choppy = 2, oddly_breakable_by_hand = 2, flammable = 2, fence_rail = 1 },
    sounds = Everness.node_sound_wood_defaults()
})
minetest.register_node('everness:mese_post_light_lava_tree_wood', {
    description = S('Lava Tree Wood Mese Post Light'),
    drawtype = "nodebox",
    paramtype = "light",
    tiles = {
        "default_mese_post_light_top.png",
        "everness_lava_tree_wood.png^[transformFY",
        "default_mese_post_light_side.png",
        "default_mese_post_light_side.png",
        "everness_lava_tree_wood.png^[transformFY",
        "everness_lava_tree_wood.png^[transformFY",
    },
    node_box = mese_post_box,
    light_source = minetest.LIGHT_MAX,
    sunlight_propagates = true,
    groups = { choppy = 2, oddly_breakable_by_hand = 2, flammable = 2 },
})
