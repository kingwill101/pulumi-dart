import 'package:pulumi/pulumi.dart' as pulumi;

/// The operational status of the FlowProfile.
enum FlowProfileStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  obsolete("Obsolete"),
  enabled("Enabled");

  static FlowProfileStatus fromValue(String value) => switch (value) {
    "Obsolete" => .obsolete,
    "Enabled" => .enabled,
    _ => throw ArgumentError('Unknown FlowProfileStatus value: $value'),
  };
}
