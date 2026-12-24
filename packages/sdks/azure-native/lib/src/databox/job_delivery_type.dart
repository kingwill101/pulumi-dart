import 'package:pulumi/pulumi.dart' as pulumi;

/// Delivery type of Job.
enum JobDeliveryType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNonScheduled("NonScheduled"),
  valueScheduled("Scheduled");

  static JobDeliveryType fromValue(String value) => switch (value) {
    "NonScheduled" => .valueNonScheduled,
    "Scheduled" => .valueScheduled,
    _ => throw ArgumentError('Unknown JobDeliveryType value: $value'),
  };
}
