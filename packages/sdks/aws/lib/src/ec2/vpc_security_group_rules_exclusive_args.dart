// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_vpc_security_group_rules_exclusive_vpc_security_group_rules_exclusive_args_doc}
/// The set of arguments for VpcSecurityGroupRulesExclusive.
/// {@endtemplate}
/// {@macro pulumi_ec2_vpc_security_group_rules_exclusive_vpc_security_group_rules_exclusive_args_doc}
class const VpcSecurityGroupRulesExclusiveArgs({
  /// Egress rule IDs.
  required final pulumi.Input<List<String>> egressRuleIds,

  /// Ingress rule IDs.
  required final pulumi.Input<List<String>> ingressRuleIds,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the security group.
  required final pulumi.Input<String> securityGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'egressRuleIds': egressRuleIds,
      'ingressRuleIds': ingressRuleIds,
      'region': ?region,
      'securityGroupId': securityGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      egressRuleIds: pulumi.decodeInput(
        map['egressRuleIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ingressRuleIds: pulumi.decodeInput(
        map['ingressRuleIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      securityGroupId: pulumi.decodeInput(
        map['securityGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
