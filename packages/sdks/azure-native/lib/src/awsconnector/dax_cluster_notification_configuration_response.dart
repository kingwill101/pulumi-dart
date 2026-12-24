// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of NotificationConfiguration
class const DaxClusterNotificationConfigurationResponse({
  /// &lt;p&gt;The Amazon Resource Name (ARN) that identifies the topic. &lt;/p&gt;
  final pulumi.Input<String?>? topicArn,

  /// &lt;p&gt;The current state of the topic. A value of “active” means that notifications will be sent to the topic. A value of “inactive” means that notifications will not be sent to the topic.&lt;/p&gt;
  final pulumi.Input<String?>? topicStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'topicArn': ?topicArn,
      'topicStatus': ?topicStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      topicArn: pulumi.decodeOptionalInput(
        map['topicArn'],
        pulumi.decodeString,
      ),
      topicStatus: pulumi.decodeOptionalInput(
        map['topicStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
