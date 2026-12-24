// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Value specification for a parameter in `INTEGER` type.
class const GoogleCloudAiplatformV1beta1StudySpecParameterSpecIntegerValueSpecResponse({
  /// A default value for an `INTEGER` parameter that is assumed to be a relatively good starting point. Unset value signals that there is no offered starting point. Currently only supported by the Vertex AI Vizier service. Not supported by HyperparameterTuningJob or TrainingPipeline.
  required final pulumi.Input<String> defaultValue,

  /// Inclusive maximum value of the parameter.
  required final pulumi.Input<String> maxValue,

  /// Inclusive minimum value of the parameter.
  required final pulumi.Input<String> minValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultValue': defaultValue,
      'maxValue': maxValue,
      'minValue': minValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultValue: pulumi.decodeInput(
        map['defaultValue'],
        pulumi.decodeString,
      ),
      maxValue: pulumi.decodeInput(map['maxValue'], pulumi.decodeString),
      minValue: pulumi.decodeInput(map['minValue'], pulumi.decodeString),
    );
  }
}
