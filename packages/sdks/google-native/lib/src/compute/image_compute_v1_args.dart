// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'customer_encryption_key_compute_v1.dart';
import 'deprecation_status_compute_v1.dart';
import 'guest_os_feature_compute_v1.dart';
import 'image_architecture_compute_v1.dart';
import 'image_raw_disk_compute_v1.dart';
import 'image_source_type_compute_v1.dart';
import 'initial_state_config_compute_v1.dart';

/// {@template pulumi_compute_v1_image_compute_v1_args_doc}
/// The set of arguments for Image.
/// {@endtemplate}
/// {@macro pulumi_compute_v1_image_compute_v1_args_doc}
class const ImageComputeV1Args({
  /// The architecture of the image. Valid values are ARM64 or X86_64.
  final pulumi.Input<ImageArchitectureComputeV1?>? architecture,

  /// Size of the image tar.gz archive stored in Google Cloud Storage (in bytes).
  final pulumi.Input<String?>? archiveSizeBytes,

  /// The deprecation status associated with this image.
  final pulumi.Input<DeprecationStatusComputeV1?>? deprecated,

  /// An optional description of this resource. Provide this property when you create the resource.
  final pulumi.Input<String?>? description,

  /// Size of the image when restored onto a persistent disk (in GB).
  final pulumi.Input<String?>? diskSizeGb,

  /// The name of the image family to which this image belongs. The image family name can be from a publicly managed image family provided by Compute Engine, or from a custom image family you create. For example, centos-stream-9 is a publicly available image family. For more information, see Image family best practices. When creating disks, you can specify an image family instead of a specific image name. The image family always returns its latest image that is not deprecated. The name of the image family must comply with RFC1035.
  final pulumi.Input<String?>? family,

  /// Force image creation if true.
  final pulumi.Input<bool?>? forceCreate,

  /// A list of features to enable on the guest operating system. Applicable only for bootable images. To see a list of available options, see the guestOSfeatures[].type parameter.
  final pulumi.Input<List<GuestOsFeatureComputeV1>?>? guestOsFeatures,

  /// Encrypts the image using a customer-supplied encryption key. After you encrypt an image with a customer-supplied key, you must provide the same key if you use the image later (e.g. to create a disk from the image). Customer-supplied encryption keys do not protect access to metadata of the disk. If you do not provide an encryption key when creating the image, then the disk will be encrypted using an automatically generated key and you do not need to provide a key to use the image later.
  final pulumi.Input<CustomerEncryptionKeyComputeV1?>? imageEncryptionKey,

  /// Labels to apply to this image. These can be later modified by the setLabels method.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Integer license codes indicating which licenses are attached to this image.
  final pulumi.Input<List<String>?>? licenseCodes,

  /// Any applicable license URI.
  final pulumi.Input<List<String>?>? licenses,

  /// Name of the resource; provided by the client when the resource is created. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// The parameters of the raw disk image.
  final pulumi.Input<ImageRawDiskComputeV1?>? rawDisk,

  /// An optional request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported ( 00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,

  /// Set the secure boot keys of shielded instance.
  final pulumi.Input<InitialStateConfigComputeV1?>?
  shieldedInstanceInitialState,

  /// URL of the source disk used to create this image. For example, the following are valid values: - https://www.googleapis.com/compute/v1/projects/project/zones/zone /disks/disk - projects/project/zones/zone/disks/disk - zones/zone/disks/disk In order to create an image, you must provide the full or partial URL of one of the following: - The rawDisk.source URL - The sourceDisk URL - The sourceImage URL - The sourceSnapshot URL
  final pulumi.Input<String?>? sourceDisk,

  /// The customer-supplied encryption key of the source disk. Required if the source disk is protected by a customer-supplied encryption key.
  final pulumi.Input<CustomerEncryptionKeyComputeV1?>? sourceDiskEncryptionKey,

  /// URL of the source image used to create this image. The following are valid formats for the URL: - https://www.googleapis.com/compute/v1/projects/project_id/global/ images/image_name - projects/project_id/global/images/image_name In order to create an image, you must provide the full or partial URL of one of the following: - The rawDisk.source URL - The sourceDisk URL - The sourceImage URL - The sourceSnapshot URL
  final pulumi.Input<String?>? sourceImage,

  /// The customer-supplied encryption key of the source image. Required if the source image is protected by a customer-supplied encryption key.
  final pulumi.Input<CustomerEncryptionKeyComputeV1?>? sourceImageEncryptionKey,

  /// URL of the source snapshot used to create this image. The following are valid formats for the URL: - https://www.googleapis.com/compute/v1/projects/project_id/global/ snapshots/snapshot_name - projects/project_id/global/snapshots/snapshot_name In order to create an image, you must provide the full or partial URL of one of the following: - The rawDisk.source URL - The sourceDisk URL - The sourceImage URL - The sourceSnapshot URL
  final pulumi.Input<String?>? sourceSnapshot,

  /// The customer-supplied encryption key of the source snapshot. Required if the source snapshot is protected by a customer-supplied encryption key.
  final pulumi.Input<CustomerEncryptionKeyComputeV1?>?
  sourceSnapshotEncryptionKey,

  /// The type of the image used to create this disk. The default and only valid value is RAW.
  final pulumi.Input<ImageSourceTypeComputeV1?>? sourceType,

  /// Cloud Storage bucket storage location of the image (regional or multi-regional).
  final pulumi.Input<List<String>?>? storageLocations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'architecture':
          ?pulumi.Input.mapOptionalInputValue<
            ImageArchitectureComputeV1,
            String
          >(architecture, (value) => value.wireValue),
      'archiveSizeBytes': ?archiveSizeBytes,
      'deprecated':
          ?pulumi.Input.mapOptionalInputValue<
            DeprecationStatusComputeV1,
            Map<String, dynamic>
          >(deprecated, (value) => value.toMap()),
      'description': ?description,
      'diskSizeGb': ?diskSizeGb,
      'family': ?family,
      'forceCreate': ?forceCreate,
      'guestOsFeatures':
          ?pulumi.Input.mapOptionalInputValue<
            List<GuestOsFeatureComputeV1>,
            List<Map<String, dynamic>>
          >(
            guestOsFeatures,
            (value) =>
                pulumi.Input.encodeList<
                  GuestOsFeatureComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'imageEncryptionKey':
          ?pulumi.Input.mapOptionalInputValue<
            CustomerEncryptionKeyComputeV1,
            Map<String, dynamic>
          >(imageEncryptionKey, (value) => value.toMap()),
      'labels': ?labels,
      'licenseCodes': ?licenseCodes,
      'licenses': ?licenses,
      'name': ?name,
      'project': ?project,
      'rawDisk':
          ?pulumi.Input.mapOptionalInputValue<
            ImageRawDiskComputeV1,
            Map<String, dynamic>
          >(rawDisk, (value) => value.toMap()),
      'requestId': ?requestId,
      'shieldedInstanceInitialState':
          ?pulumi.Input.mapOptionalInputValue<
            InitialStateConfigComputeV1,
            Map<String, dynamic>
          >(shieldedInstanceInitialState, (value) => value.toMap()),
      'sourceDisk': ?sourceDisk,
      'sourceDiskEncryptionKey':
          ?pulumi.Input.mapOptionalInputValue<
            CustomerEncryptionKeyComputeV1,
            Map<String, dynamic>
          >(sourceDiskEncryptionKey, (value) => value.toMap()),
      'sourceImage': ?sourceImage,
      'sourceImageEncryptionKey':
          ?pulumi.Input.mapOptionalInputValue<
            CustomerEncryptionKeyComputeV1,
            Map<String, dynamic>
          >(sourceImageEncryptionKey, (value) => value.toMap()),
      'sourceSnapshot': ?sourceSnapshot,
      'sourceSnapshotEncryptionKey':
          ?pulumi.Input.mapOptionalInputValue<
            CustomerEncryptionKeyComputeV1,
            Map<String, dynamic>
          >(sourceSnapshotEncryptionKey, (value) => value.toMap()),
      'sourceType':
          ?pulumi.Input.mapOptionalInputValue<ImageSourceTypeComputeV1, String>(
            sourceType,
            (value) => value.wireValue,
          ),
      'storageLocations': ?storageLocations,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      architecture: pulumi.decodeEnumOptionalInput(
        map['architecture'],
        ImageArchitectureComputeV1.fromValue,
      ),
      archiveSizeBytes: pulumi.decodeOptionalInput(
        map['archiveSizeBytes'],
        pulumi.decodeString,
      ),
      deprecated: pulumi.decodeOptionalObjectInput(
        map['deprecated'],
        DeprecationStatusComputeV1.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      diskSizeGb: pulumi.decodeOptionalInput(
        map['diskSizeGb'],
        pulumi.decodeString,
      ),
      family: pulumi.decodeOptionalInput(map['family'], pulumi.decodeString),
      forceCreate: pulumi.decodeOptionalInput(
        map['forceCreate'],
        pulumi.decodeBool,
      ),
      guestOsFeatures: pulumi.decodeOptionalInput(
        map['guestOsFeatures'],
        (value) =>
            pulumi.decodeObjectList(value, GuestOsFeatureComputeV1.fromMap),
      ),
      imageEncryptionKey: pulumi.decodeOptionalObjectInput(
        map['imageEncryptionKey'],
        CustomerEncryptionKeyComputeV1.fromMap,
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
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      rawDisk: pulumi.decodeOptionalObjectInput(
        map['rawDisk'],
        ImageRawDiskComputeV1.fromMap,
      ),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      shieldedInstanceInitialState: pulumi.decodeOptionalObjectInput(
        map['shieldedInstanceInitialState'],
        InitialStateConfigComputeV1.fromMap,
      ),
      sourceDisk: pulumi.decodeOptionalInput(
        map['sourceDisk'],
        pulumi.decodeString,
      ),
      sourceDiskEncryptionKey: pulumi.decodeOptionalObjectInput(
        map['sourceDiskEncryptionKey'],
        CustomerEncryptionKeyComputeV1.fromMap,
      ),
      sourceImage: pulumi.decodeOptionalInput(
        map['sourceImage'],
        pulumi.decodeString,
      ),
      sourceImageEncryptionKey: pulumi.decodeOptionalObjectInput(
        map['sourceImageEncryptionKey'],
        CustomerEncryptionKeyComputeV1.fromMap,
      ),
      sourceSnapshot: pulumi.decodeOptionalInput(
        map['sourceSnapshot'],
        pulumi.decodeString,
      ),
      sourceSnapshotEncryptionKey: pulumi.decodeOptionalObjectInput(
        map['sourceSnapshotEncryptionKey'],
        CustomerEncryptionKeyComputeV1.fromMap,
      ),
      sourceType: pulumi.decodeEnumOptionalInput(
        map['sourceType'],
        ImageSourceTypeComputeV1.fromValue,
      ),
      storageLocations: pulumi.decodeOptionalInput(
        map['storageLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
