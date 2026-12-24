// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'p2_sconnection_configuration_vpn_server_configuration_response.dart';
import 'sub_resource_response.dart';
import 'vpn_client_connection_health_response.dart';

/// P2SVpnGateway Resource.
class const P2SVpnGatewayResponse({
  /// List of all customer specified DNS servers IP addresses.
  final pulumi.Input<List<String>?>? customDnsServers,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Enable Routing Preference property for the Public IP Interface of the P2SVpnGateway.
  final pulumi.Input<bool?>? isRoutingPreferenceInternet,

  /// Resource location.
  required final pulumi.Input<String> location,

  /// Resource name.
  required final pulumi.Input<String> name,

  /// List of all p2s connection configurations of the gateway.
  final pulumi.Input<
    List<P2SConnectionConfigurationVpnServerConfigurationResponse>?
  >?
  p2SConnectionConfigurations,

  /// The provisioning state of the P2S VPN gateway resource.
  required final pulumi.Input<String> provisioningState,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Resource type.
  required final pulumi.Input<String> type,

  /// The VirtualHub to which the gateway belongs.
  final pulumi.Input<SubResourceResponse?>? virtualHub,

  /// All P2S VPN clients' connection health status.
  required final pulumi.Input<VpnClientConnectionHealthResponse>
  vpnClientConnectionHealth,

  /// The scale unit for this p2s vpn gateway.
  final pulumi.Input<int?>? vpnGatewayScaleUnit,

  /// The VpnServerConfiguration to which the p2sVpnGateway is attached to.
  final pulumi.Input<SubResourceResponse?>? vpnServerConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customDnsServers': ?customDnsServers,
      'etag': etag,
      'id': ?id,
      'isRoutingPreferenceInternet': ?isRoutingPreferenceInternet,
      'location': location,
      'name': name,
      'p2SConnectionConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<P2SConnectionConfigurationVpnServerConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            p2SConnectionConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  P2SConnectionConfigurationVpnServerConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'tags': ?tags,
      'type': type,
      'virtualHub':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(virtualHub, (value) => value.toMap()),
      'vpnClientConnectionHealth':
          pulumi.Input.mapInputValue<
            VpnClientConnectionHealthResponse,
            Map<String, dynamic>
          >(vpnClientConnectionHealth, (value) => value.toMap()),
      'vpnGatewayScaleUnit': ?vpnGatewayScaleUnit,
      'vpnServerConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(vpnServerConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customDnsServers: pulumi.decodeOptionalInput(
        map['customDnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      isRoutingPreferenceInternet: pulumi.decodeOptionalInput(
        map['isRoutingPreferenceInternet'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      p2SConnectionConfigurations: pulumi.decodeOptionalInput(
        map['p2SConnectionConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          P2SConnectionConfigurationVpnServerConfigurationResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      virtualHub: pulumi.decodeOptionalObjectInput(
        map['virtualHub'],
        SubResourceResponse.fromMap,
      ),
      vpnClientConnectionHealth: pulumi.decodeObjectInput(
        map['vpnClientConnectionHealth'],
        VpnClientConnectionHealthResponse.fromMap,
      ),
      vpnGatewayScaleUnit: pulumi.decodeOptionalInput(
        map['vpnGatewayScaleUnit'],
        pulumi.decodeInt,
      ),
      vpnServerConfiguration: pulumi.decodeOptionalObjectInput(
        map['vpnServerConfiguration'],
        SubResourceResponse.fromMap,
      ),
    );
  }
}
