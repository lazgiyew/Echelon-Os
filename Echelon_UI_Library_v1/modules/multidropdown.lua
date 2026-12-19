local M={}
function M.Create(lib,c,o,page)
 local wrap=Instance.new("Frame");wrap.Size=UDim2.new(1,0,0,42);wrap.BackgroundTransparency=1;wrap.ClipsDescendants=true;wrap.Parent=page
 local b=Instance.new("TextButton");b.Size=UDim2.new(1,0,0,42);b.BackgroundColor3=lib.Theme.Card;b.Text="";b.Parent=wrap;Instance.new("UICorner",b).CornerRadius=UDim.new(0,7)
 local title=Instance.new("TextLabel");title.BackgroundTransparency=1;title.Position=UDim2.fromOffset(12,0);title.Size=UDim2.new(1,-24,1,0);title.TextColor3=lib.Theme.Text;title.TextSize=12;title.Font=Enum.Font.Gotham;title.TextXAlignment=Enum.TextXAlignment.Left;title.Parent=b
 local options=o.Options or {};local selected={};for _,v in ipairs(o.Default or {})do selected[v]=true end
 local menu=Instance.new("Frame");menu.Position=UDim2.fromOffset(0,46);menu.Size=UDim2.new(1,0,0,0);menu.BackgroundColor3=lib.Theme.Surface;menu.Visible=false;menu.Parent=wrap;Instance.new("UICorner",menu).CornerRadius=UDim.new(0,7)
 local layout=Instance.new("UIListLayout");layout.Padding=UDim.new(0,3);layout.Parent=menu
 local buttons={};local opened=false
 local function refresh()local out={};for _,v in ipairs(options)do if selected[v]then out[#out+1]=tostring(v)end end;title.Text=tostring(o.Title or o.Name or "Multi select").."   ·   "..(#out>0 and table.concat(out,", ")or"None")end
 local function emit()local arr={};for _,v in ipairs(options)do if selected[v]then arr[#arr+1]=v end end;if o.Callback then task.spawn(o.Callback,arr)end end
 local function rebuild()
  for _,v in ipairs(buttons)do v:Destroy()end;buttons={}
  for _,value in ipairs(options)do
   local opt=Instance.new("TextButton");opt.Size=UDim2.new(1,-8,0,29);opt.BackgroundColor3=selected[value]and lib.Options.Accent or lib.Theme.Element;opt.Text=(selected[value]and "✓   "or"      ")..tostring(value);opt.TextColor3=lib.Theme.Text;opt.TextSize=11;opt.Font=Enum.Font.Gotham;opt.Parent=menu;Instance.new("UICorner",opt).CornerRadius=UDim.new(0,5);table.insert(buttons,opt)
   opt.Activated:Connect(function()selected[value]=not selected[value];opt.BackgroundColor3=selected[value]and lib.Options.Accent or lib.Theme.Element;opt.Text=(selected[value]and "✓   "or"      ")..tostring(value);refresh();emit()end)
  end
  menu.Size=UDim2.new(1,0,0,math.min(#options,6)*32+6)
 end
 refresh();rebuild()
 b.Activated:Connect(function()opened=not opened;menu.Visible=opened;wrap.Size=UDim2.new(1,0,0,opened and (48+menu.Size.Y.Offset)or 42)end)
 return {Instance=wrap,Get=function()local a={};for _,v in ipairs(options)do if selected[v]then a[#a+1]=v end end;return a end,Set=function(_,arr)selected={};for _,v in ipairs(arr or {})do selected[v]=true end;refresh();rebuild();emit()end}
end
return M
