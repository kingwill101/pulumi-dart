// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_remote_a2a_agent_a2a_config.dart';

class const AgentRemoteA2aAgent({
  /// The A2A connection configuration.
  required final pulumi.Input<AgentRemoteA2aAgentA2aConfig> a2aConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'a2aConfig':
          pulumi.Input.mapInputValue<
            AgentRemoteA2aAgentA2aConfig,
            Map<String, dynamic>
          >(a2aConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      a2aConfig: pulumi.decodeObjectInput(
        map['a2aConfig'],
        AgentRemoteA2aAgentA2aConfig.fromMap,
      ),
    );
  }
}
