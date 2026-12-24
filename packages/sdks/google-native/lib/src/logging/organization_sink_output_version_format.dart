import 'package:pulumi/pulumi.dart' as pulumi;

/// Deprecated. This field is unused.
enum OrganizationSinkOutputVersionFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  versionFormatUnspecified("VERSION_FORMAT_UNSPECIFIED"),
  v2("V2"),
  v1("V1");

  static OrganizationSinkOutputVersionFormat fromValue(String value) =>
      switch (value) {
        "VERSION_FORMAT_UNSPECIFIED" => .versionFormatUnspecified,
        "V2" => .v2,
        "V1" => .v1,
        _ => throw ArgumentError(
          'Unknown OrganizationSinkOutputVersionFormat value: $value',
        ),
      };
}
