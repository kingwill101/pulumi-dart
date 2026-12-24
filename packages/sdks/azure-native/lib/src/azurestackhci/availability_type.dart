import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates the way the update content can be downloaded.
enum AvailabilityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLocal("Local"),
  valueOnline("Online"),
  valueNotify("Notify");

  static AvailabilityType fromValue(String value) => switch (value) {
    "Local" => .valueLocal,
    "Online" => .valueOnline,
    "Notify" => .valueNotify,
    _ => throw ArgumentError('Unknown AvailabilityType value: $value'),
  };
}
