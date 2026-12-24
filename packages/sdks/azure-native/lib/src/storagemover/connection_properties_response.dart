// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of the Connection resource.
class const ConnectionPropertiesResponse({
  /// The connection status.
  required final pulumi.Input<String> connectionStatus,

  /// A description for the Connection.
  final pulumi.Input<String?>? description,

  /// List of job definitions associated with this connection.
  final pulumi.Input<List<String>?>? jobList,

  /// The PrivateEndpointName associated with the connection.
  required final pulumi.Input<String> privateEndpointName,

  /// The privateEndpoint resource Id
  required final pulumi.Input<String> privateEndpointResourceId,

  /// The PrivateLinkServiceId for the connection.
  required final pulumi.Input<String> privateLinkServiceId,

  /// The provisioning state of this resource.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionStatus': connectionStatus,
      'description': ?description,
      'jobList': ?jobList,
      'privateEndpointName': privateEndpointName,
      'privateEndpointResourceId': privateEndpointResourceId,
      'privateLinkServiceId': privateLinkServiceId,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionStatus: pulumi.decodeInput(
        map['connectionStatus'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      jobList: pulumi.decodeOptionalInput(
        map['jobList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      privateEndpointName: pulumi.decodeInput(
        map['privateEndpointName'],
        pulumi.decodeString,
      ),
      privateEndpointResourceId: pulumi.decodeInput(
        map['privateEndpointResourceId'],
        pulumi.decodeString,
      ),
      privateLinkServiceId: pulumi.decodeInput(
        map['privateLinkServiceId'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
