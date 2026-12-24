import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of deadline the scheduled action is supposed to follow for the schedule. If no value is passed, it will default to InitiateAt.
enum DeadlineType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("Unknown"),
  initiateAt("InitiateAt"),
  completeBy("CompleteBy");

  static DeadlineType fromValue(String value) => switch (value) {
    "Unknown" => .unknown,
    "InitiateAt" => .initiateAt,
    "CompleteBy" => .completeBy,
    _ => throw ArgumentError('Unknown DeadlineType value: $value'),
  };
}
