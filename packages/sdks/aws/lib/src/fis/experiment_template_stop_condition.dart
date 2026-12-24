// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ExperimentTemplateStopCondition({
  /// Source of the condition. One of `none`, `aws:cloudwatch:alarm`.
  required final pulumi.Input<String> source,

  /// ARN of the CloudWatch alarm. Required if the source is a CloudWatch alarm.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'source': source, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
