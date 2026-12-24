// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'framework_deployment_target_resource_config_target_resource_creation_config_folder_creation_config.dart';
import 'framework_deployment_target_resource_config_target_resource_creation_config_project_creation_config.dart';

class const FrameworkDeploymentTargetResourceConfigTargetResourceCreationConfig({
  /// FolderCreationConfig contains the config to create a new folder to be used
  /// as the targetResource of a deployment.
  /// Structure is documented below.
  final pulumi.Input<
    FrameworkDeploymentTargetResourceConfigTargetResourceCreationConfigFolderCreationConfig?
  >?
  folderCreationConfig,

  /// ProjectCreationConfig contains the config to create a new project to be used
  /// as the targetResource of a deployment.
  /// Structure is documented below.
  final pulumi.Input<
    FrameworkDeploymentTargetResourceConfigTargetResourceCreationConfigProjectCreationConfig?
  >?
  projectCreationConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'folderCreationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FrameworkDeploymentTargetResourceConfigTargetResourceCreationConfigFolderCreationConfig,
            Map<String, dynamic>
          >(folderCreationConfig, (value) => value.toMap()),
      'projectCreationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FrameworkDeploymentTargetResourceConfigTargetResourceCreationConfigProjectCreationConfig,
            Map<String, dynamic>
          >(projectCreationConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      folderCreationConfig: pulumi.decodeOptionalObjectInput(
        map['folderCreationConfig'],
        FrameworkDeploymentTargetResourceConfigTargetResourceCreationConfigFolderCreationConfig
            .fromMap,
      ),
      projectCreationConfig: pulumi.decodeOptionalObjectInput(
        map['projectCreationConfig'],
        FrameworkDeploymentTargetResourceConfigTargetResourceCreationConfigProjectCreationConfig
            .fromMap,
      ),
    );
  }
}
