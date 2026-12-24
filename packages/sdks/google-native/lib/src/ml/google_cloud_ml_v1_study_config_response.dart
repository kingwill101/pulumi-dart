// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_ml_v1_automated_stopping_config_response.dart';
import 'google_cloud_ml_v1_study_config_metric_spec_response.dart';
import 'google_cloud_ml_v1_study_config_parameter_spec_response.dart';

/// Represents configuration of a study.
class const GoogleCloudMlV1StudyConfigResponse({
  /// The search algorithm specified for the study.
  required final pulumi.Input<String> algorithm,

  /// Configuration for automated stopping of unpromising Trials.
  required final pulumi.Input<GoogleCloudMlV1AutomatedStoppingConfigResponse>
  automatedStoppingConfig,

  /// Metric specs for the study.
  required final pulumi.Input<
    List<GoogleCloudMlV1StudyConfigMetricSpecResponse>
  >
  metrics,

  /// The set of parameters to tune.
  required final pulumi.Input<
    List<GoogleCloudMlV1StudyConfigParameterSpecResponse>
  >
  parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithm': algorithm,
      'automatedStoppingConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudMlV1AutomatedStoppingConfigResponse,
            Map<String, dynamic>
          >(automatedStoppingConfig, (value) => value.toMap()),
      'metrics':
          pulumi.Input.mapInputValue<
            List<GoogleCloudMlV1StudyConfigMetricSpecResponse>,
            List<Map<String, dynamic>>
          >(
            metrics,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudMlV1StudyConfigMetricSpecResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'parameters':
          pulumi.Input.mapInputValue<
            List<GoogleCloudMlV1StudyConfigParameterSpecResponse>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudMlV1StudyConfigParameterSpecResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeInput(map['algorithm'], pulumi.decodeString),
      automatedStoppingConfig: pulumi.decodeObjectInput(
        map['automatedStoppingConfig'],
        GoogleCloudMlV1AutomatedStoppingConfigResponse.fromMap,
      ),
      metrics: pulumi.decodeInput(
        map['metrics'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudMlV1StudyConfigMetricSpecResponse.fromMap,
        ),
      ),
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudMlV1StudyConfigParameterSpecResponse.fromMap,
        ),
      ),
    );
  }
}
