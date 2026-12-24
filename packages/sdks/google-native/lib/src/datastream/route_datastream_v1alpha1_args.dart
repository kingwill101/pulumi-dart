// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datastream_v1alpha1_route_datastream_v1alpha1_args_doc}
/// The set of arguments for Route.
/// {@endtemplate}
/// {@macro pulumi_datastream_v1alpha1_route_datastream_v1alpha1_args_doc}
class const RouteDatastreamV1alpha1Args({
  /// Destination address for connection
  required final pulumi.Input<String> destinationAddress,

  /// Destination port for connection
  final pulumi.Input<int?>? destinationPort,

  /// Display name.
  required final pulumi.Input<String> displayName,

  /// Labels.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,
  required final pulumi.Input<String> privateConnectionId,
  final pulumi.Input<String?>? project,

  /// Optional. A request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. The server will guarantee that for at least 60 minutes since the first request. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported (00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,

  /// Required. The Route identifier.
  required final pulumi.Input<String> routeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationAddress': destinationAddress,
      'destinationPort': ?destinationPort,
      'displayName': displayName,
      'labels': ?labels,
      'location': ?location,
      'privateConnectionId': privateConnectionId,
      'project': ?project,
      'requestId': ?requestId,
      'routeId': routeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationAddress: pulumi.decodeInput(
        map['destinationAddress'],
        pulumi.decodeString,
      ),
      destinationPort: pulumi.decodeOptionalInput(
        map['destinationPort'],
        pulumi.decodeInt,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      privateConnectionId: pulumi.decodeInput(
        map['privateConnectionId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      routeId: pulumi.decodeInput(map['routeId'], pulumi.decodeString),
    );
  }
}
