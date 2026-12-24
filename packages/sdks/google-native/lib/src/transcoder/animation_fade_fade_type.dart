import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Type of fade animation: `FADE_IN` or `FADE_OUT`.
enum AnimationFadeFadeType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  fadeTypeUnspecified("FADE_TYPE_UNSPECIFIED"),
  fadeIn("FADE_IN"),
  fadeOut("FADE_OUT");

  static AnimationFadeFadeType fromValue(String value) => switch (value) {
    "FADE_TYPE_UNSPECIFIED" => .fadeTypeUnspecified,
    "FADE_IN" => .fadeIn,
    "FADE_OUT" => .fadeOut,
    _ => throw ArgumentError('Unknown AnimationFadeFadeType value: $value'),
  };
}
