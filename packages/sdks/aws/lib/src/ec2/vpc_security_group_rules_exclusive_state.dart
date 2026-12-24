// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering VpcSecurityGroupRulesExclusive resources.
class const VpcSecurityGroupRulesExclusiveState({
  /// Egress rule IDs.
  final pulumi.Input<List<String>?>? egressRuleIds,

  /// Ingress rule IDs.
  final pulumi.Input<List<String>?>? ingressRuleIds,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the security group.
  final pulumi.Input<String?>? securityGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'egressRuleIds': ?egressRuleIds,
      'ingressRuleIds': ?ingressRuleIds,
      'region': ?region,
      'securityGroupId': ?securityGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      egressRuleIds: pulumi.decodeOptionalInput(
        map['egressRuleIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ingressRuleIds: pulumi.decodeOptionalInput(
        map['ingressRuleIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      securityGroupId: pulumi.decodeOptionalInput(
        map['securityGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
