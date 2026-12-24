// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Admin credentials for virtual machine
class const VirtualMachineSshCredentialsResponse({
  /// Password of admin account
  final pulumi.Input<String?>? password,

  /// Private key data
  final pulumi.Input<String?>? privateKeyData,

  /// Public key data
  final pulumi.Input<String?>? publicKeyData,

  /// Username of admin account
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'password': ?password,
      'privateKeyData': ?privateKeyData,
      'publicKeyData': ?publicKeyData,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      privateKeyData: pulumi.decodeOptionalInput(
        map['privateKeyData'],
        pulumi.decodeString,
      ),
      publicKeyData: pulumi.decodeOptionalInput(
        map['publicKeyData'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
