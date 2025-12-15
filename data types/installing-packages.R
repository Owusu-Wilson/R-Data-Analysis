# Install multiple packages at once
install.packages(c("dplyr", "ggplot2", "tidyr"))


# Check installed packages
installed.packages()

# Update all installed packages
update.packages()

# Remove a package
remove.packages("package_name")

# Check package version
packageVersion("dplyr")

# See package description
packageDescription("dplyr")

#-===================================================

# Load a package for use in current session
library(package_name)

# Example: Load dplyr
library(dplyr)

# Alternative: Use without loading entire package
package_name::function_name()

# Example: Use dplyr's select function without loading
dplyr::select(mtcars, mpg, cyl)