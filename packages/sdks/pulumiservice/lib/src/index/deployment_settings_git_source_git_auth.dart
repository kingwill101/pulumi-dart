// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_settings_git_auth_basic_auth.dart';
import 'deployment_settings_git_auth_sshauth.dart';

/// Git source settings for a deployment.
class const DeploymentSettingsGitSourceGitAuth({
  /// Basic auth for git authentication. Only one of `personalAccessToken`, `sshAuth`, or `basicAuth` must be defined.
  final pulumi.Input<DeploymentSettingsGitAuthBasicAuth?>? basicAuth,

  /// SSH auth for git authentication. Only one of `personalAccessToken`, `sshAuth`, or `basicAuth` must be defined.
  final pulumi.Input<DeploymentSettingsGitAuthSSHAuth?>? sshAuth,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basicAuth':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentSettingsGitAuthBasicAuth,
            Map<String, dynamic>
          >(basicAuth, (value) => value.toMap()),
      'sshAuth':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentSettingsGitAuthSSHAuth,
            Map<String, dynamic>
          >(sshAuth, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basicAuth: pulumi.decodeOptionalObjectInput(
        map['basicAuth'],
        DeploymentSettingsGitAuthBasicAuth.fromMap,
      ),
      sshAuth: pulumi.decodeOptionalObjectInput(
        map['sshAuth'],
        DeploymentSettingsGitAuthSSHAuth.fromMap,
      ),
    );
  }
}
