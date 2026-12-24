import 'package:pulumi/pulumi.dart' as pulumi;

/// Operator for process name filter
enum ProcessNameFilterOperator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  contains("contains"),
  notContains("notContains");

  static ProcessNameFilterOperator fromValue(String value) => switch (value) {
    "contains" => .contains,
    "notContains" => .notContains,
    _ => throw ArgumentError('Unknown ProcessNameFilterOperator value: $value'),
  };
}
