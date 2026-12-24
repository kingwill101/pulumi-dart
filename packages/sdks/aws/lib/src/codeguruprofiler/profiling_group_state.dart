// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'profiling_group_agent_orchestration_config.dart';

/// Input properties used for looking up and filtering ProfilingGroup resources.
class const ProfilingGroupState({
  /// Specifies whether profiling is enabled or disabled for the created profiling. See Agent Orchestration Config for more details.
  final pulumi.Input<ProfilingGroupAgentOrchestrationConfig?>?
  agentOrchestrationConfig,

  /// ARN of the profiling group.
  final pulumi.Input<String?>? arn,

  /// Compute platform of the profiling group.
  final pulumi.Input<String?>? computePlatform,

  /// Name of the profiling group.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentOrchestrationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ProfilingGroupAgentOrchestrationConfig,
            Map<String, dynamic>
          >(agentOrchestrationConfig, (value) => value.toMap()),
      'arn': ?arn,
      'computePlatform': ?computePlatform,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentOrchestrationConfig: pulumi.decodeOptionalObjectInput(
        map['agentOrchestrationConfig'],
        ProfilingGroupAgentOrchestrationConfig.fromMap,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      computePlatform: pulumi.decodeOptionalInput(
        map['computePlatform'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
