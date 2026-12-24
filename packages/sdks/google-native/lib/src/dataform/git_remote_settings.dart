// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ssh_authentication_config.dart';

/// Controls Git remote configuration for a repository.
class const GitRemoteSettings({
  /// Optional. The name of the Secret Manager secret version to use as an authentication token for Git operations. Must be in the format `projects/*/secrets/*/versions/*`.
  final pulumi.Input<String?>? authenticationTokenSecretVersion,

  /// The Git remote's default branch name.
  required final pulumi.Input<String> defaultBranch,

  /// Optional. Authentication fields for remote uris using SSH protocol.
  final pulumi.Input<SshAuthenticationConfig?>? sshAuthenticationConfig,

  /// The Git remote's URL.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationTokenSecretVersion': ?authenticationTokenSecretVersion,
      'defaultBranch': defaultBranch,
      'sshAuthenticationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SshAuthenticationConfig,
            Map<String, dynamic>
          >(sshAuthenticationConfig, (value) => value.toMap()),
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationTokenSecretVersion: pulumi.decodeOptionalInput(
        map['authenticationTokenSecretVersion'],
        pulumi.decodeString,
      ),
      defaultBranch: pulumi.decodeInput(
        map['defaultBranch'],
        pulumi.decodeString,
      ),
      sshAuthenticationConfig: pulumi.decodeOptionalObjectInput(
        map['sshAuthenticationConfig'],
        SshAuthenticationConfig.fromMap,
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
