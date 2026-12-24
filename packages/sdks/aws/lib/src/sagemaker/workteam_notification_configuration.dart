// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkteamNotificationConfiguration({
  /// The ARN for the SNS topic to which notifications should be published.
  final pulumi.Input<String?>? notificationTopicArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'notificationTopicArn': ?notificationTopicArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      notificationTopicArn: pulumi.decodeOptionalInput(
        map['notificationTopicArn'],
        pulumi.decodeString,
      ),
    );
  }
}
