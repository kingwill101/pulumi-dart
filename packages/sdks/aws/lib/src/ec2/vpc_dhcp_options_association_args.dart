// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_vpc_dhcp_options_association_vpc_dhcp_options_association_args_doc}
/// The set of arguments for VpcDhcpOptionsAssociation.
/// {@endtemplate}
/// {@macro pulumi_ec2_vpc_dhcp_options_association_vpc_dhcp_options_association_args_doc}
class const VpcDhcpOptionsAssociationArgs({
  /// ID of the DHCP Options Set to associate to the VPC.
  required final pulumi.Input<String> dhcpOptionsId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the VPC to which we would like to associate a DHCP Options Set.
  ///
  /// &gt; **Note:** Only one DHCP Options Set can be associated to a given VPC. Removing the association automatically sets AWS's `default` DHCP Options Set to the VPC.
  required final pulumi.Input<String> vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dhcpOptionsId': dhcpOptionsId,
      'region': ?region,
      'vpcId': vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dhcpOptionsId: pulumi.decodeInput(
        map['dhcpOptionsId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      vpcId: pulumi.decodeInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
