// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'delivery_config_delivery_requirement.dart';

/// The settings for a subscription's message delivery.
class const DeliveryConfig({
  /// The DeliveryRequirement for this subscription.
  final pulumi.Input<DeliveryConfigDeliveryRequirement?>? deliveryRequirement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deliveryRequirement':
          ?pulumi.Input.mapOptionalInputValue<
            DeliveryConfigDeliveryRequirement,
            String
          >(deliveryRequirement, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deliveryRequirement: pulumi.decodeEnumOptionalInput(
        map['deliveryRequirement'],
        DeliveryConfigDeliveryRequirement.fromValue,
      ),
    );
  }
}
