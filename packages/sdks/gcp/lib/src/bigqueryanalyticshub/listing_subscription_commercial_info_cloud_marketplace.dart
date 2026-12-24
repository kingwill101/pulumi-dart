// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ListingSubscriptionCommercialInfoCloudMarketplace({
  /// (Output)
  /// Resource name of the Marketplace Order.
  final pulumi.Input<String?>? order,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'order': ?order};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeString),
    );
  }
}
