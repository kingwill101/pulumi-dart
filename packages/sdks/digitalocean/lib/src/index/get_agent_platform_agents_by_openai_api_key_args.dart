// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_agent_platform_agents_by_openai_api_key_get_agent_platform_agents_by_openai_api_key_args_doc}
/// Arguments for getAgentPlatformAgentsByOpenaiApiKey.
/// {@endtemplate}
/// {@macro pulumi_index_get_agent_platform_agents_by_openai_api_key_get_agent_platform_agents_by_openai_api_key_args_doc}
class const GetAgentPlatformAgentsByOpenaiApiKeyArgs({
  required final pulumi.Input<String> uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'uuid': uuid};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(uuid: pulumi.decodeInput(map['uuid'], pulumi.decodeString));
  }
}
