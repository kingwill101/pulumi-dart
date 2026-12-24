// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Bgp Communities sent over ExpressRoute with each route corresponding to a prefix in this VNET.
class const VirtualNetworkBgpCommunities({
  /// The BGP community associated with the virtual network.
  required final pulumi.Input<String> virtualNetworkCommunity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'virtualNetworkCommunity': virtualNetworkCommunity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      virtualNetworkCommunity: pulumi.decodeInput(
        map['virtualNetworkCommunity'],
        pulumi.decodeString,
      ),
    );
  }
}
