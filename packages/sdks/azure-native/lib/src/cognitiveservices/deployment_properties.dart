// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_capacity_settings.dart';
import 'deployment_model.dart';
import 'deployment_scale_settings.dart';

/// Properties of Cognitive Services account deployment.
class const DeploymentProperties({
  /// Internal use only.
  final pulumi.Input<DeploymentCapacitySettings?>? capacitySettings,

  /// The current capacity.
  final pulumi.Input<int?>? currentCapacity,

  /// Properties of Cognitive Services account deployment model.
  final pulumi.Input<DeploymentModel?>? model,

  /// The name of parent deployment.
  final pulumi.Input<String?>? parentDeploymentName,

  /// The name of RAI policy.
  final pulumi.Input<String?>? raiPolicyName,

  /// Properties of Cognitive Services account deployment model. (Deprecated, please use Deployment.sku instead.)
  final pulumi.Input<DeploymentScaleSettings?>? scaleSettings,

  /// Specifies the deployment name that should serve requests when the request would have otherwise been throttled due to reaching current deployment throughput limit.
  final pulumi.Input<String?>? spilloverDeploymentName,

  /// Deployment model version upgrade option.
  final pulumi.Input<dynamic>? versionUpgradeOption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacitySettings':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentCapacitySettings,
            Map<String, dynamic>
          >(capacitySettings, (value) => value.toMap()),
      'currentCapacity': ?currentCapacity,
      'model':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentModel,
            Map<String, dynamic>
          >(model, (value) => value.toMap()),
      'parentDeploymentName': ?parentDeploymentName,
      'raiPolicyName': ?raiPolicyName,
      'scaleSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentScaleSettings,
            Map<String, dynamic>
          >(scaleSettings, (value) => value.toMap()),
      'spilloverDeploymentName': ?spilloverDeploymentName,
      'versionUpgradeOption': ?versionUpgradeOption,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacitySettings: pulumi.decodeOptionalObjectInput(
        map['capacitySettings'],
        DeploymentCapacitySettings.fromMap,
      ),
      currentCapacity: pulumi.decodeOptionalInput(
        map['currentCapacity'],
        pulumi.decodeInt,
      ),
      model: pulumi.decodeOptionalObjectInput(
        map['model'],
        DeploymentModel.fromMap,
      ),
      parentDeploymentName: pulumi.decodeOptionalInput(
        map['parentDeploymentName'],
        pulumi.decodeString,
      ),
      raiPolicyName: pulumi.decodeOptionalInput(
        map['raiPolicyName'],
        pulumi.decodeString,
      ),
      scaleSettings: pulumi.decodeOptionalObjectInput(
        map['scaleSettings'],
        DeploymentScaleSettings.fromMap,
      ),
      spilloverDeploymentName: pulumi.decodeOptionalInput(
        map['spilloverDeploymentName'],
        pulumi.decodeString,
      ),
      versionUpgradeOption: pulumi.decodeOptionalInput(
        map['versionUpgradeOption'],
        (value) => value,
      ),
    );
  }
}
