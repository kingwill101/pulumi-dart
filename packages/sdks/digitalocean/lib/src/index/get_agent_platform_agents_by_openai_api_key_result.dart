// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_platform_agents_by_openai_api_key_agent.dart';

/// Result data returned by getAgentPlatformAgentsByOpenaiApiKey.
class const GetAgentPlatformAgentsByOpenaiApiKeyResult({
  final List<GetAgentPlatformAgentsByOpenaiApiKeyAgent>? agents,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agents': ?switch (agents) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAgentPlatformAgentsByOpenaiApiKeyAgent,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'uuid': ?uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agents: pulumi.decodeOptional(
        map['agents'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsByOpenaiApiKeyAgent.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      uuid: pulumi.decodeOptional(map['uuid'], pulumi.decodeString),
    );
  }
}
