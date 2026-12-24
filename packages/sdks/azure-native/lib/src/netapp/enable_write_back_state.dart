import 'package:pulumi/pulumi.dart' as pulumi;

/// Flag indicating whether writeback is enabled for the cache.
enum EnableWriteBackState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  enabled("Enabled");

  static EnableWriteBackState fromValue(String value) => switch (value) {
    "Disabled" => .disabled,
    "Enabled" => .enabled,
    _ => throw ArgumentError('Unknown EnableWriteBackState value: $value'),
  };
}
