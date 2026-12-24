import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the routine.
enum GoogleCloudDatacatalogV1RoutineSpecRoutineType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  routineTypeUnspecified("ROUTINE_TYPE_UNSPECIFIED"),
  scalarFunction("SCALAR_FUNCTION"),
  procedure("PROCEDURE");

  static GoogleCloudDatacatalogV1RoutineSpecRoutineType fromValue(
    String value,
  ) => switch (value) {
    "ROUTINE_TYPE_UNSPECIFIED" => .routineTypeUnspecified,
    "SCALAR_FUNCTION" => .scalarFunction,
    "PROCEDURE" => .procedure,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDatacatalogV1RoutineSpecRoutineType value: $value',
    ),
  };
}
