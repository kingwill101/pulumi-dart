// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of LoggingConfig
class const LoggingConfigSnsTopicResponse({
  /// Property failureFeedbackRoleArn
  final pulumi.Input<String?>? failureFeedbackRoleArn,

  /// Property protocol
  final pulumi.Input<String?>? protocol,

  /// Property successFeedbackRoleArn
  final pulumi.Input<String?>? successFeedbackRoleArn,

  /// Property successFeedbackSampleRate
  final pulumi.Input<String?>? successFeedbackSampleRate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failureFeedbackRoleArn': ?failureFeedbackRoleArn,
      'protocol': ?protocol,
      'successFeedbackRoleArn': ?successFeedbackRoleArn,
      'successFeedbackSampleRate': ?successFeedbackSampleRate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failureFeedbackRoleArn: pulumi.decodeOptionalInput(
        map['failureFeedbackRoleArn'],
        pulumi.decodeString,
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      successFeedbackRoleArn: pulumi.decodeOptionalInput(
        map['successFeedbackRoleArn'],
        pulumi.decodeString,
      ),
      successFeedbackSampleRate: pulumi.decodeOptionalInput(
        map['successFeedbackSampleRate'],
        pulumi.decodeString,
      ),
    );
  }
}
