// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of NotificationConfiguration
class const AutoScalingGroupNotificationConfigurationResponse({
  /// A list of event types that send a notification. Event types can include any of the following types.  *Allowed values*:  +   ``autoscaling:EC2_INSTANCE_LAUNCH``   +   ``autoscaling:EC2_INSTANCE_LAUNCH_ERROR``   +   ``autoscaling:EC2_INSTANCE_TERMINATE``   +   ``autoscaling:EC2_INSTANCE_TERMINATE_ERROR``   +   ``autoscaling:TEST_NOTIFICATION``
  final pulumi.Input<List<String>?>? notificationTypes,

  /// The Amazon Resource Name (ARN) of the Amazon SNS topic.
  final pulumi.Input<String?>? topicARN,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'notificationTypes': ?notificationTypes,
      'topicARN': ?topicARN,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      notificationTypes: pulumi.decodeOptionalInput(
        map['notificationTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      topicARN: pulumi.decodeOptionalInput(
        map['topicARN'],
        pulumi.decodeString,
      ),
    );
  }
}
