import 'package:pulumi/pulumi.dart' as pulumi;

/// The status of the schedule. Whether active or not. If inactive, the report's scheduled execution is paused.
enum StatusType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueActive("Active"),
  valueInactive("Inactive");

  static StatusType fromValue(String value) => switch (value) {
    "Active" => .valueActive,
    "Inactive" => .valueInactive,
    _ => throw ArgumentError('Unknown StatusType value: $value'),
  };
}
