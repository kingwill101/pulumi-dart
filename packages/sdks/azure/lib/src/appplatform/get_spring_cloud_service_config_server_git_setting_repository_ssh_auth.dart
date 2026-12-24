// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSpringCloudServiceConfigServerGitSettingRepositorySshAuth({
  /// The host key of the Git repository server.
  required final pulumi.Input<String> hostKey,

  /// The host key algorithm.
  required final pulumi.Input<String> hostKeyAlgorithm,

  /// The SSH private key to access the Git repository, needed when the URI starts with `git@` or `ssh://`.
  required final pulumi.Input<String> privateKey,

  /// Indicates whether the Config Server instance will fail to start if the hostKey does not match.
  required final pulumi.Input<bool> strictHostKeyCheckingEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostKey': hostKey,
      'hostKeyAlgorithm': hostKeyAlgorithm,
      'privateKey': privateKey,
      'strictHostKeyCheckingEnabled': strictHostKeyCheckingEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostKey: pulumi.decodeInput(map['hostKey'], pulumi.decodeString),
      hostKeyAlgorithm: pulumi.decodeInput(
        map['hostKeyAlgorithm'],
        pulumi.decodeString,
      ),
      privateKey: pulumi.decodeInput(map['privateKey'], pulumi.decodeString),
      strictHostKeyCheckingEnabled: pulumi.decodeInput(
        map['strictHostKeyCheckingEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
