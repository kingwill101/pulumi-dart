// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'step.dart';

/// {@template pulumi_azurestackhci_update_run_args_doc}
/// The set of arguments for UpdateRun.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_update_run_args_doc}
class const UpdateRunArgs({
  /// The name of the cluster.
  required final pulumi.Input<String> clusterName,

  /// More detailed description of the step.
  final pulumi.Input<String?>? description,

  /// Duration of the update run.
  final pulumi.Input<String?>? duration,

  /// When the step reached a terminal state.
  final pulumi.Input<String?>? endTimeUtc,

  /// Error message, specified if the step is in a failed state.
  final pulumi.Input<String?>? errorMessage,

  /// Expected execution time of a given step. This is optionally authored in the update action plan and can be empty.
  final pulumi.Input<String?>? expectedExecutionTime,

  /// Timestamp of the most recently completed step in the update run.
  final pulumi.Input<String?>? lastUpdatedTime,

  /// Completion time of this step or the last completed sub-step.
  final pulumi.Input<String?>? lastUpdatedTimeUtc,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Name of the step.
  final pulumi.Input<String?>? name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// When the step started, or empty if it has not started executing.
  final pulumi.Input<String?>? startTimeUtc,

  /// State of the update run.
  final pulumi.Input<dynamic>? state,

  /// Status of the step, bubbled up from the ECE action plan for installation attempts. Values are: 'Success', 'Error', 'InProgress', and 'Unknown status'.
  final pulumi.Input<String?>? status,

  /// Recursive model for child steps of this step.
  final pulumi.Input<List<Step>?>? steps,

  /// Timestamp of the update run was started.
  final pulumi.Input<String?>? timeStarted,

  /// The name of the Update
  required final pulumi.Input<String> updateName,

  /// The name of the Update Run
  final pulumi.Input<String?>? updateRunName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'description': ?description,
      'duration': ?duration,
      'endTimeUtc': ?endTimeUtc,
      'errorMessage': ?errorMessage,
      'expectedExecutionTime': ?expectedExecutionTime,
      'lastUpdatedTime': ?lastUpdatedTime,
      'lastUpdatedTimeUtc': ?lastUpdatedTimeUtc,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'startTimeUtc': ?startTimeUtc,
      'state': ?state,
      'status': ?status,
      'steps':
          ?pulumi.Input.mapOptionalInputValue<
            List<Step>,
            List<Map<String, dynamic>>
          >(
            steps,
            (value) => pulumi.Input.encodeList<Step, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'timeStarted': ?timeStarted,
      'updateName': updateName,
      'updateRunName': ?updateRunName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      duration: pulumi.decodeOptionalInput(
        map['duration'],
        pulumi.decodeString,
      ),
      endTimeUtc: pulumi.decodeOptionalInput(
        map['endTimeUtc'],
        pulumi.decodeString,
      ),
      errorMessage: pulumi.decodeOptionalInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      expectedExecutionTime: pulumi.decodeOptionalInput(
        map['expectedExecutionTime'],
        pulumi.decodeString,
      ),
      lastUpdatedTime: pulumi.decodeOptionalInput(
        map['lastUpdatedTime'],
        pulumi.decodeString,
      ),
      lastUpdatedTimeUtc: pulumi.decodeOptionalInput(
        map['lastUpdatedTimeUtc'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      startTimeUtc: pulumi.decodeOptionalInput(
        map['startTimeUtc'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      steps: pulumi.decodeOptionalInput(
        map['steps'],
        (value) => pulumi.decodeObjectList(value, Step.fromMap),
      ),
      timeStarted: pulumi.decodeOptionalInput(
        map['timeStarted'],
        pulumi.decodeString,
      ),
      updateName: pulumi.decodeInput(map['updateName'], pulumi.decodeString),
      updateRunName: pulumi.decodeOptionalInput(
        map['updateRunName'],
        pulumi.decodeString,
      ),
    );
  }
}
