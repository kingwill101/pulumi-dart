// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1_study_spec_convex_automated_stopping_spec_response.dart';
import 'google_cloud_aiplatform_v1_study_spec_decay_curve_automated_stopping_spec_response.dart';
import 'google_cloud_aiplatform_v1_study_spec_median_automated_stopping_spec_response.dart';
import 'google_cloud_aiplatform_v1_study_spec_metric_spec_response.dart';
import 'google_cloud_aiplatform_v1_study_spec_parameter_spec_response.dart';
import 'google_cloud_aiplatform_v1_study_spec_study_stopping_config_response.dart';

/// Represents specification of a Study.
class const GoogleCloudAiplatformV1StudySpecResponse({
  /// The search algorithm specified for the Study.
  required final pulumi.Input<String> algorithm,

  /// The automated early stopping spec using convex stopping rule.
  required final pulumi.Input<
    GoogleCloudAiplatformV1StudySpecConvexAutomatedStoppingSpecResponse
  >
  convexAutomatedStoppingSpec,

  /// The automated early stopping spec using decay curve rule.
  required final pulumi.Input<
    GoogleCloudAiplatformV1StudySpecDecayCurveAutomatedStoppingSpecResponse
  >
  decayCurveStoppingSpec,

  /// Describe which measurement selection type will be used
  required final pulumi.Input<String> measurementSelectionType,

  /// The automated early stopping spec using median rule.
  required final pulumi.Input<
    GoogleCloudAiplatformV1StudySpecMedianAutomatedStoppingSpecResponse
  >
  medianAutomatedStoppingSpec,

  /// Metric specs for the Study.
  required final pulumi.Input<
    List<GoogleCloudAiplatformV1StudySpecMetricSpecResponse>
  >
  metrics,

  /// The observation noise level of the study. Currently only supported by the Vertex AI Vizier service. Not supported by HyperparameterTuningJob or TrainingPipeline.
  required final pulumi.Input<String> observationNoise,

  /// The set of parameters to tune.
  required final pulumi.Input<
    List<GoogleCloudAiplatformV1StudySpecParameterSpecResponse>
  >
  parameters,

  /// Conditions for automated stopping of a Study. Enable automated stopping by configuring at least one condition.
  required final pulumi.Input<
    GoogleCloudAiplatformV1StudySpecStudyStoppingConfigResponse
  >
  studyStoppingConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithm': algorithm,
      'convexAutomatedStoppingSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1StudySpecConvexAutomatedStoppingSpecResponse,
            Map<String, dynamic>
          >(convexAutomatedStoppingSpec, (value) => value.toMap()),
      'decayCurveStoppingSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1StudySpecDecayCurveAutomatedStoppingSpecResponse,
            Map<String, dynamic>
          >(decayCurveStoppingSpec, (value) => value.toMap()),
      'measurementSelectionType': measurementSelectionType,
      'medianAutomatedStoppingSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1StudySpecMedianAutomatedStoppingSpecResponse,
            Map<String, dynamic>
          >(medianAutomatedStoppingSpec, (value) => value.toMap()),
      'metrics':
          pulumi.Input.mapInputValue<
            List<GoogleCloudAiplatformV1StudySpecMetricSpecResponse>,
            List<Map<String, dynamic>>
          >(
            metrics,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudAiplatformV1StudySpecMetricSpecResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'observationNoise': observationNoise,
      'parameters':
          pulumi.Input.mapInputValue<
            List<GoogleCloudAiplatformV1StudySpecParameterSpecResponse>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudAiplatformV1StudySpecParameterSpecResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'studyStoppingConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1StudySpecStudyStoppingConfigResponse,
            Map<String, dynamic>
          >(studyStoppingConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeInput(map['algorithm'], pulumi.decodeString),
      convexAutomatedStoppingSpec: pulumi.decodeObjectInput(
        map['convexAutomatedStoppingSpec'],
        GoogleCloudAiplatformV1StudySpecConvexAutomatedStoppingSpecResponse
            .fromMap,
      ),
      decayCurveStoppingSpec: pulumi.decodeObjectInput(
        map['decayCurveStoppingSpec'],
        GoogleCloudAiplatformV1StudySpecDecayCurveAutomatedStoppingSpecResponse
            .fromMap,
      ),
      measurementSelectionType: pulumi.decodeInput(
        map['measurementSelectionType'],
        pulumi.decodeString,
      ),
      medianAutomatedStoppingSpec: pulumi.decodeObjectInput(
        map['medianAutomatedStoppingSpec'],
        GoogleCloudAiplatformV1StudySpecMedianAutomatedStoppingSpecResponse
            .fromMap,
      ),
      metrics: pulumi.decodeInput(
        map['metrics'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudAiplatformV1StudySpecMetricSpecResponse.fromMap,
        ),
      ),
      observationNoise: pulumi.decodeInput(
        map['observationNoise'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudAiplatformV1StudySpecParameterSpecResponse.fromMap,
        ),
      ),
      studyStoppingConfig: pulumi.decodeObjectInput(
        map['studyStoppingConfig'],
        GoogleCloudAiplatformV1StudySpecStudyStoppingConfigResponse.fromMap,
      ),
    );
  }
}
