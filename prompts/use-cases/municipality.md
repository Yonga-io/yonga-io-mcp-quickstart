# Municipalities and planners

See how well a city or district is served.

- "Çankaya'da kaç istasyon var, kaçı halka açık?" <br> *How many stations are in Çankaya, and how many are public-access?* <br> `list_charging_stations(district="cankaya", limit=1)` and `list_charging_stations(district="cankaya", service_type="public", limit=1)`; compare `total_results`.
- "Eskişehir'in ilçelerine göre şarj istasyonu dağılımı." <br> *Charging stations in Eskişehir by district.* <br> `geo(path="eskisehir", include="children")`, then a count per district.
- "Bursa'nın şarj istatistikleri ve en büyük 10 ağ." <br> *Bursa's charging statistics and its top 10 networks.* <br> `geo(path="bursa")`
- "Trabzon'un sınırını haritada göstermek için ver." <br> *Give me Trabzon's boundary to draw on a map.* <br> `geo(path="trabzon", geometry="simplified")`
