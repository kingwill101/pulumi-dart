import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of support
enum SupportType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSupplementalServicing("SupplementalServicing"),
  valuePremiumAssurance("PremiumAssurance");

  static SupportType fromValue(String value) => switch (value) {
    "SupplementalServicing" => .valueSupplementalServicing,
    "PremiumAssurance" => .valuePremiumAssurance,
    _ => throw ArgumentError('Unknown SupportType value: $value'),
  };
}
