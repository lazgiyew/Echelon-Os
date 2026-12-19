local M={}
function M.Create(lib,c,o,page)
 local f=Instance.new("Frame");f.Size=UDim2.new(1,0,0,48);f.BackgroundColor3=lib.Theme.Card;f.Parent=page;Instance.new("UICorner",f).CornerRadius=UDim.new(0,7)
 local title=Instance.new("TextLabel");title.BackgroundTransparency=1;title.Position=UDim2.fromOffset(12,3);title.Size=UDim2.new(1,-24,0,18);title.Text=tostring(o.Title or "Progress");title.TextColor3=lib.Theme.Text;title.TextSize=11;title.Font=Enum.Font.Gotham;title.TextXAlignment=Enum.TextXAlignment.Left;title.Parent=f
 local bar=Instance.new("Frame");bar.Position=UDim2.fromOffset(12,27);bar.Size=UDim2.new(1,-24,0,8);bar.BackgroundColor3=lib.Theme.Stroke;bar.Parent=f;Instance.new("UICorner",bar).CornerRadius=UDim.new(1,0)
 local fill=Instance.new("Frame");fill.BackgroundColor3=lib.Options.Accent;fill.Size=UDim2.new(math.clamp(tonumber(o.Value)or 0,0,100)/100,0,1,0);fill.Parent=bar;Instance.new("UICorner",fill).CornerRadius=UDim.new(1,0)
 return {Instance=f,Set=function(_,v)fill.Size=UDim2.new(math.clamp(tonumber(v)or 0,0,100)/100,0,1,0)end,SetAccent=function(_,v)fill.BackgroundColor3=v end}
end
return M
