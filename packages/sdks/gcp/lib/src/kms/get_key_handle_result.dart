// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getKeyHandle.
class const GetKeyHandleResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The identifier of the KMS Key created for the KeyHandle. Its format is `projects/{projectId}/locations/{location}/keyRings/{keyRingName}/cryptoKeys/{cryptoKeyName}`.
  final String? kmsKey,

  /// The location of the KMS Key and KeyHandle.
  final String? location,
  final String? name,

  /// The identifier of the project where KMS KeyHandle is created.
  final String? project,

  /// Indicates the resource type that the resulting CryptoKey is meant to protect, e.g. {SERVICE}.googleapis.com/{TYPE}. See documentation for supported resource types.
  final String? resourceTypeSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'kmsKey': ?kmsKey,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'resourceTypeSelector': ?resourceTypeSelector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kmsKey: pulumi.decodeOptional(map['kmsKey'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      resourceTypeSelector: pulumi.decodeOptional(
        map['resourceTypeSelector'],
        pulumi.decodeString,
      ),
    );
  }
}
