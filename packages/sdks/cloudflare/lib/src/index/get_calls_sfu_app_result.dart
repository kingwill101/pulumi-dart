// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getCallsSfuApp.
class const GetCallsSfuAppResult({
  /// The account identifier tag.
  final String? accountId,

  /// A Cloudflare-generated unique identifier for a item.
  final String? appId,

  /// The date and time the item was created.
  final String? created,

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
      'appId': ?appId,
      'created': ?created,
      'modified': ?modified,
      'name': ?name,
      'uid': ?uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      appId: pulumi.decodeOptional(map['appId'], pulumi.decodeString),
      created: pulumi.decodeOptional(map['created'], pulumi.decodeString),
      modified: pulumi.decodeOptional(map['modified'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
    );
  }
}
