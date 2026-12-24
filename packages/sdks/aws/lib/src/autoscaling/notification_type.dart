import 'package:pulumi/pulumi.dart' as pulumi;

/// See https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_NotificationConfiguration.html
enum NotificationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  instanceLaunch("autoscaling:EC2_INSTANCE_LAUNCH"),
  instanceTerminate("autoscaling:EC2_INSTANCE_TERMINATE"),
  instanceLaunchError("autoscaling:EC2_INSTANCE_LAUNCH_ERROR"),
  instanceTerminateError("autoscaling:EC2_INSTANCE_TERMINATE_ERROR"),
  testNotification("autoscaling:TEST_NOTIFICATION");

  static NotificationType fromValue(String value) => switch (value) {
    "autoscaling:EC2_INSTANCE_LAUNCH" => .instanceLaunch,
    "autoscaling:EC2_INSTANCE_TERMINATE" => .instanceTerminate,
    "autoscaling:EC2_INSTANCE_LAUNCH_ERROR" => .instanceLaunchError,
    "autoscaling:EC2_INSTANCE_TERMINATE_ERROR" => .instanceTerminateError,
    "autoscaling:TEST_NOTIFICATION" => .testNotification,
    _ => throw ArgumentError('Unknown NotificationType value: $value'),
  };
}
