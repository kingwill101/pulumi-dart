// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_wafv2_get_managed_rule_group_get_managed_rule_group_args_doc}
/// Arguments for getManagedRuleGroup.
/// {@endtemplate}
/// {@macro pulumi_wafv2_get_managed_rule_group_get_managed_rule_group_args_doc}
class const GetManagedRuleGroupArgs({
  /// Managed rule group name.
  required final pulumi.Input<String> name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Whether this is for a global resource type, such as a Amazon CloudFront distribution. For an AWS Amplify application, use `CLOUDFRONT`. Valid values: `CLOUDFRONT`, `REGIONAL`.
  required final pulumi.Input<String> scope,

  /// Managed rule group vendor name.
  required final pulumi.Input<String> vendorName,

  /// Version of the rule group.
  final pulumi.Input<String?>? versionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'region': ?region,
      'scope': scope,
      'vendorName': vendorName,
      'versionName': ?versionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      vendorName: pulumi.decodeInput(map['vendorName'], pulumi.decodeString),
      versionName: pulumi.decodeOptionalInput(
        map['versionName'],
        pulumi.decodeString,
      ),
    );
  }
}
