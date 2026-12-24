// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_platform_agent_template_knowledge_base.dart';
import 'agent_platform_agent_template_model.dart';

class const AgentPlatformAgentTemplate({
  /// Created At timestamp for the Knowledge Base
  final pulumi.Input<String?>? createdAt,

  /// Description of the Agent Template
  final pulumi.Input<String?>? description,

  /// Instruction for the Agent
  final pulumi.Input<String?>? instruction,

  /// K value for the Agent Template
  final pulumi.Input<int?>? k,

  /// List of Knowledge Bases
  final pulumi.Input<List<AgentPlatformAgentTemplateKnowledgeBase>?>?
  knowledgeBases,

  /// Maximum tokens allowed
  final pulumi.Input<int?>? maxTokens,

  /// Model of the Agent Template
  final pulumi.Input<List<AgentPlatformAgentTemplateModel>?>? models,

  /// Name of the Agent Template
  final pulumi.Input<String?>? name,

  /// Agent temperature setting
  final pulumi.Input<double?>? temperature,

  /// Top P sampling parameter
  final pulumi.Input<double?>? topP,

  /// Updated At timestamp for the Agent Template
  final pulumi.Input<String?>? updatedAt,

  /// uuid of the Agent Template
  final pulumi.Input<String?>? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'description': ?description,
      'instruction': ?instruction,
      'k': ?k,
      'knowledgeBases':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPlatformAgentTemplateKnowledgeBase>,
            List<Map<String, dynamic>>
          >(
            knowledgeBases,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPlatformAgentTemplateKnowledgeBase,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maxTokens': ?maxTokens,
      'models':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPlatformAgentTemplateModel>,
            List<Map<String, dynamic>>
          >(
            models,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPlatformAgentTemplateModel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'temperature': ?temperature,
      'topP': ?topP,
      'updatedAt': ?updatedAt,
      'uuid': ?uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      instruction: pulumi.decodeOptionalInput(
        map['instruction'],
        pulumi.decodeString,
      ),
      k: pulumi.decodeOptionalInput(map['k'], pulumi.decodeInt),
      knowledgeBases: pulumi.decodeOptionalInput(
        map['knowledgeBases'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentTemplateKnowledgeBase.fromMap,
        ),
      ),
      maxTokens: pulumi.decodeOptionalInput(map['maxTokens'], pulumi.decodeInt),
      models: pulumi.decodeOptionalInput(
        map['models'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformAgentTemplateModel.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      temperature: pulumi.decodeOptionalInput(
        map['temperature'],
        pulumi.decodeNumber,
      ),
      topP: pulumi.decodeOptionalInput(map['topP'], pulumi.decodeNumber),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      uuid: pulumi.decodeOptionalInput(map['uuid'], pulumi.decodeString),
    );
  }
}
