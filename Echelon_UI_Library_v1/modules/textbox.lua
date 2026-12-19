local M={}
function M.Create(lib,c,o,page)
 local box=Instance.new("TextBox");box.Size=UDim2.new(1,0,0,o.Height or 100);box.BackgroundColor3=lib.Theme.Card;box.TextColor3=lib.Theme.Text;box.PlaceholderColor3=lib.Theme.Muted;box.PlaceholderText=tostring(o.Placeholder or "Write something...");box.Text=tostring(o.Default or "");box.ClearTextOnFocus=false;box.TextSize=12;box.Font=Enum.Font.Gotham;box.TextXAlignment=Enum.TextXAlignment.Left;box.TextYAlignment=Enum.TextYAlignment.Top;box.TextWrapped=true;box.MultiLine=true;box.Parent=page;Instance.new("UICorner",box).CornerRadius=UDim.new(0,7)
 local pad=Instance.new("UIPadding",box);pad.PaddingLeft=UDim.new(0,12);pad.PaddingRight=UDim.new(0,12);pad.PaddingTop=UDim.new(0,10)
 box.FocusLost:Connect(function(enter)if o.Callback then task.spawn(o.Callback,box.Text,enter)end end)
 return {Instance=box,Get=function()return box.Text end,Set=function(_,v)box.Text=tostring(v)end}
end
return M
