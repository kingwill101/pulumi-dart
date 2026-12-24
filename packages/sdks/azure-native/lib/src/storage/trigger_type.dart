import 'package:pulumi/pulumi.dart' as pulumi;

/// The trigger type of the storage task assignment execution
enum TriggerType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueRunOnce("RunOnce"),
  valueOnSchedule("OnSchedule");

  static TriggerType fromValue(String value) => switch (value) {
    "RunOnce" => .valueRunOnce,
    "OnSchedule" => .valueOnSchedule,
    _ => throw ArgumentError('Unknown TriggerType value: $value'),
  };
}
