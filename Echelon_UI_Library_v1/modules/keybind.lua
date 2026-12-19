local M={}
function M.Create(lib,c,o,page)
 local b=Instance.new("TextButton");b.Size=UDim2.new(1,0,0,42);b.BackgroundColor3=lib.Theme.Card;b.Text="";b.AutoButtonColor=false;b.Parent=page;Instance.new("UICorner",b).CornerRadius=UDim.new(0,7)
 local title=Instance.new("TextLabel");title.BackgroundTransparency=1;title.Position=UDim2.fromOffset(12,0);title.Size=UDim2.new(1,-100,1,0);title.Text=tostring(o.Title or o.Name or "Keybind");title.TextColor3=lib.Theme.Text;title.TextSize=12;title.Font=Enum.Font.Gotham;title.TextXAlignment=Enum.TextXAlignment.Left;title.Parent=b
 local key=o.Default or Enum.KeyCode.Unknown
 local keyLabel=Instance.new("TextLabel");keyLabel.BackgroundColor3=lib.Theme.Element;keyLabel.Position=UDim2.new(1,-87,0.5,-13);keyLabel.Size=UDim2.fromOffset(75,26);keyLabel.Text=key.Name;keyLabel.TextColor3=lib.Theme.Muted;keyLabel.TextSize=11;keyLabel.Font=Enum.Font.Gotham;keyLabel.Parent=b;Instance.new("UICorner",keyLabel).CornerRadius=UDim.new(0,5)
 local listening=false;local conn=game:GetService("UserInputService").InputBegan:Connect(function(input,processed)if listening and input.UserInputType==Enum.UserInputType.Keyboard then key=input.KeyCode;listening=false;keyLabel.Text=key.Name elseif not processed and not listening and input.KeyCode==key and o.Callback then task.spawn(o.Callback,key)end end)
 b.Activated:Connect(function()listening=true;keyLabel.Text="..."end)
 return {Instance=b,Get=function()return key end,Set=function(_,v)key=v;keyLabel.Text=key.Name end,Disconnect=function()conn:Disconnect()end}
end
return M
