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