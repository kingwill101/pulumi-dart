// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compute_engine_disks_target_details_response.dart';
import 'compute_engine_target_details_response.dart';
import 'cutover_step_response.dart';
import 'status_response.dart';

/// CutoverJob message describes a cutover of a migrating VM. The CutoverJob is the operation of shutting down the VM, creating a snapshot and clonning the VM using the replicated snapshot.
class const CutoverJobResponse({
  /// Details of the target Persistent Disks in Compute Engine.
  required final pulumi.Input<ComputeEngineDisksTargetDetailsResponse>
  computeEngineDisksTargetDetails,

  /// Details of the target VM in Compute Engine.
  required final pulumi.Input<ComputeEngineTargetDetailsResponse>
  computeEngineTargetDetails,

  /// The time the cutover job was created (as an API call, not when it was actually created in the target).
  required final pulumi.Input<String> createTime,

  /// The time the cutover job had finished.
  required final pulumi.Input<String> endTime,

  /// Provides details for the errors that led to the Cutover Job's state.
  required final pulumi.Input<StatusResponse> error,

  /// The name of the cutover job.
  required final pulumi.Input<String> name,

  /// The current progress in percentage of the cutover job.
  required final pulumi.Input<int> progressPercent,

  /// State of the cutover job.
  required final pulumi.Input<String> state,

  /// A message providing possible extra details about the current state.
  required final pulumi.Input<String> stateMessage,

  /// The time the state was last updated.
  required final pulumi.Input<String> stateTime,

  /// The cutover steps list representing its progress.
  required final pulumi.Input<List<CutoverStepResponse>> steps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeEngineDisksTargetDetails':
          pulumi.Input.mapInputValue<
            ComputeEngineDisksTargetDetailsResponse,
            Map<String, dynamic>
          >(computeEngineDisksTargetDetails, (value) => value.toMap()),
      'computeEngineTargetDetails':
          pulumi.Input.mapInputValue<
            ComputeEngineTargetDetailsResponse,
            Map<String, dynamic>
          >(computeEngineTargetDetails, (value) => value.toMap()),
      'createTime': createTime,
      'endTime': endTime,
      'error': pulumi.Input.mapInputValue<StatusResponse, Map<String, dynamic>>(
        error,
        (value) => value.toMap(),
      ),
      'name': name,
      'progressPercent': progressPercent,
      'state': state,
      'stateMessage': stateMessage,
      'stateTime': stateTime,
      'steps':
          pulumi.Input.mapInputValue<
            List<CutoverStepResponse>,
            List<Map<String, dynamic>>
          >(
            steps,
            (value) =>
                pulumi.Input.encodeList<
                  CutoverStepResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeEngineDisksTargetDetails: pulumi.decodeObjectInput(
        map['computeEngineDisksTargetDetails'],
        ComputeEngineDisksTargetDetailsResponse.fromMap,
      ),
      computeEngineTargetDetails: pulumi.decodeObjectInput(
        map['computeEngineTargetDetails'],
        ComputeEngineTargetDetailsResponse.fromMap,
      ),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      error: pulumi.decodeObjectInput(map['error'], StatusResponse.fromMap),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      progressPercent: pulumi.decodeInput(
        map['progressPercent'],
        pulumi.decodeInt,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      stateMessage: pulumi.decodeInput(
        map['stateMessage'],
        pulumi.decodeString,
      ),
      stateTime: pulumi.decodeInput(map['stateTime'], pulumi.decodeString),
      steps: pulumi.decodeInput(
        map['steps'],
        (value) => pulumi.decodeObjectList(value, CutoverStepResponse.fromMap),
      ),
    );
  }
}
