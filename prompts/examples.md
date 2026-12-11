# Example prompts

Fifteen questions in Turkish and English, each with the tool call a good answer starts from. Ask in either language. The assistant picks the tool; the call is shown so you can see what the data can answer.

## Finding stations

| # | Prompt | Tool call |
|---|---|---|
| 1 | "Taksim'e 3 km mesafedeki DC şarj istasyonlarını bul." <br> *Find DC charging stations within 3 km of Taksim, Istanbul.* | `find_nearby_stations(latitude=41.0369, longitude=28.9850, radius=3, socket_type="DC")` |
| 2 | "Ankara'da 150 kW ve üstü CCS2 istasyonlarını listele." <br> *List CCS2 stations of 150 kW or more in Ankara.* | `list_charging_stations(city="ankara", connector_type="CCS2", power_min=150)` |
| 3 | "Kadıköy'de yeşil enerjiyle çalışan istasyonlar hangileri?" <br> *Which stations in Kadıköy run on green energy?* | `list_charging_stations(district="kadikoy", is_green_station=true)` |
| 4 | "ŞRJ/18971 istasyonunun soketlerini göster." <br> *Show me the sockets of station ŞRJ/18971.* | `get_station_info(slug="ŞRJ/18971")` |
| 5 | "Migros AVM'deki şarj istasyonunun detayları." <br> *Details of the charging station at Migros AVM.* | `list_charging_stations(search_term="Migros")`, then `get_station_info(slug=…)` on the match |

## Counting and comparing

| # | Prompt | Tool call |
|---|---|---|
| 6 | "İzmir'de hangi operatörler var?" <br> *Which operators serve İzmir?* | `list_charging_stations(city="izmir", group_by="network")` |
| 7 | "Ankara'da kaç şarj istasyonu var?" <br> *How many charging stations are there in Ankara?* | `list_charging_stations(city="ankara", limit=1)`, read `meta.pagination.total_results` |
| 8 | "İstanbul'da kaç istasyon var ve en büyük ağlar hangileri?" <br> *How many stations are in Istanbul, and which networks are biggest?* | `geo(path="istanbul")` (totals and `top_networks`) |
| 9 | "Çankaya'da DC şarjı olan ağlar hangileri?" <br> *Which networks have DC charging in Çankaya?* | `list_charging_stations(district="cankaya", socket_type="DC", group_by="network")` |
| 10 | "ZES'in Bursa'da kaç istasyonu var?" <br> *How many stations does ZES have in Bursa?* | `list_charging_stations(city="bursa", network="zes", limit=1)`, read `meta.pagination.total_results` |

## Networks and tariffs

| # | Prompt | Tool call |
|---|---|---|
| 11 | "Trugo'nun fiyatları ne kadar?" <br> *What are Trugo's prices?* | `list_networks(search_term="trugo")`, then `get_network_info(slug="trugo")` |
| 12 | "ZES ve Eşarj'ın AC ve DC tarifelerini karşılaştır." <br> *Compare the AC and DC tariffs of ZES and Eşarj.* | `get_network_info(slug="zes")` and `get_network_info(slug="esarj")`; show `fiyat_*` with the date in `fiyat_desc` |
| 13 | "Eşarj'ın kaç istasyonu ve DC soketi var?" <br> *How many stations and DC sockets does Eşarj have?* | `get_network_info(slug="esarj")` (`total_stations`, `total_dc_sockets`) |

## Geography

| # | Prompt | Tool call |
|---|---|---|
| 14 | "Ankara'nın ilçelerini ve şarj istatistiklerini ver." <br> *Give me Ankara's districts and its charging statistics.* | `geo(path="ankara")` and `geo(path="ankara", include="children")` |
| 15 | "İzmir'in sınırlarını harita için ver." <br> *Give me İzmir's boundary for a map.* | `geo(path="izmir", geometry="simplified")` |

## Prompts that need a follow-up

Some questions can't be answered as asked. A good assistant asks first:

- "Stations near me": no location given. Ask for coordinates or a city.
- "Give me every station": 16,000+ rows is a dataset pull, not a question. Use the [REST API](https://yonga.io/docs/), or narrow to a city.
- "Stations in the Marmara region": `geo` has no region level. List the region's provinces, or use `GET /api/regions/marmara` over REST.

## Write good prompts

- Name the place the way people say it ("Kadıköy", "Çankaya"). The assistant turns it into a slug.
- Say "how many" when you want a number; it saves a whole page of results.
- Ask for links: every station and network comes with its yonga.io page and a map link.
