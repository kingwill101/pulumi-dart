// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_harness_authorizer_configuration.dart';
import 'agentcore_harness_environment.dart';
import 'agentcore_harness_environment_artifact.dart';
import 'agentcore_harness_memory.dart';
import 'agentcore_harness_model.dart';
import 'agentcore_harness_skill.dart';
import 'agentcore_harness_system_prompt.dart';
import 'agentcore_harness_timeouts.dart';
import 'agentcore_harness_tool.dart';
import 'agentcore_harness_truncation.dart';

/// {@template pulumi_bedrock_agentcore_harness_agentcore_harness_args_doc}
/// The set of arguments for AgentcoreHarness.
/// {@endtemplate}
/// {@macro pulumi_bedrock_agentcore_harness_agentcore_harness_args_doc}
class const AgentcoreHarnessArgs({
  /// List of tool names allowed for the harness. Use `["*"]` to allow all tools.
  final pulumi.Input<List<String>?>? allowedTools,

  /// Authorization configuration for authenticating requests. See `authorizerConfiguration` Block below.
  final pulumi.Input<AgentcoreHarnessAuthorizerConfiguration?>?
  authorizerConfiguration,

  /// Environment artifact configuration. See `environmentArtifact` Block below.
  final pulumi.Input<AgentcoreHarnessEnvironmentArtifact?>? environmentArtifact,

  /// Map of environment variables. Set to an empty map (`{}`) to remove all environment variables.
  final pulumi.Input<Map<String, String>?>? environmentVariables,

  /// Compute environment configuration. See `environment` Block below. If not specified, configured values can be found in `environmentActual`. Clearing this value will leave the environment configuration as is, but Terraform will not track changes.
  final pulumi.Input<List<AgentcoreHarnessEnvironment>?>? environments,

  /// ARN of the IAM role that the harness assumes to access AWS services.
  required final pulumi.Input<String> executionRoleArn,

  /// Name of the harness. Must be 1-40 characters, start with a letter, and contain only alphanumeric characters and underscores.
  required final pulumi.Input<String> harnessName,

  /// Maximum number of iterations the agent loop can perform.
  final pulumi.Input<int?>? maxIterations,

  /// Maximum total number of output tokens the agent can generate across all model calls within a single invocation.
  final pulumi.Input<int?>? maxTokens,

  /// Memory configuration. See `memory` Block below. If not specified, configured values can be found in `memoryActual`. Clearing this value will reset the memory configuration to default values.
  final pulumi.Input<AgentcoreHarnessMemory?>? memory,

  /// Model configuration for the harness. See `model` Block below.
  required final pulumi.Input<AgentcoreHarnessModel> model,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Skill configurations. See `skill` Block below.
  final pulumi.Input<List<AgentcoreHarnessSkill>?>? skills,

  /// System prompt blocks for the harness. See `systemPrompt` Block below.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<List<AgentcoreHarnessSystemPrompt>> systemPrompts,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Timeout in seconds for the harness execution.
  final pulumi.Input<int?>? timeoutSeconds,
  final pulumi.Input<AgentcoreHarnessTimeouts?>? timeouts,

  /// Tool configurations. See `tool` Block below.
  final pulumi.Input<List<AgentcoreHarnessTool>?>? tools,

  /// Truncation configuration for conversation history. See `truncation` Block below.
  final pulumi.Input<List<AgentcoreHarnessTruncation>?>? truncations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedTools': ?allowedTools,
      'authorizerConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreHarnessAuthorizerConfiguration,
            Map<String, dynamic>
          >(authorizerConfiguration, (value) => value.toMap()),
      'environmentArtifact':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreHarnessEnvironmentArtifact,
            Map<String, dynamic>
          >(environmentArtifact, (value) => value.toMap()),
      'environmentVariables': ?environmentVariables,
      'environments':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentcoreHarnessEnvironment>,
            List<Map<String, dynamic>>
          >(
            environments,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreHarnessEnvironment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'executionRoleArn': executionRoleArn,
      'harnessName': harnessName,
      'maxIterations': ?maxIterations,
      'maxTokens': ?maxTokens,
      'memory':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreHarnessMemory,
            Map<String, dynamic>
          >(memory, (value) => value.toMap()),
      'model':
          pulumi.Input.mapInputValue<
            AgentcoreHarnessModel,
            Map<String, dynamic>
          >(model, (value) => value.toMap()),
      'region': ?region,
      'skills':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentcoreHarnessSkill>,
            List<Map<String, dynamic>>
          >(
            skills,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreHarnessSkill,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'systemPrompts':
          pulumi.Input.mapInputValue<
            List<AgentcoreHarnessSystemPrompt>,
            List<Map<String, dynamic>>
          >(
            systemPrompts,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreHarnessSystemPrompt,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'timeoutSeconds': ?timeoutSeconds,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreHarnessTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'tools':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentcoreHarnessTool>,
            List<Map<String, dynamic>>
          >(
            tools,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreHarnessTool,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'truncations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentcoreHarnessTruncation>,
            List<Map<String, dynamic>>
          >(
            truncations,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreHarnessTruncation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedTools: pulumi.decodeOptionalInput(
        map['allowedTools'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      authorizerConfiguration: pulumi.decodeOptionalObjectInput(
        map['authorizerConfiguration'],
        AgentcoreHarnessAuthorizerConfiguration.fromMap,
      ),
      environmentArtifact: pulumi.decodeOptionalObjectInput(
        map['environmentArtifact'],
        AgentcoreHarnessEnvironmentArtifact.fromMap,
      ),
      environmentVariables: pulumi.decodeOptionalInput(
        map['environmentVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      environments: pulumi.decodeOptionalInput(
        map['environments'],
        (value) =>
            pulumi.decodeObjectList(value, AgentcoreHarnessEnvironment.fromMap),
      ),
      executionRoleArn: pulumi.decodeInput(
        map['executionRoleArn'],
        pulumi.decodeString,
      ),
      harnessName: pulumi.decodeInput(map['harnessName'], pulumi.decodeString),
      maxIterations: pulumi.decodeOptionalInput(
        map['maxIterations'],
        pulumi.decodeInt,
      ),
      maxTokens: pulumi.decodeOptionalInput(map['maxTokens'], pulumi.decodeInt),
      memory: pulumi.decodeOptionalObjectInput(
        map['memory'],
        AgentcoreHarnessMemory.fromMap,
      ),
      model: pulumi.decodeObjectInput(
        map['model'],
        AgentcoreHarnessModel.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      skills: pulumi.decodeOptionalInput(
        map['skills'],
        (value) =>
            pulumi.decodeObjectList(value, AgentcoreHarnessSkill.fromMap),
      ),
      systemPrompts: pulumi.decodeInput(
        map['systemPrompts'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreHarnessSystemPrompt.fromMap,
        ),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeoutSeconds: pulumi.decodeOptionalInput(
        map['timeoutSeconds'],
        pulumi.decodeInt,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AgentcoreHarnessTimeouts.fromMap,
      ),
      tools: pulumi.decodeOptionalInput(
        map['tools'],
        (value) => pulumi.decodeObjectList(value, AgentcoreHarnessTool.fromMap),
      ),
      truncations: pulumi.decodeOptionalInput(
        map['truncations'],
        (value) =>
            pulumi.decodeObjectList(value, AgentcoreHarnessTruncation.fromMap),
      ),
    );
  }
}
