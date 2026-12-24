// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Knowledge graph configuration for agent
class const KnowledgeGraphConfigurationResponse({
  /// The identity used to access the knowledge graph
  final pulumi.Input<String?>? identity,

  /// The list of resources managed by agent
  final pulumi.Input<List<String>?>? managedResources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity': ?identity,
      'managedResources': ?managedResources,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalInput(
        map['identity'],
        pulumi.decodeString,
      ),
      managedResources: pulumi.decodeOptionalInput(
        map['managedResources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
