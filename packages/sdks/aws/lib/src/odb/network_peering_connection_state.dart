// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_peering_connection_timeouts.dart';

/// Input properties used for looking up and filtering NetworkPeeringConnection resources.
class const NetworkPeeringConnectionState({
  /// ARN of the ODB network peering connection.
  final pulumi.Input<String?>? arn,

  /// Created time of the ODB network peering connection.
  final pulumi.Input<String?>? createdAt,

  /// Display name of the ODB network peering connection. Changing this will force Terraform to create a new resource.
  final pulumi.Input<String?>? displayName,

  /// ARN of the ODB network that initiates the peering connection. Changing this will force Terraform to create a new resource. Either odbNetworkId or odbNetworkArn should be used.
  final pulumi.Input<String?>? odbNetworkArn,

  /// Unique identifier of the ODB network that initiates the peering connection. A sample ID is `odbpcx-abcdefgh12345678`. Changing this will force Terraform to create a new resource.
  final pulumi.Input<String?>? odbNetworkId,

  /// Type of the ODB peering connection.
  final pulumi.Input<String?>? odbPeeringConnectionType,

  /// ARN of the peer network peering connection.
  final pulumi.Input<String?>? peerNetworkArn,

  /// Set of peer network CIDRs. Adding or removing CIDRs is only supported during an update; during create the value is computed by the service.
  final pulumi.Input<List<String>?>? peerNetworkCidrs,

  /// Unique identifier of the ODB peering connection. Changing this will force Terraform to create a new resource. Either odbNetworkId or odbNetworkArn should be used.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? peerNetworkId,

  /// Progress of the ODB network peering connection.
  final pulumi.Input<double?>? percentProgress,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Status of the ODB network peering connection.
  final pulumi.Input<String?>? status,

  /// Reason for the current status of the ODB peering connection.
  final pulumi.Input<String?>? statusReason,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including inherited tags.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<NetworkPeeringConnectionTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'createdAt': ?createdAt,
      'displayName': ?displayName,
      'odbNetworkArn': ?odbNetworkArn,
      'odbNetworkId': ?odbNetworkId,
      'odbPeeringConnectionType': ?odbPeeringConnectionType,
      'peerNetworkArn': ?peerNetworkArn,
      'peerNetworkCidrs': ?peerNetworkCidrs,
      'peerNetworkId': ?peerNetworkId,
      'percentProgress': ?percentProgress,
      'region': ?region,
      'status': ?status,
      'statusReason': ?statusReason,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkPeeringConnectionTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      odbNetworkArn: pulumi.decodeOptionalInput(
        map['odbNetworkArn'],
        pulumi.decodeString,
      ),
      odbNetworkId: pulumi.decodeOptionalInput(
        map['odbNetworkId'],
        pulumi.decodeString,
      ),
      odbPeeringConnectionType: pulumi.decodeOptionalInput(
        map['odbPeeringConnectionType'],
        pulumi.decodeString,
      ),
      peerNetworkArn: pulumi.decodeOptionalInput(
        map['peerNetworkArn'],
        pulumi.decodeString,
      ),
      peerNetworkCidrs: pulumi.decodeOptionalInput(
        map['peerNetworkCidrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      peerNetworkId: pulumi.decodeOptionalInput(
        map['peerNetworkId'],
        pulumi.decodeString,
      ),
      percentProgress: pulumi.decodeOptionalInput(
        map['percentProgress'],
        pulumi.decodeNumber,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      statusReason: pulumi.decodeOptionalInput(
        map['statusReason'],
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
        NetworkPeeringConnectionTimeouts.fromMap,
      ),
    );
  }
}
