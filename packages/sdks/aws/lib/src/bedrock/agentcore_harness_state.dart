// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_harness_authorizer_configuration.dart';
import 'agentcore_harness_environment.dart';
import 'agentcore_harness_environment_actual.dart';
import 'agentcore_harness_environment_artifact.dart';
import 'agentcore_harness_memory.dart';
import 'agentcore_harness_memory_actual.dart';
import 'agentcore_harness_model.dart';
import 'agentcore_harness_skill.dart';
import 'agentcore_harness_system_prompt.dart';
import 'agentcore_harness_timeouts.dart';
import 'agentcore_harness_tool.dart';
import 'agentcore_harness_truncation.dart';

/// Input properties used for looking up and filtering AgentcoreHarness resources.
class const AgentcoreHarnessState({
  /// List of tool names allowed for the harness. Use `["*"]` to allow all tools.
  final pulumi.Input<List<String>?>? allowedTools,

  /// ARN of the managed memory resource.
  final pulumi.Input<String?>? arn,

  /// Authorization configuration for authenticating requests. See `authorizerConfiguration` Block below.
  final pulumi.Input<AgentcoreHarnessAuthorizerConfiguration?>?
  authorizerConfiguration,

  /// Actual deployed environment configuration. See `environmentActual` Block below.
  final pulumi.Input<List<AgentcoreHarnessEnvironmentActual>?>?
  environmentActuals,

  /// Environment artifact configuration. See `environmentArtifact` Block below.
  final pulumi.Input<AgentcoreHarnessEnvironmentArtifact?>? environmentArtifact,

  /// Map of environment variables. Set to an empty map (`{}`) to remove all environment variables.
  final pulumi.Input<Map<String, String>?>? environmentVariables,

  /// Compute environment configuration. See `environment` Block below. If not specified, configured values can be found in `environmentActual`. Clearing this value will leave the environment configuration as is, but Terraform will not track changes.
  final pulumi.Input<List<AgentcoreHarnessEnvironment>?>? environments,

  /// ARN of the IAM role that the harness assumes to access AWS services.
  final pulumi.Input<String?>? executionRoleArn,

  /// Unique identifier of the Harness.
  final pulumi.Input<String?>? harnessId,

  /// Name of the harness. Must be 1-40 characters, start with a letter, and contain only alphanumeric characters and underscores.
  final pulumi.Input<String?>? harnessName,

  /// Maximum number of iterations the agent loop can perform.
  final pulumi.Input<int?>? maxIterations,

  /// Maximum total number of output tokens the agent can generate across all model calls within a single invocation.
  final pulumi.Input<int?>? maxTokens,

  /// Memory configuration. See `memory` Block below. If not specified, configured values can be found in `memoryActual`. Clearing this value will reset the memory configuration to default values.
  final pulumi.Input<AgentcoreHarnessMemory?>? memory,

  /// Actual deployed memory configuration. See `memoryActual` Block below.
  final pulumi.Input<List<AgentcoreHarnessMemoryActual>?>? memoryActuals,

  /// Model configuration for the harness. See `model` Block below.
  final pulumi.Input<AgentcoreHarnessModel?>? model,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Skill configurations. See `skill` Block below.
  final pulumi.Input<List<AgentcoreHarnessSkill>?>? skills,

  /// System prompt blocks for the harness. See `systemPrompt` Block below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<List<AgentcoreHarnessSystemPrompt>?>? systemPrompts,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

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
      'arn': ?arn,
      'authorizerConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreHarnessAuthorizerConfiguration,
            Map<String, dynamic>
          >(authorizerConfiguration, (value) => value.toMap()),
      'environmentActuals':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentcoreHarnessEnvironmentActual>,
            List<Map<String, dynamic>>
          >(
            environmentActuals,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreHarnessEnvironmentActual,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      'executionRoleArn': ?executionRoleArn,
      'harnessId': ?harnessId,
      'harnessName': ?harnessName,
      'maxIterations': ?maxIterations,
      'maxTokens': ?maxTokens,
      'memory':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreHarnessMemory,
            Map<String, dynamic>
          >(memory, (value) => value.toMap()),
      'memoryActuals':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentcoreHarnessMemoryActual>,
            List<Map<String, dynamic>>
          >(
            memoryActuals,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreHarnessMemoryActual,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'model':
          ?pulumi.Input.mapOptionalInputValue<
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
          ?pulumi.Input.mapOptionalInputValue<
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
      'tagsAll': ?tagsAll,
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
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      authorizerConfiguration: pulumi.decodeOptionalObjectInput(
        map['authorizerConfiguration'],
        AgentcoreHarnessAuthorizerConfiguration.fromMap,
      ),
      environmentActuals: pulumi.decodeOptionalInput(
        map['environmentActuals'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreHarnessEnvironmentActual.fromMap,
        ),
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
      executionRoleArn: pulumi.decodeOptionalInput(
        map['executionRoleArn'],
        pulumi.decodeString,
      ),
      harnessId: pulumi.decodeOptionalInput(
        map['harnessId'],
        pulumi.decodeString,
      ),
      harnessName: pulumi.decodeOptionalInput(
        map['harnessName'],
        pulumi.decodeString,
      ),
      maxIterations: pulumi.decodeOptionalInput(
        map['maxIterations'],
        pulumi.decodeInt,
      ),
      maxTokens: pulumi.decodeOptionalInput(map['maxTokens'], pulumi.decodeInt),
      memory: pulumi.decodeOptionalObjectInput(
        map['memory'],
        AgentcoreHarnessMemory.fromMap,
      ),
      memoryActuals: pulumi.decodeOptionalInput(
        map['memoryActuals'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreHarnessMemoryActual.fromMap,
        ),
      ),
      model: pulumi.decodeOptionalObjectInput(
        map['model'],
        AgentcoreHarnessModel.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      skills: pulumi.decodeOptionalInput(
        map['skills'],
        (value) =>
            pulumi.decodeObjectList(value, AgentcoreHarnessSkill.fromMap),
      ),
      systemPrompts: pulumi.decodeOptionalInput(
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
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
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
