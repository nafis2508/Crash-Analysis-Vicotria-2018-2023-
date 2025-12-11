library(tidyverse)
library(ggmap)

# Insert your own API key here
register_google(key="your API key")

# Geocode a few locations
syd <- geocode("Sydney, New South Wales")
aus <- geocode("Australia")

# Call up a map of Australia
ggmap(get_map(aus))
ggmap(get_map(aus, zoom=4))

# Plot a point on the map
ggmap(get_map(aus, zoom=4)) +
  geom_point(mapping=aes(x=lon, y=lat), color="red",data=syd)

# Create a tibble of locations
placenames <- c("Sydney, New South Wales", "Perth", "Melbourne")
locations <- geocode(placenames)
places <- tibble(name=placenames, lat=locations$lat, lon=locations$lon)

# Plot the locations on the map
ggmap(get_map(aus, zoom=4)) +
  geom_point(mapping=aes(x=lon, y=lat), color="red",data=places)

# Add their names using the text geometry
ggmap(get_map(aus, zoom=4)) +
  geom_point(mapping=aes(x=lon, y=lat), color="red",data=places) +
  geom_text(mapping=aes(x=lon, y=lat, label=name), color="red", data=places)

# Adjust the label position
ggmap(get_map(aus, zoom=4)) +
  geom_point(mapping=aes(x=lon, y=lat), color="red",data=places) +
  geom_text(mapping=aes(x=lon, y=lat, label=name), color="red", nudge_y=1, data=places)

# Try a simpler map
ggmap(get_map(aus, zoom=4, maptype = "toner-background")) +
  geom_point(mapping=aes(x=lon, y=lat), color="red",data=places) +
  geom_text(mapping=aes(x=lon, y=lat, label=name), color="red", nudge_y=1, data=places)

# Make a restaurant placemat
ggmap(get_map(aus, zoom=4, maptype="watercolor")) +
  geom_point(mapping=aes(x=lon, y=lat), color="red",data=places) +
  geom_text(mapping=aes(x=lon, y=lat, label=name), color="red", nudge_y=1, data=places)

