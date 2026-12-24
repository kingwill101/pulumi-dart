// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'input_security_group_whitelist_rule.dart';

/// {@template pulumi_medialive_input_security_group_input_security_group_args_doc}
/// The set of arguments for InputSecurityGroup.
/// {@endtemplate}
/// {@macro pulumi_medialive_input_security_group_input_security_group_args_doc}
class const InputSecurityGroupArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Whitelist rules. See `whitelistRules` Block for more details.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<List<InputSecurityGroupWhitelistRule>>
  whitelistRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'tags': ?tags,
      'whitelistRules':
          pulumi.Input.mapInputValue<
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
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      whitelistRules: pulumi.decodeInput(
        map['whitelistRules'],
        (value) => pulumi.decodeObjectList(
          value,
          InputSecurityGroupWhitelistRule.fromMap,
        ),
      ),
    );
  }
}
