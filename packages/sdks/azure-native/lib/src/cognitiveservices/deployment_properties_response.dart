// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'call_rate_limit_response.dart';
import 'deployment_capacity_settings_response.dart';
import 'deployment_model_response.dart';
import 'deployment_scale_settings_response.dart';
import 'throttling_rule_response.dart';

/// Properties of Cognitive Services account deployment.
class const DeploymentPropertiesResponse({
  /// The call rate limit Cognitive Services account.
  required final pulumi.Input<CallRateLimitResponse> callRateLimit,

  /// The capabilities.
  required final pulumi.Input<Map<String, String>> capabilities,

  /// Internal use only.
  final pulumi.Input<DeploymentCapacitySettingsResponse?>? capacitySettings,

  /// The current capacity.
  final pulumi.Input<int?>? currentCapacity,

  /// If the dynamic throttling is enabled.
  required final pulumi.Input<bool> dynamicThrottlingEnabled,

  /// Properties of Cognitive Services account deployment model.
  final pulumi.Input<DeploymentModelResponse?>? model,

  /// The name of parent deployment.
  final pulumi.Input<String?>? parentDeploymentName,

  /// Gets the status of the resource at the time the operation was called.
  required final pulumi.Input<String> provisioningState,

  /// The name of RAI policy.
  final pulumi.Input<String?>? raiPolicyName,
  required final pulumi.Input<List<ThrottlingRuleResponse>> rateLimits,

  /// Properties of Cognitive Services account deployment model. (Deprecated, please use Deployment.sku instead.)
  final pulumi.Input<DeploymentScaleSettingsResponse?>? scaleSettings,

  /// Specifies the deployment name that should serve requests when the request would have otherwise been throttled due to reaching current deployment throughput limit.
  final pulumi.Input<String?>? spilloverDeploymentName,

  /// Deployment model version upgrade option.
  final pulumi.Input<String?>? versionUpgradeOption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'callRateLimit':
          pulumi.Input.mapInputValue<
            CallRateLimitResponse,
            Map<String, dynamic>
          >(callRateLimit, (value) => value.toMap()),
      'capabilities': capabilities,
      'capacitySettings':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentCapacitySettingsResponse,
            Map<String, dynamic>
          >(capacitySettings, (value) => value.toMap()),
      'currentCapacity': ?currentCapacity,
      'dynamicThrottlingEnabled': dynamicThrottlingEnabled,
      'model':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentModelResponse,
            Map<String, dynamic>
          >(model, (value) => value.toMap()),
      'parentDeploymentName': ?parentDeploymentName,
      'provisioningState': provisioningState,
      'raiPolicyName': ?raiPolicyName,
      'rateLimits':
          pulumi.Input.mapInputValue<
            List<ThrottlingRuleResponse>,
            List<Map<String, dynamic>>
          >(
            rateLimits,
            (value) =>
                pulumi.Input.encodeList<
                  ThrottlingRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scaleSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentScaleSettingsResponse,
            Map<String, dynamic>
          >(scaleSettings, (value) => value.toMap()),
      'spilloverDeploymentName': ?spilloverDeploymentName,
      'versionUpgradeOption': ?versionUpgradeOption,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      callRateLimit: pulumi.decodeObjectInput(
        map['callRateLimit'],
        CallRateLimitResponse.fromMap,
      ),
      capabilities: pulumi.decodeInput(
        map['capabilities'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      capacitySettings: pulumi.decodeOptionalObjectInput(
        map['capacitySettings'],
        DeploymentCapacitySettingsResponse.fromMap,
      ),
      currentCapacity: pulumi.decodeOptionalInput(
        map['currentCapacity'],
        pulumi.decodeInt,
      ),
      dynamicThrottlingEnabled: pulumi.decodeInput(
        map['dynamicThrottlingEnabled'],
        pulumi.decodeBool,
      ),
      model: pulumi.decodeOptionalObjectInput(
        map['model'],
        DeploymentModelResponse.fromMap,
      ),
      parentDeploymentName: pulumi.decodeOptionalInput(
        map['parentDeploymentName'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      raiPolicyName: pulumi.decodeOptionalInput(
        map['raiPolicyName'],
        pulumi.decodeString,
      ),
      rateLimits: pulumi.decodeInput(
        map['rateLimits'],
        (value) =>
            pulumi.decodeObjectList(value, ThrottlingRuleResponse.fromMap),
      ),
      scaleSettings: pulumi.decodeOptionalObjectInput(
        map['scaleSettings'],
        DeploymentScaleSettingsResponse.fromMap,
      ),
      spilloverDeploymentName: pulumi.decodeOptionalInput(
        map['spilloverDeploymentName'],
        pulumi.decodeString,
      ),
      versionUpgradeOption: pulumi.decodeOptionalInput(
        map['versionUpgradeOption'],
        pulumi.decodeString,
      ),
    );
  }
}
