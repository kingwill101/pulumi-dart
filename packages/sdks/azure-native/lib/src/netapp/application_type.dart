import 'package:pulumi/pulumi.dart' as pulumi;

/// Application Type
enum ApplicationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSAPHANA("SAP-HANA"),
  valueORACLE("ORACLE");

  static ApplicationType fromValue(String value) => switch (value) {
    "SAP-HANA" => .valueSAPHANA,
    "ORACLE" => .valueORACLE,
    _ => throw ArgumentError('Unknown ApplicationType value: $value'),
  };
}
