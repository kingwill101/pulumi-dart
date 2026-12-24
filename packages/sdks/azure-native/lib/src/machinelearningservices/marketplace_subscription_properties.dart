// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MarketplaceSubscriptionProperties({
  /// [Required] Target Marketplace Model ID to create a Marketplace Subscription for.
  required final pulumi.Input<String> modelId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'modelId': modelId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      modelId: pulumi.decodeInput(map['modelId'], pulumi.decodeString),
    );
  }
}
