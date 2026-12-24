// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LiteSubscriptionDeliveryConfig({
  /// When this subscription should send messages to subscribers relative to messages persistence in storage.
  /// Possible values are: `DELIVER_IMMEDIATELY`, `DELIVER_AFTER_STORED`, `DELIVERY_REQUIREMENT_UNSPECIFIED`.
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
