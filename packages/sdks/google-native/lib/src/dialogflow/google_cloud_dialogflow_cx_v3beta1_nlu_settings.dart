// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_nlu_settings_model_training_mode.dart';
import 'google_cloud_dialogflow_cx_v3beta1_nlu_settings_model_type.dart';

/// Settings related to NLU.
class const GoogleCloudDialogflowCxV3beta1NluSettings({
  /// To filter out false positive results and still get variety in matched natural language inputs for your agent, you can tune the machine learning classification threshold. If the returned score value is less than the threshold value, then a no-match event will be triggered. The score values range from 0.0 (completely uncertain) to 1.0 (completely certain). If set to 0.0, the default of 0.3 is used.
  final pulumi.Input<double?>? classificationThreshold,

  /// Indicates NLU model training mode.
  final pulumi.Input<
    GoogleCloudDialogflowCxV3beta1NluSettingsModelTrainingMode?
  >?
  modelTrainingMode,

  /// Indicates the type of NLU model.
  final pulumi.Input<GoogleCloudDialogflowCxV3beta1NluSettingsModelType?>?
  modelType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'classificationThreshold': ?classificationThreshold,
      'modelTrainingMode':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3beta1NluSettingsModelTrainingMode,
            String
          >(modelTrainingMode, (value) => value.wireValue),
      'modelType':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3beta1NluSettingsModelType,
            String
          >(modelType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      classificationThreshold: pulumi.decodeOptionalInput(
        map['classificationThreshold'],
        pulumi.decodeNumber,
      ),
      modelTrainingMode: pulumi.decodeEnumOptionalInput(
        map['modelTrainingMode'],
        GoogleCloudDialogflowCxV3beta1NluSettingsModelTrainingMode.fromValue,
      ),
      modelType: pulumi.decodeEnumOptionalInput(
        map['modelType'],
        GoogleCloudDialogflowCxV3beta1NluSettingsModelType.fromValue,
      ),
    );
  }
}
