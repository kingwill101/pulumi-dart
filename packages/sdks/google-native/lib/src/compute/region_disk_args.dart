// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'customer_encryption_key.dart';
import 'disk_async_replication.dart';
import 'disk_params.dart';
import 'guest_os_feature.dart';
import 'region_disk_access_mode.dart';
import 'region_disk_architecture.dart';
import 'region_disk_interface.dart';
import 'region_disk_storage_type.dart';

/// {@template pulumi_compute_alpha_region_disk_args_doc}
/// The set of arguments for RegionDisk.
/// {@endtemplate}
/// {@macro pulumi_compute_alpha_region_disk_args_doc}
class const RegionDiskArgs({
  /// The access mode of the disk. - READ_WRITE_SINGLE: The default AccessMode, means the disk can be attached to single instance in RW mode. - READ_WRITE_MANY: The AccessMode means the disk can be attached to multiple instances in RW mode. - READ_ONLY_MANY: The AccessMode means the disk can be attached to multiple instances in RO mode. The AccessMode is only valid for Hyperdisk disk types.
  final pulumi.Input<RegionDiskAccessMode?>? accessMode,

  /// The architecture of the disk. Valid values are ARM64 or X86_64.
  final pulumi.Input<RegionDiskArchitecture?>? architecture,

  /// Disk asynchronously replicated into this disk.
  final pulumi.Input<DiskAsyncReplication?>? asyncPrimaryDisk,

  /// An optional description of this resource. Provide this property when you create the resource.
  final pulumi.Input<String?>? description,

  /// Encrypts the disk using a customer-supplied encryption key or a customer-managed encryption key. Encryption keys do not protect access to metadata of the disk. After you encrypt a disk with a customer-supplied key, you must provide the same key if you use the disk later. For example, to create a disk snapshot, to create a disk image, to create a machine image, or to attach the disk to a virtual machine. After you encrypt a disk with a customer-managed key, the diskEncryptionKey.kmsKeyName is set to a key *version* name once the disk is created. The disk is encrypted with this version of the key. In the response, diskEncryptionKey.kmsKeyName appears in the following format: "diskEncryptionKey.kmsKeyName": "projects/kms_project_id/locations/region/keyRings/ key_region/cryptoKeys/key /cryptoKeysVersions/version If you do not provide an encryption key when creating the disk, then the disk is encrypted using an automatically generated key and you don't need to provide a key to use the disk later.
  final pulumi.Input<CustomerEncryptionKey?>? diskEncryptionKey,

  /// Whether this disk is using confidential compute mode.
  final pulumi.Input<bool?>? enableConfidentialCompute,

  /// Specifies whether the disk restored from a source snapshot should erase Windows specific VSS signature.
  final pulumi.Input<bool?>? eraseWindowsVssSignature,

  /// A list of features to enable on the guest operating system. Applicable only for bootable images. Read Enabling guest operating system features to see a list of available options.
  final pulumi.Input<List<GuestOsFeature>?>? guestOsFeatures,

  /// [Deprecated] Specifies the disk interface to use for attaching this disk, which is either SCSI or NVME. The default is SCSI.
  final pulumi.Input<RegionDiskInterface?>? interface,

  /// Labels to apply to this disk. These can be later modified by the setLabels method.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Integer license codes indicating which licenses are attached to this disk.
  final pulumi.Input<List<String>?>? licenseCodes,

  /// A list of publicly visible licenses. Reserved for Google's use.
  final pulumi.Input<List<String>?>? licenses,

  /// An opaque location hint used to place the disk close to other resources. This field is for use by internal tools that use the public API.
  final pulumi.Input<String?>? locationHint,

  /// Indicates whether or not the disk can be read/write attached to more than one instance.
  final pulumi.Input<bool?>? multiWriter,

  /// Name of the resource. Provided by the client when the resource is created. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  final pulumi.Input<String?>? name,

  /// Internal use only.
  final pulumi.Input<String?>? options,

  /// Input only. [Input Only] Additional params passed with the request, but not persisted as part of resource payload.
  final pulumi.Input<DiskParams?>? params,

  /// Physical block size of the persistent disk, in bytes. If not present in a request, a default value is used. The currently supported size is 4096, other sizes may be added in the future. If an unsupported value is requested, the error message will list the supported values for the caller's project.
  final pulumi.Input<String?>? physicalBlockSizeBytes,
  final pulumi.Input<String?>? project,

  /// Indicates how many IOPS to provision for the disk. This sets the number of I/O operations per second that the disk can handle. Values must be between 10,000 and 120,000. For more details, see the Extreme persistent disk documentation.
  final pulumi.Input<String?>? provisionedIops,

  /// Indicates how much throughput to provision for the disk. This sets the number of throughput mb per second that the disk can handle. Values must be between 1 and 7,124.
  final pulumi.Input<String?>? provisionedThroughput,
  required final pulumi.Input<String> region,

  /// URLs of the zones where the disk should be replicated to. Only applicable for regional resources.
  final pulumi.Input<List<String>?>? replicaZones,

  /// An optional request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported ( 00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,

  /// Resource policies applied to this disk for automatic snapshot creations.
  final pulumi.Input<List<String>?>? resourcePolicies,

  /// Size, in GB, of the persistent disk. You can specify this field when creating a persistent disk using the sourceImage, sourceSnapshot, or sourceDisk parameter, or specify it alone to create an empty persistent disk. If you specify this field along with a source, the value of sizeGb must not be less than the size of the source. Acceptable values are greater than 0.
  final pulumi.Input<String?>? sizeGb,

  /// The source disk used to create this disk. You can provide this as a partial or full URL to the resource. For example, the following are valid values: - https://www.googleapis.com/compute/v1/projects/project/zones/zone /disks/disk - https://www.googleapis.com/compute/v1/projects/project/regions/region /disks/disk - projects/project/zones/zone/disks/disk - projects/project/regions/region/disks/disk - zones/zone/disks/disk - regions/region/disks/disk
  final pulumi.Input<String?>? sourceDisk,

  /// The source image used to create this disk. If the source image is deleted, this field will not be set. To create a disk with one of the public operating system images, specify the image by its family name. For example, specify family/debian-9 to use the latest Debian 9 image: projects/debian-cloud/global/images/family/debian-9 Alternatively, use a specific version of a public operating system image: projects/debian-cloud/global/images/debian-9-stretch-vYYYYMMDD To create a disk with a custom image that you created, specify the image name in the following format: global/images/my-custom-image You can also specify a custom image by its image family, which returns the latest version of the image in that family. Replace the image name with family/family-name: global/images/family/my-image-family
  final pulumi.Input<String?>? sourceImage,

  /// The customer-supplied encryption key of the source image. Required if the source image is protected by a customer-supplied encryption key.
  final pulumi.Input<CustomerEncryptionKey?>? sourceImageEncryptionKey,

  /// The source instant snapshot used to create this disk. You can provide this as a partial or full URL to the resource. For example, the following are valid values: - https://www.googleapis.com/compute/v1/projects/project/zones/zone /instantSnapshots/instantSnapshot - projects/project/zones/zone/instantSnapshots/instantSnapshot - zones/zone/instantSnapshots/instantSnapshot
  final pulumi.Input<String?>? sourceInstantSnapshot,

  /// The source snapshot used to create this disk. You can provide this as a partial or full URL to the resource. For example, the following are valid values: - https://www.googleapis.com/compute/v1/projects/project /global/snapshots/snapshot - projects/project/global/snapshots/snapshot - global/snapshots/snapshot
  final pulumi.Input<String?>? sourceSnapshot,

  /// The customer-supplied encryption key of the source snapshot. Required if the source snapshot is protected by a customer-supplied encryption key.
  final pulumi.Input<CustomerEncryptionKey?>? sourceSnapshotEncryptionKey,

  /// The full Google Cloud Storage URI where the disk image is stored. This file must be a gzip-compressed tarball whose name ends in .tar.gz or virtual machine disk whose name ends in vmdk. Valid URIs may start with gs:// or https://storage.googleapis.com/. This flag is not optimized for creating multiple disks from a source storage object. To create many disks from a source storage object, use gcloud compute images import instead.
  final pulumi.Input<String?>? sourceStorageObject,

  /// The storage pool in which the new disk is created. You can provide this as a partial or full URL to the resource. For example, the following are valid values: - https://www.googleapis.com/compute/v1/projects/project/zones/zone /storagePools/storagePool - projects/project/zones/zone/storagePools/storagePool - zones/zone/storagePools/storagePool
  final pulumi.Input<String?>? storagePool,

  /// [Deprecated] Storage type of the persistent disk.
  final pulumi.Input<RegionDiskStorageType?>? storageType,

  /// URL of the disk type resource describing which disk type to use to create the disk. Provide this when creating the disk. For example: projects/project /zones/zone/diskTypes/pd-ssd . See Persistent disk types.
  final pulumi.Input<String?>? type,

  /// A list of publicly visible user-licenses. Unlike regular licenses, user provided licenses can be modified after the disk is created. This includes a list of URLs to the license resource. For example, to provide a debian license: https://www.googleapis.com/compute/v1/projects/debian-cloud/global/licenses/debian-9-stretch
  final pulumi.Input<List<String>?>? userLicenses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessMode':
          ?pulumi.Input.mapOptionalInputValue<RegionDiskAccessMode, String>(
            accessMode,
            (value) => value.wireValue,
          ),
      'architecture':
          ?pulumi.Input.mapOptionalInputValue<RegionDiskArchitecture, String>(
            architecture,
            (value) => value.wireValue,
          ),
      'asyncPrimaryDisk':
          ?pulumi.Input.mapOptionalInputValue<
            DiskAsyncReplication,
            Map<String, dynamic>
          >(asyncPrimaryDisk, (value) => value.toMap()),
      'description': ?description,
      'diskEncryptionKey':
          ?pulumi.Input.mapOptionalInputValue<
            CustomerEncryptionKey,
            Map<String, dynamic>
          >(diskEncryptionKey, (value) => value.toMap()),
      'enableConfidentialCompute': ?enableConfidentialCompute,
      'eraseWindowsVssSignature': ?eraseWindowsVssSignature,
      'guestOsFeatures':
          ?pulumi.Input.mapOptionalInputValue<
            List<GuestOsFeature>,
            List<Map<String, dynamic>>
          >(
            guestOsFeatures,
            (value) =>
                pulumi.Input.encodeList<GuestOsFeature, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'interface':
          ?pulumi.Input.mapOptionalInputValue<RegionDiskInterface, String>(
            interface,
            (value) => value.wireValue,
          ),
      'labels': ?labels,
      'licenseCodes': ?licenseCodes,
      'licenses': ?licenses,
      'locationHint': ?locationHint,
      'multiWriter': ?multiWriter,
      'name': ?name,
      'options': ?options,
      'params':
          ?pulumi.Input.mapOptionalInputValue<DiskParams, Map<String, dynamic>>(
            params,
            (value) => value.toMap(),
          ),
      'physicalBlockSizeBytes': ?physicalBlockSizeBytes,
      'project': ?project,
      'provisionedIops': ?provisionedIops,
      'provisionedThroughput': ?provisionedThroughput,
      'region': region,
      'replicaZones': ?replicaZones,
      'requestId': ?requestId,
      'resourcePolicies': ?resourcePolicies,
      'sizeGb': ?sizeGb,
      'sourceDisk': ?sourceDisk,
      'sourceImage': ?sourceImage,
      'sourceImageEncryptionKey':
          ?pulumi.Input.mapOptionalInputValue<
            CustomerEncryptionKey,
            Map<String, dynamic>
          >(sourceImageEncryptionKey, (value) => value.toMap()),
      'sourceInstantSnapshot': ?sourceInstantSnapshot,
      'sourceSnapshot': ?sourceSnapshot,
      'sourceSnapshotEncryptionKey':
          ?pulumi.Input.mapOptionalInputValue<
            CustomerEncryptionKey,
            Map<String, dynamic>
          >(sourceSnapshotEncryptionKey, (value) => value.toMap()),
      'sourceStorageObject': ?sourceStorageObject,
      'storagePool': ?storagePool,
      'storageType':
          ?pulumi.Input.mapOptionalInputValue<RegionDiskStorageType, String>(
            storageType,
            (value) => value.wireValue,
          ),
      'type': ?type,
      'userLicenses': ?userLicenses,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessMode: pulumi.decodeEnumOptionalInput(
        map['accessMode'],
        RegionDiskAccessMode.fromValue,
      ),
      architecture: pulumi.decodeEnumOptionalInput(
        map['architecture'],
        RegionDiskArchitecture.fromValue,
      ),
      asyncPrimaryDisk: pulumi.decodeOptionalObjectInput(
        map['asyncPrimaryDisk'],
        DiskAsyncReplication.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      diskEncryptionKey: pulumi.decodeOptionalObjectInput(
        map['diskEncryptionKey'],
        CustomerEncryptionKey.fromMap,
      ),
      enableConfidentialCompute: pulumi.decodeOptionalInput(
        map['enableConfidentialCompute'],
        pulumi.decodeBool,
      ),
      eraseWindowsVssSignature: pulumi.decodeOptionalInput(
        map['eraseWindowsVssSignature'],
        pulumi.decodeBool,
      ),
      guestOsFeatures: pulumi.decodeOptionalInput(
        map['guestOsFeatures'],
        (value) => pulumi.decodeObjectList(value, GuestOsFeature.fromMap),
      ),
      interface: pulumi.decodeEnumOptionalInput(
        map['interface'],
        RegionDiskInterface.fromValue,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      licenseCodes: pulumi.decodeOptionalInput(
        map['licenseCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      licenses: pulumi.decodeOptionalInput(
        map['licenses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      locationHint: pulumi.decodeOptionalInput(
        map['locationHint'],
        pulumi.decodeString,
      ),
      multiWriter: pulumi.decodeOptionalInput(
        map['multiWriter'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      options: pulumi.decodeOptionalInput(map['options'], pulumi.decodeString),
      params: pulumi.decodeOptionalObjectInput(
        map['params'],
        DiskParams.fromMap,
      ),
      physicalBlockSizeBytes: pulumi.decodeOptionalInput(
        map['physicalBlockSizeBytes'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      provisionedIops: pulumi.decodeOptionalInput(
        map['provisionedIops'],
        pulumi.decodeString,
      ),
      provisionedThroughput: pulumi.decodeOptionalInput(
        map['provisionedThroughput'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      replicaZones: pulumi.decodeOptionalInput(
        map['replicaZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      resourcePolicies: pulumi.decodeOptionalInput(
        map['resourcePolicies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sizeGb: pulumi.decodeOptionalInput(map['sizeGb'], pulumi.decodeString),
      sourceDisk: pulumi.decodeOptionalInput(
        map['sourceDisk'],
        pulumi.decodeString,
      ),
      sourceImage: pulumi.decodeOptionalInput(
        map['sourceImage'],
        pulumi.decodeString,
      ),
      sourceImageEncryptionKey: pulumi.decodeOptionalObjectInput(
        map['sourceImageEncryptionKey'],
        CustomerEncryptionKey.fromMap,
      ),
      sourceInstantSnapshot: pulumi.decodeOptionalInput(
        map['sourceInstantSnapshot'],
        pulumi.decodeString,
      ),
      sourceSnapshot: pulumi.decodeOptionalInput(
        map['sourceSnapshot'],
        pulumi.decodeString,
      ),
      sourceSnapshotEncryptionKey: pulumi.decodeOptionalObjectInput(
        map['sourceSnapshotEncryptionKey'],
        CustomerEncryptionKey.fromMap,
      ),
      sourceStorageObject: pulumi.decodeOptionalInput(
        map['sourceStorageObject'],
        pulumi.decodeString,
      ),
      storagePool: pulumi.decodeOptionalInput(
        map['storagePool'],
        pulumi.decodeString,
      ),
      storageType: pulumi.decodeEnumOptionalInput(
        map['storageType'],
        RegionDiskStorageType.fromValue,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      userLicenses: pulumi.decodeOptionalInput(
        map['userLicenses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
