// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'block_public_access_configuration_permitted_public_security_group_rule_range.dart';

/// {@template pulumi_emr_block_public_access_configuration_block_public_access_configuration_args_doc}
/// The set of arguments for BlockPublicAccessConfiguration.
/// {@endtemplate}
/// {@macro pulumi_emr_block_public_access_configuration_block_public_access_configuration_args_doc}
class const BlockPublicAccessConfigurationArgs({
  /// Enable or disable EMR Block Public Access.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<bool> blockPublicSecurityGroupRules,

  /// Configuration block for defining permitted public security group rule port ranges. Can be defined multiple times per resource. Only valid if `blockPublicSecurityGroupRules` is set to `true`.
  final pulumi.Input<
    List<BlockPublicAccessConfigurationPermittedPublicSecurityGroupRuleRange>?
  >?
  permittedPublicSecurityGroupRuleRanges,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blockPublicSecurityGroupRules': blockPublicSecurityGroupRules,
      'permittedPublicSecurityGroupRuleRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              BlockPublicAccessConfigurationPermittedPublicSecurityGroupRuleRange
            >,
            List<Map<String, dynamic>>
          >(
            permittedPublicSecurityGroupRuleRanges,
            (value) =>
                pulumi.Input.encodeList<
                  BlockPublicAccessConfigurationPermittedPublicSecurityGroupRuleRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blockPublicSecurityGroupRules: pulumi.decodeInput(
        map['blockPublicSecurityGroupRules'],
        pulumi.decodeBool,
      ),
      permittedPublicSecurityGroupRuleRanges: pulumi.decodeOptionalInput(
        map['permittedPublicSecurityGroupRuleRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          BlockPublicAccessConfigurationPermittedPublicSecurityGroupRuleRange
              .fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
