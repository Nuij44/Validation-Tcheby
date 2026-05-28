#!/usr/bin/python
from sympy import *
from sympy.utilities.codegen import codegen

def curl(ur,ua,uz) :
    da_uz = diff(uz,theta)
    dz_ua = diff(ua,z)

    dz_ur = diff(ur,z)
    dr_uz = diff(uz,r)

    dr_rua = diff(r*ua,r)
    da_ur = diff(ur,theta)

    c_r = da_uz/r - dz_ua
    c_a = dz_ur - dr_uz
    c_z = dr_rua/r - da_ur/r
    
    return [c_r,c_a,c_z]

def cross(Ar,Aa,Az,Br,Ba,Bz) :

    c_r = Aa*Bz - Az*Ba
    c_a = Az*Br - Ar*Bz
    c_z = Ar*Ba - Aa*Br

    return [c_r,c_a,c_z]

def compute_nonlinear_adj(ur,ua,uz,ur_adj,ua_adj,uz_adj):

    cr,ca,cz = cross(ur_adj,ua_adj,uz_adj,ur,ua,uz)
   
    curl_r,curl_a,curl_z = curl(cr,ca,cz)

    print("curl r:",simplify(curl_r - ( diff(ur_adj*ua - ua_adj*ur, theta)/r - diff(uz_adj*ur - ur_adj*uz, z) ) ))
    print("curl a:",simplify(curl_a - ( diff(ua_adj*uz - uz_adj*ua, z) - diff(ur_adj*ua - ua_adj*ur, r) ) ))
    print("curl z:",simplify(curl_z - ( diff(r*uz_adj*ur - r*ur_adj*uz, r)/r - diff(ua_adj*uz - uz_adj*ua, theta)/r )   ))
    
    cr,ca,cz = curl(ur,ua,uz)

    dgr,dga,dgz = cross(ur_adj,ua_adj,uz_adj,cr,ca,cz)

    print("cross r:",simplify(dgr - ( ua_adj*(diff(r*ua, r)/r - diff(ur, theta)/r) - uz_adj*(diff(ur, z) - diff(uz, r)) ) ))
    print("cross a:",simplify(dga - ( uz_adj*(diff(uz, theta)/r - diff(ua, z)) - ur_adj*(diff(r*ua, r)/r - diff(ur, theta)/r) ) ))
    print("cross z:",simplify(dgz - ( ur_adj*(diff(ur, z) - diff(uz, r)) - ua_adj*(diff(uz, theta)/r - diff(ua, z)) ) ))

    NL_r = curl_r - dgr
    NL_theta = curl_a - dga
    NL_z = curl_z - dgz


    print("NL r:",simplify(NL_r))
    print("NL a:",simplify(NL_a))
    print("NL z:",simplify(NL_z))
    
    return [NL_r,NL_theta,NL_z]


def compute_linear_momentum(ur,ua,uz) :


    d_ur_dr = diff(ur, r)
    d_ua_dtheta = diff(ua, theta)
    d_ua_dr = diff(ua, r)
    d_ur_dtheta = diff(ur, theta)
    d_uz_dr = diff(uz, r)

    
    
    d2_ur_dr2 = diff(ur, r, 2)
    d2_ur_dtheta2 = diff(ur, theta, 2)
    d2_ur_dz2 = diff(ur, z, 2)

    d2_ua_dr2 = diff(ua, r, 2)
    
    d2_ua_dtheta2 = diff(ua, theta, 2)
    d2_ua_dz2 = diff(ua, z, 2)
    
    
    d2_uz_dr2 = diff(uz, r, 2)
    d2_uz_dtheta2 = diff(uz, theta, 2)
    d2_uz_dz2 = diff(uz, z, 2)

    Lap_ua = (1./r)*d_ua_dr + d2_ua_dr2 + (1./r**2)*d2_ua_dtheta2 + d2_ua_dz2 - (ua/r**2) + (2./r**2)*d_ur_dtheta
    Lap_uz = (1./r)*d_uz_dr + d2_uz_dr2 + (1./r**2)*d2_uz_dtheta2 + d2_uz_dz2
    Lap_ur = (1./r)*d_ur_dr + d2_ur_dr2 + (1./r**2)*d2_ur_dtheta2 + d2_ur_dz2 - (ur/r**2) - (2./r**2)*d_ua_dtheta



    return [Lap_ur,Lap_ua,Lap_uz]

def grad_cyl(ua):

    dr_ua = diff(ua,r)
    dtheta_ua = diff(ua,theta)
    dz_ua = diff(ua,z)

    return [dtheta_ua/r,dz_ua,dr_ua]



def compute_nonlinear_momentum(ur,ua,uz):

    d_ur_dr     = diff(ur, r)
    d_ur_dtheta = diff(ur, theta)
    d_ur_dz     = diff(ur, z)

    d_ua_dr     = diff(ua, r)
    d_ua_dtheta = diff(ua, theta)
    d_ua_dz     = diff(ua, z)

    d_uz_dr     = diff(uz, r)
    d_uz_dtheta = diff(uz, theta)
    d_uz_dz     = diff(uz, z)

    NL_r     = ur * d_ur_dr + (ua / r) * d_ur_dtheta + uz * d_ur_dz - (ua**2 / r)
    NL_theta = ur * d_ua_dr + (ua / r) * d_ua_dtheta + uz * d_ua_dz + (ur * ua / r)
    NL_z     = ur * d_uz_dr + (ua / r) * d_uz_dtheta + uz * d_uz_dz

    NL_r     = simplify( NL_r )
    NL_theta = simplify( NL_theta )
    NL_z     = simplify( NL_z )
    
    return [NL_r,NL_theta,NL_z]



theta,z,r,t, nu, omega = symbols('theta z r t nu omega')
ri,ro,H= 1, 3 , 2*pi
d = ro-ri



# velocity field used by isa to check the accuracy in 3d
ur = +1/(2*pi  )*((r-ri)*(r-ro))**3*cos(theta)*sin(2*z)*(1+sin(4*pi*t))
ua = -1/(2*pi  )*((r-ri)*(r-ro))**3*sin(theta)*sin(2*z)*(1+sin(4*pi*t))
div_h = (1/r) * diff(r * ur, r) + (1/r) * diff(ua, theta) 
uz =  integrate(-div_h, z)
p = 0.*r #* cos(theta) * cos(2.*pi*z)#   0.#( cos( pi*(r-ri)/d ) + cos(2*pi*z/H ) )*sin(theta)#*(1+sin(2*pi*t))
#ua = sin(theta)
#uz = sin(z)+cos(theta)+cos(r*pi)
#ur = r
phi = (sin(2.*pi*z))*sin(theta)*(r-1)*(r-3)

print("Div U = ",simplify((1./r) * diff(r*ur,r) + (1./r) * diff(ua,theta) + diff(uz,z) ))

print("values of ua on the bounds:",(ua.subs({r:ri}),ua.subs({r:ro})))
print("values of uz on the bounds:",(uz.subs({r:ri}),uz.subs({r:ro})))
print("values of ur on the bounds:",(ur.subs({r:ri}),ur.subs({r:ro})))


#Solution adjointe
ur_adj = -1/(2*pi  )*((r-ri)*(r-ro))**2*cos(7*theta)*sin(12*z)*(1.0 +cos(2*pi*t))
ua_adj = +1/(2*pi  )*((r-ri)*(r-ro))**2*sin(7*theta)*sin(12*z)*(1.0+cos(2*pi*t))
div_h = (1/r) * diff(r * ur_adj, r) + (1/r) * diff(ua_adj, theta) 
uz_adj = integrate(-div_h, z)
print('ur_adj=',simplify(ur_adj))
print('ua_adj=',simplify(ua_adj))
print('uz_adj=',simplify(uz_adj))
print("Div U_adj = ",simplify((1./r) * diff(r*ur_adj,r) + (1./r) * diff(ua_adj,theta) + diff(uz_adj,z) ))

print("values of ua_adj on the bounds:",(ua_adj.subs({r:ri}),ua_adj.subs({r:ro})))
print("values of uz_adj on the bounds:",(uz_adj.subs({r:ri}),uz_adj.subs({r:ro})))
print("values of ur_adj on the bounds:",(ur_adj.subs({r:ri}),ur_adj.subs({r:ro})))


div = (1/r) * diff(r * ur, r) + (1/r) * diff(ua, theta) + diff(uz, z)

grada_a,grada_z,grada_r = grad_cyl(ua)
gradz_a,gradz_z,gradz_r = grad_cyl(uz)
gradr_a,gradr_z,gradr_r = grad_cyl(ur)

NL_r, NL_a, NL_z = compute_nonlinear_momentum(ur,ua,uz)

Lap_r, Lap_a, Lap_z = compute_linear_momentum(ur,ua,uz)

dr_ua_adj = diff(ua_adj,r)
da_ua_adj = diff(ua_adj,theta)/r
dz_ua_adj = diff(ua_adj,z)

#
print('ua=',simplify(ua))
print('uz=',simplify(uz))
print('ur=',simplify(ur))
print(simplify(div))
print(simplify(div).is_zero)

dr_ua_adj_code=codegen(('udf_dr_ua_adj',dr_ua_adj), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r))
da_ua_adj_code=codegen(('udf_da_ua_adj',da_ua_adj), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r))
dz_ua_adj_code=codegen(('udf_dz_ua_adj',dz_ua_adj), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r))



ua_code=codegen(('udf_ua',ua), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r))
uz_code=codegen(('udf_uz',uz), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r))
ur_code=codegen(('udf_ur',ur), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r))
ua_adj_code=codegen(('udf_ua_adj',ua_adj), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r))
uz_adj_code=codegen(('udf_uz_adj',uz_adj), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r))
ur_adj_code=codegen(('udf_ur_adj',ur_adj), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r))
p_code=codegen(('udf_p',p), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r))

NL_r_code=codegen(('udf_NLr',NL_r), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r))
NL_a_code=codegen(('udf_NLa',NL_a), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r))
NL_z_code=codegen(('udf_NLz',NL_z), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r))

L_r_code=codegen(('udf_Lr',Lap_r), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r))
L_a_code=codegen(('udf_La',Lap_a), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r))
L_z_code=codegen(('udf_Lz',Lap_z), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r))

grada_r_code=codegen(('udf_grada_r',grada_r), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r))
grada_a_code=codegen(('udf_grada_a',grada_a), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r))
grada_z_code=codegen(('udf_grada_z',grada_z), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r))

gradz_r_code=codegen(('udf_gradz_r',gradz_r), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r))
gradz_a_code=codegen(('udf_gradz_a',gradz_a), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r))
gradz_z_code=codegen(('udf_gradz_z',gradz_z), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r))

gradr_r_code=codegen(('udf_gradr_r',gradr_r), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r))
gradr_a_code=codegen(('udf_gradr_a',gradr_a), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r))
gradr_z_code=codegen(('udf_gradr_z',gradr_z), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r))

Div_code=codegen(('udf_div',div), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r))

# Manufactured solutions for navier-stokes


dpdr,dpda,dpdz = diff(p,r),diff(p,theta),diff(p,z) 

d_ur_adj_dt, d_ua_adj_dt, d_uz_adj_dt = diff(ur_adj,t), diff(ua_adj,t), diff(uz_adj,t)

Lap_r_adj, Lap_a_adj, Lap_z_adj = compute_linear_momentum(ur_adj,ua_adj,uz_adj)

NL_r_adj, NL_a_adj, NL_z_adj = compute_nonlinear_adj(ur,ua,uz,ur_adj,ua_adj,uz_adj)

Fr_adj =  d_ur_adj_dt + nu*Lap_r_adj +       dpdr + 2*ur + NL_r_adj
Fa_adj =  d_ua_adj_dt + nu*Lap_a_adj + (1/r)*dpda + 2*ua + NL_a_adj
Fz_adj =  d_uz_adj_dt + nu*Lap_z_adj +       dpdz + 2*uz + NL_z_adj

#Fa_adj = simplify(Fa_adj)
#Fz_adj = simplify(Fz_adj)
#Fr_adj = simplify(Fr_adj)

#print('SA:',(Fa_adj))
#print('SZ:',(Fz_adj))
#print('SR:',(Fr_adj))


dpdr,dpda,dpdz = diff(p,r),diff(p,theta),diff(p,z) 

d_ur_dt, d_ua_dt, d_uz_dt = diff(ur,t), diff(ua,t), diff(uz,t)

Fr = d_ur_dt +       dpdr - nu*Lap_r + NL_r
Fa = d_ua_dt + (1/r)*dpda - nu*Lap_a + NL_a
Fz = d_uz_dt +       dpdz - nu*Lap_z + NL_z

scm_ur_code=codegen(('udf_scm_ur',Fr), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r, nu))
scm_ua_code=codegen(('udf_scm_ua',Fa), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r, nu))
scm_uz_code=codegen(('udf_scm_uz',Fz), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r, nu))


scm_ur_adj_code=codegen(('udf_scm_ur_adj',Fr_adj), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r, nu))
scm_ua_adj_code=codegen(('udf_scm_ua_adj',Fa_adj), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r, nu))
scm_uz_adj_code=codegen(('udf_scm_uz_adj',Fz_adj), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r, nu))

dpdr_code=codegen(('udf_dpdr',dpdr), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r))
dpda_code=codegen(('udf_dpda',dpda/r), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r))
dpdz_code=codegen(('udf_dpdz',dpdz), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r))

NL_r_adj_code=codegen(('udf_NLr_adj',NL_r_adj), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r))
NL_a_adj_code=codegen(('udf_NLa_adj',NL_a_adj), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r))
NL_z_adj_code=codegen(('udf_NLz_adj',NL_z_adj), 'f95', 'my_project',header=False,argument_sequence=(t, theta, z, r))


#######








bof="""
module m_udf_mms_adj
  implicit none
contains
"""
eof="""
end module m_udf_mms_adj
"""

motif=""
motif=motif+bof

motif=motif+dr_ua_adj_code[0][1]
motif=motif+da_ua_adj_code[0][1]
motif=motif+dz_ua_adj_code[0][1] 

motif=motif+ua_code[0][1] 
motif=motif+uz_code[0][1]
motif=motif+ur_code[0][1]

motif=motif+ua_adj_code[0][1] 
motif=motif+uz_adj_code[0][1]
motif=motif+ur_adj_code[0][1]

motif=motif+p_code[0][1]
motif=motif+Div_code[0][1]

motif=motif+NL_r_code[0][1] 
motif=motif+NL_a_code[0][1]
motif=motif+NL_z_code[0][1]

motif=motif+NL_r_adj_code[0][1] 
motif=motif+NL_a_adj_code[0][1]
motif=motif+NL_z_adj_code[0][1]

motif=motif+L_r_code[0][1] 
motif=motif+L_a_code[0][1]
motif=motif+L_z_code[0][1]

motif=motif+grada_r_code[0][1] 
motif=motif+grada_a_code[0][1]
motif=motif+grada_z_code[0][1]

motif=motif+gradz_r_code[0][1] 
motif=motif+gradz_a_code[0][1]
motif=motif+gradz_z_code[0][1]

motif=motif+gradr_r_code[0][1] 
motif=motif+gradr_a_code[0][1]
motif=motif+gradr_z_code[0][1]

motif=motif+scm_ur_code[0][1] 
motif=motif+scm_ua_code[0][1]
motif=motif+scm_uz_code[0][1]

motif=motif+scm_ur_adj_code[0][1] 
motif=motif+scm_ua_adj_code[0][1]
motif=motif+scm_uz_adj_code[0][1]

motif=motif+dpdr_code[0][1] 
motif=motif+dpda_code[0][1]
motif=motif+dpdz_code[0][1]


motif=motif+eof
motif = motif.replace('REAL*8 function', 'REAL*8 pure function')
motif = motif.replace('INTEGER*4 function', 'REAL*8 pure function')

f=open('m_udf_mms_adj.f90','w')
f.write(motif)
f.close()
exit()
