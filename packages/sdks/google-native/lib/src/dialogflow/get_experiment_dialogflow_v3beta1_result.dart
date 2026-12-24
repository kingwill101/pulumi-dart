// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_experiment_definition_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_experiment_result_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_rollout_config_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_rollout_state_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_variants_history_response.dart';

/// Result data returned by getExperiment.
class const GetExperimentDialogflowV3beta1Result({
  /// Creation time of this experiment.
  final String? createTime,

  /// The definition of the experiment.
  final GoogleCloudDialogflowCxV3beta1ExperimentDefinitionResponse? definition,

  /// The human-readable description of the experiment.
  final String? description,

  /// The human-readable name of the experiment (unique in an environment). Limit of 64 characters.
  final String? displayName,

  /// End time of this experiment.
  final String? endTime,

  /// Maximum number of days to run the experiment. If auto-rollout is not enabled, default value and maximum will be 30 days. If auto-rollout is enabled, default value and maximum will be 6 days.
  final String? experimentLength,

  /// Last update time of this experiment.
  final String? lastUpdateTime,

  /// The name of the experiment. Format: projects//locations//agents//environments//experiments/..
  final String? name,

  /// Inference result of the experiment.
  final GoogleCloudDialogflowCxV3beta1ExperimentResultResponse? result,

  /// The configuration for auto rollout. If set, there should be exactly two variants in the experiment (control variant being the default version of the flow), the traffic allocation for the non-control variant will gradually increase to 100% when conditions are met, and eventually replace the control variant to become the default version of the flow.
  final GoogleCloudDialogflowCxV3beta1RolloutConfigResponse? rolloutConfig,

  /// The reason why rollout has failed. Should only be set when state is ROLLOUT_FAILED.
  final String? rolloutFailureReason,

  /// State of the auto rollout process.
  final GoogleCloudDialogflowCxV3beta1RolloutStateResponse? rolloutState,

  /// Start time of this experiment.
  final String? startTime,

  /// The current state of the experiment. Transition triggered by Experiments.StartExperiment: DRAFT-&gt;RUNNING. Transition triggered by Experiments.CancelExperiment: DRAFT-&gt;DONE or RUNNING-&gt;DONE.
  final String? state,

  /// The history of updates to the experiment variants.
  final List<GoogleCloudDialogflowCxV3beta1VariantsHistoryResponse>?
  variantsHistory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'definition': ?definition?.toMap(),
      'description': ?description,
      'displayName': ?displayName,
      'endTime': ?endTime,
      'experimentLength': ?experimentLength,
      'lastUpdateTime': ?lastUpdateTime,
      'name': ?name,
      'result': ?result?.toMap(),
      'rolloutConfig': ?rolloutConfig?.toMap(),
      'rolloutFailureReason': ?rolloutFailureReason,
      'rolloutState': ?rolloutState?.toMap(),
      'startTime': ?startTime,
      'state': ?state,
      'variantsHistory': ?switch (variantsHistory) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudDialogflowCxV3beta1VariantsHistoryResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      definition: pulumi.decodeNullableObject(
        map['definition'],
        GoogleCloudDialogflowCxV3beta1ExperimentDefinitionResponse.fromMap,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      endTime: pulumi.decodeOptional(map['endTime'], pulumi.decodeString),
      experimentLength: pulumi.decodeOptional(
        map['experimentLength'],
        pulumi.decodeString,
      ),
      lastUpdateTime: pulumi.decodeOptional(
        map['lastUpdateTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      result: pulumi.decodeNullableObject(
        map['result'],
        GoogleCloudDialogflowCxV3beta1ExperimentResultResponse.fromMap,
      ),
      rolloutConfig: pulumi.decodeNullableObject(
        map['rolloutConfig'],
        GoogleCloudDialogflowCxV3beta1RolloutConfigResponse.fromMap,
      ),
      rolloutFailureReason: pulumi.decodeOptional(
        map['rolloutFailureReason'],
        pulumi.decodeString,
      ),
      rolloutState: pulumi.decodeNullableObject(
        map['rolloutState'],
        GoogleCloudDialogflowCxV3beta1RolloutStateResponse.fromMap,
      ),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      variantsHistory: pulumi.decodeOptional(
        map['variantsHistory'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowCxV3beta1VariantsHistoryResponse.fromMap,
        ),
      ),
    );
  }
}
