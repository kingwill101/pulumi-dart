import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether to enable incremental data refresh.
enum IncrementalDataRefresh(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static IncrementalDataRefresh fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown IncrementalDataRefresh value: $value'),
  };
}
