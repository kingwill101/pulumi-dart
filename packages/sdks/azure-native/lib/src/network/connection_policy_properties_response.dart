// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'routing_configuration_response.dart';

/// Properties of the ConnectionPolicy resource.
class const ConnectionPolicyPropertiesResponse({
  /// List of connection names (e.g. VpnConnection, HubVirtualNetworkConnection) associated with this ConnectionPolicy. These are resource names, not Azure resource IDs, consistent with the established VirtualWAN pattern used by HubRouteTable.associatedConnections.
  required final pulumi.Input<List<String>> associatedConnections,

  /// Enable internet security.
  final pulumi.Input<bool?>? enableInternetSecurity,

  /// The provisioning state of the ConnectionPolicy resource.
  required final pulumi.Input<String> provisioningState,

  /// The Routing Configuration indicating the associated and propagated route tables on this connection.
  final pulumi.Input<RoutingConfigurationResponse?>? routingConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associatedConnections': associatedConnections,
      'enableInternetSecurity': ?enableInternetSecurity,
      'provisioningState': provisioningState,
      'routingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            RoutingConfigurationResponse,
            Map<String, dynamic>
          >(routingConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associatedConnections: pulumi.decodeInput(
        map['associatedConnections'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enableInternetSecurity: pulumi.decodeOptionalInput(
        map['enableInternetSecurity'],
        pulumi.decodeBool,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      routingConfiguration: pulumi.decodeOptionalObjectInput(
        map['routingConfiguration'],
        RoutingConfigurationResponse.fromMap,
      ),
    );
  }
}
