// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getNetworkPeering.
class const GetNetworkPeeringResult({
  /// Creation time of this resource.
  final String? createTime,

  /// Optional. User-provided description for this network peering.
  final String? description,

  /// Optional. True if full mesh connectivity is created and managed automatically between peered networks; false otherwise. Currently this field is always true because Google Compute Engine automatically creates and manages subnetwork routes between two VPC networks when peering state is 'ACTIVE'.
  final bool? exchangeSubnetRoutes,

  /// Optional. True if custom routes are exported to the peered network; false otherwise. The default value is true.
  final bool? exportCustomRoutes,

  /// Optional. True if all subnet routes with a public IP address range are exported; false otherwise. The default value is true. IPv4 special-use ranges (https://en.wikipedia.org/wiki/IPv4#Special_addresses) are always exported to peers and are not controlled by this field.
  final bool? exportCustomRoutesWithPublicIp,

  /// Optional. True if custom routes are imported from the peered network; false otherwise. The default value is true.
  final bool? importCustomRoutes,

  /// Optional. True if all subnet routes with public IP address range are imported; false otherwise. The default value is true. IPv4 special-use ranges (https://en.wikipedia.org/wiki/IPv4#Special_addresses) are always imported to peers and are not controlled by this field.
  final bool? importCustomRoutesWithPublicIp,

  /// The resource name of the network peering. Resource names are scheme-less URIs that follow the conventions in https://cloud.google.com/apis/design/resource_names. For example: `projects/my-project/locations/global/networkPeerings/my-peering`
  final String? name,

  /// Optional. Maximum transmission unit (MTU) in bytes. The default value is `1500`. If a value of `0` is provided for this field, VMware Engine uses the default value instead.
  final int? peerMtu,

  /// The relative resource name of the network to peer with a standard VMware Engine network. The provided network can be a consumer VPC network or another standard VMware Engine network. If the `peer_network_type` is VMWARE_ENGINE_NETWORK, specify the name in the form: `projects/{project}/locations/global/vmwareEngineNetworks/{vmware_engine_network_id}`. Otherwise specify the name in the form: `projects/{project}/global/networks/{network_id}`, where `{project}` can either be a project number or a project ID.
  final String? peerNetwork,

  /// The type of the network to peer with the VMware Engine network.
  final String? peerNetworkType,

  /// State of the network peering. This field has a value of 'ACTIVE' when there's a matching configuration in the peer network. New values may be added to this enum when appropriate.
  final String? state,

  /// Output Only. Details about the current state of the network peering.
  final String? stateDetails,

  /// System-generated unique identifier for the resource.
  final String? uid,

  /// Last update time of this resource.
  final String? updateTime,

  /// The relative resource name of the VMware Engine network. Specify the name in the following form: `projects/{project}/locations/{location}/vmwareEngineNetworks/{vmware_engine_network_id}` where `{project}` can either be a project number or a project ID.
  final String? vmwareEngineNetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'exchangeSubnetRoutes': ?exchangeSubnetRoutes,
      'exportCustomRoutes': ?exportCustomRoutes,
      'exportCustomRoutesWithPublicIp': ?exportCustomRoutesWithPublicIp,
      'importCustomRoutes': ?importCustomRoutes,
      'importCustomRoutesWithPublicIp': ?importCustomRoutesWithPublicIp,
      'name': ?name,
      'peerMtu': ?peerMtu,
      'peerNetwork': ?peerNetwork,
      'peerNetworkType': ?peerNetworkType,
      'state': ?state,
      'stateDetails': ?stateDetails,
      'uid': ?uid,
      'updateTime': ?updateTime,
      'vmwareEngineNetwork': ?vmwareEngineNetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      exchangeSubnetRoutes: pulumi.decodeOptional(
        map['exchangeSubnetRoutes'],
        pulumi.decodeBool,
      ),
      exportCustomRoutes: pulumi.decodeOptional(
        map['exportCustomRoutes'],
        pulumi.decodeBool,
      ),
      exportCustomRoutesWithPublicIp: pulumi.decodeOptional(
        map['exportCustomRoutesWithPublicIp'],
        pulumi.decodeBool,
      ),
      importCustomRoutes: pulumi.decodeOptional(
        map['importCustomRoutes'],
        pulumi.decodeBool,
      ),
      importCustomRoutesWithPublicIp: pulumi.decodeOptional(
        map['importCustomRoutesWithPublicIp'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      peerMtu: pulumi.decodeOptional(map['peerMtu'], pulumi.decodeInt),
      peerNetwork: pulumi.decodeOptional(
        map['peerNetwork'],
        pulumi.decodeString,
      ),
      peerNetworkType: pulumi.decodeOptional(
        map['peerNetworkType'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      stateDetails: pulumi.decodeOptional(
        map['stateDetails'],
        pulumi.decodeString,
      ),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      vmwareEngineNetwork: pulumi.decodeOptional(
        map['vmwareEngineNetwork'],
        pulumi.decodeString,
      ),
    );
  }
}
