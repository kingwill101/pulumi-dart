// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_agent_runtime_agent_runtime_artifact_code_configuration.dart';
import 'agentcore_agent_runtime_agent_runtime_artifact_container_configuration.dart';

class const AgentcoreAgentRuntimeAgentRuntimeArtifact({
  /// Code configuration block for the agent runtime artifact, including the source code location and execution settings. Exactly one of `codeConfiguration` or `containerConfiguration` must be specified. See `codeConfiguration` below.
  final pulumi.Input<
    AgentcoreAgentRuntimeAgentRuntimeArtifactCodeConfiguration?
  >?
  codeConfiguration,

  /// Container configuration block for the agent artifact. Exactly one of `codeConfiguration` or `containerConfiguration` must be specified. See `containerConfiguration` below.
  final pulumi.Input<
    AgentcoreAgentRuntimeAgentRuntimeArtifactContainerConfiguration?
  >?
  containerConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'codeConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreAgentRuntimeAgentRuntimeArtifactCodeConfiguration,
            Map<String, dynamic>
          >(codeConfiguration, (value) => value.toMap()),
      'containerConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreAgentRuntimeAgentRuntimeArtifactContainerConfiguration,
            Map<String, dynamic>
          >(containerConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      codeConfiguration: pulumi.decodeOptionalObjectInput(
        map['codeConfiguration'],
        AgentcoreAgentRuntimeAgentRuntimeArtifactCodeConfiguration.fromMap,
      ),
      containerConfiguration: pulumi.decodeOptionalObjectInput(
        map['containerConfiguration'],
        AgentcoreAgentRuntimeAgentRuntimeArtifactContainerConfiguration.fromMap,
      ),
    );
  }
}
