import 'package:pulumi/pulumi.dart' as pulumi;

/// Base profile type for text transformation.
enum TextConfigProfileType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  profileTypeUnspecified("PROFILE_TYPE_UNSPECIFIED"),
  empty("EMPTY"),
  basic("BASIC");

  static TextConfigProfileType fromValue(String value) => switch (value) {
    "PROFILE_TYPE_UNSPECIFIED" => .profileTypeUnspecified,
    "EMPTY" => .empty,
    "BASIC" => .basic,
    _ => throw ArgumentError('Unknown TextConfigProfileType value: $value'),
  };
}
