// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compute_engine_disks_target_details_response_vmmigration_v1alpha1.dart';
import 'compute_engine_target_details_response_vmmigration_v1alpha1.dart';
import 'cutover_step_response_vmmigration_v1alpha1.dart';
import 'status_response_vmmigration_v1alpha1.dart';
import 'target_vmdetails_response.dart';

/// CutoverJob message describes a cutover of a migrating VM. The CutoverJob is the operation of shutting down the VM, creating a snapshot and clonning the VM using the replicated snapshot.
class const CutoverJobResponseVmmigrationV1alpha1({
  /// Details of the target Persistent Disks in Compute Engine.
  required final pulumi.Input<
    ComputeEngineDisksTargetDetailsResponseVmmigrationV1alpha1
  >
  computeEngineDisksTargetDetails,

  /// Details of the target VM in Compute Engine.
  required final pulumi.Input<
    ComputeEngineTargetDetailsResponseVmmigrationV1alpha1
  >
  computeEngineTargetDetails,

  /// Details of the VM in Compute Engine. Deprecated: Use compute_engine_target_details instead.
  required final pulumi.Input<TargetVMDetailsResponse> computeEngineVmDetails,

  /// The time the cutover job was created (as an API call, not when it was actually created in the target).
  required final pulumi.Input<String> createTime,

  /// The time the cutover job had finished.
  required final pulumi.Input<String> endTime,

  /// Provides details for the errors that led to the Cutover Job's state.
  required final pulumi.Input<StatusResponseVmmigrationV1alpha1> error,

  /// The name of the cutover job.
  required final pulumi.Input<String> name,

  /// The current progress in percentage of the cutover job.
  required final pulumi.Input<int> progress,

  /// The current progress in percentage of the cutover job.
  required final pulumi.Input<int> progressPercent,

  /// State of the cutover job.
  required final pulumi.Input<String> state,

  /// A message providing possible extra details about the current state.
  required final pulumi.Input<String> stateMessage,

  /// The time the state was last updated.
  required final pulumi.Input<String> stateTime,

  /// The cutover steps list representing its progress.
  required final pulumi.Input<List<CutoverStepResponseVmmigrationV1alpha1>>
  steps,

  /// Details of the VM to create as the target of this cutover job. Deprecated: Use compute_engine_target_details instead.
  required final pulumi.Input<TargetVMDetailsResponse> targetDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeEngineDisksTargetDetails':
          pulumi.Input.mapInputValue<
            ComputeEngineDisksTargetDetailsResponseVmmigrationV1alpha1,
            Map<String, dynamic>
          >(computeEngineDisksTargetDetails, (value) => value.toMap()),
      'computeEngineTargetDetails':
          pulumi.Input.mapInputValue<
            ComputeEngineTargetDetailsResponseVmmigrationV1alpha1,
            Map<String, dynamic>
          >(computeEngineTargetDetails, (value) => value.toMap()),
      'computeEngineVmDetails':
          pulumi.Input.mapInputValue<
            TargetVMDetailsResponse,
            Map<String, dynamic>
          >(computeEngineVmDetails, (value) => value.toMap()),
      'createTime': createTime,
      'endTime': endTime,
      'error':
          pulumi.Input.mapInputValue<
            StatusResponseVmmigrationV1alpha1,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
      'name': name,
      'progress': progress,
      'progressPercent': progressPercent,
      'state': state,
      'stateMessage': stateMessage,
      'stateTime': stateTime,
      'steps':
          pulumi.Input.mapInputValue<
            List<CutoverStepResponseVmmigrationV1alpha1>,
            List<Map<String, dynamic>>
          >(
            steps,
            (value) =>
                pulumi.Input.encodeList<
                  CutoverStepResponseVmmigrationV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetDetails':
          pulumi.Input.mapInputValue<
            TargetVMDetailsResponse,
            Map<String, dynamic>
          >(targetDetails, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeEngineDisksTargetDetails: pulumi.decodeObjectInput(
        map['computeEngineDisksTargetDetails'],
        ComputeEngineDisksTargetDetailsResponseVmmigrationV1alpha1.fromMap,
      ),
      computeEngineTargetDetails: pulumi.decodeObjectInput(
        map['computeEngineTargetDetails'],
        ComputeEngineTargetDetailsResponseVmmigrationV1alpha1.fromMap,
      ),
      computeEngineVmDetails: pulumi.decodeObjectInput(
        map['computeEngineVmDetails'],
        TargetVMDetailsResponse.fromMap,
      ),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      error: pulumi.decodeObjectInput(
        map['error'],
        StatusResponseVmmigrationV1alpha1.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      progress: pulumi.decodeInput(map['progress'], pulumi.decodeInt),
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
        (value) => pulumi.decodeObjectList(
          value,
          CutoverStepResponseVmmigrationV1alpha1.fromMap,
        ),
      ),
      targetDetails: pulumi.decodeObjectInput(
        map['targetDetails'],
        TargetVMDetailsResponse.fromMap,
      ),
    );
  }
}
