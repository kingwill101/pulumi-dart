// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering CallsTurnApp resources.
class const CallsTurnAppState({
  /// The account identifier tag.
  final pulumi.Input<String?>? accountId,

  /// The date and time the item was created.
  final pulumi.Input<String?>? created,

  /// Bearer token
  final pulumi.Input<String?>? key,

  /// A Cloudflare-generated unique identifier for a item.
  final pulumi.Input<String?>? keyId,

  /// The date and time the item was last modified.
  final pulumi.Input<String?>? modified,

  /// A short description of a TURN key, not shown to end users.
  final pulumi.Input<String?>? name,

  /// A Cloudflare-generated unique identifier for a item.
  final pulumi.Input<String?>? uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'created': ?created,
      'key': ?key,
      'keyId': ?keyId,
      'modified': ?modified,
      'name': ?name,
      'uid': ?uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      created: pulumi.decodeOptionalInput(map['created'], pulumi.decodeString),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      keyId: pulumi.decodeOptionalInput(map['keyId'], pulumi.decodeString),
      modified: pulumi.decodeOptionalInput(
        map['modified'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
    );
  }
}
