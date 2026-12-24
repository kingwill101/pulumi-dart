// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'accelerator_config_compute_v1.dart';
import 'advanced_machine_features_compute_v1.dart';
import 'attached_disk_compute_v1.dart';
import 'confidential_instance_config_compute_v1.dart';
import 'instance_properties_key_revocation_action_type_compute_v1.dart';
import 'instance_properties_private_ipv6_google_access_compute_v1.dart';
import 'metadata_compute_v1.dart';
import 'network_interface_compute_v1.dart';
import 'network_performance_config_compute_v1.dart';
import 'reservation_affinity_compute_v1.dart';
import 'scheduling_compute_v1.dart';
import 'service_account_compute_v1.dart';
import 'shielded_instance_config_compute_v1.dart';
import 'tags_compute_v1.dart';

class const InstancePropertiesComputeV1({
  /// Controls for advanced machine-related behavior features. Note that for MachineImage, this is not supported yet.
  final pulumi.Input<AdvancedMachineFeaturesComputeV1?>?
  advancedMachineFeatures,

  /// Enables instances created based on these properties to send packets with source IP addresses other than their own and receive packets with destination IP addresses other than their own. If these instances will be used as an IP gateway or it will be set as the next-hop in a Route resource, specify true. If unsure, leave this set to false. See the Enable IP forwarding documentation for more information.
  final pulumi.Input<bool?>? canIpForward,

  /// Specifies the Confidential Instance options. Note that for MachineImage, this is not supported yet.
  final pulumi.Input<ConfidentialInstanceConfigComputeV1?>?
  confidentialInstanceConfig,

  /// An optional text description for the instances that are created from these properties.
  final pulumi.Input<String?>? description,

  /// An array of disks that are associated with the instances that are created from these properties.
  final pulumi.Input<List<AttachedDiskComputeV1>?>? disks,

  /// A list of guest accelerator cards' type and count to use for instances created from these properties.
  final pulumi.Input<List<AcceleratorConfigComputeV1>?>? guestAccelerators,

  /// KeyRevocationActionType of the instance. Supported options are "STOP" and "NONE". The default value is "NONE" if it is not specified.
  final pulumi.Input<InstancePropertiesKeyRevocationActionTypeComputeV1?>?
  keyRevocationActionType,

  /// Labels to apply to instances that are created from these properties.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The machine type to use for instances that are created from these properties.
  final pulumi.Input<String?>? machineType,

  /// The metadata key/value pairs to assign to instances that are created from these properties. These pairs can consist of custom metadata or predefined keys. See Project and instance metadata for more information.
  final pulumi.Input<MetadataComputeV1?>? metadata,

  /// Minimum cpu/platform to be used by instances. The instance may be scheduled on the specified or newer cpu/platform. Applicable values are the friendly names of CPU platforms, such as minCpuPlatform: "Intel Haswell" or minCpuPlatform: "Intel Sandy Bridge". For more information, read Specifying a Minimum CPU Platform.
  final pulumi.Input<String?>? minCpuPlatform,

  /// An array of network access configurations for this interface.
  final pulumi.Input<List<NetworkInterfaceComputeV1>?>? networkInterfaces,

  /// Note that for MachineImage, this is not supported yet.
  final pulumi.Input<NetworkPerformanceConfigComputeV1?>?
  networkPerformanceConfig,

  /// The private IPv6 google access type for VMs. If not specified, use INHERIT_FROM_SUBNETWORK as default. Note that for MachineImage, this is not supported yet.
  final pulumi.Input<InstancePropertiesPrivateIpv6GoogleAccessComputeV1?>?
  privateIpv6GoogleAccess,

  /// Specifies the reservations that instances can consume from. Note that for MachineImage, this is not supported yet.
  final pulumi.Input<ReservationAffinityComputeV1?>? reservationAffinity,

  /// Resource manager tags to be bound to the instance. Tag keys and values have the same definition as resource manager tags. Keys must be in the format `tagKeys/{tag_key_id}`, and values are in the format `tagValues/456`. The field is ignored (both PUT & PATCH) when empty.
  final pulumi.Input<Map<String, String>?>? resourceManagerTags,

  /// Resource policies (names, not URLs) applied to instances created from these properties. Note that for MachineImage, this is not supported yet.
  final pulumi.Input<List<String>?>? resourcePolicies,

  /// Specifies the scheduling options for the instances that are created from these properties.
  final pulumi.Input<SchedulingComputeV1?>? scheduling,

  /// A list of service accounts with specified scopes. Access tokens for these service accounts are available to the instances that are created from these properties. Use metadata queries to obtain the access tokens for these instances.
  final pulumi.Input<List<ServiceAccountComputeV1>?>? serviceAccounts,

  /// Note that for MachineImage, this is not supported yet.
  final pulumi.Input<ShieldedInstanceConfigComputeV1?>? shieldedInstanceConfig,

  /// A list of tags to apply to the instances that are created from these properties. The tags identify valid sources or targets for network firewalls. The setTags method can modify this list of tags. Each tag within the list must comply with RFC1035.
  final pulumi.Input<TagsComputeV1?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedMachineFeatures':
          ?pulumi.Input.mapOptionalInputValue<
            AdvancedMachineFeaturesComputeV1,
            Map<String, dynamic>
          >(advancedMachineFeatures, (value) => value.toMap()),
      'canIpForward': ?canIpForward,
      'confidentialInstanceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConfidentialInstanceConfigComputeV1,
            Map<String, dynamic>
          >(confidentialInstanceConfig, (value) => value.toMap()),
      'description': ?description,
      'disks':
          ?pulumi.Input.mapOptionalInputValue<
            List<AttachedDiskComputeV1>,
            List<Map<String, dynamic>>
          >(
            disks,
            (value) =>
                pulumi.Input.encodeList<
                  AttachedDiskComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'guestAccelerators':
          ?pulumi.Input.mapOptionalInputValue<
            List<AcceleratorConfigComputeV1>,
            List<Map<String, dynamic>>
          >(
            guestAccelerators,
            (value) =>
                pulumi.Input.encodeList<
                  AcceleratorConfigComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'keyRevocationActionType':
          ?pulumi.Input.mapOptionalInputValue<
            InstancePropertiesKeyRevocationActionTypeComputeV1,
            String
          >(keyRevocationActionType, (value) => value.wireValue),
      'labels': ?labels,
      'machineType': ?machineType,
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            MetadataComputeV1,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
      'minCpuPlatform': ?minCpuPlatform,
      'networkInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInterfaceComputeV1>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInterfaceComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkPerformanceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkPerformanceConfigComputeV1,
            Map<String, dynamic>
          >(networkPerformanceConfig, (value) => value.toMap()),
      'privateIpv6GoogleAccess':
          ?pulumi.Input.mapOptionalInputValue<
            InstancePropertiesPrivateIpv6GoogleAccessComputeV1,
            String
          >(privateIpv6GoogleAccess, (value) => value.wireValue),
      'reservationAffinity':
          ?pulumi.Input.mapOptionalInputValue<
            ReservationAffinityComputeV1,
            Map<String, dynamic>
          >(reservationAffinity, (value) => value.toMap()),
      'resourceManagerTags': ?resourceManagerTags,
      'resourcePolicies': ?resourcePolicies,
      'scheduling':
          ?pulumi.Input.mapOptionalInputValue<
            SchedulingComputeV1,
            Map<String, dynamic>
          >(scheduling, (value) => value.toMap()),
      'serviceAccounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceAccountComputeV1>,
            List<Map<String, dynamic>>
          >(
            serviceAccounts,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceAccountComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'shieldedInstanceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ShieldedInstanceConfigComputeV1,
            Map<String, dynamic>
          >(shieldedInstanceConfig, (value) => value.toMap()),
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            TagsComputeV1,
            Map<String, dynamic>
          >(tags, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedMachineFeatures: pulumi.decodeOptionalObjectInput(
        map['advancedMachineFeatures'],
        AdvancedMachineFeaturesComputeV1.fromMap,
      ),
      canIpForward: pulumi.decodeOptionalInput(
        map['canIpForward'],
        pulumi.decodeBool,
      ),
      confidentialInstanceConfig: pulumi.decodeOptionalObjectInput(
        map['confidentialInstanceConfig'],
        ConfidentialInstanceConfigComputeV1.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      disks: pulumi.decodeOptionalInput(
        map['disks'],
        (value) =>
            pulumi.decodeObjectList(value, AttachedDiskComputeV1.fromMap),
      ),
      guestAccelerators: pulumi.decodeOptionalInput(
        map['guestAccelerators'],
        (value) =>
            pulumi.decodeObjectList(value, AcceleratorConfigComputeV1.fromMap),
      ),
      keyRevocationActionType: pulumi.decodeEnumOptionalInput(
        map['keyRevocationActionType'],
        InstancePropertiesKeyRevocationActionTypeComputeV1.fromValue,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      machineType: pulumi.decodeOptionalInput(
        map['machineType'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        MetadataComputeV1.fromMap,
      ),
      minCpuPlatform: pulumi.decodeOptionalInput(
        map['minCpuPlatform'],
        pulumi.decodeString,
      ),
      networkInterfaces: pulumi.decodeOptionalInput(
        map['networkInterfaces'],
        (value) =>
            pulumi.decodeObjectList(value, NetworkInterfaceComputeV1.fromMap),
      ),
      networkPerformanceConfig: pulumi.decodeOptionalObjectInput(
        map['networkPerformanceConfig'],
        NetworkPerformanceConfigComputeV1.fromMap,
      ),
      privateIpv6GoogleAccess: pulumi.decodeEnumOptionalInput(
        map['privateIpv6GoogleAccess'],
        InstancePropertiesPrivateIpv6GoogleAccessComputeV1.fromValue,
      ),
      reservationAffinity: pulumi.decodeOptionalObjectInput(
        map['reservationAffinity'],
        ReservationAffinityComputeV1.fromMap,
      ),
      resourceManagerTags: pulumi.decodeOptionalInput(
        map['resourceManagerTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourcePolicies: pulumi.decodeOptionalInput(
        map['resourcePolicies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scheduling: pulumi.decodeOptionalObjectInput(
        map['scheduling'],
        SchedulingComputeV1.fromMap,
      ),
      serviceAccounts: pulumi.decodeOptionalInput(
        map['serviceAccounts'],
        (value) =>
            pulumi.decodeObjectList(value, ServiceAccountComputeV1.fromMap),
      ),
      shieldedInstanceConfig: pulumi.decodeOptionalObjectInput(
        map['shieldedInstanceConfig'],
        ShieldedInstanceConfigComputeV1.fromMap,
      ),
      tags: pulumi.decodeOptionalObjectInput(
        map['tags'],
        TagsComputeV1.fromMap,
      ),
    );
  }
}
