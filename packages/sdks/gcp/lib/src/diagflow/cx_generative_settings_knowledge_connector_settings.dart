// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CxGenerativeSettingsKnowledgeConnectorSettings({
  /// Name of the virtual agent. Used for LLM prompt. Can be left empty.
  final pulumi.Input<String?>? agent,

  /// Identity of the agent, e.g. "virtual agent", "AI assistant".
  final pulumi.Input<String?>? agentIdentity,

  /// Agent scope, e.g. "Example company website", "internal Example company website for employees", "manual of car owner".
  final pulumi.Input<String?>? agentScope,

  /// Name of the company, organization or other entity that the agent represents. Used for knowledge connector LLM prompt and for knowledge search.
  final pulumi.Input<String?>? business,

  /// Company description, used for LLM prompt, e.g. "a family company selling freshly roasted coffee beans".``
  final pulumi.Input<String?>? businessDescription,

  /// Whether to disable fallback to Data Store search results (in case the LLM couldn't pick a proper answer). Per default the feature is enabled.
  final pulumi.Input<bool?>? disableDataStoreFallback,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agent': ?agent,
      'agentIdentity': ?agentIdentity,
      'agentScope': ?agentScope,
      'business': ?business,
      'businessDescription': ?businessDescription,
      'disableDataStoreFallback': ?disableDataStoreFallback,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agent: pulumi.decodeOptionalInput(map['agent'], pulumi.decodeString),
      agentIdentity: pulumi.decodeOptionalInput(
        map['agentIdentity'],
        pulumi.decodeString,
      ),
      agentScope: pulumi.decodeOptionalInput(
        map['agentScope'],
        pulumi.decodeString,
      ),
      business: pulumi.decodeOptionalInput(
        map['business'],
        pulumi.decodeString,
      ),
      businessDescription: pulumi.decodeOptionalInput(
        map['businessDescription'],
        pulumi.decodeString,
      ),
      disableDataStoreFallback: pulumi.decodeOptionalInput(
        map['disableDataStoreFallback'],
        pulumi.decodeBool,
      ),
    );
  }
}
