import 'package:pulumi/pulumi.dart' as pulumi;

/// Explains the reason for the release. Specify a value for this field only when creating a `SITE_DISABLE` type release.
enum ReleaseType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  deploy("DEPLOY"),
  rollback("ROLLBACK"),
  siteDisable("SITE_DISABLE");

  static ReleaseType fromValue(String value) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "DEPLOY" => .deploy,
    "ROLLBACK" => .rollback,
    "SITE_DISABLE" => .siteDisable,
    _ => throw ArgumentError('Unknown ReleaseType value: $value'),
  };
}
