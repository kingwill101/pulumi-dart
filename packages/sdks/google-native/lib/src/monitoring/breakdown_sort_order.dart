import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The sort order is applied to the values of the breakdown column.
enum BreakdownSortOrder(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sortOrderUnspecified("SORT_ORDER_UNSPECIFIED"),
  sortOrderNone("SORT_ORDER_NONE"),
  sortOrderAscending("SORT_ORDER_ASCENDING"),
  sortOrderDescending("SORT_ORDER_DESCENDING");

  static BreakdownSortOrder fromValue(String value) => switch (value) {
    "SORT_ORDER_UNSPECIFIED" => .sortOrderUnspecified,
    "SORT_ORDER_NONE" => .sortOrderNone,
    "SORT_ORDER_ASCENDING" => .sortOrderAscending,
    "SORT_ORDER_DESCENDING" => .sortOrderDescending,
    _ => throw ArgumentError('Unknown BreakdownSortOrder value: $value'),
  };
}
