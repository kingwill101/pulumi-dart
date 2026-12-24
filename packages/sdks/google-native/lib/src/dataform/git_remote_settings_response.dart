// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ssh_authentication_config_response.dart';

/// Controls Git remote configuration for a repository.
class const GitRemoteSettingsResponse({
  /// Optional. The name of the Secret Manager secret version to use as an authentication token for Git operations. Must be in the format `projects/*/secrets/*/versions/*`.
  required final pulumi.Input<String> authenticationTokenSecretVersion,

  /// The Git remote's default branch name.
  required final pulumi.Input<String> defaultBranch,

  /// Optional. Authentication fields for remote uris using SSH protocol.
  required final pulumi.Input<SshAuthenticationConfigResponse>
  sshAuthenticationConfig,

  /// Deprecated: The field does not contain any token status information. Instead use https://cloud.google.com/dataform/reference/rest/v1beta1/projects.locations.repositories/computeAccessTokenStatus
  required final pulumi.Input<String> tokenStatus,

  /// The Git remote's URL.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationTokenSecretVersion': authenticationTokenSecretVersion,
      'defaultBranch': defaultBranch,
      'sshAuthenticationConfig':
          pulumi.Input.mapInputValue<
            SshAuthenticationConfigResponse,
            Map<String, dynamic>
          >(sshAuthenticationConfig, (value) => value.toMap()),
      'tokenStatus': tokenStatus,
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationTokenSecretVersion: pulumi.decodeInput(
        map['authenticationTokenSecretVersion'],
        pulumi.decodeString,
      ),
      defaultBranch: pulumi.decodeInput(
        map['defaultBranch'],
        pulumi.decodeString,
      ),
      sshAuthenticationConfig: pulumi.decodeObjectInput(
        map['sshAuthenticationConfig'],
        SshAuthenticationConfigResponse.fromMap,
      ),
      tokenStatus: pulumi.decodeInput(map['tokenStatus'], pulumi.decodeString),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
