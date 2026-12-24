// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of DeadLetterConfig
class const DeadLetterConfigResponse({
  /// The Amazon Resource Name (ARN) of an Amazon SQS queue or Amazon SNS topic.
  final pulumi.Input<String?>? targetArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'targetArn': ?targetArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetArn: pulumi.decodeOptionalInput(
        map['targetArn'],
        pulumi.decodeString,
      ),
    );
  }
}
