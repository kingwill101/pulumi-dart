// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getNetworkPeeringConnection.
class const GetNetworkPeeringConnectionResult({
  /// ARN for the  ODB network peering connection.
  final String? arn,

  /// Created time of the ODB network peering connection.
  final String? createdAt,

  /// Display name of the ODB network peering connection.
  final String? displayName,
  final String? id,

  /// ARN of the ODB network peering connection.
  final String? odbNetworkArn,

  /// Type of the ODB peering connection.
  final String? odbPeeringConnectionType,

  /// ARN of the peer network peering connection.
  final String? peerNetworkArn,

  /// Set of peer network cidrs.
  final List<String>? peerNetworkCidrs,

  /// Progress of the ODB network peering connection.
  final double? percentProgress,
  final String? region,

  /// Status of the ODB network peering connection.
  final String? status,

  /// Status of the ODB network peering connection.
  final String? statusReason,

  /// Tags applied to the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'createdAt': ?createdAt,
      'displayName': ?displayName,
      'id': ?id,
      'odbNetworkArn': ?odbNetworkArn,
      'odbPeeringConnectionType': ?odbPeeringConnectionType,
      'peerNetworkArn': ?peerNetworkArn,
      'peerNetworkCidrs': ?peerNetworkCidrs,
      'percentProgress': ?percentProgress,
      'region': ?region,
      'status': ?status,
      'statusReason': ?statusReason,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      odbNetworkArn: pulumi.decodeOptional(
        map['odbNetworkArn'],
        pulumi.decodeString,
      ),
      odbPeeringConnectionType: pulumi.decodeOptional(
        map['odbPeeringConnectionType'],
        pulumi.decodeString,
      ),
      peerNetworkArn: pulumi.decodeOptional(
        map['peerNetworkArn'],
        pulumi.decodeString,
      ),
      peerNetworkCidrs: pulumi.decodeOptional(
        map['peerNetworkCidrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      percentProgress: pulumi.decodeOptional(
        map['percentProgress'],
        pulumi.decodeNumber,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      statusReason: pulumi.decodeOptional(
        map['statusReason'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
