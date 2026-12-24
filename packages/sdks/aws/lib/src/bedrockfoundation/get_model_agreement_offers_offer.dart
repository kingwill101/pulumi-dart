// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_model_agreement_offers_offer_term_detail.dart';

class const GetModelAgreementOffersOffer({
  /// Offer ID for a model offer.
  required final pulumi.Input<String> offerId,

  /// Offer token.
  required final pulumi.Input<String> offerToken,

  /// Details about the terms of the offer. See `termDetails`.
  required final pulumi.Input<List<GetModelAgreementOffersOfferTermDetail>>
  termDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'offerId': offerId,
      'offerToken': offerToken,
      'termDetails':
          pulumi.Input.mapInputValue<
            List<GetModelAgreementOffersOfferTermDetail>,
            List<Map<String, dynamic>>
          >(
            termDetails,
            (value) =>
                pulumi.Input.encodeList<
                  GetModelAgreementOffersOfferTermDetail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      offerId: pulumi.decodeInput(map['offerId'], pulumi.decodeString),
      offerToken: pulumi.decodeInput(map['offerToken'], pulumi.decodeString),
      termDetails: pulumi.decodeInput(
        map['termDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          GetModelAgreementOffersOfferTermDetail.fromMap,
        ),
      ),
    );
  }
}
