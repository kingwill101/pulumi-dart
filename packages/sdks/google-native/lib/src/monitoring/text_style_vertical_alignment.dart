import 'package:pulumi/pulumi.dart' as pulumi;

/// The vertical alignment of both the title and content
enum TextStyleVerticalAlignment(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  verticalAlignmentUnspecified("VERTICAL_ALIGNMENT_UNSPECIFIED"),
  vTop("V_TOP"),
  vCenter("V_CENTER"),
  vBottom("V_BOTTOM");

  static TextStyleVerticalAlignment fromValue(String value) => switch (value) {
    "VERTICAL_ALIGNMENT_UNSPECIFIED" => .verticalAlignmentUnspecified,
    "V_TOP" => .vTop,
    "V_CENTER" => .vCenter,
    "V_BOTTOM" => .vBottom,
    _ => throw ArgumentError(
      'Unknown TextStyleVerticalAlignment value: $value',
    ),
  };
}
