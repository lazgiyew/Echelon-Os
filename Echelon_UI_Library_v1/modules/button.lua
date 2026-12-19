local M={}
function M.Create(lib,container,o,page)
 local b=Instance.new("TextButton");b.Size=UDim2.new(1,0,0,40);b.BackgroundColor3=lib.Options.Accent;b.BackgroundTransparency=0.12;b.Text="";b.AutoButtonColor=true;b.Parent=page
 Instance.new("UICorner",b).CornerRadius=UDim.new(0,7)
 local ic=Instance.new("ImageLabel");ic.BackgroundTransparency=1;ic.Position=UDim2.fromOffset(12,10);ic.Size=UDim2.fromOffset(20,20);ic.Image=tostring(o.Icon or "");ic.ScaleType=Enum.ScaleType.Fit;ic.Parent=b
 local title=Instance.new("TextLabel");title.BackgroundTransparency=1;title.Position=UDim2.fromOffset(o.Icon and 42 or 13,0);title.Size=UDim2.new(1,-55,1,0);title.Text=tostring(o.Title or o.Name or "Button");title.TextColor3=Color3.new(1,1,1);title.TextSize=o.TextSize or 12;title.Font=Enum.Font.GothamSemibold;title.TextXAlignment=Enum.TextXAlignment.Left;title.Parent=b
 b.Activated:Connect(function() if o.Callback then task.spawn(o.Callback) end end)
 return {Instance=b,Icon=ic,Label=title,SetText=function(_,v) title.Text=tostring(v) end,SetIcon=function(_,v) ic.Image=tostring(v or "") end,SetAccent=function(_,v)b.BackgroundColor3=v end}
end
return M
