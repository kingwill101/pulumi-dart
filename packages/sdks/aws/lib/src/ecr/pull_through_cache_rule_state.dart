// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering PullThroughCacheRule resources.
class const PullThroughCacheRuleState({
  /// ARN of the Secret which will be used to authenticate against the registry.
  final pulumi.Input<String?>? credentialArn,

  /// The ARN of the IAM role associated with the pull through cache rule. Must be specified if the upstream registry is a cross-account ECR private registry. See [AWS Document - Setting up permissions for cross-account ECR to ECR PTC](https://docs.aws.amazon.com/AmazonECR/latest/userguide/pull-through-cache-private.html).
  final pulumi.Input<String?>? customRoleArn,

  /// The repository name prefix to use when caching images from the source registry. Use `ROOT` as the prefix to apply a template to all repositories in your registry that don't have an associated pull through cache rule.
  final pulumi.Input<String?>? ecrRepositoryPrefix,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The registry ID where the repository was created.
  final pulumi.Input<String?>? registryId,

  /// The registry URL of the upstream registry to use as the source.
  final pulumi.Input<String?>? upstreamRegistryUrl,

  /// The upstream repository prefix associated with the pull through cache rule. Used if the upstream registry is an ECR private registry. If not specified, it's set to `ROOT`, which allows matching with any upstream repository. See [AWS Document - Customizing repository prefixes for ECR to ECR pull through cache](https://docs.aws.amazon.com/AmazonECR/latest/userguide/pull-through-cache-private-wildcards.html).
  final pulumi.Input<String?>? upstreamRepositoryPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentialArn': ?credentialArn,
      'customRoleArn': ?customRoleArn,
      'ecrRepositoryPrefix': ?ecrRepositoryPrefix,
      'region': ?region,
      'registryId': ?registryId,
      'upstreamRegistryUrl': ?upstreamRegistryUrl,
      'upstreamRepositoryPrefix': ?upstreamRepositoryPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentialArn: pulumi.decodeOptionalInput(
        map['credentialArn'],
        pulumi.decodeString,
      ),
      customRoleArn: pulumi.decodeOptionalInput(
        map['customRoleArn'],
        pulumi.decodeString,
      ),
      ecrRepositoryPrefix: pulumi.decodeOptionalInput(
        map['ecrRepositoryPrefix'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      registryId: pulumi.decodeOptionalInput(
        map['registryId'],
        pulumi.decodeString,
      ),
      upstreamRegistryUrl: pulumi.decodeOptionalInput(
        map['upstreamRegistryUrl'],
        pulumi.decodeString,
      ),
      upstreamRepositoryPrefix: pulumi.decodeOptionalInput(
        map['upstreamRepositoryPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
