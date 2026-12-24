import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the license core type (pCore or vCore).
enum LicenseCoreType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePCore("pCore"),
  valueVCore("vCore");

  static LicenseCoreType fromValue(String value) => switch (value) {
    "pCore" => .valuePCore,
    "vCore" => .valueVCore,
    _ => throw ArgumentError('Unknown LicenseCoreType value: $value'),
  };
}
