// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_reasoning_engine_spec_deployment_spec_agent_gateway_config.dart';
import 'ai_reasoning_engine_spec_deployment_spec_env.dart';
import 'ai_reasoning_engine_spec_deployment_spec_keep_alive_probe.dart';
import 'ai_reasoning_engine_spec_deployment_spec_psc_interface_config.dart';
import 'ai_reasoning_engine_spec_deployment_spec_secret_env.dart';

class const AiReasoningEngineSpecDeploymentSpec({
  /// Optional. Agent Gateway configuration for a Reasoning Engine deployment.
  /// Structure is documented below.
  final pulumi.Input<AiReasoningEngineSpecDeploymentSpecAgentGatewayConfig?>?
  agentGatewayConfig,

  /// (Optional, Beta)
  /// Optional. The agent server mode specifies what features are used when deploy the agent to agent engine.
  /// Possible values:
  /// * `STABLE`: Stable agent server mode.
  /// * `EXPERIMENTAL`: Experimental agent server mode.
  /// Possible values are: `STABLE`, `EXPERIMENTAL`.
  final pulumi.Input<String?>? agentServerMode,

  /// Optional. Concurrency for each container and agent server.
  /// Recommended value: 2 * cpu + 1. Defaults to 9.
  final pulumi.Input<int?>? containerConcurrency,

  /// (Optional, Beta)
  /// Optional. Whether to enable dedicated ingress endpoint for the deployment. If true, the deployment will be accessible via a dedicated endpoint. This is required to enable GKE V2 runtime.
  final pulumi.Input<bool?>? dedicatedIngressEndpointEnabled,

  /// Optional. Environment variables to be set with the Reasoning
  /// Engine deployment.
  /// Structure is documented below.
  final pulumi.Input<List<AiReasoningEngineSpecDeploymentSpecEnv>?>? envs,

  /// (Optional, Beta)
  /// Optional. Specifies the configuration for keep-alive probe.
  /// Structure is documented below.
  final pulumi.Input<AiReasoningEngineSpecDeploymentSpecKeepAliveProbe?>?
  keepAliveProbe,

  /// Optional. The maximum number of application instances that can be
  /// launched to handle increased traffic. Defaults to 100.
  /// Range: [1, 1000]. If VPC-SC or PSC-I is enabled, the acceptable
  /// range is [1, 100].
  final pulumi.Input<int?>? maxInstances,

  /// Optional. The minimum number of application instances that will be
  /// kept running at all times. Defaults to 1. Range: [0, 10].
  final pulumi.Input<int?>? minInstances,

  /// Optional. Configuration for PSC-Interface.
  /// Structure is documented below.
  final pulumi.Input<AiReasoningEngineSpecDeploymentSpecPscInterfaceConfig?>?
  pscInterfaceConfig,

  /// Optional. Resource limits for each container.
  /// Only 'cpu' and 'memory' keys are supported.
  /// Defaults to {"cpu": "4", "memory": "4Gi"}.
  /// The only supported values for CPU are '1', '2', '4', '6' and '8'.
  /// For more information, go to
  /// https://cloud.google.com/run/docs/configuring/cpu.
  /// The only supported values for memory are '1Gi', '2Gi', ... '32 Gi'.
  /// For more information, go to
  /// https://cloud.google.com/run/docs/configuring/memory-limits.
  final pulumi.Input<Map<String, String>?>? resourceLimits,

  /// Optional. Environment variables where the value is a secret in
  /// Cloud Secret Manager. To use this feature, add 'Secret Manager
  /// Secret Accessor' role (roles/secretmanager.secretAccessor) to AI
  /// Platform Reasoning Engine service Agent.
  /// Structure is documented below.
  final pulumi.Input<List<AiReasoningEngineSpecDeploymentSpecSecretEnv>?>?
  secretEnvs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentGatewayConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AiReasoningEngineSpecDeploymentSpecAgentGatewayConfig,
            Map<String, dynamic>
          >(agentGatewayConfig, (value) => value.toMap()),
      'agentServerMode': ?agentServerMode,
      'containerConcurrency': ?containerConcurrency,
      'dedicatedIngressEndpointEnabled': ?dedicatedIngressEndpointEnabled,
      'envs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiReasoningEngineSpecDeploymentSpecEnv>,
            List<Map<String, dynamic>>
          >(
            envs,
            (value) =>
                pulumi.Input.encodeList<
                  AiReasoningEngineSpecDeploymentSpecEnv,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'keepAliveProbe':
          ?pulumi.Input.mapOptionalInputValue<
            AiReasoningEngineSpecDeploymentSpecKeepAliveProbe,
            Map<String, dynamic>
          >(keepAliveProbe, (value) => value.toMap()),
      'maxInstances': ?maxInstances,
      'minInstances': ?minInstances,
      'pscInterfaceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AiReasoningEngineSpecDeploymentSpecPscInterfaceConfig,
            Map<String, dynamic>
          >(pscInterfaceConfig, (value) => value.toMap()),
      'resourceLimits': ?resourceLimits,
      'secretEnvs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiReasoningEngineSpecDeploymentSpecSecretEnv>,
            List<Map<String, dynamic>>
          >(
            secretEnvs,
            (value) =>
                pulumi.Input.encodeList<
                  AiReasoningEngineSpecDeploymentSpecSecretEnv,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentGatewayConfig: pulumi.decodeOptionalObjectInput(
        map['agentGatewayConfig'],
        AiReasoningEngineSpecDeploymentSpecAgentGatewayConfig.fromMap,
      ),
      agentServerMode: pulumi.decodeOptionalInput(
        map['agentServerMode'],
        pulumi.decodeString,
      ),
      containerConcurrency: pulumi.decodeOptionalInput(
        map['containerConcurrency'],
        pulumi.decodeInt,
      ),
      dedicatedIngressEndpointEnabled: pulumi.decodeOptionalInput(
        map['dedicatedIngressEndpointEnabled'],
        pulumi.decodeBool,
      ),
      envs: pulumi.decodeOptionalInput(
        map['envs'],
        (value) => pulumi.decodeObjectList(
          value,
          AiReasoningEngineSpecDeploymentSpecEnv.fromMap,
        ),
      ),
      keepAliveProbe: pulumi.decodeOptionalObjectInput(
        map['keepAliveProbe'],
        AiReasoningEngineSpecDeploymentSpecKeepAliveProbe.fromMap,
      ),
      maxInstances: pulumi.decodeOptionalInput(
        map['maxInstances'],
        pulumi.decodeInt,
      ),
      minInstances: pulumi.decodeOptionalInput(
        map['minInstances'],
        pulumi.decodeInt,
      ),
      pscInterfaceConfig: pulumi.decodeOptionalObjectInput(
        map['pscInterfaceConfig'],
        AiReasoningEngineSpecDeploymentSpecPscInterfaceConfig.fromMap,
      ),
      resourceLimits: pulumi.decodeOptionalInput(
        map['resourceLimits'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      secretEnvs: pulumi.decodeOptionalInput(
        map['secretEnvs'],
        (value) => pulumi.decodeObjectList(
          value,
          AiReasoningEngineSpecDeploymentSpecSecretEnv.fromMap,
        ),
      ),
    );
  }
}
