// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_wafv2_get_regex_pattern_set_get_regex_pattern_set_args_doc}
/// Arguments for getRegexPatternSet.
/// {@endtemplate}
/// {@macro pulumi_wafv2_get_regex_pattern_set_get_regex_pattern_set_args_doc}
class const GetRegexPatternSetArgs({
  /// Name of the WAFv2 Regex Pattern Set.
  required final pulumi.Input<String> name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Whether this is for an AWS CloudFront distribution or for a regional application. Valid values are `CLOUDFRONT` or `REGIONAL`. To work with CloudFront, you must also specify the region `us-east-1` (N. Virginia) on the AWS provider.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'region': ?region, 'scope': scope};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
