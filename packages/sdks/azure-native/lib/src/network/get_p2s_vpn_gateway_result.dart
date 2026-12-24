// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'p2_sconnection_configuration_response.dart';
import 'sub_resource_response.dart';
import 'vpn_client_connection_health_response.dart';

/// Result data returned by getP2sVpnGateway.
class const GetP2sVpnGatewayResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// List of all customer specified DNS servers IP addresses.
  final List<String>? customDnsServers,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Resource ID.
  final String? id,

  /// Enable Routing Preference property for the Public IP Interface of the P2SVpnGateway.
  final bool? isRoutingPreferenceInternet,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// List of all p2s connection configurations of the gateway.
  final List<P2SConnectionConfigurationResponse>? p2SConnectionConfigurations,

  /// The provisioning state of the P2S VPN gateway resource.
  final String? provisioningState,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,

  /// The VirtualHub to which the gateway belongs.
  final SubResourceResponse? virtualHub,

  /// All P2S VPN clients' connection health status.
  final VpnClientConnectionHealthResponse? vpnClientConnectionHealth,

  /// The scale unit for this p2s vpn gateway.
  final int? vpnGatewayScaleUnit,

  /// The VpnServerConfiguration to which the p2sVpnGateway is attached to.
  final SubResourceResponse? vpnServerConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'customDnsServers': ?customDnsServers,
      'etag': ?etag,
      'id': ?id,
      'isRoutingPreferenceInternet': ?isRoutingPreferenceInternet,
      'location': ?location,
      'name': ?name,
      'p2SConnectionConfigurations': ?switch (p2SConnectionConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            P2SConnectionConfigurationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'tags': ?tags,
      'type': ?type,
      'virtualHub': ?virtualHub?.toMap(),
      'vpnClientConnectionHealth': ?vpnClientConnectionHealth?.toMap(),
      'vpnGatewayScaleUnit': ?vpnGatewayScaleUnit,
      'vpnServerConfiguration': ?vpnServerConfiguration?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      customDnsServers: pulumi.decodeOptional(
        map['customDnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isRoutingPreferenceInternet: pulumi.decodeOptional(
        map['isRoutingPreferenceInternet'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      p2SConnectionConfigurations: pulumi.decodeOptional(
        map['p2SConnectionConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          P2SConnectionConfigurationResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      virtualHub: pulumi.decodeNullableObject(
        map['virtualHub'],
        SubResourceResponse.fromMap,
      ),
      vpnClientConnectionHealth: pulumi.decodeNullableObject(
        map['vpnClientConnectionHealth'],
        VpnClientConnectionHealthResponse.fromMap,
      ),
      vpnGatewayScaleUnit: pulumi.decodeOptional(
        map['vpnGatewayScaleUnit'],
        pulumi.decodeInt,
      ),
      vpnServerConfiguration: pulumi.decodeNullableObject(
        map['vpnServerConfiguration'],
        SubResourceResponse.fromMap,
      ),
    );
  }
}
