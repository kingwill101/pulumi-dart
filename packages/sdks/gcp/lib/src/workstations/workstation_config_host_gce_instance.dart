// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workstation_config_host_gce_instance_accelerator.dart';
import 'workstation_config_host_gce_instance_boost_config.dart';
import 'workstation_config_host_gce_instance_confidential_instance_config.dart';
import 'workstation_config_host_gce_instance_reservation_affinity.dart';
import 'workstation_config_host_gce_instance_shielded_instance_config.dart';

class const WorkstationConfigHostGceInstance({
  /// An accelerator card attached to the instance.
  /// Structure is documented below.
  final pulumi.Input<List<WorkstationConfigHostGceInstanceAccelerator>?>?
  accelerators,

  /// A list of the boost configurations that workstations created using this workstation configuration are allowed to use.
  /// Structure is documented below.
  final pulumi.Input<List<WorkstationConfigHostGceInstanceBoostConfig>?>?
  boostConfigs,

  /// Size of the boot disk in GB.
  final pulumi.Input<int?>? bootDiskSizeGb,

  /// A set of Compute Engine Confidential VM instance options.
  /// Structure is documented below.
  final pulumi.Input<
    WorkstationConfigHostGceInstanceConfidentialInstanceConfig?
  >?
  confidentialInstanceConfig,

  /// Whether instances have no public IP address.
  final pulumi.Input<bool?>? disablePublicIpAddresses,

  /// Whether to disable SSH access to the VM.
  final pulumi.Input<bool?>? disableSsh,

  /// Whether to enable nested virtualization on the Compute Engine VMs backing the Workstations.
  /// See https://cloud.google.com/workstations/docs/reference/rest/v1/projects.locations.workstationClusters.workstationConfigs#GceInstance.FIELDS.enable_nested_virtualization
  final pulumi.Input<bool?>? enableNestedVirtualization,

  /// Client-specified metadata key-value pairs, to be passed to the start-up script in the VM.
  final pulumi.Input<Map<String, String>?>? instanceMetadata,

  /// The name of a Compute Engine machine type.
  final pulumi.Input<String?>? machineType,

  /// Number of instances to pool for faster workstation startup.
  final pulumi.Input<int?>? poolSize,

  /// (Optional, Beta)
  /// Reservation affinity to setup a GCE instance.
  /// Structure is documented below.
  final pulumi.Input<WorkstationConfigHostGceInstanceReservationAffinity?>?
  reservationAffinity,

  /// Email address of the service account that will be used on VM instances used to support this config. This service account must have permission to pull the specified container image. If not set, VMs will run without a service account, in which case the image must be publicly accessible.
  final pulumi.Input<String?>? serviceAccount,

  /// Scopes to grant to the service_account. Various scopes are automatically added based on feature usage. When specified, users of workstations under this configuration must have `iam.serviceAccounts.actAs` on the service account.
  final pulumi.Input<List<String>?>? serviceAccountScopes,

  /// A set of Compute Engine Shielded instance options.
  /// Structure is documented below.
  final pulumi.Input<WorkstationConfigHostGceInstanceShieldedInstanceConfig?>?
  shieldedInstanceConfig,

  /// Network tags to add to the Compute Engine machines backing the Workstations.
  final pulumi.Input<List<String>?>? tags,

  /// Resource manager tags to be bound to the VM instances backing the Workstations.
  /// Tag keys and values have the same definition as
  /// https://docs.cloud.google.com/resource-manager/docs/tags/tags-overview
  /// Keys must be in the format `tagKeys/{tag_key_id}`, and
  /// values are in the format `tagValues/456`.
  final pulumi.Input<Map<String, String>?>? vmTags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accelerators':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkstationConfigHostGceInstanceAccelerator>,
            List<Map<String, dynamic>>
          >(
            accelerators,
            (value) =>
                pulumi.Input.encodeList<
                  WorkstationConfigHostGceInstanceAccelerator,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'boostConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkstationConfigHostGceInstanceBoostConfig>,
            List<Map<String, dynamic>>
          >(
            boostConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  WorkstationConfigHostGceInstanceBoostConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bootDiskSizeGb': ?bootDiskSizeGb,
      'confidentialInstanceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WorkstationConfigHostGceInstanceConfidentialInstanceConfig,
            Map<String, dynamic>
          >(confidentialInstanceConfig, (value) => value.toMap()),
      'disablePublicIpAddresses': ?disablePublicIpAddresses,
      'disableSsh': ?disableSsh,
      'enableNestedVirtualization': ?enableNestedVirtualization,
      'instanceMetadata': ?instanceMetadata,
      'machineType': ?machineType,
      'poolSize': ?poolSize,
      'reservationAffinity':
          ?pulumi.Input.mapOptionalInputValue<
            WorkstationConfigHostGceInstanceReservationAffinity,
            Map<String, dynamic>
          >(reservationAffinity, (value) => value.toMap()),
      'serviceAccount': ?serviceAccount,
      'serviceAccountScopes': ?serviceAccountScopes,
      'shieldedInstanceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WorkstationConfigHostGceInstanceShieldedInstanceConfig,
            Map<String, dynamic>
          >(shieldedInstanceConfig, (value) => value.toMap()),
      'tags': ?tags,
      'vmTags': ?vmTags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accelerators: pulumi.decodeOptionalInput(
        map['accelerators'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkstationConfigHostGceInstanceAccelerator.fromMap,
        ),
      ),
      boostConfigs: pulumi.decodeOptionalInput(
        map['boostConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkstationConfigHostGceInstanceBoostConfig.fromMap,
        ),
      ),
      bootDiskSizeGb: pulumi.decodeOptionalInput(
        map['bootDiskSizeGb'],
        pulumi.decodeInt,
      ),
      confidentialInstanceConfig: pulumi.decodeOptionalObjectInput(
        map['confidentialInstanceConfig'],
        WorkstationConfigHostGceInstanceConfidentialInstanceConfig.fromMap,
      ),
      disablePublicIpAddresses: pulumi.decodeOptionalInput(
        map['disablePublicIpAddresses'],
        pulumi.decodeBool,
      ),
      disableSsh: pulumi.decodeOptionalInput(
        map['disableSsh'],
        pulumi.decodeBool,
      ),
      enableNestedVirtualization: pulumi.decodeOptionalInput(
        map['enableNestedVirtualization'],
        pulumi.decodeBool,
      ),
      instanceMetadata: pulumi.decodeOptionalInput(
        map['instanceMetadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      machineType: pulumi.decodeOptionalInput(
        map['machineType'],
        pulumi.decodeString,
      ),
      poolSize: pulumi.decodeOptionalInput(map['poolSize'], pulumi.decodeInt),
      reservationAffinity: pulumi.decodeOptionalObjectInput(
        map['reservationAffinity'],
        WorkstationConfigHostGceInstanceReservationAffinity.fromMap,
      ),
      serviceAccount: pulumi.decodeOptionalInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      serviceAccountScopes: pulumi.decodeOptionalInput(
        map['serviceAccountScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      shieldedInstanceConfig: pulumi.decodeOptionalObjectInput(
        map['shieldedInstanceConfig'],
        WorkstationConfigHostGceInstanceShieldedInstanceConfig.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vmTags: pulumi.decodeOptionalInput(
        map['vmTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
