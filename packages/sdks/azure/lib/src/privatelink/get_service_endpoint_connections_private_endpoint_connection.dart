// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceEndpointConnectionsPrivateEndpointConnection({
  /// A message indicating if changes on the service provider require any updates or not.
  required final pulumi.Input<String> actionRequired,

  /// The resource id of the private link service connection between the private link service and the private link endpoint.
  required final pulumi.Input<String> connectionId,

  /// The name of the connection between the private link service and the private link endpoint.
  required final pulumi.Input<String> connectionName,

  /// The request for approval message or the reason for rejection message.
  required final pulumi.Input<String> description,

  /// The resource id of the private link endpoint.
  required final pulumi.Input<String> privateEndpointId,

  /// The name of the private link endpoint.
  required final pulumi.Input<String> privateEndpointName,

  /// Indicates the state of the connection between the private link service and the private link endpoint, possible values are `Pending`, `Approved` or `Rejected`.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionRequired': actionRequired,
      'connectionId': connectionId,
      'connectionName': connectionName,
      'description': description,
      'privateEndpointId': privateEndpointId,
      'privateEndpointName': privateEndpointName,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionRequired: pulumi.decodeInput(
        map['actionRequired'],
        pulumi.decodeString,
      ),
      connectionId: pulumi.decodeInput(
        map['connectionId'],
        pulumi.decodeString,
      ),
      connectionName: pulumi.decodeInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      privateEndpointId: pulumi.decodeInput(
        map['privateEndpointId'],
        pulumi.decodeString,
      ),
      privateEndpointName: pulumi.decodeInput(
        map['privateEndpointName'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
