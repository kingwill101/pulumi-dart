// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getPullThroughCacheRule.
class const GetPullThroughCacheRuleResult({
  /// ARN of the Secret which will be used to authenticate against the registry.
  final String? credentialArn,

  /// The ARN of the IAM role associated with the pull through cache rule. Used if the upstream registry is a cross-account ECR private registry.
  final String? customRoleArn,
  final String? ecrRepositoryPrefix,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,

  /// The registry ID where the repository was created.
  final String? registryId,

  /// The registry URL of the upstream registry to use as the source.
  final String? upstreamRegistryUrl,

  /// The upstream repository prefix associated with the pull through cache rule.
  final String? upstreamRepositoryPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentialArn': ?credentialArn,
      'customRoleArn': ?customRoleArn,
      'ecrRepositoryPrefix': ?ecrRepositoryPrefix,
      'id': ?id,
      'region': ?region,
      'registryId': ?registryId,
      'upstreamRegistryUrl': ?upstreamRegistryUrl,
      'upstreamRepositoryPrefix': ?upstreamRepositoryPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentialArn: pulumi.decodeOptional(
        map['credentialArn'],
        pulumi.decodeString,
      ),
      customRoleArn: pulumi.decodeOptional(
        map['customRoleArn'],
        pulumi.decodeString,
      ),
      ecrRepositoryPrefix: pulumi.decodeOptional(
        map['ecrRepositoryPrefix'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      registryId: pulumi.decodeOptional(map['registryId'], pulumi.decodeString),
      upstreamRegistryUrl: pulumi.decodeOptional(
        map['upstreamRegistryUrl'],
        pulumi.decodeString,
      ),
      upstreamRepositoryPrefix: pulumi.decodeOptional(
        map['upstreamRepositoryPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
