// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering CallsSfuApp resources.
class const CallsSfuAppState({
  /// The account identifier tag.
  final pulumi.Input<String?>? accountId,

  /// A Cloudflare-generated unique identifier for a item.
  final pulumi.Input<String?>? appId,

  /// The date and time the item was created.
  final pulumi.Input<String?>? created,

  /// The date and time the item was last modified.
  final pulumi.Input<String?>? modified,

  /// A short description of a Realtime SFU app, not shown to end users.
  final pulumi.Input<String?>? name,

  /// Bearer token
  final pulumi.Input<String?>? secret,

  /// A Cloudflare-generated unique identifier for a item.
  final pulumi.Input<String?>? uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'appId': ?appId,
      'created': ?created,
      'modified': ?modified,
      'name': ?name,
      'secret': ?secret,
      'uid': ?uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      appId: pulumi.decodeOptionalInput(map['appId'], pulumi.decodeString),
      created: pulumi.decodeOptionalInput(map['created'], pulumi.decodeString),
      modified: pulumi.decodeOptionalInput(
        map['modified'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      secret: pulumi.decodeOptionalInput(map['secret'], pulumi.decodeString),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
    );
  }
}
