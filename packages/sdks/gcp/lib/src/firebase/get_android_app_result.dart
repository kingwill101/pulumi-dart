// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAndroidApp.
class const GetAndroidAppResult({
  final String? apiKeyId,

  /// Immutable. The globally unique, Firebase-assigned identifier of the AndroidApp.
  /// This identifier should be treated as an opaque token, as the data format is not specified.
  final String? appId,
  final String? deletionPolicy,

  /// The user-assigned display name of the AndroidApp.
  final String? displayName,

  /// This checksum is computed by the server based on the value of other fields, and it may be sent
  /// with update requests to ensure the client has an up-to-date value before proceeding.
  final String? etag,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The fully qualified resource name of the AndroidApp, for example:
  /// projects/projectId/androidApps/appId
  final String? name,

  /// The canonical package name of the Android app as would appear in the Google Play Developer Console.
  final String? packageName,
  final String? project,

  /// The SHA1 certificate hashes for the AndroidApp.
  final List<String>? sha1Hashes,

  /// The SHA256 certificate hashes for the AndroidApp.
  final List<String>? sha256Hashes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKeyId': ?apiKeyId,
      'appId': ?appId,
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'etag': ?etag,
      'id': ?id,
      'name': ?name,
      'packageName': ?packageName,
      'project': ?project,
      'sha1Hashes': ?sha1Hashes,
      'sha256Hashes': ?sha256Hashes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKeyId: pulumi.decodeOptional(map['apiKeyId'], pulumi.decodeString),
      appId: pulumi.decodeOptional(map['appId'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      packageName: pulumi.decodeOptional(
        map['packageName'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      sha1Hashes: pulumi.decodeOptional(
        map['sha1Hashes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sha256Hashes: pulumi.decodeOptional(
        map['sha256Hashes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
