import 'package:pulumi/pulumi.dart' as pulumi;

/// By changing the type to DIST, the patching is performed using `apt-get dist-upgrade` instead.
enum AptSettingsTypeOsconfigV1beta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  dist("DIST"),
  upgrade("UPGRADE");

  static AptSettingsTypeOsconfigV1beta fromValue(String value) =>
      switch (value) {
        "TYPE_UNSPECIFIED" => .typeUnspecified,
        "DIST" => .dist,
        "UPGRADE" => .upgrade,
        _ => throw ArgumentError(
          'Unknown AptSettingsTypeOsconfigV1beta value: $value',
        ),
      };
}
