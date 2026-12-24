import 'package:pulumi/pulumi.dart' as pulumi;

/// A predefined masking expression.
enum DataMaskingPolicyPredefinedExpression(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  predefinedExpressionUnspecified("PREDEFINED_EXPRESSION_UNSPECIFIED"),
  sha256("SHA256"),
  alwaysNull("ALWAYS_NULL"),
  defaultMaskingValue("DEFAULT_MASKING_VALUE"),
  lastFourCharacters("LAST_FOUR_CHARACTERS"),
  firstFourCharacters("FIRST_FOUR_CHARACTERS"),
  emailMask("EMAIL_MASK"),
  dateYearMask("DATE_YEAR_MASK");

  static DataMaskingPolicyPredefinedExpression fromValue(String value) =>
      switch (value) {
        "PREDEFINED_EXPRESSION_UNSPECIFIED" => .predefinedExpressionUnspecified,
        "SHA256" => .sha256,
        "ALWAYS_NULL" => .alwaysNull,
        "DEFAULT_MASKING_VALUE" => .defaultMaskingValue,
        "LAST_FOUR_CHARACTERS" => .lastFourCharacters,
        "FIRST_FOUR_CHARACTERS" => .firstFourCharacters,
        "EMAIL_MASK" => .emailMask,
        "DATE_YEAR_MASK" => .dateYearMask,
        _ => throw ArgumentError(
          'Unknown DataMaskingPolicyPredefinedExpression value: $value',
        ),
      };
}
