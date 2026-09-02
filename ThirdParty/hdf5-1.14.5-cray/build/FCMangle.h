#ifndef H5_FC_HEADER_INCLUDED
#define H5_FC_HEADER_INCLUDED

/* Mangling for Fortran global symbols without underscores. */
#define H5_FC_GLOBAL(name,NAME) name##_

/* Mangling for Fortran global symbols with underscores. */
#define H5_FC_GLOBAL_(name,NAME) name##_

#endif
