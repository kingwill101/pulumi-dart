// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TopicRuleErrorActionIotAnalytics({
  /// The payload that contains a JSON array of records will be sent to IoT Analytics via a batch call.
  final pulumi.Input<bool?>? batchMode,

  /// Name of AWS IoT Analytics channel.
  required final pulumi.Input<String> channelName,

  /// The ARN of the IAM role that grants access.
  required final pulumi.Input<String> roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'batchMode': ?batchMode,
      'channelName': channelName,
      'roleArn': roleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      batchMode: pulumi.decodeOptionalInput(
        map['batchMode'],
        pulumi.decodeBool,
      ),
      channelName: pulumi.decodeInput(map['channelName'], pulumi.decodeString),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
