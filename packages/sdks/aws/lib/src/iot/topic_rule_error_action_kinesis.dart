// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TopicRuleErrorActionKinesis({
  /// The partition key.
  final pulumi.Input<String?>? partitionKey,

  /// The ARN of the IAM role that grants access to the Amazon Kinesis stream.
  required final pulumi.Input<String> roleArn,

  /// The name of the Amazon Kinesis stream.
  required final pulumi.Input<String> streamName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'partitionKey': ?partitionKey,
      'roleArn': roleArn,
      'streamName': streamName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      partitionKey: pulumi.decodeOptionalInput(
        map['partitionKey'],
        pulumi.decodeString,
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      streamName: pulumi.decodeInput(map['streamName'], pulumi.decodeString),
    );
  }
}
