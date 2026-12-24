// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_advanced_machine_feature.dart';
import 'get_instance_attached_disk.dart';
import 'get_instance_boot_disk.dart';
import 'get_instance_confidential_instance_config.dart';
import 'get_instance_guest_accelerator.dart';
import 'get_instance_instance_encryption_key.dart';
import 'get_instance_network_interface.dart';
import 'get_instance_network_performance_config.dart';
import 'get_instance_param.dart';
import 'get_instance_reservation_affinity.dart';
import 'get_instance_scheduling.dart';
import 'get_instance_scratch_disk.dart';
import 'get_instance_service_account.dart';
import 'get_instance_shielded_instance_config.dart';
import 'get_instance_workload_identity_config.dart';

/// Result data returned by getInstance.
class const GetInstanceResult({
  final List<GetInstanceAdvancedMachineFeature>? advancedMachineFeatures,
  final bool? allowStoppingForUpdate,

  /// List of disks attached to the instance. Structure is documented below.
  final List<GetInstanceAttachedDisk>? attachedDisks,

  /// The boot disk for the instance. Structure is documented below.
  final List<GetInstanceBootDisk>? bootDisks,

  /// Whether sending and receiving of packets with non-matching source or destination IPs is allowed.
  final bool? canIpForward,
  final List<GetInstanceConfidentialInstanceConfig>?
  confidentialInstanceConfigs,

  /// The CPU platform used by this instance.
  final String? cpuPlatform,

  /// Creation timestamp in RFC3339 text format.
  final String? creationTimestamp,

  /// The current status of the instance. This could be one of the following values: PROVISIONING, STAGING, RUNNING, STOPPING, SUSPENDING, SUSPENDED, REPAIRING, and TERMINATED. For more information about the status of the instance, see [Instance life cycle](https://cloud.google.com/compute/docs/instances/instance-life-cycle).
  final String? currentStatus,
  final String? deletionPolicy,

  /// Whether deletion protection is enabled on this instance.
  final bool? deletionProtection,

  /// A brief description of the resource.
  final String? description,
  final String? desiredStatus,
  final Map<String, String>? effectiveLabels,

  /// Whether the instance has virtual displays enabled.
  final bool? enableDisplay,
  final bool? eraseWindowsVssSignature,

  /// List of the type and count of accelerator cards attached to the instance. Structure is documented below.
  final List<GetInstanceGuestAccelerator>? guestAccelerators,
  final String? hostname,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetInstanceInstanceEncryptionKey>? instanceEncryptionKeys,

  /// The server-assigned unique identifier of this instance.
  final String? instanceId,

  /// Action to be taken when a customer's encryption key is revoked.
  final String? keyRevocationActionType,

  /// The unique fingerprint of the labels.
  final String? labelFingerprint,

  /// A set of key/value label pairs assigned to the disk.
  final Map<String, String>? labels,

  /// The machine type to create.
  final String? machineType,

  /// Metadata key/value pairs made available within the instance.
  final Map<String, String>? metadata,

  /// The unique fingerprint of the metadata.
  final String? metadataFingerprint,
  final String? metadataStartupScript,

  /// The minimum CPU platform specified for the VM instance. Set to "AUTOMATIC" to remove a previously-set value.
  final String? minCpuPlatform,
  final String? name,

  /// The networks attached to the instance. Structure is documented below.
  final List<GetInstanceNetworkInterface>? networkInterfaces,

  /// The network performance configuration setting for the instance, if set. Structure is documented below.
  final List<GetInstanceNetworkPerformanceConfig>? networkPerformanceConfigs,
  final List<GetInstanceParam>? params,
  final Map<String, String>? partnerMetadata,
  final String? project,
  final Map<String, String>? pulumiLabels,
  final List<GetInstanceReservationAffinity>? reservationAffinities,

  /// A list of selfLinks to resource policies attached to the selected `bootDisk`
  final List<String>? resourcePolicies,

  /// The scheduling strategy being used by the instance. Structure is documented below
  final List<GetInstanceScheduling>? schedulings,

  /// The scratch disks attached to the instance. Structure is documented below.
  final List<GetInstanceScratchDisk>? scratchDisks,

  /// The URI of the created resource.
  final String? selfLink,

  /// The service account to attach to the instance. Structure is documented below.
  final List<GetInstanceServiceAccount>? serviceAccounts,

  /// The shielded vm config being used by the instance. Structure is documented below.
  final List<GetInstanceShieldedInstanceConfig>? shieldedInstanceConfigs,

  /// The list of tags attached to the instance.
  final List<String>? tags,

  /// The unique fingerprint of the tags.
  final String? tagsFingerprint,
  final List<GetInstanceWorkloadIdentityConfig>? workloadIdentityConfigs,
  final String? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedMachineFeatures': ?switch (advancedMachineFeatures) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceAdvancedMachineFeature,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'allowStoppingForUpdate': ?allowStoppingForUpdate,
      'attachedDisks': ?switch (attachedDisks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceAttachedDisk,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'bootDisks': ?switch (bootDisks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetInstanceBootDisk, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'canIpForward': ?canIpForward,
      'confidentialInstanceConfigs': ?switch (confidentialInstanceConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceConfidentialInstanceConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'cpuPlatform': ?cpuPlatform,
      'creationTimestamp': ?creationTimestamp,
      'currentStatus': ?currentStatus,
      'deletionPolicy': ?deletionPolicy,
      'deletionProtection': ?deletionProtection,
      'description': ?description,
      'desiredStatus': ?desiredStatus,
      'effectiveLabels': ?effectiveLabels,
      'enableDisplay': ?enableDisplay,
      'eraseWindowsVssSignature': ?eraseWindowsVssSignature,
      'guestAccelerators': ?switch (guestAccelerators) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceGuestAccelerator,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'hostname': ?hostname,
      'id': ?id,
      'instanceEncryptionKeys': ?switch (instanceEncryptionKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceInstanceEncryptionKey,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'instanceId': ?instanceId,
      'keyRevocationActionType': ?keyRevocationActionType,
      'labelFingerprint': ?labelFingerprint,
      'labels': ?labels,
      'machineType': ?machineType,
      'metadata': ?metadata,
      'metadataFingerprint': ?metadataFingerprint,
      'metadataStartupScript': ?metadataStartupScript,
      'minCpuPlatform': ?minCpuPlatform,
      'name': ?name,
      'networkInterfaces': ?switch (networkInterfaces) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceNetworkInterface,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'networkPerformanceConfigs': ?switch (networkPerformanceConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceNetworkPerformanceConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'params': ?switch (params) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetInstanceParam, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'partnerMetadata': ?partnerMetadata,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'reservationAffinities': ?switch (reservationAffinities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceReservationAffinity,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'resourcePolicies': ?resourcePolicies,
      'schedulings': ?switch (schedulings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetInstanceScheduling, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'scratchDisks': ?switch (scratchDisks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetInstanceScratchDisk, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'selfLink': ?selfLink,
      'serviceAccounts': ?switch (serviceAccounts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceServiceAccount,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'shieldedInstanceConfigs': ?switch (shieldedInstanceConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceShieldedInstanceConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tags': ?tags,
      'tagsFingerprint': ?tagsFingerprint,
      'workloadIdentityConfigs': ?switch (workloadIdentityConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceWorkloadIdentityConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedMachineFeatures: pulumi.decodeOptional(
        map['advancedMachineFeatures'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceAdvancedMachineFeature.fromMap,
        ),
      ),
      allowStoppingForUpdate: pulumi.decodeOptional(
        map['allowStoppingForUpdate'],
        pulumi.decodeBool,
      ),
      attachedDisks: pulumi.decodeOptional(
        map['attachedDisks'],
        (value) =>
            pulumi.decodeObjectList(value, GetInstanceAttachedDisk.fromMap),
      ),
      bootDisks: pulumi.decodeOptional(
        map['bootDisks'],
        (value) => pulumi.decodeObjectList(value, GetInstanceBootDisk.fromMap),
      ),
      canIpForward: pulumi.decodeOptional(
        map['canIpForward'],
        pulumi.decodeBool,
      ),
      confidentialInstanceConfigs: pulumi.decodeOptional(
        map['confidentialInstanceConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceConfidentialInstanceConfig.fromMap,
        ),
      ),
      cpuPlatform: pulumi.decodeOptional(
        map['cpuPlatform'],
        pulumi.decodeString,
      ),
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      currentStatus: pulumi.decodeOptional(
        map['currentStatus'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeOptional(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      desiredStatus: pulumi.decodeOptional(
        map['desiredStatus'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      enableDisplay: pulumi.decodeOptional(
        map['enableDisplay'],
        pulumi.decodeBool,
      ),
      eraseWindowsVssSignature: pulumi.decodeOptional(
        map['eraseWindowsVssSignature'],
        pulumi.decodeBool,
      ),
      guestAccelerators: pulumi.decodeOptional(
        map['guestAccelerators'],
        (value) =>
            pulumi.decodeObjectList(value, GetInstanceGuestAccelerator.fromMap),
      ),
      hostname: pulumi.decodeOptional(map['hostname'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceEncryptionKeys: pulumi.decodeOptional(
        map['instanceEncryptionKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceInstanceEncryptionKey.fromMap,
        ),
      ),
      instanceId: pulumi.decodeOptional(map['instanceId'], pulumi.decodeString),
      keyRevocationActionType: pulumi.decodeOptional(
        map['keyRevocationActionType'],
        pulumi.decodeString,
      ),
      labelFingerprint: pulumi.decodeOptional(
        map['labelFingerprint'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      machineType: pulumi.decodeOptional(
        map['machineType'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptional(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      metadataFingerprint: pulumi.decodeOptional(
        map['metadataFingerprint'],
        pulumi.decodeString,
      ),
      metadataStartupScript: pulumi.decodeOptional(
        map['metadataStartupScript'],
        pulumi.decodeString,
      ),
      minCpuPlatform: pulumi.decodeOptional(
        map['minCpuPlatform'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkInterfaces: pulumi.decodeOptional(
        map['networkInterfaces'],
        (value) =>
            pulumi.decodeObjectList(value, GetInstanceNetworkInterface.fromMap),
      ),
      networkPerformanceConfigs: pulumi.decodeOptional(
        map['networkPerformanceConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceNetworkPerformanceConfig.fromMap,
        ),
      ),
      params: pulumi.decodeOptional(
        map['params'],
        (value) => pulumi.decodeObjectList(value, GetInstanceParam.fromMap),
      ),
      partnerMetadata: pulumi.decodeOptional(
        map['partnerMetadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      reservationAffinities: pulumi.decodeOptional(
        map['reservationAffinities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceReservationAffinity.fromMap,
        ),
      ),
      resourcePolicies: pulumi.decodeOptional(
        map['resourcePolicies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      schedulings: pulumi.decodeOptional(
        map['schedulings'],
        (value) =>
            pulumi.decodeObjectList(value, GetInstanceScheduling.fromMap),
      ),
      scratchDisks: pulumi.decodeOptional(
        map['scratchDisks'],
        (value) =>
            pulumi.decodeObjectList(value, GetInstanceScratchDisk.fromMap),
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      serviceAccounts: pulumi.decodeOptional(
        map['serviceAccounts'],
        (value) =>
            pulumi.decodeObjectList(value, GetInstanceServiceAccount.fromMap),
      ),
      shieldedInstanceConfigs: pulumi.decodeOptional(
        map['shieldedInstanceConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceShieldedInstanceConfig.fromMap,
        ),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tagsFingerprint: pulumi.decodeOptional(
        map['tagsFingerprint'],
        pulumi.decodeString,
      ),
      workloadIdentityConfigs: pulumi.decodeOptional(
        map['workloadIdentityConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceWorkloadIdentityConfig.fromMap,
        ),
      ),
      zone: pulumi.decodeOptional(map['zone'], pulumi.decodeString),
    );
  }
}
