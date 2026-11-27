// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract EtkinlikFinal {
    string public etkinlikAdi;
    uint256 public maksimumKapasite;
    uint256 public katilimciSayisi;
    address public gorevli;

    mapping(address => string) public katilimcilar;
    mapping(address => bool) public kayitliMi;
    mapping(address => bool) public girisYaptiMi;

    event KatilimciKaydoldu(address indexed uye, string takmaAd, uint256 sira);
    event GirisOnaylandi(address indexed uye, uint256 zaman);

    modifier sadeceGorevli() {
        require(msg.sender == gorevli, "Sadece etkinlik gorevlisi islem yapabilir");
        _;
    }

    constructor(string memory _etkinlikAdi, uint256 _maksimumKapasite) {
        require(_maksimumKapasite > 0, "Kapasite sifirdan buyuk olmali");
        etkinlikAdi = _etkinlikAdi;
        maksimumKapasite = _maksimumKapasite;
        gorevli = msg.sender;
    }

    function kayitOl(string calldata takmaAd) external {
        require(!kayitliMi[msg.sender], "Bu cuzdan zaten kayitli");
        require(katilimciSayisi < maksimumKapasite, "Etkinlik kapasitesi doldu");
        require(bytes(takmaAd).length > 0, "Takma ad bos olamaz");

        kayitliMi[msg.sender] = true;
        katilimcilar[msg.sender] = takmaAd;
        katilimciSayisi += 1;

        emit KatilimciKaydoldu(msg.sender, takmaAd, katilimciSayisi);
    }

    function girisOnayla(address uye) external sadeceGorevli {
        require(kayitliMi[uye], "Katilimci kayitli degil");
        require(!girisYaptiMi[uye], "Katilimci zaten giris yapti");

        girisYaptiMi[uye] = true;
        emit GirisOnaylandi(uye, block.timestamp);
    }
}