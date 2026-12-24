import 'package:pulumi/pulumi.dart' as pulumi;

/// The horizontal alignment of both the title and content
enum TextStyleHorizontalAlignment(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  horizontalAlignmentUnspecified("HORIZONTAL_ALIGNMENT_UNSPECIFIED"),
  hLeft("H_LEFT"),
  hCenter("H_CENTER"),
  hRight("H_RIGHT");

  static TextStyleHorizontalAlignment fromValue(String value) =>
      switch (value) {
        "HORIZONTAL_ALIGNMENT_UNSPECIFIED" => .horizontalAlignmentUnspecified,
        "H_LEFT" => .hLeft,
        "H_CENTER" => .hCenter,
        "H_RIGHT" => .hRight,
        _ => throw ArgumentError(
          'Unknown TextStyleHorizontalAlignment value: $value',
        ),
      };
}
