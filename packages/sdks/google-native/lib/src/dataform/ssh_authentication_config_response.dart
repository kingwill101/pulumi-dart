// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configures fields for performing SSH authentication.
class const SshAuthenticationConfigResponse({
  /// Content of a public SSH key to verify an identity of a remote Git host.
  required final pulumi.Input<String> hostPublicKey,

  /// The name of the Secret Manager secret version to use as a ssh private key for Git operations. Must be in the format `projects/*/secrets/*/versions/*`.
  required final pulumi.Input<String> userPrivateKeySecretVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostPublicKey': hostPublicKey,
      'userPrivateKeySecretVersion': userPrivateKeySecretVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostPublicKey: pulumi.decodeInput(
        map['hostPublicKey'],
        pulumi.decodeString,
      ),
      userPrivateKeySecretVersion: pulumi.decodeInput(
        map['userPrivateKeySecretVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
