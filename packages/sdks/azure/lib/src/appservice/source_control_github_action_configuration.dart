// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'source_control_github_action_configuration_code_configuration.dart';
import 'source_control_github_action_configuration_container_configuration.dart';

class const SourceControlGithubActionConfiguration({
  /// A `codeConfiguration` block as defined above. Changing this forces a new resource to be created.
  final pulumi.Input<SourceControlGithubActionConfigurationCodeConfiguration?>?
  codeConfiguration,

  /// A `containerConfiguration` block as defined above.
  final pulumi.Input<
    SourceControlGithubActionConfigurationContainerConfiguration?
  >?
  containerConfiguration,

  /// Whether to generate the GitHub work flow file. Defaults to `true`. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? generateWorkflowFile,

  /// Denotes this action uses a Linux base image.
  final pulumi.Input<bool?>? linuxAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'codeConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            SourceControlGithubActionConfigurationCodeConfiguration,
            Map<String, dynamic>
          >(codeConfiguration, (value) => value.toMap()),
      'containerConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            SourceControlGithubActionConfigurationContainerConfiguration,
            Map<String, dynamic>
          >(containerConfiguration, (value) => value.toMap()),
      'generateWorkflowFile': ?generateWorkflowFile,
      'linuxAction': ?linuxAction,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      codeConfiguration: pulumi.decodeOptionalObjectInput(
        map['codeConfiguration'],
        SourceControlGithubActionConfigurationCodeConfiguration.fromMap,
      ),
      containerConfiguration: pulumi.decodeOptionalObjectInput(
        map['containerConfiguration'],
        SourceControlGithubActionConfigurationContainerConfiguration.fromMap,
      ),
      generateWorkflowFile: pulumi.decodeOptionalInput(
        map['generateWorkflowFile'],
        pulumi.decodeBool,
      ),
      linuxAction: pulumi.decodeOptionalInput(
        map['linuxAction'],
        pulumi.decodeBool,
      ),
    );
  }
}
