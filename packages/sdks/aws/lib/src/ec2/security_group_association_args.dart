// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_security_group_association_security_group_association_args_doc}
/// The set of arguments for SecurityGroupAssociation.
/// {@endtemplate}
/// {@macro pulumi_ec2_security_group_association_security_group_association_args_doc}
class const SecurityGroupAssociationArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Whether this association should replace the association with the VPC's default security group that is created when no security groups are specified during VPC endpoint creation. At most 1 association per-VPC endpoint should be configured with `replaceDefaultAssociation = true`. `false` should be used when importing resources.
  final pulumi.Input<bool?>? replaceDefaultAssociation,

  /// ID of the security group to be associated with the VPC endpoint.
  required final pulumi.Input<String> securityGroupId,

  /// ID of the VPC endpoint with which the security group will be associated.
  required final pulumi.Input<String> vpcEndpointId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'replaceDefaultAssociation': ?replaceDefaultAssociation,
      'securityGroupId': securityGroupId,
      'vpcEndpointId': vpcEndpointId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      replaceDefaultAssociation: pulumi.decodeOptionalInput(
        map['replaceDefaultAssociation'],
        pulumi.decodeBool,
      ),
      securityGroupId: pulumi.decodeInput(
        map['securityGroupId'],
        pulumi.decodeString,
      ),
      vpcEndpointId: pulumi.decodeInput(
        map['vpcEndpointId'],
        pulumi.decodeString,
      ),
    );
  }
}
