// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'accelerator_config_response_compute_v1.dart';
import 'advanced_machine_features_response_compute_v1.dart';
import 'attached_disk_response_compute_v1.dart';
import 'confidential_instance_config_response_compute_v1.dart';
import 'metadata_response_compute_v1.dart';
import 'network_interface_response_compute_v1.dart';
import 'network_performance_config_response_compute_v1.dart';
import 'reservation_affinity_response_compute_v1.dart';
import 'scheduling_response_compute_v1.dart';
import 'service_account_response_compute_v1.dart';
import 'shielded_instance_config_response_compute_v1.dart';
import 'tags_response_compute_v1.dart';

class const InstancePropertiesResponseComputeV1({
  /// Controls for advanced machine-related behavior features. Note that for MachineImage, this is not supported yet.
  required final pulumi.Input<AdvancedMachineFeaturesResponseComputeV1>
  advancedMachineFeatures,

  /// Enables instances created based on these properties to send packets with source IP addresses other than their own and receive packets with destination IP addresses other than their own. If these instances will be used as an IP gateway or it will be set as the next-hop in a Route resource, specify true. If unsure, leave this set to false. See the Enable IP forwarding documentation for more information.
  required final pulumi.Input<bool> canIpForward,

  /// Specifies the Confidential Instance options. Note that for MachineImage, this is not supported yet.
  required final pulumi.Input<ConfidentialInstanceConfigResponseComputeV1>
  confidentialInstanceConfig,

  /// An optional text description for the instances that are created from these properties.
  required final pulumi.Input<String> description,

  /// An array of disks that are associated with the instances that are created from these properties.
  required final pulumi.Input<List<AttachedDiskResponseComputeV1>> disks,

  /// A list of guest accelerator cards' type and count to use for instances created from these properties.
  required final pulumi.Input<List<AcceleratorConfigResponseComputeV1>>
  guestAccelerators,

  /// KeyRevocationActionType of the instance. Supported options are "STOP" and "NONE". The default value is "NONE" if it is not specified.
  required final pulumi.Input<String> keyRevocationActionType,

  /// Labels to apply to instances that are created from these properties.
  required final pulumi.Input<Map<String, String>> labels,

  /// The machine type to use for instances that are created from these properties.
  required final pulumi.Input<String> machineType,

  /// The metadata key/value pairs to assign to instances that are created from these properties. These pairs can consist of custom metadata or predefined keys. See Project and instance metadata for more information.
  required final pulumi.Input<MetadataResponseComputeV1> metadata,

  /// Minimum cpu/platform to be used by instances. The instance may be scheduled on the specified or newer cpu/platform. Applicable values are the friendly names of CPU platforms, such as minCpuPlatform: "Intel Haswell" or minCpuPlatform: "Intel Sandy Bridge". For more information, read Specifying a Minimum CPU Platform.
  required final pulumi.Input<String> minCpuPlatform,

  /// An array of network access configurations for this interface.
  required final pulumi.Input<List<NetworkInterfaceResponseComputeV1>>
  networkInterfaces,

  /// Note that for MachineImage, this is not supported yet.
  required final pulumi.Input<NetworkPerformanceConfigResponseComputeV1>
  networkPerformanceConfig,

  /// The private IPv6 google access type for VMs. If not specified, use INHERIT_FROM_SUBNETWORK as default. Note that for MachineImage, this is not supported yet.
  required final pulumi.Input<String> privateIpv6GoogleAccess,

  /// Specifies the reservations that instances can consume from. Note that for MachineImage, this is not supported yet.
  required final pulumi.Input<ReservationAffinityResponseComputeV1>
  reservationAffinity,

  /// Resource manager tags to be bound to the instance. Tag keys and values have the same definition as resource manager tags. Keys must be in the format `tagKeys/{tag_key_id}`, and values are in the format `tagValues/456`. The field is ignored (both PUT & PATCH) when empty.
  required final pulumi.Input<Map<String, String>> resourceManagerTags,

  /// Resource policies (names, not URLs) applied to instances created from these properties. Note that for MachineImage, this is not supported yet.
  required final pulumi.Input<List<String>> resourcePolicies,

  /// Specifies the scheduling options for the instances that are created from these properties.
  required final pulumi.Input<SchedulingResponseComputeV1> scheduling,

  /// A list of service accounts with specified scopes. Access tokens for these service accounts are available to the instances that are created from these properties. Use metadata queries to obtain the access tokens for these instances.
  required final pulumi.Input<List<ServiceAccountResponseComputeV1>>
  serviceAccounts,

  /// Note that for MachineImage, this is not supported yet.
  required final pulumi.Input<ShieldedInstanceConfigResponseComputeV1>
  shieldedInstanceConfig,

  /// A list of tags to apply to the instances that are created from these properties. The tags identify valid sources or targets for network firewalls. The setTags method can modify this list of tags. Each tag within the list must comply with RFC1035.
  required final pulumi.Input<TagsResponseComputeV1> tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedMachineFeatures':
          pulumi.Input.mapInputValue<
            AdvancedMachineFeaturesResponseComputeV1,
            Map<String, dynamic>
          >(advancedMachineFeatures, (value) => value.toMap()),
      'canIpForward': canIpForward,
      'confidentialInstanceConfig':
          pulumi.Input.mapInputValue<
            ConfidentialInstanceConfigResponseComputeV1,
            Map<String, dynamic>
          >(confidentialInstanceConfig, (value) => value.toMap()),
      'description': description,
      'disks':
          pulumi.Input.mapInputValue<
            List<AttachedDiskResponseComputeV1>,
            List<Map<String, dynamic>>
          >(
            disks,
            (value) =>
                pulumi.Input.encodeList<
                  AttachedDiskResponseComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'guestAccelerators':
          pulumi.Input.mapInputValue<
            List<AcceleratorConfigResponseComputeV1>,
            List<Map<String, dynamic>>
          >(
            guestAccelerators,
            (value) =>
                pulumi.Input.encodeList<
                  AcceleratorConfigResponseComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'keyRevocationActionType': keyRevocationActionType,
      'labels': labels,
      'machineType': machineType,
      'metadata':
          pulumi.Input.mapInputValue<
            MetadataResponseComputeV1,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
      'minCpuPlatform': minCpuPlatform,
      'networkInterfaces':
          pulumi.Input.mapInputValue<
            List<NetworkInterfaceResponseComputeV1>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInterfaceResponseComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkPerformanceConfig':
          pulumi.Input.mapInputValue<
            NetworkPerformanceConfigResponseComputeV1,
            Map<String, dynamic>
          >(networkPerformanceConfig, (value) => value.toMap()),
      'privateIpv6GoogleAccess': privateIpv6GoogleAccess,
      'reservationAffinity':
          pulumi.Input.mapInputValue<
            ReservationAffinityResponseComputeV1,
            Map<String, dynamic>
          >(reservationAffinity, (value) => value.toMap()),
      'resourceManagerTags': resourceManagerTags,
      'resourcePolicies': resourcePolicies,
      'scheduling':
          pulumi.Input.mapInputValue<
            SchedulingResponseComputeV1,
            Map<String, dynamic>
          >(scheduling, (value) => value.toMap()),
      'serviceAccounts':
          pulumi.Input.mapInputValue<
            List<ServiceAccountResponseComputeV1>,
            List<Map<String, dynamic>>
          >(
            serviceAccounts,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceAccountResponseComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'shieldedInstanceConfig':
          pulumi.Input.mapInputValue<
            ShieldedInstanceConfigResponseComputeV1,
            Map<String, dynamic>
          >(shieldedInstanceConfig, (value) => value.toMap()),
      'tags':
          pulumi.Input.mapInputValue<
            TagsResponseComputeV1,
            Map<String, dynamic>
          >(tags, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedMachineFeatures: pulumi.decodeObjectInput(
        map['advancedMachineFeatures'],
        AdvancedMachineFeaturesResponseComputeV1.fromMap,
      ),
      canIpForward: pulumi.decodeInput(map['canIpForward'], pulumi.decodeBool),
      confidentialInstanceConfig: pulumi.decodeObjectInput(
        map['confidentialInstanceConfig'],
        ConfidentialInstanceConfigResponseComputeV1.fromMap,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      disks: pulumi.decodeInput(
        map['disks'],
        (value) => pulumi.decodeObjectList(
          value,
          AttachedDiskResponseComputeV1.fromMap,
        ),
      ),
      guestAccelerators: pulumi.decodeInput(
        map['guestAccelerators'],
        (value) => pulumi.decodeObjectList(
          value,
          AcceleratorConfigResponseComputeV1.fromMap,
        ),
      ),
      keyRevocationActionType: pulumi.decodeInput(
        map['keyRevocationActionType'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      machineType: pulumi.decodeInput(map['machineType'], pulumi.decodeString),
      metadata: pulumi.decodeObjectInput(
        map['metadata'],
        MetadataResponseComputeV1.fromMap,
      ),
      minCpuPlatform: pulumi.decodeInput(
        map['minCpuPlatform'],
        pulumi.decodeString,
      ),
      networkInterfaces: pulumi.decodeInput(
        map['networkInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInterfaceResponseComputeV1.fromMap,
        ),
      ),
      networkPerformanceConfig: pulumi.decodeObjectInput(
        map['networkPerformanceConfig'],
        NetworkPerformanceConfigResponseComputeV1.fromMap,
      ),
      privateIpv6GoogleAccess: pulumi.decodeInput(
        map['privateIpv6GoogleAccess'],
        pulumi.decodeString,
      ),
      reservationAffinity: pulumi.decodeObjectInput(
        map['reservationAffinity'],
        ReservationAffinityResponseComputeV1.fromMap,
      ),
      resourceManagerTags: pulumi.decodeInput(
        map['resourceManagerTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourcePolicies: pulumi.decodeInput(
        map['resourcePolicies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scheduling: pulumi.decodeObjectInput(
        map['scheduling'],
        SchedulingResponseComputeV1.fromMap,
      ),
      serviceAccounts: pulumi.decodeInput(
        map['serviceAccounts'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceAccountResponseComputeV1.fromMap,
        ),
      ),
      shieldedInstanceConfig: pulumi.decodeObjectInput(
        map['shieldedInstanceConfig'],
        ShieldedInstanceConfigResponseComputeV1.fromMap,
      ),
      tags: pulumi.decodeObjectInput(
        map['tags'],
        TagsResponseComputeV1.fromMap,
      ),
    );
  }
}
