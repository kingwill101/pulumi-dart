// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_peering_connection_timeouts.dart';

/// {@template pulumi_odb_network_peering_connection_network_peering_connection_args_doc}
/// The set of arguments for NetworkPeeringConnection.
/// {@endtemplate}
/// {@macro pulumi_odb_network_peering_connection_network_peering_connection_args_doc}
class const NetworkPeeringConnectionArgs({
  /// Display name of the ODB network peering connection. Changing this will force Terraform to create a new resource.
  required final pulumi.Input<String> displayName,

  /// ARN of the ODB network that initiates the peering connection. Changing this will force Terraform to create a new resource. Either odbNetworkId or odbNetworkArn should be used.
  final pulumi.Input<String?>? odbNetworkArn,

  /// Unique identifier of the ODB network that initiates the peering connection. A sample ID is `odbpcx-abcdefgh12345678`. Changing this will force Terraform to create a new resource.
  final pulumi.Input<String?>? odbNetworkId,

  /// Set of peer network CIDRs. Adding or removing CIDRs is only supported during an update; during create the value is computed by the service.
  final pulumi.Input<List<String>?>? peerNetworkCidrs,

  /// Unique identifier of the ODB peering connection. Changing this will force Terraform to create a new resource. Either odbNetworkId or odbNetworkArn should be used.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> peerNetworkId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<NetworkPeeringConnectionTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'odbNetworkArn': ?odbNetworkArn,
      'odbNetworkId': ?odbNetworkId,
      'peerNetworkCidrs': ?peerNetworkCidrs,
      'peerNetworkId': peerNetworkId,
      'region': ?region,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkPeeringConnectionTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      odbNetworkArn: pulumi.decodeOptionalInput(
        map['odbNetworkArn'],
        pulumi.decodeString,
      ),
      odbNetworkId: pulumi.decodeOptionalInput(
        map['odbNetworkId'],
        pulumi.decodeString,
      ),
      peerNetworkCidrs: pulumi.decodeOptionalInput(
        map['peerNetworkCidrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      peerNetworkId: pulumi.decodeInput(
        map['peerNetworkId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        NetworkPeeringConnectionTimeouts.fromMap,
      ),
    );
  }
}
