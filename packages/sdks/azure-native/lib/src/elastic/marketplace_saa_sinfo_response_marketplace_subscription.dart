import 'package:pulumi/pulumi.dart' as pulumi;

/// Marketplace Subscription
class const MarketplaceSaaSInfoResponseMarketplaceSubscription({
  /// Marketplace Subscription Id. This is a GUID-formatted string.
  final pulumi.Input<String?>? id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString));
  }
}
