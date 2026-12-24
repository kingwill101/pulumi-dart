// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'git_hub_action_code_configuration.dart';
import 'git_hub_action_container_configuration.dart';

/// The GitHub action configuration.
class const GitHubActionConfiguration({
  /// GitHub Action code configuration.
  final pulumi.Input<GitHubActionCodeConfiguration?>? codeConfiguration,

  /// GitHub Action container configuration.
  final pulumi.Input<GitHubActionContainerConfiguration?>?
  containerConfiguration,

  /// Workflow option to determine whether the workflow file should be generated and written to the repository.
  final pulumi.Input<bool?>? generateWorkflowFile,

  /// This will help determine the workflow configuration to select.
  final pulumi.Input<bool?>? isLinux,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'codeConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            GitHubActionCodeConfiguration,
            Map<String, dynamic>
          >(codeConfiguration, (value) => value.toMap()),
      'containerConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            GitHubActionContainerConfiguration,
            Map<String, dynamic>
          >(containerConfiguration, (value) => value.toMap()),
      'generateWorkflowFile': ?generateWorkflowFile,
      'isLinux': ?isLinux,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      codeConfiguration: pulumi.decodeOptionalObjectInput(
        map['codeConfiguration'],
        GitHubActionCodeConfiguration.fromMap,
      ),
      containerConfiguration: pulumi.decodeOptionalObjectInput(
        map['containerConfiguration'],
        GitHubActionContainerConfiguration.fromMap,
      ),
      generateWorkflowFile: pulumi.decodeOptionalInput(
        map['generateWorkflowFile'],
        pulumi.decodeBool,
      ),
      isLinux: pulumi.decodeOptionalInput(map['isLinux'], pulumi.decodeBool),
    );
  }
}
