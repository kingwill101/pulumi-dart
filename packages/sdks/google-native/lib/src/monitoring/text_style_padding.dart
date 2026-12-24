import 'package:pulumi/pulumi.dart' as pulumi;

/// The amount of padding around the widget
enum TextStylePadding(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  paddingSizeUnspecified("PADDING_SIZE_UNSPECIFIED"),
  pExtraSmall("P_EXTRA_SMALL"),
  pSmall("P_SMALL"),
  pMedium("P_MEDIUM"),
  pLarge("P_LARGE"),
  pExtraLarge("P_EXTRA_LARGE");

  static TextStylePadding fromValue(String value) => switch (value) {
    "PADDING_SIZE_UNSPECIFIED" => .paddingSizeUnspecified,
    "P_EXTRA_SMALL" => .pExtraSmall,
    "P_SMALL" => .pSmall,
    "P_MEDIUM" => .pMedium,
    "P_LARGE" => .pLarge,
    "P_EXTRA_LARGE" => .pExtraLarge,
    _ => throw ArgumentError('Unknown TextStylePadding value: $value'),
  };
}
