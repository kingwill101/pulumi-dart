// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'default_security_group_egress.dart';
import 'default_security_group_ingress.dart';

/// Input properties used for looking up and filtering DefaultSecurityGroup resources.
class const DefaultSecurityGroupState({
  /// ARN of the security group.
  final pulumi.Input<String?>? arn,

  /// Description of the security group.
  final pulumi.Input<String?>? description,

  /// Configuration block. Detailed below.
  final pulumi.Input<List<DefaultSecurityGroupEgress>?>? egress,

  /// Configuration block. Detailed below.
  final pulumi.Input<List<DefaultSecurityGroupIngress>?>? ingress,

  /// Name of the security group.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? namePrefix,

  /// Owner ID.
  final pulumi.Input<String?>? ownerId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<bool?>? revokeRulesOnDelete,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// VPC ID. **Note that changing the `vpcId` will _not_ restore any default security group rules that were modified, added, or removed.** It will be left in its current state.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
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
      'name': ?name,
      'namePrefix': ?namePrefix,
      'ownerId': ?ownerId,
      'region': ?region,
      'revokeRulesOnDelete': ?revokeRulesOnDelete,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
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
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptionalInput(
        map['namePrefix'],
        pulumi.decodeString,
      ),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      revokeRulesOnDelete: pulumi.decodeOptionalInput(
        map['revokeRulesOnDelete'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
