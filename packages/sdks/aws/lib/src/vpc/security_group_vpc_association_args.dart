// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_group_vpc_association_timeouts.dart';

/// {@template pulumi_vpc_security_group_vpc_association_security_group_vpc_association_args_doc}
/// The set of arguments for SecurityGroupVpcAssociation.
/// {@endtemplate}
/// {@macro pulumi_vpc_security_group_vpc_association_security_group_vpc_association_args_doc}
class const SecurityGroupVpcAssociationArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the security group.
  required final pulumi.Input<String> securityGroupId,
  final pulumi.Input<SecurityGroupVpcAssociationTimeouts?>? timeouts,

  /// ID of the VPC to make the association with.
  required final pulumi.Input<String> vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'securityGroupId': securityGroupId,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityGroupVpcAssociationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'vpcId': vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      securityGroupId: pulumi.decodeInput(
        map['securityGroupId'],
        pulumi.decodeString,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        SecurityGroupVpcAssociationTimeouts.fromMap,
      ),
      vpcId: pulumi.decodeInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
