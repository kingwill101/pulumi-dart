// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipeSourceParametersDynamodbStreamParametersDeadLetterConfig({
  /// ARN of the Amazon SQS queue specified as the target for the dead-letter queue.
  final pulumi.Input<String?>? arn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'arn': ?arn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
    );
  }
}
