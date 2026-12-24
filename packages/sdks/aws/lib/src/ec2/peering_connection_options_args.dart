// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'peering_connection_options_accepter.dart';
import 'peering_connection_options_requester.dart';

/// {@template pulumi_ec2_peering_connection_options_peering_connection_options_args_doc}
/// The set of arguments for PeeringConnectionOptions.
/// {@endtemplate}
/// {@macro pulumi_ec2_peering_connection_options_peering_connection_options_args_doc}
class const PeeringConnectionOptionsArgs({
  /// Configuration block for [VPC Peering Connection](https://docs.aws.amazon.com/vpc/latest/peering/what-is-vpc-peering.html) options to set for the VPC that accepts the peering connection (a maximum of one). See `accepter` Block below.
  final pulumi.Input<PeeringConnectionOptionsAccepter?>? accepter,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block for [VPC Peering Connection](https://docs.aws.amazon.com/vpc/latest/peering/what-is-vpc-peering.html) options to set for the VPC that requests the peering connection (a maximum of one). See `requester` Block below.
  final pulumi.Input<PeeringConnectionOptionsRequester?>? requester,

  /// ID of the requester VPC peering connection.
  required final pulumi.Input<String> vpcPeeringConnectionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accepter':
          ?pulumi.Input.mapOptionalInputValue<
            PeeringConnectionOptionsAccepter,
            Map<String, dynamic>
          >(accepter, (value) => value.toMap()),
      'region': ?region,
      'requester':
          ?pulumi.Input.mapOptionalInputValue<
            PeeringConnectionOptionsRequester,
            Map<String, dynamic>
          >(requester, (value) => value.toMap()),
      'vpcPeeringConnectionId': vpcPeeringConnectionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accepter: pulumi.decodeOptionalObjectInput(
        map['accepter'],
        PeeringConnectionOptionsAccepter.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      requester: pulumi.decodeOptionalObjectInput(
        map['requester'],
        PeeringConnectionOptionsRequester.fromMap,
      ),
      vpcPeeringConnectionId: pulumi.decodeInput(
        map['vpcPeeringConnectionId'],
        pulumi.decodeString,
      ),
    );
  }
}
