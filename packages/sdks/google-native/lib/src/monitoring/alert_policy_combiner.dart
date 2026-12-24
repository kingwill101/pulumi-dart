import 'package:pulumi/pulumi.dart' as pulumi;

/// How to combine the results of multiple conditions to determine if an incident should be opened. If condition_time_series_query_language is present, this must be COMBINE_UNSPECIFIED.
enum AlertPolicyCombiner(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  combineUnspecified("COMBINE_UNSPECIFIED"),
  and("AND"),
  or("OR"),
  andWithMatchingResource("AND_WITH_MATCHING_RESOURCE");

  static AlertPolicyCombiner fromValue(String value) => switch (value) {
    "COMBINE_UNSPECIFIED" => .combineUnspecified,
    "AND" => .and,
    "OR" => .or,
    "AND_WITH_MATCHING_RESOURCE" => .andWithMatchingResource,
    _ => throw ArgumentError('Unknown AlertPolicyCombiner value: $value'),
  };
}
