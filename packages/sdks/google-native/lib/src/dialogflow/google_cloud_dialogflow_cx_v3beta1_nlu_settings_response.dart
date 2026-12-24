// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings related to NLU.
class const GoogleCloudDialogflowCxV3beta1NluSettingsResponse({
  /// To filter out false positive results and still get variety in matched natural language inputs for your agent, you can tune the machine learning classification threshold. If the returned score value is less than the threshold value, then a no-match event will be triggered. The score values range from 0.0 (completely uncertain) to 1.0 (completely certain). If set to 0.0, the default of 0.3 is used.
  required final pulumi.Input<double> classificationThreshold,

  /// Indicates NLU model training mode.
  required final pulumi.Input<String> modelTrainingMode,

  /// Indicates the type of NLU model.
  required final pulumi.Input<String> modelType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'classificationThreshold': classificationThreshold,
      'modelTrainingMode': modelTrainingMode,
      'modelType': modelType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      classificationThreshold: pulumi.decodeInput(
        map['classificationThreshold'],
        pulumi.decodeNumber,
      ),
      modelTrainingMode: pulumi.decodeInput(
        map['modelTrainingMode'],
        pulumi.decodeString,
      ),
      modelType: pulumi.decodeInput(map['modelType'], pulumi.decodeString),
    );
  }
}
