// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_security_group_rule_filter.dart';

/// {@template pulumi_vpc_get_security_group_rule_get_security_group_rule_args_doc}
/// Arguments for getSecurityGroupRule.
/// {@endtemplate}
/// {@macro pulumi_vpc_get_security_group_rule_get_security_group_rule_args_doc}
class const GetSecurityGroupRuleArgs({
  /// Configuration block(s) for filtering. Detailed below.
  final pulumi.Input<List<GetSecurityGroupRuleFilter>?>? filters,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the security group rule to select.
  final pulumi.Input<String?>? securityGroupRuleId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetSecurityGroupRuleFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecurityGroupRuleFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'securityGroupRuleId': ?securityGroupRuleId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetSecurityGroupRuleFilter.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      securityGroupRuleId: pulumi.decodeOptionalInput(
        map['securityGroupRuleId'],
        pulumi.decodeString,
      ),
    );
  }
}
