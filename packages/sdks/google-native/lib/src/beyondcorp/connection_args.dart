// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_endpoint.dart';
import 'connection_type.dart';
import 'gateway.dart';

/// {@template pulumi_beyondcorp_v1alpha_connection_args_doc}
/// The set of arguments for Connection.
/// {@endtemplate}
/// {@macro pulumi_beyondcorp_v1alpha_connection_args_doc}
class const ConnectionArgs({
  /// Address of the remote application endpoint for the BeyondCorp Connection.
  required final pulumi.Input<ApplicationEndpoint> applicationEndpoint,

  /// Optional. User-settable connection resource ID. * Must start with a letter. * Must contain between 4-63 characters from `/a-z-/`. * Must end with a number or a letter.
  final pulumi.Input<String?>? connectionId,

  /// Optional. List of [google.cloud.beyondcorp.v1main.Connector.name] that are authorised to be associated with this Connection.
  final pulumi.Input<List<String>?>? connectors,

  /// Optional. An arbitrary user-provided name for the connection. Cannot exceed 64 characters.
  final pulumi.Input<String?>? displayName,

  /// Optional. Gateway used by the connection.
  final pulumi.Input<Gateway?>? gateway,

  /// Optional. Resource labels to represent user provided metadata.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// Unique resource name of the connection. The name is ignored when creating a connection.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Optional. An optional request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. The server will guarantee that for at least 60 minutes since the first request. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported (00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,

  /// The type of network connectivity used by the connection.
  required final pulumi.Input<ConnectionType> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationEndpoint':
          pulumi.Input.mapInputValue<ApplicationEndpoint, Map<String, dynamic>>(
            applicationEndpoint,
            (value) => value.toMap(),
          ),
      'connectionId': ?connectionId,
      'connectors': ?connectors,
      'displayName': ?displayName,
      'gateway':
          ?pulumi.Input.mapOptionalInputValue<Gateway, Map<String, dynamic>>(
            gateway,
            (value) => value.toMap(),
          ),
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'requestId': ?requestId,
      'type': pulumi.Input.mapInputValue<ConnectionType, String>(
        type,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationEndpoint: pulumi.decodeObjectInput(
        map['applicationEndpoint'],
        ApplicationEndpoint.fromMap,
      ),
      connectionId: pulumi.decodeOptionalInput(
        map['connectionId'],
        pulumi.decodeString,
      ),
      connectors: pulumi.decodeOptionalInput(
        map['connectors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      gateway: pulumi.decodeOptionalObjectInput(
        map['gateway'],
        Gateway.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeEnumInput(map['type'], ConnectionType.fromValue),
    );
  }
}
