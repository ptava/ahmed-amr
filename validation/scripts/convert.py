# convert_vtu_to_vtk.py
import sys
from paraview.simple import *

inp = sys.argv[1]
out = sys.argv[2]

r = XMLUnstructuredGridReader(FileName=[inp])
UpdatePipeline()
SaveData(out, proxy=r)   # out should end with .vtk
