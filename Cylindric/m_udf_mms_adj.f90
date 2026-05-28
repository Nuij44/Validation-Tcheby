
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
udf_dr_ua_adj = (1.0d0/2.0d0)*(r - 3)**2*(2*r - 2)*(cos( &
      6.2831853071795865d0*t) + 1.0d0)*sin(7.0d0*theta)*sin(12.0d0*z)/ &
      pi + (1.0d0/2.0d0)*(r - 1)**2*(2*r - 6)*(cos(6.2831853071795865d0 &
      *t) + 1.0d0)*sin(7.0d0*theta)*sin(12.0d0*z)/pi

end function

REAL*8 pure function udf_da_ua_adj(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_da_ua_adj = (7.0d0/2.0d0)*(r - 3)**2*(r - 1)**2*(cos( &
      6.2831853071795865d0*t) + 1.0d0)*sin(12.0d0*z)*cos(7.0d0*theta)/( &
      pi*r)

end function

REAL*8 pure function udf_dz_ua_adj(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_dz_ua_adj = 6*(r - 3)**2*(r - 1)**2*(cos(6.2831853071795865d0*t) + &
      1.0d0)*sin(7.0d0*theta)*cos(12.0d0*z)/pi

end function

REAL*8 pure function udf_ua(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_ua = -1.0d0/2.0d0*(r - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t &
      ) + 1)*sin(theta)*sin(2.0d0*z)/pi

end function

REAL*8 pure function udf_uz(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_uz = -1.0d0/4.0d0*(r - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t &
      ) + 1)*cos(theta)*cos(2.0d0*z)/(pi*r) - (-7.0d0/4.0d0*r**6*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 7.0d0/4.0d0* &
      r**6*cos(theta)*cos(2.0d0*z)/pi + 18*r**5*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 18*r**5*cos( &
      theta)*cos(2.0d0*z)/pi - 285.0d0/4.0d0*r**4*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 285.0d0/ &
      4.0d0*r**4*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*cos &
      (theta)*cos(2.0d0*z)/pi - 513.0d0/4.0d0*r**2*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 513.0d0/ &
      4.0d0*r**2*cos(theta)*cos(2.0d0*z)/pi + 54*r*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 54*r*cos( &
      theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*sin(12.566370614359173d0*t) &
      *cos(theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*cos(theta)*cos(2.0d0*z &
      )/pi)/r

end function

REAL*8 pure function udf_ur(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_ur = (1.0d0/2.0d0)*(r - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t &
      ) + 1)*sin(2.0d0*z)*cos(theta)/pi

end function

REAL*8 pure function udf_ua_adj(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_ua_adj = (1.0d0/2.0d0)*(r - 3)**2*(r - 1)**2*(cos( &
      6.2831853071795865d0*t) + 1.0d0)*sin(7.0d0*theta)*sin(12.0d0*z)/ &
      pi

end function

REAL*8 pure function udf_uz_adj(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_uz_adj = (7.0d0/24.0d0)*(r - 3)**2*(r - 1)**2*(cos( &
      6.2831853071795865d0*t) + 1.0d0)*cos(7.0d0*theta)*cos(12.0d0*z)/( &
      pi*r) - (0.208333333333333d0*r**4*cos(7.0d0*theta)*cos(12.0d0*z)* &
      cos(6.2831853071795865d0*t)/pi + 0.208333333333333d0*r**4*cos( &
      7.0d0*theta)*cos(12.0d0*z)/pi - 1.33333333333333d0*r**3*cos(7.0d0 &
      *theta)*cos(12.0d0*z)*cos(6.2831853071795865d0*t)/pi - &
      1.33333333333333d0*r**3*cos(7.0d0*theta)*cos(12.0d0*z)/pi + &
      2.75d0*r**2*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 2.75d0*r**2*cos(7.0d0*theta)*cos( &
      12.0d0*z)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi)/r

end function

REAL*8 pure function udf_ur_adj(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_ur_adj = -1.0d0/2.0d0*(r - 3)**2*(r - 1)**2*(cos( &
      6.2831853071795865d0*t) + 1.0d0)*sin(12.0d0*z)*cos(7.0d0*theta)/ &
      pi

end function

REAL*8 pure function udf_p(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

udf_p = 0

end function

REAL*8 pure function udf_div(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_div = ((3.0d0/2.0d0)*r*(r - 3)**3*(r - 1)**2*(sin( &
      12.566370614359173d0*t) + 1)*sin(2.0d0*z)*cos(theta)/pi + (3.0d0/ &
      2.0d0)*r*(r - 3)**2*(r - 1)**3*(sin(12.566370614359173d0*t) + 1)* &
      sin(2.0d0*z)*cos(theta)/pi + (1.0d0/2.0d0)*(r - 3)**3*(r - 1)**3* &
      (sin(12.566370614359173d0*t) + 1)*sin(2.0d0*z)*cos(theta)/pi)/r - &
      ((7.0d0/2.0d0)*r**6*sin(2.0d0*z)*sin(12.566370614359173d0*t)*cos( &
      theta)/pi + (7.0d0/2.0d0)*r**6*sin(2.0d0*z)*cos(theta)/pi - 36*r &
      **5*sin(2.0d0*z)*sin(12.566370614359173d0*t)*cos(theta)/pi - 36*r &
      **5*sin(2.0d0*z)*cos(theta)/pi + (285.0d0/2.0d0)*r**4*sin(2.0d0*z &
      )*sin(12.566370614359173d0*t)*cos(theta)/pi + (285.0d0/2.0d0)*r** &
      4*sin(2.0d0*z)*cos(theta)/pi - 272*r**3*sin(2.0d0*z)*sin( &
      12.566370614359173d0*t)*cos(theta)/pi - 272*r**3*sin(2.0d0*z)*cos &
      (theta)/pi + (513.0d0/2.0d0)*r**2*sin(2.0d0*z)*sin( &
      12.566370614359173d0*t)*cos(theta)/pi + (513.0d0/2.0d0)*r**2*sin( &
      2.0d0*z)*cos(theta)/pi - 108*r*sin(2.0d0*z)*sin( &
      12.566370614359173d0*t)*cos(theta)/pi - 108*r*sin(2.0d0*z)*cos( &
      theta)/pi + (27.0d0/2.0d0)*sin(2.0d0*z)*sin(12.566370614359173d0* &
      t)*cos(theta)/pi + (27.0d0/2.0d0)*sin(2.0d0*z)*cos(theta)/pi)/r

end function

REAL*8 pure function udf_NLr(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_NLr = (3.0d0/2.0d0)*(r - 3)**5*(r - 1)**5*(sin(12.566370614359173d0* &
      t) + 1)**2*((1.0d0/2.0d0)*r*cos(2.0d0*theta) + (1.0d0/2.0d0)*r - &
      cos(2.0d0*theta) - 1)/pi**2

end function

REAL*8 pure function udf_NLa(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_NLa = (3.0d0/2.0d0)*(1 - 1.0d0/2.0d0*r)*(r - 3)**5*(r - 1)**5*(sin( &
      12.566370614359173d0*t) + 1)**2*sin(2.0d0*theta)/pi**2

end function

REAL*8 pure function udf_NLz(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_NLz = (3.0d0/4.0d0)*(r - 3)**4*(r - 1)**4*(sin(12.566370614359173d0* &
      t) + 1)**2*(-r**3*cos(2.0d0*theta) + 5*r**2*cos(2.0d0*theta) - r &
      **2 - 8*r*cos(2.0d0*theta) + 3*r + 3*cos(2.0d0*theta) - 3)*sin( &
      2.0d0*z)*cos(2.0d0*z)/(pi**2*r)

end function

REAL*8 pure function udf_NLr_adj(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_NLr_adj = -1.0d0/2.0d0*(r - 3)**3*(r - 1)**3*(-7.0d0/2.0d0*(r - 3)** &
      2*(r - 1)**2*(cos(6.2831853071795865d0*t) + 1.0d0)*sin(12.0d0*z)* &
      cos(7.0d0*theta)/(pi*r) - (-2.5d0*r**4*sin(12.0d0*z)*cos(7.0d0* &
      theta)*cos(6.2831853071795865d0*t)/pi - 2.5d0*r**4*sin(12.0d0*z)* &
      cos(7.0d0*theta)/pi + 16.0d0*r**3*sin(12.0d0*z)*cos(7.0d0*theta)* &
      cos(6.2831853071795865d0*t)/pi + 16.0d0*r**3*sin(12.0d0*z)*cos( &
      7.0d0*theta)/pi - 33.0d0*r**2*sin(12.0d0*z)*cos(7.0d0*theta)*cos( &
      6.2831853071795865d0*t)/pi - 33.0d0*r**2*sin(12.0d0*z)*cos(7.0d0* &
      theta)/pi + 24.0d0*r*sin(12.0d0*z)*cos(7.0d0*theta)*cos( &
      6.2831853071795865d0*t)/pi + 24.0d0*r*sin(12.0d0*z)*cos(7.0d0* &
      theta)/pi - 4.5d0*sin(12.0d0*z)*cos(7.0d0*theta)*cos( &
      6.2831853071795865d0*t)/pi - 4.5d0*sin(12.0d0*z)*cos(7.0d0*theta) &
      /pi)/r)*(sin(12.566370614359173d0*t) + 1)*sin(2.0d0*z)*cos(theta) &
      /pi - (r - 3)**3*(r - 1)**3*((7.0d0/24.0d0)*(r - 3)**2*(r - 1)**2 &
      *(cos(6.2831853071795865d0*t) + 1.0d0)*cos(7.0d0*theta)*cos( &
      12.0d0*z)/(pi*r) - (0.208333333333333d0*r**4*cos(7.0d0*theta)*cos &
      (12.0d0*z)*cos(6.2831853071795865d0*t)/pi + 0.208333333333333d0*r &
      **4*cos(7.0d0*theta)*cos(12.0d0*z)/pi - 1.33333333333333d0*r**3* &
      cos(7.0d0*theta)*cos(12.0d0*z)*cos(6.2831853071795865d0*t)/pi - &
      1.33333333333333d0*r**3*cos(7.0d0*theta)*cos(12.0d0*z)/pi + &
      2.75d0*r**2*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 2.75d0*r**2*cos(7.0d0*theta)*cos( &
      12.0d0*z)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi)/r)*(sin(12.566370614359173d0*t) + 1)*cos(theta)*cos(2.0d0* &
      z)/pi - 1.0d0/2.0d0*(r - 3)**2*(r - 1)**2*((1.0d0/2.0d0)*(r - 3) &
      **3*(r - 1)**3*(sin(12.566370614359173d0*t) + 1)*sin(theta)*sin( &
      2.0d0*z)/(pi*r) + (-3.0d0/2.0d0*r*(r - 3)**3*(r - 1)**2*(sin( &
      12.566370614359173d0*t) + 1)*sin(theta)*sin(2.0d0*z)/pi - 3.0d0/ &
      2.0d0*r*(r - 3)**2*(r - 1)**3*(sin(12.566370614359173d0*t) + 1)* &
      sin(theta)*sin(2.0d0*z)/pi - 1.0d0/2.0d0*(r - 3)**3*(r - 1)**3*( &
      sin(12.566370614359173d0*t) + 1)*sin(theta)*sin(2.0d0*z)/pi)/r)*( &
      cos(6.2831853071795865d0*t) + 1.0d0)*sin(7.0d0*theta)*sin(12.0d0* &
      z)/pi - 1.0d0/2.0d0*(r - 3)**2*(r - 1)**2*((1.0d0/2.0d0)*(r - 3) &
      **3*(r - 1)**3*(sin(12.566370614359173d0*t) + 1)*sin(2.0d0*z)*cos &
      (theta)/(pi*r) - ((7.0d0/2.0d0)*r**6*sin(2.0d0*z)*sin( &
      12.566370614359173d0*t)*cos(theta)/pi + (7.0d0/2.0d0)*r**6*sin( &
      2.0d0*z)*cos(theta)/pi - 36*r**5*sin(2.0d0*z)*sin( &
      12.566370614359173d0*t)*cos(theta)/pi - 36*r**5*sin(2.0d0*z)*cos( &
      theta)/pi + (285.0d0/2.0d0)*r**4*sin(2.0d0*z)*sin( &
      12.566370614359173d0*t)*cos(theta)/pi + (285.0d0/2.0d0)*r**4*sin( &
      2.0d0*z)*cos(theta)/pi - 272*r**3*sin(2.0d0*z)*sin( &
      12.566370614359173d0*t)*cos(theta)/pi - 272*r**3*sin(2.0d0*z)*cos &
      (theta)/pi + (513.0d0/2.0d0)*r**2*sin(2.0d0*z)*sin( &
      12.566370614359173d0*t)*cos(theta)/pi + (513.0d0/2.0d0)*r**2*sin( &
      2.0d0*z)*cos(theta)/pi - 108*r*sin(2.0d0*z)*sin( &
      12.566370614359173d0*t)*cos(theta)/pi - 108*r*sin(2.0d0*z)*cos( &
      theta)/pi + (27.0d0/2.0d0)*sin(2.0d0*z)*sin(12.566370614359173d0* &
      t)*cos(theta)/pi + (27.0d0/2.0d0)*sin(2.0d0*z)*cos(theta)/pi)/r)* &
      (cos(6.2831853071795865d0*t) + 1.0d0)*sin(12.0d0*z)*cos(7.0d0* &
      theta)/pi - 6*(r - 3)**2*(r - 1)**2*(-1.0d0/4.0d0*(r - 3)**3*(r - &
      1)**3*(sin(12.566370614359173d0*t) + 1)*cos(theta)*cos(2.0d0*z)/( &
      pi*r) - (-7.0d0/4.0d0*r**6*sin(12.566370614359173d0*t)*cos(theta) &
      *cos(2.0d0*z)/pi - 7.0d0/4.0d0*r**6*cos(theta)*cos(2.0d0*z)/pi + &
      18*r**5*sin(12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + &
      18*r**5*cos(theta)*cos(2.0d0*z)/pi - 285.0d0/4.0d0*r**4*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 285.0d0/ &
      4.0d0*r**4*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*cos &
      (theta)*cos(2.0d0*z)/pi - 513.0d0/4.0d0*r**2*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 513.0d0/ &
      4.0d0*r**2*cos(theta)*cos(2.0d0*z)/pi + 54*r*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 54*r*cos( &
      theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*sin(12.566370614359173d0*t) &
      *cos(theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*cos(theta)*cos(2.0d0*z &
      )/pi)/r)*(cos(6.2831853071795865d0*t) + 1.0d0)*cos(7.0d0*theta)* &
      cos(12.0d0*z)/pi + ((7.0d0/24.0d0)*(r - 3)**2*(r - 1)**2*(cos( &
      6.2831853071795865d0*t) + 1.0d0)*cos(7.0d0*theta)*cos(12.0d0*z)/( &
      pi*r) - (0.208333333333333d0*r**4*cos(7.0d0*theta)*cos(12.0d0*z)* &
      cos(6.2831853071795865d0*t)/pi + 0.208333333333333d0*r**4*cos( &
      7.0d0*theta)*cos(12.0d0*z)/pi - 1.33333333333333d0*r**3*cos(7.0d0 &
      *theta)*cos(12.0d0*z)*cos(6.2831853071795865d0*t)/pi - &
      1.33333333333333d0*r**3*cos(7.0d0*theta)*cos(12.0d0*z)/pi + &
      2.75d0*r**2*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 2.75d0*r**2*cos(7.0d0*theta)*cos( &
      12.0d0*z)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi)/r)*((r - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t) + 1 &
      )*cos(theta)*cos(2.0d0*z)/pi + (3.0d0/4.0d0)*(r - 3)**3*(r - 1)** &
      2*(sin(12.566370614359173d0*t) + 1)*cos(theta)*cos(2.0d0*z)/(pi*r &
      ) + (3.0d0/4.0d0)*(r - 3)**2*(r - 1)**3*(sin(12.566370614359173d0 &
      *t) + 1)*cos(theta)*cos(2.0d0*z)/(pi*r) + (-21.0d0/2.0d0*r**5*sin &
      (12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 21.0d0/ &
      2.0d0*r**5*cos(theta)*cos(2.0d0*z)/pi + 90*r**4*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 90*r**4*cos( &
      theta)*cos(2.0d0*z)/pi - 285*r**3*sin(12.566370614359173d0*t)*cos &
      (theta)*cos(2.0d0*z)/pi - 285*r**3*cos(theta)*cos(2.0d0*z)/pi + &
      408*r**2*sin(12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + &
      408*r**2*cos(theta)*cos(2.0d0*z)/pi - 513.0d0/2.0d0*r*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 513.0d0/ &
      2.0d0*r*cos(theta)*cos(2.0d0*z)/pi + 54*sin(12.566370614359173d0* &
      t)*cos(theta)*cos(2.0d0*z)/pi + 54*cos(theta)*cos(2.0d0*z)/pi)/r &
      - 1.0d0/4.0d0*(r - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t) &
      + 1)*cos(theta)*cos(2.0d0*z)/(pi*r**2) - (-7.0d0/4.0d0*r**6*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 7.0d0/4.0d0* &
      r**6*cos(theta)*cos(2.0d0*z)/pi + 18*r**5*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 18*r**5*cos( &
      theta)*cos(2.0d0*z)/pi - 285.0d0/4.0d0*r**4*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 285.0d0/ &
      4.0d0*r**4*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*cos &
      (theta)*cos(2.0d0*z)/pi - 513.0d0/4.0d0*r**2*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 513.0d0/ &
      4.0d0*r**2*cos(theta)*cos(2.0d0*z)/pi + 54*r*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 54*r*cos( &
      theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*sin(12.566370614359173d0*t) &
      *cos(theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*cos(theta)*cos(2.0d0*z &
      )/pi)/r**2) + (-3.0d0/2.0d0*(r - 3)**5*(r - 1)**5*(sin( &
      12.566370614359173d0*t) + 1)*(cos(6.2831853071795865d0*t) + 1.0d0 &
      )*sin(theta)*sin(7.0d0*theta)*sin(2.0d0*z)*sin(12.0d0*z)/pi**2 - &
      3.0d0/2.0d0*(r - 3)**5*(r - 1)**5*(sin(12.566370614359173d0*t) + &
      1)*(cos(6.2831853071795865d0*t) + 1.0d0)*sin(2.0d0*z)*sin(12.0d0* &
      z)*cos(theta)*cos(7.0d0*theta)/pi**2)/r

end function

REAL*8 pure function udf_NLa_adj(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_NLa_adj = -5.0d0/4.0d0*(r - 3)**5*(r - 1)**4*(sin( &
      12.566370614359173d0*t) + 1)*(cos(6.2831853071795865d0*t) + 1.0d0 &
      )*sin(theta)*sin(2.0d0*z)*sin(12.0d0*z)*cos(7.0d0*theta)/pi**2 + &
      (5.0d0/4.0d0)*(r - 3)**5*(r - 1)**4*(sin(12.566370614359173d0*t) &
      + 1)*(cos(6.2831853071795865d0*t) + 1.0d0)*sin(7.0d0*theta)*sin( &
      2.0d0*z)*sin(12.0d0*z)*cos(theta)/pi**2 - 5.0d0/4.0d0*(r - 3)**4* &
      (r - 1)**5*(sin(12.566370614359173d0*t) + 1)*(cos( &
      6.2831853071795865d0*t) + 1.0d0)*sin(theta)*sin(2.0d0*z)*sin( &
      12.0d0*z)*cos(7.0d0*theta)/pi**2 + (5.0d0/4.0d0)*(r - 3)**4*(r - &
      1)**5*(sin(12.566370614359173d0*t) + 1)*(cos(6.2831853071795865d0 &
      *t) + 1.0d0)*sin(7.0d0*theta)*sin(2.0d0*z)*sin(12.0d0*z)*cos( &
      theta)/pi**2 + (1.0d0/2.0d0)*(r - 3)**3*(r - 1)**3*(-7.0d0/2.0d0* &
      (r - 3)**2*(r - 1)**2*(cos(6.2831853071795865d0*t) + 1.0d0)*sin( &
      12.0d0*z)*cos(7.0d0*theta)/(pi*r) - (-2.5d0*r**4*sin(12.0d0*z)* &
      cos(7.0d0*theta)*cos(6.2831853071795865d0*t)/pi - 2.5d0*r**4*sin( &
      12.0d0*z)*cos(7.0d0*theta)/pi + 16.0d0*r**3*sin(12.0d0*z)*cos( &
      7.0d0*theta)*cos(6.2831853071795865d0*t)/pi + 16.0d0*r**3*sin( &
      12.0d0*z)*cos(7.0d0*theta)/pi - 33.0d0*r**2*sin(12.0d0*z)*cos( &
      7.0d0*theta)*cos(6.2831853071795865d0*t)/pi - 33.0d0*r**2*sin( &
      12.0d0*z)*cos(7.0d0*theta)/pi + 24.0d0*r*sin(12.0d0*z)*cos(7.0d0* &
      theta)*cos(6.2831853071795865d0*t)/pi + 24.0d0*r*sin(12.0d0*z)* &
      cos(7.0d0*theta)/pi - 4.5d0*sin(12.0d0*z)*cos(7.0d0*theta)*cos( &
      6.2831853071795865d0*t)/pi - 4.5d0*sin(12.0d0*z)*cos(7.0d0*theta) &
      /pi)/r)*(sin(12.566370614359173d0*t) + 1)*sin(theta)*sin(2.0d0*z) &
      /pi + (r - 3)**3*(r - 1)**3*((7.0d0/24.0d0)*(r - 3)**2*(r - 1)**2 &
      *(cos(6.2831853071795865d0*t) + 1.0d0)*cos(7.0d0*theta)*cos( &
      12.0d0*z)/(pi*r) - (0.208333333333333d0*r**4*cos(7.0d0*theta)*cos &
      (12.0d0*z)*cos(6.2831853071795865d0*t)/pi + 0.208333333333333d0*r &
      **4*cos(7.0d0*theta)*cos(12.0d0*z)/pi - 1.33333333333333d0*r**3* &
      cos(7.0d0*theta)*cos(12.0d0*z)*cos(6.2831853071795865d0*t)/pi - &
      1.33333333333333d0*r**3*cos(7.0d0*theta)*cos(12.0d0*z)/pi + &
      2.75d0*r**2*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 2.75d0*r**2*cos(7.0d0*theta)*cos( &
      12.0d0*z)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi)/r)*(sin(12.566370614359173d0*t) + 1)*sin(theta)*cos(2.0d0* &
      z)/pi - 1.0d0/2.0d0*(r - 3)**2*(r - 1)**2*((1.0d0/2.0d0)*(r - 3) &
      **3*(r - 1)**3*(sin(12.566370614359173d0*t) + 1)*sin(theta)*sin( &
      2.0d0*z)/(pi*r) + (-3.0d0/2.0d0*r*(r - 3)**3*(r - 1)**2*(sin( &
      12.566370614359173d0*t) + 1)*sin(theta)*sin(2.0d0*z)/pi - 3.0d0/ &
      2.0d0*r*(r - 3)**2*(r - 1)**3*(sin(12.566370614359173d0*t) + 1)* &
      sin(theta)*sin(2.0d0*z)/pi - 1.0d0/2.0d0*(r - 3)**3*(r - 1)**3*( &
      sin(12.566370614359173d0*t) + 1)*sin(theta)*sin(2.0d0*z)/pi)/r)*( &
      cos(6.2831853071795865d0*t) + 1.0d0)*sin(12.0d0*z)*cos(7.0d0* &
      theta)/pi + (1.0d0/2.0d0)*(r - 3)**2*(r - 1)**2*((1.0d0/2.0d0)*(r &
      - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t) + 1)*sin(2.0d0*z) &
      *cos(theta)/(pi*r) - ((7.0d0/2.0d0)*r**6*sin(2.0d0*z)*sin( &
      12.566370614359173d0*t)*cos(theta)/pi + (7.0d0/2.0d0)*r**6*sin( &
      2.0d0*z)*cos(theta)/pi - 36*r**5*sin(2.0d0*z)*sin( &
      12.566370614359173d0*t)*cos(theta)/pi - 36*r**5*sin(2.0d0*z)*cos( &
      theta)/pi + (285.0d0/2.0d0)*r**4*sin(2.0d0*z)*sin( &
      12.566370614359173d0*t)*cos(theta)/pi + (285.0d0/2.0d0)*r**4*sin( &
      2.0d0*z)*cos(theta)/pi - 272*r**3*sin(2.0d0*z)*sin( &
      12.566370614359173d0*t)*cos(theta)/pi - 272*r**3*sin(2.0d0*z)*cos &
      (theta)/pi + (513.0d0/2.0d0)*r**2*sin(2.0d0*z)*sin( &
      12.566370614359173d0*t)*cos(theta)/pi + (513.0d0/2.0d0)*r**2*sin( &
      2.0d0*z)*cos(theta)/pi - 108*r*sin(2.0d0*z)*sin( &
      12.566370614359173d0*t)*cos(theta)/pi - 108*r*sin(2.0d0*z)*cos( &
      theta)/pi + (27.0d0/2.0d0)*sin(2.0d0*z)*sin(12.566370614359173d0* &
      t)*cos(theta)/pi + (27.0d0/2.0d0)*sin(2.0d0*z)*cos(theta)/pi)/r)* &
      (cos(6.2831853071795865d0*t) + 1.0d0)*sin(7.0d0*theta)*sin(12.0d0 &
      *z)/pi + 6*(r - 3)**2*(r - 1)**2*(-1.0d0/4.0d0*(r - 3)**3*(r - 1) &
      **3*(sin(12.566370614359173d0*t) + 1)*cos(theta)*cos(2.0d0*z)/(pi &
      *r) - (-7.0d0/4.0d0*r**6*sin(12.566370614359173d0*t)*cos(theta)* &
      cos(2.0d0*z)/pi - 7.0d0/4.0d0*r**6*cos(theta)*cos(2.0d0*z)/pi + &
      18*r**5*sin(12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + &
      18*r**5*cos(theta)*cos(2.0d0*z)/pi - 285.0d0/4.0d0*r**4*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 285.0d0/ &
      4.0d0*r**4*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*cos &
      (theta)*cos(2.0d0*z)/pi - 513.0d0/4.0d0*r**2*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 513.0d0/ &
      4.0d0*r**2*cos(theta)*cos(2.0d0*z)/pi + 54*r*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 54*r*cos( &
      theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*sin(12.566370614359173d0*t) &
      *cos(theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*cos(theta)*cos(2.0d0*z &
      )/pi)/r)*(cos(6.2831853071795865d0*t) + 1.0d0)*sin(7.0d0*theta)* &
      cos(12.0d0*z)/pi - ((r - 3)**3*(r - 1)**3*(sin( &
      12.566370614359173d0*t) + 1)*sin(theta)*cos(2.0d0*z)/pi + ((1.0d0 &
      /4.0d0)*(r - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t) + 1)* &
      sin(theta)*cos(2.0d0*z)/(pi*r) - ((7.0d0/4.0d0)*r**6*sin(theta)* &
      sin(12.566370614359173d0*t)*cos(2.0d0*z)/pi + (7.0d0/4.0d0)*r**6* &
      sin(theta)*cos(2.0d0*z)/pi - 18*r**5*sin(theta)*sin( &
      12.566370614359173d0*t)*cos(2.0d0*z)/pi - 18*r**5*sin(theta)*cos( &
      2.0d0*z)/pi + (285.0d0/4.0d0)*r**4*sin(theta)*sin( &
      12.566370614359173d0*t)*cos(2.0d0*z)/pi + (285.0d0/4.0d0)*r**4* &
      sin(theta)*cos(2.0d0*z)/pi - 136*r**3*sin(theta)*sin( &
      12.566370614359173d0*t)*cos(2.0d0*z)/pi - 136*r**3*sin(theta)*cos &
      (2.0d0*z)/pi + (513.0d0/4.0d0)*r**2*sin(theta)*sin( &
      12.566370614359173d0*t)*cos(2.0d0*z)/pi + (513.0d0/4.0d0)*r**2* &
      sin(theta)*cos(2.0d0*z)/pi - 54*r*sin(theta)*sin( &
      12.566370614359173d0*t)*cos(2.0d0*z)/pi - 54*r*sin(theta)*cos( &
      2.0d0*z)/pi + (27.0d0/4.0d0)*sin(theta)*sin(12.566370614359173d0* &
      t)*cos(2.0d0*z)/pi + (27.0d0/4.0d0)*sin(theta)*cos(2.0d0*z)/pi)/r &
      )/r)*((7.0d0/24.0d0)*(r - 3)**2*(r - 1)**2*(cos( &
      6.2831853071795865d0*t) + 1.0d0)*cos(7.0d0*theta)*cos(12.0d0*z)/( &
      pi*r) - (0.208333333333333d0*r**4*cos(7.0d0*theta)*cos(12.0d0*z)* &
      cos(6.2831853071795865d0*t)/pi + 0.208333333333333d0*r**4*cos( &
      7.0d0*theta)*cos(12.0d0*z)/pi - 1.33333333333333d0*r**3*cos(7.0d0 &
      *theta)*cos(12.0d0*z)*cos(6.2831853071795865d0*t)/pi - &
      1.33333333333333d0*r**3*cos(7.0d0*theta)*cos(12.0d0*z)/pi + &
      2.75d0*r**2*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 2.75d0*r**2*cos(7.0d0*theta)*cos( &
      12.0d0*z)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi)/r)

end function

REAL*8 pure function udf_NLz_adj(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_NLz_adj = (1.0d0/2.0d0)*(r - 3)**2*(r - 1)**2*((r - 3)**3*(r - 1)**3 &
      *(sin(12.566370614359173d0*t) + 1)*sin(theta)*cos(2.0d0*z)/pi + &
      ((1.0d0/4.0d0)*(r - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t &
      ) + 1)*sin(theta)*cos(2.0d0*z)/(pi*r) - ((7.0d0/4.0d0)*r**6*sin( &
      theta)*sin(12.566370614359173d0*t)*cos(2.0d0*z)/pi + (7.0d0/4.0d0 &
      )*r**6*sin(theta)*cos(2.0d0*z)/pi - 18*r**5*sin(theta)*sin( &
      12.566370614359173d0*t)*cos(2.0d0*z)/pi - 18*r**5*sin(theta)*cos( &
      2.0d0*z)/pi + (285.0d0/4.0d0)*r**4*sin(theta)*sin( &
      12.566370614359173d0*t)*cos(2.0d0*z)/pi + (285.0d0/4.0d0)*r**4* &
      sin(theta)*cos(2.0d0*z)/pi - 136*r**3*sin(theta)*sin( &
      12.566370614359173d0*t)*cos(2.0d0*z)/pi - 136*r**3*sin(theta)*cos &
      (2.0d0*z)/pi + (513.0d0/4.0d0)*r**2*sin(theta)*sin( &
      12.566370614359173d0*t)*cos(2.0d0*z)/pi + (513.0d0/4.0d0)*r**2* &
      sin(theta)*cos(2.0d0*z)/pi - 54*r*sin(theta)*sin( &
      12.566370614359173d0*t)*cos(2.0d0*z)/pi - 54*r*sin(theta)*cos( &
      2.0d0*z)/pi + (27.0d0/4.0d0)*sin(theta)*sin(12.566370614359173d0* &
      t)*cos(2.0d0*z)/pi + (27.0d0/4.0d0)*sin(theta)*cos(2.0d0*z)/pi)/r &
      )/r)*(cos(6.2831853071795865d0*t) + 1.0d0)*sin(7.0d0*theta)*sin( &
      12.0d0*z)/pi + (1.0d0/2.0d0)*(r - 3)**2*(r - 1)**2*(cos( &
      6.2831853071795865d0*t) + 1.0d0)*((r - 3)**3*(r - 1)**3*(sin( &
      12.566370614359173d0*t) + 1)*cos(theta)*cos(2.0d0*z)/pi + (3.0d0/ &
      4.0d0)*(r - 3)**3*(r - 1)**2*(sin(12.566370614359173d0*t) + 1)* &
      cos(theta)*cos(2.0d0*z)/(pi*r) + (3.0d0/4.0d0)*(r - 3)**2*(r - 1) &
      **3*(sin(12.566370614359173d0*t) + 1)*cos(theta)*cos(2.0d0*z)/(pi &
      *r) + (-21.0d0/2.0d0*r**5*sin(12.566370614359173d0*t)*cos(theta)* &
      cos(2.0d0*z)/pi - 21.0d0/2.0d0*r**5*cos(theta)*cos(2.0d0*z)/pi + &
      90*r**4*sin(12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + &
      90*r**4*cos(theta)*cos(2.0d0*z)/pi - 285*r**3*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 285*r**3*cos &
      (theta)*cos(2.0d0*z)/pi + 408*r**2*sin(12.566370614359173d0*t)* &
      cos(theta)*cos(2.0d0*z)/pi + 408*r**2*cos(theta)*cos(2.0d0*z)/pi &
      - 513.0d0/2.0d0*r*sin(12.566370614359173d0*t)*cos(theta)*cos( &
      2.0d0*z)/pi - 513.0d0/2.0d0*r*cos(theta)*cos(2.0d0*z)/pi + 54*sin &
      (12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 54*cos( &
      theta)*cos(2.0d0*z)/pi)/r - 1.0d0/4.0d0*(r - 3)**3*(r - 1)**3*( &
      sin(12.566370614359173d0*t) + 1)*cos(theta)*cos(2.0d0*z)/(pi*r**2 &
      ) - (-7.0d0/4.0d0*r**6*sin(12.566370614359173d0*t)*cos(theta)*cos &
      (2.0d0*z)/pi - 7.0d0/4.0d0*r**6*cos(theta)*cos(2.0d0*z)/pi + 18*r &
      **5*sin(12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 18*r &
      **5*cos(theta)*cos(2.0d0*z)/pi - 285.0d0/4.0d0*r**4*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 285.0d0/ &
      4.0d0*r**4*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*cos &
      (theta)*cos(2.0d0*z)/pi - 513.0d0/4.0d0*r**2*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 513.0d0/ &
      4.0d0*r**2*cos(theta)*cos(2.0d0*z)/pi + 54*r*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 54*r*cos( &
      theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*sin(12.566370614359173d0*t) &
      *cos(theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*cos(theta)*cos(2.0d0*z &
      )/pi)/r**2)*sin(12.0d0*z)*cos(7.0d0*theta)/pi + (r*((1.0d0/2.0d0) &
      *(r - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t) + 1)*((7.0d0/ &
      24.0d0)*(r - 3)**2*(2*r - 2)*(cos(6.2831853071795865d0*t) + 1.0d0 &
      )*cos(7.0d0*theta)*cos(12.0d0*z)/(pi*r) + (7.0d0/24.0d0)*(r - 1) &
      **2*(2*r - 6)*(cos(6.2831853071795865d0*t) + 1.0d0)*cos(7.0d0* &
      theta)*cos(12.0d0*z)/(pi*r) - (0.833333333333333d0*r**3*cos(7.0d0 &
      *theta)*cos(12.0d0*z)*cos(6.2831853071795865d0*t)/pi + &
      0.833333333333333d0*r**3*cos(7.0d0*theta)*cos(12.0d0*z)/pi - &
      4.0d0*r**2*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi - 4.0d0*r**2*cos(7.0d0*theta)*cos( &
      12.0d0*z)/pi + 5.5d0*r*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 5.5d0*r*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi - 2.0d0*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi - 2.0d0*cos(7.0d0*theta)*cos(12.0d0*z) &
      /pi)/r - 7.0d0/24.0d0*(r - 3)**2*(r - 1)**2*(cos( &
      6.2831853071795865d0*t) + 1.0d0)*cos(7.0d0*theta)*cos(12.0d0*z)/( &
      pi*r**2) + (0.208333333333333d0*r**4*cos(7.0d0*theta)*cos(12.0d0* &
      z)*cos(6.2831853071795865d0*t)/pi + 0.208333333333333d0*r**4*cos( &
      7.0d0*theta)*cos(12.0d0*z)/pi - 1.33333333333333d0*r**3*cos(7.0d0 &
      *theta)*cos(12.0d0*z)*cos(6.2831853071795865d0*t)/pi - &
      1.33333333333333d0*r**3*cos(7.0d0*theta)*cos(12.0d0*z)/pi + &
      2.75d0*r**2*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 2.75d0*r**2*cos(7.0d0*theta)*cos( &
      12.0d0*z)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi)/r**2)*sin(2.0d0*z)*cos(theta)/pi + (3.0d0/2.0d0)*(r - 3)** &
      3*(r - 1)**2*((7.0d0/24.0d0)*(r - 3)**2*(r - 1)**2*(cos( &
      6.2831853071795865d0*t) + 1.0d0)*cos(7.0d0*theta)*cos(12.0d0*z)/( &
      pi*r) - (0.208333333333333d0*r**4*cos(7.0d0*theta)*cos(12.0d0*z)* &
      cos(6.2831853071795865d0*t)/pi + 0.208333333333333d0*r**4*cos( &
      7.0d0*theta)*cos(12.0d0*z)/pi - 1.33333333333333d0*r**3*cos(7.0d0 &
      *theta)*cos(12.0d0*z)*cos(6.2831853071795865d0*t)/pi - &
      1.33333333333333d0*r**3*cos(7.0d0*theta)*cos(12.0d0*z)/pi + &
      2.75d0*r**2*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 2.75d0*r**2*cos(7.0d0*theta)*cos( &
      12.0d0*z)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi)/r)*(sin(12.566370614359173d0*t) + 1)*sin(2.0d0*z)*cos( &
      theta)/pi + (3.0d0/2.0d0)*(r - 3)**2*(r - 1)**3*((7.0d0/24.0d0)*( &
      r - 3)**2*(r - 1)**2*(cos(6.2831853071795865d0*t) + 1.0d0)*cos( &
      7.0d0*theta)*cos(12.0d0*z)/(pi*r) - (0.208333333333333d0*r**4*cos &
      (7.0d0*theta)*cos(12.0d0*z)*cos(6.2831853071795865d0*t)/pi + &
      0.208333333333333d0*r**4*cos(7.0d0*theta)*cos(12.0d0*z)/pi - &
      1.33333333333333d0*r**3*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi - 1.33333333333333d0*r**3*cos(7.0d0* &
      theta)*cos(12.0d0*z)/pi + 2.75d0*r**2*cos(7.0d0*theta)*cos(12.0d0 &
      *z)*cos(6.2831853071795865d0*t)/pi + 2.75d0*r**2*cos(7.0d0*theta) &
      *cos(12.0d0*z)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi)/r)*(sin(12.566370614359173d0*t) + 1)*sin(2.0d0*z)*cos( &
      theta)/pi + (1.0d0/2.0d0)*(r - 3)**2*(r - 1)**2*(cos( &
      6.2831853071795865d0*t) + 1.0d0)*(-3.0d0/4.0d0*(r - 3)**3*(r - 1) &
      **2*(sin(12.566370614359173d0*t) + 1)*cos(theta)*cos(2.0d0*z)/(pi &
      *r) - 3.0d0/4.0d0*(r - 3)**2*(r - 1)**3*(sin(12.566370614359173d0 &
      *t) + 1)*cos(theta)*cos(2.0d0*z)/(pi*r) - (-21.0d0/2.0d0*r**5*sin &
      (12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 21.0d0/ &
      2.0d0*r**5*cos(theta)*cos(2.0d0*z)/pi + 90*r**4*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 90*r**4*cos( &
      theta)*cos(2.0d0*z)/pi - 285*r**3*sin(12.566370614359173d0*t)*cos &
      (theta)*cos(2.0d0*z)/pi - 285*r**3*cos(theta)*cos(2.0d0*z)/pi + &
      408*r**2*sin(12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + &
      408*r**2*cos(theta)*cos(2.0d0*z)/pi - 513.0d0/2.0d0*r*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 513.0d0/ &
      2.0d0*r*cos(theta)*cos(2.0d0*z)/pi + 54*sin(12.566370614359173d0* &
      t)*cos(theta)*cos(2.0d0*z)/pi + 54*cos(theta)*cos(2.0d0*z)/pi)/r &
      + (1.0d0/4.0d0)*(r - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t &
      ) + 1)*cos(theta)*cos(2.0d0*z)/(pi*r**2) + (-7.0d0/4.0d0*r**6*sin &
      (12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 7.0d0/4.0d0 &
      *r**6*cos(theta)*cos(2.0d0*z)/pi + 18*r**5*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 18*r**5*cos( &
      theta)*cos(2.0d0*z)/pi - 285.0d0/4.0d0*r**4*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 285.0d0/ &
      4.0d0*r**4*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*cos &
      (theta)*cos(2.0d0*z)/pi - 513.0d0/4.0d0*r**2*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 513.0d0/ &
      4.0d0*r**2*cos(theta)*cos(2.0d0*z)/pi + 54*r*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 54*r*cos( &
      theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*sin(12.566370614359173d0*t) &
      *cos(theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*cos(theta)*cos(2.0d0*z &
      )/pi)/r**2)*sin(12.0d0*z)*cos(7.0d0*theta)/pi + (1.0d0/2.0d0)*(r &
      - 3)**2*(2*r - 2)*(-1.0d0/4.0d0*(r - 3)**3*(r - 1)**3*(sin( &
      12.566370614359173d0*t) + 1)*cos(theta)*cos(2.0d0*z)/(pi*r) - ( &
      -7.0d0/4.0d0*r**6*sin(12.566370614359173d0*t)*cos(theta)*cos( &
      2.0d0*z)/pi - 7.0d0/4.0d0*r**6*cos(theta)*cos(2.0d0*z)/pi + 18*r &
      **5*sin(12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 18*r &
      **5*cos(theta)*cos(2.0d0*z)/pi - 285.0d0/4.0d0*r**4*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 285.0d0/ &
      4.0d0*r**4*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*cos &
      (theta)*cos(2.0d0*z)/pi - 513.0d0/4.0d0*r**2*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 513.0d0/ &
      4.0d0*r**2*cos(theta)*cos(2.0d0*z)/pi + 54*r*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 54*r*cos( &
      theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*sin(12.566370614359173d0*t) &
      *cos(theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*cos(theta)*cos(2.0d0*z &
      )/pi)/r)*(cos(6.2831853071795865d0*t) + 1.0d0)*sin(12.0d0*z)*cos( &
      7.0d0*theta)/pi + (1.0d0/2.0d0)*(r - 1)**2*(2*r - 6)*(-1.0d0/ &
      4.0d0*(r - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t) + 1)*cos &
      (theta)*cos(2.0d0*z)/(pi*r) - (-7.0d0/4.0d0*r**6*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 7.0d0/4.0d0* &
      r**6*cos(theta)*cos(2.0d0*z)/pi + 18*r**5*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 18*r**5*cos( &
      theta)*cos(2.0d0*z)/pi - 285.0d0/4.0d0*r**4*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 285.0d0/ &
      4.0d0*r**4*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*cos &
      (theta)*cos(2.0d0*z)/pi - 513.0d0/4.0d0*r**2*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 513.0d0/ &
      4.0d0*r**2*cos(theta)*cos(2.0d0*z)/pi + 54*r*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 54*r*cos( &
      theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*sin(12.566370614359173d0*t) &
      *cos(theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*cos(theta)*cos(2.0d0*z &
      )/pi)/r)*(cos(6.2831853071795865d0*t) + 1.0d0)*sin(12.0d0*z)*cos( &
      7.0d0*theta)/pi) + (1.0d0/2.0d0)*(r - 3)**3*(r - 1)**3*((7.0d0/ &
      24.0d0)*(r - 3)**2*(r - 1)**2*(cos(6.2831853071795865d0*t) + &
      1.0d0)*cos(7.0d0*theta)*cos(12.0d0*z)/(pi*r) - ( &
      0.208333333333333d0*r**4*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 0.208333333333333d0*r**4*cos(7.0d0* &
      theta)*cos(12.0d0*z)/pi - 1.33333333333333d0*r**3*cos(7.0d0*theta &
      )*cos(12.0d0*z)*cos(6.2831853071795865d0*t)/pi - &
      1.33333333333333d0*r**3*cos(7.0d0*theta)*cos(12.0d0*z)/pi + &
      2.75d0*r**2*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 2.75d0*r**2*cos(7.0d0*theta)*cos( &
      12.0d0*z)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi)/r)*(sin(12.566370614359173d0*t) + 1)*sin(2.0d0*z)*cos( &
      theta)/pi + (1.0d0/2.0d0)*(r - 3)**2*(r - 1)**2*(-1.0d0/4.0d0*(r &
      - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t) + 1)*cos(theta)* &
      cos(2.0d0*z)/(pi*r) - (-7.0d0/4.0d0*r**6*sin(12.566370614359173d0 &
      *t)*cos(theta)*cos(2.0d0*z)/pi - 7.0d0/4.0d0*r**6*cos(theta)*cos( &
      2.0d0*z)/pi + 18*r**5*sin(12.566370614359173d0*t)*cos(theta)*cos( &
      2.0d0*z)/pi + 18*r**5*cos(theta)*cos(2.0d0*z)/pi - 285.0d0/4.0d0* &
      r**4*sin(12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - &
      285.0d0/4.0d0*r**4*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*cos &
      (theta)*cos(2.0d0*z)/pi - 513.0d0/4.0d0*r**2*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 513.0d0/ &
      4.0d0*r**2*cos(theta)*cos(2.0d0*z)/pi + 54*r*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 54*r*cos( &
      theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*sin(12.566370614359173d0*t) &
      *cos(theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*cos(theta)*cos(2.0d0*z &
      )/pi)/r)*(cos(6.2831853071795865d0*t) + 1.0d0)*sin(12.0d0*z)*cos( &
      7.0d0*theta)/pi)/r - ((1.0d0/2.0d0)*(r - 3)**3*(r - 1)**3*( &
      -49.0d0/24.0d0*(r - 3)**2*(r - 1)**2*(cos(6.2831853071795865d0*t &
      ) + 1.0d0)*sin(7.0d0*theta)*cos(12.0d0*z)/(pi*r) - ( &
      -1.45833333333333d0*r**4*sin(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi - 1.45833333333333d0*r**4*sin(7.0d0* &
      theta)*cos(12.0d0*z)/pi + 9.33333333333333d0*r**3*sin(7.0d0*theta &
      )*cos(12.0d0*z)*cos(6.2831853071795865d0*t)/pi + &
      9.33333333333333d0*r**3*sin(7.0d0*theta)*cos(12.0d0*z)/pi - &
      19.25d0*r**2*sin(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi - 19.25d0*r**2*sin(7.0d0*theta)*cos( &
      12.0d0*z)/pi + 14.0d0*r*sin(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 14.0d0*r*sin(7.0d0*theta)*cos(12.0d0 &
      *z)/pi - 2.625d0*sin(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi - 2.625d0*sin(7.0d0*theta)*cos(12.0d0* &
      z)/pi)/r)*(sin(12.566370614359173d0*t) + 1)*sin(theta)*sin(2.0d0* &
      z)/pi + (1.0d0/2.0d0)*(r - 3)**3*(r - 1)**3*((7.0d0/24.0d0)*(r - &
      3)**2*(r - 1)**2*(cos(6.2831853071795865d0*t) + 1.0d0)*cos(7.0d0* &
      theta)*cos(12.0d0*z)/(pi*r) - (0.208333333333333d0*r**4*cos(7.0d0 &
      *theta)*cos(12.0d0*z)*cos(6.2831853071795865d0*t)/pi + &
      0.208333333333333d0*r**4*cos(7.0d0*theta)*cos(12.0d0*z)/pi - &
      1.33333333333333d0*r**3*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi - 1.33333333333333d0*r**3*cos(7.0d0* &
      theta)*cos(12.0d0*z)/pi + 2.75d0*r**2*cos(7.0d0*theta)*cos(12.0d0 &
      *z)*cos(6.2831853071795865d0*t)/pi + 2.75d0*r**2*cos(7.0d0*theta) &
      *cos(12.0d0*z)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi)/r)*(sin(12.566370614359173d0*t) + 1)*sin(2.0d0*z)*cos( &
      theta)/pi + (1.0d0/2.0d0)*(r - 3)**2*(r - 1)**2*((1.0d0/4.0d0)*(r &
      - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t) + 1)*sin(theta)* &
      cos(2.0d0*z)/(pi*r) - ((7.0d0/4.0d0)*r**6*sin(theta)*sin( &
      12.566370614359173d0*t)*cos(2.0d0*z)/pi + (7.0d0/4.0d0)*r**6*sin( &
      theta)*cos(2.0d0*z)/pi - 18*r**5*sin(theta)*sin( &
      12.566370614359173d0*t)*cos(2.0d0*z)/pi - 18*r**5*sin(theta)*cos( &
      2.0d0*z)/pi + (285.0d0/4.0d0)*r**4*sin(theta)*sin( &
      12.566370614359173d0*t)*cos(2.0d0*z)/pi + (285.0d0/4.0d0)*r**4* &
      sin(theta)*cos(2.0d0*z)/pi - 136*r**3*sin(theta)*sin( &
      12.566370614359173d0*t)*cos(2.0d0*z)/pi - 136*r**3*sin(theta)*cos &
      (2.0d0*z)/pi + (513.0d0/4.0d0)*r**2*sin(theta)*sin( &
      12.566370614359173d0*t)*cos(2.0d0*z)/pi + (513.0d0/4.0d0)*r**2* &
      sin(theta)*cos(2.0d0*z)/pi - 54*r*sin(theta)*sin( &
      12.566370614359173d0*t)*cos(2.0d0*z)/pi - 54*r*sin(theta)*cos( &
      2.0d0*z)/pi + (27.0d0/4.0d0)*sin(theta)*sin(12.566370614359173d0* &
      t)*cos(2.0d0*z)/pi + (27.0d0/4.0d0)*sin(theta)*cos(2.0d0*z)/pi)/r &
      )*(cos(6.2831853071795865d0*t) + 1.0d0)*sin(7.0d0*theta)*sin( &
      12.0d0*z)/pi + (7.0d0/2.0d0)*(r - 3)**2*(r - 1)**2*(-1.0d0/4.0d0* &
      (r - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t) + 1)*cos(theta &
      )*cos(2.0d0*z)/(pi*r) - (-7.0d0/4.0d0*r**6*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 7.0d0/4.0d0* &
      r**6*cos(theta)*cos(2.0d0*z)/pi + 18*r**5*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 18*r**5*cos( &
      theta)*cos(2.0d0*z)/pi - 285.0d0/4.0d0*r**4*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 285.0d0/ &
      4.0d0*r**4*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*cos &
      (theta)*cos(2.0d0*z)/pi - 513.0d0/4.0d0*r**2*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 513.0d0/ &
      4.0d0*r**2*cos(theta)*cos(2.0d0*z)/pi + 54*r*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 54*r*cos( &
      theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*sin(12.566370614359173d0*t) &
      *cos(theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*cos(theta)*cos(2.0d0*z &
      )/pi)/r)*(cos(6.2831853071795865d0*t) + 1.0d0)*sin(12.0d0*z)*cos( &
      7.0d0*theta)/pi)/r

end function

REAL*8 pure function udf_Lr(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_Lr = -2*(r - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t) + 1)*sin( &
      2.0d0*z)*cos(theta)/pi + 3*(r - 3)*(r - 1)*(sin( &
      12.566370614359173d0*t) + 1)*((r - 3)**2 + 3*(r - 3)*(r - 1) + (r &
      - 1)**2)*sin(2.0d0*z)*cos(theta)/pi + 1.0d0*((3.0d0/2.0d0)*(r - 3 &
      )**3*(r - 1)**2*(sin(12.566370614359173d0*t) + 1)*sin(2.0d0*z)* &
      cos(theta)/pi + (3.0d0/2.0d0)*(r - 3)**2*(r - 1)**3*(sin( &
      12.566370614359173d0*t) + 1)*sin(2.0d0*z)*cos(theta)/pi)/r

end function

REAL*8 pure function udf_La(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_La = 2*(r - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t) + 1)*sin( &
      theta)*sin(2.0d0*z)/pi - 3*(r - 3)*(r - 1)*(sin( &
      12.566370614359173d0*t) + 1)*((r - 3)**2 + 3*(r - 3)*(r - 1) + (r &
      - 1)**2)*sin(theta)*sin(2.0d0*z)/pi + 1.0d0*(-3.0d0/2.0d0*(r - 3) &
      **3*(r - 1)**2*(sin(12.566370614359173d0*t) + 1)*sin(theta)*sin( &
      2.0d0*z)/pi - 3.0d0/2.0d0*(r - 3)**2*(r - 1)**3*(sin( &
      12.566370614359173d0*t) + 1)*sin(theta)*sin(2.0d0*z)/pi)/r

end function

REAL*8 pure function udf_Lz(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_Lz = 1.0d0*(-3.0d0/4.0d0*(r - 3)**3*(r - 1)**2*(sin( &
      12.566370614359173d0*t) + 1)*cos(theta)*cos(2.0d0*z)/(pi*r) - &
      3.0d0/4.0d0*(r - 3)**2*(r - 1)**3*(sin(12.566370614359173d0*t) + &
      1)*cos(theta)*cos(2.0d0*z)/(pi*r) - (-21.0d0/2.0d0*r**5*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 21.0d0/2.0d0 &
      *r**5*cos(theta)*cos(2.0d0*z)/pi + 90*r**4*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 90*r**4*cos( &
      theta)*cos(2.0d0*z)/pi - 285*r**3*sin(12.566370614359173d0*t)*cos &
      (theta)*cos(2.0d0*z)/pi - 285*r**3*cos(theta)*cos(2.0d0*z)/pi + &
      408*r**2*sin(12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + &
      408*r**2*cos(theta)*cos(2.0d0*z)/pi - 513.0d0/2.0d0*r*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 513.0d0/ &
      2.0d0*r*cos(theta)*cos(2.0d0*z)/pi + 54*sin(12.566370614359173d0* &
      t)*cos(theta)*cos(2.0d0*z)/pi + 54*cos(theta)*cos(2.0d0*z)/pi)/r &
      + (1.0d0/4.0d0)*(r - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t &
      ) + 1)*cos(theta)*cos(2.0d0*z)/(pi*r**2) + (-7.0d0/4.0d0*r**6*sin &
      (12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 7.0d0/4.0d0 &
      *r**6*cos(theta)*cos(2.0d0*z)/pi + 18*r**5*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 18*r**5*cos( &
      theta)*cos(2.0d0*z)/pi - 285.0d0/4.0d0*r**4*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 285.0d0/ &
      4.0d0*r**4*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*cos &
      (theta)*cos(2.0d0*z)/pi - 513.0d0/4.0d0*r**2*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 513.0d0/ &
      4.0d0*r**2*cos(theta)*cos(2.0d0*z)/pi + 54*r*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 54*r*cos( &
      theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*sin(12.566370614359173d0*t) &
      *cos(theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*cos(theta)*cos(2.0d0*z &
      )/pi)/r**2)/r + (-7*r**6*sin(12.566370614359173d0*t) - 7*r**6 + &
      72*r**5*sin(12.566370614359173d0*t) + 72*r**5 - 285*r**4*sin( &
      12.566370614359173d0*t) - 285*r**4 + 544*r**3*sin( &
      12.566370614359173d0*t) + 544*r**3 - 513*r**2*sin( &
      12.566370614359173d0*t) - 513*r**2 + 216*r*sin( &
      12.566370614359173d0*t) + 216*r + (r - 3)**3*(r - 1)**3*(sin( &
      12.566370614359173d0*t) + 1) - 27*sin(12.566370614359173d0*t) - &
      27)*cos(theta)*cos(2.0d0*z)/(pi*r) + ((105.0d0/2.0d0)*r**4*sin( &
      12.566370614359173d0*t) + (105.0d0/2.0d0)*r**4 - 360*r**3*sin( &
      12.566370614359173d0*t) - 360*r**3 + 855*r**2*sin( &
      12.566370614359173d0*t) + 855*r**2 - 816*r*sin( &
      12.566370614359173d0*t) - 816*r - 3.0d0/2.0d0*(r - 3)**3*(r - 1)* &
      (sin(12.566370614359173d0*t) + 1) - 9.0d0/2.0d0*(r - 3)**2*(r - 1 &
      )**2*(sin(12.566370614359173d0*t) + 1) - 3.0d0/2.0d0*(r - 3)*(r - &
      1)**3*(sin(12.566370614359173d0*t) + 1) + (513.0d0/2.0d0)*sin( &
      12.566370614359173d0*t) + 513.0d0/2.0d0 + (3.0d0/2.0d0)*(r - 3)** &
      3*(r - 1)**2*(sin(12.566370614359173d0*t) + 1)/r + (3.0d0/2.0d0)* &
      (r - 3)**2*(r - 1)**3*(sin(12.566370614359173d0*t) + 1)/r - 3*(7* &
      r**5*sin(12.566370614359173d0*t) + 7*r**5 - 60*r**4*sin( &
      12.566370614359173d0*t) - 60*r**4 + 190*r**3*sin( &
      12.566370614359173d0*t) + 190*r**3 - 272*r**2*sin( &
      12.566370614359173d0*t) - 272*r**2 + 171*r*sin( &
      12.566370614359173d0*t) + 171*r - 36*sin(12.566370614359173d0*t) &
      - 36)/r - 1.0d0/2.0d0*(r - 3)**3*(r - 1)**3*(sin( &
      12.566370614359173d0*t) + 1)/r**2 + (1.0d0/2.0d0)*(7*r**6*sin( &
      12.566370614359173d0*t) + 7*r**6 - 72*r**5*sin( &
      12.566370614359173d0*t) - 72*r**5 + 285*r**4*sin( &
      12.566370614359173d0*t) + 285*r**4 - 544*r**3*sin( &
      12.566370614359173d0*t) - 544*r**3 + 513*r**2*sin( &
      12.566370614359173d0*t) + 513*r**2 - 216*r*sin( &
      12.566370614359173d0*t) - 216*r + 27*sin(12.566370614359173d0*t) &
      + 27)/r**2)*cos(theta)*cos(2.0d0*z)/(pi*r) + 1.0d0*(-7.0d0/4.0d0* &
      r**6*sin(12.566370614359173d0*t) - 7.0d0/4.0d0*r**6 + 18*r**5*sin &
      (12.566370614359173d0*t) + 18*r**5 - 285.0d0/4.0d0*r**4*sin( &
      12.566370614359173d0*t) - 285.0d0/4.0d0*r**4 + 136*r**3*sin( &
      12.566370614359173d0*t) + 136*r**3 - 513.0d0/4.0d0*r**2*sin( &
      12.566370614359173d0*t) - 513.0d0/4.0d0*r**2 + 54*r*sin( &
      12.566370614359173d0*t) + 54*r + (1.0d0/4.0d0)*(r - 3)**3*(r - 1) &
      **3*(sin(12.566370614359173d0*t) + 1) - 27.0d0/4.0d0*sin( &
      12.566370614359173d0*t) - 27.0d0/4.0d0)*cos(theta)*cos(2.0d0*z)/( &
      pi*r**3)

end function

REAL*8 pure function udf_grada_r(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_grada_r = -3.0d0/2.0d0*(r - 3)**3*(r - 1)**2*(sin( &
      12.566370614359173d0*t) + 1)*sin(theta)*sin(2.0d0*z)/pi - 3.0d0/ &
      2.0d0*(r - 3)**2*(r - 1)**3*(sin(12.566370614359173d0*t) + 1)*sin &
      (theta)*sin(2.0d0*z)/pi

end function

REAL*8 pure function udf_grada_a(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_grada_a = -1.0d0/2.0d0*(r - 3)**3*(r - 1)**3*(sin( &
      12.566370614359173d0*t) + 1)*sin(2.0d0*z)*cos(theta)/(pi*r)

end function

REAL*8 pure function udf_grada_z(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_grada_z = -(r - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t) + 1)* &
      sin(theta)*cos(2.0d0*z)/pi

end function

REAL*8 pure function udf_gradz_r(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_gradz_r = -3.0d0/4.0d0*(r - 3)**3*(r - 1)**2*(sin( &
      12.566370614359173d0*t) + 1)*cos(theta)*cos(2.0d0*z)/(pi*r) - &
      3.0d0/4.0d0*(r - 3)**2*(r - 1)**3*(sin(12.566370614359173d0*t) + &
      1)*cos(theta)*cos(2.0d0*z)/(pi*r) - (-21.0d0/2.0d0*r**5*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 21.0d0/2.0d0 &
      *r**5*cos(theta)*cos(2.0d0*z)/pi + 90*r**4*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 90*r**4*cos( &
      theta)*cos(2.0d0*z)/pi - 285*r**3*sin(12.566370614359173d0*t)*cos &
      (theta)*cos(2.0d0*z)/pi - 285*r**3*cos(theta)*cos(2.0d0*z)/pi + &
      408*r**2*sin(12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + &
      408*r**2*cos(theta)*cos(2.0d0*z)/pi - 513.0d0/2.0d0*r*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 513.0d0/ &
      2.0d0*r*cos(theta)*cos(2.0d0*z)/pi + 54*sin(12.566370614359173d0* &
      t)*cos(theta)*cos(2.0d0*z)/pi + 54*cos(theta)*cos(2.0d0*z)/pi)/r &
      + (1.0d0/4.0d0)*(r - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t &
      ) + 1)*cos(theta)*cos(2.0d0*z)/(pi*r**2) + (-7.0d0/4.0d0*r**6*sin &
      (12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 7.0d0/4.0d0 &
      *r**6*cos(theta)*cos(2.0d0*z)/pi + 18*r**5*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 18*r**5*cos( &
      theta)*cos(2.0d0*z)/pi - 285.0d0/4.0d0*r**4*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 285.0d0/ &
      4.0d0*r**4*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*cos &
      (theta)*cos(2.0d0*z)/pi - 513.0d0/4.0d0*r**2*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 513.0d0/ &
      4.0d0*r**2*cos(theta)*cos(2.0d0*z)/pi + 54*r*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 54*r*cos( &
      theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*sin(12.566370614359173d0*t) &
      *cos(theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*cos(theta)*cos(2.0d0*z &
      )/pi)/r**2

end function

REAL*8 pure function udf_gradz_a(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_gradz_a = ((1.0d0/4.0d0)*(r - 3)**3*(r - 1)**3*(sin( &
      12.566370614359173d0*t) + 1)*sin(theta)*cos(2.0d0*z)/(pi*r) - (( &
      7.0d0/4.0d0)*r**6*sin(theta)*sin(12.566370614359173d0*t)*cos( &
      2.0d0*z)/pi + (7.0d0/4.0d0)*r**6*sin(theta)*cos(2.0d0*z)/pi - 18* &
      r**5*sin(theta)*sin(12.566370614359173d0*t)*cos(2.0d0*z)/pi - 18* &
      r**5*sin(theta)*cos(2.0d0*z)/pi + (285.0d0/4.0d0)*r**4*sin(theta) &
      *sin(12.566370614359173d0*t)*cos(2.0d0*z)/pi + (285.0d0/4.0d0)*r &
      **4*sin(theta)*cos(2.0d0*z)/pi - 136*r**3*sin(theta)*sin( &
      12.566370614359173d0*t)*cos(2.0d0*z)/pi - 136*r**3*sin(theta)*cos &
      (2.0d0*z)/pi + (513.0d0/4.0d0)*r**2*sin(theta)*sin( &
      12.566370614359173d0*t)*cos(2.0d0*z)/pi + (513.0d0/4.0d0)*r**2* &
      sin(theta)*cos(2.0d0*z)/pi - 54*r*sin(theta)*sin( &
      12.566370614359173d0*t)*cos(2.0d0*z)/pi - 54*r*sin(theta)*cos( &
      2.0d0*z)/pi + (27.0d0/4.0d0)*sin(theta)*sin(12.566370614359173d0* &
      t)*cos(2.0d0*z)/pi + (27.0d0/4.0d0)*sin(theta)*cos(2.0d0*z)/pi)/r &
      )/r

end function

REAL*8 pure function udf_gradz_z(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_gradz_z = (1.0d0/2.0d0)*(r - 3)**3*(r - 1)**3*(sin( &
      12.566370614359173d0*t) + 1)*sin(2.0d0*z)*cos(theta)/(pi*r) - (( &
      7.0d0/2.0d0)*r**6*sin(2.0d0*z)*sin(12.566370614359173d0*t)*cos( &
      theta)/pi + (7.0d0/2.0d0)*r**6*sin(2.0d0*z)*cos(theta)/pi - 36*r &
      **5*sin(2.0d0*z)*sin(12.566370614359173d0*t)*cos(theta)/pi - 36*r &
      **5*sin(2.0d0*z)*cos(theta)/pi + (285.0d0/2.0d0)*r**4*sin(2.0d0*z &
      )*sin(12.566370614359173d0*t)*cos(theta)/pi + (285.0d0/2.0d0)*r** &
      4*sin(2.0d0*z)*cos(theta)/pi - 272*r**3*sin(2.0d0*z)*sin( &
      12.566370614359173d0*t)*cos(theta)/pi - 272*r**3*sin(2.0d0*z)*cos &
      (theta)/pi + (513.0d0/2.0d0)*r**2*sin(2.0d0*z)*sin( &
      12.566370614359173d0*t)*cos(theta)/pi + (513.0d0/2.0d0)*r**2*sin( &
      2.0d0*z)*cos(theta)/pi - 108*r*sin(2.0d0*z)*sin( &
      12.566370614359173d0*t)*cos(theta)/pi - 108*r*sin(2.0d0*z)*cos( &
      theta)/pi + (27.0d0/2.0d0)*sin(2.0d0*z)*sin(12.566370614359173d0* &
      t)*cos(theta)/pi + (27.0d0/2.0d0)*sin(2.0d0*z)*cos(theta)/pi)/r

end function

REAL*8 pure function udf_gradr_r(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_gradr_r = (3.0d0/2.0d0)*(r - 3)**3*(r - 1)**2*(sin( &
      12.566370614359173d0*t) + 1)*sin(2.0d0*z)*cos(theta)/pi + (3.0d0/ &
      2.0d0)*(r - 3)**2*(r - 1)**3*(sin(12.566370614359173d0*t) + 1)* &
      sin(2.0d0*z)*cos(theta)/pi

end function

REAL*8 pure function udf_gradr_a(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_gradr_a = -1.0d0/2.0d0*(r - 3)**3*(r - 1)**3*(sin( &
      12.566370614359173d0*t) + 1)*sin(theta)*sin(2.0d0*z)/(pi*r)

end function

REAL*8 pure function udf_gradr_z(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_gradr_z = (r - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t) + 1)* &
      cos(theta)*cos(2.0d0*z)/pi

end function

REAL*8 pure function udf_scm_ur(t, theta, z, r, nu)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r
REAL*8, intent(in) :: nu

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_scm_ur = -nu*(-2*(r - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t) &
      + 1)*sin(2.0d0*z)*cos(theta)/pi + 3*(r - 3)*(r - 1)*(sin( &
      12.566370614359173d0*t) + 1)*((r - 3)**2 + 3*(r - 3)*(r - 1) + (r &
      - 1)**2)*sin(2.0d0*z)*cos(theta)/pi + 1.0d0*((3.0d0/2.0d0)*(r - 3 &
      )**3*(r - 1)**2*(sin(12.566370614359173d0*t) + 1)*sin(2.0d0*z)* &
      cos(theta)/pi + (3.0d0/2.0d0)*(r - 3)**2*(r - 1)**3*(sin( &
      12.566370614359173d0*t) + 1)*sin(2.0d0*z)*cos(theta)/pi)/r) + ( &
      3.0d0/2.0d0)*(r - 3)**5*(r - 1)**5*(sin(12.566370614359173d0*t) + &
      1)**2*((1.0d0/2.0d0)*r*cos(2.0d0*theta) + (1.0d0/2.0d0)*r - cos( &
      2.0d0*theta) - 1)/pi**2 + 2*(r - 3)**3*(r - 1)**3*sin(2.0d0*z)* &
      cos(theta)*cos(12.566370614359173d0*t)

end function

REAL*8 pure function udf_scm_ua(t, theta, z, r, nu)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r
REAL*8, intent(in) :: nu

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_scm_ua = -nu*(2*(r - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t) + &
      1)*sin(theta)*sin(2.0d0*z)/pi - 3*(r - 3)*(r - 1)*(sin( &
      12.566370614359173d0*t) + 1)*((r - 3)**2 + 3*(r - 3)*(r - 1) + (r &
      - 1)**2)*sin(theta)*sin(2.0d0*z)/pi + 1.0d0*(-3.0d0/2.0d0*(r - 3) &
      **3*(r - 1)**2*(sin(12.566370614359173d0*t) + 1)*sin(theta)*sin( &
      2.0d0*z)/pi - 3.0d0/2.0d0*(r - 3)**2*(r - 1)**3*(sin( &
      12.566370614359173d0*t) + 1)*sin(theta)*sin(2.0d0*z)/pi)/r) + ( &
      3.0d0/2.0d0)*(1 - 1.0d0/2.0d0*r)*(r - 3)**5*(r - 1)**5*(sin( &
      12.566370614359173d0*t) + 1)**2*sin(2.0d0*theta)/pi**2 - 2*(r - 3 &
      )**3*(r - 1)**3*sin(theta)*sin(2.0d0*z)*cos(12.566370614359173d0* &
      t)

end function

REAL*8 pure function udf_scm_uz(t, theta, z, r, nu)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r
REAL*8, intent(in) :: nu

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_scm_uz = -nu*(1.0d0*(-3.0d0/4.0d0*(r - 3)**3*(r - 1)**2*(sin( &
      12.566370614359173d0*t) + 1)*cos(theta)*cos(2.0d0*z)/(pi*r) - &
      3.0d0/4.0d0*(r - 3)**2*(r - 1)**3*(sin(12.566370614359173d0*t) + &
      1)*cos(theta)*cos(2.0d0*z)/(pi*r) - (-21.0d0/2.0d0*r**5*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 21.0d0/2.0d0 &
      *r**5*cos(theta)*cos(2.0d0*z)/pi + 90*r**4*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 90*r**4*cos( &
      theta)*cos(2.0d0*z)/pi - 285*r**3*sin(12.566370614359173d0*t)*cos &
      (theta)*cos(2.0d0*z)/pi - 285*r**3*cos(theta)*cos(2.0d0*z)/pi + &
      408*r**2*sin(12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + &
      408*r**2*cos(theta)*cos(2.0d0*z)/pi - 513.0d0/2.0d0*r*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 513.0d0/ &
      2.0d0*r*cos(theta)*cos(2.0d0*z)/pi + 54*sin(12.566370614359173d0* &
      t)*cos(theta)*cos(2.0d0*z)/pi + 54*cos(theta)*cos(2.0d0*z)/pi)/r &
      + (1.0d0/4.0d0)*(r - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t &
      ) + 1)*cos(theta)*cos(2.0d0*z)/(pi*r**2) + (-7.0d0/4.0d0*r**6*sin &
      (12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 7.0d0/4.0d0 &
      *r**6*cos(theta)*cos(2.0d0*z)/pi + 18*r**5*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 18*r**5*cos( &
      theta)*cos(2.0d0*z)/pi - 285.0d0/4.0d0*r**4*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 285.0d0/ &
      4.0d0*r**4*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*cos &
      (theta)*cos(2.0d0*z)/pi - 513.0d0/4.0d0*r**2*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 513.0d0/ &
      4.0d0*r**2*cos(theta)*cos(2.0d0*z)/pi + 54*r*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 54*r*cos( &
      theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*sin(12.566370614359173d0*t) &
      *cos(theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*cos(theta)*cos(2.0d0*z &
      )/pi)/r**2)/r + (-7*r**6*sin(12.566370614359173d0*t) - 7*r**6 + &
      72*r**5*sin(12.566370614359173d0*t) + 72*r**5 - 285*r**4*sin( &
      12.566370614359173d0*t) - 285*r**4 + 544*r**3*sin( &
      12.566370614359173d0*t) + 544*r**3 - 513*r**2*sin( &
      12.566370614359173d0*t) - 513*r**2 + 216*r*sin( &
      12.566370614359173d0*t) + 216*r + (r - 3)**3*(r - 1)**3*(sin( &
      12.566370614359173d0*t) + 1) - 27*sin(12.566370614359173d0*t) - &
      27)*cos(theta)*cos(2.0d0*z)/(pi*r) + ((105.0d0/2.0d0)*r**4*sin( &
      12.566370614359173d0*t) + (105.0d0/2.0d0)*r**4 - 360*r**3*sin( &
      12.566370614359173d0*t) - 360*r**3 + 855*r**2*sin( &
      12.566370614359173d0*t) + 855*r**2 - 816*r*sin( &
      12.566370614359173d0*t) - 816*r - 3.0d0/2.0d0*(r - 3)**3*(r - 1)* &
      (sin(12.566370614359173d0*t) + 1) - 9.0d0/2.0d0*(r - 3)**2*(r - 1 &
      )**2*(sin(12.566370614359173d0*t) + 1) - 3.0d0/2.0d0*(r - 3)*(r - &
      1)**3*(sin(12.566370614359173d0*t) + 1) + (513.0d0/2.0d0)*sin( &
      12.566370614359173d0*t) + 513.0d0/2.0d0 + (3.0d0/2.0d0)*(r - 3)** &
      3*(r - 1)**2*(sin(12.566370614359173d0*t) + 1)/r + (3.0d0/2.0d0)* &
      (r - 3)**2*(r - 1)**3*(sin(12.566370614359173d0*t) + 1)/r - 3*(7* &
      r**5*sin(12.566370614359173d0*t) + 7*r**5 - 60*r**4*sin( &
      12.566370614359173d0*t) - 60*r**4 + 190*r**3*sin( &
      12.566370614359173d0*t) + 190*r**3 - 272*r**2*sin( &
      12.566370614359173d0*t) - 272*r**2 + 171*r*sin( &
      12.566370614359173d0*t) + 171*r - 36*sin(12.566370614359173d0*t) &
      - 36)/r - 1.0d0/2.0d0*(r - 3)**3*(r - 1)**3*(sin( &
      12.566370614359173d0*t) + 1)/r**2 + (1.0d0/2.0d0)*(7*r**6*sin( &
      12.566370614359173d0*t) + 7*r**6 - 72*r**5*sin( &
      12.566370614359173d0*t) - 72*r**5 + 285*r**4*sin( &
      12.566370614359173d0*t) + 285*r**4 - 544*r**3*sin( &
      12.566370614359173d0*t) - 544*r**3 + 513*r**2*sin( &
      12.566370614359173d0*t) + 513*r**2 - 216*r*sin( &
      12.566370614359173d0*t) - 216*r + 27*sin(12.566370614359173d0*t) &
      + 27)/r**2)*cos(theta)*cos(2.0d0*z)/(pi*r) + 1.0d0*(-7.0d0/4.0d0* &
      r**6*sin(12.566370614359173d0*t) - 7.0d0/4.0d0*r**6 + 18*r**5*sin &
      (12.566370614359173d0*t) + 18*r**5 - 285.0d0/4.0d0*r**4*sin( &
      12.566370614359173d0*t) - 285.0d0/4.0d0*r**4 + 136*r**3*sin( &
      12.566370614359173d0*t) + 136*r**3 - 513.0d0/4.0d0*r**2*sin( &
      12.566370614359173d0*t) - 513.0d0/4.0d0*r**2 + 54*r*sin( &
      12.566370614359173d0*t) + 54*r + (1.0d0/4.0d0)*(r - 3)**3*(r - 1) &
      **3*(sin(12.566370614359173d0*t) + 1) - 27.0d0/4.0d0*sin( &
      12.566370614359173d0*t) - 27.0d0/4.0d0)*cos(theta)*cos(2.0d0*z)/( &
      pi*r**3)) + (3.0d0/4.0d0)*(r - 3)**4*(r - 1)**4*(sin( &
      12.566370614359173d0*t) + 1)**2*(-r**3*cos(2.0d0*theta) + 5*r**2* &
      cos(2.0d0*theta) - r**2 - 8*r*cos(2.0d0*theta) + 3*r + 3*cos( &
      2.0d0*theta) - 3)*sin(2.0d0*z)*cos(2.0d0*z)/(pi**2*r) - (r - 3)** &
      3*(r - 1)**3*cos(theta)*cos(2.0d0*z)*cos(12.566370614359173d0*t)/ &
      r - (-7*r**6*cos(theta)*cos(2.0d0*z)*cos(12.566370614359173d0*t) &
      + 72*r**5*cos(theta)*cos(2.0d0*z)*cos(12.566370614359173d0*t) - &
      285*r**4*cos(theta)*cos(2.0d0*z)*cos(12.566370614359173d0*t) + &
      544*r**3*cos(theta)*cos(2.0d0*z)*cos(12.566370614359173d0*t) - &
      513*r**2*cos(theta)*cos(2.0d0*z)*cos(12.566370614359173d0*t) + &
      216*r*cos(theta)*cos(2.0d0*z)*cos(12.566370614359173d0*t) - 27* &
      cos(theta)*cos(2.0d0*z)*cos(12.566370614359173d0*t))/r

end function

REAL*8 pure function udf_scm_ur_adj(t, theta, z, r, nu)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r
REAL*8, intent(in) :: nu

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_scm_ur_adj = nu*(72*(r - 3)**2*(r - 1)**2*(cos(6.2831853071795865d0* &
      t) + 1.0d0)*sin(12.0d0*z)*cos(7.0d0*theta)/pi - (cos( &
      6.2831853071795865d0*t) + 1.0d0)*((r - 3)**2 + 4*(r - 3)*(r - 1) &
      + (r - 1)**2)*sin(12.0d0*z)*cos(7.0d0*theta)/pi + 1.0d0*(-1.0d0/ &
      2.0d0*(r - 3)**2*(2*r - 2)*(cos(6.2831853071795865d0*t) + 1.0d0)* &
      sin(12.0d0*z)*cos(7.0d0*theta)/pi - 1.0d0/2.0d0*(r - 1)**2*(2*r - &
      6)*(cos(6.2831853071795865d0*t) + 1.0d0)*sin(12.0d0*z)*cos(7.0d0* &
      theta)/pi)/r + 18.0d0*(r - 3)**2*(r - 1)**2*(cos( &
      6.2831853071795865d0*t) + 1.0d0)*sin(12.0d0*z)*cos(7.0d0*theta)/( &
      pi*r**2)) - 1.0d0/2.0d0*(r - 3)**3*(r - 1)**3*(-7.0d0/2.0d0*(r - &
      3)**2*(r - 1)**2*(cos(6.2831853071795865d0*t) + 1.0d0)*sin(12.0d0 &
      *z)*cos(7.0d0*theta)/(pi*r) - (-2.5d0*r**4*sin(12.0d0*z)*cos( &
      7.0d0*theta)*cos(6.2831853071795865d0*t)/pi - 2.5d0*r**4*sin( &
      12.0d0*z)*cos(7.0d0*theta)/pi + 16.0d0*r**3*sin(12.0d0*z)*cos( &
      7.0d0*theta)*cos(6.2831853071795865d0*t)/pi + 16.0d0*r**3*sin( &
      12.0d0*z)*cos(7.0d0*theta)/pi - 33.0d0*r**2*sin(12.0d0*z)*cos( &
      7.0d0*theta)*cos(6.2831853071795865d0*t)/pi - 33.0d0*r**2*sin( &
      12.0d0*z)*cos(7.0d0*theta)/pi + 24.0d0*r*sin(12.0d0*z)*cos(7.0d0* &
      theta)*cos(6.2831853071795865d0*t)/pi + 24.0d0*r*sin(12.0d0*z)* &
      cos(7.0d0*theta)/pi - 4.5d0*sin(12.0d0*z)*cos(7.0d0*theta)*cos( &
      6.2831853071795865d0*t)/pi - 4.5d0*sin(12.0d0*z)*cos(7.0d0*theta) &
      /pi)/r)*(sin(12.566370614359173d0*t) + 1)*sin(2.0d0*z)*cos(theta) &
      /pi - (r - 3)**3*(r - 1)**3*((7.0d0/24.0d0)*(r - 3)**2*(r - 1)**2 &
      *(cos(6.2831853071795865d0*t) + 1.0d0)*cos(7.0d0*theta)*cos( &
      12.0d0*z)/(pi*r) - (0.208333333333333d0*r**4*cos(7.0d0*theta)*cos &
      (12.0d0*z)*cos(6.2831853071795865d0*t)/pi + 0.208333333333333d0*r &
      **4*cos(7.0d0*theta)*cos(12.0d0*z)/pi - 1.33333333333333d0*r**3* &
      cos(7.0d0*theta)*cos(12.0d0*z)*cos(6.2831853071795865d0*t)/pi - &
      1.33333333333333d0*r**3*cos(7.0d0*theta)*cos(12.0d0*z)/pi + &
      2.75d0*r**2*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 2.75d0*r**2*cos(7.0d0*theta)*cos( &
      12.0d0*z)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi)/r)*(sin(12.566370614359173d0*t) + 1)*cos(theta)*cos(2.0d0* &
      z)/pi + (r - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t) + 1)* &
      sin(2.0d0*z)*cos(theta)/pi - 1.0d0/2.0d0*(r - 3)**2*(r - 1)**2*(( &
      1.0d0/2.0d0)*(r - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t) + &
      1)*sin(theta)*sin(2.0d0*z)/(pi*r) + (-3.0d0/2.0d0*r*(r - 3)**3*(r &
      - 1)**2*(sin(12.566370614359173d0*t) + 1)*sin(theta)*sin(2.0d0*z) &
      /pi - 3.0d0/2.0d0*r*(r - 3)**2*(r - 1)**3*(sin( &
      12.566370614359173d0*t) + 1)*sin(theta)*sin(2.0d0*z)/pi - 1.0d0/ &
      2.0d0*(r - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t) + 1)*sin &
      (theta)*sin(2.0d0*z)/pi)/r)*(cos(6.2831853071795865d0*t) + 1.0d0) &
      *sin(7.0d0*theta)*sin(12.0d0*z)/pi - 1.0d0/2.0d0*(r - 3)**2*(r - &
      1)**2*((1.0d0/2.0d0)*(r - 3)**3*(r - 1)**3*(sin( &
      12.566370614359173d0*t) + 1)*sin(2.0d0*z)*cos(theta)/(pi*r) - (( &
      7.0d0/2.0d0)*r**6*sin(2.0d0*z)*sin(12.566370614359173d0*t)*cos( &
      theta)/pi + (7.0d0/2.0d0)*r**6*sin(2.0d0*z)*cos(theta)/pi - 36*r &
      **5*sin(2.0d0*z)*sin(12.566370614359173d0*t)*cos(theta)/pi - 36*r &
      **5*sin(2.0d0*z)*cos(theta)/pi + (285.0d0/2.0d0)*r**4*sin(2.0d0*z &
      )*sin(12.566370614359173d0*t)*cos(theta)/pi + (285.0d0/2.0d0)*r** &
      4*sin(2.0d0*z)*cos(theta)/pi - 272*r**3*sin(2.0d0*z)*sin( &
      12.566370614359173d0*t)*cos(theta)/pi - 272*r**3*sin(2.0d0*z)*cos &
      (theta)/pi + (513.0d0/2.0d0)*r**2*sin(2.0d0*z)*sin( &
      12.566370614359173d0*t)*cos(theta)/pi + (513.0d0/2.0d0)*r**2*sin( &
      2.0d0*z)*cos(theta)/pi - 108*r*sin(2.0d0*z)*sin( &
      12.566370614359173d0*t)*cos(theta)/pi - 108*r*sin(2.0d0*z)*cos( &
      theta)/pi + (27.0d0/2.0d0)*sin(2.0d0*z)*sin(12.566370614359173d0* &
      t)*cos(theta)/pi + (27.0d0/2.0d0)*sin(2.0d0*z)*cos(theta)/pi)/r)* &
      (cos(6.2831853071795865d0*t) + 1.0d0)*sin(12.0d0*z)*cos(7.0d0* &
      theta)/pi - 6*(r - 3)**2*(r - 1)**2*(-1.0d0/4.0d0*(r - 3)**3*(r - &
      1)**3*(sin(12.566370614359173d0*t) + 1)*cos(theta)*cos(2.0d0*z)/( &
      pi*r) - (-7.0d0/4.0d0*r**6*sin(12.566370614359173d0*t)*cos(theta) &
      *cos(2.0d0*z)/pi - 7.0d0/4.0d0*r**6*cos(theta)*cos(2.0d0*z)/pi + &
      18*r**5*sin(12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + &
      18*r**5*cos(theta)*cos(2.0d0*z)/pi - 285.0d0/4.0d0*r**4*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 285.0d0/ &
      4.0d0*r**4*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*cos &
      (theta)*cos(2.0d0*z)/pi - 513.0d0/4.0d0*r**2*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 513.0d0/ &
      4.0d0*r**2*cos(theta)*cos(2.0d0*z)/pi + 54*r*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 54*r*cos( &
      theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*sin(12.566370614359173d0*t) &
      *cos(theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*cos(theta)*cos(2.0d0*z &
      )/pi)/r)*(cos(6.2831853071795865d0*t) + 1.0d0)*cos(7.0d0*theta)* &
      cos(12.0d0*z)/pi + (r - 3)**2*(r - 1)**2*sin(12.0d0*z)*sin( &
      6.2831853071795865d0*t)*cos(7.0d0*theta) + ((7.0d0/24.0d0)*(r - 3 &
      )**2*(r - 1)**2*(cos(6.2831853071795865d0*t) + 1.0d0)*cos(7.0d0* &
      theta)*cos(12.0d0*z)/(pi*r) - (0.208333333333333d0*r**4*cos(7.0d0 &
      *theta)*cos(12.0d0*z)*cos(6.2831853071795865d0*t)/pi + &
      0.208333333333333d0*r**4*cos(7.0d0*theta)*cos(12.0d0*z)/pi - &
      1.33333333333333d0*r**3*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi - 1.33333333333333d0*r**3*cos(7.0d0* &
      theta)*cos(12.0d0*z)/pi + 2.75d0*r**2*cos(7.0d0*theta)*cos(12.0d0 &
      *z)*cos(6.2831853071795865d0*t)/pi + 2.75d0*r**2*cos(7.0d0*theta) &
      *cos(12.0d0*z)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi)/r)*((r - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t) + 1 &
      )*cos(theta)*cos(2.0d0*z)/pi + (3.0d0/4.0d0)*(r - 3)**3*(r - 1)** &
      2*(sin(12.566370614359173d0*t) + 1)*cos(theta)*cos(2.0d0*z)/(pi*r &
      ) + (3.0d0/4.0d0)*(r - 3)**2*(r - 1)**3*(sin(12.566370614359173d0 &
      *t) + 1)*cos(theta)*cos(2.0d0*z)/(pi*r) + (-21.0d0/2.0d0*r**5*sin &
      (12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 21.0d0/ &
      2.0d0*r**5*cos(theta)*cos(2.0d0*z)/pi + 90*r**4*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 90*r**4*cos( &
      theta)*cos(2.0d0*z)/pi - 285*r**3*sin(12.566370614359173d0*t)*cos &
      (theta)*cos(2.0d0*z)/pi - 285*r**3*cos(theta)*cos(2.0d0*z)/pi + &
      408*r**2*sin(12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + &
      408*r**2*cos(theta)*cos(2.0d0*z)/pi - 513.0d0/2.0d0*r*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 513.0d0/ &
      2.0d0*r*cos(theta)*cos(2.0d0*z)/pi + 54*sin(12.566370614359173d0* &
      t)*cos(theta)*cos(2.0d0*z)/pi + 54*cos(theta)*cos(2.0d0*z)/pi)/r &
      - 1.0d0/4.0d0*(r - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t) &
      + 1)*cos(theta)*cos(2.0d0*z)/(pi*r**2) - (-7.0d0/4.0d0*r**6*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 7.0d0/4.0d0* &
      r**6*cos(theta)*cos(2.0d0*z)/pi + 18*r**5*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 18*r**5*cos( &
      theta)*cos(2.0d0*z)/pi - 285.0d0/4.0d0*r**4*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 285.0d0/ &
      4.0d0*r**4*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*cos &
      (theta)*cos(2.0d0*z)/pi - 513.0d0/4.0d0*r**2*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 513.0d0/ &
      4.0d0*r**2*cos(theta)*cos(2.0d0*z)/pi + 54*r*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 54*r*cos( &
      theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*sin(12.566370614359173d0*t) &
      *cos(theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*cos(theta)*cos(2.0d0*z &
      )/pi)/r**2) + (-3.0d0/2.0d0*(r - 3)**5*(r - 1)**5*(sin( &
      12.566370614359173d0*t) + 1)*(cos(6.2831853071795865d0*t) + 1.0d0 &
      )*sin(theta)*sin(7.0d0*theta)*sin(2.0d0*z)*sin(12.0d0*z)/pi**2 - &
      3.0d0/2.0d0*(r - 3)**5*(r - 1)**5*(sin(12.566370614359173d0*t) + &
      1)*(cos(6.2831853071795865d0*t) + 1.0d0)*sin(2.0d0*z)*sin(12.0d0* &
      z)*cos(theta)*cos(7.0d0*theta)/pi**2)/r

end function

REAL*8 pure function udf_scm_ua_adj(t, theta, z, r, nu)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r
REAL*8, intent(in) :: nu

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_scm_ua_adj = nu*(-72*(r - 3)**2*(r - 1)**2*(cos(6.2831853071795865d0 &
      *t) + 1.0d0)*sin(7.0d0*theta)*sin(12.0d0*z)/pi + (cos( &
      6.2831853071795865d0*t) + 1.0d0)*((r - 3)**2 + 4*(r - 3)*(r - 1) &
      + (r - 1)**2)*sin(7.0d0*theta)*sin(12.0d0*z)/pi + 1.0d0*((1.0d0/ &
      2.0d0)*(r - 3)**2*(2*r - 2)*(cos(6.2831853071795865d0*t) + 1.0d0) &
      *sin(7.0d0*theta)*sin(12.0d0*z)/pi + (1.0d0/2.0d0)*(r - 1)**2*(2* &
      r - 6)*(cos(6.2831853071795865d0*t) + 1.0d0)*sin(7.0d0*theta)*sin &
      (12.0d0*z)/pi)/r - 18.0d0*(r - 3)**2*(r - 1)**2*(cos( &
      6.2831853071795865d0*t) + 1.0d0)*sin(7.0d0*theta)*sin(12.0d0*z)/( &
      pi*r**2)) - 5.0d0/4.0d0*(r - 3)**5*(r - 1)**4*(sin( &
      12.566370614359173d0*t) + 1)*(cos(6.2831853071795865d0*t) + 1.0d0 &
      )*sin(theta)*sin(2.0d0*z)*sin(12.0d0*z)*cos(7.0d0*theta)/pi**2 + &
      (5.0d0/4.0d0)*(r - 3)**5*(r - 1)**4*(sin(12.566370614359173d0*t) &
      + 1)*(cos(6.2831853071795865d0*t) + 1.0d0)*sin(7.0d0*theta)*sin( &
      2.0d0*z)*sin(12.0d0*z)*cos(theta)/pi**2 - 5.0d0/4.0d0*(r - 3)**4* &
      (r - 1)**5*(sin(12.566370614359173d0*t) + 1)*(cos( &
      6.2831853071795865d0*t) + 1.0d0)*sin(theta)*sin(2.0d0*z)*sin( &
      12.0d0*z)*cos(7.0d0*theta)/pi**2 + (5.0d0/4.0d0)*(r - 3)**4*(r - &
      1)**5*(sin(12.566370614359173d0*t) + 1)*(cos(6.2831853071795865d0 &
      *t) + 1.0d0)*sin(7.0d0*theta)*sin(2.0d0*z)*sin(12.0d0*z)*cos( &
      theta)/pi**2 + (1.0d0/2.0d0)*(r - 3)**3*(r - 1)**3*(-7.0d0/2.0d0* &
      (r - 3)**2*(r - 1)**2*(cos(6.2831853071795865d0*t) + 1.0d0)*sin( &
      12.0d0*z)*cos(7.0d0*theta)/(pi*r) - (-2.5d0*r**4*sin(12.0d0*z)* &
      cos(7.0d0*theta)*cos(6.2831853071795865d0*t)/pi - 2.5d0*r**4*sin( &
      12.0d0*z)*cos(7.0d0*theta)/pi + 16.0d0*r**3*sin(12.0d0*z)*cos( &
      7.0d0*theta)*cos(6.2831853071795865d0*t)/pi + 16.0d0*r**3*sin( &
      12.0d0*z)*cos(7.0d0*theta)/pi - 33.0d0*r**2*sin(12.0d0*z)*cos( &
      7.0d0*theta)*cos(6.2831853071795865d0*t)/pi - 33.0d0*r**2*sin( &
      12.0d0*z)*cos(7.0d0*theta)/pi + 24.0d0*r*sin(12.0d0*z)*cos(7.0d0* &
      theta)*cos(6.2831853071795865d0*t)/pi + 24.0d0*r*sin(12.0d0*z)* &
      cos(7.0d0*theta)/pi - 4.5d0*sin(12.0d0*z)*cos(7.0d0*theta)*cos( &
      6.2831853071795865d0*t)/pi - 4.5d0*sin(12.0d0*z)*cos(7.0d0*theta) &
      /pi)/r)*(sin(12.566370614359173d0*t) + 1)*sin(theta)*sin(2.0d0*z) &
      /pi + (r - 3)**3*(r - 1)**3*((7.0d0/24.0d0)*(r - 3)**2*(r - 1)**2 &
      *(cos(6.2831853071795865d0*t) + 1.0d0)*cos(7.0d0*theta)*cos( &
      12.0d0*z)/(pi*r) - (0.208333333333333d0*r**4*cos(7.0d0*theta)*cos &
      (12.0d0*z)*cos(6.2831853071795865d0*t)/pi + 0.208333333333333d0*r &
      **4*cos(7.0d0*theta)*cos(12.0d0*z)/pi - 1.33333333333333d0*r**3* &
      cos(7.0d0*theta)*cos(12.0d0*z)*cos(6.2831853071795865d0*t)/pi - &
      1.33333333333333d0*r**3*cos(7.0d0*theta)*cos(12.0d0*z)/pi + &
      2.75d0*r**2*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 2.75d0*r**2*cos(7.0d0*theta)*cos( &
      12.0d0*z)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi)/r)*(sin(12.566370614359173d0*t) + 1)*sin(theta)*cos(2.0d0* &
      z)/pi - (r - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t) + 1)* &
      sin(theta)*sin(2.0d0*z)/pi - 1.0d0/2.0d0*(r - 3)**2*(r - 1)**2*(( &
      1.0d0/2.0d0)*(r - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t) + &
      1)*sin(theta)*sin(2.0d0*z)/(pi*r) + (-3.0d0/2.0d0*r*(r - 3)**3*(r &
      - 1)**2*(sin(12.566370614359173d0*t) + 1)*sin(theta)*sin(2.0d0*z) &
      /pi - 3.0d0/2.0d0*r*(r - 3)**2*(r - 1)**3*(sin( &
      12.566370614359173d0*t) + 1)*sin(theta)*sin(2.0d0*z)/pi - 1.0d0/ &
      2.0d0*(r - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t) + 1)*sin &
      (theta)*sin(2.0d0*z)/pi)/r)*(cos(6.2831853071795865d0*t) + 1.0d0) &
      *sin(12.0d0*z)*cos(7.0d0*theta)/pi + (1.0d0/2.0d0)*(r - 3)**2*(r &
      - 1)**2*((1.0d0/2.0d0)*(r - 3)**3*(r - 1)**3*(sin( &
      12.566370614359173d0*t) + 1)*sin(2.0d0*z)*cos(theta)/(pi*r) - (( &
      7.0d0/2.0d0)*r**6*sin(2.0d0*z)*sin(12.566370614359173d0*t)*cos( &
      theta)/pi + (7.0d0/2.0d0)*r**6*sin(2.0d0*z)*cos(theta)/pi - 36*r &
      **5*sin(2.0d0*z)*sin(12.566370614359173d0*t)*cos(theta)/pi - 36*r &
      **5*sin(2.0d0*z)*cos(theta)/pi + (285.0d0/2.0d0)*r**4*sin(2.0d0*z &
      )*sin(12.566370614359173d0*t)*cos(theta)/pi + (285.0d0/2.0d0)*r** &
      4*sin(2.0d0*z)*cos(theta)/pi - 272*r**3*sin(2.0d0*z)*sin( &
      12.566370614359173d0*t)*cos(theta)/pi - 272*r**3*sin(2.0d0*z)*cos &
      (theta)/pi + (513.0d0/2.0d0)*r**2*sin(2.0d0*z)*sin( &
      12.566370614359173d0*t)*cos(theta)/pi + (513.0d0/2.0d0)*r**2*sin( &
      2.0d0*z)*cos(theta)/pi - 108*r*sin(2.0d0*z)*sin( &
      12.566370614359173d0*t)*cos(theta)/pi - 108*r*sin(2.0d0*z)*cos( &
      theta)/pi + (27.0d0/2.0d0)*sin(2.0d0*z)*sin(12.566370614359173d0* &
      t)*cos(theta)/pi + (27.0d0/2.0d0)*sin(2.0d0*z)*cos(theta)/pi)/r)* &
      (cos(6.2831853071795865d0*t) + 1.0d0)*sin(7.0d0*theta)*sin(12.0d0 &
      *z)/pi + 6*(r - 3)**2*(r - 1)**2*(-1.0d0/4.0d0*(r - 3)**3*(r - 1) &
      **3*(sin(12.566370614359173d0*t) + 1)*cos(theta)*cos(2.0d0*z)/(pi &
      *r) - (-7.0d0/4.0d0*r**6*sin(12.566370614359173d0*t)*cos(theta)* &
      cos(2.0d0*z)/pi - 7.0d0/4.0d0*r**6*cos(theta)*cos(2.0d0*z)/pi + &
      18*r**5*sin(12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + &
      18*r**5*cos(theta)*cos(2.0d0*z)/pi - 285.0d0/4.0d0*r**4*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 285.0d0/ &
      4.0d0*r**4*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*cos &
      (theta)*cos(2.0d0*z)/pi - 513.0d0/4.0d0*r**2*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 513.0d0/ &
      4.0d0*r**2*cos(theta)*cos(2.0d0*z)/pi + 54*r*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 54*r*cos( &
      theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*sin(12.566370614359173d0*t) &
      *cos(theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*cos(theta)*cos(2.0d0*z &
      )/pi)/r)*(cos(6.2831853071795865d0*t) + 1.0d0)*sin(7.0d0*theta)* &
      cos(12.0d0*z)/pi - (r - 3)**2*(r - 1)**2*sin(7.0d0*theta)*sin( &
      12.0d0*z)*sin(6.2831853071795865d0*t) - ((r - 3)**3*(r - 1)**3*( &
      sin(12.566370614359173d0*t) + 1)*sin(theta)*cos(2.0d0*z)/pi + (( &
      1.0d0/4.0d0)*(r - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t) + &
      1)*sin(theta)*cos(2.0d0*z)/(pi*r) - ((7.0d0/4.0d0)*r**6*sin(theta &
      )*sin(12.566370614359173d0*t)*cos(2.0d0*z)/pi + (7.0d0/4.0d0)*r** &
      6*sin(theta)*cos(2.0d0*z)/pi - 18*r**5*sin(theta)*sin( &
      12.566370614359173d0*t)*cos(2.0d0*z)/pi - 18*r**5*sin(theta)*cos( &
      2.0d0*z)/pi + (285.0d0/4.0d0)*r**4*sin(theta)*sin( &
      12.566370614359173d0*t)*cos(2.0d0*z)/pi + (285.0d0/4.0d0)*r**4* &
      sin(theta)*cos(2.0d0*z)/pi - 136*r**3*sin(theta)*sin( &
      12.566370614359173d0*t)*cos(2.0d0*z)/pi - 136*r**3*sin(theta)*cos &
      (2.0d0*z)/pi + (513.0d0/4.0d0)*r**2*sin(theta)*sin( &
      12.566370614359173d0*t)*cos(2.0d0*z)/pi + (513.0d0/4.0d0)*r**2* &
      sin(theta)*cos(2.0d0*z)/pi - 54*r*sin(theta)*sin( &
      12.566370614359173d0*t)*cos(2.0d0*z)/pi - 54*r*sin(theta)*cos( &
      2.0d0*z)/pi + (27.0d0/4.0d0)*sin(theta)*sin(12.566370614359173d0* &
      t)*cos(2.0d0*z)/pi + (27.0d0/4.0d0)*sin(theta)*cos(2.0d0*z)/pi)/r &
      )/r)*((7.0d0/24.0d0)*(r - 3)**2*(r - 1)**2*(cos( &
      6.2831853071795865d0*t) + 1.0d0)*cos(7.0d0*theta)*cos(12.0d0*z)/( &
      pi*r) - (0.208333333333333d0*r**4*cos(7.0d0*theta)*cos(12.0d0*z)* &
      cos(6.2831853071795865d0*t)/pi + 0.208333333333333d0*r**4*cos( &
      7.0d0*theta)*cos(12.0d0*z)/pi - 1.33333333333333d0*r**3*cos(7.0d0 &
      *theta)*cos(12.0d0*z)*cos(6.2831853071795865d0*t)/pi - &
      1.33333333333333d0*r**3*cos(7.0d0*theta)*cos(12.0d0*z)/pi + &
      2.75d0*r**2*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 2.75d0*r**2*cos(7.0d0*theta)*cos( &
      12.0d0*z)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi)/r)

end function

REAL*8 pure function udf_scm_uz_adj(t, theta, z, r, nu)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r
REAL*8, intent(in) :: nu

REAL*8, parameter :: pi = 3.1415926535897932d0
udf_scm_uz_adj = nu*(1.0d0*((7.0d0/24.0d0)*(r - 3)**2*(2*r - 2)*(cos( &
      6.2831853071795865d0*t) + 1.0d0)*cos(7.0d0*theta)*cos(12.0d0*z)/( &
      pi*r) + (7.0d0/24.0d0)*(r - 1)**2*(2*r - 6)*(cos( &
      6.2831853071795865d0*t) + 1.0d0)*cos(7.0d0*theta)*cos(12.0d0*z)/( &
      pi*r) - (0.833333333333333d0*r**3*cos(7.0d0*theta)*cos(12.0d0*z)* &
      cos(6.2831853071795865d0*t)/pi + 0.833333333333333d0*r**3*cos( &
      7.0d0*theta)*cos(12.0d0*z)/pi - 4.0d0*r**2*cos(7.0d0*theta)*cos( &
      12.0d0*z)*cos(6.2831853071795865d0*t)/pi - 4.0d0*r**2*cos(7.0d0* &
      theta)*cos(12.0d0*z)/pi + 5.5d0*r*cos(7.0d0*theta)*cos(12.0d0*z)* &
      cos(6.2831853071795865d0*t)/pi + 5.5d0*r*cos(7.0d0*theta)*cos( &
      12.0d0*z)/pi - 2.0d0*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi - 2.0d0*cos(7.0d0*theta)*cos(12.0d0*z) &
      /pi)/r - 7.0d0/24.0d0*(r - 3)**2*(r - 1)**2*(cos( &
      6.2831853071795865d0*t) + 1.0d0)*cos(7.0d0*theta)*cos(12.0d0*z)/( &
      pi*r**2) + (0.208333333333333d0*r**4*cos(7.0d0*theta)*cos(12.0d0* &
      z)*cos(6.2831853071795865d0*t)/pi + 0.208333333333333d0*r**4*cos( &
      7.0d0*theta)*cos(12.0d0*z)/pi - 1.33333333333333d0*r**3*cos(7.0d0 &
      *theta)*cos(12.0d0*z)*cos(6.2831853071795865d0*t)/pi - &
      1.33333333333333d0*r**3*cos(7.0d0*theta)*cos(12.0d0*z)/pi + &
      2.75d0*r**2*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 2.75d0*r**2*cos(7.0d0*theta)*cos( &
      12.0d0*z)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi)/r**2)/r + (30.0d0*r**4*cos(6.2831853071795865d0*t) + &
      30.0d0*r**4 - 192.0d0*r**3*cos(6.2831853071795865d0*t) - 192.0d0* &
      r**3 + 396.0d0*r**2*cos(6.2831853071795865d0*t) + 396.0d0*r**2 - &
      288.0d0*r*cos(6.2831853071795865d0*t) - 288.0d0*r - 42*(r - 3)**2 &
      *(r - 1)**2*(cos(6.2831853071795865d0*t) + 1.0d0) + 54.0d0*cos( &
      6.2831853071795865d0*t) + 54.0d0)*cos(7.0d0*theta)*cos(12.0d0*z)/ &
      (pi*r) + (-2.5d0*r**2*cos(6.2831853071795865d0*t) - 2.5d0*r**2 + &
      8.0d0*r*cos(6.2831853071795865d0*t) + 8.0d0*r + (7.0d0/12.0d0)*(r &
      - 3)**2*(cos(6.2831853071795865d0*t) + 1.0d0) + (7.0d0/3.0d0)*(r &
      - 3)*(r - 1)*(cos(6.2831853071795865d0*t) + 1.0d0) + (7.0d0/ &
      12.0d0)*(r - 1)**2*(cos(6.2831853071795865d0*t) + 1.0d0) - 5.5d0* &
      cos(6.2831853071795865d0*t) - 5.5d0 - 7.0d0/6.0d0*(r - 3)**2*(r - &
      1)*(cos(6.2831853071795865d0*t) + 1.0d0)/r - 7.0d0/6.0d0*(r - 3)* &
      (r - 1)**2*(cos(6.2831853071795865d0*t) + 1.0d0)/r + 2*( &
      0.833333333333333d0*r**3*cos(6.2831853071795865d0*t) + &
      0.833333333333333d0*r**3 - 4.0d0*r**2*cos(6.2831853071795865d0*t &
      ) - 4.0d0*r**2 + 5.5d0*r*cos(6.2831853071795865d0*t) + 5.5d0*r - &
      2.0d0*cos(6.2831853071795865d0*t) - 2.0d0)/r + (7.0d0/12.0d0)*(r &
      - 3)**2*(r - 1)**2*(cos(6.2831853071795865d0*t) + 1.0d0)/r**2 - 2 &
      *(0.208333333333333d0*r**4*cos(6.2831853071795865d0*t) + &
      0.208333333333333d0*r**4 - 1.33333333333333d0*r**3*cos( &
      6.2831853071795865d0*t) - 1.33333333333333d0*r**3 + 2.75d0*r**2* &
      cos(6.2831853071795865d0*t) + 2.75d0*r**2 - 2.0d0*r*cos( &
      6.2831853071795865d0*t) - 2.0d0*r + 0.375d0*cos( &
      6.2831853071795865d0*t) + 0.375d0)/r**2)*cos(7.0d0*theta)*cos( &
      12.0d0*z)/(pi*r) + 0.0416666666666667d0*(245.0d0*r**4*cos( &
      6.2831853071795865d0*t) + 245.0d0*r**4 - 1568.0d0*r**3*cos( &
      6.2831853071795865d0*t) - 1568.0d0*r**3 + 3234.0d0*r**2*cos( &
      6.2831853071795865d0*t) + 3234.0d0*r**2 - 2352.0d0*r*cos( &
      6.2831853071795865d0*t) - 2352.0d0*r - 343*(r - 3)**2*(r - 1)**2* &
      (cos(6.2831853071795865d0*t) + 1.0d0) + 441.0d0*cos( &
      6.2831853071795865d0*t) + 441.0d0)*cos(7.0d0*theta)*cos(12.0d0*z) &
      /(pi*r**3)) + (1.0d0/2.0d0)*(r - 3)**2*(r - 1)**2*((r - 3)**3*(r &
      - 1)**3*(sin(12.566370614359173d0*t) + 1)*sin(theta)*cos(2.0d0*z) &
      /pi + ((1.0d0/4.0d0)*(r - 3)**3*(r - 1)**3*(sin( &
      12.566370614359173d0*t) + 1)*sin(theta)*cos(2.0d0*z)/(pi*r) - (( &
      7.0d0/4.0d0)*r**6*sin(theta)*sin(12.566370614359173d0*t)*cos( &
      2.0d0*z)/pi + (7.0d0/4.0d0)*r**6*sin(theta)*cos(2.0d0*z)/pi - 18* &
      r**5*sin(theta)*sin(12.566370614359173d0*t)*cos(2.0d0*z)/pi - 18* &
      r**5*sin(theta)*cos(2.0d0*z)/pi + (285.0d0/4.0d0)*r**4*sin(theta) &
      *sin(12.566370614359173d0*t)*cos(2.0d0*z)/pi + (285.0d0/4.0d0)*r &
      **4*sin(theta)*cos(2.0d0*z)/pi - 136*r**3*sin(theta)*sin( &
      12.566370614359173d0*t)*cos(2.0d0*z)/pi - 136*r**3*sin(theta)*cos &
      (2.0d0*z)/pi + (513.0d0/4.0d0)*r**2*sin(theta)*sin( &
      12.566370614359173d0*t)*cos(2.0d0*z)/pi + (513.0d0/4.0d0)*r**2* &
      sin(theta)*cos(2.0d0*z)/pi - 54*r*sin(theta)*sin( &
      12.566370614359173d0*t)*cos(2.0d0*z)/pi - 54*r*sin(theta)*cos( &
      2.0d0*z)/pi + (27.0d0/4.0d0)*sin(theta)*sin(12.566370614359173d0* &
      t)*cos(2.0d0*z)/pi + (27.0d0/4.0d0)*sin(theta)*cos(2.0d0*z)/pi)/r &
      )/r)*(cos(6.2831853071795865d0*t) + 1.0d0)*sin(7.0d0*theta)*sin( &
      12.0d0*z)/pi + (1.0d0/2.0d0)*(r - 3)**2*(r - 1)**2*(cos( &
      6.2831853071795865d0*t) + 1.0d0)*((r - 3)**3*(r - 1)**3*(sin( &
      12.566370614359173d0*t) + 1)*cos(theta)*cos(2.0d0*z)/pi + (3.0d0/ &
      4.0d0)*(r - 3)**3*(r - 1)**2*(sin(12.566370614359173d0*t) + 1)* &
      cos(theta)*cos(2.0d0*z)/(pi*r) + (3.0d0/4.0d0)*(r - 3)**2*(r - 1) &
      **3*(sin(12.566370614359173d0*t) + 1)*cos(theta)*cos(2.0d0*z)/(pi &
      *r) + (-21.0d0/2.0d0*r**5*sin(12.566370614359173d0*t)*cos(theta)* &
      cos(2.0d0*z)/pi - 21.0d0/2.0d0*r**5*cos(theta)*cos(2.0d0*z)/pi + &
      90*r**4*sin(12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + &
      90*r**4*cos(theta)*cos(2.0d0*z)/pi - 285*r**3*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 285*r**3*cos &
      (theta)*cos(2.0d0*z)/pi + 408*r**2*sin(12.566370614359173d0*t)* &
      cos(theta)*cos(2.0d0*z)/pi + 408*r**2*cos(theta)*cos(2.0d0*z)/pi &
      - 513.0d0/2.0d0*r*sin(12.566370614359173d0*t)*cos(theta)*cos( &
      2.0d0*z)/pi - 513.0d0/2.0d0*r*cos(theta)*cos(2.0d0*z)/pi + 54*sin &
      (12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 54*cos( &
      theta)*cos(2.0d0*z)/pi)/r - 1.0d0/4.0d0*(r - 3)**3*(r - 1)**3*( &
      sin(12.566370614359173d0*t) + 1)*cos(theta)*cos(2.0d0*z)/(pi*r**2 &
      ) - (-7.0d0/4.0d0*r**6*sin(12.566370614359173d0*t)*cos(theta)*cos &
      (2.0d0*z)/pi - 7.0d0/4.0d0*r**6*cos(theta)*cos(2.0d0*z)/pi + 18*r &
      **5*sin(12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 18*r &
      **5*cos(theta)*cos(2.0d0*z)/pi - 285.0d0/4.0d0*r**4*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 285.0d0/ &
      4.0d0*r**4*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*cos &
      (theta)*cos(2.0d0*z)/pi - 513.0d0/4.0d0*r**2*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 513.0d0/ &
      4.0d0*r**2*cos(theta)*cos(2.0d0*z)/pi + 54*r*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 54*r*cos( &
      theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*sin(12.566370614359173d0*t) &
      *cos(theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*cos(theta)*cos(2.0d0*z &
      )/pi)/r**2)*sin(12.0d0*z)*cos(7.0d0*theta)/pi - 1.0d0/2.0d0*(r - &
      3)**3*(r - 1)**3*(sin(12.566370614359173d0*t) + 1)*cos(theta)*cos &
      (2.0d0*z)/(pi*r) - 7.0d0/12.0d0*(r - 3)**2*(r - 1)**2*sin( &
      6.2831853071795865d0*t)*cos(7.0d0*theta)*cos(12.0d0*z)/r + (r*(( &
      1.0d0/2.0d0)*(r - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t) + &
      1)*((7.0d0/24.0d0)*(r - 3)**2*(2*r - 2)*(cos(6.2831853071795865d0 &
      *t) + 1.0d0)*cos(7.0d0*theta)*cos(12.0d0*z)/(pi*r) + (7.0d0/ &
      24.0d0)*(r - 1)**2*(2*r - 6)*(cos(6.2831853071795865d0*t) + 1.0d0 &
      )*cos(7.0d0*theta)*cos(12.0d0*z)/(pi*r) - (0.833333333333333d0*r &
      **3*cos(7.0d0*theta)*cos(12.0d0*z)*cos(6.2831853071795865d0*t)/pi &
      + 0.833333333333333d0*r**3*cos(7.0d0*theta)*cos(12.0d0*z)/pi - &
      4.0d0*r**2*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi - 4.0d0*r**2*cos(7.0d0*theta)*cos( &
      12.0d0*z)/pi + 5.5d0*r*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 5.5d0*r*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi - 2.0d0*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi - 2.0d0*cos(7.0d0*theta)*cos(12.0d0*z) &
      /pi)/r - 7.0d0/24.0d0*(r - 3)**2*(r - 1)**2*(cos( &
      6.2831853071795865d0*t) + 1.0d0)*cos(7.0d0*theta)*cos(12.0d0*z)/( &
      pi*r**2) + (0.208333333333333d0*r**4*cos(7.0d0*theta)*cos(12.0d0* &
      z)*cos(6.2831853071795865d0*t)/pi + 0.208333333333333d0*r**4*cos( &
      7.0d0*theta)*cos(12.0d0*z)/pi - 1.33333333333333d0*r**3*cos(7.0d0 &
      *theta)*cos(12.0d0*z)*cos(6.2831853071795865d0*t)/pi - &
      1.33333333333333d0*r**3*cos(7.0d0*theta)*cos(12.0d0*z)/pi + &
      2.75d0*r**2*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 2.75d0*r**2*cos(7.0d0*theta)*cos( &
      12.0d0*z)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi)/r**2)*sin(2.0d0*z)*cos(theta)/pi + (3.0d0/2.0d0)*(r - 3)** &
      3*(r - 1)**2*((7.0d0/24.0d0)*(r - 3)**2*(r - 1)**2*(cos( &
      6.2831853071795865d0*t) + 1.0d0)*cos(7.0d0*theta)*cos(12.0d0*z)/( &
      pi*r) - (0.208333333333333d0*r**4*cos(7.0d0*theta)*cos(12.0d0*z)* &
      cos(6.2831853071795865d0*t)/pi + 0.208333333333333d0*r**4*cos( &
      7.0d0*theta)*cos(12.0d0*z)/pi - 1.33333333333333d0*r**3*cos(7.0d0 &
      *theta)*cos(12.0d0*z)*cos(6.2831853071795865d0*t)/pi - &
      1.33333333333333d0*r**3*cos(7.0d0*theta)*cos(12.0d0*z)/pi + &
      2.75d0*r**2*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 2.75d0*r**2*cos(7.0d0*theta)*cos( &
      12.0d0*z)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi)/r)*(sin(12.566370614359173d0*t) + 1)*sin(2.0d0*z)*cos( &
      theta)/pi + (3.0d0/2.0d0)*(r - 3)**2*(r - 1)**3*((7.0d0/24.0d0)*( &
      r - 3)**2*(r - 1)**2*(cos(6.2831853071795865d0*t) + 1.0d0)*cos( &
      7.0d0*theta)*cos(12.0d0*z)/(pi*r) - (0.208333333333333d0*r**4*cos &
      (7.0d0*theta)*cos(12.0d0*z)*cos(6.2831853071795865d0*t)/pi + &
      0.208333333333333d0*r**4*cos(7.0d0*theta)*cos(12.0d0*z)/pi - &
      1.33333333333333d0*r**3*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi - 1.33333333333333d0*r**3*cos(7.0d0* &
      theta)*cos(12.0d0*z)/pi + 2.75d0*r**2*cos(7.0d0*theta)*cos(12.0d0 &
      *z)*cos(6.2831853071795865d0*t)/pi + 2.75d0*r**2*cos(7.0d0*theta) &
      *cos(12.0d0*z)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi)/r)*(sin(12.566370614359173d0*t) + 1)*sin(2.0d0*z)*cos( &
      theta)/pi + (1.0d0/2.0d0)*(r - 3)**2*(r - 1)**2*(cos( &
      6.2831853071795865d0*t) + 1.0d0)*(-3.0d0/4.0d0*(r - 3)**3*(r - 1) &
      **2*(sin(12.566370614359173d0*t) + 1)*cos(theta)*cos(2.0d0*z)/(pi &
      *r) - 3.0d0/4.0d0*(r - 3)**2*(r - 1)**3*(sin(12.566370614359173d0 &
      *t) + 1)*cos(theta)*cos(2.0d0*z)/(pi*r) - (-21.0d0/2.0d0*r**5*sin &
      (12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 21.0d0/ &
      2.0d0*r**5*cos(theta)*cos(2.0d0*z)/pi + 90*r**4*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 90*r**4*cos( &
      theta)*cos(2.0d0*z)/pi - 285*r**3*sin(12.566370614359173d0*t)*cos &
      (theta)*cos(2.0d0*z)/pi - 285*r**3*cos(theta)*cos(2.0d0*z)/pi + &
      408*r**2*sin(12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + &
      408*r**2*cos(theta)*cos(2.0d0*z)/pi - 513.0d0/2.0d0*r*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 513.0d0/ &
      2.0d0*r*cos(theta)*cos(2.0d0*z)/pi + 54*sin(12.566370614359173d0* &
      t)*cos(theta)*cos(2.0d0*z)/pi + 54*cos(theta)*cos(2.0d0*z)/pi)/r &
      + (1.0d0/4.0d0)*(r - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t &
      ) + 1)*cos(theta)*cos(2.0d0*z)/(pi*r**2) + (-7.0d0/4.0d0*r**6*sin &
      (12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 7.0d0/4.0d0 &
      *r**6*cos(theta)*cos(2.0d0*z)/pi + 18*r**5*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 18*r**5*cos( &
      theta)*cos(2.0d0*z)/pi - 285.0d0/4.0d0*r**4*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 285.0d0/ &
      4.0d0*r**4*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*cos &
      (theta)*cos(2.0d0*z)/pi - 513.0d0/4.0d0*r**2*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 513.0d0/ &
      4.0d0*r**2*cos(theta)*cos(2.0d0*z)/pi + 54*r*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 54*r*cos( &
      theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*sin(12.566370614359173d0*t) &
      *cos(theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*cos(theta)*cos(2.0d0*z &
      )/pi)/r**2)*sin(12.0d0*z)*cos(7.0d0*theta)/pi + (1.0d0/2.0d0)*(r &
      - 3)**2*(2*r - 2)*(-1.0d0/4.0d0*(r - 3)**3*(r - 1)**3*(sin( &
      12.566370614359173d0*t) + 1)*cos(theta)*cos(2.0d0*z)/(pi*r) - ( &
      -7.0d0/4.0d0*r**6*sin(12.566370614359173d0*t)*cos(theta)*cos( &
      2.0d0*z)/pi - 7.0d0/4.0d0*r**6*cos(theta)*cos(2.0d0*z)/pi + 18*r &
      **5*sin(12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 18*r &
      **5*cos(theta)*cos(2.0d0*z)/pi - 285.0d0/4.0d0*r**4*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 285.0d0/ &
      4.0d0*r**4*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*cos &
      (theta)*cos(2.0d0*z)/pi - 513.0d0/4.0d0*r**2*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 513.0d0/ &
      4.0d0*r**2*cos(theta)*cos(2.0d0*z)/pi + 54*r*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 54*r*cos( &
      theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*sin(12.566370614359173d0*t) &
      *cos(theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*cos(theta)*cos(2.0d0*z &
      )/pi)/r)*(cos(6.2831853071795865d0*t) + 1.0d0)*sin(12.0d0*z)*cos( &
      7.0d0*theta)/pi + (1.0d0/2.0d0)*(r - 1)**2*(2*r - 6)*(-1.0d0/ &
      4.0d0*(r - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t) + 1)*cos &
      (theta)*cos(2.0d0*z)/(pi*r) - (-7.0d0/4.0d0*r**6*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 7.0d0/4.0d0* &
      r**6*cos(theta)*cos(2.0d0*z)/pi + 18*r**5*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 18*r**5*cos( &
      theta)*cos(2.0d0*z)/pi - 285.0d0/4.0d0*r**4*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 285.0d0/ &
      4.0d0*r**4*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*cos &
      (theta)*cos(2.0d0*z)/pi - 513.0d0/4.0d0*r**2*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 513.0d0/ &
      4.0d0*r**2*cos(theta)*cos(2.0d0*z)/pi + 54*r*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 54*r*cos( &
      theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*sin(12.566370614359173d0*t) &
      *cos(theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*cos(theta)*cos(2.0d0*z &
      )/pi)/r)*(cos(6.2831853071795865d0*t) + 1.0d0)*sin(12.0d0*z)*cos( &
      7.0d0*theta)/pi) + (1.0d0/2.0d0)*(r - 3)**3*(r - 1)**3*((7.0d0/ &
      24.0d0)*(r - 3)**2*(r - 1)**2*(cos(6.2831853071795865d0*t) + &
      1.0d0)*cos(7.0d0*theta)*cos(12.0d0*z)/(pi*r) - ( &
      0.208333333333333d0*r**4*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 0.208333333333333d0*r**4*cos(7.0d0* &
      theta)*cos(12.0d0*z)/pi - 1.33333333333333d0*r**3*cos(7.0d0*theta &
      )*cos(12.0d0*z)*cos(6.2831853071795865d0*t)/pi - &
      1.33333333333333d0*r**3*cos(7.0d0*theta)*cos(12.0d0*z)/pi + &
      2.75d0*r**2*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 2.75d0*r**2*cos(7.0d0*theta)*cos( &
      12.0d0*z)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi)/r)*(sin(12.566370614359173d0*t) + 1)*sin(2.0d0*z)*cos( &
      theta)/pi + (1.0d0/2.0d0)*(r - 3)**2*(r - 1)**2*(-1.0d0/4.0d0*(r &
      - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t) + 1)*cos(theta)* &
      cos(2.0d0*z)/(pi*r) - (-7.0d0/4.0d0*r**6*sin(12.566370614359173d0 &
      *t)*cos(theta)*cos(2.0d0*z)/pi - 7.0d0/4.0d0*r**6*cos(theta)*cos( &
      2.0d0*z)/pi + 18*r**5*sin(12.566370614359173d0*t)*cos(theta)*cos( &
      2.0d0*z)/pi + 18*r**5*cos(theta)*cos(2.0d0*z)/pi - 285.0d0/4.0d0* &
      r**4*sin(12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - &
      285.0d0/4.0d0*r**4*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*cos &
      (theta)*cos(2.0d0*z)/pi - 513.0d0/4.0d0*r**2*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 513.0d0/ &
      4.0d0*r**2*cos(theta)*cos(2.0d0*z)/pi + 54*r*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 54*r*cos( &
      theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*sin(12.566370614359173d0*t) &
      *cos(theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*cos(theta)*cos(2.0d0*z &
      )/pi)/r)*(cos(6.2831853071795865d0*t) + 1.0d0)*sin(12.0d0*z)*cos( &
      7.0d0*theta)/pi)/r - ((1.0d0/2.0d0)*(r - 3)**3*(r - 1)**3*( &
      -49.0d0/24.0d0*(r - 3)**2*(r - 1)**2*(cos(6.2831853071795865d0*t &
      ) + 1.0d0)*sin(7.0d0*theta)*cos(12.0d0*z)/(pi*r) - ( &
      -1.45833333333333d0*r**4*sin(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi - 1.45833333333333d0*r**4*sin(7.0d0* &
      theta)*cos(12.0d0*z)/pi + 9.33333333333333d0*r**3*sin(7.0d0*theta &
      )*cos(12.0d0*z)*cos(6.2831853071795865d0*t)/pi + &
      9.33333333333333d0*r**3*sin(7.0d0*theta)*cos(12.0d0*z)/pi - &
      19.25d0*r**2*sin(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi - 19.25d0*r**2*sin(7.0d0*theta)*cos( &
      12.0d0*z)/pi + 14.0d0*r*sin(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 14.0d0*r*sin(7.0d0*theta)*cos(12.0d0 &
      *z)/pi - 2.625d0*sin(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi - 2.625d0*sin(7.0d0*theta)*cos(12.0d0* &
      z)/pi)/r)*(sin(12.566370614359173d0*t) + 1)*sin(theta)*sin(2.0d0* &
      z)/pi + (1.0d0/2.0d0)*(r - 3)**3*(r - 1)**3*((7.0d0/24.0d0)*(r - &
      3)**2*(r - 1)**2*(cos(6.2831853071795865d0*t) + 1.0d0)*cos(7.0d0* &
      theta)*cos(12.0d0*z)/(pi*r) - (0.208333333333333d0*r**4*cos(7.0d0 &
      *theta)*cos(12.0d0*z)*cos(6.2831853071795865d0*t)/pi + &
      0.208333333333333d0*r**4*cos(7.0d0*theta)*cos(12.0d0*z)/pi - &
      1.33333333333333d0*r**3*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi - 1.33333333333333d0*r**3*cos(7.0d0* &
      theta)*cos(12.0d0*z)/pi + 2.75d0*r**2*cos(7.0d0*theta)*cos(12.0d0 &
      *z)*cos(6.2831853071795865d0*t)/pi + 2.75d0*r**2*cos(7.0d0*theta) &
      *cos(12.0d0*z)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi - 2.0d0*r*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0*z)*cos( &
      6.2831853071795865d0*t)/pi + 0.375d0*cos(7.0d0*theta)*cos(12.0d0* &
      z)/pi)/r)*(sin(12.566370614359173d0*t) + 1)*sin(2.0d0*z)*cos( &
      theta)/pi + (1.0d0/2.0d0)*(r - 3)**2*(r - 1)**2*((1.0d0/4.0d0)*(r &
      - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t) + 1)*sin(theta)* &
      cos(2.0d0*z)/(pi*r) - ((7.0d0/4.0d0)*r**6*sin(theta)*sin( &
      12.566370614359173d0*t)*cos(2.0d0*z)/pi + (7.0d0/4.0d0)*r**6*sin( &
      theta)*cos(2.0d0*z)/pi - 18*r**5*sin(theta)*sin( &
      12.566370614359173d0*t)*cos(2.0d0*z)/pi - 18*r**5*sin(theta)*cos( &
      2.0d0*z)/pi + (285.0d0/4.0d0)*r**4*sin(theta)*sin( &
      12.566370614359173d0*t)*cos(2.0d0*z)/pi + (285.0d0/4.0d0)*r**4* &
      sin(theta)*cos(2.0d0*z)/pi - 136*r**3*sin(theta)*sin( &
      12.566370614359173d0*t)*cos(2.0d0*z)/pi - 136*r**3*sin(theta)*cos &
      (2.0d0*z)/pi + (513.0d0/4.0d0)*r**2*sin(theta)*sin( &
      12.566370614359173d0*t)*cos(2.0d0*z)/pi + (513.0d0/4.0d0)*r**2* &
      sin(theta)*cos(2.0d0*z)/pi - 54*r*sin(theta)*sin( &
      12.566370614359173d0*t)*cos(2.0d0*z)/pi - 54*r*sin(theta)*cos( &
      2.0d0*z)/pi + (27.0d0/4.0d0)*sin(theta)*sin(12.566370614359173d0* &
      t)*cos(2.0d0*z)/pi + (27.0d0/4.0d0)*sin(theta)*cos(2.0d0*z)/pi)/r &
      )*(cos(6.2831853071795865d0*t) + 1.0d0)*sin(7.0d0*theta)*sin( &
      12.0d0*z)/pi + (7.0d0/2.0d0)*(r - 3)**2*(r - 1)**2*(-1.0d0/4.0d0* &
      (r - 3)**3*(r - 1)**3*(sin(12.566370614359173d0*t) + 1)*cos(theta &
      )*cos(2.0d0*z)/(pi*r) - (-7.0d0/4.0d0*r**6*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 7.0d0/4.0d0* &
      r**6*cos(theta)*cos(2.0d0*z)/pi + 18*r**5*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 18*r**5*cos( &
      theta)*cos(2.0d0*z)/pi - 285.0d0/4.0d0*r**4*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 285.0d0/ &
      4.0d0*r**4*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*cos &
      (theta)*cos(2.0d0*z)/pi - 513.0d0/4.0d0*r**2*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 513.0d0/ &
      4.0d0*r**2*cos(theta)*cos(2.0d0*z)/pi + 54*r*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 54*r*cos( &
      theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*sin(12.566370614359173d0*t) &
      *cos(theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*cos(theta)*cos(2.0d0*z &
      )/pi)/r)*(cos(6.2831853071795865d0*t) + 1.0d0)*sin(12.0d0*z)*cos( &
      7.0d0*theta)/pi)/r - (-0.416666666666667d0*r**4*sin( &
      6.2831853071795865d0*t)*cos(7.0d0*theta)*cos(12.0d0*z) + &
      2.66666666666667d0*r**3*sin(6.2831853071795865d0*t)*cos(7.0d0* &
      theta)*cos(12.0d0*z) - 5.5d0*r**2*sin(6.2831853071795865d0*t)*cos &
      (7.0d0*theta)*cos(12.0d0*z) + 4.0d0*r*sin(6.2831853071795865d0*t) &
      *cos(7.0d0*theta)*cos(12.0d0*z) - 0.75d0*sin(6.2831853071795865d0 &
      *t)*cos(7.0d0*theta)*cos(12.0d0*z))/r - 2*(-7.0d0/4.0d0*r**6*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 7.0d0/4.0d0* &
      r**6*cos(theta)*cos(2.0d0*z)/pi + 18*r**5*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 18*r**5*cos( &
      theta)*cos(2.0d0*z)/pi - 285.0d0/4.0d0*r**4*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 285.0d0/ &
      4.0d0*r**4*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 136*r**3*cos &
      (theta)*cos(2.0d0*z)/pi - 513.0d0/4.0d0*r**2*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi - 513.0d0/ &
      4.0d0*r**2*cos(theta)*cos(2.0d0*z)/pi + 54*r*sin( &
      12.566370614359173d0*t)*cos(theta)*cos(2.0d0*z)/pi + 54*r*cos( &
      theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*sin(12.566370614359173d0*t) &
      *cos(theta)*cos(2.0d0*z)/pi - 27.0d0/4.0d0*cos(theta)*cos(2.0d0*z &
      )/pi)/r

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

udf_dpda = 0

end function

REAL*8 pure function udf_dpdz(t, theta, z, r)
implicit none
REAL*8, intent(in) :: t
REAL*8, intent(in) :: theta
REAL*8, intent(in) :: z
REAL*8, intent(in) :: r

udf_dpdz = 0

end function

end module m_udf_mms_adj
