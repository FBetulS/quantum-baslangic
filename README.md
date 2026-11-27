# Quantum Team — Blokzincir Takımı Oryantasyon İş Paketi (İP 01 – İP 23)

Bu depo, **Erciyes Üniversitesi Quantum Yeni Nesil Teknoloji Kulübü — Blokzincir Takımı** Oryantasyon İş Paketi (Sürüm 1.0) kapsamında gerçekleştirilen tüm kavramsal araştırmaları, kriptografik cüzdan üretim çalışmalarını, Ethereum Sepolia test ağı etkileşimlerini ve sıfırdan geliştirilen etkinlik katılım & giriş kontrol akıllı sözleşmesini (`EtkinlikFinal.sol`) içermektedir.

> **Not:** Uygulama bölümünün son aşaması olan web arayüzü geliştirme paketi (İP 24 – İP 25) şartnamede belirtildiği üzere opsiyonel bırakıldığından kapsam dışı tutulmuş; tüm akıllı sözleşme etkileşimleri **Remix IDE** ve **Sepolia Etherscan (`Write Contract` / `Read Contract`)** üzerinden doğrudan gerçekleştirilip doğrulanmıştır.

---

## Depo Yapısı

| Dosya Adı | İlgili İş Paketi | Açıklama |
| :--- | :--- | :--- |
| `README.md` | İP 01 – İP 23 | Proje özeti, sözleşme teknik detayları, test senaryoları ve iş paketi tamamlanma raporu. |
| `QuantumKayit.sol` | İP 16 – İP 19 | Takım sözleşmesinin kaynak kodu ve kendi Sepolia kopyamızın dağıtım/doğrulama kodu. |
| `EtkinlikV1.sol` | İP 20 | Temel adres bazlı katılımcı kaydı sunan ilk etkinlik sözleşmesi sürümü. |
| `EtkinlikFinal.sol` | İP 21 – İP 23 | Kapasite sınırı, tekrarlı kayıt engeli, `sadeceGorevli` yetkilendirmesi ve event mekanizması eklenmiş nihai akıllı sözleşme. |

---

## Yayınlanan Akıllı Sözleşme Bilgileri (`EtkinlikFinal.sol` — İP 23)

* **Sözleşme Adı:** `EtkinlikFinal`
* **Etkinlik Adı:** `Quantum Blokzincir Zirvesi`
* **Ağ:** Ethereum Sepolia Testnet (`Chain ID: 11155111`)
* **Sözleşme Adresi:** `0xE40d3312f48538cfCC6e3292443a16852A6d4b7D`
* **Sepolia Etherscan Bağlantısı:** [Sözleşmeyi ve İşlemleri Etherscan'de Görüntüle](https://sepolia.etherscan.io/address/0xE40d3312f48538cfCC6e3292443a16852A6d4b7D)
* **Kaynak Kodu Doğrulama Durumu:** `Source Code Verified (Exact Match)`
* **Derleyici Sürümü:** `v0.8.24+commit.e11b9ed9`
* **Optimizasyon & EVM:** `Optimization: No (200 runs)` | `EVM Version: default`
* **Lisans:** `MIT`
* **Görevli (Deployer) Hesabı (Account 1):** `0x72cCf329edC731476EB7e6B71Aaa1126d687c1bb`
* **İkinci Katılımcı Hesabı (Account 2):** `0x5E1e2E2847c53c25a8453F08...`

---

## Sözleşme Mimarisi ve Fonksiyonlar

`EtkinlikFinal.sol`, merkezi bir sunucuya ihtiyaç duymadan etkinlik kontenjanını ve giriş onaylarını blokzincir üzerinde şeffaf biçimde yönetir:

* **Durum Değişkenleri (State Variables):**
  * `etkinlikAdi` (`string`): Sözleşme kurulumunda (`constructor`) belirlenen etkinlik adı.
  * `maksimumKapasite` (`uint256`): Etkinliğe kabul edilecek maksimum katılımcı kontenjanı.
  * `katilimciSayisi` (`uint256`): Mevcut kayıtlı katılımcı sayacı.
  * `gorevli` (`address`): Sözleşmeyi dağıtan ve giriş onaylama yetkisine sahip yönetici cüzdan.
  * `katilimcilar` (`mapping(address => string)`): Cüzdan adreslerini katılımcı takma adlarıyla eşleştiren yapı.
  * `kayitliMi` (`mapping(address => bool)`): Cüzdanın etkinliğe kayıtlı olup olmadığını tutan kayıt defteri.
  * `girisYaptiMi` (`mapping(address => bool)`): Katılımcının etkinlik alanına giriş onayının verilip verilmediğini tutan durum kaydı.
* **Erişim Kontrolü ve Olaylar:**
  * `sadeceGorevli` (`modifier`): Kritik yönetim fonksiyonlarının yalnızca `gorevli` adresi tarafından çağrılmasını zorunlu kılar.
  * `KatilimciKaydoldu(address indexed uye, string takmaAd, uint256 sira)`: Yeni katılımcı kaydında yayımlanan olay.
  * `GirisOnaylandi(address indexed uye, uint256 zaman)`: Görevli giriş onayı verdiğinde zaman damgasıyla yayımlanan olay.

| Fonksiyon | Görünürlük / Yetki | Görevi |
| :--- | :--- | :--- |
| `kayitOl(string takmaAd)` | `external` (Herkese Açık) | Kontenjan dolmadıysa, cüzdan daha önce kayıt olmadıysa ve takma ad boş değilse kaydı tamamlar. |
| `girisOnayla(address uye)` | `external` (`sadeceGorevli`) | Kayıtlı bir katılımcının girişini onaylar; kayıtsız veya zaten giriş yapmış adresleri reddeder. |
| `katilimcilar(address)` | `public view` | Verilen cüzdan adresine ait kayıtlı takma adı döndürür. |
| `kayitliMi(address)` | `public view` | Adresin etkinliğe kayıtlı olup olmadığını (`true`/`false`) sorgular. |
| `girisYaptiMi(address)` | `public view` | Katılımcının giriş onayının verilip verilmediğini (`true`/`false`) sorgular. |
| `katilimciSayisi()` | `public view` | Toplam kayıtlı katılımcı sayısını döndürür. |

---

## Tamamlanan İş Paketleri Özeti (İP 01 – İP 23)

### Bölüm A: Blokzincir Temelleri ve Kavramsal Analiz (İP 01 – İP 10)
* **İP 01 – İP 02 (Dağıtık Defter, Node ve Konsensüs):** Blokzincirin değişmez kayıt yapısı ile merkezi veritabanları karşılaştırıldı; node/validator rolleri, PoW ve PoS uzlaşma mekanizmaları, işlemin bloğa alınması ile kesinleşmesi arasındaki farklar incelendi.
* **İP 03 – İP 04 (Kriptografi, Cüzdan ve Varlık Türleri):** Hash, dijital imza, private/public key, entropi, checksum (BIP39/BIP32/BIP44) ilişkileri analiz edildi; native varlık (ETH) ile token (ERC-20, USDC, NFT) ve mainnet/testnet ayrımı ortaya konuldu.
* **İP 05 – İP 07 (Akıllı Sözleşme, ABI, RPC ve İşlem Yaşam Döngüsü):** EVM çalışma mantığı, bytecode-ABI ilişkisi, state değiştiren işlemler ile `view` çağrıları, gas/nonce/chain ID parametreleri ve `Pending -> Receipt -> Status` işlem yaşam döngüsü dokümante edildi.
* **İP 08 – İP 10 (Ekosistem ve Proje Araştırması):** L1/L2 ölçekleme çözümleri, DeFi, DAO, Oracle, Bridge ve Zero-Knowledge Proof (ZK) kavramları araştırılarak yarışma şartnamesi ve kullanım senaryoları değerlendirildi.

### Bölüm B: Geliştirme Ortamı, Eğitim Cüzdanı ve Test Varlıkları (İP 11 – İP 15)
* **İP 11 (Çalışma Ortamı):** Git, GitHub, Visual Studio Code, MetaMask ve Remix IDE kurulumları tamamlandı.
* **İP 12 – İP 13 (Kendi Cüzdan Oluşturucumuz ve MetaMask Doğrulaması):** Kriptografik olarak güvenli 128-bit entropi üretiminden başlayarak `Entropi -> BIP39 (12 Kelime) -> Seed -> m/44'/60'/0'/0/0 (BIP32/BIP44) -> Private Key -> Public Key -> Ethereum Adresi` dönüşüm adımlarını ayrı ayrı gösteren eğitim cüzdanı aracı geliştirildi. Üretilen 12 kelime MetaMask'e aktarılarak türetilen ilk hesap adresinin birebir eşleştiği ve tek kelime değişiminde BIP39 checksum doğrulamasının çalıştığı test edildi. *(Güvenlik kuralı gereği seed, mnemonic ve private key değerleri depoya eklenmemiştir.)*
* **İP 14 – İP 15 (Test ETH ve Test USDC Transfer Karşılaştırması):** Sepolia faucet üzerinden test ETH ve Circle resmî kaynağından test USDC edinildi. İki eğitim hesabı arasında gerçekleştirilen ETH ve USDC transferlerinin Etherscan üzerindeki `To`, `Value`, `Input Data`, `Transaction Fee` ve `Logs` alanları karşılaştırıldı; ERC-20 transferlerinde bile ağ ücretinin native ETH bakiyesinden karşılandığı gözlemlendi.

### Bölüm C: Takım Sözleşmesi Etkileşimi ve Sözleşme Kopyalama (İP 16 – İP 19)
* **İP 16 – İP 17 (Takım Sözleşmesine Kayıt ve Explorer Doğrulaması):** Sepolia ağındaki takım sözleşmesine (`0x81Dd700C459BF2806A1B5F2a349c89f0106A9036`) Remix IDE *At Address* özelliğiyle bağlanılarak isim formatı kuralına uygun şekilde (`fatmabetulsirim`) kayıt işlemi gönderildi. Aynı cüzdanla yapılan ikinci kayıt denemesinin sözleşme kuralı gereği reddedildiği gözlemlendi; işlem `Input Data`, `Registered` event logları ve `Read Contract` çıktıları doğrulandı.
* **İP 18 – İP 19 (Kendi Sözleşme Kopyamızın Dağıtımı ve Doğrulanması):** `QuantumKayit.sol` sözleşmesinin bağımsız bir örneği Sepolia ağına deploy edilerek Etherscan üzerinde kaynak kodu verify edildi. Yeni sözleşmenin boş bir state ile başladığı doğrulandı ve Etherscan `Write Contract` arayüzü üzerinden kendi kopyamıza ilk kayıt gerçekleştirildi.

### Bölüm D: Sıfırdan Etkinlik Sözleşmesi Geliştirme ve Test Ağına Geçiş (İP 20 – İP 23)
* **İP 20 (`EtkinlikV1.sol`):** Tek etkinlik adı tutan ve kullanıcıların kendi cüzdan adresleri adına takma ad kaydedebildiği ilk sürüm yazıldı ve Remix VM üzerinde çoklu hesaplarla test edildi.
* **İP 21 (`EtkinlikFinal.sol` — Kapasite ve Kayıt Kuralları):** Boş takma ad reddi, aynı adresin ikinci kez kayıt olmasının engellenmesi ve `maksimumKapasite` sınırı eklendi.
* **İP 22 (`EtkinlikFinal.sol` — Görevli Rolü ve Giriş Kontrolü):** Sözleşmeyi dağıtan adresi görevli atayan `sadeceGorevli` modifier'ı, `girisOnayla` fonksiyonu ile `KatilimciKaydoldu` ve `GirisOnaylandi` event'leri eklendi.
* **İP 23 (Sepolia Dağıtımı ve Canlı Çoklu Hesap Doğrulaması):** Nihai sözleşme Sepolia ağına deploy edilip Etherscan'de verify edildi. Hem birinci hem ikinci eğitim hesabıyla canlı kayıt (`kayitOl`) yapıldı ve görevli hesabından ikinci katılımcının girişi (`girisOnayla`) onaylanarak Etherscan `Events` ve `Read Contract` sekmelerinde doğrulandı.

---

## Yerel ve Canlı Doğrulama Tablosu (İP 21 – İP 23)

| Test Senaryosu | Beklenen Sonuç | Gözlemlenen Sonuç | Durum |
| :--- | :--- | :--- | :--- |
| İlk geçerli katılımcı kaydı (`kayitOl`) | Kabul; `katilimciSayisi` 1 artar, `KatilimciKaydoldu` event'i oluşur. | İşlem onaylandı, sayaç güncellendi. | Başarılı |
| Aynı cüzdanla ikinci kez kayıt denemesi | Ret (`"Bu cuzdan zaten kayitli"`); sayaç değişmez. | İşlem geri döndü (revert), sayaç korundu. | Başarılı |
| Boş takma ad (`""`) ile kayıt denemesi | Ret (`"Takma ad bos olamaz"`); sayaç değişmez. | İşlem geri döndü (revert). | Başarılı |
| Kapasite dolduktan sonra yeni kayıt denemesi | Ret (`"Etkinlik kapasitesi doldu"`). | İşlem geri döndü (revert). | Başarılı |
| Görevli hesabının kayıtlı katılımcıya giriş onayı vermesi | Kabul; `girisYaptiMi[uye] = true` olur, `GirisOnaylandi` event'i oluşur. | Sepolia Etherscan `Events` ve `Read Contract` üzerinde doğrulandı. | Başarılı |
| Görevli olmayan hesabın `girisOnayla` çağırması | Ret (`"Sadece etkinlik gorevlisi islem yapabilir"`). | Yetkisiz işlem engellendi. | Başarılı |
| Kayıtsız adrese veya zaten giriş yapmış üyeye onay verilmesi | Ret; mevcut giriş durumu korunur. | İşlem geri döndü (revert). | Başarılı |

---

## Öne Çıkan Teknik Değerlendirmeler (Benim Yorumum Özeti)

* **Veritabanı vs. Blokzincir:** Yüksek hızlı, gizlilik gerektiren ve tek bir kurumun yönettiği kapalı sistemlerde klasik veritabanları daha düşük maliyetli ve pratiktir; ancak birden fazla bağımsız tarafın birbirine güvenmek zorunda kalmadan kayıtları şeffaf biçimde denetlemesi gereken senaryolarda blokzincir belirleyici avantaj sağlar.
* **Arayüz Güvenliği vs. Sözleşme Güvenliği:** Web arayüzünde bir düğmeyi gizlemek yalnızca kullanıcı deneyimi içindir; herhangi bir kullanıcı doğrudan Etherscan veya RPC üzerinden sözleşmeye işlem gönderebileceğinden gerçek yetkilendirme (`sadeceGorevli`) mutlaka akıllı sözleşme seviyesinde denetlenmelidir.
* **Aynı Kod, Farklı Sözleşme Adresleri:** Aynı Solidity kodu farklı adreslere deploy edildiğinde EVM üzerinde tamamen bağımsız depolama alanları (storage) oluşturulur; bu nedenle takım sözleşmesindeki kayıtlar kendi kopya sözleşmemize otomatik taşınmaz.
