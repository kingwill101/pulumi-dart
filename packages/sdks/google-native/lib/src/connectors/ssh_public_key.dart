// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secret.dart';

/// Parameters to support Ssh public key Authentication.
class const SshPublicKey({
  /// Format of SSH Client cert.
  final pulumi.Input<String?>? certType,

  /// SSH Client Cert. It should contain both public and private key.
  final pulumi.Input<Secret?>? sshClientCert,

  /// Password (passphrase) for ssh client certificate if it has one.
  final pulumi.Input<Secret?>? sshClientCertPass,

  /// The user account used to authenticate.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certType': ?certType,
      'sshClientCert':
          ?pulumi.Input.mapOptionalInputValue<Secret, Map<String, dynamic>>(
            sshClientCert,
            (value) => value.toMap(),
          ),
      'sshClientCertPass':
          ?pulumi.Input.mapOptionalInputValue<Secret, Map<String, dynamic>>(
            sshClientCertPass,
            (value) => value.toMap(),
          ),
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certType: pulumi.decodeOptionalInput(
        map['certType'],
        pulumi.decodeString,
      ),
      sshClientCert: pulumi.decodeOptionalObjectInput(
        map['sshClientCert'],
        Secret.fromMap,
      ),
      sshClientCertPass: pulumi.decodeOptionalObjectInput(
        map['sshClientCertPass'],
        Secret.fromMap,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
