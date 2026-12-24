import 'package:pulumi/pulumi.dart' as pulumi;

/// Workload item type of the item for which intent is to be set
enum WorkloadItemType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInvalid("Invalid"),
  valueSQLInstance("SQLInstance"),
  valueSQLDataBase("SQLDataBase"),
  valueSAPHanaSystem("SAPHanaSystem"),
  valueSAPHanaDatabase("SAPHanaDatabase"),
  valueSAPAseSystem("SAPAseSystem"),
  valueSAPAseDatabase("SAPAseDatabase"),
  valueSAPHanaDBInstance("SAPHanaDBInstance");

  static WorkloadItemType fromValue(String value) => switch (value) {
    "Invalid" => .valueInvalid,
    "SQLInstance" => .valueSQLInstance,
    "SQLDataBase" => .valueSQLDataBase,
    "SAPHanaSystem" => .valueSAPHanaSystem,
    "SAPHanaDatabase" => .valueSAPHanaDatabase,
    "SAPAseSystem" => .valueSAPAseSystem,
    "SAPAseDatabase" => .valueSAPAseDatabase,
    "SAPHanaDBInstance" => .valueSAPHanaDBInstance,
    _ => throw ArgumentError('Unknown WorkloadItemType value: $value'),
  };
}
