<#import "/lib/panel-round.ftl" as panel>
<#if device == "laptop">
<@outputFileDirective filename="memory">
-- shows the top 6 memory hungry applications

conky.config = {  
  update_interval = 1.5,  -- update interval in seconds
  xinerama_head = 1,      -- for multi monitor setups, select monitor to run on: 0,1,2
  double_buffer = true,   -- use double buffering (reduces flicker, may not work for everyone)

  -- window alignment
  alignment = 'bottom_middle',  -- top|middle|bottom_left|middle|right
  gap_x = [=1+49*6],<#-- align characters in the conky with the characters on the panel below -->
  gap_y = [=23+6],        -- panel height is 23px

  -- window settings
  <#assign width = 6+29*6+6+7*6+6>
  minimum_width = [=width],       -- conky will add an extra pixel to this
  maximum_width = [=width],
  <#assign height = 3+16*6+4>
  minimum_height = [=height],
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
  top_name_verbose = true,
  top_name_width = 28,              -- conky adds 1 extra character to this

  -- font settings
  use_xft = false,
  draw_shades = false,      -- black shadow on text (not good if text is black)
  draw_outline = false,     -- black outline around text (not good if text is black)
  -- colors
  default_color = '[=colors.text]',  -- regular text
  color1 = '[=colors.labels]'
};

conky.text = [[
<@panel.panel x=0 y=0 height=height width=width color=image.primaryyColor/>
${voffset 1}\
<#list 1..6 as x>
${voffset 3}${offset 6}${color}${top_mem name [=x]}${alignr 6}${top_mem mem_res [=x]}
</#list>
]];
</@outputFileDirective>
</#if>
