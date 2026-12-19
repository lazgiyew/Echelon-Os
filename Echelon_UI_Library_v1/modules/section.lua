local M={}
function M.Create(lib,c,o,page)
 local l=Instance.new("TextLabel");l.Size=UDim2.new(1,0,0,25);l.BackgroundTransparency=1;l.Text=tostring(o.Title or o.Name or "Section");l.TextColor3=lib.Options.Accent;l.TextSize=11;l.Font=Enum.Font.GothamBold;l.TextXAlignment=Enum.TextXAlignment.Left;l.Parent=page
 return {Instance=l,Set=function(_,v)l.Text=tostring(v)end,SetAccent=function(_,v)l.TextColor3=v end}
end
return M
