// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UserAuthenticationMode({
  final pulumi.Input<int?>? passwordCount,

  /// Set of passwords used for authentication if `type` is set to `password`. You can create up to two passwords for each user.
  final pulumi.Input<List<String>?>? passwords,

  /// Type of authentication. Valid values are `password` or `iam`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'passwordCount': ?passwordCount,
      'passwords': ?passwords,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      passwordCount: pulumi.decodeOptionalInput(
        map['passwordCount'],
        pulumi.decodeInt,
      ),
      passwords: pulumi.decodeOptionalInput(
        map['passwords'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
