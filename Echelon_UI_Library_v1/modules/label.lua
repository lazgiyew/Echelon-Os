local M={}
function M.Create(lib,c,o,page)
 local l=Instance.new("TextLabel");l.Size=UDim2.new(1,0,0,o.Height or 28);l.BackgroundTransparency=1;l.Text=tostring(o.Text or o.Title or "Label");l.TextColor3=o.Color or lib.Theme.Muted;l.TextSize=o.TextSize or 11;l.Font=Enum.Font.Gotham;l.TextXAlignment=Enum.TextXAlignment.Left;l.Parent=page
 return {Instance=l,Set=function(_,v)l.Text=tostring(v)end}
end
return M
