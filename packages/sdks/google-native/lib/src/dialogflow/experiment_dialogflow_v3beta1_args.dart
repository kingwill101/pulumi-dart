// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'experiment_state_dialogflow_v3beta1.dart';
import 'google_cloud_dialogflow_cx_v3beta1_experiment_definition.dart';
import 'google_cloud_dialogflow_cx_v3beta1_experiment_result.dart';
import 'google_cloud_dialogflow_cx_v3beta1_rollout_config.dart';
import 'google_cloud_dialogflow_cx_v3beta1_rollout_state.dart';
import 'google_cloud_dialogflow_cx_v3beta1_variants_history.dart';

/// {@template pulumi_dialogflow_v3beta1_experiment_dialogflow_v3beta1_args_doc}
/// The set of arguments for Experiment.
/// {@endtemplate}
/// {@macro pulumi_dialogflow_v3beta1_experiment_dialogflow_v3beta1_args_doc}
class const ExperimentDialogflowV3beta1Args({
  required final pulumi.Input<String> agentId,

  /// Creation time of this experiment.
  final pulumi.Input<String?>? createTime,

  /// The definition of the experiment.
  final pulumi.Input<GoogleCloudDialogflowCxV3beta1ExperimentDefinition?>?
  definition,

  /// The human-readable description of the experiment.
  final pulumi.Input<String?>? description,

  /// The human-readable name of the experiment (unique in an environment). Limit of 64 characters.
  required final pulumi.Input<String> displayName,

  /// End time of this experiment.
  final pulumi.Input<String?>? endTime,
  required final pulumi.Input<String> environmentId,

  /// Maximum number of days to run the experiment. If auto-rollout is not enabled, default value and maximum will be 30 days. If auto-rollout is enabled, default value and maximum will be 6 days.
  final pulumi.Input<String?>? experimentLength,

  /// Last update time of this experiment.
  final pulumi.Input<String?>? lastUpdateTime,
  final pulumi.Input<String?>? location,

  /// The name of the experiment. Format: projects//locations//agents//environments//experiments/..
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Inference result of the experiment.
  final pulumi.Input<GoogleCloudDialogflowCxV3beta1ExperimentResult?>? result,

  /// The configuration for auto rollout. If set, there should be exactly two variants in the experiment (control variant being the default version of the flow), the traffic allocation for the non-control variant will gradually increase to 100% when conditions are met, and eventually replace the control variant to become the default version of the flow.
  final pulumi.Input<GoogleCloudDialogflowCxV3beta1RolloutConfig?>?
  rolloutConfig,

  /// The reason why rollout has failed. Should only be set when state is ROLLOUT_FAILED.
  final pulumi.Input<String?>? rolloutFailureReason,

  /// State of the auto rollout process.
  final pulumi.Input<GoogleCloudDialogflowCxV3beta1RolloutState?>? rolloutState,

  /// Start time of this experiment.
  final pulumi.Input<String?>? startTime,

  /// The current state of the experiment. Transition triggered by Experiments.StartExperiment: DRAFT-&gt;RUNNING. Transition triggered by Experiments.CancelExperiment: DRAFT-&gt;DONE or RUNNING-&gt;DONE.
  final pulumi.Input<ExperimentStateDialogflowV3beta1?>? state,

  /// The history of updates to the experiment variants.
  final pulumi.Input<List<GoogleCloudDialogflowCxV3beta1VariantsHistory>?>?
  variantsHistory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentId': agentId,
      'createTime': ?createTime,
      'definition':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3beta1ExperimentDefinition,
            Map<String, dynamic>
          >(definition, (value) => value.toMap()),
      'description': ?description,
      'displayName': displayName,
      'endTime': ?endTime,
      'environmentId': environmentId,
      'experimentLength': ?experimentLength,
      'lastUpdateTime': ?lastUpdateTime,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'result':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3beta1ExperimentResult,
            Map<String, dynamic>
          >(result, (value) => value.toMap()),
      'rolloutConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3beta1RolloutConfig,
            Map<String, dynamic>
          >(rolloutConfig, (value) => value.toMap()),
      'rolloutFailureReason': ?rolloutFailureReason,
      'rolloutState':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3beta1RolloutState,
            Map<String, dynamic>
          >(rolloutState, (value) => value.toMap()),
      'startTime': ?startTime,
      'state':
          ?pulumi.Input.mapOptionalInputValue<
            ExperimentStateDialogflowV3beta1,
            String
          >(state, (value) => value.wireValue),
      'variantsHistory':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDialogflowCxV3beta1VariantsHistory>,
            List<Map<String, dynamic>>
          >(
            variantsHistory,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowCxV3beta1VariantsHistory,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentId: pulumi.decodeInput(map['agentId'], pulumi.decodeString),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      definition: pulumi.decodeOptionalObjectInput(
        map['definition'],
        GoogleCloudDialogflowCxV3beta1ExperimentDefinition.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      experimentLength: pulumi.decodeOptionalInput(
        map['experimentLength'],
        pulumi.decodeString,
      ),
      lastUpdateTime: pulumi.decodeOptionalInput(
        map['lastUpdateTime'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      result: pulumi.decodeOptionalObjectInput(
        map['result'],
        GoogleCloudDialogflowCxV3beta1ExperimentResult.fromMap,
      ),
      rolloutConfig: pulumi.decodeOptionalObjectInput(
        map['rolloutConfig'],
        GoogleCloudDialogflowCxV3beta1RolloutConfig.fromMap,
      ),
      rolloutFailureReason: pulumi.decodeOptionalInput(
        map['rolloutFailureReason'],
        pulumi.decodeString,
      ),
      rolloutState: pulumi.decodeOptionalObjectInput(
        map['rolloutState'],
        GoogleCloudDialogflowCxV3beta1RolloutState.fromMap,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeEnumOptionalInput(
        map['state'],
        ExperimentStateDialogflowV3beta1.fromValue,
      ),
      variantsHistory: pulumi.decodeOptionalInput(
        map['variantsHistory'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowCxV3beta1VariantsHistory.fromMap,
        ),
      ),
    );
  }
}
