// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAgentPlatformAgentVersionsAgentVersionAttachedChildAgent({
  /// Name of the child agent
  required final pulumi.Input<String> agentName,

  /// Child agent unique identifier
  required final pulumi.Input<String> childAgentUuid,

  /// If case
  required final pulumi.Input<String> ifCase,

  /// Child agent is deleted
  required final pulumi.Input<bool> isDeleted,

  /// Route name
  required final pulumi.Input<String> routeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentName': agentName,
      'childAgentUuid': childAgentUuid,
      'ifCase': ifCase,
      'isDeleted': isDeleted,
      'routeName': routeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentName: pulumi.decodeInput(map['agentName'], pulumi.decodeString),
      childAgentUuid: pulumi.decodeInput(
        map['childAgentUuid'],
        pulumi.decodeString,
      ),
      ifCase: pulumi.decodeInput(map['ifCase'], pulumi.decodeString),
      isDeleted: pulumi.decodeInput(map['isDeleted'], pulumi.decodeBool),
      routeName: pulumi.decodeInput(map['routeName'], pulumi.decodeString),
    );
  }
}
