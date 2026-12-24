// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'restrictions_response.dart';

/// Result data returned by getKey.
class const GetKeyResult({
  /// Annotations is an unstructured key-value map stored with a policy that may be set by external tools to store and retrieve arbitrary metadata. They are not queryable and should be preserved when modifying objects.
  final Map<String, String>? annotations,

  /// A timestamp identifying the time this key was originally created.
  final String? createTime,

  /// A timestamp when this key was deleted. If the resource is not deleted, this must be empty.
  final String? deleteTime,

  /// Human-readable display name of this key that you can modify. The maximum length is 63 characters.
  final String? displayName,

  /// A checksum computed by the server based on the current value of the Key resource. This may be sent on update and delete requests to ensure the client has an up-to-date value before proceeding. See https://google.aip.dev/154.
  final String? etag,

  /// An encrypted and signed value held by this key. This field can be accessed only through the `GetKeyString` method.
  final String? keyString,

  /// The resource name of the key. The `name` has the form: `projects//locations/global/keys/`. For example: `projects/123456867718/locations/global/keys/b7ff1f9f-8275-410a-94dd-3855ee9b5dd2` NOTE: Key is a global resource; hence the only supported value for location is `global`.
  final String? name,

  /// Key restrictions.
  final RestrictionsResponse? restrictions,

  /// Unique id in UUID4 format.
  final String? uid,

  /// A timestamp identifying the time this key was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'createTime': ?createTime,
      'deleteTime': ?deleteTime,
      'displayName': ?displayName,
      'etag': ?etag,
      'keyString': ?keyString,
      'name': ?name,
      'restrictions': ?restrictions?.toMap(),
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptional(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deleteTime: pulumi.decodeOptional(map['deleteTime'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      keyString: pulumi.decodeOptional(map['keyString'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      restrictions: pulumi.decodeNullableObject(
        map['restrictions'],
        RestrictionsResponse.fromMap,
      ),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
