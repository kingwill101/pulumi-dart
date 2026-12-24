import 'package:pulumi/pulumi.dart' as pulumi;

enum ControlSearchSolutionUseCaseItemRetailV2alpha(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  searchSolutionUseCaseUnspecified("SEARCH_SOLUTION_USE_CASE_UNSPECIFIED"),
  searchSolutionUseCaseSearch("SEARCH_SOLUTION_USE_CASE_SEARCH"),
  searchSolutionUseCaseBrowse("SEARCH_SOLUTION_USE_CASE_BROWSE");

  static ControlSearchSolutionUseCaseItemRetailV2alpha fromValue(
    String value,
  ) => switch (value) {
    "SEARCH_SOLUTION_USE_CASE_UNSPECIFIED" => .searchSolutionUseCaseUnspecified,
    "SEARCH_SOLUTION_USE_CASE_SEARCH" => .searchSolutionUseCaseSearch,
    "SEARCH_SOLUTION_USE_CASE_BROWSE" => .searchSolutionUseCaseBrowse,
    _ => throw ArgumentError(
      'Unknown ControlSearchSolutionUseCaseItemRetailV2alpha value: $value',
    ),
  };
}
