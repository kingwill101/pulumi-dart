// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_vpn_connection_filter.dart';
import 'get_vpn_connection_route.dart';
import 'get_vpn_connection_vgw_telemetry.dart';

/// Result data returned by getVpnConnection.
class const GetVpnConnectionResult({
  /// Category of the VPN connection. A value of VPN indicates an AWS VPN connection. A value of VPN-Classic indicates an AWS Classic VPN connection.
  final String? category,

  /// ARN of the core network.
  final String? coreNetworkArn,

  /// ARN of the core network attachment.
  final String? coreNetworkAttachmentArn,

  /// Configuration information for the VPN connection's customer gateway (in the native XML format).
  final String? customerGatewayConfiguration,

  /// ID of the customer gateway at your end of the VPN connection.
  final String? customerGatewayId,
  final List<GetVpnConnectionFilter>? filters,

  /// Current state of the gateway association.
  final String? gatewayAssociationState,

  /// (ARN) of the Secrets Manager secret storing the pre-shared key(s) for the VPN connection.
  final String? preSharedKeyArn,
  final String? region,

  /// List of static routes associated with the VPN connection. See below.
  final List<GetVpnConnectionRoute>? routes,

  /// Current state of the static route.
  final String? state,

  /// Tags associated to the VPN Connection.
  final Map<String, String>? tags,

  /// ID of a transit gateway associated with the VPN connection.
  final String? transitGatewayId,

  /// Type of VPN connection. Currently the only supported type is ipsec.1.
  final String? type,

  /// List of objects containing information about the VPN tunnel. See below.
  final List<GetVpnConnectionVgwTelemetry>? vgwTelemetries,

  /// ID of a VPN concentrator associated with the VPN connection.
  final String? vpnConcentratorId,
  final String? vpnConnectionId,

  /// ID of a virtual private gateway associated with the VPN connection.
  final String? vpnGatewayId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': ?category,
      'coreNetworkArn': ?coreNetworkArn,
      'coreNetworkAttachmentArn': ?coreNetworkAttachmentArn,
      'customerGatewayConfiguration': ?customerGatewayConfiguration,
      'customerGatewayId': ?customerGatewayId,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetVpnConnectionFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'gatewayAssociationState': ?gatewayAssociationState,
      'preSharedKeyArn': ?preSharedKeyArn,
      'region': ?region,
      'routes': ?switch (routes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetVpnConnectionRoute, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'state': ?state,
      'tags': ?tags,
      'transitGatewayId': ?transitGatewayId,
      'type': ?type,
      'vgwTelemetries': ?switch (vgwTelemetries) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVpnConnectionVgwTelemetry,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'vpnConcentratorId': ?vpnConcentratorId,
      'vpnConnectionId': ?vpnConnectionId,
      'vpnGatewayId': ?vpnGatewayId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeOptional(map['category'], pulumi.decodeString),
      coreNetworkArn: pulumi.decodeOptional(
        map['coreNetworkArn'],
        pulumi.decodeString,
      ),
      coreNetworkAttachmentArn: pulumi.decodeOptional(
        map['coreNetworkAttachmentArn'],
        pulumi.decodeString,
      ),
      customerGatewayConfiguration: pulumi.decodeOptional(
        map['customerGatewayConfiguration'],
        pulumi.decodeString,
      ),
      customerGatewayId: pulumi.decodeOptional(
        map['customerGatewayId'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetVpnConnectionFilter.fromMap),
      ),
      gatewayAssociationState: pulumi.decodeOptional(
        map['gatewayAssociationState'],
        pulumi.decodeString,
      ),
      preSharedKeyArn: pulumi.decodeOptional(
        map['preSharedKeyArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      routes: pulumi.decodeOptional(
        map['routes'],
        (value) =>
            pulumi.decodeObjectList(value, GetVpnConnectionRoute.fromMap),
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transitGatewayId: pulumi.decodeOptional(
        map['transitGatewayId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      vgwTelemetries: pulumi.decodeOptional(
        map['vgwTelemetries'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVpnConnectionVgwTelemetry.fromMap,
        ),
      ),
      vpnConcentratorId: pulumi.decodeOptional(
        map['vpnConcentratorId'],
        pulumi.decodeString,
      ),
      vpnConnectionId: pulumi.decodeOptional(
        map['vpnConnectionId'],
        pulumi.decodeString,
      ),
      vpnGatewayId: pulumi.decodeOptional(
        map['vpnGatewayId'],
        pulumi.decodeString,
      ),
    );
  }
}
