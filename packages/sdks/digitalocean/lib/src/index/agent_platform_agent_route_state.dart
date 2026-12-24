// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AgentPlatformAgentRoute resources.
class const AgentPlatformAgentRouteState({
  /// The UUID of the child agent.
  final pulumi.Input<String?>? childAgentUuid,

  /// if-case condition for the route.
  final pulumi.Input<String?>? ifCase,

  /// The UUID of the parent agent.
  final pulumi.Input<String?>? parentAgentUuid,
  final pulumi.Input<bool?>? rollback,

  /// A name for the route.
  final pulumi.Input<String?>? routeName,

  /// The UUID of the linkage
  final pulumi.Input<String?>? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'childAgentUuid': ?childAgentUuid,
      'ifCase': ?ifCase,
      'parentAgentUuid': ?parentAgentUuid,
      'rollback': ?rollback,
      'routeName': ?routeName,
      'uuid': ?uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      childAgentUuid: pulumi.decodeOptionalInput(
        map['childAgentUuid'],
        pulumi.decodeString,
      ),
      ifCase: pulumi.decodeOptionalInput(map['ifCase'], pulumi.decodeString),
      parentAgentUuid: pulumi.decodeOptionalInput(
        map['parentAgentUuid'],
        pulumi.decodeString,
      ),
      rollback: pulumi.decodeOptionalInput(map['rollback'], pulumi.decodeBool),
      routeName: pulumi.decodeOptionalInput(
        map['routeName'],
        pulumi.decodeString,
      ),
      uuid: pulumi.decodeOptionalInput(map['uuid'], pulumi.decodeString),
    );
  }
}
