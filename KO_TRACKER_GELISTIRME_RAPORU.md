# KO_Tracker Geliştirme Raporu

**Tarih:** 17.12.2026  
**Depo:** https://github.com/desteklocus-hue/deneme3  
**İzlenen dal:** `main`  
**Ana uygulama:** `KO_Tracker.py`  
**Amaç:** KOF'taki işlevleri, Myko Retro'nun Godot istemcisinin normal oyun fonksiyonları ve mevcut oturum/gönderim akışı korunarak KO_Tracker'a taşımak; KOF benzeri, düzenli ve kullanılabilir bir arayüz oluşturmak.

> Bu rapor, GitHub'daki kaynakların incelenmesine dayanır. Kaynakta bulunması bir özelliğin canlı oyunda çalıştığını kanıtlamaz. Her özellik için kaynak, statik kontrol, parser/derleme ve canlı oyun testi ayrı ayrı kaydedilecektir.

---

## 1. Başlangıç noktası ve depo envanteri

İncelenen `main` dalındaki temel dosyalar:

| Dosya | Rol | İlk inceleme |
|---|---|---|
| `KO_Tracker.py` | PySide6 masaüstü uygulaması; analyzer, bridge server, otomasyon ve UI aynı dosyada | 4.096 satır; tek dosyalı uygulama |
| `tracker_bridge.gd` | Godot istemcisinden Tracker'a telemetri ve Tracker komutlarını Godot'a aktarma | Var |
| `ingame.gd` | Hedef seçimi, saldırı, skill ve loot gibi gerçek oyun fonksiyonları | Var |
| `net.gd` | İstemcinin normal paket gönderim giriş noktası | Var |
| `character.gd` | Karakter/animasyon davranışı | Var |
| `skill_rules.gd` | Skill kullanım ve animasyon kuralları | Var |
| `TRACKER_BRIDGE_RAPORU.md` | Önceki native bridge ve paket/loot araştırma günlüğü | Var; geçmiş bulguları içeriyor |
| `README.md` | Depo tanımı | Şu an yalnızca kısa başlık |

**Önemli dosya adı düzeltmesi:** Kullanıcının “tracker.py” diye işaret ettiği ana program depoda `KO_Tracker.py` adıyla bulunuyor.

**Eksik/teslim edilmemiş dosya:** `KO_Tracker.py`, `data/skills.json` dosyasını yüklemeyi bekliyor. İncelenen `main` dalının kök ağaç dökümünde `data/` klasörü ve bu JSON dosyası görünmüyor. Bu nedenle skill veritabanının temiz bir checkout'ta hazır olduğu henüz doğrulanmış değil.

---

## 2. Mevcut kodda bulunan işlevler

Durumlar:
- **Kaynakta var:** Kodda ilgili sınıf/fonksiyon veya UI bağlantısı görülüyor.
- **Kaynakta bağlı:** Bir bileşenden diğerine çağrı/komut aktarımı kaynakta mevcut.
- **Canlı test bekliyor:** Oyunda gerçek sonuç alındığı bu incelemede doğrulanmadı.

| Alan | Mevcut kapsam | Durum |
|---|---|---|
| Paket yakalama | Chrome CDP üzerinden WebSocket gözlemi; native Godot telemetri alıcısı | Kaynakta var; çalışma ortamı testi bekliyor |
| Paket çözümleme | Frame ayırma, şifreleme/çözme yardımcıları, payload ve opcode analizi | Kaynakta var; opcode kapsamı sınırlı |
| Karakter bilgisi | MYINFO; HP/MP/EXP/gold/konum/level | Kaynakta var |
| Savaş takibi | Magic process ve hasar olay geçmişi/özeti | Kaynakta var |
| Hedef takibi | Hedef ID ve HP değişimi | Kaynakta var |
| Hedef otomasyonu | PvE/PvP modu; yakın/geçerli hedef taraması ve Godot hedef fonksiyonlarına devir | Önceki raporda kaynak değişikliği kayıtlı; canlı test bekliyor |
| AutoLoot | Drop/bundle/item durum makinesi, kuyruk, timeout ve sonuç takibi | Kaynakta var |
| Native loot eylemi | Bridge üzerinden Godot'un bundle açma ve item alma fonksiyonlarına devir | Önceki raporda kaynak değişikliği kayıtlı; canlı test bekliyor |
| Skill otomasyonu | Arc Shot ID 207540 için istemcinin mevcut skill fonksiyonuna bağlanan akış | Önceki raporda kaynak değişikliği kayıtlı; canlı test bekliyor |
| Bridge | Yerel HTTP/WS sunucusu, komut kuyruğu, komut sonucu ve telemetri mesajları | Kaynakta var |
| UI | Genel Bakış, Paket İzleme, Karakter/Savaş, Otomasyon sayfaları | Kaynakta var; yeniden tasarım gerekli |

### 2.1 Mevcut UI sorunları

Kaynakta:
- Sol tarafta sabit genişlikli bir navigasyon ve dört sayfalı `QStackedWidget` bulunuyor.
- Metinlerde karakter kodlaması bozulmaları (mojibake) var: ör. “Genel BakÃ„Â±Ã…Å¸”.
- Savaş/karakter sayfası loot tablosu ve telemetri kartlarıyla aşırı yüklenmiş.
- Otomasyon kontrolleri ayrı, KOF benzeri fonksiyon grupları halinde düzenlenmiş tam bir kontrol merkezi değil.
- Skill seçimi ve skill listesi için gereken veri dosyasının depoda bulunması doğrulanmadı.

**UI kararı:** Dört genel sayfa görünümünü KOF'un işlev gruplarına göre sekmeli/kategorili bir kontrol merkezine dönüştür. Veri ve otomasyon mantığını UI kodundan ayır; mevcut çalışan bridge/analyzer davranışlarını koru. Arayüz metinlerini UTF-8 olarak baştan doğrula.

---

## 3. Önceki rapordan devralınan tamamlanmış kaynak çalışmaları

Aşağıdakiler önceki `TRACKER_BRIDGE_RAPORU.md` içindeki commit ve inceleme kayıtlarından devralınmıştır. Bu yeni rapor, bunların canlı oyunda yeniden test edildiğini iddia etmez.

- Native Godot → HTTP bridge → Python telemetri hattı.
- Gelen ve giden native payload gözlemi.
- Native payload'ın mevcut analyzer'a aktarılması.
- Karakter/savaş/loot olaylarının UI ve JSONL loglarına aktarılması.
- Loot opcode ve paket alanlarının kaynak kodla incelenmesi.
- PvE/PvP hedef modu; PvP modunda NPC fallback olmaması.
- Daha yakın geçerli hedefe geçiş davranışı.
- AutoLoot olaylarının Python kuyruğundan Godot'un kendi loot fonksiyonlarına devredilmesi.
- Arc Shot (207540) için Godot'un mevcut skill akışına bağlanma.
- Skill payload'ı, `Net.send`, `KoConnection.send_payload` ve frame/şifreleme katmanlarının kaynak incelemesi.

Önceki raporun son bölümü, skill paketinin oyun payload'ı ve normal istemci gönderim yolunu açıklar; şifreleme anahtarı kurulumu ve web/resume taşıma yolunun bazı ayrıntıları hâlâ açık olarak işaretlidir.

---

## 4. KOF işlev envanteri ve aktarım durumu

KOF kaynak/UI incelemesinde belirlenen kapsam:

| KOF işlev grubu | Aktarım hedefi | Durum |
|---|---|---|
| Auto attack / auto mob scan | Combat + Godot hedef/saldırı fonksiyonları | Kısmi; genel otomasyon var, KOF seçeneklerinin tamamı yok |
| Auto player scan / nation filter | PvP hedef taraması | Kısmi; filtrelerin tamamı doğrulanmalı |
| Target list / target filters | Hedef listesi ve filtre editörü | Bekliyor |
| Attack range / interval / wait target death | Savaş ayarları | Bekliyor |
| Attack skill list / timed skill list / skillbar | Skill profilleri ve zamanlayıcı | Kısmi; tekil skill akışı var |
| Auto loot / move to loot | AutoLoot + istemci hareket fonksiyonları | Kısmi; move-to-loot bekliyor |
| Lootable/sellable lists / price / Noah filters | Loot ve envanter filtreleri | Bekliyor |
| HP/MP potion / minor thresholds | Survival otomasyonu | Bekliyor |
| Transformation / auto stand | Survival/karakter otomasyonu | Bekliyor |
| Priest self buff/heal | Support otomasyonu | Bekliyor |
| Party accept / buffs / heal / cure / resist | Party support | Bekliyor |
| Party member allow-list | Party hedef filtreleri | Bekliyor |
| Repair / Magic Hammer / Sundries | Inventory maintenance | Bekliyor |
| Potion/arrow/wolf/TS/book supplies | Supply manager | Bekliyor |
| Auto sell / Black Marketer / upgrade | Economy/inventory | Bekliyor |
| Mining / Golden Mattock | Gathering otomasyonu | Bekliyor |
| Monster Stone | Item/event otomasyonu | Bekliyor |
| Coordinate capture / route / minimap / center | Movement/navigation | Kısmi; konum telemetrisi var, rota editörü bekliyor |
| Multi-account / multi-client / auto login / follow | Client/account manager | Bekliyor |
| Packet log / diagnostics | Diagnostics | Kısmi; paket izleme ve JSONL log var |

### 4.1 Skill verileri

- KO_Tracker'daki `SkillDatabase` aynı skill ID ile `data/skills.json` içindeki `main`, `t1`, `t2`, `t3`, `t4`, `t6`, `t7`, `t9` tablolarını okumayı bekliyor.
- `skill_rules.gd` oyun içi kullanım/animasyon kurallarını içeriyor; bu dosya tek başına KOF'un skill kataloğu veya isim/ikon/level veritabanı değildir.
- KOF'tan skill kataloğu alınırken ID, isim, sınıf, gereksinim, cooldown/cast ve hedef türü alanları ayrı ayrı eşleştirilecek; kaynakta bulunmayan alanlar tahmin edilmeyecek.
- Skill ID'leri değiştirilmeden korunacak. Skill verisinin kaynağı ve lisans/uyumluluk kontrolü rapora eklenecek.

---

## 5. Uygulama mimarisi — hedef düzen

Tek dosyalı `KO_Tracker.py` yapısı, davranış eşdeğerliği test edilerek modüllere ayrılmalı:

- `core/`: combat, target, skills, survival, party, loot, inventory, movement, economy
- `capture/`: native telemetry, packet capture, event stream
- `protocol/`: yalnızca gözlem/analiz için frame, compression, decode
- `control/`: bridge client/server, command queue, settings
- `interface/`: ana pencere, KOF tarzı sekmeler, her özellik grubu için panel
- `data/`: skill/item/zone verileri ve varsayılan profiller
- `tests/`: parser, state machine, command validation, UI smoke testleri

Godot tarafında:
- Oyun durumunun ve gerçek oyun eylemlerinin sahibi Godot istemcisi olarak kalır.
- Tracker karar/ayar/izleme katmanıdır; komutları doğrulanmış istemci fonksiyonlarına aktarır.
- Python tarafında ikinci bir oyun socket'i veya paralel oturum sayacı oluşturulmaz.
- Giden eylemde komut kabulü, istemci fonksiyonunun çalışması ve sunucudan gelen başarılı oyun cevabı birbirinden ayrı durumlar olarak raporlanır.

---

## 6. Güvenlik ve kapsam sınırı

Bu proje özel sunucuda çalışsa da, uygulama kapsamı oyun istemcisinin normal fonksiyonlarını kullanan otomasyon, analiz, UI ve kalite/test altyapısıdır.

Aşağıdaki konular mevcut aktarım planının dışında tutulacaktır:
- Süreç belleğine izinsiz yazma/okuma yoluyla oyun durumunu değiştirme.
- Uzaktan kod çalıştırma veya süreç içine kod enjekte etme.
- Wallhack/koruma mekanizması atlatma ve benzeri gizli müdahaleler.
- Oturum/ACK/şifreleme bütünlüğünü taklit eden bağımsız ham paket gönderim mekanizmaları.

SpeedHack adıyla süreç veya oyun bütünlüğünü manipüle eden bir özellik de eklenmeyecektir. Bunun yerine oyun durumundan gelen gerçek hareket hızı, hız buff/debuff ve hareket telemetrisi görüntülenebilir.

---

## 7. Önceliklendirilmiş yapılacaklar

### A — Önce temel bütünlük
- [ ] `data/skills.json` dosyasının gerçekten depoda bulunup bulunmadığını ve üretim kaynağını kesinleştir.
- [ ] Uygulamanın temiz checkout'ta açılış testini yap; eksik bağımlılık/dosya yollarını düzelt.
- [ ] Python dosyasını modüllere ayırırken mevcut davranışları koru.
- [ ] Bridge komut şeması, izin verilen komutlar ve hata cevaplarını tek yerde tanımla.
- [ ] Otomasyon komutları için UI'da “kuyruğa alındı / istemci kabul etti / sunucu sonucu geldi” durumlarını ayır.

### B — KOF tarzı UI
- [ ] UTF-8/metin bozulmalarını düzelt.
- [ ] KOF'taki işlev gruplarına göre Combat, Skills, Loot, Survival, Party, Inventory, Movement, Economy, Mining, Clients, Diagnostics sekmelerini tasarla.
- [ ] Her panelde ayarlar, başlat/durdur, durum, son olaylar ve profil kaydetme alanlarını standartlaştır.
- [ ] Tekrarlanan kartları azalt; liste/filtre ve çoklu seçim kontrollerini ekle.

### C — Özellik aktarımı
- [ ] Combat: target list, nation filter, mesafe, interval, death wait, skill list ve zamanlı skill.
- [ ] Loot: item allow-list, sellable-only, fiyat/Noah filtresi, move-to-loot.
- [ ] Survival: HP/MP potion, minor, TS, auto-stand.
- [ ] Party: accept, buff, heal/group heal, cure, resist, allow-list.
- [ ] Inventory/economy: repair, supplies, sell, warehouse ve upgrade iş akışları.
- [ ] Mining/Monster Stone.
- [ ] Movement: koordinat, merkez, rota ve minimap.
- [ ] Multi-client/account yönetimi — her istemcinin oturum sınırlarını koruyarak.

### D — Skill verileri ve doğrulama
- [ ] KOF skill veri kaynağını bul ve Myko skill ID'leriyle karşılaştır.
- [ ] Skill katalog dosyasını projeye ekle; eksik ID ve alanları raporla.
- [ ] Skill seçim UI'si, sınıf/skill tree filtreleri ve skill profilleri.
- [ ] Birim testleri: skill lookup, cooldown, hedef uyumluluğu, sıra/kuyruk.
- [ ] Godot parser/derleme testi ve ardından kontrollü oyun içi test.

---

## 8. Test ve kabul kriterleri

Her özellik için aşağıdaki kontrol listesi doldurulmadan “tamamlandı” sayılmayacak:

1. Kaynak kodda implementasyon var.
2. UI kontrolü doğru ayara/komuta bağlı.
3. Komut Godot tarafında doğrulanıyor ve doğru oyun fonksiyonuna aktarılıyor.
4. Python syntax/import testi başarılı.
5. Godot parser/derleme testi başarılı (Godot dosyası değiştiyse).
6. Canlı testte beklenen oyun cevabı/olay gözleniyor.
7. Hata, timeout ve kapatma senaryoları test ediliyor.
8. Bu raporda commit SHA, test sonucu ve kalan kısıt yazıyor.

---

## 9. Bu rapor güncellemesinde yapılanlar

- [x] GitHub `main` dalındaki ana uygulama ve Godot entegrasyon dosyalarının varlığı doğrulandı.
- [x] Ana uygulamanın gerçek dosya adının `KO_Tracker.py` olduğu belirlendi.
- [x] Uygulamanın tek dosya ve yaklaşık 4.096 satır olduğu belirlendi.
- [x] UI'daki dört sayfalı navigasyon ve metin kodlama bozulmaları tespit edildi.
- [x] Skill veritabanı yolunun `data/skills.json` olduğu; depodaki ağaçta henüz görünmediği tespit edildi.
- [x] Önceki bridge/loot/target/skill kaynak çalışmalarının envanteri çıkarıldı.
- [x] KOF işlevleri ile Tracker kapsamı arasında aktarım tablosu oluşturuldu.
- [x] Yeni rapor dosyası oluşturuldu.

### Bu güncellemede yapılmayanlar

- [ ] Uygulama kodu değiştirilmedi.
- [ ] Yeni KOF özellikleri henüz eklenmedi.
- [ ] KOF skill kataloğu henüz projeye aktarılmadı.
- [ ] Python veya Godot derleme testi çalıştırılmadı.
- [ ] Canlı oyun testi yapılmadı.

**Sonraki çalışma:** Önce KOF kaynaklarındaki gerçek skill/item tablolarını ve Tracker'ın mevcut UI/bridge komut sözleşmesini eşleştir; ardından modülerleştirme ve KOF tarzı UI ile birlikte özellik panellerini tek bütün halinde uygula. Her commit sonrasında bu raporu güncelle.
