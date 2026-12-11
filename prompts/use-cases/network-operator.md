# Charging network operators

Understand your footprint and your competition.

- "Antalya'da en çok istasyonu olan 5 operatör ve bizim sıramız (ağ: zes)." <br> *Top 5 operators in Antalya by station count, and where ZES ranks.* <br> `list_charging_stations(city="antalya", group_by="network")`
- "Ağımızın toplam DC soket sayısı ve toplam gücü." <br> *Our network's total DC sockets and total power.* <br> `get_network_info(slug="…")`
- "Muğla'nın hangi ilçelerinde hiç DC şarj yok?" <br> *Which districts of Muğla have no DC charging?* <br> `geo(path="mugla", include="children")`, then `list_charging_stations(city="mugla", socket_type="DC", group_by="network")` per district, or one call per district with `district=…`.
- "Kayseri'de ultra hızlı şarj sunan ağlar." <br> *Networks offering ultra-fast charging in Kayseri.* <br> `list_charging_stations(city="kayseri", power_min=200, group_by="network")`
