// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StreamProcessorNotificationChannel({
  /// Amazon Resource Number (ARN) of the Amazon Amazon Simple Notification Service topic to which Amazon Rekognition posts the completion status.
  final pulumi.Input<String?>? snsTopicArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'snsTopicArn': ?snsTopicArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      snsTopicArn: pulumi.decodeOptionalInput(
        map['snsTopicArn'],
        pulumi.decodeString,
      ),
    );
  }
}
