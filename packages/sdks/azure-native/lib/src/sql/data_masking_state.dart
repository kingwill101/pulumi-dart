import 'package:pulumi/pulumi.dart' as pulumi;

/// The state of the data masking policy.
enum DataMaskingState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static DataMaskingState fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown DataMaskingState value: $value'),
  };
}
