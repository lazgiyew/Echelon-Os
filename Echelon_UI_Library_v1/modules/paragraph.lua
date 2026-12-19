local M={}
function M.Create(lib,c,o,page)
 local f=Instance.new("Frame");f.AutomaticSize=Enum.AutomaticSize.Y;f.Size=UDim2.new(1,0,0,0);f.BackgroundColor3=lib.Theme.Card;f.Parent=page;Instance.new("UICorner",f).CornerRadius=UDim.new(0,7)
 local title=Instance.new("TextLabel");title.BackgroundTransparency=1;title.Position=UDim2.fromOffset(12,8);title.Size=UDim2.new(1,-24,0,20);title.Text=tostring(o.Title or "");title.TextColor3=lib.Theme.Text;title.TextSize=12;title.Font=Enum.Font.GothamBold;title.TextXAlignment=Enum.TextXAlignment.Left;title.Parent=f
 local body=Instance.new("TextLabel");body.BackgroundTransparency=1;body.Position=UDim2.fromOffset(12,o.Title and 30 or 9);body.Size=UDim2.new(1,-24,0,0);body.AutomaticSize=Enum.AutomaticSize.Y;body.Text=tostring(o.Content or o.Description or "");body.TextColor3=lib.Theme.Muted;body.TextSize=11;body.Font=Enum.Font.Gotham;body.TextWrapped=true;body.TextXAlignment=Enum.TextXAlignment.Left;body.TextYAlignment=Enum.TextYAlignment.Top;body.Parent=f
 local pad=Instance.new("UIPadding",f);pad.PaddingBottom=UDim.new(0,9)
 return {Instance=f,Set=function(_,v)body.Text=tostring(v)end}
end
return M
