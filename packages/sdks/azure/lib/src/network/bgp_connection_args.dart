// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_bgp_connection_bgp_connection_args_doc}
/// The set of arguments for BgpConnection.
/// {@endtemplate}
/// {@macro pulumi_network_bgp_connection_bgp_connection_args_doc}
class const BgpConnectionArgs({
  /// The name which should be used for this Virtual Hub Bgp Connection. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The peer autonomous system number for the Virtual Hub Bgp Connection. Changing this forces a new resource to be created.
  required final pulumi.Input<int> peerAsn,

  /// The peer IP address for the Virtual Hub Bgp Connection. Changing this forces a new resource to be created.
  required final pulumi.Input<String> peerIp,

  /// The ID of the Virtual Hub within which this Bgp connection should be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> virtualHubId,

  /// The ID of virtual network connection. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? virtualNetworkConnectionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'peerAsn': peerAsn,
      'peerIp': peerIp,
      'virtualHubId': virtualHubId,
      'virtualNetworkConnectionId': ?virtualNetworkConnectionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      peerAsn: pulumi.decodeInput(map['peerAsn'], pulumi.decodeInt),
      peerIp: pulumi.decodeInput(map['peerIp'], pulumi.decodeString),
      virtualHubId: pulumi.decodeInput(
        map['virtualHubId'],
        pulumi.decodeString,
      ),
      virtualNetworkConnectionId: pulumi.decodeOptionalInput(
        map['virtualNetworkConnectionId'],
        pulumi.decodeString,
      ),
    );
  }
}
