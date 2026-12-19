local M={}
function M.Create(lib,c,o,page)
 local row=Instance.new("TextButton");row.Size=UDim2.new(1,0,0,42);row.BackgroundColor3=lib.Theme.Card;row.Text="";row.Parent=page;Instance.new("UICorner",row).CornerRadius=UDim.new(0,7)
 local title=Instance.new("TextLabel");title.BackgroundTransparency=1;title.Position=UDim2.fromOffset(12,0);title.Size=UDim2.new(1,-65,1,0);title.Text=tostring(o.Title or "Color");title.TextColor3=lib.Theme.Text;title.TextSize=12;title.Font=Enum.Font.Gotham;title.TextXAlignment=Enum.TextXAlignment.Left;title.Parent=row
 local swatch=Instance.new("Frame");swatch.Size=UDim2.fromOffset(32,22);swatch.Position=UDim2.new(1,-45,0.5,-11);swatch.BackgroundColor3=o.Default or lib.Options.Accent;swatch.Parent=row;Instance.new("UICorner",swatch).CornerRadius=UDim.new(0,5)
 local colors=o.Colors or {Color3.fromRGB(51,95,255),Color3.fromRGB(140,82,255),Color3.fromRGB(38,180,100),Color3.fromRGB(235,64,82),Color3.fromRGB(240,140,50),Color3.fromRGB(0,190,220)}
 local index=1;local color=o.Default or colors[1]
 row.Activated:Connect(function()index=index%#colors+1;color=colors[index];swatch.BackgroundColor3=color;if o.Callback then task.spawn(o.Callback,color)end end)
 return {Instance=row,Get=function()return color end,Set=function(_,v)color=v;swatch.BackgroundColor3=v;if o.Callback then task.spawn(o.Callback,v)end end}
end
return M
