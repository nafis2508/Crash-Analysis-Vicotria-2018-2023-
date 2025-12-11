#make sure ggmap is installed 
library(tidyverse)
library(ggmap)

# Insert your own API key below
register_google(key="YOUR_API_KEY_HERE")

# Use quick map to look at a city map
qmap("Sydney, new south wales", zoom=10)

# Zoom in and out
qmap("Sydney, new south wales", zoom=15)
qmap("Sydney, new south wales", zoom=18)
qmap("Sydney, new south wales", zoom=7)
qmap("Sydney, new south wales", zoom=10)

# Get the same map with get_map
syd_map <- get_map("Sydney, new south wales", zoom=10)

# And plot it
ggmap(syd_map)


