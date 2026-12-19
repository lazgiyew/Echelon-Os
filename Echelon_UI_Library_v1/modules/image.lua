local M={}
function M.Create(lib,c,o,page)
 local f=Instance.new("ImageLabel");f.Size=UDim2.new(1,0,0,o.Height or 140);f.BackgroundColor3=lib.Theme.Card;f.Image=tostring(o.Image or o.Url or "");f.ScaleType=o.ScaleType or Enum.ScaleType.Crop;f.Parent=page;Instance.new("UICorner",f).CornerRadius=UDim.new(0,7)
 return {Instance=f,Set=function(_,v)f.Image=tostring(v or "")end}
end
return M
