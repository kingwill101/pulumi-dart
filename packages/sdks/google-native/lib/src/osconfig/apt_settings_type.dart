import 'package:pulumi/pulumi.dart' as pulumi;

/// By changing the type to DIST, the patching is performed using `apt-get dist-upgrade` instead.
enum AptSettingsType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  dist("DIST"),
  upgrade("UPGRADE");

  static AptSettingsType fromValue(String value) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "DIST" => .dist,
    "UPGRADE" => .upgrade,
    _ => throw ArgumentError('Unknown AptSettingsType value: $value'),
  };
}
