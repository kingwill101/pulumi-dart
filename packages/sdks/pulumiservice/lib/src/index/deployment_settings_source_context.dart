// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_settings_git_source.dart';

/// Settings related to the source of the deployment.
class const DeploymentSettingsSourceContext({
  /// Git source settings for a deployment.
  final pulumi.Input<DeploymentSettingsGitSource?>? git,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'git':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentSettingsGitSource,
            Map<String, dynamic>
          >(git, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      git: pulumi.decodeOptionalObjectInput(
        map['git'],
        DeploymentSettingsGitSource.fromMap,
      ),
    );
  }
}
