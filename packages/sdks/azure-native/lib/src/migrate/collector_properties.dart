// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'collector_agent_properties.dart';

class const CollectorProperties({
  final pulumi.Input<CollectorAgentProperties?>? agentProperties,

  /// The ARM id of the discovery service site.
  final pulumi.Input<String?>? discoverySiteId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentProperties':
          ?pulumi.Input.mapOptionalInputValue<
            CollectorAgentProperties,
            Map<String, dynamic>
          >(agentProperties, (value) => value.toMap()),
      'discoverySiteId': ?discoverySiteId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentProperties: pulumi.decodeOptionalObjectInput(
        map['agentProperties'],
        CollectorAgentProperties.fromMap,
      ),
      discoverySiteId: pulumi.decodeOptionalInput(
        map['discoverySiteId'],
        pulumi.decodeString,
      ),
    );
  }
}
