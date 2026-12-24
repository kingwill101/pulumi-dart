import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] Specifies the action type of the schedule
enum ScheduleActionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  createJob("CreateJob"),
  invokeBatchEndpoint("InvokeBatchEndpoint"),
  createMonitor("CreateMonitor");

  static ScheduleActionType fromValue(String value) => switch (value) {
    "CreateJob" => .createJob,
    "InvokeBatchEndpoint" => .invokeBatchEndpoint,
    "CreateMonitor" => .createMonitor,
    _ => throw ArgumentError('Unknown ScheduleActionType value: $value'),
  };
}
