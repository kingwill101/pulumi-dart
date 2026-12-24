// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConfigurationProfileValidator({
  /// Either the JSON Schema content or the ARN of an AWS Lambda function.
  final pulumi.Input<String?>? content,

  /// Type of validator. Valid values: `JSON_SCHEMA` and `LAMBDA`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'content': ?content, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
