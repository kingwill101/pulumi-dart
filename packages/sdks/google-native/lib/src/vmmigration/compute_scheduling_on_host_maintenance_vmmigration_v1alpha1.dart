import 'package:pulumi/pulumi.dart' as pulumi;

/// How the instance should behave when the host machine undergoes maintenance that may temporarily impact instance performance.
enum ComputeSchedulingOnHostMaintenanceVmmigrationV1alpha1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  onHostMaintenanceUnspecified("ON_HOST_MAINTENANCE_UNSPECIFIED"),
  terminate("TERMINATE"),
  migrate("MIGRATE");

  static ComputeSchedulingOnHostMaintenanceVmmigrationV1alpha1 fromValue(
    String value,
  ) => switch (value) {
    "ON_HOST_MAINTENANCE_UNSPECIFIED" => .onHostMaintenanceUnspecified,
    "TERMINATE" => .terminate,
    "MIGRATE" => .migrate,
    _ => throw ArgumentError(
      'Unknown ComputeSchedulingOnHostMaintenanceVmmigrationV1alpha1 value: $value',
    ),
  };
}
