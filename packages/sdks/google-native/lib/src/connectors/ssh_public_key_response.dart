// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secret_response.dart';

/// Parameters to support Ssh public key Authentication.
class const SshPublicKeyResponse({
  /// Format of SSH Client cert.
  required final pulumi.Input<String> certType,

  /// SSH Client Cert. It should contain both public and private key.
  required final pulumi.Input<SecretResponse> sshClientCert,

  /// Password (passphrase) for ssh client certificate if it has one.
  required final pulumi.Input<SecretResponse> sshClientCertPass,

  /// The user account used to authenticate.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certType': certType,
      'sshClientCert':
          pulumi.Input.mapInputValue<SecretResponse, Map<String, dynamic>>(
            sshClientCert,
            (value) => value.toMap(),
          ),
      'sshClientCertPass':
          pulumi.Input.mapInputValue<SecretResponse, Map<String, dynamic>>(
            sshClientCertPass,
            (value) => value.toMap(),
          ),
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certType: pulumi.decodeInput(map['certType'], pulumi.decodeString),
      sshClientCert: pulumi.decodeObjectInput(
        map['sshClientCert'],
        SecretResponse.fromMap,
      ),
      sshClientCertPass: pulumi.decodeObjectInput(
        map['sshClientCertPass'],
        SecretResponse.fromMap,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
