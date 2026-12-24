// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Bgp Communities sent over ExpressRoute with each route corresponding to a prefix in this VNET.
class const VirtualNetworkBgpCommunitiesResponse({
  /// The BGP community associated with the region of the virtual network.
  required final pulumi.Input<String> regionalCommunity,

  /// The BGP community associated with the virtual network.
  required final pulumi.Input<String> virtualNetworkCommunity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'regionalCommunity': regionalCommunity,
      'virtualNetworkCommunity': virtualNetworkCommunity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      regionalCommunity: pulumi.decodeInput(
        map['regionalCommunity'],
        pulumi.decodeString,
      ),
      virtualNetworkCommunity: pulumi.decodeInput(
        map['virtualNetworkCommunity'],
        pulumi.decodeString,
      ),
    );
  }
}
