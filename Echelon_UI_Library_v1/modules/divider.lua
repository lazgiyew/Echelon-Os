local M={}
function M.Create(lib,c,o,page)
 local f=Instance.new("Frame");f.Size=UDim2.new(1,0,0,1);f.BackgroundColor3=lib.Theme.Stroke;f.BorderSizePixel=0;f.Parent=page
 return {Instance=f}
end
return M
