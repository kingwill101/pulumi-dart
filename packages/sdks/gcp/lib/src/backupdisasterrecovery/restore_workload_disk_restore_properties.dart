// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'restore_workload_disk_restore_properties_disk_encryption_key.dart';
import 'restore_workload_disk_restore_properties_guest_os_feature.dart';
import 'restore_workload_disk_restore_properties_label.dart';
import 'restore_workload_disk_restore_properties_resource_manager_tag.dart';

class const RestoreWorkloadDiskRestoreProperties({
  /// Optional. The access mode of the disk.
  /// Possible values are: `READ_WRITE_SINGLE`, `READ_WRITE_MANY`, `READ_ONLY_MANY`.
  final pulumi.Input<String?>? accessMode,

  /// Optional. The architecture of the source disk.
  /// Possible values are: `ARCHITECTURE_UNSPECIFIED`, `X86_64`, `ARM64`.
  final pulumi.Input<String?>? architecture,

  /// Optional. An optional description of this resource.
  final pulumi.Input<String?>? description,

  /// Optional. Encrypts the disk using a customer-supplied encryption key.
  /// Structure is documented below.
  final pulumi.Input<RestoreWorkloadDiskRestorePropertiesDiskEncryptionKey?>?
  diskEncryptionKey,

  /// Optional. Indicates whether this disk is using confidential compute mode.
  final pulumi.Input<bool?>? enableConfidentialCompute,

  /// Optional. A list of features to enable in the guest operating system.
  /// Structure is documented below.
  final pulumi.Input<List<RestoreWorkloadDiskRestorePropertiesGuestOsFeature>?>?
  guestOsFeatures,

  /// Optional. Labels to apply to this disk.
  /// Structure is documented below.
  final pulumi.Input<List<RestoreWorkloadDiskRestorePropertiesLabel>?>? labels,

  /// Optional. A list of publicly available licenses that are applicable to this backup.
  final pulumi.Input<List<String>?>? licenses,

  /// Required. Name of the disk.
  required final pulumi.Input<String> name,

  /// Optional. Physical block size of the persistent disk, in bytes.
  final pulumi.Input<int?>? physicalBlockSizeBytes,

  /// Optional. Indicates how many IOPS to provision for the disk.
  final pulumi.Input<int?>? provisionedIops,

  /// Optional. Indicates how much throughput to provision for the disk.
  final pulumi.Input<int?>? provisionedThroughput,

  /// Optional. Resource manager tags to be bound to the disk.
  /// Structure is documented below.
  final pulumi.Input<
    List<RestoreWorkloadDiskRestorePropertiesResourceManagerTag>?
  >?
  resourceManagerTags,

  /// Optional. Resource policies applied to this disk.
  final pulumi.Input<List<String>?>? resourcePolicies,

  /// Required. The size of the disk in GB.
  required final pulumi.Input<int> sizeGb,

  /// Optional. The storage pool in which the new disk is created.
  final pulumi.Input<String?>? storagePool,

  /// Required. URL of the disk type resource describing which disk type to use.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessMode': ?accessMode,
      'architecture': ?architecture,
      'description': ?description,
      'diskEncryptionKey':
          ?pulumi.Input.mapOptionalInputValue<
            RestoreWorkloadDiskRestorePropertiesDiskEncryptionKey,
            Map<String, dynamic>
          >(diskEncryptionKey, (value) => value.toMap()),
      'enableConfidentialCompute': ?enableConfidentialCompute,
      'guestOsFeatures':
          ?pulumi.Input.mapOptionalInputValue<
            List<RestoreWorkloadDiskRestorePropertiesGuestOsFeature>,
            List<Map<String, dynamic>>
          >(
            guestOsFeatures,
            (value) =>
                pulumi.Input.encodeList<
                  RestoreWorkloadDiskRestorePropertiesGuestOsFeature,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'labels':
          ?pulumi.Input.mapOptionalInputValue<
            List<RestoreWorkloadDiskRestorePropertiesLabel>,
            List<Map<String, dynamic>>
          >(
            labels,
            (value) =>
                pulumi.Input.encodeList<
                  RestoreWorkloadDiskRestorePropertiesLabel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'licenses': ?licenses,
      'name': name,
      'physicalBlockSizeBytes': ?physicalBlockSizeBytes,
      'provisionedIops': ?provisionedIops,
      'provisionedThroughput': ?provisionedThroughput,
      'resourceManagerTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<RestoreWorkloadDiskRestorePropertiesResourceManagerTag>,
            List<Map<String, dynamic>>
          >(
            resourceManagerTags,
            (value) =>
                pulumi.Input.encodeList<
                  RestoreWorkloadDiskRestorePropertiesResourceManagerTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourcePolicies': ?resourcePolicies,
      'sizeGb': sizeGb,
      'storagePool': ?storagePool,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessMode: pulumi.decodeOptionalInput(
        map['accessMode'],
        pulumi.decodeString,
      ),
      architecture: pulumi.decodeOptionalInput(
        map['architecture'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      diskEncryptionKey: pulumi.decodeOptionalObjectInput(
        map['diskEncryptionKey'],
        RestoreWorkloadDiskRestorePropertiesDiskEncryptionKey.fromMap,
      ),
      enableConfidentialCompute: pulumi.decodeOptionalInput(
        map['enableConfidentialCompute'],
        pulumi.decodeBool,
      ),
      guestOsFeatures: pulumi.decodeOptionalInput(
        map['guestOsFeatures'],
        (value) => pulumi.decodeObjectList(
          value,
          RestoreWorkloadDiskRestorePropertiesGuestOsFeature.fromMap,
        ),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeObjectList(
          value,
          RestoreWorkloadDiskRestorePropertiesLabel.fromMap,
        ),
      ),
      licenses: pulumi.decodeOptionalInput(
        map['licenses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      physicalBlockSizeBytes: pulumi.decodeOptionalInput(
        map['physicalBlockSizeBytes'],
        pulumi.decodeInt,
      ),
      provisionedIops: pulumi.decodeOptionalInput(
        map['provisionedIops'],
        pulumi.decodeInt,
      ),
      provisionedThroughput: pulumi.decodeOptionalInput(
        map['provisionedThroughput'],
        pulumi.decodeInt,
      ),
      resourceManagerTags: pulumi.decodeOptionalInput(
        map['resourceManagerTags'],
        (value) => pulumi.decodeObjectList(
          value,
          RestoreWorkloadDiskRestorePropertiesResourceManagerTag.fromMap,
        ),
      ),
      resourcePolicies: pulumi.decodeOptionalInput(
        map['resourcePolicies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sizeGb: pulumi.decodeInput(map['sizeGb'], pulumi.decodeInt),
      storagePool: pulumi.decodeOptionalInput(
        map['storagePool'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
