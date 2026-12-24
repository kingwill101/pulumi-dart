import 'package:pulumi/pulumi.dart' as pulumi;

/// This property should only be utilized when it is desired that the job be started immediately upon creation. Value may be JobStartTime, CustomTime, or LastOutputEventTime to indicate whether the starting point of the output event stream should start whenever the job is started, start at a custom user time stamp specified via the outputStartTime property, or start from the last event output time.
enum OutputStartMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueJobStartTime("JobStartTime"),
  valueCustomTime("CustomTime"),
  valueLastOutputEventTime("LastOutputEventTime");

  static OutputStartMode fromValue(String value) => switch (value) {
    "JobStartTime" => .valueJobStartTime,
    "CustomTime" => .valueCustomTime,
    "LastOutputEventTime" => .valueLastOutputEventTime,
    _ => throw ArgumentError('Unknown OutputStartMode value: $value'),
  };
}
