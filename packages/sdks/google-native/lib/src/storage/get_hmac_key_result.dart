// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getHmacKey.
class const GetHmacKeyResult({
  /// The ID of the HMAC Key.
  final String? accessId,

  /// HTTP 1.1 Entity tag for the HMAC key.
  final String? etag,

  /// The kind of item this is. For HMAC Key metadata, this is always storage#hmacKeyMetadata.
  final String? kind,

  /// Project ID owning the service account to which the key authenticates.
  final String? project,

  /// The link to this resource.
  final String? selfLink,

  /// The email address of the key's associated service account.
  final String? serviceAccountEmail,

  /// The state of the key. Can be one of ACTIVE, INACTIVE, or DELETED.
  final String? state,

  /// The creation time of the HMAC key in RFC 3339 format.
  final String? timeCreated,

  /// The last modification time of the HMAC key metadata in RFC 3339 format.
  final String? updated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessId': ?accessId,
      'etag': ?etag,
      'kind': ?kind,
      'project': ?project,
      'selfLink': ?selfLink,
      'serviceAccountEmail': ?serviceAccountEmail,
      'state': ?state,
      'timeCreated': ?timeCreated,
      'updated': ?updated,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessId: pulumi.decodeOptional(map['accessId'], pulumi.decodeString),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      serviceAccountEmail: pulumi.decodeOptional(
        map['serviceAccountEmail'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      timeCreated: pulumi.decodeOptional(
        map['timeCreated'],
        pulumi.decodeString,
      ),
      updated: pulumi.decodeOptional(map['updated'], pulumi.decodeString),
    );
  }
}
