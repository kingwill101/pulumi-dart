import 'package:pulumi/pulumi.dart' as pulumi;

/// Flag indicating whether a CIFS change notification is enabled for the cache.
enum CifsChangeNotifyState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  enabled("Enabled");

  static CifsChangeNotifyState fromValue(String value) => switch (value) {
    "Disabled" => .disabled,
    "Enabled" => .enabled,
    _ => throw ArgumentError('Unknown CifsChangeNotifyState value: $value'),
  };
}
