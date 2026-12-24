// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_knowledge_base_knowledge_base_configuration.dart';
import 'agent_knowledge_base_storage_configuration.dart';
import 'agent_knowledge_base_timeouts.dart';

/// Input properties used for looking up and filtering AgentKnowledgeBase resources.
class const AgentKnowledgeBaseState({
  /// ARN of the knowledge base.
  final pulumi.Input<String?>? arn,

  /// Time at which the knowledge base was created.
  final pulumi.Input<String?>? createdAt,

  /// Description of the knowledge base.
  final pulumi.Input<String?>? description,

  /// List of failure reasons reported when the knowledge base is in a failed state.
  final pulumi.Input<List<String>?>? failureReasons,

  /// Details about the embeddings configuration of the knowledge base. See `knowledgeBaseConfiguration` Block for details.
  final pulumi.Input<AgentKnowledgeBaseKnowledgeBaseConfiguration?>?
  knowledgeBaseConfiguration,

  /// Name of the knowledge base.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the IAM role with permissions to invoke API operations on the knowledge base.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? roleArn,

  /// Details about the storage configuration of the knowledge base. See `storageConfiguration` Block for details.
  final pulumi.Input<AgentKnowledgeBaseStorageConfiguration?>?
  storageConfiguration,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<AgentKnowledgeBaseTimeouts?>? timeouts,

  /// Time at which the knowledge base was last updated.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'createdAt': ?createdAt,
      'description': ?description,
      'failureReasons': ?failureReasons,
      'knowledgeBaseConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentKnowledgeBaseKnowledgeBaseConfiguration,
            Map<String, dynamic>
          >(knowledgeBaseConfiguration, (value) => value.toMap()),
      'name': ?name,
      'region': ?region,
      'roleArn': ?roleArn,
      'storageConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentKnowledgeBaseStorageConfiguration,
            Map<String, dynamic>
          >(storageConfiguration, (value) => value.toMap()),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AgentKnowledgeBaseTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      failureReasons: pulumi.decodeOptionalInput(
        map['failureReasons'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      knowledgeBaseConfiguration: pulumi.decodeOptionalObjectInput(
        map['knowledgeBaseConfiguration'],
        AgentKnowledgeBaseKnowledgeBaseConfiguration.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      storageConfiguration: pulumi.decodeOptionalObjectInput(
        map['storageConfiguration'],
        AgentKnowledgeBaseStorageConfiguration.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AgentKnowledgeBaseTimeouts.fromMap,
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
