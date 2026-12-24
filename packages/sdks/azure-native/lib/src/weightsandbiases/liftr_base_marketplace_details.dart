// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'liftr_base_offer_details.dart';

/// Marketplace details for an organization
class const LiftrBaseMarketplaceDetails({
  /// Offer details for the marketplace that is selected by the user
  required final pulumi.Input<LiftrBaseOfferDetails> offerDetails,

  /// Azure subscription id for the the marketplace offer is purchased from
  final pulumi.Input<String?>? subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'offerDetails':
          pulumi.Input.mapInputValue<
            LiftrBaseOfferDetails,
            Map<String, dynamic>
          >(offerDetails, (value) => value.toMap()),
      'subscriptionId': ?subscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      offerDetails: pulumi.decodeObjectInput(
        map['offerDetails'],
        LiftrBaseOfferDetails.fromMap,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
