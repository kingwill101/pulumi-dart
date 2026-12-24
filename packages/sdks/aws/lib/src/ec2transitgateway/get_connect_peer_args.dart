// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_connect_peer_filter.dart';

/// {@template pulumi_ec2transitgateway_get_connect_peer_get_connect_peer_args_doc}
/// Arguments for getConnectPeer.
/// {@endtemplate}
/// {@macro pulumi_ec2transitgateway_get_connect_peer_get_connect_peer_args_doc}
class const GetConnectPeerArgs({
  /// One or more configuration blocks containing name-values filters. Detailed below.
  final pulumi.Input<List<GetConnectPeerFilter>?>? filters,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value tags for the EC2 Transit Gateway Connect Peer
  final pulumi.Input<Map<String, String>?>? tags,

  /// Identifier of the EC2 Transit Gateway Connect Peer.
  final pulumi.Input<String?>? transitGatewayConnectPeerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetConnectPeerFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetConnectPeerFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'tags': ?tags,
      'transitGatewayConnectPeerId': ?transitGatewayConnectPeerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetConnectPeerFilter.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transitGatewayConnectPeerId: pulumi.decodeOptionalInput(
        map['transitGatewayConnectPeerId'],
        pulumi.decodeString,
      ),
    );
  }
}
