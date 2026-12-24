// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'accelerator_config_response.dart';
import 'advanced_machine_features_response.dart';
import 'attached_disk_response.dart';
import 'confidential_instance_config_response.dart';
import 'display_device_response.dart';
import 'metadata_response.dart';
import 'network_interface_response.dart';
import 'network_performance_config_response.dart';
import 'reservation_affinity_response.dart';
import 'scheduling_response.dart';
import 'service_account_response.dart';
import 'shielded_instance_config_response.dart';
import 'shielded_vm_config_response.dart';
import 'tags_response.dart';

class const InstancePropertiesResponse({
  /// Controls for advanced machine-related behavior features. Note that for MachineImage, this is not supported yet.
  required final pulumi.Input<AdvancedMachineFeaturesResponse>
  advancedMachineFeatures,

  /// Enables instances created based on these properties to send packets with source IP addresses other than their own and receive packets with destination IP addresses other than their own. If these instances will be used as an IP gateway or it will be set as the next-hop in a Route resource, specify true. If unsure, leave this set to false. See the Enable IP forwarding documentation for more information.
  required final pulumi.Input<bool> canIpForward,

  /// Specifies the Confidential Instance options. Note that for MachineImage, this is not supported yet.
  required final pulumi.Input<ConfidentialInstanceConfigResponse>
  confidentialInstanceConfig,

  /// An optional text description for the instances that are created from these properties.
  required final pulumi.Input<String> description,

  /// An array of disks that are associated with the instances that are created from these properties.
  required final pulumi.Input<List<AttachedDiskResponse>> disks,

  /// Display Device properties to enable support for remote display products like: Teradici, VNC and TeamViewer Note that for MachineImage, this is not supported yet.
  required final pulumi.Input<DisplayDeviceResponse> displayDevice,

  /// A list of guest accelerator cards' type and count to use for instances created from these properties.
  required final pulumi.Input<List<AcceleratorConfigResponse>>
  guestAccelerators,

  /// KeyRevocationActionType of the instance. Supported options are "STOP" and "NONE". The default value is "NONE" if it is not specified.
  required final pulumi.Input<String> keyRevocationActionType,

  /// Labels to apply to instances that are created from these properties.
  required final pulumi.Input<Map<String, String>> labels,

  /// The machine type to use for instances that are created from these properties.
  required final pulumi.Input<String> machineType,

  /// The metadata key/value pairs to assign to instances that are created from these properties. These pairs can consist of custom metadata or predefined keys. See Project and instance metadata for more information.
  required final pulumi.Input<MetadataResponse> metadata,

  /// Minimum cpu/platform to be used by instances. The instance may be scheduled on the specified or newer cpu/platform. Applicable values are the friendly names of CPU platforms, such as minCpuPlatform: "Intel Haswell" or minCpuPlatform: "Intel Sandy Bridge". For more information, read Specifying a Minimum CPU Platform.
  required final pulumi.Input<String> minCpuPlatform,

  /// An array of network access configurations for this interface.
  required final pulumi.Input<List<NetworkInterfaceResponse>> networkInterfaces,

  /// Note that for MachineImage, this is not supported yet.
  required final pulumi.Input<NetworkPerformanceConfigResponse>
  networkPerformanceConfig,

  /// Partner Metadata assigned to the instance properties. A map from a subdomain (namespace) to entries map.
  required final pulumi.Input<Map<String, String>> partnerMetadata,

  /// PostKeyRevocationActionType of the instance.
  required final pulumi.Input<String> postKeyRevocationActionType,

  /// The private IPv6 google access type for VMs. If not specified, use INHERIT_FROM_SUBNETWORK as default. Note that for MachineImage, this is not supported yet.
  required final pulumi.Input<String> privateIpv6GoogleAccess,

  /// Specifies the reservations that instances can consume from. Note that for MachineImage, this is not supported yet.
  required final pulumi.Input<ReservationAffinityResponse> reservationAffinity,

  /// Resource manager tags to be bound to the instance. Tag keys and values have the same definition as resource manager tags. Keys must be in the format `tagKeys/{tag_key_id}`, and values are in the format `tagValues/456`. The field is ignored (both PUT & PATCH) when empty.
  required final pulumi.Input<Map<String, String>> resourceManagerTags,

  /// Resource policies (names, not URLs) applied to instances created from these properties. Note that for MachineImage, this is not supported yet.
  required final pulumi.Input<List<String>> resourcePolicies,

  /// Specifies the scheduling options for the instances that are created from these properties.
  required final pulumi.Input<SchedulingResponse> scheduling,

  /// [Input Only] Secure tags to apply to this instance. Maximum number of secure tags allowed is 50. Note that for MachineImage, this is not supported yet.
  required final pulumi.Input<List<String>> secureTags,

  /// A list of service accounts with specified scopes. Access tokens for these service accounts are available to the instances that are created from these properties. Use metadata queries to obtain the access tokens for these instances.
  required final pulumi.Input<List<ServiceAccountResponse>> serviceAccounts,

  /// Mapping of user defined keys to ServiceIntegrationSpec.
  required final pulumi.Input<Map<String, String>> serviceIntegrationSpecs,

  /// Note that for MachineImage, this is not supported yet.
  required final pulumi.Input<ShieldedInstanceConfigResponse>
  shieldedInstanceConfig,

  /// Specifies the Shielded VM options for the instances that are created from these properties.
  required final pulumi.Input<ShieldedVmConfigResponse> shieldedVmConfig,

  /// A list of tags to apply to the instances that are created from these properties. The tags identify valid sources or targets for network firewalls. The setTags method can modify this list of tags. Each tag within the list must comply with RFC1035.
  required final pulumi.Input<TagsResponse> tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedMachineFeatures':
          pulumi.Input.mapInputValue<
            AdvancedMachineFeaturesResponse,
            Map<String, dynamic>
          >(advancedMachineFeatures, (value) => value.toMap()),
      'canIpForward': canIpForward,
      'confidentialInstanceConfig':
          pulumi.Input.mapInputValue<
            ConfidentialInstanceConfigResponse,
            Map<String, dynamic>
          >(confidentialInstanceConfig, (value) => value.toMap()),
      'description': description,
      'disks':
          pulumi.Input.mapInputValue<
            List<AttachedDiskResponse>,
            List<Map<String, dynamic>>
          >(
            disks,
            (value) =>
                pulumi.Input.encodeList<
                  AttachedDiskResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'displayDevice':
          pulumi.Input.mapInputValue<
            DisplayDeviceResponse,
            Map<String, dynamic>
          >(displayDevice, (value) => value.toMap()),
      'guestAccelerators':
          pulumi.Input.mapInputValue<
            List<AcceleratorConfigResponse>,
            List<Map<String, dynamic>>
          >(
            guestAccelerators,
            (value) =>
                pulumi.Input.encodeList<
                  AcceleratorConfigResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'keyRevocationActionType': keyRevocationActionType,
      'labels': labels,
      'machineType': machineType,
      'metadata':
          pulumi.Input.mapInputValue<MetadataResponse, Map<String, dynamic>>(
            metadata,
            (value) => value.toMap(),
          ),
      'minCpuPlatform': minCpuPlatform,
      'networkInterfaces':
          pulumi.Input.mapInputValue<
            List<NetworkInterfaceResponse>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInterfaceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkPerformanceConfig':
          pulumi.Input.mapInputValue<
            NetworkPerformanceConfigResponse,
            Map<String, dynamic>
          >(networkPerformanceConfig, (value) => value.toMap()),
      'partnerMetadata': partnerMetadata,
      'postKeyRevocationActionType': postKeyRevocationActionType,
      'privateIpv6GoogleAccess': privateIpv6GoogleAccess,
      'reservationAffinity':
          pulumi.Input.mapInputValue<
            ReservationAffinityResponse,
            Map<String, dynamic>
          >(reservationAffinity, (value) => value.toMap()),
      'resourceManagerTags': resourceManagerTags,
      'resourcePolicies': resourcePolicies,
      'scheduling':
          pulumi.Input.mapInputValue<SchedulingResponse, Map<String, dynamic>>(
            scheduling,
            (value) => value.toMap(),
          ),
      'secureTags': secureTags,
      'serviceAccounts':
          pulumi.Input.mapInputValue<
            List<ServiceAccountResponse>,
            List<Map<String, dynamic>>
          >(
            serviceAccounts,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceAccountResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceIntegrationSpecs': serviceIntegrationSpecs,
      'shieldedInstanceConfig':
          pulumi.Input.mapInputValue<
            ShieldedInstanceConfigResponse,
            Map<String, dynamic>
          >(shieldedInstanceConfig, (value) => value.toMap()),
      'shieldedVmConfig':
          pulumi.Input.mapInputValue<
            ShieldedVmConfigResponse,
            Map<String, dynamic>
          >(shieldedVmConfig, (value) => value.toMap()),
      'tags': pulumi.Input.mapInputValue<TagsResponse, Map<String, dynamic>>(
        tags,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedMachineFeatures: pulumi.decodeObjectInput(
        map['advancedMachineFeatures'],
        AdvancedMachineFeaturesResponse.fromMap,
      ),
      canIpForward: pulumi.decodeInput(map['canIpForward'], pulumi.decodeBool),
      confidentialInstanceConfig: pulumi.decodeObjectInput(
        map['confidentialInstanceConfig'],
        ConfidentialInstanceConfigResponse.fromMap,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      disks: pulumi.decodeInput(
        map['disks'],
        (value) => pulumi.decodeObjectList(value, AttachedDiskResponse.fromMap),
      ),
      displayDevice: pulumi.decodeObjectInput(
        map['displayDevice'],
        DisplayDeviceResponse.fromMap,
      ),
      guestAccelerators: pulumi.decodeInput(
        map['guestAccelerators'],
        (value) =>
            pulumi.decodeObjectList(value, AcceleratorConfigResponse.fromMap),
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
        MetadataResponse.fromMap,
      ),
      minCpuPlatform: pulumi.decodeInput(
        map['minCpuPlatform'],
        pulumi.decodeString,
      ),
      networkInterfaces: pulumi.decodeInput(
        map['networkInterfaces'],
        (value) =>
            pulumi.decodeObjectList(value, NetworkInterfaceResponse.fromMap),
      ),
      networkPerformanceConfig: pulumi.decodeObjectInput(
        map['networkPerformanceConfig'],
        NetworkPerformanceConfigResponse.fromMap,
      ),
      partnerMetadata: pulumi.decodeInput(
        map['partnerMetadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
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
        ReservationAffinityResponse.fromMap,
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
        SchedulingResponse.fromMap,
      ),
      secureTags: pulumi.decodeInput(
        map['secureTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serviceAccounts: pulumi.decodeInput(
        map['serviceAccounts'],
        (value) =>
            pulumi.decodeObjectList(value, ServiceAccountResponse.fromMap),
      ),
      serviceIntegrationSpecs: pulumi.decodeInput(
        map['serviceIntegrationSpecs'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      shieldedInstanceConfig: pulumi.decodeObjectInput(
        map['shieldedInstanceConfig'],
        ShieldedInstanceConfigResponse.fromMap,
      ),
      shieldedVmConfig: pulumi.decodeObjectInput(
        map['shieldedVmConfig'],
        ShieldedVmConfigResponse.fromMap,
      ),
      tags: pulumi.decodeObjectInput(map['tags'], TagsResponse.fromMap),
    );
  }
}
