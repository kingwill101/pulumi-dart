// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_backend_address_response.dart';
import 'network_interface_ipconfiguration_interface_endpoint_response.dart';

/// Backend Address Pool of an application gateway.
class const ApplicationGatewayBackendAddressPoolInterfaceEndpointResponse({
  /// Backend addresses
  final pulumi.Input<List<ApplicationGatewayBackendAddressResponse>?>?
  backendAddresses,

  /// Collection of references to IPs defined in network interfaces.
  final pulumi.Input<
    List<NetworkInterfaceIPConfigurationInterfaceEndpointResponse>?
  >?
  backendIPConfigurations,

  /// A unique read-only string that changes whenever the resource is updated.
  final pulumi.Input<String?>? etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Name of the backend address pool that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,

  /// Provisioning state of the backend address pool resource. Possible values are: 'Updating', 'Deleting', and 'Failed'.
  final pulumi.Input<String?>? provisioningState,

  /// Type of the resource.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendAddresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayBackendAddressResponse>,
            List<Map<String, dynamic>>
          >(
            backendAddresses,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayBackendAddressResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'backendIPConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInterfaceIPConfigurationInterfaceEndpointResponse>,
            List<Map<String, dynamic>>
          >(
            backendIPConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInterfaceIPConfigurationInterfaceEndpointResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'etag': ?etag,
      'id': ?id,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendAddresses: pulumi.decodeOptionalInput(
        map['backendAddresses'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayBackendAddressResponse.fromMap,
        ),
      ),
      backendIPConfigurations: pulumi.decodeOptionalInput(
        map['backendIPConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInterfaceIPConfigurationInterfaceEndpointResponse.fromMap,
        ),
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
