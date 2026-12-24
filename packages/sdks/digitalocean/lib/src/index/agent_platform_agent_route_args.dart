// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_agent_platform_agent_route_agent_platform_agent_route_args_doc}
/// The set of arguments for AgentPlatformAgentRoute.
/// {@endtemplate}
/// {@macro pulumi_index_agent_platform_agent_route_agent_platform_agent_route_args_doc}
class const AgentPlatformAgentRouteArgs({
  /// The UUID of the child agent.
  required final pulumi.Input<String> childAgentUuid,

  /// if-case condition for the route.
  final pulumi.Input<String?>? ifCase,

  /// The UUID of the parent agent.
  required final pulumi.Input<String> parentAgentUuid,
  final pulumi.Input<bool?>? rollback,

  /// A name for the route.
  final pulumi.Input<String?>? routeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'childAgentUuid': childAgentUuid,
      'ifCase': ?ifCase,
      'parentAgentUuid': parentAgentUuid,
      'rollback': ?rollback,
      'routeName': ?routeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      childAgentUuid: pulumi.decodeInput(
        map['childAgentUuid'],
        pulumi.decodeString,
      ),
      ifCase: pulumi.decodeOptionalInput(map['ifCase'], pulumi.decodeString),
      parentAgentUuid: pulumi.decodeInput(
        map['parentAgentUuid'],
        pulumi.decodeString,
      ),
      rollback: pulumi.decodeOptionalInput(map['rollback'], pulumi.decodeBool),
      routeName: pulumi.decodeOptionalInput(
        map['routeName'],
        pulumi.decodeString,
      ),
    );
  }
}
