local M={}
function M.Create(lib,c,o,page)
 local row=Instance.new("TextButton");row.Size=UDim2.new(1,0,0,48);row.BackgroundColor3=lib.Theme.Card;row.Text="";row.AutoButtonColor=false;row.Parent=page;Instance.new("UICorner",row).CornerRadius=UDim.new(0,7)
 local ic=Instance.new("ImageLabel");ic.BackgroundTransparency=1;ic.Position=UDim2.fromOffset(11,14);ic.Size=UDim2.fromOffset(20,20);ic.Image=tostring(o.Icon or "");ic.ScaleType=Enum.ScaleType.Fit;ic.Parent=row
 local x=o.Icon and 42 or 13
 local title=Instance.new("TextLabel");title.BackgroundTransparency=1;title.Position=UDim2.fromOffset(x,4);title.Size=UDim2.new(1,-100,0,21);title.Text=tostring(o.Title or o.Name or "Toggle");title.TextColor3=lib.Theme.Text;title.TextSize=12;title.Font=Enum.Font.GothamSemibold;title.TextXAlignment=Enum.TextXAlignment.Left;title.Parent=row
 local desc=Instance.new("TextLabel");desc.BackgroundTransparency=1;desc.Position=UDim2.fromOffset(x,25);desc.Size=UDim2.new(1,-100,0,16);desc.Text=tostring(o.Description or "");desc.TextColor3=lib.Theme.Muted;desc.TextSize=10;desc.Font=Enum.Font.Gotham;desc.TextXAlignment=Enum.TextXAlignment.Left;desc.Parent=row
 local track=Instance.new("Frame");track.Size=UDim2.fromOffset(36,19);track.Position=UDim2.new(1,-49,0.5,-9);track.BackgroundColor3=lib.Theme.Stroke;track.Parent=row;Instance.new("UICorner",track).CornerRadius=UDim.new(1,0)
 local knob=Instance.new("Frame");knob.Size=UDim2.fromOffset(13,13);knob.Position=UDim2.fromOffset(3,3);knob.BackgroundColor3=Color3.new(1,1,1);knob.Parent=track;Instance.new("UICorner",knob).CornerRadius=UDim.new(1,0)
 local state=o.Default==true
 local function set(v,fire) state=not not v;track.BackgroundColor3=state and lib.Options.Accent or lib.Theme.Stroke;knob.Position=state and UDim2.new(1,-16,0,3) or UDim2.fromOffset(3,3);if fire~=false and o.Callback then task.spawn(o.Callback,state) end end
 row.Activated:Connect(function()set(not state)end);set(state,false)
 return {Instance=row,Icon=ic,Label=title,Get=function()return state end,Set=function(_,v)set(v,true)end,SetIcon=function(_,v)ic.Image=tostring(v or "")end,SetAccent=function(_,v)if state then track.BackgroundColor3=v end end}
end
return M
