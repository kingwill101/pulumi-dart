// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TopicRuleErrorActionIotEvents({
  /// The payload that contains a JSON array of records will be sent to IoT Events via a batch call.
  final pulumi.Input<bool?>? batchMode,

  /// The name of the AWS IoT Events input.
  required final pulumi.Input<String> inputName,

  /// Use this to ensure that only one input (message) with a given messageId is processed by an AWS IoT Events detector.
  final pulumi.Input<String?>? messageId,

  /// The ARN of the IAM role that grants access.
  required final pulumi.Input<String> roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'batchMode': ?batchMode,
      'inputName': inputName,
      'messageId': ?messageId,
      'roleArn': roleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      batchMode: pulumi.decodeOptionalInput(
        map['batchMode'],
        pulumi.decodeBool,
      ),
      inputName: pulumi.decodeInput(map['inputName'], pulumi.decodeString),
      messageId: pulumi.decodeOptionalInput(
        map['messageId'],
        pulumi.decodeString,
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
