// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMoqRelaysResult({
  required final pulumi.Input<String> created,
  required final pulumi.Input<String> id,
  required final pulumi.Input<String> modified,
  required final pulumi.Input<String> name,
  required final pulumi.Input<String> uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'created': created,
      'id': id,
      'modified': modified,
      'name': name,
      'uid': uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      created: pulumi.decodeInput(map['created'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      modified: pulumi.decodeInput(map['modified'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      uid: pulumi.decodeInput(map['uid'], pulumi.decodeString),
    );
  }
}
