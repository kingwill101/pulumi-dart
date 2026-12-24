// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// CMLE training config. For every active learning labeling iteration, system will train a machine learning model on CMLE. The trained model will be used by data sampling algorithm to select DataItems.
class const GoogleCloudAiplatformV1beta1TrainingConfigResponse({
  /// The timeout hours for the CMLE training job, expressed in milli hours i.e. 1,000 value in this field means 1 hour.
  required final pulumi.Input<String> timeoutTrainingMilliHours,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'timeoutTrainingMilliHours': timeoutTrainingMilliHours,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      timeoutTrainingMilliHours: pulumi.decodeInput(
        map['timeoutTrainingMilliHours'],
        pulumi.decodeString,
      ),
    );
  }
}
