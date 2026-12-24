// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The settings for a subscription's message delivery.
class const DeliveryConfigResponse({
  /// The DeliveryRequirement for this subscription.
  required final pulumi.Input<String> deliveryRequirement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'deliveryRequirement': deliveryRequirement};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deliveryRequirement: pulumi.decodeInput(
        map['deliveryRequirement'],
        pulumi.decodeString,
      ),
    );
  }
}
