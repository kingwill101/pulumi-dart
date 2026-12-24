// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getCallsTurnApp.
class const GetCallsTurnAppResult({
  /// The account identifier tag.
  final String? accountId,

  /// The date and time the item was created.
  final String? created,

  /// A Cloudflare-generated unique identifier for a item.
  final String? keyId,

  /// The date and time the item was last modified.
  final String? modified,

  /// A short description of a Realtime SFU app, not shown to end users.
  final String? name,

  /// A Cloudflare-generated unique identifier for a item.
  final String? uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'created': ?created,
      'keyId': ?keyId,
      'modified': ?modified,
      'name': ?name,
      'uid': ?uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      created: pulumi.decodeOptional(map['created'], pulumi.decodeString),
      keyId: pulumi.decodeOptional(map['keyId'], pulumi.decodeString),
      modified: pulumi.decodeOptional(map['modified'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
    );
  }
}
