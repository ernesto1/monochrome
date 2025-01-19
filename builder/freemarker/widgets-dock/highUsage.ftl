<#import "/lib/panel-round.ftl" as panel>
-- elements of this conky will appear when the corresponding resource usage is high

conky.config = {  
  update_interval = 2,    -- update interval in seconds
  xinerama_head = 1,      -- for multi monitor setups, select monitor to run on: 0,1,2
  double_buffer = true,   -- use double buffering (reduces flicker, may not work for everyone)

  -- window alignment
  <#if system == "desktop"><#assign alignment = "middle_left"><#else><#assign alignment = "middle_right"></#if>
  alignment = '[=alignment]',  -- top|middle|bottom_left|right
  gap_x = 97,
  <#if system == "desktop"><#assign yOffset = 537><#else><#assign yOffset = 227></#if>
  gap_y = [=yOffset],

  -- window settings
  <#assign border = 7,
           lborder = border - 1,
           width = border * 2 + 80>
  minimum_width = [=width],      -- conky will add an extra pixel to this
  maximum_width = [=width],
  minimum_height = 184,
  own_window = true,
  own_window_type = 'desktop',    -- values: desktop (background), panel (bar)

  -- window borders
  draw_borders = false,     -- draw borders around the conky window
  border_width = 1,         -- width of border window in pixels
  border_inner_margin = 0,  -- margin between the border and text in pixels
  border_outer_margin = 0,  -- margin between the border and the edge of the window in pixels
  
  -- transparency configuration
  draw_blended = false,
  own_window_transparent = true,
  own_window_argb_visual = true,    -- turn on transparency
  own_window_argb_value = 255,      -- range from 0 (transparent) to 255 (opaque)
  
  -- miscellanous settings
  imlib_cache_flush_interval = 250,

  -- font settings
  use_xft = false,
  draw_shades = false,      -- black shadow on text (not good if text is black)
  draw_outline = false,     -- black outline around text (not good if text is black)
  -- colors
  default_color = '[=colors.secondary.text]',  -- regular text
  color1 = '[=colors.secondary.labels]'
};

conky.text = [[
# :::::::::::: cpu
<#assign y = 0,
         height = 3+16*3+3>
${if_match ${cpu cpu0} >= [=threshold.cpu - 3]}\
<@panel.panel x=0 y=y height=height width=width color=image.secondaryColor/>
<#assign y = height + 12>
<#assign inputDir = "/tmp/conky",
         us = inputDir + "/system.cpu.us",
         sy = inputDir + "/system.cpu.sy">
${voffset 4}${offset [=border]}${color1}us ${color}${cat [=us]}%${goto 55}${color1}sy${alignr [=lborder]}${color}${cat [=sy]}%
<#assign id = inputDir + "/system.cpu.id",
         wa = inputDir + "/system.cpu.wa">
${voffset 3}${offset [=border]}${color1}id ${color}${cat [=id]}%${goto 55}${color1}wa${alignr [=lborder]}${color}${cat [=wa]}%
${voffset 3}${offset [=border]}${color1}load ${color}${loadavg 1}
${else}\
${voffset 49}\
${endif}\
# :::::::::::: memory
# unable to use ${memperc} or ${mem} due to bug where the value flickers due to the use of top mem variables
${if_match ${memperc} >= [=threshold.mem - 3]}\
<@panel.panel x=0 y=y height=118 width=width color=image.secondaryColor/>
<#assign y += 118>
${voffset 21}${offset [=border]}${color1}used${alignr [=lborder]}${color}${mem}
${voffset 3}${offset [=border]}${color1}free${alignr [=lborder]}${color}${memfree}
${voffset 3}${offset [=border]}${color1}buff${alignr [=lborder]}${color}${buffers}
${voffset 3}${offset [=border]}${color1}cache${alignr [=lborder]}${color}${cached}
${voffset 3}${offset [=border]}${color1}swap${alignr [=lborder]}${color}${swap}
${voffset 3}${offset [=border]}${color1}si${alignr [=lborder]}${color}${cat /tmp/conky/system.swap.read}
${voffset 3}${offset [=border]}${color1}so${alignr [=lborder]}${color}${cat /tmp/conky/system.swap.write}
${endif}\
]];
