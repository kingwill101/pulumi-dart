// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'p2_sconnection_configuration.dart';
import 'sub_resource.dart';

/// {@template pulumi_network_p2s_vpn_gateway_args_doc}
/// The set of arguments for P2sVpnGateway.
/// {@endtemplate}
/// {@macro pulumi_network_p2s_vpn_gateway_args_doc}
class const P2sVpnGatewayArgs({
  /// List of all customer specified DNS servers IP addresses.
  final pulumi.Input<List<String>?>? customDnsServers,

  /// The name of the gateway.
  final pulumi.Input<String?>? gatewayName,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Enable Routing Preference property for the Public IP Interface of the P2SVpnGateway.
  final pulumi.Input<bool?>? isRoutingPreferenceInternet,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// List of all p2s connection configurations of the gateway.
  final pulumi.Input<List<P2SConnectionConfiguration>?>?
  p2SConnectionConfigurations,

  /// The resource group name of the P2SVpnGateway.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The VirtualHub to which the gateway belongs.
  final pulumi.Input<SubResource?>? virtualHub,

  /// The scale unit for this p2s vpn gateway.
  final pulumi.Input<int?>? vpnGatewayScaleUnit,

  /// The VpnServerConfiguration to which the p2sVpnGateway is attached to.
  final pulumi.Input<SubResource?>? vpnServerConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customDnsServers': ?customDnsServers,
      'gatewayName': ?gatewayName,
      'id': ?id,
      'isRoutingPreferenceInternet': ?isRoutingPreferenceInternet,
      'location': ?location,
      'p2SConnectionConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<P2SConnectionConfiguration>,
            List<Map<String, dynamic>>
          >(
            p2SConnectionConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  P2SConnectionConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'virtualHub':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(virtualHub, (value) => value.toMap()),
      'vpnGatewayScaleUnit': ?vpnGatewayScaleUnit,
      'vpnServerConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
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
      gatewayName: pulumi.decodeOptionalInput(
        map['gatewayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      isRoutingPreferenceInternet: pulumi.decodeOptionalInput(
        map['isRoutingPreferenceInternet'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      p2SConnectionConfigurations: pulumi.decodeOptionalInput(
        map['p2SConnectionConfigurations'],
        (value) =>
            pulumi.decodeObjectList(value, P2SConnectionConfiguration.fromMap),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualHub: pulumi.decodeOptionalObjectInput(
        map['virtualHub'],
        SubResource.fromMap,
      ),
      vpnGatewayScaleUnit: pulumi.decodeOptionalInput(
        map['vpnGatewayScaleUnit'],
        pulumi.decodeInt,
      ),
      vpnServerConfiguration: pulumi.decodeOptionalObjectInput(
        map['vpnServerConfiguration'],
        SubResource.fromMap,
      ),
    );
  }
}
