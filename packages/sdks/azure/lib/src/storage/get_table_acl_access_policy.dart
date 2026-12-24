// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTableAclAccessPolicy({
  required final pulumi.Input<String> expiry,
  required final pulumi.Input<String> permissions,
  required final pulumi.Input<String> start,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expiry': expiry,
      'permissions': permissions,
      'start': start,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expiry: pulumi.decodeInput(map['expiry'], pulumi.decodeString),
      permissions: pulumi.decodeInput(map['permissions'], pulumi.decodeString),
      start: pulumi.decodeInput(map['start'], pulumi.decodeString),
    );
  }
}
