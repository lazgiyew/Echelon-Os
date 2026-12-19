local M={}
function M.Create(lib,c,o,page)
 local row=Instance.new("Frame");row.Size=UDim2.new(1,0,0,66);row.BackgroundColor3=lib.Theme.Card;row.Parent=page;Instance.new("UICorner",row).CornerRadius=UDim.new(0,7)
 local title=Instance.new("TextLabel");title.BackgroundTransparency=1;title.Position=UDim2.fromOffset(12,5);title.Size=UDim2.new(1,-90,0,22);title.Text=tostring(o.Title or o.Name or "Slider");title.TextColor3=lib.Theme.Text;title.TextSize=12;title.Font=Enum.Font.GothamSemibold;title.TextXAlignment=Enum.TextXAlignment.Left;title.Parent=row
 local val=Instance.new("TextLabel");val.BackgroundTransparency=1;val.Position=UDim2.new(1,-76,0,5);val.Size=UDim2.fromOffset(62,22);val.TextColor3=lib.Theme.Muted;val.TextSize=11;val.Font=Enum.Font.Gotham;val.Text= tostring(o.Default or o.Min or 0);val.Parent=row
 local bar=Instance.new("TextButton");bar.Text="";bar.AutoButtonColor=false;bar.Position=UDim2.new(0,12,0,39);bar.Size=UDim2.new(1,-24,0,8);bar.BackgroundColor3=lib.Theme.Stroke;bar.Parent=row;Instance.new("UICorner",bar).CornerRadius=UDim.new(1,0)
 local fill=Instance.new("Frame");fill.BackgroundColor3=lib.Options.Accent;fill.Size=UDim2.new(0,0,1,0);fill.Parent=bar;Instance.new("UICorner",fill).CornerRadius=UDim.new(1,0)
 local min,max=tonumber(o.Min) or 0,tonumber(o.Max) or 100;local step=tonumber(o.Step) or 1;local value=math.clamp(tonumber(o.Default) or min,min,max);local dragging=false
 local function set(v,fire)value=math.clamp(min+math.floor(((v-min)/step)+0.5)*step,min,max);local ratio=(value-min)/math.max(max-min,0.00001);fill.Size=UDim2.new(ratio,0,1,0);val.Text=tostring(value)..tostring(o.Suffix or "");if fire~=false and o.Callback then task.spawn(o.Callback,value)end end
 local function update(x)set(min+(max-min)*math.clamp((x-bar.AbsolutePosition.X)/math.max(bar.AbsoluteSize.X,1),0,1))end
 bar.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dragging=true;update(i.Position.X)end end)
 local move=game:GetService("UserInputService").InputChanged:Connect(function(i)if dragging and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch)then update(i.Position.X)end end)
 local endc=game:GetService("UserInputService").InputEnded:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dragging=false end end)
 set(value,false)
 return {Instance=row,Get=function()return value end,Set=function(_,v)set(tonumber(v) or min,true)end,SetAccent=function(_,v)fill.BackgroundColor3=v end,Disconnect=function()move:Disconnect();endc:Disconnect();end}
end
return M
