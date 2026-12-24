import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the SAP Product type.
enum SAPProductType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  eCC("ECC"),
  s4HANA("S4HANA"),
  other("Other");

  static SAPProductType fromValue(String value) => switch (value) {
    "ECC" => .eCC,
    "S4HANA" => .s4HANA,
    "Other" => .other,
    _ => throw ArgumentError('Unknown SAPProductType value: $value'),
  };
}
