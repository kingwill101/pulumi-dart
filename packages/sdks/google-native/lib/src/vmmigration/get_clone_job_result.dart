// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'clone_step_response.dart';
import 'compute_engine_disks_target_details_response.dart';
import 'compute_engine_target_details_response.dart';
import 'status_response.dart';

/// Result data returned by getCloneJob.
class const GetCloneJobResult({
  /// Details of the target Persistent Disks in Compute Engine.
  final ComputeEngineDisksTargetDetailsResponse?
  computeEngineDisksTargetDetails,

  /// Details of the target VM in Compute Engine.
  final ComputeEngineTargetDetailsResponse? computeEngineTargetDetails,

  /// The time the clone job was created (as an API call, not when it was actually created in the target).
  final String? createTime,

  /// The time the clone job was ended.
  final String? endTime,

  /// Provides details for the errors that led to the Clone Job's state.
  final StatusResponse? error,

  /// The name of the clone.
  final String? name,

  /// State of the clone job.
  final String? state,

  /// The time the state was last updated.
  final String? stateTime,

  /// The clone steps list representing its progress.
  final List<CloneStepResponse>? steps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeEngineDisksTargetDetails': ?computeEngineDisksTargetDetails
          ?.toMap(),
      'computeEngineTargetDetails': ?computeEngineTargetDetails?.toMap(),
      'createTime': ?createTime,
      'endTime': ?endTime,
      'error': ?error?.toMap(),
      'name': ?name,
      'state': ?state,
      'stateTime': ?stateTime,
      'steps': ?switch (steps) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<CloneStepResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeEngineDisksTargetDetails: pulumi.decodeNullableObject(
        map['computeEngineDisksTargetDetails'],
        ComputeEngineDisksTargetDetailsResponse.fromMap,
      ),
      computeEngineTargetDetails: pulumi.decodeNullableObject(
        map['computeEngineTargetDetails'],
        ComputeEngineTargetDetailsResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      endTime: pulumi.decodeOptional(map['endTime'], pulumi.decodeString),
      error: pulumi.decodeNullableObject(map['error'], StatusResponse.fromMap),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      stateTime: pulumi.decodeOptional(map['stateTime'], pulumi.decodeString),
      steps: pulumi.decodeOptional(
        map['steps'],
        (value) => pulumi.decodeObjectList(value, CloneStepResponse.fromMap),
      ),
    );
  }
}
