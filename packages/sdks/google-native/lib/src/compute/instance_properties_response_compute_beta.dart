// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'accelerator_config_response_compute_beta.dart';
import 'advanced_machine_features_response_compute_beta.dart';
import 'attached_disk_response_compute_beta.dart';
import 'confidential_instance_config_response_compute_beta.dart';
import 'display_device_response_compute_beta.dart';
import 'metadata_response_compute_beta.dart';
import 'network_interface_response_compute_beta.dart';
import 'network_performance_config_response_compute_beta.dart';
import 'reservation_affinity_response_compute_beta.dart';
import 'scheduling_response_compute_beta.dart';
import 'service_account_response_compute_beta.dart';
import 'shielded_instance_config_response_compute_beta.dart';
import 'shielded_vm_config_response_compute_beta.dart';
import 'tags_response_compute_beta.dart';

class const InstancePropertiesResponseComputeBeta({
  /// Controls for advanced machine-related behavior features. Note that for MachineImage, this is not supported yet.
  required final pulumi.Input<AdvancedMachineFeaturesResponseComputeBeta>
  advancedMachineFeatures,

  /// Enables instances created based on these properties to send packets with source IP addresses other than their own and receive packets with destination IP addresses other than their own. If these instances will be used as an IP gateway or it will be set as the next-hop in a Route resource, specify true. If unsure, leave this set to false. See the Enable IP forwarding documentation for more information.
  required final pulumi.Input<bool> canIpForward,

  /// Specifies the Confidential Instance options. Note that for MachineImage, this is not supported yet.
  required final pulumi.Input<ConfidentialInstanceConfigResponseComputeBeta>
  confidentialInstanceConfig,

  /// An optional text description for the instances that are created from these properties.
  required final pulumi.Input<String> description,

  /// An array of disks that are associated with the instances that are created from these properties.
  required final pulumi.Input<List<AttachedDiskResponseComputeBeta>> disks,

  /// Display Device properties to enable support for remote display products like: Teradici, VNC and TeamViewer Note that for MachineImage, this is not supported yet.
  required final pulumi.Input<DisplayDeviceResponseComputeBeta> displayDevice,

  /// A list of guest accelerator cards' type and count to use for instances created from these properties.
  required final pulumi.Input<List<AcceleratorConfigResponseComputeBeta>>
  guestAccelerators,

  /// KeyRevocationActionType of the instance. Supported options are "STOP" and "NONE". The default value is "NONE" if it is not specified.
  required final pulumi.Input<String> keyRevocationActionType,

  /// Labels to apply to instances that are created from these properties.
  required final pulumi.Input<Map<String, String>> labels,

  /// The machine type to use for instances that are created from these properties.
  required final pulumi.Input<String> machineType,

  /// The metadata key/value pairs to assign to instances that are created from these properties. These pairs can consist of custom metadata or predefined keys. See Project and instance metadata for more information.
  required final pulumi.Input<MetadataResponseComputeBeta> metadata,

  /// Minimum cpu/platform to be used by instances. The instance may be scheduled on the specified or newer cpu/platform. Applicable values are the friendly names of CPU platforms, such as minCpuPlatform: "Intel Haswell" or minCpuPlatform: "Intel Sandy Bridge". For more information, read Specifying a Minimum CPU Platform.
  required final pulumi.Input<String> minCpuPlatform,

  /// An array of network access configurations for this interface.
  required final pulumi.Input<List<NetworkInterfaceResponseComputeBeta>>
  networkInterfaces,

  /// Note that for MachineImage, this is not supported yet.
  required final pulumi.Input<NetworkPerformanceConfigResponseComputeBeta>
  networkPerformanceConfig,

  /// PostKeyRevocationActionType of the instance.
  required final pulumi.Input<String> postKeyRevocationActionType,

  /// The private IPv6 google access type for VMs. If not specified, use INHERIT_FROM_SUBNETWORK as default. Note that for MachineImage, this is not supported yet.
  required final pulumi.Input<String> privateIpv6GoogleAccess,

  /// Specifies the reservations that instances can consume from. Note that for MachineImage, this is not supported yet.
  required final pulumi.Input<ReservationAffinityResponseComputeBeta>
  reservationAffinity,

  /// Resource manager tags to be bound to the instance. Tag keys and values have the same definition as resource manager tags. Keys must be in the format `tagKeys/{tag_key_id}`, and values are in the format `tagValues/456`. The field is ignored (both PUT & PATCH) when empty.
  required final pulumi.Input<Map<String, String>> resourceManagerTags,

  /// Resource policies (names, not URLs) applied to instances created from these properties. Note that for MachineImage, this is not supported yet.
  required final pulumi.Input<List<String>> resourcePolicies,

  /// Specifies the scheduling options for the instances that are created from these properties.
  required final pulumi.Input<SchedulingResponseComputeBeta> scheduling,

  /// A list of service accounts with specified scopes. Access tokens for these service accounts are available to the instances that are created from these properties. Use metadata queries to obtain the access tokens for these instances.
  required final pulumi.Input<List<ServiceAccountResponseComputeBeta>>
  serviceAccounts,

  /// Note that for MachineImage, this is not supported yet.
  required final pulumi.Input<ShieldedInstanceConfigResponseComputeBeta>
  shieldedInstanceConfig,

  /// Specifies the Shielded VM options for the instances that are created from these properties.
  required final pulumi.Input<ShieldedVmConfigResponseComputeBeta>
  shieldedVmConfig,

  /// A list of tags to apply to the instances that are created from these properties. The tags identify valid sources or targets for network firewalls. The setTags method can modify this list of tags. Each tag within the list must comply with RFC1035.
  required final pulumi.Input<TagsResponseComputeBeta> tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedMachineFeatures':
          pulumi.Input.mapInputValue<
            AdvancedMachineFeaturesResponseComputeBeta,
            Map<String, dynamic>
          >(advancedMachineFeatures, (value) => value.toMap()),
      'canIpForward': canIpForward,
      'confidentialInstanceConfig':
          pulumi.Input.mapInputValue<
            ConfidentialInstanceConfigResponseComputeBeta,
            Map<String, dynamic>
          >(confidentialInstanceConfig, (value) => value.toMap()),
      'description': description,
      'disks':
          pulumi.Input.mapInputValue<
            List<AttachedDiskResponseComputeBeta>,
            List<Map<String, dynamic>>
          >(
            disks,
            (value) =>
                pulumi.Input.encodeList<
                  AttachedDiskResponseComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'displayDevice':
          pulumi.Input.mapInputValue<
            DisplayDeviceResponseComputeBeta,
            Map<String, dynamic>
          >(displayDevice, (value) => value.toMap()),
      'guestAccelerators':
          pulumi.Input.mapInputValue<
            List<AcceleratorConfigResponseComputeBeta>,
            List<Map<String, dynamic>>
          >(
            guestAccelerators,
            (value) =>
                pulumi.Input.encodeList<
                  AcceleratorConfigResponseComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'keyRevocationActionType': keyRevocationActionType,
      'labels': labels,
      'machineType': machineType,
      'metadata':
          pulumi.Input.mapInputValue<
            MetadataResponseComputeBeta,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
      'minCpuPlatform': minCpuPlatform,
      'networkInterfaces':
          pulumi.Input.mapInputValue<
            List<NetworkInterfaceResponseComputeBeta>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInterfaceResponseComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkPerformanceConfig':
          pulumi.Input.mapInputValue<
            NetworkPerformanceConfigResponseComputeBeta,
            Map<String, dynamic>
          >(networkPerformanceConfig, (value) => value.toMap()),
      'postKeyRevocationActionType': postKeyRevocationActionType,
      'privateIpv6GoogleAccess': privateIpv6GoogleAccess,
      'reservationAffinity':
          pulumi.Input.mapInputValue<
            ReservationAffinityResponseComputeBeta,
            Map<String, dynamic>
          >(reservationAffinity, (value) => value.toMap()),
      'resourceManagerTags': resourceManagerTags,
      'resourcePolicies': resourcePolicies,
      'scheduling':
          pulumi.Input.mapInputValue<
            SchedulingResponseComputeBeta,
            Map<String, dynamic>
          >(scheduling, (value) => value.toMap()),
      'serviceAccounts':
          pulumi.Input.mapInputValue<
            List<ServiceAccountResponseComputeBeta>,
            List<Map<String, dynamic>>
          >(
            serviceAccounts,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceAccountResponseComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'shieldedInstanceConfig':
          pulumi.Input.mapInputValue<
            ShieldedInstanceConfigResponseComputeBeta,
            Map<String, dynamic>
          >(shieldedInstanceConfig, (value) => value.toMap()),
      'shieldedVmConfig':
          pulumi.Input.mapInputValue<
            ShieldedVmConfigResponseComputeBeta,
            Map<String, dynamic>
          >(shieldedVmConfig, (value) => value.toMap()),
      'tags':
          pulumi.Input.mapInputValue<
            TagsResponseComputeBeta,
            Map<String, dynamic>
          >(tags, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedMachineFeatures: pulumi.decodeObjectInput(
        map['advancedMachineFeatures'],
        AdvancedMachineFeaturesResponseComputeBeta.fromMap,
      ),
      canIpForward: pulumi.decodeInput(map['canIpForward'], pulumi.decodeBool),
      confidentialInstanceConfig: pulumi.decodeObjectInput(
        map['confidentialInstanceConfig'],
        ConfidentialInstanceConfigResponseComputeBeta.fromMap,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      disks: pulumi.decodeInput(
        map['disks'],
        (value) => pulumi.decodeObjectList(
          value,
          AttachedDiskResponseComputeBeta.fromMap,
        ),
      ),
      displayDevice: pulumi.decodeObjectInput(
        map['displayDevice'],
        DisplayDeviceResponseComputeBeta.fromMap,
      ),
      guestAccelerators: pulumi.decodeInput(
        map['guestAccelerators'],
        (value) => pulumi.decodeObjectList(
          value,
          AcceleratorConfigResponseComputeBeta.fromMap,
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
        MetadataResponseComputeBeta.fromMap,
      ),
      minCpuPlatform: pulumi.decodeInput(
        map['minCpuPlatform'],
        pulumi.decodeString,
      ),
      networkInterfaces: pulumi.decodeInput(
        map['networkInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInterfaceResponseComputeBeta.fromMap,
        ),
      ),
      networkPerformanceConfig: pulumi.decodeObjectInput(
        map['networkPerformanceConfig'],
        NetworkPerformanceConfigResponseComputeBeta.fromMap,
      ),
      postKeyRevocationActionType: pulumi.decodeInput(
        map['postKeyRevocationActionType'],
        pulumi.decodeString,
      ),
      privateIpv6GoogleAccess: pulumi.decodeInput(
        map['privateIpv6GoogleAccess'],
        pulumi.decodeString,
      ),
      reservationAffinity: pulumi.decodeObjectInput(
        map['reservationAffinity'],
        ReservationAffinityResponseComputeBeta.fromMap,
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
        SchedulingResponseComputeBeta.fromMap,
      ),
      serviceAccounts: pulumi.decodeInput(
        map['serviceAccounts'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceAccountResponseComputeBeta.fromMap,
        ),
      ),
      shieldedInstanceConfig: pulumi.decodeObjectInput(
        map['shieldedInstanceConfig'],
        ShieldedInstanceConfigResponseComputeBeta.fromMap,
      ),
      shieldedVmConfig: pulumi.decodeObjectInput(
        map['shieldedVmConfig'],
        ShieldedVmConfigResponseComputeBeta.fromMap,
      ),
      tags: pulumi.decodeObjectInput(
        map['tags'],
        TagsResponseComputeBeta.fromMap,
      ),
    );
  }
}
