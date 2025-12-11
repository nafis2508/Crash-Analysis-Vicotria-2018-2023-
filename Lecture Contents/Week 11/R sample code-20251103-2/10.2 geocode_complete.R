library(tidyverse)
library(ggmap)

# Insert your API key below
register_google(key="YOUR_API_KEY_HERE")

# Geocode a few locations
syd <- geocode("Sydney, new south wales")
syd

whitehouse <- geocode("White House")
whitehouse

# Map those points
syd_map <- get_map(syd)
ggmap(syd_map)

# You don't have to store the map, wrapping get_map with ggmap is 
# similar to qmap
ggmap(get_map(whitehouse))
ggmap(get_map(syd))

# And you can store a map as an object
whitehouse_map <- ggmap(get_map(whitehouse))
whitehouse_map

# Add a zoom factor as well
whitehouse_map <- ggmap(get_map(whitehouse, zoom=18))
whitehouse_map
