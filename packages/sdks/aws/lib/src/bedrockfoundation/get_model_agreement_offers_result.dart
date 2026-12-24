// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_model_agreement_offers_offer.dart';

/// Result data returned by getModelAgreementOffers.
class const GetModelAgreementOffersResult({
  final String? modelId,
  final String? offerType,

  /// List of the offers associated with the specified model. See `offers`.
  final List<GetModelAgreementOffersOffer>? offers,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'modelId': ?modelId,
      'offerType': ?offerType,
      'offers': ?switch (offers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetModelAgreementOffersOffer,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      modelId: pulumi.decodeOptional(map['modelId'], pulumi.decodeString),
      offerType: pulumi.decodeOptional(map['offerType'], pulumi.decodeString),
      offers: pulumi.decodeOptional(
        map['offers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetModelAgreementOffersOffer.fromMap,
        ),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
