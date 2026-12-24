// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_p2s_vpn_gateway_p2s_vpn_connection_health_detailed_args_doc}
/// Arguments for getP2sVpnGatewayP2sVpnConnectionHealthDetailed.
/// {@endtemplate}
/// {@macro pulumi_network_get_p2s_vpn_gateway_p2s_vpn_connection_health_detailed_args_doc}
class const GetP2sVpnGatewayP2sVpnConnectionHealthDetailedArgs({
  /// The name of the P2SVpnGateway.
  required final pulumi.Input<String> gatewayName,

  /// The sas-url to download the P2S Vpn connection health detail.
  final pulumi.Input<String?>? outputBlobSasUrl,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The list of p2s vpn user names whose p2s vpn connection detailed health to retrieve for.
  final pulumi.Input<List<String>?>? vpnUserNamesFilter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gatewayName': gatewayName,
      'outputBlobSasUrl': ?outputBlobSasUrl,
      'resourceGroupName': resourceGroupName,
      'vpnUserNamesFilter': ?vpnUserNamesFilter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gatewayName: pulumi.decodeInput(map['gatewayName'], pulumi.decodeString),
      outputBlobSasUrl: pulumi.decodeOptionalInput(
        map['outputBlobSasUrl'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      vpnUserNamesFilter: pulumi.decodeOptionalInput(
        map['vpnUserNamesFilter'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
