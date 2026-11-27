// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract EtkinlikV1 {
    string public etkinlikAdi = "Quantum Blokzincir Atolyesi";
    mapping(address => string) public katilimcilar;

    function kayitOl(string calldata takmaAd) external {
        katilimcilar[msg.sender] = takmaAd;
    }
}