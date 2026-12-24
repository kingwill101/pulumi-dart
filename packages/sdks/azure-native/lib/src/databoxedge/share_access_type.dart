import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of access to be allowed for the user.
enum ShareAccessType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueChange("Change"),
  valueRead("Read"),
  valueCustom("Custom");

  static ShareAccessType fromValue(String value) => switch (value) {
    "Change" => .valueChange,
    "Read" => .valueRead,
    "Custom" => .valueCustom,
    _ => throw ArgumentError('Unknown ShareAccessType value: $value'),
  };
}
