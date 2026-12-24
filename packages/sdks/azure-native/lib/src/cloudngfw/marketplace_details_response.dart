// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// MarketplaceDetails of PAN Firewall resource
class const MarketplaceDetailsResponse({
  /// Marketplace Subscription Id
  required final pulumi.Input<String> marketplaceSubscriptionId,

  /// Marketplace Subscription Status
  final pulumi.Input<String?>? marketplaceSubscriptionStatus,

  /// Offer Id
  required final pulumi.Input<String> offerId,

  /// Publisher Id
  required final pulumi.Input<String> publisherId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'marketplaceSubscriptionId': marketplaceSubscriptionId,
      'marketplaceSubscriptionStatus': ?marketplaceSubscriptionStatus,
      'offerId': offerId,
      'publisherId': publisherId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      marketplaceSubscriptionId: pulumi.decodeInput(
        map['marketplaceSubscriptionId'],
        pulumi.decodeString,
      ),
      marketplaceSubscriptionStatus: pulumi.decodeOptionalInput(
        map['marketplaceSubscriptionStatus'],
        pulumi.decodeString,
      ),
      offerId: pulumi.decodeInput(map['offerId'], pulumi.decodeString),
      publisherId: pulumi.decodeInput(map['publisherId'], pulumi.decodeString),
    );
  }
}
