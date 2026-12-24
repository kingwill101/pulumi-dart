import 'package:pulumi/pulumi.dart' as pulumi;

/// Run interval unit of task execution. This is a required field when ExecutionTrigger.properties.type is 'OnSchedule'; this property should not be present when ExecutionTrigger.properties.type is 'RunOnce'
enum IntervalUnit(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDays("Days");

  static IntervalUnit fromValue(String value) => switch (value) {
    "Days" => .valueDays,
    _ => throw ArgumentError('Unknown IntervalUnit value: $value'),
  };
}
