import 'package:pulumi/pulumi.dart' as pulumi;

/// Chart type of the main view in Cost Analysis. Required.
enum ChartType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueArea("Area"),
  valueLine("Line"),
  valueStackedColumn("StackedColumn"),
  valueGroupedColumn("GroupedColumn"),
  valueTable("Table");

  static ChartType fromValue(String value) => switch (value) {
    "Area" => .valueArea,
    "Line" => .valueLine,
    "StackedColumn" => .valueStackedColumn,
    "GroupedColumn" => .valueGroupedColumn,
    "Table" => .valueTable,
    _ => throw ArgumentError('Unknown ChartType value: $value'),
  };
}
