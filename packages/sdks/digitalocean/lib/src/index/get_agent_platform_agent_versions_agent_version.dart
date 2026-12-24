// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_platform_agent_versions_agent_version_attached_child_agent.dart';
import 'get_agent_platform_agent_versions_agent_version_attached_function.dart';
import 'get_agent_platform_agent_versions_agent_version_attached_guardrail.dart';
import 'get_agent_platform_agent_versions_agent_version_attached_knowledge_base.dart';

class const GetAgentPlatformAgentVersionsAgentVersion({
  /// ID of the Agent to retrieve versions for
  required final pulumi.Input<String> agentUuid,

  /// List of child agents attached to this version
  required final pulumi.Input<
    List<GetAgentPlatformAgentVersionsAgentVersionAttachedChildAgent>
  >
  attachedChildAgents,

  /// List of functions attached to this version
  required final pulumi.Input<
    List<GetAgentPlatformAgentVersionsAgentVersionAttachedFunction>
  >
  attachedFunctions,

  /// List of guardrails attached to this version
  required final pulumi.Input<
    List<GetAgentPlatformAgentVersionsAgentVersionAttachedGuardrail>
  >
  attachedGuardrails,

  /// List of Knowledge Bases agent versions
  required final pulumi.Input<
    List<GetAgentPlatformAgentVersionsAgentVersionAttachedKnowledgeBase>
  >
  attachedKnowledgeBases,

  /// Indicates if the version can be rolled back
  required final pulumi.Input<bool> canRollback,

  /// Timestamp when the Agent Version was created
  required final pulumi.Input<String> createdAt,

  /// Email of the user who created this version
  required final pulumi.Input<String> createdByEmail,

  /// Indicates if this version is currently applied configuration
  required final pulumi.Input<bool> currentlyApplied,

  /// Description of the Agent Version
  required final pulumi.Input<String> description,

  /// Id of the Agent Version
  required final pulumi.Input<String> id,

  /// Instruction for the Agent Version
  required final pulumi.Input<String> instruction,

  /// K value for the Agent Version
  required final pulumi.Input<int> k,

  /// Maximum tokens allowed for the Agent
  required final pulumi.Input<int> maxTokens,

  /// Name of model associated to the agent version
  required final pulumi.Input<String> modelName,

  /// Name of the Agent
  required final pulumi.Input<String> name,

  /// Indicates if the should provide in-response citations
  required final pulumi.Input<bool> provideCitations,

  /// Retrieval method used.
  /// - RETRIEVAL_METHOD_UNKNOWN: The retrieval method is unknown
  /// - RETRIEVAL_METHOD_REWRITE: The retrieval method is rewrite
  /// - RETRIEVAL_METHOD_STEP_BACK: The retrieval method is step back
  /// - RETRIEVAL_METHOD_SUB_QUERIES: The retrieval method is sub queries
  /// - RETRIEVAL_METHOD_NONE: The retrieval method is none.
  required final pulumi.Input<String> retrievalMethod,

  /// List of Tags
  required final pulumi.Input<List<String>> tags,

  /// Temperature setting for the Agent Version
  required final pulumi.Input<double> temperature,

  /// Top P sampling parameter for the Agent Version
  required final pulumi.Input<double> topP,

  /// Trigger action for the Agent Version
  required final pulumi.Input<String> triggerAction,

  /// Hash of the Agent Version
  required final pulumi.Input<String> versionHash,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentUuid': agentUuid,
      'attachedChildAgents':
          pulumi.Input.mapInputValue<
            List<GetAgentPlatformAgentVersionsAgentVersionAttachedChildAgent>,
            List<Map<String, dynamic>>
          >(
            attachedChildAgents,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentVersionsAgentVersionAttachedChildAgent,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'attachedFunctions':
          pulumi.Input.mapInputValue<
            List<GetAgentPlatformAgentVersionsAgentVersionAttachedFunction>,
            List<Map<String, dynamic>>
          >(
            attachedFunctions,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentVersionsAgentVersionAttachedFunction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'attachedGuardrails':
          pulumi.Input.mapInputValue<
            List<GetAgentPlatformAgentVersionsAgentVersionAttachedGuardrail>,
            List<Map<String, dynamic>>
          >(
            attachedGuardrails,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentVersionsAgentVersionAttachedGuardrail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'attachedKnowledgeBases':
          pulumi.Input.mapInputValue<
            List<
              GetAgentPlatformAgentVersionsAgentVersionAttachedKnowledgeBase
            >,
            List<Map<String, dynamic>>
          >(
            attachedKnowledgeBases,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentVersionsAgentVersionAttachedKnowledgeBase,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'canRollback': canRollback,
      'createdAt': createdAt,
      'createdByEmail': createdByEmail,
      'currentlyApplied': currentlyApplied,
      'description': description,
      'id': id,
      'instruction': instruction,
      'k': k,
      'maxTokens': maxTokens,
      'modelName': modelName,
      'name': name,
      'provideCitations': provideCitations,
      'retrievalMethod': retrievalMethod,
      'tags': tags,
      'temperature': temperature,
      'topP': topP,
      'triggerAction': triggerAction,
      'versionHash': versionHash,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentUuid: pulumi.decodeInput(map['agentUuid'], pulumi.decodeString),
      attachedChildAgents: pulumi.decodeInput(
        map['attachedChildAgents'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentVersionsAgentVersionAttachedChildAgent.fromMap,
        ),
      ),
      attachedFunctions: pulumi.decodeInput(
        map['attachedFunctions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentVersionsAgentVersionAttachedFunction.fromMap,
        ),
      ),
      attachedGuardrails: pulumi.decodeInput(
        map['attachedGuardrails'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentVersionsAgentVersionAttachedGuardrail.fromMap,
        ),
      ),
      attachedKnowledgeBases: pulumi.decodeInput(
        map['attachedKnowledgeBases'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentVersionsAgentVersionAttachedKnowledgeBase
              .fromMap,
        ),
      ),
      canRollback: pulumi.decodeInput(map['canRollback'], pulumi.decodeBool),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      createdByEmail: pulumi.decodeInput(
        map['createdByEmail'],
        pulumi.decodeString,
      ),
      currentlyApplied: pulumi.decodeInput(
        map['currentlyApplied'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      instruction: pulumi.decodeInput(map['instruction'], pulumi.decodeString),
      k: pulumi.decodeInput(map['k'], pulumi.decodeInt),
      maxTokens: pulumi.decodeInput(map['maxTokens'], pulumi.decodeInt),
      modelName: pulumi.decodeInput(map['modelName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      provideCitations: pulumi.decodeInput(
        map['provideCitations'],
        pulumi.decodeBool,
      ),
      retrievalMethod: pulumi.decodeInput(
        map['retrievalMethod'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      temperature: pulumi.decodeInput(map['temperature'], pulumi.decodeNumber),
      topP: pulumi.decodeInput(map['topP'], pulumi.decodeNumber),
      triggerAction: pulumi.decodeInput(
        map['triggerAction'],
        pulumi.decodeString,
      ),
      versionHash: pulumi.decodeInput(map['versionHash'], pulumi.decodeString),
    );
  }
}
