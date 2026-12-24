// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_peering_connection_accepter_accepter.dart';
import 'vpc_peering_connection_accepter_requester.dart';

/// Input properties used for looking up and filtering VpcPeeringConnectionAccepter resources.
class const VpcPeeringConnectionAccepterState({
  /// Status of the VPC Peering Connection request.
  final pulumi.Input<String?>? acceptStatus,

  /// Configuration block for [VPC Peering Connection](https://docs.aws.amazon.com/vpc/latest/peering/what-is-vpc-peering.html) options to set for the VPC that accepts the peering connection (a maximum of one). See `accepter` Block below.
  final pulumi.Input<VpcPeeringConnectionAccepterAccepter?>? accepter,

  /// Whether or not to accept the peering request. Defaults to `false`.
  final pulumi.Input<bool?>? autoAccept,

  /// AWS account ID of the owner of the requester VPC.
  final pulumi.Input<String?>? peerOwnerId,

  /// Region of the accepter VPC.
  final pulumi.Input<String?>? peerRegion,

  /// ID of the requester VPC.
  final pulumi.Input<String?>? peerVpcId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block for [VPC Peering Connection](https://docs.aws.amazon.com/vpc/latest/peering/what-is-vpc-peering.html) options to set for the VPC that requests the peering connection (a maximum of one). See `requester` Block below.
  final pulumi.Input<VpcPeeringConnectionAccepterRequester?>? requester,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// ID of the accepter VPC.
  final pulumi.Input<String?>? vpcId,

  /// VPC Peering Connection ID to manage.
  final pulumi.Input<String?>? vpcPeeringConnectionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptStatus': ?acceptStatus,
      'accepter':
          ?pulumi.Input.mapOptionalInputValue<
            VpcPeeringConnectionAccepterAccepter,
            Map<String, dynamic>
          >(accepter, (value) => value.toMap()),
      'autoAccept': ?autoAccept,
      'peerOwnerId': ?peerOwnerId,
      'peerRegion': ?peerRegion,
      'peerVpcId': ?peerVpcId,
      'region': ?region,
      'requester':
          ?pulumi.Input.mapOptionalInputValue<
            VpcPeeringConnectionAccepterRequester,
            Map<String, dynamic>
          >(requester, (value) => value.toMap()),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'vpcId': ?vpcId,
      'vpcPeeringConnectionId': ?vpcPeeringConnectionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptStatus: pulumi.decodeOptionalInput(
        map['acceptStatus'],
        pulumi.decodeString,
      ),
      accepter: pulumi.decodeOptionalObjectInput(
        map['accepter'],
        VpcPeeringConnectionAccepterAccepter.fromMap,
      ),
      autoAccept: pulumi.decodeOptionalInput(
        map['autoAccept'],
        pulumi.decodeBool,
      ),
      peerOwnerId: pulumi.decodeOptionalInput(
        map['peerOwnerId'],
        pulumi.decodeString,
      ),
      peerRegion: pulumi.decodeOptionalInput(
        map['peerRegion'],
        pulumi.decodeString,
      ),
      peerVpcId: pulumi.decodeOptionalInput(
        map['peerVpcId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      requester: pulumi.decodeOptionalObjectInput(
        map['requester'],
        VpcPeeringConnectionAccepterRequester.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
      vpcPeeringConnectionId: pulumi.decodeOptionalInput(
        map['vpcPeeringConnectionId'],
        pulumi.decodeString,
      ),
    );
  }
}
