import 'package:pulumi/pulumi.dart' as pulumi;

/// Allow large file shares if sets to Enabled. It cannot be disabled once it is enabled.
enum LargeFileSharesState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueEnabled("Enabled");

  static LargeFileSharesState fromValue(String value) => switch (value) {
    "Disabled" => .valueDisabled,
    "Enabled" => .valueEnabled,
    _ => throw ArgumentError('Unknown LargeFileSharesState value: $value'),
  };
}
