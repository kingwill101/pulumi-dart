// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_server_peer_bgp_options.dart';
import 'route_server_peer_timeouts.dart';

/// Input properties used for looking up and filtering RouteServerPeer resources.
class const RouteServerPeerState({
  /// ARN of the route server peer.
  final pulumi.Input<String?>? arn,

  /// BGP options for the peer, including ASN (Autonomous System Number) and BFD (Bidrectional Forwarding Detection) settings. Configuration block with BGP Options configuration Detailed below
  final pulumi.Input<RouteServerPeerBgpOptions?>? bgpOptions,

  /// IP address of the Elastic network interface for the route server endpoint.
  final pulumi.Input<String?>? endpointEniAddress,

  /// ID of the Elastic network interface for the route server endpoint.
  final pulumi.Input<String?>? endpointEniId,

  /// IPv4 address of the peer device.
  final pulumi.Input<String?>? peerAddress,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the route server endpoint for which to create a peer.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? routeServerEndpointId,

  /// ID of the route server associated with this peer.
  final pulumi.Input<String?>? routeServerId,

  /// Unique identifier of the route server peer.
  final pulumi.Input<String?>? routeServerPeerId,

  /// ID of the subnet containing the route server peer.
  final pulumi.Input<String?>? subnetId,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<RouteServerPeerTimeouts?>? timeouts,

  /// ID of the VPC containing the route server peer.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'bgpOptions':
          ?pulumi.Input.mapOptionalInputValue<
            RouteServerPeerBgpOptions,
            Map<String, dynamic>
          >(bgpOptions, (value) => value.toMap()),
      'endpointEniAddress': ?endpointEniAddress,
      'endpointEniId': ?endpointEniId,
      'peerAddress': ?peerAddress,
      'region': ?region,
      'routeServerEndpointId': ?routeServerEndpointId,
      'routeServerId': ?routeServerId,
      'routeServerPeerId': ?routeServerPeerId,
      'subnetId': ?subnetId,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            RouteServerPeerTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      bgpOptions: pulumi.decodeOptionalObjectInput(
        map['bgpOptions'],
        RouteServerPeerBgpOptions.fromMap,
      ),
      endpointEniAddress: pulumi.decodeOptionalInput(
        map['endpointEniAddress'],
        pulumi.decodeString,
      ),
      endpointEniId: pulumi.decodeOptionalInput(
        map['endpointEniId'],
        pulumi.decodeString,
      ),
      peerAddress: pulumi.decodeOptionalInput(
        map['peerAddress'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      routeServerEndpointId: pulumi.decodeOptionalInput(
        map['routeServerEndpointId'],
        pulumi.decodeString,
      ),
      routeServerId: pulumi.decodeOptionalInput(
        map['routeServerId'],
        pulumi.decodeString,
      ),
      routeServerPeerId: pulumi.decodeOptionalInput(
        map['routeServerPeerId'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        RouteServerPeerTimeouts.fromMap,
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
