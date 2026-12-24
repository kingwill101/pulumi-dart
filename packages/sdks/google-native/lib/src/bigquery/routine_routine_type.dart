import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The type of routine.
enum RoutineRoutineType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  routineTypeUnspecified("ROUTINE_TYPE_UNSPECIFIED"),
  scalarFunction("SCALAR_FUNCTION"),
  procedure("PROCEDURE"),
  tableValuedFunction("TABLE_VALUED_FUNCTION"),
  aggregateFunction("AGGREGATE_FUNCTION");

  static RoutineRoutineType fromValue(String value) => switch (value) {
    "ROUTINE_TYPE_UNSPECIFIED" => .routineTypeUnspecified,
    "SCALAR_FUNCTION" => .scalarFunction,
    "PROCEDURE" => .procedure,
    "TABLE_VALUED_FUNCTION" => .tableValuedFunction,
    "AGGREGATE_FUNCTION" => .aggregateFunction,
    _ => throw ArgumentError('Unknown RoutineRoutineType value: $value'),
  };
}
