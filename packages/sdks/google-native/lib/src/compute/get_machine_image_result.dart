// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'customer_encryption_key_response.dart';
import 'instance_properties_response.dart';
import 'saved_disk_response.dart';
import 'source_disk_encryption_key_response.dart';
import 'source_instance_properties_response.dart';

/// Result data returned by getMachineImage.
class const GetMachineImageResult({
  /// The creation timestamp for this machine image in RFC3339 text format.
  final String? creationTimestamp,

  /// An optional description of this resource. Provide this property when you create the resource.
  final String? description,

  /// [Input Only] Whether to attempt an application consistent machine image by informing the OS to prepare for the snapshot process.
  final bool? guestFlush,

  /// Properties of source instance
  final InstancePropertiesResponse? instanceProperties,

  /// The resource type, which is always compute#machineImage for machine image.
  final String? kind,

  /// Encrypts the machine image using a customer-supplied encryption key. After you encrypt a machine image using a customer-supplied key, you must provide the same key if you use the machine image later. For example, you must provide the encryption key when you create an instance from the encrypted machine image in a future request. Customer-supplied encryption keys do not protect access to metadata of the machine image. If you do not provide an encryption key when creating the machine image, then the machine image will be encrypted using an automatically generated key and you do not need to provide a key to use the machine image later.
  final CustomerEncryptionKeyResponse? machineImageEncryptionKey,

  /// Name of the resource; provided by the client when the resource is created. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  final String? name,

  /// Reserved for future use.
  final bool? satisfiesPzs,

  /// An array of Machine Image specific properties for disks attached to the source instance
  final List<SavedDiskResponse>? savedDisks,

  /// The URL for this machine image. The server defines this URL.
  final String? selfLink,

  /// Server-defined URL for this resource with the resource id.
  final String? selfLinkWithId,

  /// [Input Only] The customer-supplied encryption key of the disks attached to the source instance. Required if the source disk is protected by a customer-supplied encryption key.
  final List<SourceDiskEncryptionKeyResponse>? sourceDiskEncryptionKeys,

  /// The source instance used to create the machine image. You can provide this as a partial or full URL to the resource. For example, the following are valid values: - https://www.googleapis.com/compute/v1/projects/project/zones/zone /instances/instance - projects/project/zones/zone/instances/instance
  final String? sourceInstance,

  /// DEPRECATED: Please use instance_properties instead for source instance related properties. New properties will not be added to this field.
  final SourceInstancePropertiesResponse? sourceInstanceProperties,

  /// The status of the machine image. One of the following values: INVALID, CREATING, READY, DELETING, and UPLOADING.
  final String? status,

  /// The regional or multi-regional Cloud Storage bucket location where the machine image is stored.
  final List<String>? storageLocations,

  /// Total size of the storage used by the machine image.
  final String? totalStorageBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationTimestamp': ?creationTimestamp,
      'description': ?description,
      'guestFlush': ?guestFlush,
      'instanceProperties': ?instanceProperties?.toMap(),
      'kind': ?kind,
      'machineImageEncryptionKey': ?machineImageEncryptionKey?.toMap(),
      'name': ?name,
      'satisfiesPzs': ?satisfiesPzs,
      'savedDisks': ?switch (savedDisks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SavedDiskResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'selfLink': ?selfLink,
      'selfLinkWithId': ?selfLinkWithId,
      'sourceDiskEncryptionKeys': ?switch (sourceDiskEncryptionKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            SourceDiskEncryptionKeyResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sourceInstance': ?sourceInstance,
      'sourceInstanceProperties': ?sourceInstanceProperties?.toMap(),
      'status': ?status,
      'storageLocations': ?storageLocations,
      'totalStorageBytes': ?totalStorageBytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      guestFlush: pulumi.decodeOptional(map['guestFlush'], pulumi.decodeBool),
      instanceProperties: pulumi.decodeNullableObject(
        map['instanceProperties'],
        InstancePropertiesResponse.fromMap,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      machineImageEncryptionKey: pulumi.decodeNullableObject(
        map['machineImageEncryptionKey'],
        CustomerEncryptionKeyResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      satisfiesPzs: pulumi.decodeOptional(
        map['satisfiesPzs'],
        pulumi.decodeBool,
      ),
      savedDisks: pulumi.decodeOptional(
        map['savedDisks'],
        (value) => pulumi.decodeObjectList(value, SavedDiskResponse.fromMap),
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      selfLinkWithId: pulumi.decodeOptional(
        map['selfLinkWithId'],
        pulumi.decodeString,
      ),
      sourceDiskEncryptionKeys: pulumi.decodeOptional(
        map['sourceDiskEncryptionKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          SourceDiskEncryptionKeyResponse.fromMap,
        ),
      ),
      sourceInstance: pulumi.decodeOptional(
        map['sourceInstance'],
        pulumi.decodeString,
      ),
      sourceInstanceProperties: pulumi.decodeNullableObject(
        map['sourceInstanceProperties'],
        SourceInstancePropertiesResponse.fromMap,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      storageLocations: pulumi.decodeOptional(
        map['storageLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      totalStorageBytes: pulumi.decodeOptional(
        map['totalStorageBytes'],
        pulumi.decodeString,
      ),
    );
  }
}
