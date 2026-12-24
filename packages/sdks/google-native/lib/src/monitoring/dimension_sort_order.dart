import 'package:pulumi/pulumi.dart' as pulumi;

/// The sort order applied to the sort column.
enum DimensionSortOrder(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sortOrderUnspecified("SORT_ORDER_UNSPECIFIED"),
  sortOrderNone("SORT_ORDER_NONE"),
  sortOrderAscending("SORT_ORDER_ASCENDING"),
  sortOrderDescending("SORT_ORDER_DESCENDING");

  static DimensionSortOrder fromValue(String value) => switch (value) {
    "SORT_ORDER_UNSPECIFIED" => .sortOrderUnspecified,
    "SORT_ORDER_NONE" => .sortOrderNone,
    "SORT_ORDER_ASCENDING" => .sortOrderAscending,
    "SORT_ORDER_DESCENDING" => .sortOrderDescending,
    _ => throw ArgumentError('Unknown DimensionSortOrder value: $value'),
  };
}
