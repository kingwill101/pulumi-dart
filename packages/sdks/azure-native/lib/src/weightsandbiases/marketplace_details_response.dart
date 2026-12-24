// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'offer_details_response.dart';

/// Marketplace details for an organization
class const MarketplaceDetailsResponse({
  /// Offer details for the marketplace that is selected by the user
  required final pulumi.Input<OfferDetailsResponse> offerDetails,

  /// Azure subscription id for the the marketplace offer is purchased from
  final pulumi.Input<String?>? subscriptionId,

  /// Marketplace subscription status
  required final pulumi.Input<String> subscriptionStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'offerDetails':
          pulumi.Input.mapInputValue<
            OfferDetailsResponse,
            Map<String, dynamic>
          >(offerDetails, (value) => value.toMap()),
      'subscriptionId': ?subscriptionId,
      'subscriptionStatus': subscriptionStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      offerDetails: pulumi.decodeObjectInput(
        map['offerDetails'],
        OfferDetailsResponse.fromMap,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      subscriptionStatus: pulumi.decodeInput(
        map['subscriptionStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
