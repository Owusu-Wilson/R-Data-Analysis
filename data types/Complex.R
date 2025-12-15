# Creation & Conversion
c1 <- 3 + 2i                 # Basic complex number
c2 <- complex(real=1, imaginary=4)  # Explicit construction
as.complex(5)                # Convert from numeric (5+0i)

# Testing & Inspection
is.complex(c1)               # Returns TRUE
typeof(c1)                   # "complex"

# Component Extraction
Re(c1)                       # Real part (3)
Im(c1)                       # Imaginary part (2)
Mod(c1)                      # Magnitude (3.605551)
Arg(c1)                      # Angle in radians (0.5880028)
Conj(c1)                     # Complex conjugate (3-2i)

# Mathematical Operations
c1 + c2                      # Addition (4+6i)
c1 * c2                      # Multiplication (-5+14i)
sqrt(-1)                     # Returns 0+1i
exp(c1)                      # Complex exponential