# KO_Tracker — Gelişim ve KOF Özellik Entegrasyon Raporu

**Tarih:** 2026-12-17  
**Depo:** https://github.com/desteklocus-hue/deneme3  
**İncelenen dal:** `main`  
**İncelenen HEAD:** `7e75371ea195e29d2bc8f73da4c1e73208c1a98e`  
**Bu raporun amacı:** Mevcut kaynakta gerçekten bulunanları, kısmi uygulamaları, eksikleri ve KOF'tan aktarılacak işleri tek yerde izlemek.

> Bu rapor kaynak incelemesine dayanır. Bu inceleme sırasında oyun çalıştırılmadı, Godot derlemesi veya canlı oyun testi yapılmadı. Kaynakta bulunması, özelliğin oyun içinde çalıştığının kanıtı değildir.

## 1. Mevcut depo yapısı ve başlangıç noktası

Depodaki masaüstü uygulamasının dosya adı `KO_Tracker.py`'dir; `tracker.py` adlı dosya bulunmuyor. Ana uygulama yaklaşık 4.096 satır ve tek Python dosyası içinde birleştirilmiş modüllerden oluşuyor.

HEAD ağacında görülen dosyalar:

- `KO_Tracker.py` — PySide6 masaüstü uygulaması, analiz, loot, sunucu/köprü ve arayüz.
- `tracker_bridge.gd` — Godot istemcisinden Tracker'a telemetri ve komut köprüsü.
- `net.gd` — oyun bağlantısının Net katmanı.
- `skill_rules.gd` — Godot oyun içi beceri kuralları.
- `character.gd`, `ingame.gd`, `platform.gd` — oyun istemcisi kaynakları.
- `TRACKER_BRIDGE_RAPORU.md` — önceki entegrasyon araştırması; bu raporun yerine geçmez.

**Önemli kaynak kontrolü:** `KO_Tracker.py`, `data/skills.json` dosyasını açmayı bekliyor. Ancak incelenen HEAD'in dosya ağacında `data/skills.json` veya başka bir `data/` dizini görünmüyor. Bu nedenle beceri veritabanının depoya dahil olduğu doğrulanamadı; temiz checkout'ta bu bağımlılık ayrıca kontrol edilmelidir.

## 2. Mevcut KO_Tracker özellikleri — kaynakta doğrulananlar

| Alan | Kaynakta bulunan | Durum |
|---|---|---|
| Paket yakalama/analiz | LZF açma, şifreleme yardımcı fonksiyonu, frame ayırma, MYINFO çözümleme, LiveAnalyzer, CaptureService | Kaynakta var; canlı doğrulama ayrı |
| Karakter/savaş takibi | CombatTracker, MovementTracker, GameState, TargetTracker | Temel veri modelleri var |
| Skill zamanlaması | SkillDatabase, SkillTiming; cast/cooldown ve skill type beklemeleri | Kod var; veri dosyası depoda görünmüyor |
| Loot | AutoLootManager; drop, bundle açma, içerik, item isteği/sonucu, kuyruk ve süre aşımı | Kod var; oyun içi tam otomasyon doğrulanmalı |
| Yerel köprü | HTTP 8766 ve WebSocket 8765; localhost bind; HTTP health/messages/commands/bridge | Kaynakta var |
| Köprü güvenliği | İzinli Host/Origin, isteğe bağlı KO_BRIDGE_TOKEN | Kaynakta var; varsayılan token boşsa token zorunlu değil |
| Godot telemetri | native payload, WebSocket gönderim/alım batch'leri, runtime probe | Godot köprü kodunda var |
| Godot komutları | bridge_ping, automation_settings, target_scan, skill_use, raw_packet, loot_action | Godot köprü kodunda var |
| Ham payload devri | Net.send_raw → aktif GAME bağlantısı kontrolü → KoConnection.send_payload | Kaynakta var; sunucu kabulü ve her opcode için işlevsel başarı kanıtlanmış değil |
| Otomatik savaş | PvE/PvP modu, otomatik hedef/saldırı, yerinde kal kontrolü | Temel UI/komut mevcut; kapsamı KOF seviyesinde değil |
| Hedef tarama | PvE en yakın NPC / PvP en yakın düşman modu | Temel komut ve UI mevcut |
| Manuel beceri | UI'da sabit 107515 beceri düğmesi | Dinamik skill seçici değil |
| Loot UI | loot olay tablosu ve otomatik loot aç/kapat | Geliştirilmeli |
| Arayüz | 4 sol menü sayfası: Genel Bakış, Paket İzleme, Karakter/Savaş, Otomasyon | KOF benzeri kapsamlı sekme/kategori düzeni değil |
| Kalıcı ayarlar/profiller | Bu HEAD incelemesinde kapsamlı KOF tarzı profil yönetimi doğrulanmadı | Eksik/araştırılacak |

### 2.1 Gönderim yoluna ilişkin önemli mimari bulgu

Godot `net.gd` içinde:

- Normal `send(writer)`, Tracker'a yalnızca payload kopyasını gözlem için verir; orijinal veriyi `_conn.send_payload(writer.data)` ile gönderir.
- `send_raw(payload)`, yalnızca boş olmayan ve 64 KB sınırındaki payload'ı; aktif GAME hedefi, bağlantı kuruluyor olmaması ve `KoConnection.Status.CONNECTED` koşulları sağlandığında `_conn.send_payload(payload)` yoluna verir.
- `tracker_bridge.gd`, `raw_packet` komutunda Base64 doğrulaması ve boyut sınırı uygular; ardından `Net.send_raw` çağırır.

Bu, Tracker'ın ayrı bir WebSocket/oyun soketi açmasından farklıdır: gönderim Godot'un mevcut bağlantı nesnesine devredilir. Bununla birlikte komutun `success` dönmesi, sunucunun oyun eylemini kabul ettiği anlamına gelmez; yalnızca istemci gönderim yoluna devri gösterir.

## 3. KOF özellik envanteri — Tracker'a aktarılacak kapsam

Aşağıdaki kapsam, daha önce incelenen `qiufeihai/kof` kaynak/UI envanterinden çıkarılmıştır. Her özellik ayrı ayrı Tracker'da eşleştirilip test edilmelidir.

### 3.1 Savaş ve hedef
- Otomatik saldırı
- Otomatik yaratık tarama ve oyuncu tarama
- Hedef listesi, filtreleme ve karşı ulus seçimi
- Otomatik hedef seçimi
- Hedef ölünceye kadar bekleme
- Saldırı mesafesi ve saldırı aralığı
- Menzilli saldırı
- Alan merkezi belirleme, merkeze dönme ve alan dışına çıkınca geri dönme
- Seçili merkez/alan içinde saldırı
- Saldırı skill listesi, zamanlı skill listesi ve skillbar

### 3.2 Loot ve envanter
- Otomatik loot ve loot'a hareket
- Toplanabilir item listesi
- Yalnızca listelenen veya satılabilir item'ları toplama
- Envanter dolunca satış
- Item fiyatı ve Noah filtresi
- Envanter item verilerini yükleme/filtreleme

### 3.3 Hayatta kalma ve karakter desteği
- HP/MP pot seçimi ve eşik değerleri
- Minor ve eşik kontrolü
- Transformation/TS
- Ölüm sonrası otomatik ayağa kalkma
- Priest self-buff/heal
- Parti Minor

### 3.4 Parti ve destek
- Parti üyesi listesi, yenileme ve temizleme
- Otomatik parti kabulü
- Parti buff'ları: AC, Mind, STR
- Parti heal ve Group Heal üye sayısı eşiği
- Cure Disease/Cure
- Parti HP eşikleri
- Lightning/Flame/Glacier resist
- Parti üyesini çekme ve üye izin listesi

### 3.5 Tamir, ikmal ve ekonomi
- Otomatik ekipman tamiri ve Magic Hammer
- Sundries tamiri
- HP/MP pot, ok, Wolf, TS Gem, Book, Master Stone gibi ikmal kalemleri
- Inn Hostess ikmali
- Otomatik satış ve Black Marketer işlemleri
- Upgrade/scroll işlemleri
- Envanter ve warehouse yönetimi

### 3.6 Mining ve Monster Stone
- Mining otomasyonu ve Golden Mattock
- Envanter dolunca exchange
- Mining gereksiz item temizliği
- Monster Stone otomasyonu

### 3.7 Hareket ve harita
- Koordinat yakalama ve koordinata gitme
- Rota oluşturma/başlatma/durdurma
- Minimap ve zone/map verileri
- Alan merkezine dönme
- Loot'a hareket

### 3.8 Çoklu istemci ve hesap
- Birden fazla hesap profili
- Birden fazla oyun istemcisini yönetme
- Otomatik giriş
- Karakterler arası takip
- Otomatik parti
- İstemci göster/gizle
- Platform profilleri (USKO, Steam, JPKO, CNKO)

### 3.9 Tanılama ve veri
- Paket günlüğü ve paket izleme
- Bağlantı/oyun süreci durumu
- Skill ve item veritabanı
- Minimap ve koordinat dönüştürme
- Hata ve tanılama kayıtları

## 4. Önceliklendirilmiş geliştirme planı

### P0 — Temel ve güvenilir entegrasyon
1. Tek kaynaklı skill/item veri katmanı kurmak; KOF skill ID ve metadata verilerini kaynak göstererek içeri almak.
2. Depoda eksik görünen `data/skills.json` bağımlılığını çözmek ve temiz kurulum kontrolü eklemek.
3. Köprü komutlarının şema/doğrulama, zaman aşımı, tekrar ve sonuç durumlarını tek standarda getirmek.
4. Otomasyon ayarlarını ve kullanıcı tercihlerini kalıcı saklamak.
5. Her özellik için “kaynakta var / köprüye bağlı / canlı test edildi” durumunu ayırmak.

### P1 — KOF tarzı arayüzün yeniden düzenlenmesi
1. Sol gezinme menüsü yerine/yanına KOF benzeri üst sekmeler ve alt kategori sayfaları.
2. Savaş, Skill, Loot, Pot/Minor, Parti, Tamir/İkmal, Mining, Rota, Hesaplar, Paket/Log sayfaları.
3. Kontrolleri işlev gruplarına ayırmak; mevcut boş “Hazırlanıyor” kartlarını gerçek durum ve ayarlara çevirmek.
4. Türkçe karakter/encoding bozulmalarını düzeltmek.
5. Her sayfada bağlantı durumu, etkin/pasif ve son işlem sonucunu göstermek.

### P2 — Oyun içi özelliklerin genişletilmesi
1. Hedef filtreleri, mesafe/aralık ve alan merkezi ayarları.
2. Dinamik skill listesi, skillbar, cooldown/cast ve hedef koşulları.
3. HP/MP pot, Minor ve dönüşüm kontrolleri.
4. Parti listesi ve destek becerileri.
5. Loot filtreleri, satış ve envanter doluluk kuralları.
6. Tamir/ikmal, mining, Monster Stone ve rota sistemleri.
7. Hesap/çoklu istemci özelliklerinin kapsam ve istemci yaşam döngüsü analizi.

### P3 — Test ve dağıtım
1. Python syntax/import kontrolü ve birim testleri.
2. Godot parser/import kontrolü.
3. Köprü bağlantı, komut timeout ve bağlantı kesilme testleri.
4. Her özellik için kontrollü oyun içi kabul testi.
5. Temiz kurulum ve eksik dosya testi.
6. Sürüm/commit bazlı değişiklik günlüğü.

## 5. Güvenlik ve kapsam sınırı

- Wallhack, SpeedHack, süreç belleğine yazma, süreç enjeksiyonu, uzaktan kod çalıştırma veya anti-cheat/protection atlatma işlevleri bu geliştirme kapsamına alınmayacaktır.
- Bunun dışındaki oyun özellikleri, istemcinin mevcut oyun mantığı ve normal bağlantı/oturum akışı korunarak değerlendirilecektir.
- Tracker köprüsü oyun bağlantısının sahibi olmamalı; oturum sayaçları, şifreleme, CRC, frame ve taşıma yönetimi Godot/KoConnection katmanında kalmalıdır.

## 6. Bu rapor güncellemesinde yapılanlar

- `deneme3` deposunun `main` dalı ve HEAD commit'i incelendi.
- Ana dosyanın `KO_Tracker.py` olduğu doğrulandı.
- Ana uygulamanın sınıf/fonksiyon envanteri çıkarıldı.
- Yerel HTTP/WebSocket köprüsü, komut kuyruğu ve güvenlik kontrolleri incelendi.
- `tracker_bridge.gd` komut türleri ve Godot tarafındaki komut devri incelendi.
- `net.gd` normal gönderim ve `send_raw` davranışı incelendi.
- SkillDatabase'in `data/skills.json` beklediği, fakat mevcut HEAD dosya ağacında bu dosyanın görünmediği kaydedildi.
- Mevcut özelliklerle KOF kapsamı arasında aktarım envanteri ve öncelik planı hazırlandı.

**Bu rapor güncellemesinde yapılmayanlar:** Uygulama kaynak kodu değiştirilmedi; KOF skill verileri henüz içeri aktarılmadı; yeni arayüz henüz uygulanmadı; oyun veya Godot çalıştırılmadı; canlı oyun testi yapılmadı.

## 7. Sonraki somut işler

1. KOF deposundan skill verilerinin ve ilgili metadata alanlarının kaynak dosyalarını doğrulayıp `data/skills.json` biçimine eşlemek.
2. `KO_Tracker.py` içindeki mevcut sayfaları ve komutları bozmadan KOF benzeri çok sekmeli UI taslağına geçirmek.
3. Öncelikli KOF özelliklerini mevcut Godot fonksiyonlarına bağlamak; eksik olanları net “henüz uygulanmadı” olarak bırakmak.
4. Her entegrasyon commit'inde bu raporun “Yapılanlar / Kalanlar / Test sonucu” bölümlerini güncellemek.

---
**Durum özeti:** Mevcut Tracker + Godot köprüsü ve temel otomasyon iskeleti kaynakta mevcut. KOF'un tüm özellikleri aktarılmış değil. Bu rapor, aktarım öncesi başlangıç envanteridir; tamamlanmış entegrasyon raporu değildir.


## 8. KOF skill verisi — kaynak şeması doğrulandı (2026-12-17)

KOF `master` deposunda beceri verisi ayrı bir JSON dosyası olarak görünmüyor. `KOF/Core/Database.cs` SQLite veritabanı `KOF.dat` oluşturuyor ve `Skill` tablosunu migration SQL dosyalarından dolduruyor. `KOF/Models/Skill.cs` alanları:

- `id`: yerel veritabanı satır kimliği (autoincrement)
- `realid`: oyun skill kimliği olarak kullanılan alan
- `type`, `name`, `job`
- `cooldown`, `mana`
- `item`, `itemcount`
- `point`, `tab`, `listed`

KOF `KOF/Migration/1.0.0.sql` içinde `skill` tablosuna eklenen kayıtlar görülüyor; örneğin Rogue becerilerinde `realid` alanına 5, 6, 600, 610, 615 gibi değerler yazılmış. Bu değerler Tracker'da bulunan 207540 gibi tam skill ID'leriyle aynı ID uzayında mı, yoksa KOF'un eski/özel dönüşüm kuralıyla mı kullanılıyor, henüz kanıtlanmadı.

**Karar:** KOF beceri verisini Tracker'a doğrudan kopyalamayacağız. Önce `realid` ile Myko istemcisinin `skill_id` alanının birebir eşleştiğini birkaç sınıf ve beceri üzerinde doğrulayacağız. Eşleşme doğrulanırsa KOF'un isim/job/cooldown/mana/item metadata'sı aktarılacak; eşleşmiyorsa açık bir ID eşleme katmanı kurulacak. Tracker'ın beklediği `data/skills.json` şemasıyla dönüşüm testi yapılacak.

**Kaynaklar:**
- KOF Database: https://github.com/qiufeihai/kof/blob/master/KOF/Core/Database.cs
- KOF Skill modeli: https://github.com/qiufeihai/kof/blob/master/KOF/Models/Skill.cs
- KOF ilk veri migration'ı: https://github.com/qiufeihai/kof/blob/master/KOF/Migration/1.0.0.sql

**Durum:** Kaynak şema ve örnek kayıtlar incelendi; skill verisi henüz Tracker'a aktarılmadı.


---

## 10. 2026-12-17 — KOF beceri ve parti destek entegrasyonu (dal: feature/kof-in-tracker-py-20261217)

### 10.1 Bu turda yapılan kaynak değişiklikleri

| Dosya | Değişiklik | Kanıt / kapsam |
|---|---|---|
| `KO_Tracker.py` | 182 KOF skill kaydı tek dosyanın içine gömüldü; KOF SkillBar SQLite kalıcılığı ve beceri eşleştirme eklendi | Harici `kof_skill_catalog.json` gerekmez |
| `KO_Tracker.py` | KOF beceri seçme/ekleme/silme ve manuel kullanım UI'si | Tracker tam beceri ID eşleşmesi tekil değilse otomatik seçim yapılmaz |
| `KO_Tracker.py` | Priest Party Heal / Group Heal / Cure Curse, Rogue Party Minor, Mage Summon Friend ve Lightning/Fire/Cold Resist için ayar ve karar döngüsü eklendi | Parti snapshot'ı geldikçe en fazla bir beceri isteği kuyruklanır |
| `KO_Tracker.py` | Parti üyesi izin listesi ve heal/group-heal eşikleri eklendi | Boş izin listesi tüm parti üyelerine izin verir |
| `KO_Tracker.py` | SkillDatabase veri dosyası yolu düzeltildi | Önce `data/skills.json`, yoksa depo kökündeki `skills.json` kullanılır |
| `ingame.gd` | `tracker_party_snapshot()` eklendi | Godot'un mevcut parti üye listesi, HP/MP, durum bayrakları ve avatar mesafesi salt-okunur aktarılır |
| `ingame.gd` | `tracker_use_skill()` yalnızca 107515 ile sınırlı olmaktan çıkarıldı | ID'nin `GameData.skill()` içinde bulunması ve hedefin kendin/parti/geçerli oyun hedefi olması gerekir; son doğrulama ve kullanım `_msg_send_magic_process` normal yolunda kalır |
| `tracker_bridge.gd` | `party_snapshot` komutu eklendi | Snapshot aktif InGame sahnesinden istenir; mevcut command_result hattıyla döner |

### 10.2 KOF davranışları için korunan kurallar

- Mage Lightning, Fire ve Cold Resist aynı üye başına tek ortak 305 saniyelik zamanlayıcıyı paylaşır; ayrı ayrı üç zamanlayıcı oluşturulmadı.
- Mage Summon Friend yalnızca self olmayan üye için; avatar/base yoksa veya mesafe 50'nin üzerindeyse denenir.
- Resist için üye self ise mesafe şartı uygulanmaz; diğer üyelerde avatar bulunmalı ve mesafe 30'un altında olmalıdır.
- Priest Group Heal için eşik HP yüzdesi ve minimum parti üyesi sayısı birlikte kontrol edilir.
- Priest Cure Curse yalnızca Godot snapshot'ında görülen `suffer_etc` işaretine bağlanmıştır.
- Rogue Party Minor için KOF'un class-id + `705` beceri ID oluşturma kuralı kullanılır; Tracker skill tablosunda Minor adına uyan kayıt yoksa istek üretilmez.
- Beceri istekleri ham paket üretmez. Komut, Godot'un normal skill doğrulama ve `_msg_send_magic_process` akışına devredilir.

### 10.3 Henüz tamamlandı diye işaretlenemeyecek noktalar

1. **Canlı oyun testi yapılmadı.** Komutun Godot kuyruğuna kabul edilmesi, becerinin animasyonla kullanıldığını veya sunucunun kabul ettiğini kanıtlamaz.
2. **Python derleme ve Godot parser/derleme testi bu ortamda çalıştırılamadı.** Yerel PowerShell/Python ve Godot ile doğrulama gerekir.
3. **Cure Disease:** Mevcut Godot parti snapshot'ı yalnızca `suffer_hp`, `suffer_etc`, `suffer_slow` alanlarını sağlıyor. KOF'un `MemberCure1` kodları bu kaynakta yok; `suffer_etc` değerini Cure Disease diye yorumlamak doğru olmayacağı için eklenmedi.
4. **Priest party buff'ları (AC/Mind/STR) ve buff süresi/eksiklik kontrolü:** Parti snapshot'ında bu buff'ların üye bazında aktiflik/süre bilgisi yok. Bu veri olmadan KOF davranışı doğru kopyalanamaz.
5. **KOF GetProperHeal otomatik seçimi:** Skill point / uygun heal seçimi henüz birebir taşınmadı; Heal becerisi UI'dan seçilebilir.
6. **Resist zamanlayıcısı:** Tracker şu an Godot'un komutu kuyruğa kabul etmesini esas alarak 305 saniyelik yerel zamanlayıcıyı başlatır. Gerçek cast başarısının ayrı bir Godot sonucu olarak raporlanması sonraki doğrulama adımıdır.
7. **Skill ID eşleştirmesi:** Ad + RealId son üç hanesi eşleşmesi tek aday üretmelidir. Birden fazla aday varsa otomatik seçim yapılmaz; her sınıfın kritik destek becerileri canlı karakterin GameData tablosuyla doğrulanmalıdır.
8. **KOF'un diğer büyük modülleri** (pot/TS/revive, tamir/ikmal/satış, rota/mining/Monster Stone, hedef filtreleri ve çoklu istemci) bu PR'da taşınmadı.

### 10.4 Dosya ve çalışma zamanı gereksinimleri

- Python uygulaması tek dosya olarak `KO_Tracker.py` kalır; yeni Python modülü eklenmedi.
- `kof_skill_catalog.json` oluşturulmaz; KOF katalog verisi kaynak dosyanın içindedir.
- `skills.json` mevcut depo kök dosyasıdır; yeni JSON dosyası değildir.
- `data/ko_tracker.sqlite3` ilk çalıştırmada uygulama tarafından oluşturulur; elle hazırlanmamalıdır.
- Parti otomasyonu varsayılan olarak kapalıdır; kullanıcı UI'dan açmadan snapshot polling başlamaz.

### 10.5 GitHub çalışma durumu

- Dal: `feature/kof-in-tracker-py-20261217`
- PR: https://github.com/desteklocus-hue/deneme3/pull/2
- PR taslak/açık durumdadır; ana dala birleştirilmemiştir.
- Bu turda yalnızca mevcut uygulama ve istemci entegrasyon dosyaları değiştirildi; yeni Python modülü eklenmedi.


### 10.6 Beceri eşleştirmesi için ek doğrulama

- `skills.json` depo kökünde bulunduğu için hem `SkillDatabase` hem de `LiveAnalyzer` yükleyicisine aynı geri dönüş yolu eklendi: önce `data/skills.json`, yoksa kök `skills.json`.
- KOF RealId son üç hane eşleşmesi tek başına yeterli değil; farklı sınıfların becerileri aynı adı ve RealId son ekini paylaşabiliyor. Eşleştirme artık canlı karakterin `class` ID önekiyle daraltılır.
- Sınıf öneki eşlemesi temel ve gelişmiş sınıf kodlarını kapsar: Warrior 101/105/106 ve 201/205/206; Rogue 102/107/108 ve 202/207/208; Mage 103/109/110 ve 203/209/210; Priest 104/111/112 ve 204/211/212. Gerçek seçim canlı karakterin MYINFO `class` alanından yapılır; başka sınıfın beceri ID'si kullanılmaz.
- Priest Heal/Group Heal ve Rogue Minor gibi bazı parti becerileri KOF 1.0.0 `skill` kataloğunda bulunmuyor; Tracker'ın mevcut `skills.json` beceri tablosundan sınıf öneki + normalize edilmiş ad ile çözülür.
- Statik eşleştirme kaynak kontrolüdür; oyun içi cast veya sunucu kabul testi değildir.


### 10.7 KOF katalog satır kimliği doğrulaması

- KOF `KOF/Models/Skill.cs` modelinde `Id` alanı `[PrimaryKey, AutoIncrement]` olarak tanımlı.
- `KOF/Migration/1.0.0.sql` içinde `skill` tablosuna `id` alanı belirtilmeden tam 182 INSERT kaydı bulunuyor.
- `1.0.1.sql` ve `1.0.2.sql` içinde ek `skill` INSERT'i yok. Bu nedenle 1.0.0 başlangıç kataloğunun sıra tabanlı 1–182 kimlikleri, bu migration sırası için doğrulanmıştır.
- Bu doğrulama yalnızca 1.0.0 seed kataloğundaki 182 satır içindir; daha sonraki KOF veri sürümlerinin eklediği beceriler bu gömülü kataloğa dahil değildir.


### 10.7 Köprü dayanıklılığı düzeltmesi

- Parti snapshot isteği için tek-uçuş kilidi eklendi. Önceki snapshot yanıtlanmadan yeni `party_snapshot` komutu kuyruğa eklenmez; böylece gecikmiş köprüde istek kuyruğunun saniyede birikmesi önlenir.
- Timeout mesajının `type` alanı `command_timeout`, `command_type` alanı ise zaman aşımına uğrayan asıl komuttur. Önceki kontrol yanlış alana baktığı için bekleyen beceri/cooldown temizliği çalışmıyordu; koşul `message["type"]` üzerinden düzeltildi.
- Bu düzeltme statik kaynak incelemesidir; bağlantı kopması ve gecikme senaryoları canlı test edilmedi.

### 10.8 Bağımsız HP/MP iksir otomasyonu

- Tracker otomasyon ekranına ayrı HP ve MP iksir anahtarları, eşik yüzdeleri ve iksir türü seçicileri eklendi.
- KOF `ProtectionEvent()` davranışına göre varsayılan eşikler HP %75 ve MP %25; kontrol aralığı 2 saniyedir.
- Otomatik seçim sırası KOF kaynağındaki gibi Quest iksiri, ardından standart iksir şeklindedir. Manuel seçimde standart, Ibex HP, Crisis MP, Premium HP/MP ve tekil standart iksir türleri sunulur.
- `tracker_bridge.gd` içine `survival_snapshot` ve `tracker_use_item` komutları eklendi.
- `ingame.gd` içinde `tracker_survival_snapshot()` HP/MP ve envanter miktarlarını salt-okunur döndürür. `tracker_use_item(item_id)` envanterdeki item'i bulur, `_usable_item_skill()` ile item `effect1` becerisini çözer ve mevcut `tracker_use_skill()` kuyruğuna verir.
- Ham paket üretilmez; Genie kullanılmaz; Minor/Party Minor koduna dokunulmadı.
- Ayrıntılı rapor: `reports/HP_MP_POTION_AUTOMATION_REPORT.md`.
- Kaynak değişiklikleri GitHub dalına yazıldı. Canlı oyun testi, Python syntax kontrolü ve Godot parser/derleme kontrolü henüz yapılmadı. Bridge kabul yanıtı sunucunun iksiri tükettiğini kanıtlamaz.

### 10.9 Arayüz sekmelerinin geri düzenlenmesi

- KOF aktarımı sırasında yanlışlıkla `main` tabanlı eski sol menülü arayüz kullanılmıştı; önceki sekmeli arayüzün bulunduğu `feature/kof-tracker-foundation-20261217` dalı tespit edildi.
- KOF aktarım dalında sol menü/`QStackedWidget` kaldırıldı; kategorili ana sekmeler ve alt sekmeler geri getirildi.
- Genel: Kontrol / Karakter / Survival.
- Saldırı: Saldırı / Beceriler.
- Party: Parti destek ayarları.
- Tedarik: Loot.
- Araçlar: Paket İzleme.
- Developer: manuel test ve geliştirici araçları.
- Önceden tek Otomasyon sayfasında iç içe duran KOF beceri çubuğu, parti desteği ve HP/MP iksir ayarları ayrı sayfalara taşındı. Boş "Hazırlanıyor" modül kartları kaldırıldı.
- Not: Eski foundation dalındaki Inventory, Movement, Clients ve Diagnostics alt sayfaları bu dalda henüz yeniden birleştirilmedi. Bunlar kaybolmuş gibi gösterilmeyecek; foundation dalındaki uygulamalarıyla ayrı birleştirme işi olarak tutuluyor.
- UI değişikliği kaynakta yapıldı; PySide6 çalıştırma/görsel doğrulama henüz yapılmadı.
