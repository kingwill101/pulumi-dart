import 'package:pulumi/pulumi.dart' as pulumi;

enum CVSSUserInteraction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  userInteractionUnspecified("USER_INTERACTION_UNSPECIFIED"),
  userInteractionNone("USER_INTERACTION_NONE"),
  userInteractionRequired("USER_INTERACTION_REQUIRED");

  static CVSSUserInteraction fromValue(String value) => switch (value) {
    "USER_INTERACTION_UNSPECIFIED" => .userInteractionUnspecified,
    "USER_INTERACTION_NONE" => .userInteractionNone,
    "USER_INTERACTION_REQUIRED" => .userInteractionRequired,
    _ => throw ArgumentError('Unknown CVSSUserInteraction value: $value'),
  };
}
