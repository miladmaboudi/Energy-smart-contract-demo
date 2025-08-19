// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/*
Simple peer-to-peer energy trade contract (didactic demo).
This contract allows a seller to offer an energy bundle (kWh) at a price,
and a buyer to accept the offer and pay in Wei (or testnet ETH).
This is a minimal example and omits many production features (oracles, token integrations, dispute resolution).
*/

contract EnergyTrade {
    struct Offer {
        address payable seller;
        uint256 kWh;
        uint256 priceWei; // total price in wei
        bool active;
    }

    uint256 public nextOfferId = 1;
    mapping(uint256 => Offer) public offers;

    event OfferCreated(uint256 offerId, address seller, uint256 kWh, uint256 priceWei);
    event OfferAccepted(uint256 offerId, address buyer);
    event OfferCancelled(uint256 offerId);

    // Seller creates an offer
    function createOffer(uint256 kWh, uint256 priceWei) external returns (uint256) {
        require(kWh > 0, "kWh must be positive");
        require(priceWei > 0, "price must be positive");
        uint256 offerId = nextOfferId++;
        offers[offerId] = Offer(payable(msg.sender), kWh, priceWei, true);
        emit OfferCreated(offerId, msg.sender, kWh, priceWei);
        return offerId;
    }

    // Buyer accepts and pays the offer. Funds are forwarded to the seller.
    function acceptOffer(uint256 offerId) external payable {
        Offer storage off = offers[offerId];
        require(off.active, "offer not active");
        require(msg.value == off.priceWei, "incorrect payment amount");

        // mark inactive before transfer to avoid re-entrancy risk
        off.active = false;

        // forward funds to seller
        off.seller.transfer(msg.value);

        emit OfferAccepted(offerId, msg.sender);
    }

    // Seller can cancel their active offer and mark it inactive
    function cancelOffer(uint256 offerId) external {
        Offer storage off = offers[offerId];
        require(off.active, "offer not active");
        require(off.seller == msg.sender, "only seller can cancel");

        off.active = false;
        emit OfferCancelled(offerId);
    }

    // View helper
    function getOffer(uint256 offerId) external view returns (address, uint256, uint256, bool) {
        Offer storage off = offers[offerId];
        return (off.seller, off.kWh, off.priceWei, off.active);
    }
}
