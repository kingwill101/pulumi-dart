// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'accelerator_config_response_compute_v1.dart';
import 'metadata_response_compute_v1.dart';
import 'network_interface_response_compute_v1.dart';
import 'saved_attached_disk_response_compute_v1.dart';
import 'scheduling_response_compute_v1.dart';
import 'service_account_response_compute_v1.dart';
import 'tags_response_compute_v1.dart';

/// DEPRECATED: Please use compute#instanceProperties instead. New properties will not be added to this field.
class const SourceInstancePropertiesResponseComputeV1({
  /// Enables instances created based on this machine image to send packets with source IP addresses other than their own and receive packets with destination IP addresses other than their own. If these instances will be used as an IP gateway or it will be set as the next-hop in a Route resource, specify true. If unsure, leave this set to false. See the Enable IP forwarding documentation for more information.
  required final pulumi.Input<bool> canIpForward,

  /// Whether the instance created from this machine image should be protected against deletion.
  required final pulumi.Input<bool> deletionProtection,

  /// An optional text description for the instances that are created from this machine image.
  required final pulumi.Input<String> description,

  /// An array of disks that are associated with the instances that are created from this machine image.
  required final pulumi.Input<List<SavedAttachedDiskResponseComputeV1>> disks,

  /// A list of guest accelerator cards' type and count to use for instances created from this machine image.
  required final pulumi.Input<List<AcceleratorConfigResponseComputeV1>>
  guestAccelerators,

  /// KeyRevocationActionType of the instance. Supported options are "STOP" and "NONE". The default value is "NONE" if it is not specified.
  required final pulumi.Input<String> keyRevocationActionType,

  /// Labels to apply to instances that are created from this machine image.
  required final pulumi.Input<Map<String, String>> labels,

  /// The machine type to use for instances that are created from this machine image.
  required final pulumi.Input<String> machineType,

  /// The metadata key/value pairs to assign to instances that are created from this machine image. These pairs can consist of custom metadata or predefined keys. See Project and instance metadata for more information.
  required final pulumi.Input<MetadataResponseComputeV1> metadata,

  /// Minimum cpu/platform to be used by instances created from this machine image. The instance may be scheduled on the specified or newer cpu/platform. Applicable values are the friendly names of CPU platforms, such as minCpuPlatform: "Intel Haswell" or minCpuPlatform: "Intel Sandy Bridge". For more information, read Specifying a Minimum CPU Platform.
  required final pulumi.Input<String> minCpuPlatform,

  /// An array of network access configurations for this interface.
  required final pulumi.Input<List<NetworkInterfaceResponseComputeV1>>
  networkInterfaces,

  /// Specifies the scheduling options for the instances that are created from this machine image.
  required final pulumi.Input<SchedulingResponseComputeV1> scheduling,

  /// A list of service accounts with specified scopes. Access tokens for these service accounts are available to the instances that are created from this machine image. Use metadata queries to obtain the access tokens for these instances.
  required final pulumi.Input<List<ServiceAccountResponseComputeV1>>
  serviceAccounts,

  /// A list of tags to apply to the instances that are created from this machine image. The tags identify valid sources or targets for network firewalls. The setTags method can modify this list of tags. Each tag within the list must comply with RFC1035.
  required final pulumi.Input<TagsResponseComputeV1> tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canIpForward': canIpForward,
      'deletionProtection': deletionProtection,
      'description': description,
      'disks':
          pulumi.Input.mapInputValue<
            List<SavedAttachedDiskResponseComputeV1>,
            List<Map<String, dynamic>>
          >(
            disks,
            (value) =>
                pulumi.Input.encodeList<
                  SavedAttachedDiskResponseComputeV1,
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
      'tags':
          pulumi.Input.mapInputValue<
            TagsResponseComputeV1,
            Map<String, dynamic>
          >(tags, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canIpForward: pulumi.decodeInput(map['canIpForward'], pulumi.decodeBool),
      deletionProtection: pulumi.decodeInput(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      disks: pulumi.decodeInput(
        map['disks'],
        (value) => pulumi.decodeObjectList(
          value,
          SavedAttachedDiskResponseComputeV1.fromMap,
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
      tags: pulumi.decodeObjectInput(
        map['tags'],
        TagsResponseComputeV1.fromMap,
      ),
    );
  }
}
