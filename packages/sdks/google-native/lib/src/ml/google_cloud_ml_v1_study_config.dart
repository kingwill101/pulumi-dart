// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_ml_v1_automated_stopping_config.dart';
import 'google_cloud_ml_v1_study_config_algorithm.dart';
import 'google_cloud_ml_v1_study_config_metric_spec.dart';
import 'google_cloud_ml_v1_study_config_parameter_spec.dart';

/// Represents configuration of a study.
class const GoogleCloudMlV1StudyConfig({
  /// The search algorithm specified for the study.
  final pulumi.Input<GoogleCloudMlV1StudyConfigAlgorithm?>? algorithm,

  /// Configuration for automated stopping of unpromising Trials.
  final pulumi.Input<GoogleCloudMlV1AutomatedStoppingConfig?>?
  automatedStoppingConfig,

  /// Metric specs for the study.
  final pulumi.Input<List<GoogleCloudMlV1StudyConfigMetricSpec>?>? metrics,

  /// The set of parameters to tune.
  required final pulumi.Input<List<GoogleCloudMlV1StudyConfigParameterSpec>>
  parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithm':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudMlV1StudyConfigAlgorithm,
            String
          >(algorithm, (value) => value.wireValue),
      'automatedStoppingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudMlV1AutomatedStoppingConfig,
            Map<String, dynamic>
          >(automatedStoppingConfig, (value) => value.toMap()),
      'metrics':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudMlV1StudyConfigMetricSpec>,
            List<Map<String, dynamic>>
          >(
            metrics,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudMlV1StudyConfigMetricSpec,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'parameters':
          pulumi.Input.mapInputValue<
            List<GoogleCloudMlV1StudyConfigParameterSpec>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudMlV1StudyConfigParameterSpec,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeEnumOptionalInput(
        map['algorithm'],
        GoogleCloudMlV1StudyConfigAlgorithm.fromValue,
      ),
      automatedStoppingConfig: pulumi.decodeOptionalObjectInput(
        map['automatedStoppingConfig'],
        GoogleCloudMlV1AutomatedStoppingConfig.fromMap,
      ),
      metrics: pulumi.decodeOptionalInput(
        map['metrics'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudMlV1StudyConfigMetricSpec.fromMap,
        ),
      ),
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudMlV1StudyConfigParameterSpec.fromMap,
        ),
      ),
    );
  }
}
