// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MaintenanceWindowTaskTaskInvocationParametersRunCommandParametersNotificationConfig({
  /// ARN for a Simple Notification Service (SNS) topic. Run Command pushes notifications about command status changes to this topic.
  final pulumi.Input<String?>? notificationArn,

  /// The different events for which you can receive notifications. Valid values: `All`, `InProgress`, `Success`, `TimedOut`, `Cancelled`, and `Failed`
  final pulumi.Input<List<String>?>? notificationEvents,

  /// When specified with `Command`, receive notification when the status of a command changes. When specified with `Invocation`, for commands sent to multiple instances, receive notification on a per-instance basis when the status of a command changes. Valid values: `Command` and `Invocation`
  final pulumi.Input<String?>? notificationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'notificationArn': ?notificationArn,
      'notificationEvents': ?notificationEvents,
      'notificationType': ?notificationType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      notificationArn: pulumi.decodeOptionalInput(
        map['notificationArn'],
        pulumi.decodeString,
      ),
      notificationEvents: pulumi.decodeOptionalInput(
        map['notificationEvents'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notificationType: pulumi.decodeOptionalInput(
        map['notificationType'],
        pulumi.decodeString,
      ),
    );
  }
}
