// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_knowledge_base_knowledge_base_configuration.dart';
import 'agent_knowledge_base_storage_configuration.dart';
import 'agent_knowledge_base_timeouts.dart';

/// {@template pulumi_bedrock_agent_knowledge_base_agent_knowledge_base_args_doc}
/// The set of arguments for AgentKnowledgeBase.
/// {@endtemplate}
/// {@macro pulumi_bedrock_agent_knowledge_base_agent_knowledge_base_args_doc}
class const AgentKnowledgeBaseArgs({
  /// Description of the knowledge base.
  final pulumi.Input<String?>? description,

  /// Details about the embeddings configuration of the knowledge base. See `knowledgeBaseConfiguration` Block for details.
  required final pulumi.Input<AgentKnowledgeBaseKnowledgeBaseConfiguration>
  knowledgeBaseConfiguration,

  /// Name of the knowledge base.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the IAM role with permissions to invoke API operations on the knowledge base.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> roleArn,

  /// Details about the storage configuration of the knowledge base. See `storageConfiguration` Block for details.
  final pulumi.Input<AgentKnowledgeBaseStorageConfiguration?>?
  storageConfiguration,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<AgentKnowledgeBaseTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'knowledgeBaseConfiguration':
          pulumi.Input.mapInputValue<
            AgentKnowledgeBaseKnowledgeBaseConfiguration,
            Map<String, dynamic>
          >(knowledgeBaseConfiguration, (value) => value.toMap()),
      'name': ?name,
      'region': ?region,
      'roleArn': roleArn,
      'storageConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentKnowledgeBaseStorageConfiguration,
            Map<String, dynamic>
          >(storageConfiguration, (value) => value.toMap()),
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AgentKnowledgeBaseTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      knowledgeBaseConfiguration: pulumi.decodeObjectInput(
        map['knowledgeBaseConfiguration'],
        AgentKnowledgeBaseKnowledgeBaseConfiguration.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      storageConfiguration: pulumi.decodeOptionalObjectInput(
        map['storageConfiguration'],
        AgentKnowledgeBaseStorageConfiguration.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AgentKnowledgeBaseTimeouts.fromMap,
      ),
    );
  }
}
