import 'package:pulumi/pulumi.dart' as pulumi;

enum CVSSv3UserInteractionContaineranalysisV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  userInteractionUnspecified("USER_INTERACTION_UNSPECIFIED"),
  userInteractionNone("USER_INTERACTION_NONE"),
  userInteractionRequired("USER_INTERACTION_REQUIRED");

  static CVSSv3UserInteractionContaineranalysisV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "USER_INTERACTION_UNSPECIFIED" => .userInteractionUnspecified,
    "USER_INTERACTION_NONE" => .userInteractionNone,
    "USER_INTERACTION_REQUIRED" => .userInteractionRequired,
    _ => throw ArgumentError(
      'Unknown CVSSv3UserInteractionContaineranalysisV1beta1 value: $value',
    ),
  };
}
