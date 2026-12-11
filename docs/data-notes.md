# Reading the data correctly

A few facts about Yonga's data that change how you should present an answer.

## Where the data comes from

Stations and sockets come from the EPDK registry (Turkey's Energy Market Regulatory Authority) and are updated daily. Network details and tariffs are kept by Yonga. This is not a real-time feed.

## Socket status is not live availability

A socket's `status` field is the state recorded in the registry. It does not say whether a charger is free or busy right now. Never present it as "available" or "occupied".

## "Near me" counts are lower than city totals

`find_nearby_stations` returns **public-access** stations only, because a "near me" answer promises you can charge there. `list_charging_stations` and the `geo` city totals include both public-access and private-service stations (company fleets, depots, residential sites). So a nearby count for an area can be lower than that area's total. Both numbers are correct.

## Strings that look like numbers or booleans

- Station `latitude` and `longitude` are strings, for example `"41.03690000"`. Geo `coordinates` are numbers.
- `is_green_station` and `is_public` are the strings `"true"` and `"false"`, not booleans.

## Speed buckets

`sockets_summary` counts sockets by power:

| Bucket | Power |
|---|---|
| `ultra_fast` | 200 kW and above |
| `very_fast` | 100–199 kW |
| `fast` | 23–99 kW |
| `slow` | 3–22 kW |

`find_nearby_stations` has no `power_min`. To find fast chargers near a point, check `sockets_summary`, or use `list_charging_stations` with `power_min` and a city or district.

## Tariffs

Networks carry tariff fields: `fiyat_ac`, `fiyat_dc_fast`, `fiyat_dc_ultra_fast`, and a note in `fiyat_desc` with the date it was last checked. Show the price together with that date. Tariffs change often.

## Locations

City and district labels come from the registry. A few records have an address or city label that doesn't match their coordinates. When a location matters, check the coordinates (each station has a `map_url`).

## Links

Every station and network row has a `yonga_url` (its page on yonga.io), and stations have a `map_url` (Google Maps). Use them as they are; don't build URLs by hand.
