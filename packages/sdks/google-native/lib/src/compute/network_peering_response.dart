// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A network peering attached to a network resource. The message includes the peering name, peer network, peering state, and a flag indicating whether Google Compute Engine should automatically create routes for the peering.
class const NetworkPeeringResponse({
  /// Whether Cloud Routers in this network can automatically advertise subnets from the peer network.
  required final pulumi.Input<bool> advertisePeerSubnetsViaRouters,

  /// This field will be deprecated soon. Use the exchange_subnet_routes field instead. Indicates whether full mesh connectivity is created and managed automatically between peered networks. Currently this field should always be true since Google Compute Engine will automatically create and manage subnetwork routes between two networks when peering state is ACTIVE.
  required final pulumi.Input<bool> autoCreateRoutes,

  /// Indicates whether full mesh connectivity is created and managed automatically between peered networks. Currently this field should always be true since Google Compute Engine will automatically create and manage subnetwork routes between two networks when peering state is ACTIVE.
  required final pulumi.Input<bool> exchangeSubnetRoutes,

  /// Whether to export the custom routes to peer network. The default value is false.
  required final pulumi.Input<bool> exportCustomRoutes,

  /// Whether subnet routes with public IP range are exported. The default value is true, all subnet routes are exported. IPv4 special-use ranges are always exported to peers and are not controlled by this field.
  required final pulumi.Input<bool> exportSubnetRoutesWithPublicIp,

  /// Whether to import the custom routes from peer network. The default value is false.
  required final pulumi.Input<bool> importCustomRoutes,

  /// Whether subnet routes with public IP range are imported. The default value is false. IPv4 special-use ranges are always imported from peers and are not controlled by this field.
  required final pulumi.Input<bool> importSubnetRoutesWithPublicIp,

  /// Name of this peering. Provided by the client when the peering is created. The name must comply with RFC1035. Specifically, the name must be 1-63 characters long and match regular expression `[a-z]([-a-z0-9]*[a-z0-9])?`. The first character must be a lowercase letter, and all the following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  required final pulumi.Input<String> name,

  /// The URL of the peer network. It can be either full URL or partial URL. The peer network may belong to a different project. If the partial URL does not contain project, it is assumed that the peer network is in the same project as the current network.
  required final pulumi.Input<String> network,

  /// Maximum Transmission Unit in bytes.
  required final pulumi.Input<int> peerMtu,

  /// Which IP version(s) of traffic and routes are allowed to be imported or exported between peer networks. The default value is IPV4_ONLY.
  required final pulumi.Input<String> stackType,

  /// State for the peering, either `ACTIVE` or `INACTIVE`. The peering is `ACTIVE` when there's a matching configuration in the peer network.
  required final pulumi.Input<String> state,

  /// Details about the current state of the peering.
  required final pulumi.Input<String> stateDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advertisePeerSubnetsViaRouters': advertisePeerSubnetsViaRouters,
      'autoCreateRoutes': autoCreateRoutes,
      'exchangeSubnetRoutes': exchangeSubnetRoutes,
      'exportCustomRoutes': exportCustomRoutes,
      'exportSubnetRoutesWithPublicIp': exportSubnetRoutesWithPublicIp,
      'importCustomRoutes': importCustomRoutes,
      'importSubnetRoutesWithPublicIp': importSubnetRoutesWithPublicIp,
      'name': name,
      'network': network,
      'peerMtu': peerMtu,
      'stackType': stackType,
      'state': state,
      'stateDetails': stateDetails,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advertisePeerSubnetsViaRouters: pulumi.decodeInput(
        map['advertisePeerSubnetsViaRouters'],
        pulumi.decodeBool,
      ),
      autoCreateRoutes: pulumi.decodeInput(
        map['autoCreateRoutes'],
        pulumi.decodeBool,
      ),
      exchangeSubnetRoutes: pulumi.decodeInput(
        map['exchangeSubnetRoutes'],
        pulumi.decodeBool,
      ),
      exportCustomRoutes: pulumi.decodeInput(
        map['exportCustomRoutes'],
        pulumi.decodeBool,
      ),
      exportSubnetRoutesWithPublicIp: pulumi.decodeInput(
        map['exportSubnetRoutesWithPublicIp'],
        pulumi.decodeBool,
      ),
      importCustomRoutes: pulumi.decodeInput(
        map['importCustomRoutes'],
        pulumi.decodeBool,
      ),
      importSubnetRoutesWithPublicIp: pulumi.decodeInput(
        map['importSubnetRoutesWithPublicIp'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      peerMtu: pulumi.decodeInput(map['peerMtu'], pulumi.decodeInt),
      stackType: pulumi.decodeInput(map['stackType'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      stateDetails: pulumi.decodeInput(
        map['stateDetails'],
        pulumi.decodeString,
      ),
    );
  }
}
