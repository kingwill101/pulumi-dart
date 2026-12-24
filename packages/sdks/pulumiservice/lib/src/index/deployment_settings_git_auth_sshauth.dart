// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Git source settings for a deployment.
class const DeploymentSettingsGitAuthSSHAuth({
  /// Optional password for SSH authentication.
  final pulumi.Input<String?>? password,

  /// SSH private key.
  required final pulumi.Input<String> sshPrivateKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'password': ?password,
      'sshPrivateKey': sshPrivateKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      sshPrivateKey: pulumi.decodeInput(
        map['sshPrivateKey'],
        pulumi.decodeString,
      ),
    );
  }
}
