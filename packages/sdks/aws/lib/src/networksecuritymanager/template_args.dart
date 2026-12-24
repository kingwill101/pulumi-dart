// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networksecuritymanager_template_template_args_doc}
/// The set of arguments for Template.
/// {@endtemplate}
/// {@macro pulumi_networksecuritymanager_template_template_args_doc}
class const TemplateArgs({
  /// Description of the template.
  final pulumi.Input<String?>? description,

  /// Firewall type of the template. Valid values: `WAF`, `IGW_FIREWALL`.
  required final pulumi.Input<String> firewallType,

  /// Whether to publish the template. When `true`, the template is saved in the published (`ACTIVE`) state. When `false`, it is saved as a draft (`DRAFT`); for a published template, the draft is saved on top of the published version. Defaults to `true`.
  final pulumi.Input<bool?>? isPublished,

  /// Name of the template.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Ordered list of ARNs of the rules to associate with the template. Specify 1 to 50 rules. Each rule can be associated only once.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<List<String>> ruleArns,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'firewallType': firewallType,
      'isPublished': ?isPublished,
      'name': ?name,
      'region': ?region,
      'ruleArns': ruleArns,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      firewallType: pulumi.decodeInput(
        map['firewallType'],
        pulumi.decodeString,
      ),
      isPublished: pulumi.decodeOptionalInput(
        map['isPublished'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      ruleArns: pulumi.decodeInput(
        map['ruleArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
