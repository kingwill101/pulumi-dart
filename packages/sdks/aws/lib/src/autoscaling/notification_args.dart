// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'notification_type.dart';

/// {@template pulumi_autoscaling_notification_notification_args_doc}
/// The set of arguments for Notification.
/// {@endtemplate}
/// {@macro pulumi_autoscaling_notification_notification_args_doc}
class const NotificationArgs({
  /// List of Auto Scaling group Names
  required final pulumi.Input<List<String>> groupNames,

  /// List of Notification Types that trigger
  /// notifications. Acceptable values are documented [in the AWS documentation here](https://docs.aws.amazon.com/AutoScaling/latest/APIReference/API_NotificationConfiguration.html)
  required final pulumi.Input<List<NotificationType>> notifications,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Topic ARN for notifications to be sent through
  required final pulumi.Input<String> topicArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupNames': groupNames,
      'notifications':
          pulumi.Input.mapInputValue<List<NotificationType>, List<String>>(
            notifications,
            (value) => pulumi.Input.encodeList<NotificationType, String>(
              value,
              (value) => value.wireValue,
            ),
          ),
      'region': ?region,
      'topicArn': topicArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupNames: pulumi.decodeInput(
        map['groupNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notifications: pulumi.decodeInput(
        map['notifications'],
        (value) => pulumi.decodeEnumList(value, NotificationType.fromValue),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      topicArn: pulumi.decodeInput(map['topicArn'], pulumi.decodeString),
    );
  }
}
