// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'source_control_slot_github_action_configuration_code_configuration.dart';
import 'source_control_slot_github_action_configuration_container_configuration.dart';

class const SourceControlSlotGithubActionConfiguration({
  /// A `codeConfiguration` block as detailed below. Changing this forces a new resource to be created.
  final pulumi.Input<
    SourceControlSlotGithubActionConfigurationCodeConfiguration?
  >?
  codeConfiguration,

  /// A `containerConfiguration` block as detailed below.
  final pulumi.Input<
    SourceControlSlotGithubActionConfigurationContainerConfiguration?
  >?
  containerConfiguration,

  /// Should the service generate the GitHub Action Workflow file. Defaults to `true` Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? generateWorkflowFile,

  /// Denotes this action uses a Linux base image.
  final pulumi.Input<bool?>? linuxAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'codeConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            SourceControlSlotGithubActionConfigurationCodeConfiguration,
            Map<String, dynamic>
          >(codeConfiguration, (value) => value.toMap()),
      'containerConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            SourceControlSlotGithubActionConfigurationContainerConfiguration,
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
        SourceControlSlotGithubActionConfigurationCodeConfiguration.fromMap,
      ),
      containerConfiguration: pulumi.decodeOptionalObjectInput(
        map['containerConfiguration'],
        SourceControlSlotGithubActionConfigurationContainerConfiguration
            .fromMap,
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
