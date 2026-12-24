import 'package:pulumi/pulumi.dart' as pulumi;

/// The current deployment state of schedule.
enum ScheduleProvisioningState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  completed("Completed"),
  provisioning("Provisioning"),
  failed("Failed");

  static ScheduleProvisioningState fromValue(String value) => switch (value) {
    "Completed" => .completed,
    "Provisioning" => .provisioning,
    "Failed" => .failed,
    _ => throw ArgumentError('Unknown ScheduleProvisioningState value: $value'),
  };
}
