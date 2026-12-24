// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_key_handles_key_handle.dart';

/// Result data returned by getKeyHandles.
class const GetKeyHandlesResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetKeyHandlesKeyHandle>? keyHandles,

  /// The location of the KMS Key and KeyHandle.
  final String? location,

  /// The identifier of the project where KMS KeyHandle is created.
  final String? project,

  /// Indicates the resource type that the resulting CryptoKey is meant to protect, e.g. {SERVICE}.googleapis.com/{TYPE}. See documentation for supported resource types.
  final String? resourceTypeSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'keyHandles': ?switch (keyHandles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetKeyHandlesKeyHandle, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'location': ?location,
      'project': ?project,
      'resourceTypeSelector': ?resourceTypeSelector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyHandles: pulumi.decodeOptional(
        map['keyHandles'],
        (value) =>
            pulumi.decodeObjectList(value, GetKeyHandlesKeyHandle.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      resourceTypeSelector: pulumi.decodeOptional(
        map['resourceTypeSelector'],
        pulumi.decodeString,
      ),
    );
  }
}
