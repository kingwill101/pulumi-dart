// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UserPasswordPolicyStatus({
  /// If true, user does not have login privileges.
  final pulumi.Input<bool?>? locked,

  /// Password expiration duration with one week grace period.
  final pulumi.Input<String?>? passwordExpirationTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'locked': ?locked,
      'passwordExpirationTime': ?passwordExpirationTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locked: pulumi.decodeOptionalInput(map['locked'], pulumi.decodeBool),
      passwordExpirationTime: pulumi.decodeOptionalInput(
        map['passwordExpirationTime'],
        pulumi.decodeString,
      ),
    );
  }
}
