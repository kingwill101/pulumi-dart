// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_backend_address_response.dart';
import 'network_interface_ipconfiguration_virtual_network_appliance_response.dart';

/// Backend Address Pool of an application gateway.
class const ApplicationGatewayBackendAddressPoolVirtualNetworkApplianceResponse({
  /// Backend addresses.
  final pulumi.Input<List<ApplicationGatewayBackendAddressResponse>?>?
  backendAddresses,

  /// Collection of references to IPs defined in network interfaces.
  required final pulumi.Input<
    List<NetworkInterfaceIPConfigurationVirtualNetworkApplianceResponse>
  >
  backendIPConfigurations,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Name of the backend address pool that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,

  /// The provisioning state of the backend address pool resource.
  required final pulumi.Input<String> provisioningState,

  /// Type of the resource.
  required final pulumi.Input<String> type,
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
          pulumi.Input.mapInputValue<
            List<
              NetworkInterfaceIPConfigurationVirtualNetworkApplianceResponse
            >,
            List<Map<String, dynamic>>
          >(
            backendIPConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInterfaceIPConfigurationVirtualNetworkApplianceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'etag': etag,
      'id': ?id,
      'name': ?name,
      'provisioningState': provisioningState,
      'type': type,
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
      backendIPConfigurations: pulumi.decodeInput(
        map['backendIPConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInterfaceIPConfigurationVirtualNetworkApplianceResponse
              .fromMap,
        ),
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
