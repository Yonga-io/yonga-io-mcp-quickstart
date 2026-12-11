# App builders

Prototype a feature with an assistant before you write code against the REST API.

- "Bir istasyon listesi satırı için gereken en az alanla Kadıköy'deki 10 istasyonu getir." <br> *Fetch 10 stations in Kadıköy with only the fields a list row needs.* <br> `list_charging_stations(district="kadikoy", limit=10, fields="id,name,network,sockets_summary,yonga_url,map_url")`
- "Bu istasyonun tam kaydını göster, hangi alanlar var görmek istiyorum." <br> *Show the full record of this station so I can see every field.* <br> `get_station_info(slug="…")`
- "Türkiye'deki 81 ili slug'larıyla listele." <br> *List Turkey's 81 provinces with their slugs.* <br> `geo()`
- "Bir uygulama için ağ listesi: logo, uygulama linkleri, web sitesi." <br> *A network list for an app: logo, app links, website.* <br> `list_networks(limit=100)` (`logo_url`, `app_url_ios`, `app_url_android`, `website_url`)

When you outgrow chat, the same data is on the [REST API](https://yonga.io/docs/) with the same field names.
