import 'package:pulumi/pulumi.dart' as pulumi;

/// The DeliveryRequirement for this subscription.
enum DeliveryConfigDeliveryRequirement(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  deliveryRequirementUnspecified("DELIVERY_REQUIREMENT_UNSPECIFIED"),
  deliverImmediately("DELIVER_IMMEDIATELY"),
  deliverAfterStored("DELIVER_AFTER_STORED");

  static DeliveryConfigDeliveryRequirement fromValue(String value) =>
      switch (value) {
        "DELIVERY_REQUIREMENT_UNSPECIFIED" => .deliveryRequirementUnspecified,
        "DELIVER_IMMEDIATELY" => .deliverImmediately,
        "DELIVER_AFTER_STORED" => .deliverAfterStored,
        _ => throw ArgumentError(
          'Unknown DeliveryConfigDeliveryRequirement value: $value',
        ),
      };
}
