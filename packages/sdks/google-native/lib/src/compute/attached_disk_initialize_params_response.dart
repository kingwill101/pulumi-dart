// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'customer_encryption_key_response.dart';
import 'guest_os_feature_response.dart';

/// [Input Only] Specifies the parameters for a new disk that will be created alongside the new instance. Use initialization parameters to create boot disks or local SSDs attached to the new instance. This field is persisted and returned for instanceTemplate and not returned in the context of instance. This property is mutually exclusive with the source property; you can only define one or the other, but not both.
class const AttachedDiskInitializeParamsResponse({
  /// The architecture of the attached disk. Valid values are arm64 or x86_64.
  required final pulumi.Input<String> architecture,

  /// An optional description. Provide this property when creating the disk.
  required final pulumi.Input<String> description,

  /// Specifies the disk name. If not specified, the default is to use the name of the instance. If a disk with the same name already exists in the given region, the existing disk is attached to the new instance and the new disk is not created.
  required final pulumi.Input<String> diskName,

  /// Specifies the size of the disk in base-2 GB. The size must be at least 10 GB. If you specify a sourceImage, which is required for boot disks, the default size is the size of the sourceImage. If you do not specify a sourceImage, the default disk size is 500 GB.
  required final pulumi.Input<String> diskSizeGb,

  /// Specifies the disk type to use to create the instance. If not specified, the default is pd-standard, specified using the full URL. For example: https://www.googleapis.com/compute/v1/projects/project/zones/zone /diskTypes/pd-standard For a full list of acceptable values, see Persistent disk types. If you specify this field when creating a VM, you can provide either the full or partial URL. For example, the following values are valid: - https://www.googleapis.com/compute/v1/projects/project/zones/zone /diskTypes/diskType - projects/project/zones/zone/diskTypes/diskType - zones/zone/diskTypes/diskType If you specify this field when creating or updating an instance template or all-instances configuration, specify the type of the disk, not the URL. For example: pd-standard.
  required final pulumi.Input<String> diskType,

  /// Whether this disk is using confidential compute mode.
  required final pulumi.Input<bool> enableConfidentialCompute,

  /// A list of features to enable on the guest operating system. Applicable only for bootable images. Read Enabling guest operating system features to see a list of available options. Guest OS features are applied by merging initializeParams.guestOsFeatures and disks.guestOsFeatures
  required final pulumi.Input<List<GuestOsFeatureResponse>> guestOsFeatures,

  /// [Deprecated] Specifies the disk interface to use for attaching this disk, which is either SCSI or NVME. The default is SCSI.
  required final pulumi.Input<String> interface,

  /// Labels to apply to this disk. These can be later modified by the disks.setLabels method. This field is only applicable for persistent disks.
  required final pulumi.Input<Map<String, String>> labels,

  /// Integer license codes indicating which licenses are attached to this disk.
  required final pulumi.Input<List<String>> licenseCodes,

  /// A list of publicly visible licenses. Reserved for Google's use.
  required final pulumi.Input<List<String>> licenses,

  /// Indicates whether or not the disk can be read/write attached to more than one instance.
  required final pulumi.Input<bool> multiWriter,

  /// Specifies which action to take on instance update with this disk. Default is to use the existing disk.
  required final pulumi.Input<String> onUpdateAction,

  /// Indicates how many IOPS to provision for the disk. This sets the number of I/O operations per second that the disk can handle. Values must be between 10,000 and 120,000. For more details, see the Extreme persistent disk documentation.
  required final pulumi.Input<String> provisionedIops,

  /// Indicates how much throughput to provision for the disk. This sets the number of throughput mb per second that the disk can handle. Values must be between 1 and 7,124.
  required final pulumi.Input<String> provisionedThroughput,

  /// Required for each regional disk associated with the instance. Specify the URLs of the zones where the disk should be replicated to. You must provide exactly two replica zones, and one zone must be the same as the instance zone.
  required final pulumi.Input<List<String>> replicaZones,

  /// Resource manager tags to be bound to the disk. Tag keys and values have the same definition as resource manager tags. Keys must be in the format `tagKeys/{tag_key_id}`, and values are in the format `tagValues/456`. The field is ignored (both PUT & PATCH) when empty.
  required final pulumi.Input<Map<String, String>> resourceManagerTags,

  /// Resource policies applied to this disk for automatic snapshot creations. Specified using the full or partial URL. For instance template, specify only the resource policy name.
  required final pulumi.Input<List<String>> resourcePolicies,

  /// The source image to create this disk. When creating a new instance, one of initializeParams.sourceImage or initializeParams.sourceSnapshot or disks.source is required except for local SSD. To create a disk with one of the public operating system images, specify the image by its family name. For example, specify family/debian-9 to use the latest Debian 9 image: projects/debian-cloud/global/images/family/debian-9 Alternatively, use a specific version of a public operating system image: projects/debian-cloud/global/images/debian-9-stretch-vYYYYMMDD To create a disk with a custom image that you created, specify the image name in the following format: global/images/my-custom-image You can also specify a custom image by its image family, which returns the latest version of the image in that family. Replace the image name with family/family-name: global/images/family/my-image-family If the source image is deleted later, this field will not be set.
  required final pulumi.Input<String> sourceImage,

  /// The customer-supplied encryption key of the source image. Required if the source image is protected by a customer-supplied encryption key. InstanceTemplate and InstancePropertiesPatch do not store customer-supplied encryption keys, so you cannot create disks for instances in a managed instance group if the source images are encrypted with your own keys.
  required final pulumi.Input<CustomerEncryptionKeyResponse>
  sourceImageEncryptionKey,

  /// The source instant-snapshot to create this disk. When creating a new instance, one of initializeParams.sourceSnapshot or initializeParams.sourceInstantSnapshot initializeParams.sourceImage or disks.source is required except for local SSD. To create a disk with a snapshot that you created, specify the snapshot name in the following format: us-central1-a/instantSnapshots/my-backup If the source instant-snapshot is deleted later, this field will not be set.
  required final pulumi.Input<String> sourceInstantSnapshot,

  /// The source snapshot to create this disk. When creating a new instance, one of initializeParams.sourceSnapshot or initializeParams.sourceImage or disks.source is required except for local SSD. To create a disk with a snapshot that you created, specify the snapshot name in the following format: global/snapshots/my-backup If the source snapshot is deleted later, this field will not be set.
  required final pulumi.Input<String> sourceSnapshot,

  /// The customer-supplied encryption key of the source snapshot.
  required final pulumi.Input<CustomerEncryptionKeyResponse>
  sourceSnapshotEncryptionKey,

  /// The storage pool in which the new disk is created. You can provide this as a partial or full URL to the resource. For example, the following are valid values: - https://www.googleapis.com/compute/v1/projects/project/zones/zone /storagePools/storagePool - projects/project/zones/zone/storagePools/storagePool - zones/zone/storagePools/storagePool
  required final pulumi.Input<String> storagePool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'architecture': architecture,
      'description': description,
      'diskName': diskName,
      'diskSizeGb': diskSizeGb,
      'diskType': diskType,
      'enableConfidentialCompute': enableConfidentialCompute,
      'guestOsFeatures':
          pulumi.Input.mapInputValue<
            List<GuestOsFeatureResponse>,
            List<Map<String, dynamic>>
          >(
            guestOsFeatures,
            (value) =>
                pulumi.Input.encodeList<
                  GuestOsFeatureResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'interface': interface,
      'labels': labels,
      'licenseCodes': licenseCodes,
      'licenses': licenses,
      'multiWriter': multiWriter,
      'onUpdateAction': onUpdateAction,
      'provisionedIops': provisionedIops,
      'provisionedThroughput': provisionedThroughput,
      'replicaZones': replicaZones,
      'resourceManagerTags': resourceManagerTags,
      'resourcePolicies': resourcePolicies,
      'sourceImage': sourceImage,
      'sourceImageEncryptionKey':
          pulumi.Input.mapInputValue<
            CustomerEncryptionKeyResponse,
            Map<String, dynamic>
          >(sourceImageEncryptionKey, (value) => value.toMap()),
      'sourceInstantSnapshot': sourceInstantSnapshot,
      'sourceSnapshot': sourceSnapshot,
      'sourceSnapshotEncryptionKey':
          pulumi.Input.mapInputValue<
            CustomerEncryptionKeyResponse,
            Map<String, dynamic>
          >(sourceSnapshotEncryptionKey, (value) => value.toMap()),
      'storagePool': storagePool,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      architecture: pulumi.decodeInput(
        map['architecture'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      diskName: pulumi.decodeInput(map['diskName'], pulumi.decodeString),
      diskSizeGb: pulumi.decodeInput(map['diskSizeGb'], pulumi.decodeString),
      diskType: pulumi.decodeInput(map['diskType'], pulumi.decodeString),
      enableConfidentialCompute: pulumi.decodeInput(
        map['enableConfidentialCompute'],
        pulumi.decodeBool,
      ),
      guestOsFeatures: pulumi.decodeInput(
        map['guestOsFeatures'],
        (value) =>
            pulumi.decodeObjectList(value, GuestOsFeatureResponse.fromMap),
      ),
      interface: pulumi.decodeInput(map['interface'], pulumi.decodeString),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      licenseCodes: pulumi.decodeInput(
        map['licenseCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      licenses: pulumi.decodeInput(
        map['licenses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      multiWriter: pulumi.decodeInput(map['multiWriter'], pulumi.decodeBool),
      onUpdateAction: pulumi.decodeInput(
        map['onUpdateAction'],
        pulumi.decodeString,
      ),
      provisionedIops: pulumi.decodeInput(
        map['provisionedIops'],
        pulumi.decodeString,
      ),
      provisionedThroughput: pulumi.decodeInput(
        map['provisionedThroughput'],
        pulumi.decodeString,
      ),
      replicaZones: pulumi.decodeInput(
        map['replicaZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceManagerTags: pulumi.decodeInput(
        map['resourceManagerTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourcePolicies: pulumi.decodeInput(
        map['resourcePolicies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourceImage: pulumi.decodeInput(map['sourceImage'], pulumi.decodeString),
      sourceImageEncryptionKey: pulumi.decodeObjectInput(
        map['sourceImageEncryptionKey'],
        CustomerEncryptionKeyResponse.fromMap,
      ),
      sourceInstantSnapshot: pulumi.decodeInput(
        map['sourceInstantSnapshot'],
        pulumi.decodeString,
      ),
      sourceSnapshot: pulumi.decodeInput(
        map['sourceSnapshot'],
        pulumi.decodeString,
      ),
      sourceSnapshotEncryptionKey: pulumi.decodeObjectInput(
        map['sourceSnapshotEncryptionKey'],
        CustomerEncryptionKeyResponse.fromMap,
      ),
      storagePool: pulumi.decodeInput(map['storagePool'], pulumi.decodeString),
    );
  }
}
