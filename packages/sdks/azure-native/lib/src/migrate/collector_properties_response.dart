// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'collector_agent_properties_response.dart';

class const CollectorPropertiesResponse({
  final pulumi.Input<CollectorAgentPropertiesResponse?>? agentProperties,

  /// Time when this collector was created. Date-Time represented in ISO-8601 format.
  required final pulumi.Input<String> createdTimestamp,

  /// The ARM id of the discovery service site.
  final pulumi.Input<String?>? discoverySiteId,

  /// Time when this collector was updated. Date-Time represented in ISO-8601 format.
  required final pulumi.Input<String> updatedTimestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentProperties':
          ?pulumi.Input.mapOptionalInputValue<
            CollectorAgentPropertiesResponse,
            Map<String, dynamic>
          >(agentProperties, (value) => value.toMap()),
      'createdTimestamp': createdTimestamp,
      'discoverySiteId': ?discoverySiteId,
      'updatedTimestamp': updatedTimestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentProperties: pulumi.decodeOptionalObjectInput(
        map['agentProperties'],
        CollectorAgentPropertiesResponse.fromMap,
      ),
      createdTimestamp: pulumi.decodeInput(
        map['createdTimestamp'],
        pulumi.decodeString,
      ),
      discoverySiteId: pulumi.decodeOptionalInput(
        map['discoverySiteId'],
        pulumi.decodeString,
      ),
      updatedTimestamp: pulumi.decodeInput(
        map['updatedTimestamp'],
        pulumi.decodeString,
      ),
    );
  }
}
