// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rolling_update_deployment_patch_apps_v1beta1.dart';

/// DeploymentStrategy describes how to replace existing pods with new ones.
class const DeploymentStrategyPatchAppsV1beta1({
  /// Rolling update config params. Present only if DeploymentStrategyType = RollingUpdate.
  final pulumi.Input<RollingUpdateDeploymentPatchAppsV1beta1?>? rollingUpdate,

  /// Type of deployment. Can be "Recreate" or "RollingUpdate". Default is RollingUpdate.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rollingUpdate':
          ?pulumi.Input.mapOptionalInputValue<
            RollingUpdateDeploymentPatchAppsV1beta1,
            Map<String, dynamic>
          >(rollingUpdate, (value) => value.toMap()),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rollingUpdate: pulumi.decodeOptionalObjectInput(
        map['rollingUpdate'],
        RollingUpdateDeploymentPatchAppsV1beta1.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
