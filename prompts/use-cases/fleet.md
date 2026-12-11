# Fleet managers

Plan charging for vans, taxis or company cars.

- "Kartal'daki depomuz için 5 km içinde 100 kW üstü DC şarj var mı? Koordinat: 40.89, 29.19." <br> *Is there DC charging above 100 kW within 5 km of our Kartal depot (40.89, 29.19)?* <br> `find_nearby_stations(latitude=40.89, longitude=29.19, radius=5, socket_type="DC")`, then keep stations with `very_fast` or `ultra_fast` sockets.
- "Ankara–İstanbul hattındaki Bolu'da ultra hızlı şarj istasyonları." <br> *Ultra-fast chargers in Bolu, on the Ankara–Istanbul route.* <br> `list_charging_stations(city="bolu", power_min=200)`
- "Filomuz CHAdeMO kullanıyor. İzmir'de hangi ağlar CHAdeMO sunuyor?" <br> *Our fleet uses CHAdeMO. Which networks offer it in İzmir?* <br> `list_charging_stations(city="izmir", connector_type="CHAdeMO", group_by="network")`
- "Bu üç ağın DC tarifelerini karşılaştır: ZES, Trugo, Eşarj." <br> *Compare the DC tariffs of ZES, Trugo and Eşarj.* <br> `get_network_info` for each.

Remember: socket `status` is a registry field, not live availability. Plan with capacity, not occupancy.
