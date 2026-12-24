// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aws_source_vm_details_response_vmmigration_v1alpha1.dart';
import 'azure_source_vm_details_response_vmmigration_v1alpha1.dart';
import 'clone_job_response_vmmigration_v1alpha1.dart';
import 'compute_engine_disks_target_defaults_response_vmmigration_v1alpha1.dart';
import 'compute_engine_target_defaults_response_vmmigration_v1alpha1.dart';
import 'cutover_forecast_response_vmmigration_v1alpha1.dart';
import 'cutover_job_response_vmmigration_v1alpha1.dart';
import 'replication_cycle_response_vmmigration_v1alpha1.dart';
import 'replication_sync_response_vmmigration_v1alpha1.dart';
import 'schedule_policy_response_vmmigration_v1alpha1.dart';
import 'status_response_vmmigration_v1alpha1.dart';
import 'target_vmdetails_response.dart';
import 'vmware_source_vm_details_response_vmmigration_v1alpha1.dart';

/// Result data returned by getMigratingVm.
class const GetMigratingVmVmmigrationV1alpha1Result({
  /// Details of the VM from an AWS source.
  final AwsSourceVmDetailsResponseVmmigrationV1alpha1? awsSourceVmDetails,

  /// Details of the VM from an Azure source.
  final AzureSourceVmDetailsResponseVmmigrationV1alpha1? azureSourceVmDetails,

  /// Details of the target Persistent Disks in Compute Engine.
  final ComputeEngineDisksTargetDefaultsResponseVmmigrationV1alpha1?
  computeEngineDisksTargetDefaults,

  /// Details of the target VM in Compute Engine.
  final ComputeEngineTargetDefaultsResponseVmmigrationV1alpha1?
  computeEngineTargetDefaults,

  /// Details of the VM in Compute Engine. Deprecated: Use compute_engine_target_defaults instead.
  final TargetVMDetailsResponse? computeEngineVmDefaults,

  /// The time the migrating VM was created (this refers to this resource and not to the time it was installed in the source).
  final String? createTime,

  /// Details of the current running replication cycle.
  final ReplicationCycleResponseVmmigrationV1alpha1? currentSyncInfo,

  /// Provides details of future CutoverJobs of a MigratingVm. Set to empty when cutover forecast is unavailable.
  final CutoverForecastResponseVmmigrationV1alpha1? cutoverForecast,

  /// The description attached to the migrating VM by the user.
  final String? description,

  /// The display name attached to the MigratingVm by the user.
  final String? displayName,

  /// Provides details on the state of the Migrating VM in case of an error in replication.
  final StatusResponseVmmigrationV1alpha1? error,

  /// The group this migrating vm is included in, if any. The group is represented by the full path of the appropriate Group resource.
  final String? group,

  /// The labels of the migrating VM.
  final Map<String, String>? labels,

  /// Details of the last replication cycle. This will be updated whenever a replication cycle is finished and is not to be confused with last_sync which is only updated on successful replication cycles.
  final ReplicationCycleResponseVmmigrationV1alpha1? lastReplicationCycle,

  /// The most updated snapshot created time in the source that finished replication.
  final ReplicationSyncResponseVmmigrationV1alpha1? lastSync,

  /// The identifier of the MigratingVm.
  final String? name,

  /// The replication schedule policy.
  final SchedulePolicyResponseVmmigrationV1alpha1? policy,

  /// The recent clone jobs performed on the migrating VM. This field holds the vm's last completed clone job and the vm's running clone job, if one exists. Note: To have this field populated you need to explicitly request it via the "view" parameter of the Get/List request.
  final List<CloneJobResponseVmmigrationV1alpha1>? recentCloneJobs,

  /// The recent cutover jobs performed on the migrating VM. This field holds the vm's last completed cutover job and the vm's running cutover job, if one exists. Note: To have this field populated you need to explicitly request it via the "view" parameter of the Get/List request.
  final List<CutoverJobResponseVmmigrationV1alpha1>? recentCutoverJobs,

  /// The unique ID of the VM in the source. The VM's name in vSphere can be changed, so this is not the VM's name but rather its moRef id. This id is of the form vm-.
  final String? sourceVmId,

  /// State of the MigratingVm.
  final String? state,

  /// The last time the migrating VM state was updated.
  final String? stateTime,

  /// The default configuration of the target VM that will be created in Google Cloud as a result of the migration. Deprecated: Use compute_engine_target_defaults instead.
  final TargetVMDetailsResponse? targetDefaults,

  /// The last time the migrating VM resource was updated.
  final String? updateTime,

  /// Details of the VM from a Vmware source.
  final VmwareSourceVmDetailsResponseVmmigrationV1alpha1? vmwareSourceVmDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsSourceVmDetails': ?awsSourceVmDetails?.toMap(),
      'azureSourceVmDetails': ?azureSourceVmDetails?.toMap(),
      'computeEngineDisksTargetDefaults': ?computeEngineDisksTargetDefaults
          ?.toMap(),
      'computeEngineTargetDefaults': ?computeEngineTargetDefaults?.toMap(),
      'computeEngineVmDefaults': ?computeEngineVmDefaults?.toMap(),
      'createTime': ?createTime,
      'currentSyncInfo': ?currentSyncInfo?.toMap(),
      'cutoverForecast': ?cutoverForecast?.toMap(),
      'description': ?description,
      'displayName': ?displayName,
      'error': ?error?.toMap(),
      'group': ?group,
      'labels': ?labels,
      'lastReplicationCycle': ?lastReplicationCycle?.toMap(),
      'lastSync': ?lastSync?.toMap(),
      'name': ?name,
      'policy': ?policy?.toMap(),
      'recentCloneJobs': ?switch (recentCloneJobs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            CloneJobResponseVmmigrationV1alpha1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'recentCutoverJobs': ?switch (recentCutoverJobs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            CutoverJobResponseVmmigrationV1alpha1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sourceVmId': ?sourceVmId,
      'state': ?state,
      'stateTime': ?stateTime,
      'targetDefaults': ?targetDefaults?.toMap(),
      'updateTime': ?updateTime,
      'vmwareSourceVmDetails': ?vmwareSourceVmDetails?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsSourceVmDetails: pulumi.decodeNullableObject(
        map['awsSourceVmDetails'],
        AwsSourceVmDetailsResponseVmmigrationV1alpha1.fromMap,
      ),
      azureSourceVmDetails: pulumi.decodeNullableObject(
        map['azureSourceVmDetails'],
        AzureSourceVmDetailsResponseVmmigrationV1alpha1.fromMap,
      ),
      computeEngineDisksTargetDefaults: pulumi.decodeNullableObject(
        map['computeEngineDisksTargetDefaults'],
        ComputeEngineDisksTargetDefaultsResponseVmmigrationV1alpha1.fromMap,
      ),
      computeEngineTargetDefaults: pulumi.decodeNullableObject(
        map['computeEngineTargetDefaults'],
        ComputeEngineTargetDefaultsResponseVmmigrationV1alpha1.fromMap,
      ),
      computeEngineVmDefaults: pulumi.decodeNullableObject(
        map['computeEngineVmDefaults'],
        TargetVMDetailsResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      currentSyncInfo: pulumi.decodeNullableObject(
        map['currentSyncInfo'],
        ReplicationCycleResponseVmmigrationV1alpha1.fromMap,
      ),
      cutoverForecast: pulumi.decodeNullableObject(
        map['cutoverForecast'],
        CutoverForecastResponseVmmigrationV1alpha1.fromMap,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      error: pulumi.decodeNullableObject(
        map['error'],
        StatusResponseVmmigrationV1alpha1.fromMap,
      ),
      group: pulumi.decodeOptional(map['group'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      lastReplicationCycle: pulumi.decodeNullableObject(
        map['lastReplicationCycle'],
        ReplicationCycleResponseVmmigrationV1alpha1.fromMap,
      ),
      lastSync: pulumi.decodeNullableObject(
        map['lastSync'],
        ReplicationSyncResponseVmmigrationV1alpha1.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      policy: pulumi.decodeNullableObject(
        map['policy'],
        SchedulePolicyResponseVmmigrationV1alpha1.fromMap,
      ),
      recentCloneJobs: pulumi.decodeOptional(
        map['recentCloneJobs'],
        (value) => pulumi.decodeObjectList(
          value,
          CloneJobResponseVmmigrationV1alpha1.fromMap,
        ),
      ),
      recentCutoverJobs: pulumi.decodeOptional(
        map['recentCutoverJobs'],
        (value) => pulumi.decodeObjectList(
          value,
          CutoverJobResponseVmmigrationV1alpha1.fromMap,
        ),
      ),
      sourceVmId: pulumi.decodeOptional(map['sourceVmId'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      stateTime: pulumi.decodeOptional(map['stateTime'], pulumi.decodeString),
      targetDefaults: pulumi.decodeNullableObject(
        map['targetDefaults'],
        TargetVMDetailsResponse.fromMap,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      vmwareSourceVmDetails: pulumi.decodeNullableObject(
        map['vmwareSourceVmDetails'],
        VmwareSourceVmDetailsResponseVmmigrationV1alpha1.fromMap,
      ),
    );
  }
}
