// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compute_engine_disks_target_details_response_vmmigration_v1alpha1.dart';
import 'compute_engine_target_details_response_vmmigration_v1alpha1.dart';
import 'cutover_step_response_vmmigration_v1alpha1.dart';
import 'status_response_vmmigration_v1alpha1.dart';
import 'target_vmdetails_response.dart';

/// Result data returned by getCutoverJob.
class const GetCutoverJobVmmigrationV1alpha1Result({
  /// Details of the target Persistent Disks in Compute Engine.
  final ComputeEngineDisksTargetDetailsResponseVmmigrationV1alpha1?
  computeEngineDisksTargetDetails,

  /// Details of the target VM in Compute Engine.
  final ComputeEngineTargetDetailsResponseVmmigrationV1alpha1?
  computeEngineTargetDetails,

  /// Details of the VM in Compute Engine. Deprecated: Use compute_engine_target_details instead.
  final TargetVMDetailsResponse? computeEngineVmDetails,

  /// The time the cutover job was created (as an API call, not when it was actually created in the target).
  final String? createTime,

  /// The time the cutover job had finished.
  final String? endTime,

  /// Provides details for the errors that led to the Cutover Job's state.
  final StatusResponseVmmigrationV1alpha1? error,

  /// The name of the cutover job.
  final String? name,

  /// The current progress in percentage of the cutover job.
  final int? progress,

  /// The current progress in percentage of the cutover job.
  final int? progressPercent,

  /// State of the cutover job.
  final String? state,

  /// A message providing possible extra details about the current state.
  final String? stateMessage,

  /// The time the state was last updated.
  final String? stateTime,

  /// The cutover steps list representing its progress.
  final List<CutoverStepResponseVmmigrationV1alpha1>? steps,

  /// Details of the VM to create as the target of this cutover job. Deprecated: Use compute_engine_target_details instead.
  final TargetVMDetailsResponse? targetDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeEngineDisksTargetDetails': ?computeEngineDisksTargetDetails
          ?.toMap(),
      'computeEngineTargetDetails': ?computeEngineTargetDetails?.toMap(),
      'computeEngineVmDetails': ?computeEngineVmDetails?.toMap(),
      'createTime': ?createTime,
      'endTime': ?endTime,
      'error': ?error?.toMap(),
      'name': ?name,
      'progress': ?progress,
      'progressPercent': ?progressPercent,
      'state': ?state,
      'stateMessage': ?stateMessage,
      'stateTime': ?stateTime,
      'steps': ?switch (steps) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            CutoverStepResponseVmmigrationV1alpha1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'targetDetails': ?targetDetails?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeEngineDisksTargetDetails: pulumi.decodeNullableObject(
        map['computeEngineDisksTargetDetails'],
        ComputeEngineDisksTargetDetailsResponseVmmigrationV1alpha1.fromMap,
      ),
      computeEngineTargetDetails: pulumi.decodeNullableObject(
        map['computeEngineTargetDetails'],
        ComputeEngineTargetDetailsResponseVmmigrationV1alpha1.fromMap,
      ),
      computeEngineVmDetails: pulumi.decodeNullableObject(
        map['computeEngineVmDetails'],
        TargetVMDetailsResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      endTime: pulumi.decodeOptional(map['endTime'], pulumi.decodeString),
      error: pulumi.decodeNullableObject(
        map['error'],
        StatusResponseVmmigrationV1alpha1.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      progress: pulumi.decodeOptional(map['progress'], pulumi.decodeInt),
      progressPercent: pulumi.decodeOptional(
        map['progressPercent'],
        pulumi.decodeInt,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      stateMessage: pulumi.decodeOptional(
        map['stateMessage'],
        pulumi.decodeString,
      ),
      stateTime: pulumi.decodeOptional(map['stateTime'], pulumi.decodeString),
      steps: pulumi.decodeOptional(
        map['steps'],
        (value) => pulumi.decodeObjectList(
          value,
          CutoverStepResponseVmmigrationV1alpha1.fromMap,
        ),
      ),
      targetDetails: pulumi.decodeNullableObject(
        map['targetDetails'],
        TargetVMDetailsResponse.fromMap,
      ),
    );
  }
}
