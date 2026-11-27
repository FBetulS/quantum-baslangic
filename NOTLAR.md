# Quantum Team — Blokzincir Oryantasyon İş Paketi Araştırma ve Uygulama Notları (İP 01 – İP 23)

Bu doküman, **Erciyes Üniversitesi Quantum Yeni Nesil Teknoloji Kulübü — Blokzincir Takımı** Oryantasyon İş Paketi (Sürüm 1.0) kapsamında yer alan tüm teorik araştırmaları, deney gözlemlerini ve değerlendirme yorumlarını içermektedir.

---

## Bölüm A: Blokzincir Temelleri, Cüzdan ve Ekosistem Araştırmaları

### İP 01: Blokzincir ve Ortak Kayıt

* **Blokzincir, İşlem, Blok ve Dağıtık Defter İlişkisi:**
  * **İşlem (Transaction):** Ağdaki bir katılımcı tarafından kriptografik olarak imzalanan ve varlık transferi veya akıllı sözleşme çağrısı gibi bir durum değişikliği talep eden en küçük veri birimidir.
  * **Blok (Block):** Doğrulanmış işlemlerin bir araya getirilip zaman damgası ve bir önceki bloğun kriptografik özet (hash) değeriyle mühürlendiği veri paketidir.
  * **Blokzincir (Blockchain):** Blokların birbirine önceki bloğun hash değeri üzerinden kriptografik olarak bağlanmasıyla oluşan, geriye dönük değiştirilemeyen sıralı veri yapısıdır.
  * **Dağıtık Defter (Distributed Ledger):** Bu blokzincir verisinin tek bir merkez sunucu yerine ağdaki tüm düğümler (node) tarafından eşzamanlı olarak tutulan ve doğrulanan ortak kopyasıdır.
* **Merkezi Veritabanı vs. Blokzincir:** Merkezi veritabanlarında kayıt ekleme, silme ve güncelleme (CRUD) yetkisi tek bir yöneticiye aittir ve kullanıcılar bu otoriteye güvenmek zorundadır. Blokzincirde ise kayıtlar konsensüs kurallarıyla doğrulanır, geçmiş işlemler silinemez veya değiştirilemez (immutability) ve güven tek bir kuruma değil kriptografiye ve dağıtık ağ kurallarına dayanır.
* **Geçmiş İşlem Kaydı ile Güncel State Ayrımı:** İşlemler blokların içinde tarihçeye kalıcı birer olay/girdi olarak yazılır; akıllı sözleşmelerin güncel değişken değerleri (örneğin bir katılımcının `girisYaptiMi` bilgisinin `false`'tan `true`'ya dönmesi) ise tüm geçerli işlemlerin sırayla yürütülmesi sonucu oluşan mevcut ağ durumunu (**World State**) temsil eder.
* **Etkinlik Kayıt Sisteminde Yarar ve Ek Maliyet:**
  * *Yararı:* Kontenjanın manipüle edilmemesi, kaydın yapıldığı zamanın şeffaf biçimde kanıtlanması ve organizatör müdahalesine kapalı denetlenebilir bir kayıt defteri sunmasıdır.
  * *Ek Maliyeti:* Her yazma işleminin ağ ücreti (gas) gerektirmesi, blok onay süresi nedeniyle merkezi veritabanına kıyasla gecikme yaşanması ve hatalı kayıtların doğrudan silinememesidir.
* **Benim Yorumum (Hangi Durumda Normal Veritabanı Tercih Ederdim?):** Tek bir kurumun kendi iç operasyonlarını yönettiği, saniyede binlerce yüksek hızlı veri güncellemesi gereken, kişisel verilerin gizlilik/KVKK gereği silinebilmesi veya güncellenebilmesi şart olan kapalı kurumsal sistemlerde kesinlikle normal bir ilişkisel veritabanını (örneğin PostgreSQL veya MS-SQL) tercih ederdim.

---

### İP 02: Node ve Konsensüs

* **Node ve Validator Farkı:** **Node (Düğüm)**, blokzincir yazılımını çalıştıran, işlemleri ve blokları doğrulayıp ağa ileten her bilgisayardır. **Validator (Doğrulayıcı)** ise konsensüs kurallarına göre yeni blok önerme ve blokları onaylama yetkisine sahip özel düğümlerdir. Dolayısıyla her validator bir node'dur ancak her node blok üretmez (örneğin tam düğümler veya arşiv düğümleri yalnızca veriyi tutar ve doğrular).
* **Konsensüs, PoW ve PoS Farkları:** Konsensüs, birbirine güvenmeyen dağıtık düğümlerin defterin tek ve doğru hali üzerinde uzlaşmasını sağlar. **Proof of Work (PoW)** madencilerin yüksek işlem gücüyle kriptografik bulmaca çözmesine dayanırken, **Proof of Stake (PoS)** doğrulayıcıların ağa teminat (stake) olarak kilitledikleri yerel varlık miktarı üzerinden rastgele seçilerek blok üretmesine dayanır; PoS çok daha düşük enerji tüketir.
* **Ağ Türleri ve İzin Ayrımı:**
  * **Public & Permissionless (Örn. Ethereum Mainnet/Sepolia):** Herkes zinciri okuyabilir, işlem gönderebilir ve gerekli donanım/stake şartını sağlayarak doğrulayıcı olabilir.
  * **Private & Permissioned (Örn. Kurumsal Konsorsiyum Ağları):** Okuma, işlem gönderme ve doğrulayıcı olma yetkileri yalnızca belirli kurumlara veya izinli kimliklere açıktır.
* **Bloğa Alınma, Başarılı Çalışma ve Kesinleşme (Finality):** Bir işlemin bloğa alınması yalnızca blok içerisine dahil edildiğini gösterir; işlem sözleşme kurallarına takılıp `revert` olabilir (başarısız çalışma). İşlemin başarılı çalışması durumunda bile kısa vadeli zincir çatallanmaları (reorg) ihtimali vardır; ancak PoS ağlarında yeterli epoch onayından sonra bloğun geri döndürülemez hale gelmesine **kesinleşme (finality)** denir.
* **Benim Yorumum (Tek Bir Node Kapanınca Ağın Durup Durmayacağı):** Bu durum ağın merkezsizlik derecesine ve aktif doğrulayıcı dağılımına bağlıdır. Binlerce bağımsız düğümün bulunduğu Ethereum gibi dağıtık bir ağda tek bir düğümün kapanması ağı hiçbir şekilde etkilemez; ancak konsensüs eşiğinin (örneğin %66 üzeri onay şartının) tek bir düğüme veya çok az sayıda node'a bağlı olduğu merkezi/test ağlarında blok üretimi durabilir.

---

### İP 03: Kriptografi ve Cüzdan

* **Hash, Şifreleme ve Dijital İmza:**
  * **Hash:** Herhangi bir boyuttaki veriyi sabit uzunlukta benzersiz bir özete dönüştüren tek yönlü fonksiyondur; veri bütünlüğünü kontrol etmek ve adres türetmek için kullanılır (geri çözülemez).
  * **Şifreleme (Encryption):** Veriyi gizlemek ve yalnızca yetkili anahtara sahip kişinin geri okuyabilmesini sağlamak için kullanılır.
  * **Dijital İmza:** Private key ile üretilen ve bir işlemin gerçekten ilgili adres sahibinden geldiğini, yolda değiştirilmediğini private key'i açıklamadan kanıtlayan kriptografik imzadır.
* **Anahtar Hiyerarşisi:** Rastgele üretilen yüksek güvenlikli **entropi** verisinden checksum eklenerek **12/24 kelimelik mnemonic** oluşturulur; mnemonic'ten **seed** üretilir; seed'den hiyerarşik deterministik (HD) türetme yoluyla (`m/44'/60'/0'/0/0`) **private key**, private key'den eliptik eğri çarpımıyla (secp256k1) **public key** ve public key'in Keccak-256 özetinin son 20 baytından **Ethereum adresi** elde edilir.
* **Entropi, Checksum ve BIP Standartları:** Entropi tahmin edilemez rastgeleliği sağlar; checksum ise kelimeler yanlış yazıldığında hatayı fark etmeyi sağlayan doğrulama bitleridir. **BIP39** kelimelerin (mnemonic) ve seed üretimini, **BIP32** ana anahtardan alt anahtar türetme ağacını (HD Wallet), **BIP44** ise çoklu coin/hesap yolu standardını (`m/44'/60'/0'/0/0`) tanımlar.
* **Cüzdan Uygulaması vs. Hesap ve Mahremiyet:** Cüzdan uygulaması (MetaMask vb.) yalnızca anahtarları saklayan ve işlemleri imzalayan bir arayüz yazılımıdır; hesap ise blokzincir üzerindeki adres ve anahtar çiftidir. Adres bir IBAN gibi herkese açıktır ve paylaşılması harcama yetkisi vermez; ancak public bir ağda adresinizi kimliğinizle eşleştirmek tüm geçmiş ve gelecek işlem bakiyelerinizin izlenebilmesine yol açar (mahremiyet etkisi).
* **Benim Yorumum (Cüzdan Uygulamasının Silinmesi vs. Kurtarma Bilgisinin Kaybolması):** Cüzdan uygulamasını bilgisayardan silmek varlıkları kaybettirmez; çünkü varlıklar uygulamada değil blokzincirde durur ve 12 kelimelik kurtarma ifadesiyle başka bir cihazda hesap saniyeler içinde geri yüklenebilir. Buna karşılık 12 kelimelik kurtarma bilgisinin (ve private key'in) kaybedilmesi durumunda hesaba erişimi geri verecek merkezi bir "şifremi unuttum" mekanizması olmadığı için varlıklara erişim kalıcı olarak kaybolur.

---

### İP 04: Bitcoin, Ethereum ve Token

* **Bitcoin vs. Ethereum:** Bitcoin öncelikle merkeziyetsiz, sansüre dayanıklı bir dijital değer saklama ve eşler arası transfer ağı olarak tasarlanmıştır ve betik dili (Script) güvenlik amacıyla kasıtlı olarak sınırlıdır. Ethereum ise Turing-complete yapıdaki **Ethereum Virtual Machine (EVM)** sayesinde üzerinde karmaşık akıllı sözleşmelerin ve merkeziyetsiz uygulamaların (dApp) çalıştırılabildiği programlanabilir bir dünya bilgisayarı mimarisine sahiptir.
* **Native Varlık vs. Token:** **ETH**, Ethereum ağının kendi protokol seviyesindeki yerel (**native**) varlığıdır ve tüm işlem ücretleri (gas) ETH ile ödenir. **USDC** gibi token'lar ise doğrudan blokzincir protokolünde değil, Ethereum üzerinde çalışan bir **ERC-20** akıllı sözleşmesinin içindeki bakiye kayıt defterinde (`mapping(address => uint256)`) tutulan programlanabilir varlıklardır.
* **Stablecoin, NFT ve ERC-20:**
  * **ERC-20:** Birbirinin yerine geçebilen (fungible) token'lar için ortak transfer ve bakiye sorgulama arayüzünü tanımlayan Ethereum standardıdır.
  * **Stablecoin:** Değeri ABD Doları gibi itibari bir para birimine veya varlığa sabitlenmiş (örneğin USDC) fiyat oynaklığı düşük kripto varlıktır.
  * **NFT (ERC-721):** Her biri benzersiz kimliğe (`tokenId`) sahip, bölünemeyen ve dijital/fiziksel tekil sahipliği temsil eden token standardıdır.
* **Mainnet ve Testnet:** Mainnet gerçek ekonomik değere sahip canlı ağdır. Testnet (örneğin Sepolia) ise geliştiricilerin gerçek para riski olmadan sözleşme dağıtıp test edebilmesi için oluşturulmuş paralel test ağıdır; test ETH ve test USDC hiçbir ekonomik değere sahip değildir ve alınıp satılmaz.
* **Benim Yorumum (Etkinliğe Giriş Hakkını Temsil Etmek İçin Mutlaka Token Gerekir mi?):** Hayır, gerekmez. Geliştirdiğimiz `EtkinlikFinal.sol` sözleşmesinde görüldüğü gibi, cüzdan adreslerini doğrudan `mapping(address => bool)` yapısıyla eşleştiren hafif bir kayıt defteri oluşturmak transfer edilebilir bir ERC-20 veya NFT token basmaktan hem gas maliyeti açısından daha ucuzdur hem de bilet karaborsası/devri istenmiyorsa daha güvenli bir çözümdür.

---

### İP 05: Akıllı Sözleşme ve ABI

* **Akıllı Sözleşme, EVM ve State:** Akıllı sözleşme, belirli koşullar sağlandığında otomatik çalışan ve blokzincire dağıtılmış koddur. **EVM**, ağdaki tüm düğümlerin bu kodu aynı kurallarla ve deterministik biçimde çalıştırdığı sanal makinedir. **State**, sözleşmenin kalıcı depolama alanında (storage) tutulan güncel değişken değerleridir.
* **Kaynak Kod, Derleme, Bytecode ve Deploy:** İnsan tarafından okunabilen Solidity kaynak kodu, derleyici (`solc`) aracılığıyla EVM'nin anlayacağı makine dili olan **bytecode**'a dönüştürülür. **Deploy**, bu bytecode'un özel bir işlemle ağa gönderilerek kendisine benzersiz bir sözleşme adresi atanması sürecidir.
* **ABI (Application Binary Interface):** Sözleşmenin hangi fonksiyonlara sahip olduğunu, bu fonksiyonların hangi parametre tiplerini aldığını ve ne döndürdüğünü tanımlayan JSON arayüz şablonudur. Derleme aşamasında elde edilir; dış uygulamaların (veya Etherscan'in) sözleşme adresiyle doğru formatta veri alışverişi yapabilmesi için gereklidir.
* **Veri Okuma vs. State Değiştirme:** `view` veya `pure` fonksiyonlarla veri okumak yerel bir düğümden sorgu yapmaktır; ağ durumunu değiştirmez, imza ve gas gerektirmez. State değiştiren fonksiyonlar ise ağdaki tüm düğümlerin defterini güncelleyeceği için dijital imza, işlem gönderimi ve gas ücreti gerektirir.
* **Kaynak Kodu Verify Etmek:** Derlenmiş bytecode'un paylaşılan Solidity kaynak kodu ve derleyici ayarlarıyla birebir eşleştiğini kanıtlamaktır (`Exact Match`). Şeffaflık sağlar ancak kodda mantık hatası veya güvenlik açığı bulunmadığını garanti eden bir güvenlik denetimi (audit) yerine geçmez.
* **Benim Yorumum (Aynı Kod İki Farklı Adrese Yayınlanınca Kayıtları Neden Ayrı Olur?):** Çünkü EVM mimarisinde her `deploy` işlemi blokzincir üzerinde yeni bir sözleşme hesabı ve o adrese özgü bağımsız bir **Storage (depolama) alanı** oluşturur. Kod aynı olsa bile veri her sözleşmenin kendi adres alanında tutulduğundan kayıtlar birbirine karışmaz.

---

### İP 06: RPC, Explorer ve Event

* **RPC ve RPC Endpoint:** **RPC (Remote Procedure Call)**, harici uygulamaların veya cüzdanların bir blokzincir düğümüyle iletişim kurmasını sağlayan protokoldür. **RPC Endpoint**, bu düğüme erişim sağlayan HTTP/WebSocket URL adresidir (Infura, Alchemy veya genel Sepolia RPC sağlayıcıları gibi).
* **Block Explorer ve Altyapı Bağımlılığı:** Etherscan gibi block explorer'lar zincirdeki blokları, işlemleri ve olayları indeksleyerek kullanıcı dostu bir web arayüzünde sunan araçlardır. Bir explorer'ın veya tek bir RPC sağlayıcısının çökmesi yalnızca o arayüze/erişim noktasına ulaşılamadığını gösterir; dağıtık düğümler çalışmaya devam ettiği sürece blokzincir ağı durmaz.
* **Event/Log vs. Güncel State ve Indexer:** Güncel state yalnızca son durumu (örneğin toplam katılımcı sayısının `2` olduğunu) tutar; **Event/Log** ise geçmişte hangi işlemlerde kimlerin hangi parametrelerle kayıt olduğunu ucuz maliyetle işlem günlüklerine yazar. **Indexer** (örneğin The Graph), bu event loglarını tarayıp hızlı sorgulanabilir veritabanlarına dönüştüren servislerdir.
* **Benim Yorumum (Explorer Olmadan Bir Kaydı Kontrol Etmek İçin Hangi Yolu Araştırırdım?):** Doğrudan bir Sepolia RPC endpoint'ine bağlanarak `ethers.js` veya `web3.py` kütüphanesi üzerinden sözleşme adresi ve ABI kullanarak `eth_call` (`katilimcilar(adres)` / `kayitliMi(adres)`) ve `eth_getLogs` sorguları atarak veriyi doğrudan zincir düğümünden çekerdim.

---

### İP 07: Bir İşlemin Yolculuğu

* **Cüzdan Bağlamak, Mesaj İmzalamak ve İşlem Göndermek:** Cüzdan bağlamak yalnızca web sitesine açık adresinizi göstermektir; mesaj imzalamak (`personal_sign`) gas harcamadan bir adresin size ait olduğunu kanıtlar; işlem göndermek ise zincir üzerinde kalıcı state değişikliği yapan ve gas ücreti ödenen imzalı ağ talebidir.
* **İşlem Parametreleri:**
  * **Gas Limit / Gas Used:** İşlemin harcayabileceği maksimum hesaplama birimi sınırı ile gerçekte harcadığı birim miktarıdır.
  * **İşlem Ücreti (Transaction Fee):** `Gas Used × Effective Gas Price` formülüyle hesaplanan toplam ağ ücretidir.
  * **Nonce:** Bir hesaptan gönderilen işlemlerin sırasını takip eden ve aynı işlemin tekrar oynatılmasını (replay attack) önleyen sayaçtır.
  * **Chain ID:** İşlemin yalnızca hedeflenen ağda (örneğin Sepolia için `11155111`) geçerli olmasını sağlayan ağ kimliğidir.
* **Hash ve Adres Kavramları:** **Tx Hash**, gönderilen işlemin benzersiz özet kimliğidir; **Sözleşme Adresi**, deploy edilen akıllı sözleşmenin zincirdeki konumudur; **Block Hash**, işlemin dahil edildiği bloğun kriptografik kimliğidir.
* **Pending, Receipt ve Status:** İşlem ağa yayıldığında havuzda (mempool) **Pending** bekler; bloğa alınıp çalıştırıldığında **Transaction Receipt** üretilir ve makbuzdaki **Status** alanı `1 (Success)` ise başarılı, `0 (Fail/Revert)` ise başarısız olduğunu gösterir. Bu nedenle tx hash oluşması işlemin ağa gönderildiğini kanıtlar ancak başarılı çalıştığını tek başına kanıtlamaz.
* **İşlem Akış Şeması (İP 17 Güncellemesi):**
  `[Cüzdan Onayı (MetaMask İmza)] -> [RPC ile Ağa Gönderim & Tx Hash Oluşumu] -> [Mempool (Pending) Bekleme] -> [Validator Tarafından Bloğa Alınma] -> [EVM Yürütme & Receipt (Status: Success) Kontrolü]`
* **Benim Yorumum ("İşlem Başarısız" vs. "Sonucunu Öğrenemedim"):** "İşlem başarısız" (`Status: 0`), işlemin bloğa alındığını ancak sözleşme içindeki bir `require` kuralına takılarak geri döndürüldüğünü (ve gas harcandığını) kesin olarak gösterir. "Sonucunu öğrenemedim" ise ağ/RPC bağlantı kesintisi nedeniyle işlem makbuzuna henüz ulaşılamadığını ifade eder; bu durumda işlem arka planda onaylanmış olabileceği için aynı işlemi hemen tekrar göndermek çift kayıt veya gereksiz ücret riski doğurur.

---

### İP 08: Ekosistemi Tanı

* **Temel Ekosistem Kavramları:**
  * **Web3:** Kullanıcıların verileri ve dijital varlıkları üzerinde kendi kriptografik anahtarlarıyla doğrudan mülkiyet sahibi olduğu merkeziyetsiz internet vizyonudur.
  * **L1 / L2:** Layer 1 (Ethereum vb.) temel mutabakat ve güvenlik katmanıdır; Layer 2 (Arbitrum, Optimism, zkSync vb.) ise işlemleri L1 dışında hızlı ve ucuz işleyip güvenlik kanıtını L1'e yazan ölçekleme katmanıdır.
  * **DeFi:** Banka veya aracı kurum olmadan akıllı sözleşmelerle çalışan borç alma/verme ve merkeziyetsiz borsa (DEX) finans ekosistemidir.
  * **DAO:** Kuralları akıllı sözleşmelerle belirlenen ve kararların topluluk oylamasıyla alındığı merkeziyetsiz otonom organizasyondur.
  * **Oracle:** Blokzincir dışındaki gerçek dünya verilerini (döviz kuru, hava durumu vb.) akıllı sözleşmelere güvenli biçimde aktaran veri köprüsüdür (örneğin Chainlink).
  * **Bridge:** Farklı blokzincir ağları arasında varlık veya mesaj transferi sağlayan köprü protokolüdür.
  * **Zero-Knowledge Proof (ZK):** Bir bilginin kendisini açıklamadan o bilginin doğruluğunu matematiksel olarak kanıtlamayı sağlayan kriptografik yöntemdir.
* **Kullanım Örnekleri:**
  * *Dijital Kimlik (DID):* Üniversite diplomasının veya mezuniyet belgesinin kişisel veriler ifşa edilmeden doğrulanabilir kimlik belgesi (Verifiable Credential) olarak tutulması.
  * *RWA (Real World Assets):* Gayrimenkul hisselerinin veya devlet tahvillerinin blokzincir üzerinde parçalı token'lar halinde temsil edilmesi.
  * *DePIN (Decentralized Physical Infrastructure Networks):* Bireylerin kurduğu kablosuz ağ veya hava kalitesi sensörlerinin veri sağladıkça token ödülü kazandığı fiziksel altyapı ağları (örneğin Helium).
* **ZK Gizliliği:** Örneğin yaşınızın 18'den büyük olduğunu doğum tarihinizi söylemeden kanıtlayabilirsiniz. Ancak "ZK kullanılıyor" ifadesi her zaman tüm işlemlerin gizli olduğu anlamına gelmez; **ZK-Rollup** çözümlerinde ZK teknolojisi gizlilikten ziyade işlemlerin geçerliliğini sıkıştırılmış bir matematiksel kanıtla (validity proof) L1'e hızlıca doğrulamak (ölçeklenebilirlik) için kullanılır.
* **Benim Yorumum:** Endüstri mühendisliği ve veri analitiği altyapımla birleştirebileceğim **RWA (Gerçek Dünya Varlıklarının Tokenizasyonu)** ve tedarik zinciri şeffaflığı alanlarını derinlemesine öğrenmek isterim; çünkü fiziksel varlıkların ve lojistik süreçlerin blokzincir üzerinde izlenebilir hale gelmesi verimlilik ve denetim açısından çok somut kullanım alanları sunuyor.

---

### İP 09 – İP 10: Gerçek Proje ve Yarışma Şartnamesi Değerlendirmesi

* **İncelenen Gerçek Proje (ENS — Ethereum Name Service):**
  * *Çözdüğü Problem:* Karmaşık ve hata yapmaya açık `0x72cC...` şeklindeki 42 karakterli Ethereum adreslerini `isim.eth` gibi okunabilir alan adlarıyla eşleştirerek kullanıcı deneyimini iyileştirir.
  * *Zincir İçi vs. Zincir Dışı:* İsim kaydı, sahiplik devri ve adres çözümleme kayıtları Ethereum üzerindeki akıllı sözleşmelerde (on-chain) tutulurken; arayüz sunumu ve avatar görselleri zincir dışı (off-chain/IPFS) servislerden okunur.
  * *Güven Varsayımı:* Kullanıcılar kayıtların silinmeyeceği konusunda Ethereum ağına güvenirken, isimlerin çakışmaması ve süre uzatma kuralları konusunda ENS akıllı sözleşme koduna güvenir.
  * *Benim Yorumum (Güçlü Taraf ve Sınırlama):* En güçlü tarafı merkezi bir alan adı otoritesi (ICANN vb.) olmadan sansüre dayanıklı dijital kimlik sunmasıdır; en büyük sınırlaması ise Ethereum L1 yoğunluğunda kayıt/güncelleme gas ücretlerinin yüksek kalabilmesi ve yanlış girilen adres kayıtlarının geri alınamamasıdır.
* **Yarışma Şartnamesi Değerlendirmesi (İP 10):**
  * Yarışma kapsamında gerçek bir toplumsal veya endüstriyel probleme blokzincirin şeffaflık, değişmezlik ve aracısız doğrulama özellikleriyle çözüm üreten çalışan bir prototip (MVP), teknik mimari raporu ve sunum beklenmektedir.
  * *Benim Yorumum:* Bu programda öğrendiğim rol tabanlı yetkilendirme (`modifier`), event tabanlı şeffaf izleme ve cüzdan imza güvenliği konularının yarışma prototipimizin güvenilirliğini ve jüri değerlendirme puanını doğrudan yükselteceğini düşünüyorum.

---

## Bölüm B, C ve D: Uygulama Gözlemleri ve Deney Sonuçları (İP 11 – İP 23)

### İP 11 – İP 13: Ortam Kurulumu ve Kendi Cüzdan Oluşturucumuz
* **Kullanılan Araçlar:** Git, GitHub, Visual Studio Code, MetaMask tarayıcı eklentisi ve Remix IDE kuruldu.
* **Kendi Cüzdan Aracımız (`cuzdan-araci/index.html`):** Tarayıcıda kriptografik olarak güvenli `window.crypto.getRandomValues` ile 128-bit entropi üretilip sırasıyla 12 kelimelik BIP39 mnemonic, seed, `m/44'/60'/0'/0/0` türetme yolu, private key, public key ve Ethereum adresi ara adımlarıyla birlikte yerel ekranda gösterildi.
* **MetaMask Karşılaştırması ve Checksum Deneyi:** Üretilen 12 kelime MetaMask'e içe aktarıldığında türetilen ilk hesabın 20 baytlık Ethereum adresinin uygulamamızdaki adresle birebir eşleştiği doğrulandı. Mnemonic kelimelerinden biri rastgele değiştirildiğinde BIP39 checksum doğrulamasının geçersiz uyarısı verdiği gözlemlendi; ancak 12 kelimede checksum yalnızca 4 bit olduğu için istatistiksel olarak $1/16$ ihtimalle rastgele bir kelime değişikliğinin yine geçerli checksum verebileceği, bu nedenle tek başına checksum'ın yazım hatalarını %100 yakalamakla güvenli rastgele üretimi birbirinden ayırdığı anlaşıldı.
* **Benim Yorumum:** Geçerli bir mnemonic yalnızca BIP39 kelime listesi ve checksum kuralına uyduğunu gösterir; güvenli bir mnemonic ise kriptografik olarak tahmin edilemez (yüksek entropili) rastgelelikle üretilmiş olmalıdır.

### İP 14 – İP 15: Sepolia Test ETH ve Test USDC Transfer Karşılaştırması
* Sepolia faucet üzerinden test ETH edinildi ve Circle resmî test kaynağından test USDC talep edilerek iki eğitim hesabı arasında transferler gerçekleştirildi.
* **İki Transferin Karşılaştırması:**
  * **ETH Transferi:** `To` alanında doğrudan alıcı cüzdan adresi yer alır, `Value` alanında gönderilen ETH miktarı yazar ve `Input Data` boştur (`0x`).
  * **USDC (ERC-20) Transferi:** `To` alanında alıcının adresi değil **USDC token sözleşmesinin adresi** yer alır; `Value` alanı `0 ETH`'dir; gerçek alıcı adresi ve USDC miktarı `Input Data` içindeki `transfer(address,uint256)` fonksiyon çağrısında ve işlem sonundaki `Logs (Transfer event)` bölümünde görünür.
* **Benim Yorumum:** USDC gönderirken işlem ücretinin token bakiyesinden değil, gönderici cüzdanın **Sepolia ETH** bakiyesinden düşüldüğü Etherscan işlem makbuzundaki `Transaction Fee` satırından açıkça görüldü.

### İP 16 – İP 19: Takım Sözleşmesi ve Sözleşme Kopyası Etkileşimleri
* **Takım Sözleşmesi (`0x81Dd700C459BF2806A1B5F2a349c89f0106A9036`):** Remix IDE üzerinde *At Address* seçeneğiyle mevcut takım sözleşmesine bağlanılarak küçük harf ve Türkçe karakter dönüşümü kuralına uygun şekilde (`fatmabetulsirim`) kayıt işlemi gönderildi. Aynı cüzdanla ikinci kez `register` çağrısı yapıldığında sözleşmenin mükerrer kaydı reddettiği gözlemlendi.
* **Kendi Sözleşme Kopyamızın Dağıtımı ve Verify:** `QuantumKayit.sol` kodunun bağımsız bir örneği Sepolia ağına deploy edilerek Etherscan üzerinde doğrulandı. Yeni adres boş bir depolama alanıyla başladığı için takım sözleşmesindeki kaydın buraya taşınmadığı görüldü ve Etherscan `Write Contract` üzerinden kendi kopyamıza ilk kayıt gerçekleştirildi.
* **Benim Yorumum:** Aynı cüzdan takım sözleşmesine ikinci kez kaydolamazken kendi kopyamıza kaydolabildi; çünkü her iki sözleşme EVM üzerinde tamamen farklı adreslerde ve bağımsız depolama alanlarında çalışmaktadır.

### İP 20 – İP 23: Sıfırdan Etkinlik Sözleşmesi (`EtkinlikV1.sol` -> `EtkinlikFinal.sol`)
* **Geliştirme Süreci:** İlk sürüm (`EtkinlikV1.sol`) yalnızca cüzdan bazlı takma ad kaydı tutarken, nihai sürüm (`EtkinlikFinal.sol`) üzerine boş isim kontrolü, tekil cüzdan kaydı, kapasite sınırı, `sadeceGorevli` yetkilendirmesi, `girisOnayla` fonksiyonu ve şeffaf `Event` kayıtları eklendi.
* **Sepolia Canlı Doğrulama (`0xE40d3312f48538cfCC6e3292443a16852A6d4b7D`):**
  * Sözleşme `Account 1` (`0x72cCf329edC731476EB7e6B71Aaa1126d687c1bb`) tarafından Sepolia ağına deploy edilip Etherscan'de kaynak kodu doğrulandı.
  * Hem `Account 1` hem de `Account 2` (`0x5E1e2E2847c53c25a8453F08...`) üzerinden canlı `kayitOl` işlemleri gönderildi ve `katilimciSayisi` değerinin `2` olduğu `Read Contract` üzerinden doğrulandı.
  * Görevli hesabı (`Account 1`) üzerinden `Account 2` adresinin etkinlik girişi `girisOnayla` fonksiyonuyla onaylandı ve Etherscan `Events` sekmesinde `GirisOnaylandi` olayı doğrulandı.
