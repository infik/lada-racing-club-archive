vs_1_1
dcl_position v0
dcl_normal v1
dcl_color0 v2
dcl_texcoord0 v3
dcl_blendweight v4
dcl_blendindices v5

m4x4 oPos,v0,c0
;dp3 r0.x,v1,c4
;mul oD0,r0.x,v2
mov oD0,v2
mov oT0.xy,v3


