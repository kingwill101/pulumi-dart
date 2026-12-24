import 'package:pulumi/pulumi.dart' as pulumi;

/// Flag to define if the user allows for crash dump collection.
enum AllowCrashDumpCollection(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static AllowCrashDumpCollection fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown AllowCrashDumpCollection value: $value'),
  };
}
