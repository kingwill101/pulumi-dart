import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The edition of the given Cloud SQL instance.
enum CloudSqlSettingsEdition(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  editionUnspecified("EDITION_UNSPECIFIED"),
  enterprise("ENTERPRISE"),
  enterprisePlus("ENTERPRISE_PLUS");

  static CloudSqlSettingsEdition fromValue(String value) => switch (value) {
    "EDITION_UNSPECIFIED" => .editionUnspecified,
    "ENTERPRISE" => .enterprise,
    "ENTERPRISE_PLUS" => .enterprisePlus,
    _ => throw ArgumentError('Unknown CloudSqlSettingsEdition value: $value'),
  };
}
