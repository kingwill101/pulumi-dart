// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'clone_step_response_vmmigration_v1alpha1.dart';
import 'compute_engine_disks_target_details_response_vmmigration_v1alpha1.dart';
import 'compute_engine_target_details_response_vmmigration_v1alpha1.dart';
import 'status_response_vmmigration_v1alpha1.dart';
import 'target_vmdetails_response.dart';

/// CloneJob describes the process of creating a clone of a MigratingVM to the requested target based on the latest successful uploaded snapshots. While the migration cycles of a MigratingVm take place, it is possible to verify the uploaded VM can be started in the cloud, by creating a clone. The clone can be created without any downtime, and it is created using the latest snapshots which are already in the cloud. The cloneJob is only responsible for its work, not its products, which means once it is finished, it will never touch the instance it created. It will only delete it in case of the CloneJob being cancelled or upon failure to clone.
class const CloneJobResponseVmmigrationV1alpha1({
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

  /// The time the clone job was created (as an API call, not when it was actually created in the target).
  required final pulumi.Input<String> createTime,

  /// The time the clone job was ended.
  required final pulumi.Input<String> endTime,

  /// Provides details for the errors that led to the Clone Job's state.
  required final pulumi.Input<StatusResponseVmmigrationV1alpha1> error,

  /// The name of the clone.
  required final pulumi.Input<String> name,

  /// State of the clone job.
  required final pulumi.Input<String> state,

  /// The time the state was last updated.
  required final pulumi.Input<String> stateTime,

  /// The clone steps list representing its progress.
  required final pulumi.Input<List<CloneStepResponseVmmigrationV1alpha1>> steps,

  /// Details of the VM to create as the target of this clone job. Deprecated: Use compute_engine_target_details instead.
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
      'state': state,
      'stateTime': stateTime,
      'steps':
          pulumi.Input.mapInputValue<
            List<CloneStepResponseVmmigrationV1alpha1>,
            List<Map<String, dynamic>>
          >(
            steps,
            (value) =>
                pulumi.Input.encodeList<
                  CloneStepResponseVmmigrationV1alpha1,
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
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      stateTime: pulumi.decodeInput(map['stateTime'], pulumi.decodeString),
      steps: pulumi.decodeInput(
        map['steps'],
        (value) => pulumi.decodeObjectList(
          value,
          CloneStepResponseVmmigrationV1alpha1.fromMap,
        ),
      ),
      targetDetails: pulumi.decodeObjectInput(
        map['targetDetails'],
        TargetVMDetailsResponse.fromMap,
      ),
    );
  }
}
