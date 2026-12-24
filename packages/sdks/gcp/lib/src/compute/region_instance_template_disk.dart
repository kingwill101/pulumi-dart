// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_instance_template_disk_disk_encryption_key.dart';
import 'region_instance_template_disk_source_image_encryption_key.dart';
import 'region_instance_template_disk_source_snapshot_encryption_key.dart';

class const RegionInstanceTemplateDisk({
  /// The architecture of the attached disk. Valid values are `ARM64` or `x8664`.
  final pulumi.Input<String?>? architecture,

  /// Whether or not the disk should be auto-deleted.
  /// This defaults to true.
  final pulumi.Input<bool?>? autoDelete,

  /// Indicates that this is a boot disk.
  final pulumi.Input<bool?>? boot,

  /// A unique device name that is reflected into the
  /// /dev/  tree of a Linux operating system running within the instance. If not
  /// specified, the server chooses a default device name to apply to this disk.
  final pulumi.Input<String?>? deviceName,

  /// Encrypts or decrypts a disk using a customer-supplied encryption key.
  ///
  /// If you are creating a new disk, this field encrypts the new disk using an encryption key that you provide. If you are attaching an existing disk that is already encrypted, this field decrypts the disk using the customer-supplied encryption key.
  ///
  /// If you encrypt a disk using a customer-supplied key, you must provide the same key again when you attempt to use this resource at a later time. For example, you must provide the key when you create a snapshot or an image from the disk or when you attach the disk to a virtual machine instance.
  ///
  /// If you do not provide an encryption key, then the disk will be encrypted using an automatically generated key and you do not need to provide a key to use the disk later.
  ///
  /// Instance templates do not store customer-supplied encryption keys, so you cannot use your own keys to encrypt disks in a managed instance group. Structure documented below.
  final pulumi.Input<RegionInstanceTemplateDiskDiskEncryptionKey?>?
  diskEncryptionKey,

  /// Name of the disk. When not provided, this defaults
  /// to the name of the instance.
  final pulumi.Input<String?>? diskName,

  /// The size of the image in gigabytes. If not
  /// specified, it will inherit the size of its base image. For SCRATCH disks,
  /// the size must be exactly 375GB.
  final pulumi.Input<int?>? diskSizeGb,

  /// The GCE disk type. Such as `"pd-ssd"`, `"local-ssd"`,
  /// `"pd-balanced"` or `"pd-standard"`.
  final pulumi.Input<String?>? diskType,

  /// A list of features to enable on the guest operating system. Applicable only for bootable images. Read [Enabling guest operating system features](https://cloud.google.com/compute/docs/images/create-delete-deprecate-private-images#guest-os-features) to see a list of available options.
  final pulumi.Input<List<String>?>? guestOsFeatures,

  /// Specifies the disk interface to use for attaching this disk,
  /// which is either SCSI or NVME. The default is SCSI. Persistent disks must always use SCSI
  /// and the request will fail if you attempt to attach a persistent disk in any other format
  /// than SCSI. Local SSDs can use either NVME or SCSI.
  final pulumi.Input<String?>? interface,

  /// A set of ket/value label pairs to assign to disk created from
  /// this template
  final pulumi.Input<Map<String, String>?>? labels,

  /// The mode in which to attach this disk, either READ_WRITE
  /// or READ_ONLY. If you are attaching or creating a boot disk, this must
  /// read-write mode.
  final pulumi.Input<String?>? mode,

  /// Indicates how many IOPS to provision for the disk. This sets the number of I/O operations per second that the disk can handle. For more details, see the [Extreme persistent disk documentation](https://cloud.google.com/compute/docs/disks/extreme-persistent-disk) or the [Hyperdisk documentation](https://cloud.google.com/compute/docs/disks/hyperdisks) depending on the selected disk_type.
  final pulumi.Input<int?>? provisionedIops,

  /// Indicates how much throughput to provision for the disk, in MB/s. This sets the amount of data that can be read or written from the disk per second. Values must greater than or equal to 1. For more details, see the [Hyperdisk documentation](https://cloud.google.com/compute/docs/disks/hyperdisks).
  final pulumi.Input<int?>? provisionedThroughput,

  /// A set of key/value resource manager tag pairs to bind to this disk. Keys must be in the format tagKeys/{tag_key_id}, and values are in the format tagValues/456.
  final pulumi.Input<Map<String, String>?>? resourceManagerTags,

  /// - A list (short name or id) of resource policies to attach to this disk for automatic snapshot creations. Currently a max of 1 resource policy is supported.
  final pulumi.Input<String?>? resourcePolicies,

  /// The name (**not self_link**)
  /// of the disk (such as those managed by `gcp.compute.Disk`) to attach.
  /// &gt; **Note:** Either `source`, `sourceImage`, or `sourceSnapshot` is **required** in a disk block unless the disk type is `local-ssd`. Check the API [docs](https://cloud.google.com/compute/docs/reference/rest/v1/instanceTemplates/insert) for details.
  final pulumi.Input<String?>? source,

  /// The image from which to
  /// initialize this disk. This can be one of: the image's `selfLink`,
  /// `projects/{project}/global/images/{image}`,
  /// `projects/{project}/global/images/family/{family}`, `global/images/{image}`,
  /// `global/images/family/{family}`, `family/{family}`, `{project}/{family}`,
  /// `{project}/{image}`, `{family}`, or `{image}`.
  /// &gt; **Note:** Either `source`, `sourceImage`, or `sourceSnapshot` is **required** in a disk block unless the disk type is `local-ssd`. Check the API [docs](https://cloud.google.com/compute/docs/reference/rest/v1/instanceTemplates/insert) for details.
  final pulumi.Input<String?>? sourceImage,

  /// The customer-supplied encryption
  /// key of the source image. Required if the source image is protected by a
  /// customer-supplied encryption key.
  ///
  /// Instance templates do not store customer-supplied encryption keys, so you
  /// cannot create disks for instances in a managed instance group if the source
  /// images are encrypted with your own keys. Structure
  /// documented below.
  final pulumi.Input<RegionInstanceTemplateDiskSourceImageEncryptionKey?>?
  sourceImageEncryptionKey,

  /// The source snapshot to create this disk.
  /// &gt; **Note:** Either `source`, `sourceImage`, or `sourceSnapshot` is **required** in a disk block unless the disk type is `local-ssd`. Check the API [docs](https://cloud.google.com/compute/docs/reference/rest/v1/instanceTemplates/insert) for details.
  final pulumi.Input<String?>? sourceSnapshot,

  /// The customer-supplied encryption
  /// key of the source snapshot. Structure
  /// documented below.
  final pulumi.Input<RegionInstanceTemplateDiskSourceSnapshotEncryptionKey?>?
  sourceSnapshotEncryptionKey,

  /// The URL of the storage pool in which the new disk is created.
  /// For example:
  /// * `https://www.googleapis.com/compute/v1/projects/{project}/zones/{zone}/storagePools/{storagePool}`
  /// * `/projects/{project}/zones/{zone}/storagePools/{storagePool}`
  final pulumi.Input<String?>? storagePool,

  /// The type of GCE disk, can be either `"SCRATCH"` or
  /// `"PERSISTENT"`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'architecture': ?architecture,
      'autoDelete': ?autoDelete,
      'boot': ?boot,
      'deviceName': ?deviceName,
      'diskEncryptionKey':
          ?pulumi.Input.mapOptionalInputValue<
            RegionInstanceTemplateDiskDiskEncryptionKey,
            Map<String, dynamic>
          >(diskEncryptionKey, (value) => value.toMap()),
      'diskName': ?diskName,
      'diskSizeGb': ?diskSizeGb,
      'diskType': ?diskType,
      'guestOsFeatures': ?guestOsFeatures,
      'interface': ?interface,
      'labels': ?labels,
      'mode': ?mode,
      'provisionedIops': ?provisionedIops,
      'provisionedThroughput': ?provisionedThroughput,
      'resourceManagerTags': ?resourceManagerTags,
      'resourcePolicies': ?resourcePolicies,
      'source': ?source,
      'sourceImage': ?sourceImage,
      'sourceImageEncryptionKey':
          ?pulumi.Input.mapOptionalInputValue<
            RegionInstanceTemplateDiskSourceImageEncryptionKey,
            Map<String, dynamic>
          >(sourceImageEncryptionKey, (value) => value.toMap()),
      'sourceSnapshot': ?sourceSnapshot,
      'sourceSnapshotEncryptionKey':
          ?pulumi.Input.mapOptionalInputValue<
            RegionInstanceTemplateDiskSourceSnapshotEncryptionKey,
            Map<String, dynamic>
          >(sourceSnapshotEncryptionKey, (value) => value.toMap()),
      'storagePool': ?storagePool,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      architecture: pulumi.decodeOptionalInput(
        map['architecture'],
        pulumi.decodeString,
      ),
      autoDelete: pulumi.decodeOptionalInput(
        map['autoDelete'],
        pulumi.decodeBool,
      ),
      boot: pulumi.decodeOptionalInput(map['boot'], pulumi.decodeBool),
      deviceName: pulumi.decodeOptionalInput(
        map['deviceName'],
        pulumi.decodeString,
      ),
      diskEncryptionKey: pulumi.decodeOptionalObjectInput(
        map['diskEncryptionKey'],
        RegionInstanceTemplateDiskDiskEncryptionKey.fromMap,
      ),
      diskName: pulumi.decodeOptionalInput(
        map['diskName'],
        pulumi.decodeString,
      ),
      diskSizeGb: pulumi.decodeOptionalInput(
        map['diskSizeGb'],
        pulumi.decodeInt,
      ),
      diskType: pulumi.decodeOptionalInput(
        map['diskType'],
        pulumi.decodeString,
      ),
      guestOsFeatures: pulumi.decodeOptionalInput(
        map['guestOsFeatures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      interface: pulumi.decodeOptionalInput(
        map['interface'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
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
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourcePolicies: pulumi.decodeOptionalInput(
        map['resourcePolicies'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      sourceImage: pulumi.decodeOptionalInput(
        map['sourceImage'],
        pulumi.decodeString,
      ),
      sourceImageEncryptionKey: pulumi.decodeOptionalObjectInput(
        map['sourceImageEncryptionKey'],
        RegionInstanceTemplateDiskSourceImageEncryptionKey.fromMap,
      ),
      sourceSnapshot: pulumi.decodeOptionalInput(
        map['sourceSnapshot'],
        pulumi.decodeString,
      ),
      sourceSnapshotEncryptionKey: pulumi.decodeOptionalObjectInput(
        map['sourceSnapshotEncryptionKey'],
        RegionInstanceTemplateDiskSourceSnapshotEncryptionKey.fromMap,
      ),
      storagePool: pulumi.decodeOptionalInput(
        map['storagePool'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
