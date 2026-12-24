// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_agent_guardrail_configuration.dart';
import 'agent_agent_memory_configuration.dart';
import 'agent_agent_prompt_override_configuration.dart';
import 'agent_agent_timeouts.dart';

/// {@template pulumi_bedrock_agent_agent_agent_agent_args_doc}
/// The set of arguments for AgentAgent.
/// {@endtemplate}
/// {@macro pulumi_bedrock_agent_agent_agent_agent_args_doc}
class const AgentAgentArgs({
  /// Agents collaboration role. Valid values: `SUPERVISOR`, `SUPERVISOR_ROUTER`, `DISABLED`.
  final pulumi.Input<String?>? agentCollaboration,

  /// Name of the agent.
  required final pulumi.Input<String> agentName,

  /// ARN of the IAM role with permissions to invoke API operations on the agent.
  required final pulumi.Input<String> agentResourceRoleArn,

  /// ARN of the AWS KMS key that encrypts the agent.
  final pulumi.Input<String?>? customerEncryptionKeyArn,

  /// Description of the agent.
  final pulumi.Input<String?>? description,

  /// Foundation model used for orchestration by the agent.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> foundationModel,

  /// Details about the guardrail associated with the agent. See `guardrailConfiguration` Block for details.
  final pulumi.Input<List<AgentAgentGuardrailConfiguration>?>?
  guardrailConfigurations,

  /// Number of seconds for which Amazon Bedrock keeps information about a user's conversation with the agent. A user interaction remains active for the amount of time specified. If no conversation occurs during this time, the session expires and Amazon Bedrock deletes any data provided before the timeout.
  final pulumi.Input<int?>? idleSessionTtlInSeconds,

  /// Instructions that tell the agent what it should do and how it should interact with users. If `prepareAgent` is `true` this argument is required. The valid range is 40 - 20000 characters.
  final pulumi.Input<String?>? instruction,

  /// Configurations for the agent's ability to retain the conversational context. See `memoryConfiguration` Block for details.
  final pulumi.Input<List<AgentAgentMemoryConfiguration>?>?
  memoryConfigurations,

  /// Whether to prepare the agent after creation or modification. Defaults to `true`.
  final pulumi.Input<bool?>? prepareAgent,

  /// Configurations to override prompt templates in different parts of an agent sequence. For more information, see [Advanced prompts](https://docs.aws.amazon.com/bedrock/latest/userguide/advanced-prompts.html). See `promptOverrideConfiguration` Block for details.
  final pulumi.Input<List<AgentAgentPromptOverrideConfiguration>?>?
  promptOverrideConfigurations,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Whether to skip the in-use check when deleting the agent. Defaults to `false`.
  final pulumi.Input<bool?>? skipResourceInUseCheck,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<AgentAgentTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentCollaboration': ?agentCollaboration,
      'agentName': agentName,
      'agentResourceRoleArn': agentResourceRoleArn,
      'customerEncryptionKeyArn': ?customerEncryptionKeyArn,
      'description': ?description,
      'foundationModel': foundationModel,
      'guardrailConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentAgentGuardrailConfiguration>,
            List<Map<String, dynamic>>
          >(
            guardrailConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  AgentAgentGuardrailConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'idleSessionTtlInSeconds': ?idleSessionTtlInSeconds,
      'instruction': ?instruction,
      'memoryConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentAgentMemoryConfiguration>,
            List<Map<String, dynamic>>
          >(
            memoryConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  AgentAgentMemoryConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'prepareAgent': ?prepareAgent,
      'promptOverrideConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentAgentPromptOverrideConfiguration>,
            List<Map<String, dynamic>>
          >(
            promptOverrideConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  AgentAgentPromptOverrideConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'skipResourceInUseCheck': ?skipResourceInUseCheck,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AgentAgentTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentCollaboration: pulumi.decodeOptionalInput(
        map['agentCollaboration'],
        pulumi.decodeString,
      ),
      agentName: pulumi.decodeInput(map['agentName'], pulumi.decodeString),
      agentResourceRoleArn: pulumi.decodeInput(
        map['agentResourceRoleArn'],
        pulumi.decodeString,
      ),
      customerEncryptionKeyArn: pulumi.decodeOptionalInput(
        map['customerEncryptionKeyArn'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      foundationModel: pulumi.decodeInput(
        map['foundationModel'],
        pulumi.decodeString,
      ),
      guardrailConfigurations: pulumi.decodeOptionalInput(
        map['guardrailConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentAgentGuardrailConfiguration.fromMap,
        ),
      ),
      idleSessionTtlInSeconds: pulumi.decodeOptionalInput(
        map['idleSessionTtlInSeconds'],
        pulumi.decodeInt,
      ),
      instruction: pulumi.decodeOptionalInput(
        map['instruction'],
        pulumi.decodeString,
      ),
      memoryConfigurations: pulumi.decodeOptionalInput(
        map['memoryConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentAgentMemoryConfiguration.fromMap,
        ),
      ),
      prepareAgent: pulumi.decodeOptionalInput(
        map['prepareAgent'],
        pulumi.decodeBool,
      ),
      promptOverrideConfigurations: pulumi.decodeOptionalInput(
        map['promptOverrideConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentAgentPromptOverrideConfiguration.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      skipResourceInUseCheck: pulumi.decodeOptionalInput(
        map['skipResourceInUseCheck'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AgentAgentTimeouts.fromMap,
      ),
    );
  }
}
