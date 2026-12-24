// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_auth_config_ssh_public_key_ssh_client_cert.dart';
import 'connection_auth_config_ssh_public_key_ssh_client_cert_pass.dart';

class const ConnectionAuthConfigSshPublicKey({
  /// Format of SSH Client cert.
  final pulumi.Input<String?>? certType,

  /// SSH Client Cert. It should contain both public and private key.
  /// Structure is documented below.
  final pulumi.Input<ConnectionAuthConfigSshPublicKeySshClientCert?>?
  sshClientCert,

  /// Password (passphrase) for ssh client certificate if it has one.
  /// Structure is documented below.
  final pulumi.Input<ConnectionAuthConfigSshPublicKeySshClientCertPass?>?
  sshClientCertPass,

  /// The user account used to authenticate.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certType': ?certType,
      'sshClientCert':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionAuthConfigSshPublicKeySshClientCert,
            Map<String, dynamic>
          >(sshClientCert, (value) => value.toMap()),
      'sshClientCertPass':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionAuthConfigSshPublicKeySshClientCertPass,
            Map<String, dynamic>
          >(sshClientCertPass, (value) => value.toMap()),
      'username': username,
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
        ConnectionAuthConfigSshPublicKeySshClientCert.fromMap,
      ),
      sshClientCertPass: pulumi.decodeOptionalObjectInput(
        map['sshClientCertPass'],
        ConnectionAuthConfigSshPublicKeySshClientCertPass.fromMap,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
