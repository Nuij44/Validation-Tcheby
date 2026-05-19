
module m_udf_mms_adj
  implicit none
contains

REAL*8 pure function udf_dr_ua_adj(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_dr_ua_adj = (1.0d0/2.0d0)*(r - 3)**2*(2*r - 2)/pi + (1.0d0/2.0d0)*(r &
      - 1)**2*(2*r - 6)/pi

end function

REAL*8 pure function udf_da_ua_adj(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

udf_da_ua_adj = 0

end function

REAL*8 pure function udf_dz_ua_adj(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

udf_dz_ua_adj = 0

end function

REAL*8 pure function udf_ua(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_ua = -1.0d0/2.0d0*(r - 3)**3*(r - 1)**3*sin(theta)*sin( &
      6.2831853071795865d0*z)/pi

end function

REAL*8 pure function udf_uz(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_uz = -1.0d0/4.0d0*(r - 3)**3*(r - 1)**3*cos(theta)*cos( &
      6.2831853071795865d0*z)/(pi**2*r) - (-7.0d0/4.0d0*r**6*cos(theta) &
      *cos(6.2831853071795865d0*z)/pi**2 + 18*r**5*cos(theta)*cos( &
      6.2831853071795865d0*z)/pi**2 - 285.0d0/4.0d0*r**4*cos(theta)*cos &
      (6.2831853071795865d0*z)/pi**2 + 136*r**3*cos(theta)*cos( &
      6.2831853071795865d0*z)/pi**2 - 513.0d0/4.0d0*r**2*cos(theta)*cos &
      (6.2831853071795865d0*z)/pi**2 + 54*r*cos(theta)*cos( &
      6.2831853071795865d0*z)/pi**2 - 27.0d0/4.0d0*cos(theta)*cos( &
      6.2831853071795865d0*z)/pi**2)/r

end function

REAL*8 pure function udf_ur(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_ur = (1.0d0/2.0d0)*(r - 3)**3*(r - 1)**3*sin(6.2831853071795865d0*z) &
      *cos(theta)/pi

end function

REAL*8 pure function udf_ua_adj(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_ua_adj = (1.0d0/2.0d0)*(r - 3)**2*(r - 1)**2/pi

end function

REAL*8 pure function udf_uz_adj(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

udf_uz_adj = 0

end function

REAL*8 pure function udf_ur_adj(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

udf_ur_adj = 0

end function

REAL*8 pure function udf_p(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

udf_p = cos(theta)*cos(6.2831853071795865d0*z)

end function

REAL*8 pure function udf_div(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_div = ((3.0d0/2.0d0)*r*(r - 3)**3*(r - 1)**2*sin( &
      6.2831853071795865d0*z)*cos(theta)/pi + (3.0d0/2.0d0)*r*(r - 3)** &
      2*(r - 1)**3*sin(6.2831853071795865d0*z)*cos(theta)/pi + (1.0d0/ &
      2.0d0)*(r - 3)**3*(r - 1)**3*sin(6.2831853071795865d0*z)*cos( &
      theta)/pi)/r - ((7.0d0/2.0d0)*r**6*sin(6.2831853071795865d0*z)* &
      cos(theta)/pi - 36*r**5*sin(6.2831853071795865d0*z)*cos(theta)/pi &
      + (285.0d0/2.0d0)*r**4*sin(6.2831853071795865d0*z)*cos(theta)/pi &
      - 272*r**3*sin(6.2831853071795865d0*z)*cos(theta)/pi + (513.0d0/ &
      2.0d0)*r**2*sin(6.2831853071795865d0*z)*cos(theta)/pi - 108*r*sin &
      (6.2831853071795865d0*z)*cos(theta)/pi + (27.0d0/2.0d0)*sin( &
      6.2831853071795865d0*z)*cos(theta)/pi)/r

end function

REAL*8 pure function udf_NLr(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_NLr = (3.0d0/2.0d0)*(r - 3)**5*(r - 2)*(r - 1)**5*cos(theta)**2/pi** &
      2

end function

REAL*8 pure function udf_NLa(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_NLa = (3.0d0/4.0d0)*(2 - r)*(r - 3)**5*(r - 1)**5*sin(2.0d0*theta)/ &
      pi**2

end function

REAL*8 pure function udf_NLz(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_NLz = (1.0d0/8.0d0)*(-(r - 3)**3*(r - 1)**3*(7*r**6 - 72*r**5 + 285* &
      r**4 - 544*r**3 + 513*r**2 + 3*r*(-14*r**5 + 120*r**4 - 380*r**3 &
      + 544*r**2 - 342*r + (r - 3)**3*(r - 1)**2 + (r - 3)**2*(r - 1)** &
      3 + 72) - 216*r - (r - 3)**3*(r - 1)**3 + 27)*cos(theta)**2 + (-( &
      r - 3)**3*(r - 1)**3*sin(theta)**2 + (7*r**6 - 72*r**5 + 285*r**4 &
      - 544*r**3 + 513*r**2 - 216*r - (r - 3)**3*(r - 1)**3 + 27)*cos( &
      theta)**2)*(-7*r**6 + 72*r**5 - 285*r**4 + 544*r**3 - 513*r**2 + &
      216*r + (r - 3)**3*(r - 1)**3 - 27))*sin(6.2831853071795865d0*z)* &
      cos(6.2831853071795865d0*z)/(pi**3*r**2)

end function

REAL*8 pure function udf_NLr_adj(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_NLr_adj = -1.0d0/2.0d0*(r - 3)**2*(r - 1)**2*((1.0d0/2.0d0)*(r - 3) &
      **3*(r - 1)**3*sin(theta)*sin(6.2831853071795865d0*z)/(pi*r) + ( &
      -3.0d0/2.0d0*r*(r - 3)**3*(r - 1)**2*sin(theta)*sin( &
      6.2831853071795865d0*z)/pi - 3.0d0/2.0d0*r*(r - 3)**2*(r - 1)**3* &
      sin(theta)*sin(6.2831853071795865d0*z)/pi - 1.0d0/2.0d0*(r - 3)** &
      3*(r - 1)**3*sin(theta)*sin(6.2831853071795865d0*z)/pi)/r)/pi + ( &
      1.0d0/4.0d0)*(r - 3)**5*(r - 1)**5*sin(theta)*sin( &
      6.2831853071795865d0*z)/(pi**2*r)

end function

REAL*8 pure function udf_NLa_adj(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_NLa_adj = (5.0d0/4.0d0)*(r - 3)**5*(r - 1)**4*sin( &
      6.2831853071795865d0*z)*cos(theta)/pi**2 + (5.0d0/4.0d0)*(r - 3) &
      **4*(r - 1)**5*sin(6.2831853071795865d0*z)*cos(theta)/pi**2 + ( &
      1.0d0/2.0d0)*(r - 3)**2*(r - 1)**2*((1.0d0/2.0d0)*(r - 3)**3*(r - &
      1)**3*sin(6.2831853071795865d0*z)*cos(theta)/(pi*r) - ((7.0d0/ &
      2.0d0)*r**6*sin(6.2831853071795865d0*z)*cos(theta)/pi - 36*r**5* &
      sin(6.2831853071795865d0*z)*cos(theta)/pi + (285.0d0/2.0d0)*r**4* &
      sin(6.2831853071795865d0*z)*cos(theta)/pi - 272*r**3*sin( &
      6.2831853071795865d0*z)*cos(theta)/pi + (513.0d0/2.0d0)*r**2*sin( &
      6.2831853071795865d0*z)*cos(theta)/pi - 108*r*sin( &
      6.2831853071795865d0*z)*cos(theta)/pi + (27.0d0/2.0d0)*sin( &
      6.2831853071795865d0*z)*cos(theta)/pi)/r)/pi

end function

REAL*8 pure function udf_NLz_adj(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_NLz_adj = (1.0d0/2.0d0)*(r - 3)**2*(r - 1)**2*((r - 3)**3*(r - 1)**3 &
      *sin(theta)*cos(6.2831853071795865d0*z) + ((1.0d0/4.0d0)*(r - 3) &
      **3*(r - 1)**3*sin(theta)*cos(6.2831853071795865d0*z)/(pi**2*r) - &
      ((7.0d0/4.0d0)*r**6*sin(theta)*cos(6.2831853071795865d0*z)/pi**2 &
      - 18*r**5*sin(theta)*cos(6.2831853071795865d0*z)/pi**2 + (285.0d0 &
      /4.0d0)*r**4*sin(theta)*cos(6.2831853071795865d0*z)/pi**2 - 136*r &
      **3*sin(theta)*cos(6.2831853071795865d0*z)/pi**2 + (513.0d0/4.0d0 &
      )*r**2*sin(theta)*cos(6.2831853071795865d0*z)/pi**2 - 54*r*sin( &
      theta)*cos(6.2831853071795865d0*z)/pi**2 + (27.0d0/4.0d0)*sin( &
      theta)*cos(6.2831853071795865d0*z)/pi**2)/r)/r)/pi - 1.0d0/2.0d0* &
      (r - 3)**2*(r - 1)**2*((1.0d0/4.0d0)*(r - 3)**3*(r - 1)**3*sin( &
      theta)*cos(6.2831853071795865d0*z)/(pi**2*r) - ((7.0d0/4.0d0)*r** &
      6*sin(theta)*cos(6.2831853071795865d0*z)/pi**2 - 18*r**5*sin( &
      theta)*cos(6.2831853071795865d0*z)/pi**2 + (285.0d0/4.0d0)*r**4* &
      sin(theta)*cos(6.2831853071795865d0*z)/pi**2 - 136*r**3*sin(theta &
      )*cos(6.2831853071795865d0*z)/pi**2 + (513.0d0/4.0d0)*r**2*sin( &
      theta)*cos(6.2831853071795865d0*z)/pi**2 - 54*r*sin(theta)*cos( &
      6.2831853071795865d0*z)/pi**2 + (27.0d0/4.0d0)*sin(theta)*cos( &
      6.2831853071795865d0*z)/pi**2)/r)/(pi*r)

end function

REAL*8 pure function udf_Lr(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_Lr = -2*pi*(r - 3)**3*(r - 1)**3*sin(6.2831853071795865d0*z)*cos( &
      theta) + 3*(r - 3)*(r - 1)*((r - 3)**2 + 3*(r - 3)*(r - 1) + (r - &
      1)**2)*sin(6.2831853071795865d0*z)*cos(theta)/pi + 1.0d0*((3.0d0/ &
      2.0d0)*(r - 3)**3*(r - 1)**2*sin(6.2831853071795865d0*z)*cos( &
      theta)/pi + (3.0d0/2.0d0)*(r - 3)**2*(r - 1)**3*sin( &
      6.2831853071795865d0*z)*cos(theta)/pi)/r

end function

REAL*8 pure function udf_La(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_La = 2*pi*(r - 3)**3*(r - 1)**3*sin(theta)*sin(6.2831853071795865d0* &
      z) - 3*(r - 3)*(r - 1)*((r - 3)**2 + 3*(r - 3)*(r - 1) + (r - 1) &
      **2)*sin(theta)*sin(6.2831853071795865d0*z)/pi + 1.0d0*(-3.0d0/ &
      2.0d0*(r - 3)**3*(r - 1)**2*sin(theta)*sin(6.2831853071795865d0*z &
      )/pi - 3.0d0/2.0d0*(r - 3)**2*(r - 1)**3*sin(theta)*sin( &
      6.2831853071795865d0*z)/pi)/r

end function

REAL*8 pure function udf_Lz(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_Lz = 1.0d0*(-3.0d0/4.0d0*(r - 3)**3*(r - 1)**2*cos(theta)*cos( &
      6.2831853071795865d0*z)/(pi**2*r) - 3.0d0/4.0d0*(r - 3)**2*(r - 1 &
      )**3*cos(theta)*cos(6.2831853071795865d0*z)/(pi**2*r) - (-21.0d0/ &
      2.0d0*r**5*cos(theta)*cos(6.2831853071795865d0*z)/pi**2 + 90*r**4 &
      *cos(theta)*cos(6.2831853071795865d0*z)/pi**2 - 285*r**3*cos( &
      theta)*cos(6.2831853071795865d0*z)/pi**2 + 408*r**2*cos(theta)* &
      cos(6.2831853071795865d0*z)/pi**2 - 513.0d0/2.0d0*r*cos(theta)* &
      cos(6.2831853071795865d0*z)/pi**2 + 54*cos(theta)*cos( &
      6.2831853071795865d0*z)/pi**2)/r + (1.0d0/4.0d0)*(r - 3)**3*(r - &
      1)**3*cos(theta)*cos(6.2831853071795865d0*z)/(pi**2*r**2) + ( &
      -7.0d0/4.0d0*r**6*cos(theta)*cos(6.2831853071795865d0*z)/pi**2 + &
      18*r**5*cos(theta)*cos(6.2831853071795865d0*z)/pi**2 - 285.0d0/ &
      4.0d0*r**4*cos(theta)*cos(6.2831853071795865d0*z)/pi**2 + 136*r** &
      3*cos(theta)*cos(6.2831853071795865d0*z)/pi**2 - 513.0d0/4.0d0*r &
      **2*cos(theta)*cos(6.2831853071795865d0*z)/pi**2 + 54*r*cos(theta &
      )*cos(6.2831853071795865d0*z)/pi**2 - 27.0d0/4.0d0*cos(theta)*cos &
      (6.2831853071795865d0*z)/pi**2)/r**2)/r + (-7*r**6 + 72*r**5 - &
      285*r**4 + 544*r**3 - 513*r**2 + 216*r + (r - 3)**3*(r - 1)**3 - &
      27)*cos(theta)*cos(6.2831853071795865d0*z)/r + ((105.0d0/2.0d0)*r &
      **4 - 360*r**3 + 855*r**2 - 816*r - 3.0d0/2.0d0*(r - 3)**3*(r - 1 &
      ) - 9.0d0/2.0d0*(r - 3)**2*(r - 1)**2 - 3.0d0/2.0d0*(r - 3)*(r - &
      1)**3 + 513.0d0/2.0d0 + (3.0d0/2.0d0)*(r - 3)**3*(r - 1)**2/r + ( &
      3.0d0/2.0d0)*(r - 3)**2*(r - 1)**3/r - 3*(7*r**5 - 60*r**4 + 190* &
      r**3 - 272*r**2 + 171*r - 36)/r - 1.0d0/2.0d0*(r - 3)**3*(r - 1) &
      **3/r**2 + (1.0d0/2.0d0)*(7*r**6 - 72*r**5 + 285*r**4 - 544*r**3 &
      + 513*r**2 - 216*r + 27)/r**2)*cos(theta)*cos( &
      6.2831853071795865d0*z)/(pi**2*r) + 1.0d0*(-7.0d0/4.0d0*r**6 + 18 &
      *r**5 - 285.0d0/4.0d0*r**4 + 136*r**3 - 513.0d0/4.0d0*r**2 + 54*r &
      + (1.0d0/4.0d0)*(r - 3)**3*(r - 1)**3 - 27.0d0/4.0d0)*cos(theta)* &
      cos(6.2831853071795865d0*z)/(pi**2*r**3)

end function

REAL*8 pure function udf_grada_r(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_grada_r = -3.0d0/2.0d0*(r - 3)**3*(r - 1)**2*sin(theta)*sin( &
      6.2831853071795865d0*z)/pi - 3.0d0/2.0d0*(r - 3)**2*(r - 1)**3* &
      sin(theta)*sin(6.2831853071795865d0*z)/pi

end function

REAL*8 pure function udf_grada_a(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_grada_a = -1.0d0/2.0d0*(r - 3)**3*(r - 1)**3*sin( &
      6.2831853071795865d0*z)*cos(theta)/(pi*r)

end function

REAL*8 pure function udf_grada_z(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

udf_grada_z = -(r - 3)**3*(r - 1)**3*sin(theta)*cos(6.2831853071795865d0 &
      *z)

end function

REAL*8 pure function udf_gradz_r(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_gradz_r = -3.0d0/4.0d0*(r - 3)**3*(r - 1)**2*cos(theta)*cos( &
      6.2831853071795865d0*z)/(pi**2*r) - 3.0d0/4.0d0*(r - 3)**2*(r - 1 &
      )**3*cos(theta)*cos(6.2831853071795865d0*z)/(pi**2*r) - (-21.0d0/ &
      2.0d0*r**5*cos(theta)*cos(6.2831853071795865d0*z)/pi**2 + 90*r**4 &
      *cos(theta)*cos(6.2831853071795865d0*z)/pi**2 - 285*r**3*cos( &
      theta)*cos(6.2831853071795865d0*z)/pi**2 + 408*r**2*cos(theta)* &
      cos(6.2831853071795865d0*z)/pi**2 - 513.0d0/2.0d0*r*cos(theta)* &
      cos(6.2831853071795865d0*z)/pi**2 + 54*cos(theta)*cos( &
      6.2831853071795865d0*z)/pi**2)/r + (1.0d0/4.0d0)*(r - 3)**3*(r - &
      1)**3*cos(theta)*cos(6.2831853071795865d0*z)/(pi**2*r**2) + ( &
      -7.0d0/4.0d0*r**6*cos(theta)*cos(6.2831853071795865d0*z)/pi**2 + &
      18*r**5*cos(theta)*cos(6.2831853071795865d0*z)/pi**2 - 285.0d0/ &
      4.0d0*r**4*cos(theta)*cos(6.2831853071795865d0*z)/pi**2 + 136*r** &
      3*cos(theta)*cos(6.2831853071795865d0*z)/pi**2 - 513.0d0/4.0d0*r &
      **2*cos(theta)*cos(6.2831853071795865d0*z)/pi**2 + 54*r*cos(theta &
      )*cos(6.2831853071795865d0*z)/pi**2 - 27.0d0/4.0d0*cos(theta)*cos &
      (6.2831853071795865d0*z)/pi**2)/r**2

end function

REAL*8 pure function udf_gradz_a(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_gradz_a = ((1.0d0/4.0d0)*(r - 3)**3*(r - 1)**3*sin(theta)*cos( &
      6.2831853071795865d0*z)/(pi**2*r) - ((7.0d0/4.0d0)*r**6*sin(theta &
      )*cos(6.2831853071795865d0*z)/pi**2 - 18*r**5*sin(theta)*cos( &
      6.2831853071795865d0*z)/pi**2 + (285.0d0/4.0d0)*r**4*sin(theta)* &
      cos(6.2831853071795865d0*z)/pi**2 - 136*r**3*sin(theta)*cos( &
      6.2831853071795865d0*z)/pi**2 + (513.0d0/4.0d0)*r**2*sin(theta)* &
      cos(6.2831853071795865d0*z)/pi**2 - 54*r*sin(theta)*cos( &
      6.2831853071795865d0*z)/pi**2 + (27.0d0/4.0d0)*sin(theta)*cos( &
      6.2831853071795865d0*z)/pi**2)/r)/r

end function

REAL*8 pure function udf_gradz_z(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_gradz_z = (1.0d0/2.0d0)*(r - 3)**3*(r - 1)**3*sin( &
      6.2831853071795865d0*z)*cos(theta)/(pi*r) - ((7.0d0/2.0d0)*r**6* &
      sin(6.2831853071795865d0*z)*cos(theta)/pi - 36*r**5*sin( &
      6.2831853071795865d0*z)*cos(theta)/pi + (285.0d0/2.0d0)*r**4*sin( &
      6.2831853071795865d0*z)*cos(theta)/pi - 272*r**3*sin( &
      6.2831853071795865d0*z)*cos(theta)/pi + (513.0d0/2.0d0)*r**2*sin( &
      6.2831853071795865d0*z)*cos(theta)/pi - 108*r*sin( &
      6.2831853071795865d0*z)*cos(theta)/pi + (27.0d0/2.0d0)*sin( &
      6.2831853071795865d0*z)*cos(theta)/pi)/r

end function

REAL*8 pure function udf_gradr_r(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_gradr_r = (3.0d0/2.0d0)*(r - 3)**3*(r - 1)**2*sin( &
      6.2831853071795865d0*z)*cos(theta)/pi + (3.0d0/2.0d0)*(r - 3)**2* &
      (r - 1)**3*sin(6.2831853071795865d0*z)*cos(theta)/pi

end function

REAL*8 pure function udf_gradr_a(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_gradr_a = -1.0d0/2.0d0*(r - 3)**3*(r - 1)**3*sin(theta)*sin( &
      6.2831853071795865d0*z)/(pi*r)

end function

REAL*8 pure function udf_gradr_z(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

udf_gradr_z = (r - 3)**3*(r - 1)**3*cos(theta)*cos(6.2831853071795865d0* &
      z)

end function

REAL*8 pure function udf_scm_ur_adj(t, theta, z, r, nu)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r
REAL*8, intent(in) :: nu

udf_scm_ur_adj = 0

end function

REAL*8 pure function udf_scm_ua_adj(t, theta, z, r, nu)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r
REAL*8, intent(in) :: nu

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_scm_ua_adj = nu*(((r - 3)**2 + 4*(r - 3)*(r - 1) + (r - 1)**2)/pi + &
      1.0d0*((1.0d0/2.0d0)*(r - 3)**2*(2*r - 2)/pi + (1.0d0/2.0d0)*(r - &
      1)**2*(2*r - 6)/pi)/r - 1.0d0/2.0d0*(r - 3)**2*(r - 1)**2/(pi*r** &
      2)) - sin(theta)*cos(6.2831853071795865d0*z)/r

end function

REAL*8 pure function udf_scm_uz_adj(t, theta, z, r, nu)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r
REAL*8, intent(in) :: nu

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_scm_uz_adj = -2*pi*sin(6.2831853071795865d0*z)*cos(theta)

end function

REAL*8 pure function udf_dpdr(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

udf_dpdr = 0

end function

REAL*8 pure function udf_dpda(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

udf_dpda = -sin(theta)*cos(6.2831853071795865d0*z)/r

end function

REAL*8 pure function udf_dpdz(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_dpdz = -2*pi*sin(6.2831853071795865d0*z)*cos(theta)

end function

end module m_udf_mms_adj
