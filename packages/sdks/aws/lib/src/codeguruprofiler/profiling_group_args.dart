// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'profiling_group_agent_orchestration_config.dart';

/// {@template pulumi_codeguruprofiler_profiling_group_profiling_group_args_doc}
/// The set of arguments for ProfilingGroup.
/// {@endtemplate}
/// {@macro pulumi_codeguruprofiler_profiling_group_profiling_group_args_doc}
class const ProfilingGroupArgs({
  /// Specifies whether profiling is enabled or disabled for the created profiling. See Agent Orchestration Config for more details.
  required final pulumi.Input<ProfilingGroupAgentOrchestrationConfig>
  agentOrchestrationConfig,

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
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentOrchestrationConfig':
          pulumi.Input.mapInputValue<
            ProfilingGroupAgentOrchestrationConfig,
            Map<String, dynamic>
          >(agentOrchestrationConfig, (value) => value.toMap()),
      'computePlatform': ?computePlatform,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentOrchestrationConfig: pulumi.decodeObjectInput(
        map['agentOrchestrationConfig'],
        ProfilingGroupAgentOrchestrationConfig.fromMap,
      ),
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
    );
  }
}
