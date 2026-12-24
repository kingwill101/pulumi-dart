// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'input_security_group_whitelist_rule.dart';

/// Input properties used for looking up and filtering InputSecurityGroup resources.
class const InputSecurityGroupState({
  /// ARN of the InputSecurityGroup.
  final pulumi.Input<String?>? arn,

  /// List of inputs currently using this InputSecurityGroup.
  final pulumi.Input<List<String>?>? inputs,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Whitelist rules. See `whitelistRules` Block for more details.
  ///
  /// The following arguments are optional:
  final pulumi.Input<List<InputSecurityGroupWhitelistRule>?>? whitelistRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'inputs': ?inputs,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'whitelistRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<InputSecurityGroupWhitelistRule>,
            List<Map<String, dynamic>>
          >(
            whitelistRules,
            (value) =>
                pulumi.Input.encodeList<
                  InputSecurityGroupWhitelistRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      inputs: pulumi.decodeOptionalInput(
        map['inputs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      whitelistRules: pulumi.decodeOptionalInput(
        map['whitelistRules'],
        (value) => pulumi.decodeObjectList(
          value,
          InputSecurityGroupWhitelistRule.fromMap,
        ),
      ),
    );
  }
}
