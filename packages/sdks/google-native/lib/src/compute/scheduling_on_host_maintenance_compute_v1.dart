import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the maintenance behavior for this instance. For standard instances, the default behavior is MIGRATE. For preemptible instances, the default and only possible behavior is TERMINATE. For more information, see Set VM host maintenance policy.
enum SchedulingOnHostMaintenanceComputeV1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  migrate("MIGRATE"),
  terminate("TERMINATE");

  static SchedulingOnHostMaintenanceComputeV1 fromValue(String value) =>
      switch (value) {
        "MIGRATE" => .migrate,
        "TERMINATE" => .terminate,
        _ => throw ArgumentError(
          'Unknown SchedulingOnHostMaintenanceComputeV1 value: $value',
        ),
      };
}
