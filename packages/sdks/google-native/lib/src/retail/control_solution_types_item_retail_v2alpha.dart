import 'package:pulumi/pulumi.dart' as pulumi;

enum ControlSolutionTypesItemRetailV2alpha(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  solutionTypeUnspecified("SOLUTION_TYPE_UNSPECIFIED"),
  solutionTypeRecommendation("SOLUTION_TYPE_RECOMMENDATION"),
  solutionTypeSearch("SOLUTION_TYPE_SEARCH");

  static ControlSolutionTypesItemRetailV2alpha fromValue(String value) =>
      switch (value) {
        "SOLUTION_TYPE_UNSPECIFIED" => .solutionTypeUnspecified,
        "SOLUTION_TYPE_RECOMMENDATION" => .solutionTypeRecommendation,
        "SOLUTION_TYPE_SEARCH" => .solutionTypeSearch,
        _ => throw ArgumentError(
          'Unknown ControlSolutionTypesItemRetailV2alpha value: $value',
        ),
      };
}
