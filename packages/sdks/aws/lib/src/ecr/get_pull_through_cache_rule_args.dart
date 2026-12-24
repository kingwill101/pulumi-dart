// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ecr_get_pull_through_cache_rule_get_pull_through_cache_rule_args_doc}
/// Arguments for getPullThroughCacheRule.
/// {@endtemplate}
/// {@macro pulumi_ecr_get_pull_through_cache_rule_get_pull_through_cache_rule_args_doc}
class const GetPullThroughCacheRuleArgs({
  /// The repository name prefix to use when caching images from the source registry.
  required final pulumi.Input<String> ecrRepositoryPrefix,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ecrRepositoryPrefix': ecrRepositoryPrefix,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ecrRepositoryPrefix: pulumi.decodeInput(
        map['ecrRepositoryPrefix'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
