// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustTunnelCloudflaredRouteFilter({
  /// Optional remark describing the route.
  required final pulumi.Input<String> comment,

  /// If provided, include only resources that were created (and not deleted) before this time. URL encoded.
  final pulumi.Input<String?>? existedAt,

  /// If `true`, only include deleted routes. If `false`, exclude deleted routes. If empty, all routes will be included.
  final pulumi.Input<bool?>? isDeleted,

  /// If set, only list routes that are contained within this IP range.
  final pulumi.Input<String?>? networkSubset,

  /// If set, only list routes that contain this IP range.
  final pulumi.Input<String?>? networkSuperset,

  /// The types of tunnels to filter by, separated by commas.
  final pulumi.Input<List<String>?>? tunTypes,

  /// UUID of the tunnel.
  final pulumi.Input<String?>? tunnelId,

  /// UUID of the virtual network.
  final pulumi.Input<String?>? virtualNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comment': comment,
      'existedAt': ?existedAt,
      'isDeleted': ?isDeleted,
      'networkSubset': ?networkSubset,
      'networkSuperset': ?networkSuperset,
      'tunTypes': ?tunTypes,
      'tunnelId': ?tunnelId,
      'virtualNetworkId': ?virtualNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comment: pulumi.decodeInput(map['comment'], pulumi.decodeString),
      existedAt: pulumi.decodeOptionalInput(
        map['existedAt'],
        pulumi.decodeString,
      ),
      isDeleted: pulumi.decodeOptionalInput(
        map['isDeleted'],
        pulumi.decodeBool,
      ),
      networkSubset: pulumi.decodeOptionalInput(
        map['networkSubset'],
        pulumi.decodeString,
      ),
      networkSuperset: pulumi.decodeOptionalInput(
        map['networkSuperset'],
        pulumi.decodeString,
      ),
      tunTypes: pulumi.decodeOptionalInput(
        map['tunTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tunnelId: pulumi.decodeOptionalInput(
        map['tunnelId'],
        pulumi.decodeString,
      ),
      virtualNetworkId: pulumi.decodeOptionalInput(
        map['virtualNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}
