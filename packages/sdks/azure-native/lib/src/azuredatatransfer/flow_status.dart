import 'package:pulumi/pulumi.dart' as pulumi;

/// Status of the current flow
enum FlowStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static FlowStatus fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown FlowStatus value: $value'),
  };
}
