# KO_Tracker ↔ Native Godot İstemci Entegrasyonu — Ayrı İnceleme Raporu

**Tarih:** 2026-12-15  
**Durum:** Ön inceleme tamamlandı; TrackerBridge henüz oluşturulmadı.  
**Kapsam:** Yalnızca native Godot istemcisi ile KO_Tracker arasındaki yerel IPC entegrasyonu. Native istemciyi başlatma ve sunucuya giriş çalışması bu raporun kapsamı dışındadır; kullanıcı bu aşamanın tamamlandığını bildirmiştir.

## 1. Mevcut Godot Autoload yapısı

Proje kökü: C:\Users\LENOVO\Desktop\ko1_original_clean

Kullanıcının PowerShell çıktısında project.godot içindeki mevcut Autoload kayıtları:
- Platform → res://autoload/platform.gd
- Packs → res://autoload/packs.gd
- Settings → res://autoload/settings.gd
- SoundMgr → res://world/sound.gd
- Session → res://autoload/session.gd
- Cursor → res://autoload/cursor.gd
- GameData → res://autoload/game_data.gd
- Net → res://autoload/net.gd

**Kesin bulgu:** TrackerBridge henüz Autoload listesinde görünmüyor.

## 2. KO_Tracker içinde mevcut yerel sunucu altyapısı

KO_Tracker kökü: C:\Users\LENOVO\Desktop\KO_Tracker

Kullanıcının arama çıktısında KO_Tracker.py için:
- Satır 27: QTcpServer ve QWebSocketServer sınıfları içe aktarılıyor.
- Satır 1951: ALLOWED_HOSTS = ("127.0.0.1:8766", "localhost:8766")
- Satır 2009: QWebSocketServer nesnesi oluşturuluyor.
- Satır 2015: WebSocket sunucusu için listen(...) çağrısı bulunuyor.
- Satır 2017: QTcpServer nesnesi oluşturuluyor.
- Satır 2020: HTTP sunucusu 127.0.0.1:8766 adresinde dinlemeye ayarlanıyor.
- Satır 2139–2140: durum çıktısında http_port: 8766 ve websocket_port: 8765 değerleri raporlanıyor.

**Kesin bulgu:** KO_Tracker tarafında zaten localhost HTTP ve WebSocket sunucu altyapısı mevcut. Bu nedenle Godot içine ikinci bir dinleyici/sunucu eklemek ilk tercih olmamalıdır.

**Henüz doğrulanmamış ayrıntı:** WebSocket sunucusunun gerçek bind adresi ve bağlantı kabul/mesaj protokolü, ilgili kodun tam içeriği okunmadan kesinleştirilmiş sayılmaz.

## 3. Proxy'nin ayrımı

Mevcut proxy dosyası: C:\Users\LENOVO\Desktop\KO_Tracker\proxy\proxy.py

Arama çıktısında:
- Satır 9: HOST = "127.0.0.1"
- Satır 11: WS_BASE = "wss://play.mykoretro.com/tcp/127.0.0.1/"

Bu proxy, KO_Tracker'ın HTTP/WebSocket yerel kontrol/bridge sunucusundan ayrı bir bileşendir. İkisi aynı şeymiş gibi ele alınmamalıdır.

## 4. Mimari karar

Önerilen yön:
1. KO_Tracker'ın mevcut localhost WebSocket/HTTP sunucusunu yeniden kullanma olasılığını değerlendirmek.
2. Godot tarafında autoload/tracker_bridge.gd adlı bir Autoload istemcisi oluşturmak; bu bileşen KO_Tracker'ın mevcut yerel sunucusuna bağlanmalıdır.
3. İlk aşamada salt okunur telemetri sağlamak: Net hedefi/bağlantı durumu ve KoConnection sayaçları.
4. Net.send(), KoConnection.send_payload(), şifreleme, sıra numarası, CRC32, TCP bağlantı sahibi ve paket çerçeveleme yoluna müdahale etmemek.
5. Yeni IPC protokolünü, mevcut KO_Tracker sunucusunun gerçek mesaj işleyişi incelendikten sonra belirlemek.

## 5. Güvenlik ve bütünlük sınırları

- Yerel haberleşme yalnızca loopback üzerinde kalmalıdır (127.0.0.1).
- İlk sürümde dışarıdan gelen keyfi oyun komutları veya paket gönderimi kabul edilmemelidir.
- TrackerBridge oyun bağlantısını açmamalı, kapatmamalı veya yeniden başlatmamalıdır.
- TrackerBridge'in telemetri bağlantısı başarısız olsa bile oyun istemcisinin normal Net/TCP akışı etkilenmemelidir.
- Bu rapor, entegrasyonun veya canlı süreçten telemetri almanın şimdiden çalıştığını iddia etmez.

## 6. Sonraki gerekli inceleme

Kod değişikliğinden önce KO_Tracker.py içindeki yaklaşık 1990–2160 satırları incelenerek şu noktalar belirlenmelidir:
- WebSocket'in bind adresi ve portu.
- Bağlantı kabul edildiğinde hangi handler'ın çalıştığı.
- Gelen mesajların hangi biçimde ayrıştırıldığı.
- HTTP endpoint'leri ve mevcut health/status yanıtları.
- Bağlantı kapatma ve yeniden bağlanma davranışı.

Bundan sonra Godot Autoload istemcisinin mevcut protokole uyumu tasarlanmalı; değişiklik öncesinde project.godot yedeği alınmalı ve parse kontrolü yapılmalıdır.

## 7. Bu aşamada yapılanlar / yapılmayanlar

**Yapılan:** Kullanıcının sağladığı PowerShell çıktısına göre Autoload kayıtları ve KO_Tracker'ın mevcut yerel sunucu bileşenleri envanterlendi.

**Yapılmayan:** Herhangi bir yerel dosya değiştirilmedi; TrackerBridge oluşturulmadı; yeni Autoload kaydı eklenmedi; oyun paketi veya ağ trafiğine müdahale edilmedi.

**Kullanıcı teyidi:** Native istemciyi çalıştırma ve sunucuya giriş aşaması tamamlandı; bu entegrasyon raporunda tekrar test edilmeyecek.
## 8. WebSocket kabul akışının doğrulanan ayrıntıları (kullanıcının 1991–2161 satır çıktısı)

- 1995–2002: Sunucu durumu, bağlı istemciler, HTTP tamponları, mesajlar ve komut kuyrukları tutuluyor.
- 2009–2015: QWebSocketServer oluşturuluyor ve 127.0.0.1:8765 üzerinde dinliyor.
- 2017–2021: Ayrı QTcpServer 127.0.0.1:8766 üzerinde HTTP için dinliyor.
- 2025–2040: Yeni WebSocket bağlantısında URL query içinden token okunuyor; _origin_allowed(socket.origin()) ve _token_ok(token) birlikte doğrulanıyor. Doğrulamayı geçmeyen bağlantı kapatılıyor. Kabul edilen istemci clients listesine ekleniyor ve _send_state(socket) çağrılıyor.
- 2046–2050: İlk sunucu mesajı JSON biçiminde type=auto_loot ve enabled alanlarını içeriyor.
- 2065–2072: enqueue_command() bir komut kimliği üretip command_queue içine koyuyor; bu mevcut yol Python → bağlı istemci komut kuyruğu olarak etiketlenmiş.
- 2074 sonrası: HTTP istekleri ayrı QTcpServer üzerinden işleniyor.
- 2135–2143: GET /health, servis adı, portlar ve enabled değerini döndürüyor.
- 2145–2149: GET /messages son 50 mesajı döndürüyor.

**Mimari sonuç:** TrackerBridge, KO_Tracker tarafında yeni bir sunucu açmamalı; mevcut 127.0.0.1:8765 WebSocket sunucusuna istemci olarak bağlanması hedeflenmeli. Ancak token ve Origin üretim/doğrulama kuralları henüz okunmadığından Godot bağlantı URL'si veya Origin davranışı kesinleştirilmedi.

**Güvenlik notu:** İlk telemetri protokolü mevcut auto_loot kontrol mesajına karıştırılmamalı. Mevcut sunucuda Godot istemcisi için ayrı, salt okunur bir mesaj türü/işleyiş tasarlanması gerekir. Mevcut komut kuyruğu ve komut alma endpoint'leri bu aşamada kullanılmayacak.

## 9. Bir sonraki inceleme

KO_Tracker.py içinde _origin_allowed, _token_ok, _check_bridge_request, _read_http ve WebSocket mesajı kabul/işleme bağlantıları incelenecek. Bu doğrulama tamamlanmadan Godot kodu yazılmayacak.

## 10. HTTP bridge ve ana uygulama mesaj yönlendirmesi (kullanıcının 2026-12-15 çıktısı)

**Güvenlik / istek doğrulama (1945–1990):**
- Varsayılan izinli Origin listesi `https://play.mykoretro.com` ve `http://play.mykoretro.com`; `KO_BRIDGE_ORIGINS` ortam değişkeniyle ek origin tanımlanabiliyor.
- `ALLOWED_HOSTS`: `127.0.0.1:8766` ve `localhost:8766`.
- `KO_BRIDGE_TOKEN` tanımlı değilse `_token_ok()` token kontrolünü geçerli sayıyor. Tanımlıysa `hmac.compare_digest` ile karşılaştırma yapılıyor.
- Origin başlığı yoksa `Sec-Fetch-Site=cross-site` ve `Sec-Fetch-Mode` no-cors/navigate kombinasyonu reddediliyor.
- OPTIONS dışındaki isteklerde `X-KO-Token` başlığı doğrulanıyor (token boşsa, ortam değişkeni boşken kabul ediliyor).

**HTTP endpoint (2131–2218):**
- `OPTIONS` isteği 200 yanıtı alıyor.
- `GET /health` servis ve port durumunu döndürüyor.
- `GET /messages` son 50 HTTP mesajını döndürüyor.
- `GET /commands` mevcut komut kuyruğunu döndürüp kuyruğu temizliyor; native telemetri için kullanılmayacak.
- **`POST /bridge` mevcut genel mesaj alım endpoint'idir.** Content-Length tamamlanana kadar bekliyor, UTF-8 JSON çözüyor ve üst seviye JSON nesnesi bekliyor.
- Gelen nesne `http_messages` listesine (son 200 kayıt) ekleniyor.
- `type=command_result` ise command-result yolu çalışıyor; diğer tüm türler `message_received.emit(message)` ile yayımlanıyor.
- Başarılı alımda `ok=true`, `received=true` yanıtı dönüyor.

**Ana pencere bağlantısı (2393–2408):**
- `TrackerServer(self)` oluşturuluyor.
- `self.tracker_server.message_received.connect(self.handle_bridge_message)` bağlantısı kuruluyor.
- Ayrı `command_result_received` sinyali de `handle_bridge_command_result` metoduna bağlanıyor.

**Güncel mimari kararı (önceki WebSocket varsayımını düzeltir):**
- İlk TrackerBridge telemetrisi için en düşük müdahaleli mevcut yol `HTTP POST http://127.0.0.1:8766/bridge` olarak belirlenmiştir.
- Godot tarafında `HTTPRequest` ile JSON POST gönderilebilir; KO_Tracker'a ikinci bir listener eklenmez.
- WebSocket 8765, bu ilk telemetri aktarımı için gerekli değildir. Önceki bölümdeki “WebSocket'e istemci olarak bağlanma” önerisi bu yeni HTTP bulgusuyla superseded edilmiştir.
- Telemetri mesajı ayrı bir `type=native_telemetry` türüyle gönderilmelidir. Ana uygulamadaki `handle_bridge_message` içinde bu türü ayrı ele almak veya mevcut handler'ın başında güvenli bir dal eklemek gerekir. Mevcut loot/komut davranışına karışmamalıdır.
- Tracker tarafında kontrollü değişiklik yapılabilir; ancak oyun istemcisinin `Net.send`, `KoConnection.send_payload`, şifreleme, sıra/CRC, frame ve TCP sahipliği yolları değişmeden kalacaktır.
- Token güvenliği için Godot tarafında kaynak koda token gömülmemelidir. `KO_BRIDGE_TOKEN` ayarlıysa Godot isteği `X-KO-Token` başlığı göndermelidir; token ayarlı değilse mevcut sunucu kodu token istemez. Origin başlığı olmayan yerel istemci istekleri mevcut kontrolün cross-site/no-cors engeline takılmaz; Host yine izinli değerlerden biri olmalıdır.

**Henüz yapılmayanlar:**
- `handle_bridge_message` metodunun gövdesi henüz incelenmedi; native telemetri dalının tam yerini belirlemek için sıradaki inceleme budur.
- `TrackerBridge` GDScript dosyası oluşturulmadı ve `project.godot` değiştirilmedi.
- Hiçbir yerel dosyada değişiklik yapılmadı; yedek alınmadı.


## 11. Ana mesaj işleyicisindeki mevcut telemetri dalları (kullanıcının 2026-12-15 çıktısı, 3221–3321)

- `handle_bridge_message(self, message)` önce girdinin dict olduğunu doğruluyor; ardından `bridge_message_count` sayacını artırıyor ve `type` alanını okuyor.
- `type=runtime_probe` dalı `runtime` sözlüğünü `runtime_probe_snapshot` içine alıyor; `socketEntries` listesinden socket ID'lerini çıkarıp Engine, `rtenv.ko.socket.send`, registry ve socket ID bilgilerini konsola yazıyor.
- `type=websocket_send_batch` ve `type=websocket_receive_batch` dalları `records` listesini doğruluyor. Yalnızca URL içinde `/tcp/` bulunan ve `dataBase64` taşıyan kayıtlar kabul ediliyor.
- Bu kayıtlar yön bilgisiyle `add_packet(item)` üzerinden Paket İzleme'ye aktarılıyor; ayrıca giden/gelen JSONL kayıt dosyalarına yazılıyor.
- 3315 itibarıyla genel `source` ve `url` alanları okunuyor; devamında game socket bağlantı/pending durumları için alanlar hazırlanıyor. Metodun geri kalanı bu kullanıcı çıktısında yer almadığından sonraki davranışlar henüz raporlanmıyor.

**Entegrasyon sonucu:** `native_telemetry` ayrı bir tür olarak ele alınmalı; websocket batch dallarına veya `add_packet()` ham paket yoluna yönlendirilmemelidir. Mevcut handler'ın kalan kısmı incelenmeden dalın ekleneceği kesin satır belirlenmeyecektir.
