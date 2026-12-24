// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_peering_connection_accepter_accepter.dart';
import 'vpc_peering_connection_accepter_requester.dart';

/// {@template pulumi_ec2_vpc_peering_connection_accepter_vpc_peering_connection_accepter_args_doc}
/// The set of arguments for VpcPeeringConnectionAccepter.
/// {@endtemplate}
/// {@macro pulumi_ec2_vpc_peering_connection_accepter_vpc_peering_connection_accepter_args_doc}
class const VpcPeeringConnectionAccepterArgs({
  /// Configuration block for [VPC Peering Connection](https://docs.aws.amazon.com/vpc/latest/peering/what-is-vpc-peering.html) options to set for the VPC that accepts the peering connection (a maximum of one). See `accepter` Block below.
  final pulumi.Input<VpcPeeringConnectionAccepterAccepter?>? accepter,

  /// Whether or not to accept the peering request. Defaults to `false`.
  final pulumi.Input<bool?>? autoAccept,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block for [VPC Peering Connection](https://docs.aws.amazon.com/vpc/latest/peering/what-is-vpc-peering.html) options to set for the VPC that requests the peering connection (a maximum of one). See `requester` Block below.
  final pulumi.Input<VpcPeeringConnectionAccepterRequester?>? requester,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// VPC Peering Connection ID to manage.
  required final pulumi.Input<String> vpcPeeringConnectionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accepter':
          ?pulumi.Input.mapOptionalInputValue<
            VpcPeeringConnectionAccepterAccepter,
            Map<String, dynamic>
          >(accepter, (value) => value.toMap()),
      'autoAccept': ?autoAccept,
      'region': ?region,
      'requester':
          ?pulumi.Input.mapOptionalInputValue<
            VpcPeeringConnectionAccepterRequester,
            Map<String, dynamic>
          >(requester, (value) => value.toMap()),
      'tags': ?tags,
      'vpcPeeringConnectionId': vpcPeeringConnectionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accepter: pulumi.decodeOptionalObjectInput(
        map['accepter'],
        VpcPeeringConnectionAccepterAccepter.fromMap,
      ),
      autoAccept: pulumi.decodeOptionalInput(
        map['autoAccept'],
        pulumi.decodeBool,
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
      vpcPeeringConnectionId: pulumi.decodeInput(
        map['vpcPeeringConnectionId'],
        pulumi.decodeString,
      ),
    );
  }
}
