// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Git source settings for a deployment.
class const DeploymentSettingsGitAuthBasicAuth({
  /// Password for git basic authentication.
  required final pulumi.Input<String> password,

  /// User name for git basic authentication.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'password': password, 'username': username};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
