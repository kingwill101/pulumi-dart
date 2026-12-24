// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Value specification for a parameter in `DOUBLE` type.
class const GoogleCloudAiplatformV1beta1StudySpecParameterSpecDoubleValueSpecResponse({
  /// A default value for a `DOUBLE` parameter that is assumed to be a relatively good starting point. Unset value signals that there is no offered starting point. Currently only supported by the Vertex AI Vizier service. Not supported by HyperparameterTuningJob or TrainingPipeline.
  required final pulumi.Input<double> defaultValue,

  /// Inclusive maximum value of the parameter.
  required final pulumi.Input<double> maxValue,

  /// Inclusive minimum value of the parameter.
  required final pulumi.Input<double> minValue,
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
        pulumi.decodeNumber,
      ),
      maxValue: pulumi.decodeInput(map['maxValue'], pulumi.decodeNumber),
      minValue: pulumi.decodeInput(map['minValue'], pulumi.decodeNumber),
    );
  }
}
