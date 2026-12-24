// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ses_identity_notification_topic_identity_notification_topic_args_doc}
/// The set of arguments for IdentityNotificationTopic.
/// {@endtemplate}
/// {@macro pulumi_ses_identity_notification_topic_identity_notification_topic_args_doc}
class const IdentityNotificationTopicArgs({
  /// Identity for which the Amazon SNS topic will be set. You can specify an identity by using its name or by using its ARN.
  required final pulumi.Input<String> identity,

  /// Whether SES should include original email headers in SNS notifications of this type. `false` by default.
  final pulumi.Input<bool?>? includeOriginalHeaders,

  /// Type of notifications that will be published to the specified Amazon SNS topic. Valid Values: `Bounce`, `Complaint` or `Delivery`.
  required final pulumi.Input<String> notificationType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the Amazon SNS topic. Can be set to `""` (an empty string) to disable publishing.
  final pulumi.Input<String?>? topicArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity': identity,
      'includeOriginalHeaders': ?includeOriginalHeaders,
      'notificationType': notificationType,
      'region': ?region,
      'topicArn': ?topicArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeInput(map['identity'], pulumi.decodeString),
      includeOriginalHeaders: pulumi.decodeOptionalInput(
        map['includeOriginalHeaders'],
        pulumi.decodeBool,
      ),
      notificationType: pulumi.decodeInput(
        map['notificationType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      topicArn: pulumi.decodeOptionalInput(
        map['topicArn'],
        pulumi.decodeString,
      ),
    );
  }
}
