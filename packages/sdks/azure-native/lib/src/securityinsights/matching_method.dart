import 'package:pulumi/pulumi.dart' as pulumi;

/// Grouping matching method. When method is Selected at least one of groupByEntities, groupByAlertDetails, groupByCustomDetails must be provided and not empty.
enum MatchingMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAllEntities("AllEntities"),
  valueAnyAlert("AnyAlert"),
  valueSelected("Selected");

  static MatchingMethod fromValue(String value) => switch (value) {
    "AllEntities" => .valueAllEntities,
    "AnyAlert" => .valueAnyAlert,
    "Selected" => .valueSelected,
    _ => throw ArgumentError('Unknown MatchingMethod value: $value'),
  };
}
