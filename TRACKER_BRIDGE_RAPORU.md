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


## 12. Tampermonkey/tarayıcı bağımlılığının kaldırılması — native-only hedef (2026-12-15)

Kullanıcı açıkça mevcut native istemciyle Tampermonkey kullanılamayacağını bildirdi. Bundan sonraki tasarımda tarayıcı ve Tampermonkey kaynak/komut yolu kullanılmayacaktır. GitHub'daki tam `KO_Tracker.py` dosyası (3524 satır; blob SHA `143b0dd9d3ca3bfea892ab539cb1bb27b8cf1618`) incelendi.

**Mevcut kodda native-only dönüşüm gerektiren browser bağımlılıkları:**
- `CaptureService` (1113+) Chrome CDP endpoint'i `127.0.0.1:9222/json/list` üzerinden `play.mykoretro.com` sayfasını arıyor; CDP WebSocket'ine bağlanıp Network WebSocket frame olaylarını topluyor. Bu yakalama native Godot istemcisi için uygun değil.
- Paket İzleme sayfasındaki `start_capture()` bu `CaptureService` thread'ini başlatıyor; arayüz açıklaması da Chrome'dan paket geldiğini söylüyor.
- `TrackerServer` hem HTTP 8766 hem de WebSocket 8765 dinliyor. WebSocket kabul yolu browser token/origin kontrolü ve `auto_loot` durum mesajı için tasarlanmış.
- `GET /commands`, `enqueue_command()`, `send_bridge_ping()` ve 1.5 saniye sonra otomatik ping tarayıcıya komut iletme düzeninin parçaları.
- Otomasyon sayfasındaki manuel `0x24` sandık açma ve otomatik loot eylemleri `command_queue` üzerinden browser adaptörüne komut göndermeyi bekliyor. Native-only sürümde bu komut yolları kullanılmamalı.
- `handle_bridge_message()` içindeki `runtime_probe`, `websocket_*_batch`, `websocket_created/opened/closed/error` ve `/tcp/` URL durum takibi browser/WASM/JS köprüsü varsayımlarına dayanıyor.

**Yeniden kullanılabilecek mevcut analiz:**
- `LiveAnalyzer._dispatch(payload, result, direction)` zaten çözümlenmiş oyun protokol payload'ını işler; opcode 43 anahtar paketi, 66 sıkıştırma, 68 paket grubu, 14 MYINFO, 0x23 loot drop, 0x24 sandık açma/içerik, 0x26 item alma, 34 hedef HP, 74 gold, 6 hareket ve 49 magic process dalları mevcut.
- Mevcut `LiveAnalyzer.process(item)` ise browser frame formatına bağlıdır: URL içinde `/tcp/` arar, Base64 frame çıkarır, outgoing şifre çözme ve incoming oturum anahtarı mantığını uygular. Native Godot `Net`/connection katmanı zaten oyun protokolünü çözdüğü için bu browser-frame işleme yolu native telemetriye doğrudan uygulanmamalıdır.
- Native entegrasyonda iki güvenli seçenek vardır: (A) Godot'un Net dispatch noktasından yönü ve çözümlenmiş payload byte'larını telemetri olarak yollayıp Python'da yeni `process_native_payload()` yoluyla `_dispatch` çağırmak; veya (B) Godot'un zaten ürettiği yapılandırılmış olay/durum verisini Python'a yollayıp Tracker UI/state katmanında uygulamak. Hangisinin seçileceği Godot kaynak dispatch noktası incelendikten sonra belirlenecek. Şimdilik native paket verisinin hangi noktada mevcut olduğu bu raporla tek başına kanıtlanmış değildir.
- `add_packet()` UI tablosu ve `LiveAnalyzer.process()` çağrısını tek işlemde yapıyor. Native payload formatı netleşmeden bu fonksiyona browser-format item vermek yanlış olur; UI ekleme ve analiz girişleri ayrıştırılmalıdır.

**Native-only hedef mimari:**
1. Native Godot Autoload `TrackerBridge`, KO_Tracker'ın yalnızca loopback HTTP sunucusuna `POST /bridge` ile telemetri gönderir.
2. HTTP sunucusu mevcut 8766 listener'ını kullanır; ikinci listener açılmaz. `POST /bridge` zaten genel JSON dict kabul ediyor ve `message_received` sinyalini yayımlıyor.
3. `handle_bridge_message()` içinde `type=native_telemetry` için ayrı erken dal/handler eklenir. Browser URL/socket state mantığına düşmez.
4. Telemetri ilk sürümde salt okunurdur. Tracker → oyun komutu, loot_action, ham frame üretimi veya oyun gönderim yoluna enjeksiyon yoktur.
5. UI'da Chrome CDP yakalama düğmesi yerine native bridge bağlantı durumu, son telemetri zamanı, alınan paket/olay sayaçları gösterilir. Paket İzleme ve Karakter/Savaş analiz bileşenleri korunup native veri kaynağına bağlanır.
6. Browser-only WebSocket listener, komut kuyruğu, otomatik ping, CDP CaptureService ve Tampermonkey açıklamaları native-only sürümde kaldırılabilir veya açıkça devre dışı bırakılabilir. Kaldırma, mevcut dosya bağımlılıkları ve kullanılmayan importlar tarandıktan sonra yapılır.

**Uygulama durumu:** Bu tam dosya incelemesinde henüz `KO_Tracker.py` veya Godot proje dosyası değiştirilmedi. Kullanıcı tüm Tracker kodunun native istemciye göre değiştirilebileceğine izin verdi. Sonraki uygulama adımı Godot `Net` receive/dispatch kaynağını ve `project.godot` Autoload düzenini son kez doğrulayıp, önce yerel yedek alarak native telemetry sender ve Tracker receiver'ı birlikte uygulamaktır.


## 13. Native oyun paketlerinin güvenli telemetri kancası kesinleşti (kullanıcının 2026-12-15 PowerShell çıktısı)

Kullanıcının autoload/net.gd ve net/connection.gd arama çıktısı, gelen paketlerin oyun mantığına ulaşma zincirini doğruluyor:

- net/connection.gd:185–200: KoConnection.poll() link'i poll ediyor, _link.read() ile gelen byte'ları alıp _buffer içine ekliyor.
- net/connection.gd:202–214: pop_payload() / has_payload() _extract_frame() üzerinden hazır payload kuyruğunu yönetiyor.
- net/connection.gd:252–290: _extract_frame() frame başlığını ve uzunluğunu kontrol ediyor, frame body'sini çıkarıyor, crypto etkinse _crypt.crypt(body) uyguluyor ve başarılı payload'ı _next içine koyup _next_ready işaretliyor.
- autoload/net.gd:135: _conn.poll() çağrısı.
- autoload/net.gd:150–162: gecikme simülasyonu yoksa veya kuyruğu boşaltırken _conn.pop_payload() sonucu _dispatch(...) içine veriliyor.
- autoload/net.gd:200–217: _dispatch(payload) boş payload kontrolünden sonra opcode'u payload[0] üzerinden alıyor, PacketReader oluşturuyor, sıkıştırılmış/grup paketlerini özel dallara yönlendiriyor; diğer opcode'larda packet.emit(opcode, reader) yapıyor.
- autoload/net.gd:220–230: sıkıştırılmış payload açıldıktan sonra _dispatch(inflated) yeniden çağrılıyor.
- autoload/net.gd:236–243: paket grubu içindeki her alt payload _dispatch(reader.bytes(sub_size)) ile yeniden dispatch ediliyor.

**Kesin mimari kararı:** Native telemetri kancası Net._dispatch(payload) fonksiyonunun girişinde, payload.is_empty() kontrolünden hemen sonra veya opcode okunmadan önce yer almalıdır. Böylece KoConnection frame/crypto/TCP uygulamasına dokunulmaz; sıkıştırılmış ve paket grubu alt paketleri recursive _dispatch çağrılarında ayrı ayrı gözlemlenir. Telemetri gerçek oyun gönderim yolunu değiştirmez ve Tracker oyun protokolü paketi üretmez.

**Önemli ayrıntı:** Net.packet sinyali tek başına genel telemetri kaynağı değildir; WIZ_COMPRESS_PACKET ve WIZ_CONTINOUS_PACKET dalları packet.emit() çağrısına ulaşmadan _unpack_compressed() / _unpack_batch() fonksiyonlarına gider. Bu nedenle kanca packet sinyaline değil _dispatch girişine bağlanmalıdır.

**Henüz doğrulanmayan:** Kullanıcı çıktısı _extract_frame() içindeki crypto sonrasındaki server-prefix/sequence doğrulama satırlarını (yaklaşık 278–288) tam göstermiyor. Bu nedenle Tracker'a iletilecek payload'ın opcode öncesinde hangi ek prefix baytlarını içerip içermediği, byte kopyasının tam olarak hangi aşamada alınacağı ve yön alanının nasıl atanacağı için bu satırların tam içeriği ayrıca görülmelidir. Mevcut kanıt, _dispatch parametresinin opcode ile başlayan oyun payload'ı olduğunu gösteriyor (payload[0] opcode olarak okunuyor); ancak connection frame ayrıntılarının tümü bu çıktıdan raporlanamaz.

**Değişiklik durumu:** Henüz hiçbir yerel dosya değiştirilmedi. Sonraki adım, _extract_frame() satırlarının tam içeriğini doğrulamak; ardından önce yedek/hash kontrolü yaparak Godot TrackerBridge Autoload ve Python native_telemetry receiver'ını uygulamak.


## 14. Gelen frame çözümleme ve payload sınırı kesin doğrulandı (kullanıcının 2026-12-15 çıktısı)

Kullanıcı net/connection.gd içindeki _extract_frame() fonksiyonunun tamamını ve autoload/net.gd içindeki _dispatch(), _unpack_compressed(), _unpack_batch() fonksiyonlarını sağladı.

**Kesin gelen veri akışı:**
1. _extract_frame() önce AA55 frame başlığını, u16 uzunluğu, toplam frame uzunluğunu ve 55AA kuyruk baytlarını kontrol ediyor.
2. Frame body `_buffer.slice(at + 4, at + 4 + length)` ile alınıyor; okuma konumu ilerletiliyor ve frames_in artırılıyor.
3. Crypto etkinse body `_crypt.crypt(body)` ile çözülüyor.
4. Çözülmüş body'nin SERVER_PREFIX_SIZE kadar minimum uzunluğu kontrol ediliyor ve ilk u16 alanın SERVER_SIGNATURE ile eşleşmesi doğrulanıyor.
5. Başarılı doğrulamadan sonra `body = body.slice(SERVER_PREFIX_SIZE)` uygulanıyor.
6. Bu prefix'i çıkarılmış oyun payload'ı `_next` içine alınıyor; Net tarafında pop_payload() üzerinden `_dispatch(payload)` çağrılıyor.
7. `_dispatch` payload[0] değerini opcode olarak kullanıyor. Dolayısıyla telemetri kancasının aldığı payload, frame başlığı/kuyruğu, şifreli gövde ve server signature/prefix değildir; opcode ile başlayan çözümlenmiş oyun paketidir.

**Sıkıştırma ve grup paketleri:**
- `_unpack_compressed()` sıkıştırılmış veriyi LZF ile açıyor ve `_dispatch(inflated)` çağırıyor.
- `_unpack_batch()` alt paket uzunluklarını kontrol ediyor ve her `reader.bytes(sub_size)` için `_dispatch(...)` çağırıyor.
- Bu yüzden `_dispatch` girişinde telemetri, ilk taşıyıcı paketle birlikte açılmış/ayrıştırılmış alt paketleri de görür. Tracker analizinde taşıyıcı opcode'ları ayrıca işaretlemek veya yalnızca oyun alt paketlerini analiz etmek mümkündür.

**Giden veri sınırı:**
Önceki kaynak çıktısında `Net.send(writer)` doğrudan `_conn.send_payload(writer.data)` çağırıyor. `writer.data`, KoConnection'ın crypto/sequence/frame işlemlerinden önceki oyun payload'ıdır. İleride giden telemetri eklenecekse `writer.data.duplicate()` gibi bir kopya alınarak, mevcut `_conn.send_payload(writer.data)` çağrısı ve sırası aynen korunmalıdır. Bu yalnızca kaynakta gözlem tasarımıdır; henüz uygulanmadı.

**Entegrasyon tasarım kararı:**
- İlk uygulama tek bir `TrackerBridge` Autoload ile sınırlı tutulacak.
- Gelen paket kancası `_dispatch` girişinde; giden paket kancası `Net.send` girişinde olacak.
- Bridge, yalnızca mevcut KO_Tracker HTTP `POST /bridge` endpoint'ine JSON telemetri yollar. Oyun bağlantısı/transport/crypto state'ine dokunmaz.
- İlk sürümde telemetri HTTP gönderim kuyruğu sınırlı tutulmalı; HTTP isteği devam ederken gelen telemetriyi kaybetmemek için küçük bir bounded queue kullanılmalı. Bridge hatası oyun akışına exception veya bekleme taşımamalı.
- Paket byte dizileri Base64 olarak taşınabilir; yön, opcode, byte uzunluğu ve monoton zaman damgası gibi alanlar eklenebilir. JSON mesajları makul batch boyutunda gönderilmelidir.

**Değişiklik durumu:** Henüz yerel dosya değişikliği yok. Bir sonraki uygulama adımından önce KO_Tracker.py'nin güncel `handle_bridge_message` ve `LiveAnalyzer` giriş fonksiyonlarının tam ilgili satırları, ayrıca project.godot Autoload ekleme biçimi son kez doğrulanmalı; sonra yedek/hash alınıp değişiklik uygulanmalıdır.


## 15. Native payload'ın mevcut LiveAnalyzer'a bağlanma biçimi doğrulandı (GitHub main kaynak incelemesi, 2026-12-15)

KO_Tracker.py içindeki LiveAnalyzer (yaklaşık satır 821+) ve handle_bridge_message (3221+) tekrar incelendi.

- `LiveAnalyzer._dispatch(payload, result, depth=0, direction=None)` zaten opcode'u `payload[0]` üzerinden okuyor; decoded_packets listesine direction/opcode/length/hex kaydı ekliyor ve oyun protokolü dallarını çalıştırıyor.
- `_dispatch` opcode 66 için LZF açma ve opcode 68 için grup alt paketlerini recursive olarak çözüyor. Bu yapı Godot Net._dispatch'in açılmış/ayrıştırılmış payload akışıyla uyumlu.
- Mevcut `LiveAnalyzer.process(item)` ise browser formatına bağlı: URL içinde `/tcp/` arıyor, Base64 payload'dan frame çıkarıyor, yön bazlı şifre çözme ve oturum anahtarı mantığı yürütüyor. Native payload bu metoda verilmemeli.
- Doğru Python değişikliği, LiveAnalyzer'a `process_native_payload(payload_bytes, direction)` gibi ayrı bir giriş eklemek: yeni result sözlüğü kurup `_dispatch(payload_bytes, result, direction=direction)` çağırmak; mevcut karakter/target snapshot ve result dönüş biçimini korumak. Böylece browser `process()` korunabilir ama native-only arayüz bu yolu kullanır.
- `handle_bridge_message()` şu anda runtime_probe ve websocket batch özel dallarından sonra source/url/socket browser state mantığına devam ediyor. `type=native_telemetry` için en başta ayrı bir handler çağırıp `return` etmek gerekir; aksi halde browser varsayılanlarına düşer.
- Native batch kayıtları direction ve Base64 payload içermeli. Python tarafı her kaydı base64 decode edip `process_native_payload()` ile analiz edebilir. UI paket tablosu için mevcut `add_packet()` fonksiyonunun browser item formatı varsayımlarını ayrıca ayırmak gerekir; native veri browser item formatına sahte URL ile sokulmamalıdır.

**Sonraki gereken kaynak ayrıntısı:** `add_packet()` metodunun tam gövdesi ve `project.godot` içindeki `[autoload]` bölümü. Bunlar görülünce UI tablo ekleme/analiz işlemleri ayrıştırılıp TrackerBridge Autoload kayıt değişikliği için kesin patch hazırlanabilir. Yerel dosyalarda hâlâ değişiklik yapılmadı.


## 16. Autoload kayıt noktası ve Python paket UI/analyzer bağımlılığı doğrulandı (kullanıcının 2026-12-15 çıktısı)

Kullanıcı `project.godot` içindeki `[autoload]` bölümünü ve `KO_Tracker.py` içindeki `MainWindow.add_packet()` metodunun ilgili tam bölümünü paylaştı.

**Godot Autoload mevcut durumu:**
- `project.godot:26–35` altında mevcut Autoload'lar sırasıyla Platform, Packs, Settings, SoundMgr, Session, Cursor, GameData ve Net.
- Henüz TrackerBridge adında bir Autoload kaydı yok.
- Entegrasyon için yeni `TrackerBridge="*res://autoload/tracker_bridge.gd"` kaydı eklenebilir; ancak bu henüz yapılmadı. Bridge'in Net'ten önce/sonra yüklenme sırası ve Net tarafından erişim biçimi, patch hazırlanırken dikkate alınmalı. Güvenli tercih: TrackerBridge'i Net'ten önce kaydetmek, böylece Net._dispatch/Net.send içinden singleton her zaman hazır olur.

**Python `add_packet(item)` bulgusu:**
- `add_packet()` hem Paket İzleme tablosuna satır ekliyor hem de `self.live_analyzer.process(item)` çağrısıyla analiz yapıyor.
- Tablo alanları `time`, `direction`, `opcode`, `len(payload)` ve payload önizlemesi olarak dolduruluyor.
- `process(item)` sonucundan karakter görünümü güncelleniyor; key_received olayı mevcut browser transport session sayaçlarını sıfırlıyor; decoded_packets/events/errors varsa `loot_packet_log.txt` dosyasına browser-transport alanları (`url`, `raw_direction`, `raw_base64`) da yazılıyor.
- Bu nedenle native payload kaydını mevcut `add_packet()` içine browser item biçiminde zorlamak doğru değil. UI satırı ekleme ile analyzer çağrısı ayrılmalı veya native için ayrı bir `add_native_packet()` metodu yazılmalı. Native akış `LiveAnalyzer.process_native_payload()` üzerinden yürütülmeli; browser `process()` ve onun oturum/frame çözümleme mantığı native telemetri yolunda çağrılmamalı.
- Native yön değerleri açıkça GELEN/GİDEN olarak eşlenmeli; payload Base64'ten byte dizisine çevrildikten sonra opcode ve uzunluk gerçek byte dizisinden türetilmeli. Native telemetri mesajının URL/socket/browser session alanlarına ihtiyacı yoktur.

**Uygulama sınırları:**
- Godot tarafında yalnızca yeni TrackerBridge Autoload ve Net._dispatch / Net.send içinde salt-okunur bildirim kancaları.
- Python tarafında `native_telemetry` mesajını `handle_bridge_message()` başında yakalayıp browser handler zincirine düşürmeden işlemek; UI tablo ekleme ve analiz girişini birbirinden ayırmak.
- Mevcut oyun paketleri, TCP bağlantısı, crypto, sequence, frame oluşturma ve gönderim çağrıları değişmeden kalmalı.
- Bridge HTTP erişimi başarısız olursa oyun akışı bekletilmemeli; sınırlı kuyruk ve batch gönderim uygulanmalı.

**Değişiklik durumu:** Bu adımda yalnızca kaynak çıktıları incelendi. Kullanıcının yerel `project.godot`, `net.gd`, `KO_Tracker.py` dosyalarında değişiklik yapılmadı. Raporun bu güncellemesi de yalnızca GitHub'daki `TRACKER_BRIDGE_RAPORU.md` dosyasına yapılmaktadır. Bir sonraki adım, Python'da `LiveAnalyzer._dispatch` ve `handle_bridge_message` tam çevre kodunu alarak native handler patch'ini eksiksiz hazırlamak; uygulama öncesinde yerel yedek ve SHA256 kontrolüdür.


## 17. KO_Tracker.py native analyzer ingress: mevcut kaynak doğrulaması (2026-12-15)

Kaynak `desteklocus-hue/deneme3/main/KO_Tracker.py` GitHub'dan doğrudan alındı ve tam dosya içeriği incelendi. İncelenen blob SHA: `143b0dd9d3ca3bfea892ab539cb1bb27b8cf1618`.

**Mevcut metotların kesin konumu:**
- `LiveAnalyzer.process(item)`: satır 842.
- `LiveAnalyzer._dispatch(payload, result, depth=0, direction=None)`: satır 907.
- `MainWindow.add_packet(item)`: satır 2651.
- `MainWindow.handle_bridge_message(message)`: satır 3221.

**Analyzer bulgusu:**
- `process(item)` `item["url"]` içinde `/tcp/` bulunmasını şart koşuyor; `item["payload"]` değerini Base64 çözüyor, `extract_frames()` ile browser transport frame'lerini ayırıyor ve yön bazında Python tarafında şifre çözmeye çalışıyor.
- Native Godot `KoConnection._extract_frame()` zaten frame başlığını/kuyruğunu kontrol edip şifreli gövdeyi çözüyor ve server prefix'i çıkarıyor. `Net._dispatch(payload)` noktasına ulaşıldığında gelen payload oyun paketi seviyesinde. Dolayısıyla native byte dizisini `process()` metoduna sokmak doğru değil.
- `_dispatch()` opcode, yön, LZF (66), paket grubu (68), loot (0x23/0x24/0x26), karakter (14), HP (34), gold (74), movement (6) ve magic (49) çözümlemesini zaten yapıyor. Bu metot ortak analiz çekirdeği olarak korunmalı.
- Yeni `process_native_payload(payload: bytes, direction: str)` metodu; result yapısını oluşturup payload'ı doğrudan `_dispatch()` metoduna vermeli, sonra `character` ve `target` snapshot'larını mevcut `process()` metodundaki gibi doldurmalı. Native payload için browser key/frame çözümlemesi yapılmamalı. Sıkıştırma ve batch açılımı `_dispatch()` içinde zaten recursive olarak destekleniyor.
- `handle_bridge_message()` içinde `native_telemetry` için erken bir branch yok. Yeni branch, browser `runtime_probe` / websocket / socket-state işleyişinden önce mesajı native handler'a yönlendirmeli ve ardından return etmeli.
- `add_packet()` tabloya ekleme ile browser analyzer çağrısını birleştiriyor. Native için ayrı UI ekleme/analyzer yolu oluşturulmalı veya bu metot ortak bir satır-ekleme helper'ına ayrılmalı; browser `process()` native mesajdan çağrılmamalı.
- Native telemetri mesaj şeması en az `type=native_telemetry`, `direction=GELEN|GIDEN`, `payload_base64`, `timestamp` içermeli. Opcode/uzunluk Python tarafında çözülen byte dizisinden hesaplanmalı; gönderilen metaveriye güvenilmemeli.

**Güvenlik/akış sınırı:** TrackerBridge HTTP aktarımı yalnızca kopyalanmış payload telemetrisi taşır. Native oyun istemcisinin TCP/crypto/sequence/frame işlemlerine, `Net.send()` veya `KoConnection.send_payload()` davranışına dokunulmaz. Giden gözlem noktası `Net.send(writer)` girişinde, gerçek gönderim çağrısından önce yalnızca kopya veri raporlamakla sınırlıdır.

**Değişiklik durumu:** Bu incelemede GitHub dosyası okundu; `KO_Tracker.py` üzerinde değişiklik yapılmadı. Bir sonraki uygulama adımı patch'i hazırlamak ve kullanıcıya yerel yedek/SHA256 doğrulamasıyla uygulattırmaktır.


## 18. Native TrackerBridge dosyası ve Autoload kaydı yerelde oluşturuldu (2026-12-15)

Kullanıcının PowerShell çıktılarıyla iki yerel değişiklik doğrulandı:

**Yeni GDScript dosyası:**
- Yol: `C:\Users\LENOVO\Desktop\ko1_original_clean\autoload\tracker_bridge.gd`
- `Test-Path` sonucu: `True`.
- SHA256: `E58188D6900D796B14C805B0E6A7771CB3DBD6E304191A7BEDF4F06EAEFBC487`.
- Kullanıcı çıktısında dosyanın başı `extends Node` ve yerel KO_Tracker HTTP endpoint'i `http://127.0.0.1:8766/bridge` olarak doğrulandı.
- Dosya, native istemciden salt-okunur telemetri aktarmak amacıyla oluşturuldu. Bu aşamada GDScript derleme/çalışma doğrulaması henüz yapılmadı.

**project.godot Autoload kaydı:**
- Yedek: `C:\Users\LENOVO\Desktop\ko1_original_clean\project.godot.backup_trackerbridge_20261215_125933`
- Yeni kayıt, `Net` satırından hemen önce eklendi:
  `TrackerBridge="*res://autoload/tracker_bridge.gd"`
- Kullanıcının doğruladığı sıra:
  - `GameData="*res://autoload/game_data.gd"`
  - `TrackerBridge="*res://autoload/tracker_bridge.gd"`
  - `Net="*res://autoload/net.gd"`
- Güncellenmiş `project.godot` SHA256: `1F0FC4CE4AE635F8DA5E9474CA85AA1F969CB33A05B4AB9392D68A3DDF3A6F20`.

**Değişiklik kapsamı ve henüz yapılmayanlar:**
- Autoload kaydı dışında bu adımda `net.gd` değiştirilmedi.
- `Net.send()` ve `Net._dispatch()` içine telemetri çağrıları henüz eklenmedi.
- Godot derleme/başlatma doğrulaması henüz yapılmadı.
- KO_Tracker Python tarafında native mesaj alıcısı henüz uygulanmadı.
- Oyun istemcisinin socket, crypto, sequence, frame ve gerçek gönderim yolu değiştirilmedi; henüz yalnızca Autoload kaydı ve yeni bridge script dosyası oluşturuldu.
- Sonraki kod adımı, mevcut kaynak satırlarına göre `Net.send()` öncesinde giden payload'ın kopyasını ve `Net._dispatch()` içinde açılmış oyun payload'ını salt-okunur olarak gözlemlemektir. Değişiklik öncesi `net.gd` yedeği ve SHA256 alınmalıdır.



## 19. Net.send ve Net._dispatch salt-okunur telemetri kancaları yerelde eklendi (2026-12-15)

Kullanıcının PowerShell çıktısıyla `autoload/net.gd` dosyasındaki iki gözlem çağrısı ve dosya hash'i doğrulandı.

**Değişiklik öncesi yedek ve hash:**
- İlk salt-okunur incelemede alınan yedek: `C:\\Users\\LENOVO\\Desktop\\ko1_original_clean\\autoload\\net.gd.backup_trackerbridge_20261215_130025`.
- Yedek alınırken kaynak dosya SHA256: `B78ABEA5E9226B89B87BA1F0EB15735948FBAF08FB261D63F2F0405EC0AE187F`.
- İlk patch denemesi satır sonu/girinti eşleşmesi nedeniyle durdu ve dosyayı değiştirmedi.
- Yanlış yerleşimli ara deneme ayrıca `net.gd.backup_misaligned_20261215_130209` adıyla korundu.
- Doğru yerleşim, temiz yedek `net.gd.backup_before_hooks_20261215_130138` üzerinden yeniden kuruldu.

**Giden gözlem — doğrulandı:**
```gdscript
func send(writer: PacketWriter) -> void :
        TrackerBridge.observe_payload("GIDEN", writer.data.duplicate())
        _conn.send_payload(writer.data)
```
Gözlem, gerçek gönderim çağrısından önce yalnızca `writer.data` kopyasını aktarır. Asıl `_conn.send_payload(writer.data)` çağrısı ve argümanı korunmuştur.

**Gelen gözlem — doğrulandı:**
```gdscript
        var opcode: = payload[0]
        if opcode != Op.WIZ_COMPRESS_PACKET and opcode != Op.WIZ_CONTINOUS_PACKET and opcode != Op.WIZ_VERSION_CHECK:
                TrackerBridge.observe_payload("GELEN", payload.duplicate())
        var reader: = PacketReader.new(payload, 1)
```
Gözlem, opcode alındıktan sonra ve PacketReader oluşturulmadan önce çalışır. Sıkıştırma, paket grubu ve sürüm kontrol opcode'ları bu noktada hariç tutulur. Gelen payload'ın kopyası aktarılır; PacketReader aynı orijinal payload'ı kullanır.

**Son yerel dosya SHA256:**
- `autoload/net.gd`: `3C37C8E84290C138C254EDF601509EB5B7988BF314FCFE6255B82C37B4E9D946`.

**Bütünlük değerlendirmesi:**
- `Net.send()` içindeki gerçek `_conn.send_payload(writer.data)` çağrısı değiştirilmedi.
- `Net._dispatch()` içindeki PacketReader, match ve paket dispatch akışı değiştirilmedi; yalnızca gözlem koşulu eklendi.
- `KoConnection`, crypto, sequence, frame ve TCP katmanlarında değişiklik yapılmadı.
- Bu doğrulama kaynak dosya yerleşimi ve hash doğrulamasıdır; Godot parse/derleme veya çalışma testi henüz yapılmış değildir.
- TrackerBridge'in HTTP gönderim başarısı ve KO_Tracker tarafındaki `native_telemetry` alıcısı henüz doğrulanmadı.

**Sıradaki adım:** Godot 4.7.1 ile headless editor/parse kontrolü yaparak GDScript ve Autoload hatalarını yakalamak. Başarılı parse sonrasında KO_Tracker Python tarafında `native_telemetry` handler'ı hazırlanacak. Oyun login/bağlantı testi bu adımın amacı değildir ve yeniden istenmeyecektir.


## 20. GDScript parse / Autoload doğrulaması başarılı; gelen kanca girintisi düzeltildi (2026-12-15)

Kullanıcının PowerShell çıktılarıyla son yerel durum doğrulandı.

**Girinti düzeltmesi:**
- autoload/net.gd içindeki gelen gözlem satırı 207, ilk düzeltme komutunda PowerShell $Matches otomatik değişkeniyle çakışma nedeniyle değiştirilemedi.
- İkinci, hedef satırı tam bir kez arayan komut başarıyla uygulandı.
- Satır 207 girinti karakterleri [9,9] (iki TAB) olarak doğrulandı. Çevre satırları 205, 206 ve 208 bir TAB kullanıyor; 207, if bloğunun içindeki gövde olarak doğru iki TAB seviyesinde.
- Düzeltilmiş yerel autoload/net.gd SHA256: 7DD4DC41085C6A1869D3467A4D6A54C98E28DC207EBD4E957ADAD3DC71DFB4D3.

**Godot doğrulaması:**
- Çalıştırılan proje: C:\\Users\\LENOVO\\Desktop\\ko1_original_clean
- Godot: 4.7.1.stable.official.a13da4feb
- Komut: Godot_v4.7.1-stable_win64.exe --headless --path <project> --editor --quit
- Godot dosya taraması, GDExtension doğrulaması, Autoload script oluşturma, eklenti başlatma ve editör yerleşimi yükleme adımlarını tamamladı.
- Start-Process -Wait -PassThru çıktısında PROCESS EXIT CODE: 0 ve PROCESS ID 1468 doğrulandı.
- Çıktıda SCRIPT ERROR veya Parse Error bulunmadı.
- Tek uyarı: res://addons/ko_export/plugin.cfg etkin eklentisi için dizin bulunamadı; Godot eklentiyi etkin listesinden kaldırdığını bildirdi. Bu, TrackerBridge/net.gd parse hatası değildir ve mevcut doğrulama sonucunu başarısız kılmaz.

**Düzeltilen önceki rapor kaydı:** Bölüm 19'da ilk gözlenen incoming satır girintisi, parse kontrolünde karışık TAB/boşluk hatasına neden olmuştu. Bu bölümdeki iki-TAB düzeltmesi ve başarılı Godot çıkış kodu, bölüm 19'daki parse kontrolü henüz yapılmadı durumunu günceller.

**Sonuç ve sınır:** Godot GDScript/Autoload parse kontrolü başarılıdır. Bu sonuç HTTP telemetri aktarımının, KO_Tracker Python alıcısının veya canlı oyun oturumunda paket gözleminin çalıştığını henüz kanıtlamaz. Gerçek oyun transport, crypto, sequence, frame ve TCP gönderim sahipliği yollarında değişiklik yapılmamıştır.

**Sıradaki adım:** Güncel KO_Tracker.py kaynağını yeniden alıp native type=native_telemetry alıcısını ve LiveAnalyzer.process_native_payload() girişini mevcut kod yapısına göre uygulamak; öncesinde yerel dosyanın yedeğini ve SHA256 değerini doğrulamak.


## 21. KO_Tracker Python tarafında native telemetry alıcısı eklendi (2026-12-15)

Kullanıcının isteğiyle KO_Tracker.py doğrudan GitHub main dalında güncellendi; yerel yedek alınmadı.

**Dosya / değişiklikler**
- Dosya: KO_Tracker.py
- Önceki blob SHA: 143b0dd9d3ca3bfea892ab539cb1bb27b8cf1618
- İlk güncelleme commit'i: c3b496ce616469e967b3b741b97c05b3816b4eee
- JSONL satır sonu düzeltme commit'i: 8d8f75317bd57604d44fab20b0cad6ebe9699286
- Son blob SHA: bc0a301536f3c5b7ad39cf0965e5c63da9ef7d5c

**Uygulanan davranış**
1. LiveAnalyzer.process_native_payload(payload, direction) eklendi. Native istemcinin zaten çözdüğü mantıksal payload bytes olarak doğrudan mevcut _dispatch() fonksiyonuna aktarılır. Browser /tcp/ kontrolü, browser frame ayrıştırması ve browser crypt çözümü bu yolda çalıştırılmaz.
2. MainWindow için ayrı native_live_analyzer ve native_packet_count oluşturuldu. Native analizör browser LiveAnalyzer oturum/anahtar durumundan ayrıdır.
3. add_native_telemetry_record(record) eklendi. GELEN/GIDEN yönünü, base64 verisini ve 64 KiB üst sınırını doğrular; payload'ı Paket İzleme tablosuna işler ve data/ko_native_packets.jsonl dosyasına kaydeder.
4. handle_bridge_message() içinde type=native_telemetry dalı eklendi. En fazla 32 kaydı işler ve bu mesaj türünde browser WebSocket/runtime durum işleyişine devam etmeden return eder.
5. JSONL yazımındaki satır ayırıcı gerçek newline olarak düzeltildi.

**Önemli güvenlik/sınır**
- Native telemetry yolu yalnızca gözlem ve analiz yapar. update_character_display() çağırmaz; çünkü mevcut UI metodu auto-loot dispatch davranışı da tetikleyebilir. Bu nedenle bu ilk aşamada native kayıtlar Paket İzleme tablosuna ve JSONL dosyasına gider; karakter/loot UI güncellemesi henüz bağlanmamıştır.
- Native yol browser oturum anahtarını veya browser transport sayaçlarını değiştirmez.
- Oyun istemcisinin Net.send, KoConnection, crypto, sequence, frame veya TCP akışına müdahale eklenmedi.
- Bu commitler kaynak kodu güncellemesini doğrular; Python sözdizimi/çalışma zamanı testi ve Godot->HTTP->KO_Tracker uçtan uca aktarım testi henüz yapılmadı.

**Sonraki doğrulama**
GitHub'daki güncel KO_Tracker.py indirildikten sonra Python 3.12 ile python -m py_compile KO_Tracker.py çalıştırılmalı. Ardından oyun bağlantısı veya paket gönderimi yapmadan, TrackerBridge HTTP alıcısına sahte/zararsız bir telemetry kaydıyla uçtan uca alım doğrulanmalı.


## 22. Native Godot → HTTP → KO_Tracker canlı telemetri aktarımı doğrulandı (2026-12-15)

Kullanıcı KO_Tracker ve native Godot oyun istemcisini birlikte başlattı. Ardından yerel `data/ko_native_packets.jsonl` dosyasını kontrol etti.

**Kullanıcının PowerShell çıktısındaki kesin bulgular:**
- Dosya mevcut: `C:\\Users\\LENOVO\\Desktop\\KO_Tracker\\data\\ko_native_packets.jsonl`.
- Dosyada kontrol anında 196 kayıt bulundu.
- Örnek kayıtların `source` alanı `godot_native`.
- Örnek kayıtların yönü `GELEN`.
- Örneklerde çözümlenen oyun payload'ı opcode `11`, uzunluk `11` bayt.
- Örnek kayıtlardaki `errors` ve `events` listeleri boş.
- Kayıtlar `payload_base64` ile orijinal mantıksal payload kopyasını da içeriyor.
- Kullanıcı KO_Tracker ile oyunun açık olduğunu ve gelen/giden paket akışının aktığını bildirdi; ancak paylaşılan JSONL örnekleri yalnızca GELEN kayıtları gösteriyor. GIDEN kayıtlarının dosyaya düştüğü henüz örnek/kayıt sayımıyla ayrı doğrulanmadı.

**Sonuç:** TrackerBridge Autoload + Net gözlem kancaları + Godot HTTP POST + KO_Tracker `native_telemetry` handler + JSONL kayıt zinciri canlı çalışmaktadır. Bu, native telemetri uçtan uca aktarımının ilk başarılı doğrulamasıdır; yalnızca parse veya statik kod incelemesi değildir.

**Ayrı doğrulama sınırları:**
- Bu örnekler HTTP aktarımının ve gelen payload kaydının çalıştığını kanıtlar.
- Opcode 11'in oyun anlamı bu örneklerden tek başına çıkarılmaz.
- Giden kayıtların sayısı/yönü, telemetri hata sayısı ve toplam kayıtların GELEN/GIDEN dağılımı henüz ölçülmemiştir.
- Karakter/loot UI güncellemesi bilerek bağlanmamıştır; ilk sürüm salt-okunur kalır ve otomatik loot eylemi tetiklemez.
- Oyun istemcisinin gerçek ağ gönderim/oturum/crypto/frame/TCP akışı değiştirilmemiştir.

**Sonraki küçük kontrol:** JSONL dosyasını yönlere ve hata alanlarına göre saymak; GIDEN kayıtlarının da oluştuğunu doğrulamak. Bu kontrol salt-okunurdur ve oyun içi işlem gerektirmez.


## 23. GELEN ve GIDEN native telemetri birlikte doğrulandı (2026-12-15)

Kullanıcı, canlı çalışan KO_Tracker ve native Godot istemcisinin `data/ko_native_packets.jsonl` dosyasını PowerShell ile JSON olarak okuyup yön/kaynak/hata dağılımını paylaştı.

**PowerShell çıktısındaki kesin sayımlar:**
- Toplam kayıt: 288.
- `GELEN`: 242.
- `GIDEN`: 46.
- Kaynak `godot_native`: 288 kayıt.
- `errors` listesi dolu kayıt: 0.
- Son GIDEN örneklerinde opcode 65, payload uzunluğu 6 bayt; ayrıca opcode 137, payload uzunluğu 2 bayt kaydı görüldü.

**Sonuç:** Native Godot → TrackerBridge → HTTP `/bridge` → KO_Tracker native handler → JSONL zinciri iki yönde de canlı olarak doğrulandı. Önceki bölüm 22'de yalnızca GELEN örnekleri görünüyordu; bu bölümde GIDEN sayımı da kullanıcı çıktısıyla doğrulanmıştır.

**Yorum sınırı:** Opcode 65 ve 137'nin oyun protokolündeki anlamı yalnızca bu sayım/hex örneklerinden çıkarılmamıştır. Paket anlamlandırması ayrı kaynak/protokol kanıtıyla yapılmalıdır.

**Bütünlük sınırı:** Bu telemetri, Net katmanında zaten mevcut olan mantıksal payload'ların kopyalarını taşır. Oyun istemcisinin gerçek paket oluşturma, oturum, crypto, sequence, frame, TCP ve gönderim akışına müdahale edildiğine dair bir bulgu yoktur. Native UI/loot otomasyonu hâlâ devre dışı/salt-okunur aşamadadır.


## 24. Native analiz sonuçları UI'ya salt-okunur bağlandı (2026-12-15)

Kullanıcının onayıyla GitHub main dalındaki `KO_Tracker.py` doğrudan güncellendi.

**Kaynak değişikliği**
- Önceki blob SHA: `bc0a301536f3c5b7ad39cf0965e5c63da9ef7d5c`.
- Commit: `5a7a0b9669796513e389c0dd812a750abee56645`.
- Yeni blob SHA: `2628834231e65b887b259feaacb8af130678d551`.
- Yeni `update_native_display(result)` metodu, native analizörün karakter/target snapshot ve loot olaylarını mevcut Karakter/Savaş ve Loot tablolarına yansıtır.
- `add_native_telemetry_record()`, `process_native_payload()` dönüşünden sonra bu UI renderer'ını çağırır.

**UI davranışı**
- Karakter HP, MP, EXP, seviye, gold ve konum alanları, native analizörün karakter snapshot'ı varsa güncellenir.
- Hedef HP ve hasar özeti native analizörün kendi `combat_tracker` örneğinden alınır; browser analizörüne başvurulmaz.
- `loot_drop`, `bundle_open_request`, `bundle_contents`, `item_get_request` ve `item_get_result` olayları mevcut loot tablosuna salt-okunur satır olarak eklenir.
- Native renderer `update_character_display()`, `AutoLootManager.process_events()` veya `dispatch_auto_loot_action()` çağırmaz. Böylece bu yeni yol oyun komutu/otomatik loot eylemi başlatmaz.
- Mevcut browser yakalama metotları ve oyun istemcisinin ağ gönderim kodu değiştirilmedi.

**Henüz doğrulanmadı**
- Bu commit yalnızca kaynak kodu güncellemesidir. Kullanıcının indirdiği yerel `KO_Tracker.py` üzerinde Python derleme ve canlı UI doğrulaması henüz yapılmadı.
- Mevcut JSONL'deki opcode 65 ve 137'nin anlamları bu değişiklikte varsayılmadı veya değiştirilmedi.
- Karakter ve loot ekranında görünür veri oluşması, ilgili opcode'ların ve karakter MYINFO paketinin gerçekten gelmesine bağlıdır.

**Sıradaki doğrulama:** Güncel `KO_Tracker.py` dosyasını GitHub main'den indirip `python -m py_compile .\\KO_Tracker.py` çalıştırmak; sonra Tracker'ı yeniden başlatıp yalnızca mevcut canlı telemetriyi izlemek. Oyun içi komut veya loot gönderimi gerekmiyor.


## 25. Native karakter/savaş olayları ve loot gözlemi doğrulandı (2026-12-15)

Kullanıcı oyuna yeniden girdiğini ve KO_Tracker'daki karakter verileri ile savaş ekranındaki bilgilerin doğru olduğunu bildirdi. Ardından `ko_native_packets.jsonl` dosyasının salt-okunur incelemesinden aşağıdaki sayımlar alındı.

**Kullanıcının PowerShell çıktısındaki kesin sayımlar:**
- Toplam kayıt: 1.005.
- `GELEN`: 858; `GIDEN`: 147.
- Toplam çözümlenmiş event: 82.
- `GIDEN magic_process`: 24.
- `GELEN movement`: 21.
- `GELEN target_hp`: 17.
- `GELEN magic_process`: 16.
- `GELEN loot_drop`: 2.
- `GELEN myinfo`: 2.
- Yetenek olaylarında `skill_id=207540`: 32 kayıt; `skill_id=207705`: 8 kayıt. Her iki ID de mevcut kayıtlarda `Bilinmeyen` adıyla göründü.
- Kullanıcının yerel `C:\\Users\\LENOVO\\Desktop\\KO_Tracker\\data\\skills.json` dosyası bulunamadı.

**Kaynak kodla doğrulanan çözümleme eşleşmeleri:**
- Opcode 14: `myinfo`.
- Opcode 34: `target_hp`.
- Opcode 6: `movement`.
- Opcode 49: `magic_process`.
- Opcode 74: `gold`.
- Opcode 0x23: gelen `loot_drop`.
- Opcode 0x24: giden `bundle_open_request` / gelen `bundle_contents`.
- Opcode 0x26: giden `item_get_request` / gelen `item_get_result`.

**Sonuç ve sınırlar:**
- Native istemci telemetrisi karakter, hedef HP/hasar, hareket, yetenek aşamaları ve loot düşmesi olaylarına dönüştürülüyor.
- Kullanıcının canlı UI gözlemi karakter ve savaş ekranındaki bilgilerin doğru olduğunu doğruluyor.
- Bu oturumda iki `loot_drop` olayı görülmüştür; kutu içeriği veya eşya alma işlemi bu sayımla doğrulanmış değildir.
- Yetenek ID'leri olay akışında yakalanıyor; isimleri henüz eşleştirilemiyor. Analyzer `data/skills.json` dosyasını bekliyor, fakat kullanıcının yerel dosya kontrolünde bu dosya bulunamadı. Bu nedenle yetenek adları için tahmin yapılmayacaktır.
- Bu inceleme salt-okunurdur. Oyun paket gönderim/oturum/crypto/frame/TCP akışı değiştirilmemiştir; otomatik loot veya oyun komutu gönderimi etkinleştirilmemiştir.

**Sonraki adım:** Skill ID eşlemesi için mevcut proje dosyaları veya güvenilir oyun veri kaynağındaki beceri tablosunu bulup `skills.json` biçimini doğrulamak; dosya bulunmadan yetenek adlarını elle tahmin ederek eklememek.


## 26. Loot opcode sabitleri ve sandık/eşya alma paket alanları kaynak kodla doğrulandı (2026-12-15)

Kullanıcının yerel Godot kaynak çıktısı `net/opcodes.gd` ve `scenes/ingame/ingame.gd` üzerinden incelendi.

**Opcode sabitleri (kaynak: `net/opcodes.gd:79-83`):**
- Decimal 34 (`0x22`): `WIZ_TARGET_HP`.
- Decimal 35 (`0x23`): `WIZ_ITEM_DROP`.
- Decimal 36 (`0x24`): `WIZ_BUNDLE_OPEN_REQ`.
- Decimal 38 (`0x26`): `WIZ_ITEM_GET`.

**Sunucu paketlerinin istemci dispatch eşleşmesi (kaynak: `scenes/ingame/ingame.gd:9391-9396`):**
- `WIZ_ITEM_DROP` → `_recv_item_bundle_drop(reader)`.
- `WIZ_BUNDLE_OPEN_REQ` → `_recv_bundle_open(reader)`.
- `WIZ_ITEM_GET` → `_recv_item_get(reader)`.

Bu, opcode isimlerinin yanı sıra ilgili gelen paket handler'larını da doğrular.

**Sandık açma isteği ve içerik cevabı (kaynak: `ingame.gd:20503-20560`):**
- `send_bundle_open(id)`, geçerli bundle ID ve mesafe kontrolünden sonra `PacketWriter.new(Op.WIZ_BUNDLE_OPEN_REQ)` oluşturur; gövdeye yalnızca `u32(bundle)` yazar ve `Net.send(writer)` çağırır.
- `_recv_bundle_open(reader)`, 6 slotun her biri için `u32(item_id)` ve `i16(amount)` okur; ardından `u32(box)` ve `u8(result)` okur.
- Cevap, `_open_bundle_id` ile eşleşmiyorsa yok sayılır; başarılı açılışta içerik penceresi gösterilir.

**Eşya alma isteği ve cevabı (kaynak: `ingame.gd:20582-20623`):**
- `send_item_get(item_id)`, `WIZ_ITEM_GET` gövdesine `u32(bundle_id)) ve `u32(item_id)) yazar, sonra `Net.send(writer)) çağırır.
- `_recv_item_get(reader)) ilk olarak `u8(result)` okur.
- Sonuç 1/2/5 ise slot ve item ID okunur; sonuç 1 ve 5 için miktar da okunur; ardından toplam gold okunur.
- Sonuç 3/4 ise item ID ve `text2()` ile taker adı okunur.
- Sonuç 0/7 ise item ID okunur.
- Bu dalların ardından `u32(box)` okunur.
- Handler devamındaki UI/envanter işlemleri ayrıca incelenebilir; burada raporlanan kısım, kullanıcı tarafından sağlanan 20601–20623 kaynak aralığıyla sınırlıdır.

**Canlı kayıtlarla ilgili opcode gösterim düzeltmesi:**
- JSONL içindeki `opcode` alanı decimal gösterilir. Örneğin decimal 26 = `0x1A`; bu, `WIZ_ITEM_GET` olan decimal 38 (`0x26`) değildir.
- Önceki üç loot çevresinde görülen sıra decimal 26 (`0x1A`), decimal 35 (`0x23`), decimal 34 (`0x22`) şeklindedir. Decimal 17 (`0x11`) kayıtları da yaklaşık 65 ms sonra görülmüştür.
- Bu korelasyon paketlerin işlevini tek başına belirlemez. Özellikle decimal 26 (`0x1A`) paketinin anlamı bu incelemede çözümlenmiş değildir.
- Önceki 10.000 kayıtlık taramada decimal 36 (`0x24`) ve decimal 38 (`0x26`) gözlenmemiş; dolayısıyla bu veri örneği gerçek sandık açma ve eşya alma istek/cevap akışını kanıtlamaz.

**Açık kalan doğrulama:** `_recv_item_bundle_drop(reader)` fonksiyonunun gövdesi henüz okunmadı. Bu nedenle `0x23` paketinin alan sırası ve önceki JSONL örneklerinde `mob_id` / `bundle_id` olarak çözümlenen alanların kaynakla birebir eşleşmesi henüz raporlanmıyor. Bir sonraki inceleme bu fonksiyonun tam gövdesidir.

**Bütünlük sınırı:** Bu bölüm yalnızca kaynak ve mevcut telemetri kayıtlarının okunmasına dayanır. Hiçbir Godot/Python dosyası değiştirilmedi; oyun paketi gönderilmedi; Net, KoConnection, crypto, sequence, frame, TCP veya oturum davranışına müdahale edilmedi. Otomatik loot etkinleştirilmedi.


## 27. WIZ_ITEM_DROP (0x23) paket alan sırası kaynak kodla kesinleştirildi (2026-12-15)

Kullanıcının yerel `scenes/ingame/ingame.gd:20450-20461` çıktısı `_recv_item_bundle_drop(reader)` gövdesini gösterdi:

```gdscript
func _recv_item_bundle_drop(reader: PacketReader) -> void :
        var id: = reader.i16()
        var bundle: = reader.u32()
        ...
        entry["bundle"] = bundle
```

**Kesin paket yapısı:**
- İlk byte opcode `0x23) (`WIZ_ITEM_DROP`).
- Sonraki 2 byte: `reader.i16()` ile okunan entity/NPC ID.
- Sonraki 4 byte: `reader.u32()` ile okunan bundle ID.
- Handler, ID'yi önce `npcs` sözlüğünde arar; yoksa `_corpses` içindeki kaydı kullanır. Kayıt bulunursa `entry["bundle"] = bundle` ataması yapar.
- `_loot_test` etkinse handler `send_bundle_open(id)` çağırabilir. Bu, oyun istemcisinin kendi kaynak kodundaki test davranışıdır; KO_Tracker entegrasyonu bu davranışı açmaz veya tetiklemez.

**Önceki üç canlı telemetri kaydıyla birebir eşleşme:**
- `23 b0 2f 54 34 1a 00`: signed little-endian ID = 12208; unsigned little-endian bundle = 0x001A3454.
- `23 b0 2f 8e 4d 1a 00`: signed little-endian ID = 12208; bundle = 0x001A4D8E.
- `23 af 2f 43 65 1a 00`: signed little-endian ID = 12207; bundle = 0x001A6543.

Bu eşleşme KO_Tracker parser'ındaki `struct.unpack_from("<h", payload, 1)` ve `struct.unpack_from("<I", payload, 3)` alan okumalarının istemci kaynak koduyla aynı olduğunu doğrular. Dolayısıyla önceki kayıtlardaki `mob_id` alanı teknik olarak handler'ın entity/NPC ID'sidir; `bundle_id` ise istemcinin sandık/yığın kimliği olarak sakladığı değerdir.

**Sonuç:** `0x23` gelen paketi, ilgili entity'ye loot bundle bağlandığını bildiren pakettir. Bu artık yalnızca opcode adına veya zaman korelasyonuna dayalı bir çıkarım değil; kaynak handler'ın gerçek okuma sırası ve state güncellemesiyle doğrulanmıştır.

**Açık kalan:** Canlı kayıtlarda decimal 36 (`0x24`) bundle-open ve decimal 38 (`0x26`) item-get paketleri henüz görülmedi. Bu nedenle gerçek sandık içeriği cevabı ve eşya alma cevabının telemetride yakalanması ayrı bir sonraki doğrulamadır.

**Bütünlük sınırı:** Yalnızca kaynak kod ve mevcut kayıtlar incelendi. Dosya değişikliği veya oyun paketi gönderimi yapılmadı. TrackerBridge salt-okunur; oyun ağı/oturum/crypto/frame/TCP ve otomatik loot davranışı değiştirilmedi.


## 28. Gerçek oturumda sandık açma ve eşya alma zinciri doğrulandı

Kullanıcı, oyunda normal yöntemle bir ganimet sandığını açıp içinden bir eşyayı elle aldı. KO_Tracker'ın native telemetry kayıtlarında işlemle eşzamanlı beş paket yakalandı:

| Zaman | Yön | Opcode | Uzunluk | Anlam |
|---|---|---:|---:|---|
| 13:37:04.547 | GELEN | 35 (0x23) | 7 | WIZ_ITEM_DROP |
| 13:37:06.813 | GİDEN | 36 (0x24) | 5 | WIZ_BUNDLE_OPEN_REQ |
| 13:37:06.930 | GELEN | 36 (0x24) | 42 | Sandık içerik cevabı |
| 13:37:07.780 | GİDEN | 38 (0x26) | 9 | WIZ_ITEM_GET |
| 13:37:07.929 | GELEN | 38 (0x26) | 17 | Eşya alma sonucu |

### 28.1 Paket alanlarının doğrulanması

- WIZ_ITEM_DROP ham paketi: `23 ae 2f 19 95 1a 00`
  - Entity/NPC ID: 12206 (`ae 2f`, signed little-endian i16)
  - Bundle ID: `0x001A9519` (`19 95 1a 00`)
- Giden WIZ_BUNDLE_OPEN_REQ: `24 19 95 1a 00`
  - İstek aynı bundle ID'yi taşır: `0x001A9519`.
- Gelen sandık içerik cevabı 42 bayttır. Kaynak kodda doğrulanan altı adet `u32 item_id + i16 amount` slot düzenine göre ilk slot:
  - Item ID: `0x35A4E900` (`00 e9 a4 35`)
  - Amount: 487 (`e7 01`)
  - Sonraki beş slot boş/zero.
  - Bundle ID: `0x001A9519`
  - Result byte: 0.
- Giden WIZ_ITEM_GET: `26 19 95 1a 00 00 e9 a4 35`
  - Bundle ID: `0x001A9519`
  - İstenen item ID: `0x35A4E900`
- Gelen WIZ_ITEM_GET cevabı:
  `26 01 ff 00 e9 a4 35 e7 01 1a 0c 01 00 19 95 1a 00`
  - Result: 1
  - Slot index: 255 (`0xFF`)
  - Item ID: `0x35A4E900`
  - Amount: 487
  - Total-gold alanı: `0x00010C1A` (68634)
  - Bundle ID: `0x001A9519`

### 28.2 Kesinleşen sonuç

Gerçek istemci oturumunda loot drop → bundle open request → bundle contents → item get request → item get result sırası gözlemlendi. Sandık açma isteği, içerik cevabı, eşya alma isteği ve sonuç cevabı aynı bundle ID ile ilişkilidir. Eşya alma isteğindeki item ID, içerik cevabının ilk slotundaki item ID ile; sonuç cevabındaki item ID ve miktar da istek/içerik verileriyle eşleşmektedir.

Bu, native telemetry hattının loot işleminin hem gelen hem giden mantıksal paketlerini yakaladığını doğrular. Test normal oyun istemcisinde kullanıcı tarafından elle yapıldı; KO_Tracker oyun paketi üretmedi veya göndermedi. Oyun ağ yolu, oturum yönetimi, şifreleme, sıra numarası, çerçeveleme ve TCP sahipliği değiştirilmedi. Otomatik loot etkinleştirilmedi.


## 28. Canlı ganimet zinciri: sandık açma ve eşya alma doğrulandı

15.12.2026 tarihinde kullanıcının normal oyun akışı sırasında KO_Tracker native telemetry kaydından aynı ganimet etkileşimine ait beş paket yakalandı:

| Saat | Yön | Opcode | Uzunluk | Ham veri |
|---|---|---:|---:|---|
| 13:37:04.547 | GELEN | 0x23 | 7 | `23 ae 2f 19 95 1a 00` |
| 13:37:06.813 | GIDEN | 0x24 | 5 | `24 19 95 1a 00` |
| 13:37:06.930 | GELEN | 0x24 | 42 | `24 00 e9 a4 35 e7 01 00 ... 19 95 1a 00 00` |
| 13:37:07.780 | GIDEN | 0x26 | 9 | `26 19 95 1a 00 00 e9 a4 35` |
| 13:37:07.929 | GELEN | 0x26 | 17 | `26 01 ff 00 e9 a4 35 e7 01 1a 0c 01 00 19 95 1a 00` |

Bu kayıt, aynı bundle için düşme bildirimi → açma isteği → içerik cevabı → eşya alma isteği → eşya alma cevabı zincirini canlı trafikte doğrular.

### Alan eşleştirmeleri

- İlk `0x23`: kaynak kodundaki `_recv_item_bundle_drop` düzeniyle uyumlu; entity/NPC ID ve bundle ID taşır. Bundle ID: `0x001A9519`.
- Giden `0x24`: opcode sonrası `u32 bundle`; bundle ID `0x001A9519`. `send_bundle_open` ile uyumlu.
- Gelen `0x24`: 42 bayt; opcode sonrası altı adet `u32 item_id + i16 amount`, ardından `u32 box` ve `u8 result`. `_recv_bundle_open` düzeniyle uzunluk ve alan sırası uyumludur. Sonuç baytı `00`.
- Giden `0x26`: opcode sonrası `u32 bundle_id + u32 item_id`; bundle ID `0x001A9519`, item ID `0x35A4E900`. `send_item_get` ile uyumlu.
- Gelen `0x26`: `result=1`, `slot_index=255`, `item_id=0x35A4E900`, `amount=487`, `total_gold=68634`, `box=0x001A9519`. Bu alan sırası kullanıcının paylaştığı `_recv_item_get` kaynak kodundaki `result==1` dalıyla birebir uyumludur.

### Sınırlar ve yorum

- Sunucu cevabındaki `result=1`, istemcinin `match result: 1` dalına girdiğini gösterir.
- `slot_index=255` değeri, istemci kodundaki `slot_index >= INVENTORY_SLOT_COUNT` kontrolünü tetikleyebilecek bir değerdir. Bu nedenle yalnızca paket üzerinden eşyanın envantere başarıyla yazıldığını ileri sürmüyoruz.
- Kullanıcı eşyayı elle aldığını bildirmiştir; paket zinciri bununla aynı zaman aralığında yakalanmıştır.
- Bu bölüm yalnızca gözlem ve kaynak koduyla alan eşleştirmesidir. İstemci paket oluşturma/gönderme, şifreleme, sıra numarası, çerçeveleme, TCP veya oturum akışına müdahale edilmemiştir. Otomatik ganimet alma veya oyun komutu gönderimi eklenmemiştir.



## 29. Eşya alma cevabındaki slot_index=255 ve istemci sınırı

Kullanıcının yerel `scenes/ingame/ingame.gd` çıktısı şu sabitleri doğruladı:

- `INVENTORY_SLOT_COUNT = 28` (`ingame.gd:424`); geçerli dizi indeksleri 0–27.
- `_recv_item_get` içindeki `result == 1` dalı (`ingame.gd:20636-20646`) önce `window.answer_take(box, item_id, true)` çağırır. Ardından `slot_index >= INVENTORY_SLOT_COUNT` ise geri döner; aksi durumda `_add_dropped_to_inventory(slot_index, item_id, amount)` çağrılır.
- `_add_dropped_to_inventory` (`ingame.gd:20718-20732`) geçerli indeksle envanter dizisini günceller.

Canlı yakalanan `0x26` cevabında `result=1` ve `slot_index=255` idi. 255, 28 yuvalı envanterin geçerli indeksi değildir. Bu nedenle bu cevapta istemci, `_add_dropped_to_inventory` yoluyla eşyayı kendi envanter dizisine yazmaz. Bununla birlikte, `answer_take` çağrısı slot sınırı kontrolünden önce yapıldığı için pencerenin kendi durumuna etkisi ayrıca incelenmelidir.

Bu bulgu, sunucunun olumlu sonuç kodu ile istemcinin envanter dizisine yazma işleminin aynı şey olmadığını gösterir. Sadece `result=1` üzerinden eşyanın oyuncunun envanterine yerleştiği sonucu çıkarılmamalıdır.


## 30. answer_take: sandık penceresi ile envanter güncellemesi ayrışıyor

Kullanıcının paylaştığı `ui/dropped_item_window.gd:146-155` koduna göre:

- `answer_take(box, item_id, taken)` önce `shows(box)` ile cevap bundle'ının açık pencereye ait olduğunu doğrular.
- Ardından `_requested[index]` ve eşya ID'si eşleşen yuva aranır.
- Eşleşme bulunduğunda istek bayrağı temizlenir; `taken=true` ise `remove_at(index)` çağrılarak sandık penceresindeki eşya yuvası boşaltılır.
- Fonksiyon bulunan pencere yuvası indeksini döndürür; eşleşme yoksa `-1`.

Paylaşılan `world/self_test.gd:25261-25285` testleri, aynı eşya ID'si birden fazla yuvada olsa bile istenen yuvanın seçildiğini, başarılı cevabın yalnızca ilgili pencere yuvasını kaldırdığını ve başka bundle cevabının pencereye dokunmadığını doğruluyor.

### Canlı cevaba etkisi

Yakalanan `0x26` cevabında `result=1`, `slot_index=255`, `item_id=0x35A4E900`, `amount=487`, `total_gold=68634`, `box=0x001A9519` idi.

`_recv_item_get` önce `window.answer_take(box, item_id, true)` çağırır. Bu çağrı, açık pencere ve bekleyen istek eşleşirse sandık penceresindeki öğeyi kaldırır. Sonra `slot_index >= INVENTORY_SLOT_COUNT` kontrolü 255 değeri nedeniyle true olur ve fonksiyon geri döner. Böylece bu cevapla istemcinin `_add_dropped_to_inventory` fonksiyonu çalışmaz.

Sonuç: bu örnekte sandık penceresindeki öğe, istek eşleşirse kaldırılabilir; fakat bu cevap üzerinden istemcinin yerel envanter dizisine ekleme yapılmaz. Kullanıcının öğeyi elle aldığı gözlemi ve sunucunun `result=1` cevabı kaydedilmiştir; öğenin nihai envanter durumunun başka bir paket veya sonraki tam envanter senkronizasyonuyla nasıl güncellendiği bu kanıt setinde henüz belirlenmemiştir.


## 31. WIZ_ITEM_GET sonuç kodları ve Tracker ayrıştırma kapsamı

Kullanıcının yerel `scenes/ingame/ingame.gd:20601-20701` çıktısı, `_recv_item_get` sonuç dallarını ve bunların envanter/ganimet penceresi etkilerini doğruladı:

| Result | Kaynak kodundaki işlem |
|---:|---|
| 0 | `answer_take(box, item_id, false)`: eşleşen istek bayrağı temizlenir; eşya pencerede kalır ve yeniden istenebilir. |
| 1 | Kişisel eşya/Noah alma cevabı. Eşya ise `answer_take(..., true)` ile bekleyen pencere yuvası kapatılır; geçerli slot ise envantere eklenir. Noah ise toplam altın güncellenir. |
| 2 | Noah/altın için pencere kaydı `remove_item(box, ITEM_GOLD)` ile kaldırılır; toplam altın güncellenir. |
| 3 | Item ID ve alan oyuncunun adı (`text2()`) okunur; başka oyuncunun aldığı eşya pencereden `remove_item` ile kaldırılır. |
| 4 | Parti ganimet sırası mesajı oluşturulur; `answer_take(..., true)` çağrılır. |
| 5 | Eşya pencereden `remove_item` ile kaldırılır; geçerli envanter slotuysa eşya envantere eklenir. |
| 7 | Envanter dolu mesajı gösterilir; `answer_take(..., false)` ile istek yeniden denenebilir hâle getirilir. |

Ayrıca `_recv_item_remove` (19888 civarı) başarılı sunucu cevabında bekleyen envanter yuvasını boşaltır; `_recv_item_count_change` (19875-19900) ise her kayıt için bölge, slot, item ID, miktar, değişim türü ve dayanıklılığı okuyup envanter değişimini uygular. Bu nedenle Tracker envanter takibi yalnızca `WIZ_ITEM_GET` sonucuna dayandırılmamalıdır.

### KO_Tracker mevcut ayrıştırıcısındaki kapsam

GitHub `KO_Tracker.py` `LiveAnalyzer._dispatch` kodu incelendi:

- `0x26` GELEN sonuçlarında kodlar 1, 2, 5 için slot/item/miktar/toplam altın/bundle alanları ayrıştırılıyor (result 2'de miktar alanı atlanıyor).
- Kodlar 0 ve 7 için item ID ve bundle ID ayrıştırılıyor.
- Kodlar 3 ve 4 için yalnızca item ID ayrıştırılıyor. Kaynak handler'ın okuduğu `text2()` oyuncu adı ve sondaki `u32 box` alanı şu an Tracker event'ine eklenmiyor.
- Bu nedenle 3/4 sonuçları için oyuncu adı ve bundle eşleştirmesi Tracker tarafında eksik; `text2()` biçimi kaynak koddan/PacketReader'dan ayrıca doğrulanmadan bir metin ayrıştırıcısı eklenmemelidir.

Bu inceleme yalnızca mevcut kaynak kodunun ve telemetry ayrıştırmasının okunmasıdır. KO_Tracker veya oyun istemcisinde bu adımda kod değişikliği yapılmadı; oyun paketleri üretilmedi/gönderilmedi ve otomatik ganimet etkinleştirilmedi.


## 32. PacketReader.text2() metin alanı biçimi doğrulandı

Kullanıcının yerel `net/packet_reader.gd:75-76` çıktısı:

```gdscript
func text2() -> String:
    return KoText.decode(bytes(u16()))
```

Buna göre `text2()` alanı sıfır sonlandırmalı değildir. Önce `u16()` ile metin bayt uzunluğu okunur; ardından `bytes(count)` ile tam bu uzunlukta ham bayt alınır ve `KoText.decode()` ile String'e dönüştürülür. Dolayısıyla `WIZ_ITEM_GET` GELEN sonuç kodu 3/4'te kaynak handler'ın okuma sırası şöyledir:

1. `u8(result)`
2. `u32(item_id)`
3. `text2()` = `u16(byte_length)` + `byte_length` adet metin baytı
4. `u32(box)`

Bu, önceki bölümde belirtilen result 3/4 parser eksikliğinin doğru alan sınırlarını belirler. Metnin karakter kodlaması `KoText.decode()` içinde tanımlıdır; bu adımda kodlama varsayımı yapılmamıştır. `u16()`/ham bayt okuma yardımcılarının byte-order ve sınır davranışı ile `KoText.decode()` uygulaması ayrıca incelenmeden Python parser değişikliği yapılmayacaktır.

Bu adımda yalnızca kaynak kodu okundu ve rapor güncellendi. Oyun istemcisi ve KO_Tracker çalışma kodunda değişiklik yapılmadı; paket gönderimi/otomasyon yoktur.


## 32. `PacketReader.text2()` biçimi doğrulandı

Kaynak: `net/packet_reader.gd` ve `net/ko_text.gd`.

- `PacketReader.text2()` doğrudan `KoText.decode(bytes(u16()))` çağırır.
- `u16()` iki baytlık unsigned uzunluğu little-endian olarak okur.
- Sonraki adım, bu uzunluk kadar ham baytı alır.
- Ham baytlar UTF-8 varsayımıyla değil, `KoText.decode()` içindeki istemci karakter eşleme tablosuyla metne dönüştürülür.
- `PacketWriter.text2()` simetrik biçimde `KoText.encode(value)` çıktısının bayt uzunluğunu `u16` ile yazar, ardından baytları ekler.

### Loot yanıtları açısından sonuç

`_recv_item_get()` içindeki result 3/4 dallarında okunan taker adı, iki baytlık uzunluk + o uzunlukta istemci-kodlu metin biçimindedir. Bu metnin hemen ardından kaynak kodu `u32(box)` okur. Dolayısıyla Tracker ayrıştırıcısı result 3/4 için şu sırayı izlemelidir: opcode, result, item_id (u32), text2 uzunluğu (u16), ad baytları, box (u32).

### Doğrulama sınırı

Bu kaynak bulgusu alanların biçimini kesinleştirir; henüz canlı kayıtta result 3/4 yanıtı yakalanmış değildir. KO_Tracker parser'ına değişiklik yapılmadı. Canlı paket yakalandığında KoText karakter eşleme tablosu Python tarafına doğru aktarılmalı ve gerçek paketle doğrulanmalıdır. Oyun istemcisinin ağ akışında değişiklik yoktur.


## 33. Canlı loot akışı: sandık açma ve eşya alma paketleri yakalandı

Kaynak: `data/ko_native_packets.jsonl`; kayıtlar `decoded_packets[]` içinden okunmuştur. Opcode alanı bu JSONL şemasında üst seviyede değil, her decoded packet içindedir.

### Yakalanan paketler

| Zaman | Yön | Opcode | Uzunluk | Doğrulanan anlam |
|---|---|---:|---:|---|
| 2026-12-15 13:37:04.547 | GELEN | 35 / `0x23` | 7 | WIZ_ITEM_DROP |
| 2026-12-15 13:37:06.813 | GIDEN | 36 / `0x24` | 5 | WIZ_BUNDLE_OPEN_REQ |
| 2026-12-15 13:37:06.930 | GELEN | 36 / `0x24` | 42 | WIZ_BUNDLE_OPEN yanıtı |
| 2026-12-15 13:37:07.780 | GIDEN | 38 / `0x26` | 9 | WIZ_ITEM_GET isteği |
| 2026-12-15 13:37:07.929 | GELEN | 38 / `0x26` | 17 | WIZ_ITEM_GET sonucu, result=1 |
| 2026-12-15 15:11:27.976 | GELEN | 35 / `0x23` | 7 | WIZ_ITEM_DROP |
| 2026-12-15 15:11:30.707 | GIDEN | 36 / `0x24` | 5 | WIZ_BUNDLE_OPEN_REQ |
| 2026-12-15 15:11:30.807 | GELEN | 36 / `0x24` | 42 | WIZ_BUNDLE_OPEN yanıtı |
| 2026-12-15 15:11:31.574 | GIDEN | 38 / `0x26` | 9 | WIZ_ITEM_GET isteği |
| 2026-12-15 15:11:31.691 | GELEN | 38 / `0x26` | 17 | WIZ_ITEM_GET sonucu, result=1 |
| 2026-12-15 15:11:32.190 | GIDEN | 38 / `0x26` | 9 | İkinci WIZ_ITEM_GET isteği |
| 2026-12-15 15:11:32.340 | GELEN | 38 / `0x26` | 17 | WIZ_ITEM_GET sonucu, result=5 |

### Son 10.000 kayıt içindeki ilgili paket sayıları

- GELEN `0x23`: 5
- GIDEN `0x24`: 2
- GELEN `0x24`: 2
- GIDEN `0x26`: 3
- GELEN `0x26`: 3

### Sonuç ve sınırlar

- Loot drop → bundle open request → bundle contents → item get request → item get result akışı canlı kayıtta doğrulandı.
- Gelen `0x26` yanıtlarında result 1 ve result 5 gözlendi.
- Result 3/4 (başka oyuncunun alması / parti loot bildirimi) henüz yakalanmadı; `text2()` biçimi kaynak kodundan biliniyor, fakat canlı paketle doğrulanmış değil.
- İkinci result 5 satırında raporlanan uzunluk ile ekranda görünen hex karakterlerinin bayt sayısı ayrıca ham JSON/Base64 üzerinden teyit edilmelidir; bu nedenle o paketin alan değerleri burada yorumlanmamıştır.
- Bu inceleme yalnızca mevcut telemetri kayıtlarını okur. Oyun istemcisinin paket üretimi, şifreleme, sıra numarası, çerçeveleme veya gönderim yolu değiştirilmemiştir. Otomatik loot/komut gönderimi eklenmemiştir.


## 34. WIZ_ITEM_GET canlı yanıtlarının ham Base64 ile bayt doğrulaması

Kullanıcının sağladığı ham JSON kayıtlarında `payload_base64`, `length` ve `hex` karşılaştırıldı. Üç gelen `0x26` yanıtının da Base64 çözümü 17 bayt uzunluğundadır; `decoded_packets.length=17` ile uyumludur. Önceki bölümde ikinci result 5 paketinin hex uzunluğuyla ilgili şüphe, tablo görünümündeki kısaltmadan kaynaklanmıştır; gerçek kayıtta 17 bayt vardır.

### Gelen result 1 örneği

Hex:
`26 01 ff 00 e9 a4 35 e7 01 1a 0c 01 00 19 95 1a 00`

Alanlar (offset, sıfır tabanlı):
- 0: opcode `0x26`
- 1: result `1`
- 2: slot `0xFF`
- 3–6: item_id, little-endian u32 = `0x35A4E900`
- 7–8: amount, little-endian i16 = 487
- 9–12: total_gold, little-endian u32 = 68634
- 13–16: box, little-endian u32 = `0x001A9519`

### Gelen result 5 örneği

Hex:
`26 01 05 a0 cd 3d 36 01 00 3b 0d 01 00 c7 61 1c 00`

Alanlar:
- 0: opcode `0x26`
- 1: result `1` (bu örneğin ikinci byte'ı `01`); bu nedenle bu satır result 5 değildir.
- 2: slot `0x05`
- 3–6: item_id = `0x363DCDA0`
- 7–8: amount = 1
- 9–12: total_gold = 68923
- 13–16: box = `0x001C61C7`

**Düzeltme:** Önceki özetlerde bu son paketin result=5 olduğu belirtilmişti; ham hex bunu desteklemiyor. Result byte'ı offset 1'de `01`, offset 2'deki `05` ise slot alanıdır. Kaynak `_recv_item_get()` result 1/2/5 dallarında result byte'ından sonra slot byte'ı okur. Dolayısıyla bu paket de result 1 dalına girer. Üç gelen yanıtın tamamı result 1'dir; canlı result 5 henüz gözlenmemiştir.

### Sonuç

- Giden `0x26` isteği: 9 bayt; bundle u32 + item_id u32, opcode hariç.
- Gelen `0x26` yanıtı: burada yakalanan örneklerde 17 bayt; result 1 dalı alan düzeni kaynak koduyla offset offset eşleşmektedir.
- Gerçek result 3/4 ve result 5 yanıtları henüz canlı kayıtta doğrulanmamıştır.
- Önceki bölüm 33'te result 5 diye etiketlenen son örnek, result 1 olarak düzeltilmiştir. Oyun istemcisi veya Tracker kodu değiştirilmemiştir.


## 35. KO_Tracker result 3/4 taker adı ayrıştırıcısı eklendi

GitHub `main` dalındaki `KO_Tracker.py` güncellendi.

- `decode_ko_text(raw)` yardımcı fonksiyonu, `net/ko_text.gd` içindeki 256 baytlık karakter eşlemesini Python tarafında uygular: `_HIGH_CONTROL`, Türkçe özel bayt eşlemeleri ve CR → U+2003 davranışı.
- Gelen `WIZ_ITEM_GET` result 3/4 ayrıştırıcısı artık kaynak kodundaki sırayı izler: item_id (u32), text2 uzunluğu (u16), KoText baytları, box (u32).
- Alanlar `item_id`, `taker_name` ve `bundle_id` olarak event'e eklenir.
- Kısa/eksik gövdelerde alanlar okunmadan dal sonlandırılır.
- Bu değişiklik yalnızca analiz/telemetri ayrıştırıcısındadır; Godot projesi, ağ gönderim yolu ve otomatik loot davranışı değiştirilmemiştir.

Commit: `18dcee17a53d5a9e24a11015c1d061dc3cd628b6`.

### Doğrulama durumu

Canlı result 3/4 paketi henüz elde olmadığı için ayrıştırıcı henüz gerçek result 3/4 verisiyle doğrulanmış değildir. Kullanıcı tarafında Python derleme kontrolü ve sonraki uygun canlı kayıtla doğrulama yapılmalıdır.


## 36. Yeni canlı oturumda bundle contents ve iki item-get sonucu doğrulandı

Kullanıcının 2026-12-15 tarihli yeni native oturum çıktısında aynı bundle için şu event'ler KO_Tracker tarafından ayrıştırıldı:

### Sandık içeriği

- Event: `bundle_contents`
- Bundle ID: `1868874`
- Result: `0`
- Slot 0: item ID `900000000`, amount `373`
- Slot 1: item ID `140210048`, amount `1`

### Eşya alma sonuçları

| Result | Slot | Item ID | Amount | Total gold | Bundle ID |
|---:|---:|---:|---:|---:|---:|
| 1 | 255 | 900000000 | 373 | 69296 | 1868874 |
| 1 | 6 | 140210048 | 1 | 69296 | 1868874 |

Her iki sonuç da aynı bundle ID ile eşleşiyor ve item ID/miktar değerleri sandık içeriğindeki iki slotla birebir örtüşüyor. Bu canlı örnek, Tracker'ın bundle içeriğini ve aynı sandıktan gelen birden fazla result=1 item-get cevabını doğru event alanlarına ayırdığını doğrular.

`slot=255` ilk cevapta altın item'ına ait alan olarak kaydedilmiştir; bunu normal envanter yuvası olarak yorumlamıyoruz. İkinci cevapta normal eşya için slot 6 raporlanmıştır. `total_gold=69296` her iki yanıtta aynıdır.

### Doğrulama sınırı

Bu kayıt result=1 ayrıştırmasını ve bundle/slot/item/miktar eşleşmesini canlı olarak doğrular. Result 3/4 taker-name ayrıştırıcısı için hâlâ gerçek result 3 veya 4 paketi görülmüş değildir; bu yeni kayıt o dalı doğrulamaz. Result 5 de bu örnekte gözlenmemiştir.

Bu testte oyun işlemleri kullanıcı tarafından native istemcide normal şekilde yapılmıştır. Tracker yalnızca telemetriyi okumuştur; oyun paketi üretimi/gönderimi, oturum, şifreleme, sıra numarası, frame/TCP yolu ve otomatik loot davranışı değiştirilmemiştir.


## 37. Native istemcide mevcut otomatik ganimet akışı bulundu

Kullanıcının 2026-12-15 tarihli yerel kaynak çıktıları, yeni otomasyon kodu eklemeden kullanılabilecek mevcut bir masaüstü loot-test akışını doğruladı.

### Etkinleştirme kapısı

- `scenes/ingame/ingame.gd:1081-1082`: komut satırındaki `--loot` argümanı `_loot_test = Platform.allows_automation_flags()` atamasını yapıyor.
- `autoload/platform.gd:159-160`: `allows_automation_flags()` yalnızca `not is_web()` döndürüyor. Bu nedenle bayrak native masaüstü istemcisinde kullanılabilir; web istemcisinde etkinleşmez.

### Kaynakta doğrulanan otomasyon zinciri

1. `_recv_item_bundle_drop()` ganimet bundle bilgisini NPC/corpse kaydına işler; `_loot_test` açıksa `send_bundle_open(id)` çağırır (`ingame.gd:20464-20465`).
2. `send_bundle_open()` öncesinde `_dropped_item_window.await_answer()` çağrılır (`ingame.gd:20522-20525`); böylece yeni sandık cevabı beklenir.
3. `_recv_bundle_open()` başarılı içerik cevabında pencereyi açar ve `CLIENT_TAKE_WAIT_SECONDS` zamanlayıcısından sonra `_loot_test_take()` fonksiyonunu başlatır (`ingame.gd:20535-20565`).
4. `world/loot_box_rules.gd:25-27` içinde `TAKE_AFTER_OPEN_SECONDS=0.15` ve `CLIENT_TAKE_WAIT_SECONDS=0.20` tanımlıdır.
5. `_loot_test_take()` altı pencere yuvasını dolaşır; item ID'si pozitif olan her yuva için `_dropped_item_window.request(index)` çağırır (`ingame.gd:20570-20580`).
6. `ui/dropped_item_window.gd:204-213` request öncesinde yuva sınırını, daha önce istenip istenmediğini, `may_request()` zaman/cevap koşulunu ve item ID'sini denetler; sonra `_requested[index]` işaretleyip `item_requested` sinyalini yayar.
7. `ingame.gd:2054` bu sinyali mevcut `send_item_get` fonksiyonuna bağlar. `send_item_get()` mevcut `PacketWriter(Op.WIZ_ITEM_GET)` ve `Net.send(writer)` yolunu kullanır.

### Sonuç ve sınırlar

- Kaynak kodda tüm dolu sandık yuvalarını otomatik istemek üzere yazılmış mevcut `--loot` akışı bulunmuştur. Her bir `request(index)` çağrısı ayrı yuva için item isteği sinyali üretir; boş yuvalar atlanır.
- `request()` kendi başına `answered` değerini false yapmaz. `await_answer()` yeni sandık açma isteğinin öncesinde çağrılır; sandık cevabı `open()` ile geldiğinde `answered=true` olur. Bu nedenle otomasyon döngüsü aynı açılmış sandığın dolu yuvalarını tarayabilir.
- `_recv_item_get()` sonuçları istemcinin normal pencere/enventar kurallarına göre işler. Envanter doluluğu, sunucu retleri ve parti/başka oyuncu sonuçları oyunun mevcut davranışına bırakılır.
- Bu bulgu kaynak kodunun mevcut otomasyon akışını doğrular; `--loot` ile yeni bir canlı otomasyon testi bu rapor güncellemesi sırasında yapılmamıştır.
- Bu aşamada Godot veya KO_Tracker çalışma kodunda değişiklik yapılmadı. Tracker oyun paketi üretmez/göndermez. Oyun paket oluşturma, `Net.send()`, şifreleme, sıra/CRC, frame, TCP ve oturum sahipliği mevcut native istemcide kalır.

### Çalıştırma

Native istemciyi `--loot` argümanıyla başlatmak, mevcut otomasyon bayrağını etkinleştirmek için yeterlidir. Önce KO_Tracker başlatılır; ardından Godot istemcisi `--loot` ile açılır ve normal şekilde giriş yapılır. Canlı doğrulama yapılana kadar bu özellik test edilmiş/başarılı olarak değil, kaynak kodunda mevcut ve etkinleştirilebilir olarak değerlendirilmelidir.


## 38. Native otomatik loot etkinleştirildi; istemci mesafe sınırı 100 birime çıkarıldı

Kullanıcı 2026-12-15 tarihinde native istemciyi `-- --loot` biçiminde başlatarak otomatik loot akışının kısmen çalıştığını doğruladı. Bu, önceki bölümdeki `OS.get_cmdline_user_args()` bulgusuyla uyumludur: `--loot` Godot motor argümanlarından sonra, `--` ayırıcısından sonra verilmelidir.

### Mesafe kontrolünün kaynak bulgusu

Kullanıcının `world/loot_box_rules.gd` dosyasından aldığı tam içerik şu istemci kontrolünü doğruladı:

- Başlangıç değeri: `const PICKUP_RANGE: = 20.0`
- `client_may_open_at(dx, dz)`, `dx * dx + dz * dz <= PICKUP_RANGE * PICKUP_RANGE` koşulunu kullanır.
- Dolayısıyla kontrol X/Z düzleminde Öklid mesafesi uygular; dikey koordinat bu kontrolde yer almaz.
- `send_bundle_open()` bu kontrol başarısızsa sandık açma isteğini göndermeden döner.

### Yerel değişiklik

Kullanıcı onayıyla yalnızca `world/loot_box_rules.gd` içindeki sabit 20.0'dan 100.0'a çıkarıldı. Kullanıcı PowerShell çıktısıyla son değeri doğruladı:

```gdscript
const PICKUP_RANGE: = 100.0
```

Önceki dosya yedeği:
`world/loot_box_rules.gd.backup_range_20_20261215_153439`

### Doğrulama sınırı

- 100.0 değeri yerel dosyada doğrulanmıştır; bu rapor güncellemesi anında 50–100 birim mesafeden canlı test sonucu henüz alınmamıştır.
- Bu değişiklik yalnızca istemcinin sandık açma isteği öncesi yerel mesafe filtresini genişletir. Sunucunun kendi mesafe/erişim kontrolünü değiştirmez veya atlatmaz; sunucu isteği reddedebilir.
- Oyun paketleri hâlâ native Godot istemcisinin mevcut `send_bundle_open()`, `Net.send()` ve normal bağlantı yolu üzerinden oluşturulup gönderilir. KO_Tracker tarafından paket üretilmez veya gönderilmez.


## 39. Native telemetri uçtan uca Python alıcısına ulaşıyor; KOF durum modeliyle farklar çıkarıldı (2026-12-16)

Bu bölüm GitHub `main` dalındaki güncel `net.gd`, `tracker_bridge.gd`, `KO_Tracker.py` ve `ingame.gd` kaynakları birlikte okunarak eklendi. KOF karşılaştırması için `qiufeihai/kof` deposundaki `Client.cs`, `Processor.cs` ve `Storage.cs` incelendi.

### 39.1 Native telemetri gönderim ve alım zinciri kaynakta tamamlandı

1. `net.gd:201-219`: `Net._dispatch(payload)` boş olmayan oyun payload'ında opcode'u okur. Sıkıştırma/grup taşıyıcıları ve version-check dışındaki payload'lar `TrackerBridge.observe_payload("GELEN", payload.duplicate())` ile kaydedilir; ardından normal `packet.emit(opcode, reader)` akışı sürer.
2. `net.gd:223-246`: LZF açılmış veri ve batch alt paketleri yeniden `_dispatch()` üzerinden geçtiğinden, gözlem mantıksal alt paketleri de ayrı kayıt olarak görür.
3. `net.gd` içindeki `send(writer)`: giden payload kopyası `observe_payload("GIDEN", writer.data.duplicate())` ile kaydedilir; hemen ardından orijinal `_conn.send_payload(writer.data)` çağrılır. Telemetri oyun payload'ını değiştirmez.
4. `tracker_bridge.gd:65-96`: yön, Base64 payload ve zaman damgası sınırlı kuyruğa alınır. `tracker_bridge.gd:281-307`: en çok 32 kayıtlık `type=native_telemetry` batch'i mevcut `POST /bridge` adresine gönderilir.
5. `KO_Tracker.py:2247-2279`: `POST /bridge` JSON dict olarak alınır ve `message_received.emit(message)` çağrılır. `KO_Tracker.py:2477-2478`: bu sinyal `handle_bridge_message` fonksiyonuna bağlanmıştır.
6. `KO_Tracker.py:3543-3564`: `native_telemetry` ayrı erken dalda ele alınır; her kayıt `add_native_telemetry_record()` fonksiyonuna gönderilir.
7. `KO_Tracker.py:2804-2857`: Base64 doğrulanır, `LiveAnalyzer.process_native_payload(payload, direction)` çağrılır, sonuç native gösterime ve paket tablosuna yazılır.

**Sonuç:** Kodda Godot → HTTP 8766 `/bridge` → Qt sinyali → native telemetry handler → `process_native_payload` zinciri mevcuttur. Bu, kaynak bağlantısının tamamlandığını kanıtlar; bu rapor güncellemesinde canlı oturumdan yeni bir uçtan uca test yapılmadı. Dolayısıyla çalışan bağlantı/port ve canlı paket akışı ayrıca runtime testiyle doğrulanmalıdır.

### 39.2 Myko istemcisi zaten KOF'un hedef taramasında ihtiyaç duyduğu dünya verisini tutuyor

Myko Godot tarafında KOF'un Windows proses belleğinden çıkardığı veriler zaten oyun protokolüyle güncellenen yerel kayıtlarda bulunuyor:

| KOF tarafındaki veri/iş | Myko kaynak karşılığı | Durum |
|---|---|---|
| NPC listesi | `ingame.gd:20957-20965` `_recv_npc_in_list()`; `21057-21064` `_npc_in()`; `npcs[id]` | Mevcut |
| Oyuncu listesi | `ingame.gd:20946-20954` `_recv_user_in_list()`; `20982-20996` `_user_in()`; `users[id]` | Mevcut |
| NPC/oyuncu giriş-çıkış | `_recv_npc_in_out()`, `_recv_user_in_out()`, `_npc_out()`, `_user_out()` | Mevcut |
| Hareket/konum güncellemesi | `_recv_move()`, `_recv_npc_move()`, `_apply_remote_move()` | Mevcut |
| Ölüm/geçersiz hedef | `_recv_dead()`, `_character_dying()`, `_is_avatar_dead()`, `_unseen()` | Mevcut |
| Hedef HP | `_recv_target_hp()`: hem seçili hedef HP alanlarını hem ilgili `npcs/users` kaydını günceller | Mevcut |
| En yakın uygun hedef seçimi | `tracker_scan_target("pve"/"pvp")` ve Tracker otomasyon tick'i | Mevcut |
| Bağımsız hedef/eylem döngüsü | Godot `_process()` içindeki Tracker otomasyon tick'i | Mevcut; KOF worker thread ile birebir aynı zamanlama değildir |

Bu nedenle hedef seçimi için Python'a her NPC/oyuncu paketini yeniden ayrıştırıp ikinci bir dünya modeli kurmak gerekmiyor. Gerçek hedef durumu ve geçerlilik kararı Godot'un `npcs`, `users`, `target_id`, ölüm/görünürlük ve mesafe fonksiyonlarında zaten var. Python native analyzer mevcut durumda bu oyun içi sözlükleri yönetmiyor.

### 39.3 Python native analyzer'ın şu anki kapsama alanı ve eksikleri

`LiveAnalyzer.process_native_payload()` (`KO_Tracker.py:935-965`) her çözümlenmiş logical payload'ı `_dispatch()`'e yollar. Görülen ayrıştırma dalları:

- Opcode 43: public key / key bytes.
- 66 ve 68: sıkıştırma ve paket grubu alt paketlerini recursive ayrıştırma.
- 14: MYINFO karakter bilgisi.
- 0x23, 0x24, 0x26: loot drop, bundle açma/içerik ve item-get istek/sonuçları.
- 34: hedef HP ve Python `TargetTracker` / `GameState` güncellemesi.
- 74: gold.
- 6: yalnızca kendi karakterine ait hareket konumu.
- 49: magic-process olayı.

**Henüz KOF benzeri tam dünya/hedef modeli değildir.** Python analyzer'da NPC ve oyuncu giriş listelerini, in/out olaylarını, NPC/oyuncu hareketlerini, ölüm/regen durumlarını ve nation/hostility/party bilgilerini bir araya getirip canlı hedef listesi oluşturan tam bir model bu incelemede bulunmadı. Ayrıca opcode 34 HP verisi Python'da `TargetTracker`'ı günceller; ancak Myko oyun içindeki `npcs/users` kayıtları zaten ayrı ve otoritatif durum kaynağıdır.

### 39.4 KOF ile gerçek mimari farkı ve uygulanacak doğru eşleme

KOF `Client.cs:29-47` ve `55-90` ayrı worker thread'leri başlatır: receive/send, karakter, attack ve `TargetAndActionEvent`. KOF `Processor.cs:2908-2947` bellekten entity listelerini tarar; `SearchMob()` ve `SearchPlayer()` ayrı listeleri toplar. `Storage.cs:11-41` istemci, kontrol, skill, loot ve target koleksiyonlarını tutar.

Myko'da KOF'un bellek tarama katmanını kopyalamak yerine eşleme şöyledir:

- KOF `SearchMob/SearchPlayer` → Myko `npcs/users` ve mevcut `tracker_scan_target()`.
- KOF target retention/validation → Myko `target_id`, `_tracker_is_valid_pve_target()`, `_is_avatar_dead()`, `_unseen()`, `_is_hostile_id()`.
- KOF target/action worker → Myko frame başına çalışan `_tick_tracker_automation()`.
- KOF attack worker → Myko `_attack_or_approach()`, `_start_auto_attack()`, `_update_combat()` ve mevcut skill doğrulama/queue akışı.
- KOF packet processor/state → Myko'nun zaten çalışan `_on_packet()` ve `_recv_*` oyun state işleyicileri; Python analyzer ise ek gözlem/raporlama katmanı.

**Mimari karar:** Hedef seçimi ve savaş kararının sahibi Godot oyun durumu olarak kalmalı. Python'a her frame hedef listesi taşımak veya Python analyzer içinde ikinci bir rakip dünya modeli tutmak gereksiz ve tutarsızlık riski yaratır. Python native telemetry; paket geçmişi, loot, gold, HP/damage ve raporlama için yararlıdır. KOF benzeri canlı hedef seçimi için Myko'nun mevcut oyun içi state'i doğrudan kullanılmalıdır.

### 39.5 Kaynakta görülen bakım notları

- `tracker_bridge.gd:3` üst yorumunda “yalnızca bridge_ping” yazıyor; gerçek kod `automation_settings` ve `target_scan` komutlarını da destekliyor. Yorum güncel değil.
- `KO_Tracker.py:3544` handler docstring'i hâlâ Tampermonkey köprüsünden söz ediyor; native telemetry dalı artık mevcut.
- `tracker_bridge.gd:16` içindeki `COMMAND_POLL_INTERVAL=1.0`, yalnızca Tracker'dan gelen kontrol komutlarının polling aralığıdır; Godot hedef otomasyon tick'i değildir.
- Bu bölümde çalışma kodu değiştirilmedi; yalnızca doğrulanmış kaynak akışı ve mimari eşleme raporlandı.


## 40. KOF tarzı PvP hedef otomasyonu eklendi (2026-12-16)

Kullanıcının daha önce onayladığı KOF benzeri PvP davranışını, var olan salt-okunur PvP taraması ve Godot oyun fonksiyonlarını kullanarak otomasyon ayarına bağladım.

### Kod değişiklikleri

GitHub `main` dalında üç dosya güncellendi:

- `KO_Tracker.py` — Otomatik savaş kartına PvE/PvP mod seçicisi eklendi. Mod değişikliği de `automation_settings` komutu gönderir. Payload artık `enabled`, `stay_in_place`, `mode` alanlarını taşır. Komut sonucu durum metninde gerçek mod gösterilir.
- `tracker_bridge.gd` — `mode` alanını okur, yalnızca `pve` / `pvp` değerlerini kabul eder; geçersiz değer PvE'ye normalize edilir ve üç parametre Godot'a aktarılır.
- `ingame.gd` — `_tracker_auto_mode` eklendi. `tracker_set_automation(enabled, stay_in_place, mode)` modu saklar. Otomasyon tick'i artık seçili moda göre hedef doğrular ve yeniden tarar.

### PvP hedef kuralları

- PvE modunda yalnızca `npcs` tablosu kullanılır.
- PvP modunda yalnızca `users` tablosu kullanılır.
- Her iki modda da pozisyonu olmayan, ölü veya görünmeyen hedefler elenir.
- PvP modunda kendi partindeki oyuncular elenir.
- Her iki modda da `_is_hostile_id()` ilişki/hostility kontrolü uygulanır.
- Mevcut hedef geçerliyse korunur; geçersizse yalnızca seçili modda yeniden tarama yapılır. PvP açıkken NPC/PvE fallback yoktur.
- Hedef seçimi, yüz çevirme, yaklaşma ve saldırı Godot'un mevcut `_target_select()`, `_face_selected()`, `_attack_or_approach()`, `_start_auto_attack()` fonksiyonlarını kullanır. Python doğrudan oyun paketi üretmez.

### Commitler

- `KO_Tracker.py`: `4f4f33221ebca4df0fede65790903da8aed6ed9a`
- `ingame.gd`: `869559fd53e39534258be44472791aaea05d71d2`
- `tracker_bridge.gd`: `26ccd2c66d7a8f87f7b9e05b193d2fcd9cb0fad6`

### Doğrulama sınırı

GitHub'dan güncel dosyalar yeniden çekilerek UI → bridge → Godot parametre aktarımı ve PvP/PvE hedef doğrulama dalları metin düzeyinde kontrol edildi. Bu işlem sırasında Godot parser/oyun runtime testi veya canlı PvP testi çalıştırılmadı. Yerel dosyalara dokunulmadı. Bu nedenle özellik kaynakta uygulanmış durumdadır; canlı çalıştığı henüz doğrulanmış değildir.

### Kullanım

KO_Tracker > Otomasyon kartında PvE veya PvP modunu seç. Ardından otomatik hedef seçimi/saldırıyı etkinleştir. PvP modunda düşman oyuncu aranır; parti üyeleri ve dost oyuncular hedef alınmaz. `Yerinde kal` açıkken yaklaşma yapılmaz; menzilde değilse saldırı başlatılmaz.


## 41. KOF AutoLoot davranisinin native Godot istemci yoluna baglanmasi (2026-12-16)

KOF `Client.cs` icindeki `AutoLootEvent()` incelendi. Kaynakta ganimet listesi, 20 saniyelik kayit zaman asimi, ganimet dustukten sonra 2.5 saniyelik bekleme ve istemci hareket fonksiyonlariyla opsiyonel ganimete ilerleme bulunuyor. Myko tarafinda zaten Python `AutoLootManager`, loot olay kuyrugu ve `loot_action` komutlari vardi; ancak `tracker_bridge.gd` komut dagiticisi `loot_action` turunu tanimiyordu. Bu nedenle Python tarafinin olusturdugu otomatik loot komutu Godot oyun eylemine ulasamiyordu.

### Kod degisiklikleri

- `tracker_bridge.gd`: `loot_action` komutu artik `InGame.tracker_loot_action()` metoduna aktariliyor. Gecersiz payload, aktif olmayan InGame sahnesi ve desteklenmeyen eylemler reddediliyor.
- `ingame.gd`: yeni `tracker_loot_action()` metodu iki eylemi destekliyor:
  - `open_bundle`: mob kaydindaki bundle ID'nin komutla eslesmesini dogrular ve mevcut `send_bundle_open(mob_id)` fonksiyonunu cagirir.
  - `get_item`: aktif loot penceresinin bundle ID'sini, slot araligini ve slot item ID'sini dogrular; ardindan pencerenin kendi `request(slot)` metodunu cagirir.
- `KO_Tracker.py`: KOF davranisina uygun 2.5 saniyelik acma beklemesi ve 20 saniyelik dusmus ganimet kaydi zaman asimi eklendi.

### Guvenli mimari siniri

Tracker yeni paket olusturmuyor ve ham WebSocket / Net gonderimi yapmiyor. Loot eylemi Godot'un mevcut `send_bundle_open()`, loot penceresi ve `send_item_get()` baglantisina devrediliyor; dolayisiyla normal istemci paket yazari ve `Net.send()` yolu korunuyor. KOF'un Windows bellek taramasi veya `SendPacket()` mekanizmasi kopyalanmadi.

### Dogrulama siniri

GitHub kaynaklari uzerinde degisiklik ve metin seviyesi kontrol yapildi. Godot parser/runtime ve canli loot testi bu committe calistirilmadi. KOF'un opsiyonel `MoveToLoot` davranisi henuz aktarilmadi; Myko'da mob/loot konumuna hareketin oyun istemcisi tarafinda hangi mevcut fonksiyonla ve hangi hareket onceligiyle birlestirilecegi ayrica ele alinacak.


### 41.1 Loot komut dogrulamasi ve arayuz durum metni

- `tracker_loot_action("open_bundle")` artik istemcinin kendi `KoLootBoxRules.client_may_open_at()` erisim mesafesini eylemden once kontrol eder. Bundle ID ile mob kaydi eslesmiyorsa veya mesafe uygun degilse komut reddedilir.
- `tracker_bridge.gd` ust aciklamasi gercek komut kapsamiyla esitlendi.
- KO_Tracker durum metni artik eski adapter/socket offset ifadelerini gostermiyor; eylemin Godot istemci fonksiyonuna devredildigini bildiriyor.
- Bu ekler de kaynak seviyesinde kontrol edildi; canli loot sonucu veya Godot parser testi iddia edilmiyor.


## 42. Native AutoLoot olay akisi baglantisi duzeltildi (2026-12-16)

Canli testte kutunun acilmamasi uzerine native telemetry yolu tekrar incelendi. Kok neden KO_Tracker.py icindeki update_native_display() fonksiyonundaydi: native Godot paketlerinden cozumlenen loot olaylari yalnizca tabloya yaziliyor, AutoLootManager.process_events() ve dispatch_auto_loot_action() cagrilmiyordu. Eski tarayici analiz yolunda bu iki cagri bulunuyordu; native yol icin acikca devre disi birakilmisti.

### Duzeltme

- Native analiz sonucu artik events listesini ortak AutoLootManager.process_events() fonksiyonuna verir.
- Ardindan dispatch_auto_loot_action() cagrilir; boylece dusen bundle icin Python tarafinda eylem olusturulup mevcut tracker_server komut kuyruguna aktarilabilir.
- Native loot olaylari tabloda gosterilmeye devam eder.
- item_get_result basarili sonuc sayaci native yolda da guncellenir.
- Godot tarafindaki tracker_loot_action() ve send_bundle_open() degistirilmedi. Ham paket veya WebSocket gonderimi eklenmedi.

### Dogrulama siniri

GitHub main dalinda yalnizca KO_Tracker.py degistirildi. Python derleme kontrolu bu committen sonra henuz yapilmadi; canli oyun testi de bekleniyor. Onceki EXIT CODE 0 sonucu bu duzeltmeden onceki surume aittir.

Commit: cac131d2ff269345da34de51f747bcb364b210b7


## 42. Otomasyonda daha yakin hedefe gecis

- 16.12.2026: `ingame.gd` icindeki `_tick_tracker_automation()` hedef secimi duzeltildi.
- Onceki davranista secili hedef gecerli oldugu surece korunuyordu; bu nedenle daha yakin yeni bir NPC dogdugunda uzak hedef birakilmiyordu.
- Yeni davranista her Godot process dongusunde `tracker_scan_target()` ile secili moda uygun en yakin aday yeniden bulunur.
- Mevcut hedef gecersizse en yakin adaya gecilir. Mevcut hedef gecerliyken bulunan aday farkli ve daha yakin ise hedef degistirilir. Ayni hedef en yakin olmaya devam ediyorsa gereksiz hedef secimi yapilmaz.
- PvE/PvP uygunluk kurallari ve mevcut istemci hedef secim/saldiri fonksiyonlari korunmustur; ham paket gonderimi eklenmemistir.
- GitHub commit: `f2302e5fbd9f0dcacf990fc41691dccc775410f4`.
- Durum: kaynak degisikligi GitHub'a yazildi; Godot derlemesi ve oyun ici canli test henuz yapilmadi.
- Sinir: PvE taramasinin ust mesafe siniri halen `Settings.view_distance` (kaynakta 256-512 araliginda ayarlaniyor). Bu degisiklik daha yakin hedefe gecisi saglar; tek hedef uzaktaysa otomasyonun ne kadar uzaga gitmesine izin verilecegi ayri bir mesafe siniri karari gerektirir.


## 43. Tracker loot uzak mesafe istegi native paket yoluna baglandi (2026-12-16)

Kullanici, saldiri ve loot eylemlerinde Tracker'in karar vermesini; oyun paketlerinin ise Myko Godot istemcisinin mevcut paket yazari ve baglanti yolundan gonderilmesini onayladi.

### Uygulanan degisiklik

- `ingame.gd`: `send_bundle_open(id)` artik opsiyonel `tracker_ignore_client_range` parametresi aliyor. Varsayilan `false`; normal fare/oyuncu etkileşiminde mevcut yerel mesafe kontrolu korunuyor.
- `tracker_loot_action("open_bundle", ...)` yalnizca Tracker komutunda `send_bundle_open(mob_id, true)` cagiriyor. Boylece Tracker eyleminde yalnizca istemcinin yerel mesafe filtresi atlanip acma istegi normal `PacketWriter(Op.WIZ_BUNDLE_OPEN_REQ)` ve `Net.send(writer)` yoluyla gonderiliyor.
- Bundle kaydi/ID eslesmesi, oyun dunyasinda olma, loot penceresi ve gelen cevap eslestirmesi kontrolleri korunuyor.
- Ham WebSocket, bagimsiz socket, sifreleme/frame uretimi veya Tracker tarafinda dogrudan paket gonderimi eklenmedi. Sunucunun istegi kabul edecegi garanti edilmez; sonuc gelen normal oyun cevabiyla belirlenir.

### Saldiri paket yolu: kaynakta dogrulanan mevcut durum

- Hedef secimi ve otomasyon Godot tarafinda kalir.
- `_tick_tracker_automation()` hedefi secip mevcut `_attack_or_approach()` / `_start_auto_attack()` akisina devreder.
- Gercek normal saldiri paketi `_send_attack(distance)` icinde `PacketWriter(Op.WIZ_ATTACK)` ile olusturulur ve `Net.send(writer)` ile gonderilir.
- Skill kullanimi mevcut `_msg_send_magic_process()` dogrulama, cooldown, hedef ve cast/queue akisini kullanir; bu yolda da istemcinin kendi skill packet fonksiyonlari korunur.
- Dolayisiyla ilk asamada saldiri icin ikinci/ham bir paket protokolu yazilmadi. Mevcut istemci saldiri ve skill paket yolunu kullanmak, oturum ve oyun ici kontrolleri koruyan en kisa yoldur.

### Test durumu

GitHub `main` dalinda kaynak degisikligi yapildi. Bu committe Godot parser/derleme veya canli uzak mesafe loot testi calistirilmadi. Kullanici yerel dosyayi guncelleyip derledikten sonra once yakin, sonra istemci mesafe limitinin disinda bir kutuda deneme yapmali. Uzak kutu isteginin basarisi ancak sunucudan gelen `bundle_open` cevabiyla dogrulanir.


## 44. Tracker Arc Shot (207540) — yerel skill akışına bağlandı

- Tracker otomasyonuna sabit skill kimliği eklendi: `TRACKER_ARC_SHOT_SKILL_ID = 207540`.
- Geçerli Tracker hedefi için skill tablosu kaydı, hedef menzili, skill kilidi, bekleyen skill kuyruğu ve cooldown kontrol ediliyor.
- Kullanım, doğrudan paket üretmek yerine istemcinin mevcut `_msg_send_magic_process(target_id, skill_id, false)` girişinden yapılıyor. Bu akış kendi hedef türü/koşul kontrollerini ve normal `send_magic` / `Net.send` yolunu kullanıyor.
- Skill menzili dışındaysa Arc Shot çağrısı yapılmıyor; mevcut yaklaşma veya `Yerinde kal` davranışı devam ediyor.
- Skill hazır değilse normal Tracker hedef davranışı devam ediyor; başka bir skill kuyruğu veya aktif skill kilidi varken Arc Shot araya girmiyor.
- Bu commit kaynak kodu değişikliğidir; oyun içinde Arc Shot paketinin sunucu tarafından kabul edildiği henüz test edilmedi.

GitHub commit: `52c99f6d9a43c8e7906446b130eb2bfd28e09237`.

## 45. Skill paketi üretimi ve KoConnection gönderim çerçevesi kaynakta doğrulandı (2026-12-16)

Bu bölüm, kullanıcının yerel `ko1_original_clean` kaynak ağacından paylaştığı `ingame.gd`, `autoload/net.gd`, `net/connection.gd` ve arama çıktıları esas alınarak eklendi. Bu bölümde kaynak dosyalara değişiklik yapılmadı.

### 45.1 Skill oyun payload'ının oluşturulması

`scenes/ingame/ingame.gd:16710–16729` içindeki `send_magic(stage, skill_id, target, position, data, source)` fonksiyonunda:

1. `PacketWriter.new(Op.WIZ_MAGIC_PROCESS)` oluşturulur.
2. Sırasıyla `stage` için `u8`, `skill_id` için `u32`, kaynak karakter ID için `i16`, hedef ID için `i16` yazılır.
3. Ardından altı adet `i16` veri alanı yazılır.
4. `source < 0` ise kaynak ID olarak `my_id` kullanılır; aksi halde verilen `source` kullanılır.
5. `data` boşsa ve `target < 0` ise ilk üç veri alanı integer X/Y/Z konumudur; kalan üçü sıfırdır. `target >= 0` ise altı alanın tamamı sıfırdır.
6. Çağıran taraf altıdan az veri verirse eksik alanlar sıfırla tamamlanır.

Alan genişliklerinin toplamı: opcode 1 + stage 1 + skill ID 4 + source ID 2 + target ID 2 + altı adet data alanı 12 = **22 bayt ham oyun payload'ı**. Bu, GDScript alan düzeninden hesaplanan payload boyudur; ağda yakalanmış frame boyu olarak değerlendirilmemelidir.

Opcode tablosunda `Op.WIZ_MAGIC_PROCESS = 49 (0x31)`; stage sabitleri `MAGIC_CASTING=1`, `MAGIC_FLYING=2`, `MAGIC_EFFECTING=3` olarak tanımlıdır.

### 45.2 Skill isteğinin normal Net gönderim yoluna bağlanması

`autoload/net.gd:44–46`:

- `Net.send(writer)` önce `TrackerBridge.observe_payload("GIDEN", writer.data.duplicate())` çağırır.
- Ardından orijinal `writer.data` dizisini `_conn.send_payload(writer.data)` çağrısına verir.

**Kesin sonuç:** Tracker gözlemine verilen dizi bir kopyadır; gönderim için kullanılan veri orijinal `writer.data` dizisidir. Tracker gözlem çağrısı, bu kaynak satırlarında oyun payload'ını değiştirmez.

### 45.3 KoConnection.send_payload() içindeki dönüşüm ve dış frame

`net/connection.gd:216` ile başlayan `send_payload(payload)` fonksiyonunun kullanıcının paylaştığı tam gövdesine göre:

- Bağlantı açık değilse hata verilir ve fonksiyondan çıkılır.
- Başlangıçta `body = payload` atanır.
- `_crypt.enabled` true ise:
  - `_send_sequence` bir artırılır.
  - `payload.size() + 8` boyutunda `inner` dizisi hazırlanır.
  - İlk 4 bayta sıra numarası `u32` olarak yazılır.
  - Ham payload, `inner` dizisinin 4. indeksinden itibaren kopyalanır.
  - Sıra numarası + payload bölümünün CRC32 değeri, `inner` dizisinin son 4 baytına yazılır.
  - `body = _crypt.crypt(inner)` olur.
- `_crypt.enabled` false ise `body` ham payload olarak kalır.
- Her iki durumda da dış frame şu düzende kurulur: `HEADER_0`, `HEADER_1`, `body.size()` değerinin 2 baytlık uzunluğu, `body`, `TAIL_0`, `TAIL_1`.
- `bytes_out` ve `frames_out` sayaçları güncellenir; frame `_link.write(frame)` çağrısına verilir.

**Kesin sonuç:** 22 bayt, skill oyun payload'ının boyudur. Şifreleme etkinse iç sıra/CRC alanları ve şifreleme nedeniyle body boyu değişebilir; şifreleme kapalıysa body ham payload'dır. Dış frame başlık/uzunluk/kuyruk alanları her iki durumda da eklenir. Gerçek frame boyu için `body.size()` gerekir; burada sabit bir ağ frame boyu iddia edilmez.

### 45.4 Şifreleme anahtarının kurulmasına ilişkin görülen bağlantılar

Kullanıcının `net/connection.gd` arama çıktısında:

- `_crypt`, `JvCryption.new()` ile oluşturuluyor.
- Bağlantı hazırlık yolunda `_crypt.init_with_key(0)` çağrısı görülüyor.
- `enable_crypto(public_key)` fonksiyonu `_crypt.init_with_key(public_key)` çağırıyor ve `_send_sequence` değerini sıfırlıyor.
- Gönderim ve alım tarafında `_crypt.enabled` kontrol ediliyor.
- `net/jv_cryption.gd` içinde `crypt(data)` fonksiyonu mevcut; kullanıcı çıktısı yalnızca fonksiyonun başlangıcını gösterdiğinden algoritma ayrıntısı bu raporda tanımlanmıyor.

**Henüz doğrulanmayan:** `enable_crypto(public_key)` fonksiyonunun hangi sunucu paketi/oturum aşamasından çağrıldığı ve `public_key` değerinin kaynağı bu çıktıda gösterilmedi. Bu nedenle şifrelemenin skill isteği sırasında kesin olarak açık/kapalı olduğu söylenemez. Gerçek durum `_crypt.enabled` değerine bağlıdır.

### 45.5 Son taşıma katmanı hakkında görülenler

Kullanıcının arama çıktısı `net/connection.gd` içinde birden fazla `write` uygulaması olduğunu gösteriyor:

- Soyut temel link sınıfındaki `write(_bytes)` gövdesi `pass`.
- TCP peer uygulamasındaki `write(bytes)`, `_peer.put_data(bytes)` çağırıyor.
- `KoConnection.send_payload()` frame'i seçili link nesnesine `_link.write(frame)` ile veriyor.
- `net/resume_link.gd:202` içindeki `write(bytes)`, yalnızca `ATTACHED` veya `RESUMING` durumlarında ilerliyor; `_up_total` değerini offset olarak alıp byte'ları `_up` tamponuna ekliyor ve toplamı artırıyor.

**Henüz doğrulanmayan:** `KoResumeLink.write()` fonksiyonunun kalan satırları ve bağlantı türüne göre hangi alt taşıma yoluna ulaştığı bu arama çıktısında yok. Bu nedenle web/resume yolunun nihai soket aktarım adımı bu bölümde tamamlanmış sayılmıyor.

### 45.6 Kanıt sınırı ve takip edilecek tekil eksikler

- Ham skill payload alanları ve boyu kaynak fonksiyonla doğrulandı.
- `Net.send → KoConnection.send_payload → frame → _link.write` zinciri kaynak satırlarıyla doğrulandı.
- Şifreleme koşullu bir katmandır; anahtarın kurulma çağrısı ve skill gönderim anındaki `enabled` değeri henüz eşleştirilmedi.
- `JvCryption.crypt()` algoritmasının gövdesi henüz incelenmedi.
- `KoResumeLink.write()` devamı ve web/native link seçiminin tam aktarım sonu henüz incelenmedi.
- Bu rapor güncellemesi sırasında oyun çalıştırılmadı, canlı paket yakalanmadı ve kaynak kod değiştirilmedi.

**Sonraki kaynak inceleme noktaları:** `enable_crypto(` çağrılarının tümü; `net/jv_cryption.gd` içindeki `init_with_key()` ve `crypt()` gövdeleri; `net/resume_link.gd:202` sonrasındaki `write()` devamı.

