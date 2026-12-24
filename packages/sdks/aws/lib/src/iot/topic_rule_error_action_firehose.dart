// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TopicRuleErrorActionFirehose({
  /// The payload that contains a JSON array of records will be sent to Kinesis Firehose via a batch call.
  final pulumi.Input<bool?>? batchMode,

  /// The delivery stream name.
  required final pulumi.Input<String> deliveryStreamName,

  /// The IAM role ARN that grants access to the Amazon Kinesis Firehose stream.
  required final pulumi.Input<String> roleArn,

  /// A character separator that is used to separate records written to the Firehose stream. Valid values are: '\n' (newline), '\t' (tab), '\r\n' (Windows newline), ',' (comma).
  final pulumi.Input<String?>? separator,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'batchMode': ?batchMode,
      'deliveryStreamName': deliveryStreamName,
      'roleArn': roleArn,
      'separator': ?separator,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      batchMode: pulumi.decodeOptionalInput(
        map['batchMode'],
        pulumi.decodeBool,
      ),
      deliveryStreamName: pulumi.decodeInput(
        map['deliveryStreamName'],
        pulumi.decodeString,
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      separator: pulumi.decodeOptionalInput(
        map['separator'],
        pulumi.decodeString,
      ),
    );
  }
}
