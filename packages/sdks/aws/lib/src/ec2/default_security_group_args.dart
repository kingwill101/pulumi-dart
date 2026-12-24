// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'default_security_group_egress.dart';
import 'default_security_group_ingress.dart';

/// {@template pulumi_ec2_default_security_group_default_security_group_args_doc}
/// The set of arguments for DefaultSecurityGroup.
/// {@endtemplate}
/// {@macro pulumi_ec2_default_security_group_default_security_group_args_doc}
class const DefaultSecurityGroupArgs({
  /// Configuration block. Detailed below.
  final pulumi.Input<List<DefaultSecurityGroupEgress>?>? egress,

  /// Configuration block. Detailed below.
  final pulumi.Input<List<DefaultSecurityGroupIngress>?>? ingress,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<bool?>? revokeRulesOnDelete,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// VPC ID. **Note that changing the `vpcId` will _not_ restore any default security group rules that were modified, added, or removed.** It will be left in its current state.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'egress':
          ?pulumi.Input.mapOptionalInputValue<
            List<DefaultSecurityGroupEgress>,
            List<Map<String, dynamic>>
          >(
            egress,
            (value) =>
                pulumi.Input.encodeList<
                  DefaultSecurityGroupEgress,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ingress':
          ?pulumi.Input.mapOptionalInputValue<
            List<DefaultSecurityGroupIngress>,
            List<Map<String, dynamic>>
          >(
            ingress,
            (value) =>
                pulumi.Input.encodeList<
                  DefaultSecurityGroupIngress,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'revokeRulesOnDelete': ?revokeRulesOnDelete,
      'tags': ?tags,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      egress: pulumi.decodeOptionalInput(
        map['egress'],
        (value) =>
            pulumi.decodeObjectList(value, DefaultSecurityGroupEgress.fromMap),
      ),
      ingress: pulumi.decodeOptionalInput(
        map['ingress'],
        (value) =>
            pulumi.decodeObjectList(value, DefaultSecurityGroupIngress.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      revokeRulesOnDelete: pulumi.decodeOptionalInput(
        map['revokeRulesOnDelete'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
