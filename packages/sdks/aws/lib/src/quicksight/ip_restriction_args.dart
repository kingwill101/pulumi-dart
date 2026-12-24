// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_quicksight_ip_restriction_ip_restriction_args_doc}
/// The set of arguments for IpRestriction.
/// {@endtemplate}
/// {@macro pulumi_quicksight_ip_restriction_ip_restriction_args_doc}
class const IpRestrictionArgs({
  /// AWS account ID. Defaults to automatically determined account ID of the Terraform AWS provider.
  final pulumi.Input<String?>? awsAccountId,

  /// Whether IP rules are turned on.
  required final pulumi.Input<bool> enabled,

  /// Map of allowed IPv4 CIDR ranges and descriptions.
  final pulumi.Input<Map<String, String>?>? ipRestrictionRuleMap,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of allowed VPC endpoint IDs and descriptions.
  final pulumi.Input<Map<String, String>?>? vpcEndpointIdRestrictionRuleMap,

  /// Map of VPC IDs and descriptions. Traffic from all VPC endpoints that are present in the specified VPC is allowed.
  final pulumi.Input<Map<String, String>?>? vpcIdRestrictionRuleMap,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsAccountId': ?awsAccountId,
      'enabled': enabled,
      'ipRestrictionRuleMap': ?ipRestrictionRuleMap,
      'region': ?region,
      'vpcEndpointIdRestrictionRuleMap': ?vpcEndpointIdRestrictionRuleMap,
      'vpcIdRestrictionRuleMap': ?vpcIdRestrictionRuleMap,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsAccountId: pulumi.decodeOptionalInput(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      ipRestrictionRuleMap: pulumi.decodeOptionalInput(
        map['ipRestrictionRuleMap'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      vpcEndpointIdRestrictionRuleMap: pulumi.decodeOptionalInput(
        map['vpcEndpointIdRestrictionRuleMap'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcIdRestrictionRuleMap: pulumi.decodeOptionalInput(
        map['vpcIdRestrictionRuleMap'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
