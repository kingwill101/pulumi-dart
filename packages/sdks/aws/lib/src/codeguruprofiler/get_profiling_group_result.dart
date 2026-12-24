// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_profiling_group_agent_orchestration_config.dart';
import 'get_profiling_group_profiling_status.dart';

/// Result data returned by getProfilingGroup.
class const GetProfilingGroupResult({
  /// Profiling Group agent orchestration config
  final List<GetProfilingGroupAgentOrchestrationConfig>?
  agentOrchestrationConfigs,

  /// ARN of the Profiling Group.
  final String? arn,

  /// The compute platform of the profiling group.
  final String? computePlatform,

  /// Timestamp when Profiling Group was created.
  final String? createdAt,
  final String? id,
  final String? name,

  /// The status of the Profiling Group.
  final List<GetProfilingGroupProfilingStatus>? profilingStatuses,
  final String? region,

  /// Mapping of Key-Value tags for the resource.
  final Map<String, String>? tags,

  /// Timestamp when Profiling Group was updated.
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentOrchestrationConfigs': ?switch (agentOrchestrationConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetProfilingGroupAgentOrchestrationConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'arn': ?arn,
      'computePlatform': ?computePlatform,
      'createdAt': ?createdAt,
      'id': ?id,
      'name': ?name,
      'profilingStatuses': ?switch (profilingStatuses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetProfilingGroupProfilingStatus,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
      'tags': ?tags,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentOrchestrationConfigs: pulumi.decodeOptional(
        map['agentOrchestrationConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetProfilingGroupAgentOrchestrationConfig.fromMap,
        ),
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      computePlatform: pulumi.decodeOptional(
        map['computePlatform'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      profilingStatuses: pulumi.decodeOptional(
        map['profilingStatuses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetProfilingGroupProfilingStatus.fromMap,
        ),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
