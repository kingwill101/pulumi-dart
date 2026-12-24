// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_endpoint_connection_response.dart';

/// Details of the HealthDataAIServices DeidService.
class const DeidServicePropertiesResponse({
  /// List of private endpoint connections.
  required final pulumi.Input<List<PrivateEndpointConnectionResponse>>
  privateEndpointConnections,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,

  /// Gets or sets allow or disallow public network access to resource
  final pulumi.Input<String?>? publicNetworkAccess,

  /// Deid service url.
  required final pulumi.Input<String> serviceUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateEndpointConnections':
          pulumi.Input.mapInputValue<
            List<PrivateEndpointConnectionResponse>,
            List<Map<String, dynamic>>
          >(
            privateEndpointConnections,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateEndpointConnectionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'publicNetworkAccess': ?publicNetworkAccess,
      'serviceUrl': serviceUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateEndpointConnections: pulumi.decodeInput(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointConnectionResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      serviceUrl: pulumi.decodeInput(map['serviceUrl'], pulumi.decodeString),
    );
  }
}
