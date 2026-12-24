// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pool_auto_scale.dart';
import 'get_pool_certificate.dart';
import 'get_pool_container_configuration.dart';
import 'get_pool_data_disk.dart';
import 'get_pool_disk_encryption.dart';
import 'get_pool_extension.dart';
import 'get_pool_fixed_scale.dart';
import 'get_pool_mount.dart';
import 'get_pool_network_configuration.dart';
import 'get_pool_node_placement.dart';
import 'get_pool_start_task.dart';
import 'get_pool_storage_image_reference.dart';
import 'get_pool_task_scheduling_policy.dart';
import 'get_pool_user_account.dart';
import 'get_pool_window.dart';

/// Result data returned by getPool.
class const GetPoolResult({
  /// The Azure Storage Account name.
  final String? accountName,

  /// A `autoScale` block that describes the scale settings when using auto scale.
  final List<GetPoolAutoScale>? autoScales,
  final List<GetPoolCertificate>? certificates,

  /// The container configuration used in the pool's VMs.
  final List<GetPoolContainerConfiguration>? containerConfigurations,

  /// A `dataDisks` block describes the data disk settings.
  final List<GetPoolDataDisk>? dataDisks,

  /// A `diskEncryption` block describes the disk encryption configuration applied on compute nodes in the pool.
  final List<GetPoolDiskEncryption>? diskEncryptions,
  final String? displayName,

  /// An `extensions` block describes the extension settings
  final List<GetPoolExtension>? extensions,

  /// A `fixedScale` block that describes the scale settings when using fixed scale.
  final List<GetPoolFixedScale>? fixedScales,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Whether the pool permits direct communication between nodes. This imposes restrictions on which nodes can be assigned to the pool. Enabling this value can reduce the chance of the requested number of nodes to be allocated in the pool.
  final String? interNodeCommunication,

  /// The type of on-premises license to be used when deploying the operating system.
  final String? licenseType,

  /// The maximum number of tasks that can run concurrently on a single compute node in the pool.
  final int? maxTasksPerNode,
  final Map<String, String>? metadata,

  /// A `mount` block that describes mount configuration.
  final List<GetPoolMount>? mounts,

  /// The name of the user account.
  final String? name,
  final List<GetPoolNetworkConfiguration>? networkConfigurations,

  /// The SKU of the node agents in the Batch pool.
  final String? nodeAgentSkuId,

  /// A `nodePlacement` block that describes the placement policy for allocating nodes in the pool.
  final List<GetPoolNodePlacement>? nodePlacements,

  /// Specifies the ephemeral disk placement for operating system disk for all VMs in the pool.
  final String? osDiskPlacement,
  final String? resourceGroupName,

  /// A `startTask` block that describes the start task settings for the Batch pool.
  final List<GetPoolStartTask>? startTasks,

  /// The reference of the storage image used by the nodes in the Batch pool.
  final List<GetPoolStorageImageReference>? storageImageReferences,

  /// A `taskSchedulingPolicy` block that describes how tasks are distributed across compute nodes in a pool.
  final List<GetPoolTaskSchedulingPolicy>? taskSchedulingPolicies,

  /// A `userAccounts` block that describes the list of user accounts to be created on each node in the pool.
  final List<GetPoolUserAccount>? userAccounts,

  /// The size of the VM created in the Batch pool.
  final String? vmSize,

  /// A `windows` block that describes the Windows configuration in the pool.
  final List<GetPoolWindow>? windows,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': ?accountName,
      'autoScales': ?switch (autoScales) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetPoolAutoScale, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'certificates': ?switch (certificates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetPoolCertificate, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'containerConfigurations': ?switch (containerConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPoolContainerConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'dataDisks': ?switch (dataDisks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetPoolDataDisk, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'diskEncryptions': ?switch (diskEncryptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetPoolDiskEncryption, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'displayName': ?displayName,
      'extensions': ?switch (extensions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetPoolExtension, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'fixedScales': ?switch (fixedScales) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetPoolFixedScale, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'interNodeCommunication': ?interNodeCommunication,
      'licenseType': ?licenseType,
      'maxTasksPerNode': ?maxTasksPerNode,
      'metadata': ?metadata,
      'mounts': ?switch (mounts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetPoolMount, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'name': ?name,
      'networkConfigurations': ?switch (networkConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPoolNetworkConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'nodeAgentSkuId': ?nodeAgentSkuId,
      'nodePlacements': ?switch (nodePlacements) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetPoolNodePlacement, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'osDiskPlacement': ?osDiskPlacement,
      'resourceGroupName': ?resourceGroupName,
      'startTasks': ?switch (startTasks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetPoolStartTask, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'storageImageReferences': ?switch (storageImageReferences) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPoolStorageImageReference,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'taskSchedulingPolicies': ?switch (taskSchedulingPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPoolTaskSchedulingPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'userAccounts': ?switch (userAccounts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetPoolUserAccount, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'vmSize': ?vmSize,
      'windows': ?switch (windows) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetPoolWindow, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeOptional(
        map['accountName'],
        pulumi.decodeString,
      ),
      autoScales: pulumi.decodeOptional(
        map['autoScales'],
        (value) => pulumi.decodeObjectList(value, GetPoolAutoScale.fromMap),
      ),
      certificates: pulumi.decodeOptional(
        map['certificates'],
        (value) => pulumi.decodeObjectList(value, GetPoolCertificate.fromMap),
      ),
      containerConfigurations: pulumi.decodeOptional(
        map['containerConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPoolContainerConfiguration.fromMap,
        ),
      ),
      dataDisks: pulumi.decodeOptional(
        map['dataDisks'],
        (value) => pulumi.decodeObjectList(value, GetPoolDataDisk.fromMap),
      ),
      diskEncryptions: pulumi.decodeOptional(
        map['diskEncryptions'],
        (value) =>
            pulumi.decodeObjectList(value, GetPoolDiskEncryption.fromMap),
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      extensions: pulumi.decodeOptional(
        map['extensions'],
        (value) => pulumi.decodeObjectList(value, GetPoolExtension.fromMap),
      ),
      fixedScales: pulumi.decodeOptional(
        map['fixedScales'],
        (value) => pulumi.decodeObjectList(value, GetPoolFixedScale.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      interNodeCommunication: pulumi.decodeOptional(
        map['interNodeCommunication'],
        pulumi.decodeString,
      ),
      licenseType: pulumi.decodeOptional(
        map['licenseType'],
        pulumi.decodeString,
      ),
      maxTasksPerNode: pulumi.decodeOptional(
        map['maxTasksPerNode'],
        pulumi.decodeInt,
      ),
      metadata: pulumi.decodeOptional(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mounts: pulumi.decodeOptional(
        map['mounts'],
        (value) => pulumi.decodeObjectList(value, GetPoolMount.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkConfigurations: pulumi.decodeOptional(
        map['networkConfigurations'],
        (value) =>
            pulumi.decodeObjectList(value, GetPoolNetworkConfiguration.fromMap),
      ),
      nodeAgentSkuId: pulumi.decodeOptional(
        map['nodeAgentSkuId'],
        pulumi.decodeString,
      ),
      nodePlacements: pulumi.decodeOptional(
        map['nodePlacements'],
        (value) => pulumi.decodeObjectList(value, GetPoolNodePlacement.fromMap),
      ),
      osDiskPlacement: pulumi.decodeOptional(
        map['osDiskPlacement'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      startTasks: pulumi.decodeOptional(
        map['startTasks'],
        (value) => pulumi.decodeObjectList(value, GetPoolStartTask.fromMap),
      ),
      storageImageReferences: pulumi.decodeOptional(
        map['storageImageReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPoolStorageImageReference.fromMap,
        ),
      ),
      taskSchedulingPolicies: pulumi.decodeOptional(
        map['taskSchedulingPolicies'],
        (value) =>
            pulumi.decodeObjectList(value, GetPoolTaskSchedulingPolicy.fromMap),
      ),
      userAccounts: pulumi.decodeOptional(
        map['userAccounts'],
        (value) => pulumi.decodeObjectList(value, GetPoolUserAccount.fromMap),
      ),
      vmSize: pulumi.decodeOptional(map['vmSize'], pulumi.decodeString),
      windows: pulumi.decodeOptional(
        map['windows'],
        (value) => pulumi.decodeObjectList(value, GetPoolWindow.fromMap),
      ),
    );
  }
}
