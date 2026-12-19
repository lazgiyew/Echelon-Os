local M={}
function M.Create(lib,c,o,page)
 local wrap=Instance.new("Frame");wrap.Size=UDim2.new(1,0,0,42);wrap.BackgroundTransparency=1;wrap.ClipsDescendants=true;wrap.Parent=page
 local b=Instance.new("TextButton");b.Size=UDim2.new(1,0,0,42);b.BackgroundColor3=lib.Theme.Card;b.Text="";b.AutoButtonColor=false;b.Parent=wrap;Instance.new("UICorner",b).CornerRadius=UDim.new(0,7)
 local title=Instance.new("TextLabel");title.BackgroundTransparency=1;title.Position=UDim2.fromOffset(12,0);title.Size=UDim2.new(1,-42,1,0);title.TextColor3=lib.Theme.Text;title.TextSize=12;title.Font=Enum.Font.Gotham;title.TextXAlignment=Enum.TextXAlignment.Left;title.Parent=b
 local arrow=Instance.new("TextLabel");arrow.BackgroundTransparency=1;arrow.Position=UDim2.new(1,-32,0,0);arrow.Size=UDim2.fromOffset(22,42);arrow.Text="⌄";arrow.TextColor3=lib.Theme.Muted;arrow.TextSize=16;arrow.Parent=b
 local values=o.Options or {};local selected=o.Default or values[1];local opened=false;local optionButtons={}
 local menu=Instance.new("Frame");menu.Position=UDim2.fromOffset(0,46);menu.Size=UDim2.new(1,0,0,0);menu.BackgroundColor3=lib.Theme.Surface;menu.Visible=false;menu.Parent=wrap;Instance.new("UICorner",menu).CornerRadius=UDim.new(0,7)
 local layout=Instance.new("UIListLayout");layout.Padding=UDim.new(0,3);layout.Parent=menu
 local function refresh()title.Text=tostring(o.Title or o.Name or "Dropdown").."   ·   "..tostring(selected or "Select")end;refresh()
 local function rebuild()
  for _,v in ipairs(optionButtons)do v:Destroy()end;optionButtons={}
  for _,value in ipairs(values)do
   local opt=Instance.new("TextButton");opt.Size=UDim2.new(1,-8,0,29);opt.Position=UDim2.fromOffset(4,0);opt.BackgroundColor3=(value==selected)and lib.Options.Accent or lib.Theme.Element;opt.Text=tostring(value);opt.TextColor3=lib.Theme.Text;opt.TextSize=11;opt.Font=Enum.Font.Gotham;opt.Parent=menu;Instance.new("UICorner",opt).CornerRadius=UDim.new(0,5);table.insert(optionButtons,opt)
   opt.Activated:Connect(function()selected=value;refresh();opened=false;menu.Visible=false;wrap.Size=UDim2.new(1,0,0,42);if o.Callback then task.spawn(o.Callback,selected)end end)
  end
  menu.Size=UDim2.new(1,0,0,math.min(#values,6)*32+6)
 end
 rebuild()
 b.Activated:Connect(function()opened=not opened;menu.Visible=opened;wrap.Size=UDim2.new(1,0,0,opened and (48+menu.Size.Y.Offset)or 42);arrow.Text=opened and "⌃"or"⌄"end)
 return {Instance=wrap,Get=function()return selected end,Set=function(_,v)selected=v;refresh();rebuild()end,SetOptions=function(_,v)values=v or {};selected=values[1];refresh();rebuild()end}
end
return M
