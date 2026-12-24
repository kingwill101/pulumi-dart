// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCallsTurnAppsResult({
  /// The date and time the item was created.
  required final pulumi.Input<String> created,

  /// The date and time the item was last modified.
  required final pulumi.Input<String> modified,

  /// A short description of a Realtime SFU app, not shown to end users.
  required final pulumi.Input<String> name,

  /// A Cloudflare-generated unique identifier for a item.
  required final pulumi.Input<String> uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'created': created,
      'modified': modified,
      'name': name,
      'uid': uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      created: pulumi.decodeInput(map['created'], pulumi.decodeString),
      modified: pulumi.decodeInput(map['modified'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      uid: pulumi.decodeInput(map['uid'], pulumi.decodeString),
    );
  }
}
