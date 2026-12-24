// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Value specification for a parameter in `DISCRETE` type.
class const GoogleCloudAiplatformV1beta1StudySpecParameterSpecDiscreteValueSpecResponse({
  /// A default value for a `DISCRETE` parameter that is assumed to be a relatively good starting point. Unset value signals that there is no offered starting point. It automatically rounds to the nearest feasible discrete point. Currently only supported by the Vertex AI Vizier service. Not supported by HyperparameterTuningJob or TrainingPipeline.
  required final pulumi.Input<double> defaultValue,

  /// A list of possible values. The list should be in increasing order and at least 1e-10 apart. For instance, this parameter might have possible settings of 1.5, 2.5, and 4.0. This list should not contain more than 1,000 values.
  required final pulumi.Input<List<double>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'defaultValue': defaultValue, 'values': values};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultValue: pulumi.decodeInput(
        map['defaultValue'],
        pulumi.decodeNumber,
      ),
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeNumber),
      ),
    );
  }
}
