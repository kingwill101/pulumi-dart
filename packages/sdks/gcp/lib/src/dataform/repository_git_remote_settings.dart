// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'repository_git_remote_settings_ssh_authentication_config.dart';

class const RepositoryGitRemoteSettings({
  /// The name of the Secret Manager secret version to use as an authentication token for Git operations. This secret is for assigning with HTTPS only(for SSH use `sshAuthenticationConfig`). Must be in the format projects/*/secrets/*/versions/*.
  final pulumi.Input<String?>? authenticationTokenSecretVersion,

  /// The Git remote's default branch name.
  required final pulumi.Input<String> defaultBranch,

  /// The name of the Developer Connect GitRepositoryLink to use for machine credentials. Must be in the format projects/*/locations/*/connections/*/gitRepositoryLinks/*.
  final pulumi.Input<String?>? gitRepositoryLink,

  /// Authentication fields for remote uris using SSH protocol.
  /// Structure is documented below.
  final pulumi.Input<RepositoryGitRemoteSettingsSshAuthenticationConfig?>?
  sshAuthenticationConfig,

  /// (Output)
  /// Indicates the status of the Git access token. https://cloud.google.com/dataform/reference/rest/v1/projects.locations.repositories#TokenStatus
  final pulumi.Input<String?>? tokenStatus,

  /// The Git remote's URL.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationTokenSecretVersion': ?authenticationTokenSecretVersion,
      'defaultBranch': defaultBranch,
      'gitRepositoryLink': ?gitRepositoryLink,
      'sshAuthenticationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryGitRemoteSettingsSshAuthenticationConfig,
            Map<String, dynamic>
          >(sshAuthenticationConfig, (value) => value.toMap()),
      'tokenStatus': ?tokenStatus,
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
      gitRepositoryLink: pulumi.decodeOptionalInput(
        map['gitRepositoryLink'],
        pulumi.decodeString,
      ),
      sshAuthenticationConfig: pulumi.decodeOptionalObjectInput(
        map['sshAuthenticationConfig'],
        RepositoryGitRemoteSettingsSshAuthenticationConfig.fromMap,
      ),
      tokenStatus: pulumi.decodeOptionalInput(
        map['tokenStatus'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
