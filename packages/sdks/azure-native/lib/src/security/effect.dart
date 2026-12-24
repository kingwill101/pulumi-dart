import 'package:pulumi/pulumi.dart' as pulumi;

/// Expected effect of this assignment (Audit/Exempt/Attest)
enum Effect(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  audit("Audit"),
  exempt("Exempt"),
  attest("Attest");

  static Effect fromValue(String value) => switch (value) {
    "Audit" => .audit,
    "Exempt" => .exempt,
    "Attest" => .attest,
    _ => throw ArgumentError('Unknown Effect value: $value'),
  };
}
