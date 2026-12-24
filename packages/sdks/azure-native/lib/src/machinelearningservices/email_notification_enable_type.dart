import 'package:pulumi/pulumi.dart' as pulumi;

/// Enum to determine the email notification type.
enum EmailNotificationEnableType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  jobCompleted("JobCompleted"),
  jobFailed("JobFailed"),
  jobCancelled("JobCancelled");

  static EmailNotificationEnableType fromValue(String value) => switch (value) {
    "JobCompleted" => .jobCompleted,
    "JobFailed" => .jobFailed,
    "JobCancelled" => .jobCancelled,
    _ => throw ArgumentError(
      'Unknown EmailNotificationEnableType value: $value',
    ),
  };
}
