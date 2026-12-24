// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'notification_type.dart';

/// Input properties used for looking up and filtering Notification resources.
class const NotificationState({
  /// List of Auto Scaling group Names
  final pulumi.Input<List<String>?>? groupNames,

  /// List of Notification Types that trigger
  /// notifications. Acceptable values are documented [in the AWS documentation here](https://docs.aws.amazon.com/AutoScaling/latest/APIReference/API_NotificationConfiguration.html)
  final pulumi.Input<List<NotificationType>?>? notifications,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Topic ARN for notifications to be sent through
  final pulumi.Input<String?>? topicArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupNames': ?groupNames,
      'notifications':
          ?pulumi.Input.mapOptionalInputValue<
            List<NotificationType>,
            List<String>
          >(
            notifications,
            (value) => pulumi.Input.encodeList<NotificationType, String>(
              value,
              (value) => value.wireValue,
            ),
          ),
      'region': ?region,
      'topicArn': ?topicArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupNames: pulumi.decodeOptionalInput(
        map['groupNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notifications: pulumi.decodeOptionalInput(
        map['notifications'],
        (value) => pulumi.decodeEnumList(value, NotificationType.fromValue),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      topicArn: pulumi.decodeOptionalInput(
        map['topicArn'],
        pulumi.decodeString,
      ),
    );
  }
}
