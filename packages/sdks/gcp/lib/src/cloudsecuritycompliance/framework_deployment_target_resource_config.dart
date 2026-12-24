// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'framework_deployment_target_resource_config_target_resource_creation_config.dart';

class const FrameworkDeploymentTargetResourceConfig({
  /// CRM node in format organizations/{organization}, folders/{folder},
  /// or projects/{project}
  final pulumi.Input<String?>? existingTargetResource,

  /// TargetResourceCreationConfig contains the config to create a new resource to
  /// be used as the targetResource of a deployment.
  /// Structure is documented below.
  final pulumi.Input<
    FrameworkDeploymentTargetResourceConfigTargetResourceCreationConfig?
  >?
  targetResourceCreationConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'existingTargetResource': ?existingTargetResource,
      'targetResourceCreationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FrameworkDeploymentTargetResourceConfigTargetResourceCreationConfig,
            Map<String, dynamic>
          >(targetResourceCreationConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      existingTargetResource: pulumi.decodeOptionalInput(
        map['existingTargetResource'],
        pulumi.decodeString,
      ),
      targetResourceCreationConfig: pulumi.decodeOptionalObjectInput(
        map['targetResourceCreationConfig'],
        FrameworkDeploymentTargetResourceConfigTargetResourceCreationConfig
            .fromMap,
      ),
    );
  }
}
