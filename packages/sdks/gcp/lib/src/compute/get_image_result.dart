// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getImage.
class const GetImageResult({
  /// The size of the image tar.gz archive stored in Google Cloud Storage in bytes.
  final int? archiveSizeBytes,

  /// The creation timestamp in RFC3339 text format.
  final String? creationTimestamp,

  /// An optional description of this image.
  final String? description,

  /// The size of the image when restored onto a persistent disk in gigabytes.
  final int? diskSizeGb,

  /// The family name of the image.
  final String? family,
  final String? filter,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The [RFC 4648 base64](https://tools.ietf.org/html/rfc4648#section-4)
  /// encoded SHA-256 hash of the [customer-supplied encryption key](https://cloud.google.com/compute/docs/disks/customer-supplied-encryption)
  /// that protects this image.
  final String? imageEncryptionKeySha256,

  /// The unique identifier for the image.
  final String? imageId,

  /// A fingerprint for the labels being applied to this image.
  final String? labelFingerprint,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final Map<String, String>? labels,

  /// A list of applicable license URI.
  final List<String>? licenses,
  final bool? mostRecent,

  /// The name of the image.
  final String? name,
  final String? project,

  /// The URI of the image.
  final String? selfLink,

  /// The URL of the source disk used to create this image.
  final String? sourceDisk,

  /// The [RFC 4648 base64](https://tools.ietf.org/html/rfc4648#section-4)
  /// encoded SHA-256 hash of the [customer-supplied encryption key](https://cloud.google.com/compute/docs/disks/customer-supplied-encryption)
  /// that protects this image.
  final String? sourceDiskEncryptionKeySha256,

  /// The ID value of the disk used to create this image.
  final String? sourceDiskId,

  /// The ID value of the image used to create this image.
  final String? sourceImageId,

  /// The status of the image. Possible values are **FAILED**, **PENDING**, or **READY**.
  final String? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'archiveSizeBytes': ?archiveSizeBytes,
      'creationTimestamp': ?creationTimestamp,
      'description': ?description,
      'diskSizeGb': ?diskSizeGb,
      'family': ?family,
      'filter': ?filter,
      'id': ?id,
      'imageEncryptionKeySha256': ?imageEncryptionKeySha256,
      'imageId': ?imageId,
      'labelFingerprint': ?labelFingerprint,
      'labels': ?labels,
      'licenses': ?licenses,
      'mostRecent': ?mostRecent,
      'name': ?name,
      'project': ?project,
      'selfLink': ?selfLink,
      'sourceDisk': ?sourceDisk,
      'sourceDiskEncryptionKeySha256': ?sourceDiskEncryptionKeySha256,
      'sourceDiskId': ?sourceDiskId,
      'sourceImageId': ?sourceImageId,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      archiveSizeBytes: pulumi.decodeOptional(
        map['archiveSizeBytes'],
        pulumi.decodeInt,
      ),
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      diskSizeGb: pulumi.decodeOptional(map['diskSizeGb'], pulumi.decodeInt),
      family: pulumi.decodeOptional(map['family'], pulumi.decodeString),
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      imageEncryptionKeySha256: pulumi.decodeOptional(
        map['imageEncryptionKeySha256'],
        pulumi.decodeString,
      ),
      imageId: pulumi.decodeOptional(map['imageId'], pulumi.decodeString),
      labelFingerprint: pulumi.decodeOptional(
        map['labelFingerprint'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      licenses: pulumi.decodeOptional(
        map['licenses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mostRecent: pulumi.decodeOptional(map['mostRecent'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      sourceDisk: pulumi.decodeOptional(map['sourceDisk'], pulumi.decodeString),
      sourceDiskEncryptionKeySha256: pulumi.decodeOptional(
        map['sourceDiskEncryptionKeySha256'],
        pulumi.decodeString,
      ),
      sourceDiskId: pulumi.decodeOptional(
        map['sourceDiskId'],
        pulumi.decodeString,
      ),
      sourceImageId: pulumi.decodeOptional(
        map['sourceImageId'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
    );
  }
}
