import 'package:pulumi/pulumi.dart' as pulumi;

/// The EDIFACT frame setting decimal indicator.
enum EdifactDecimalIndicator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueComma("Comma"),
  valueDecimal("Decimal");

  static EdifactDecimalIndicator fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "Comma" => .valueComma,
    "Decimal" => .valueDecimal,
    _ => throw ArgumentError('Unknown EdifactDecimalIndicator value: $value'),
  };
}
