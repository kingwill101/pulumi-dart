import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The solutions of the engine.
enum EngineSolutionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  solutionTypeUnspecified("SOLUTION_TYPE_UNSPECIFIED"),
  solutionTypeRecommendation("SOLUTION_TYPE_RECOMMENDATION"),
  solutionTypeSearch("SOLUTION_TYPE_SEARCH"),
  solutionTypeChat("SOLUTION_TYPE_CHAT");

  static EngineSolutionType fromValue(String value) => switch (value) {
    "SOLUTION_TYPE_UNSPECIFIED" => .solutionTypeUnspecified,
    "SOLUTION_TYPE_RECOMMENDATION" => .solutionTypeRecommendation,
    "SOLUTION_TYPE_SEARCH" => .solutionTypeSearch,
    "SOLUTION_TYPE_CHAT" => .solutionTypeChat,
    _ => throw ArgumentError('Unknown EngineSolutionType value: $value'),
  };
}
