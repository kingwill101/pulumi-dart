// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Type modeling a reference to a version of an agent definition.
class const VersionedAgentReferenceResponse({
  /// Gets the agent's unique identifier within the organization (subscription).
  final pulumi.Input<String?>? agentId,

  /// Gets the agent's name (unique within the project/app).
  final pulumi.Input<String?>? agentName,

  /// Gets the agent's version (unique for each agent lineage).
  final pulumi.Input<String?>? agentVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentId': ?agentId,
      'agentName': ?agentName,
      'agentVersion': ?agentVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentId: pulumi.decodeOptionalInput(map['agentId'], pulumi.decodeString),
      agentName: pulumi.decodeOptionalInput(
        map['agentName'],
        pulumi.decodeString,
      ),
      agentVersion: pulumi.decodeOptionalInput(
        map['agentVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
