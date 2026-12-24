// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UserAuthenticationMode({
  final pulumi.Input<int?>? passwordCount,

  /// Specifies the passwords to use for authentication if `type` is set to `password`.
  final pulumi.Input<List<String>?>? passwords,

  /// Specifies the authentication type. Possible options are: `password`, `no-password-required` or `iam`.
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
