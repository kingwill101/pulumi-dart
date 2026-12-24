import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The edition of the instance.
enum SettingsEditionSqladminV1beta4(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  editionUnspecified("EDITION_UNSPECIFIED"),
  enterprise("ENTERPRISE"),
  enterprisePlus("ENTERPRISE_PLUS");

  static SettingsEditionSqladminV1beta4 fromValue(String value) =>
      switch (value) {
        "EDITION_UNSPECIFIED" => .editionUnspecified,
        "ENTERPRISE" => .enterprise,
        "ENTERPRISE_PLUS" => .enterprisePlus,
        _ => throw ArgumentError(
          'Unknown SettingsEditionSqladminV1beta4 value: $value',
        ),
      };
}
