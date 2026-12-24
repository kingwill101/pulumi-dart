import 'package:pulumi/pulumi.dart' as pulumi;

/// The pointer location for this widget (also sometimes called a "tail")
enum TextStylePointerLocation(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  pointerLocationUnspecified("POINTER_LOCATION_UNSPECIFIED"),
  plTop("PL_TOP"),
  plRight("PL_RIGHT"),
  plBottom("PL_BOTTOM"),
  plLeft("PL_LEFT"),
  plTopLeft("PL_TOP_LEFT"),
  plTopRight("PL_TOP_RIGHT"),
  plRightTop("PL_RIGHT_TOP"),
  plRightBottom("PL_RIGHT_BOTTOM"),
  plBottomRight("PL_BOTTOM_RIGHT"),
  plBottomLeft("PL_BOTTOM_LEFT"),
  plLeftBottom("PL_LEFT_BOTTOM"),
  plLeftTop("PL_LEFT_TOP");

  static TextStylePointerLocation fromValue(String value) => switch (value) {
    "POINTER_LOCATION_UNSPECIFIED" => .pointerLocationUnspecified,
    "PL_TOP" => .plTop,
    "PL_RIGHT" => .plRight,
    "PL_BOTTOM" => .plBottom,
    "PL_LEFT" => .plLeft,
    "PL_TOP_LEFT" => .plTopLeft,
    "PL_TOP_RIGHT" => .plTopRight,
    "PL_RIGHT_TOP" => .plRightTop,
    "PL_RIGHT_BOTTOM" => .plRightBottom,
    "PL_BOTTOM_RIGHT" => .plBottomRight,
    "PL_BOTTOM_LEFT" => .plBottomLeft,
    "PL_LEFT_BOTTOM" => .plLeftBottom,
    "PL_LEFT_TOP" => .plLeftTop,
    _ => throw ArgumentError('Unknown TextStylePointerLocation value: $value'),
  };
}
