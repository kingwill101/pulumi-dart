// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TrainingJobAlgorithmSpecificationMetricDefinition({
  /// Name of the metric.
  required final pulumi.Input<String> name,

  /// Regular expression that searches the output of the training job and captures the value of the metric.
  required final pulumi.Input<String> regex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'regex': regex};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      regex: pulumi.decodeInput(map['regex'], pulumi.decodeString),
    );
  }
}
