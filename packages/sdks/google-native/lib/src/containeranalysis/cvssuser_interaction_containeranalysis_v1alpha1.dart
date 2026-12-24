import 'package:pulumi/pulumi.dart' as pulumi;

/// Defined in CVSS v3
enum CVSSUserInteractionContaineranalysisV1alpha1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  userInteractionUnspecified("USER_INTERACTION_UNSPECIFIED"),
  userInteractionNone("USER_INTERACTION_NONE"),
  userInteractionRequired("USER_INTERACTION_REQUIRED");

  static CVSSUserInteractionContaineranalysisV1alpha1 fromValue(String value) =>
      switch (value) {
        "USER_INTERACTION_UNSPECIFIED" => .userInteractionUnspecified,
        "USER_INTERACTION_NONE" => .userInteractionNone,
        "USER_INTERACTION_REQUIRED" => .userInteractionRequired,
        _ => throw ArgumentError(
          'Unknown CVSSUserInteractionContaineranalysisV1alpha1 value: $value',
        ),
      };
}
