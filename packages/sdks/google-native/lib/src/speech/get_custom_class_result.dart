// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'class_item_response.dart';

/// Result data returned by getCustomClass.
class const GetCustomClassResult({
  /// Allows users to store small amounts of arbitrary data. Both the key and the value must be 63 characters or less each. At most 100 annotations. This field is not used.
  final Map<String, String>? annotations,

  /// If this custom class is a resource, the custom_class_id is the resource id of the CustomClass. Case sensitive.
  final String? customClassId,

  /// The time at which this resource was requested for deletion. This field is not used.
  final String? deleteTime,

  /// User-settable, human-readable name for the CustomClass. Must be 63 characters or less. This field is not used.
  final String? displayName,

  /// This checksum is computed by the server based on the value of other fields. This may be sent on update, undelete, and delete requests to ensure the client has an up-to-date value before proceeding. This field is not used.
  final String? etag,

  /// The time at which this resource will be purged. This field is not used.
  final String? expireTime,

  /// A collection of class items.
  final List<ClassItemResponse>? items,

  /// The [KMS key name](https://cloud.google.com/kms/docs/resource-hierarchy#keys) with which the content of the ClassItem is encrypted. The expected format is `projects/{project}/locations/{location}/keyRings/{key_ring}/cryptoKeys/{crypto_key}`.
  final String? kmsKeyName,

  /// The [KMS key version name](https://cloud.google.com/kms/docs/resource-hierarchy#key_versions) with which content of the ClassItem is encrypted. The expected format is `projects/{project}/locations/{location}/keyRings/{key_ring}/cryptoKeys/{crypto_key}/cryptoKeyVersions/{crypto_key_version}`.
  final String? kmsKeyVersionName,

  /// The resource name of the custom class.
  final String? name,

  /// Whether or not this CustomClass is in the process of being updated. This field is not used.
  final bool? reconciling,

  /// The CustomClass lifecycle state. This field is not used.
  final String? state,

  /// System-assigned unique identifier for the CustomClass. This field is not used.
  final String? uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'customClassId': ?customClassId,
      'deleteTime': ?deleteTime,
      'displayName': ?displayName,
      'etag': ?etag,
      'expireTime': ?expireTime,
      'items': ?switch (items) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ClassItemResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'kmsKeyName': ?kmsKeyName,
      'kmsKeyVersionName': ?kmsKeyVersionName,
      'name': ?name,
      'reconciling': ?reconciling,
      'state': ?state,
      'uid': ?uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptional(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      customClassId: pulumi.decodeOptional(
        map['customClassId'],
        pulumi.decodeString,
      ),
      deleteTime: pulumi.decodeOptional(map['deleteTime'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      expireTime: pulumi.decodeOptional(map['expireTime'], pulumi.decodeString),
      items: pulumi.decodeOptional(
        map['items'],
        (value) => pulumi.decodeObjectList(value, ClassItemResponse.fromMap),
      ),
      kmsKeyName: pulumi.decodeOptional(map['kmsKeyName'], pulumi.decodeString),
      kmsKeyVersionName: pulumi.decodeOptional(
        map['kmsKeyVersionName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      reconciling: pulumi.decodeOptional(map['reconciling'], pulumi.decodeBool),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
    );
  }
}
