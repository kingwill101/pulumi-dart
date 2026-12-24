// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'incident_service_connection_response.dart';

/// An Incident receiver.
class const IncidentReceiverResponse({
  /// The incident service connection
  required final pulumi.Input<IncidentServiceConnectionResponse> connection,

  /// The incident management service type
  required final pulumi.Input<String> incidentManagementService,

  /// Field mappings for the incident service
  required final pulumi.Input<Map<String, String>> mappings,

  /// The name of the Incident receiver. Names must be unique across all receivers within an action group.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connection':
          pulumi.Input.mapInputValue<
            IncidentServiceConnectionResponse,
            Map<String, dynamic>
          >(connection, (value) => value.toMap()),
      'incidentManagementService': incidentManagementService,
      'mappings': mappings,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connection: pulumi.decodeObjectInput(
        map['connection'],
        IncidentServiceConnectionResponse.fromMap,
      ),
      incidentManagementService: pulumi.decodeInput(
        map['incidentManagementService'],
        pulumi.decodeString,
      ),
      mappings: pulumi.decodeInput(
        map['mappings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
