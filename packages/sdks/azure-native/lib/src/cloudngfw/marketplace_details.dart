// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// MarketplaceDetails of PAN Firewall resource
class const MarketplaceDetails({
  /// Marketplace Subscription Status
  final pulumi.Input<dynamic>? marketplaceSubscriptionStatus,

  /// Offer Id
  required final pulumi.Input<String> offerId,

  /// Publisher Id
  required final pulumi.Input<String> publisherId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'marketplaceSubscriptionStatus': ?marketplaceSubscriptionStatus,
      'offerId': offerId,
      'publisherId': publisherId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      marketplaceSubscriptionStatus: pulumi.decodeOptionalInput(
        map['marketplaceSubscriptionStatus'],
        (value) => value,
      ),
      offerId: pulumi.decodeInput(map['offerId'], pulumi.decodeString),
      publisherId: pulumi.decodeInput(map['publisherId'], pulumi.decodeString),
    );
  }
}
