// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bandwidth_limit_response.dart';

/// Result data returned by getAgentPool.
class const GetAgentPoolResult({
  /// Specifies the bandwidth limit details. If this field is unspecified, the default value is set as 'No Limit'.
  final BandwidthLimitResponse? bandwidthLimit,

  /// Specifies the client-specified AgentPool description.
  final String? displayName,

  /// Specifies a unique string that identifies the agent pool. Format: `projects/{project_id}/agentPools/{agent_pool_id}`
  final String? name,

  /// Specifies the state of the AgentPool.
  final String? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bandwidthLimit': ?bandwidthLimit?.toMap(),
      'displayName': ?displayName,
      'name': ?name,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bandwidthLimit: pulumi.decodeNullableObject(
        map['bandwidthLimit'],
        BandwidthLimitResponse.fromMap,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
    );
  }
}
