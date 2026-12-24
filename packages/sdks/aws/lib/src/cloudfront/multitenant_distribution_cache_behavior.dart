// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'multitenant_distribution_cache_behavior_allowed_methods.dart';
import 'multitenant_distribution_cache_behavior_function_association.dart';
import 'multitenant_distribution_cache_behavior_lambda_function_association.dart';
import 'multitenant_distribution_cache_behavior_trusted_key_groups.dart';

class const MultitenantDistributionCacheBehavior({
  /// Controls which HTTP methods CloudFront processes and forwards to your Amazon S3 bucket or your custom origin.
  required final pulumi.Input<
    MultitenantDistributionCacheBehaviorAllowedMethods
  >
  allowedMethods,

  /// Unique identifier of the cache policy that is attached to the cache behavior.
  final pulumi.Input<String?>? cachePolicyId,

  /// Whether you want CloudFront to automatically compress content for web requests that include `Accept-Encoding: gzip` in the request header. Default: `false`.
  final pulumi.Input<bool?>? compress,

  /// Field level encryption configuration ID.
  final pulumi.Input<String?>? fieldLevelEncryptionId,

  /// Configuration block for CloudFront Functions associations. See Function Association below.
  final pulumi.Input<
    List<MultitenantDistributionCacheBehaviorFunctionAssociation>?
  >?
  functionAssociations,

  /// Configuration block for Lambda@Edge associations. See Lambda Function Association below.
  final pulumi.Input<
    List<MultitenantDistributionCacheBehaviorLambdaFunctionAssociation>?
  >?
  lambdaFunctionAssociations,

  /// Unique identifier of the origin request policy that is attached to the behavior.
  final pulumi.Input<String?>? originRequestPolicyId,

  /// Pattern that specifies which requests you want this cache behavior to apply to.
  required final pulumi.Input<String> pathPattern,

  /// ARN of the real-time log configuration that is attached to this cache behavior.
  final pulumi.Input<String?>? realtimeLogConfigArn,

  /// Identifier for a response headers policy.
  final pulumi.Input<String?>? responseHeadersPolicyId,

  /// Value of ID for the origin that you want CloudFront to route requests to when a request matches the path pattern either for a cache behavior or for the default cache behavior.
  required final pulumi.Input<String> targetOriginId,

  /// List of key group IDs that CloudFront can use to validate signed URLs or signed cookies.
  final pulumi.Input<MultitenantDistributionCacheBehaviorTrustedKeyGroups?>?
  trustedKeyGroups,

  /// Use this element to specify the protocol that users can use to access the files in the origin specified by TargetOriginId when a request matches the path pattern in PathPattern. One of `allow-all`, `https-only`, or `redirect-to-https`.
  required final pulumi.Input<String> viewerProtocolPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedMethods':
          pulumi.Input.mapInputValue<
            MultitenantDistributionCacheBehaviorAllowedMethods,
            Map<String, dynamic>
          >(allowedMethods, (value) => value.toMap()),
      'cachePolicyId': ?cachePolicyId,
      'compress': ?compress,
      'fieldLevelEncryptionId': ?fieldLevelEncryptionId,
      'functionAssociations':
          ?pulumi.Input.mapOptionalInputValue<
            List<MultitenantDistributionCacheBehaviorFunctionAssociation>,
            List<Map<String, dynamic>>
          >(
            functionAssociations,
            (value) =>
                pulumi.Input.encodeList<
                  MultitenantDistributionCacheBehaviorFunctionAssociation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lambdaFunctionAssociations':
          ?pulumi.Input.mapOptionalInputValue<
            List<MultitenantDistributionCacheBehaviorLambdaFunctionAssociation>,
            List<Map<String, dynamic>>
          >(
            lambdaFunctionAssociations,
            (value) =>
                pulumi.Input.encodeList<
                  MultitenantDistributionCacheBehaviorLambdaFunctionAssociation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'originRequestPolicyId': ?originRequestPolicyId,
      'pathPattern': pathPattern,
      'realtimeLogConfigArn': ?realtimeLogConfigArn,
      'responseHeadersPolicyId': ?responseHeadersPolicyId,
      'targetOriginId': targetOriginId,
      'trustedKeyGroups':
          ?pulumi.Input.mapOptionalInputValue<
            MultitenantDistributionCacheBehaviorTrustedKeyGroups,
            Map<String, dynamic>
          >(trustedKeyGroups, (value) => value.toMap()),
      'viewerProtocolPolicy': viewerProtocolPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedMethods: pulumi.decodeObjectInput(
        map['allowedMethods'],
        MultitenantDistributionCacheBehaviorAllowedMethods.fromMap,
      ),
      cachePolicyId: pulumi.decodeOptionalInput(
        map['cachePolicyId'],
        pulumi.decodeString,
      ),
      compress: pulumi.decodeOptionalInput(map['compress'], pulumi.decodeBool),
      fieldLevelEncryptionId: pulumi.decodeOptionalInput(
        map['fieldLevelEncryptionId'],
        pulumi.decodeString,
      ),
      functionAssociations: pulumi.decodeOptionalInput(
        map['functionAssociations'],
        (value) => pulumi.decodeObjectList(
          value,
          MultitenantDistributionCacheBehaviorFunctionAssociation.fromMap,
        ),
      ),
      lambdaFunctionAssociations: pulumi.decodeOptionalInput(
        map['lambdaFunctionAssociations'],
        (value) => pulumi.decodeObjectList(
          value,
          MultitenantDistributionCacheBehaviorLambdaFunctionAssociation.fromMap,
        ),
      ),
      originRequestPolicyId: pulumi.decodeOptionalInput(
        map['originRequestPolicyId'],
        pulumi.decodeString,
      ),
      pathPattern: pulumi.decodeInput(map['pathPattern'], pulumi.decodeString),
      realtimeLogConfigArn: pulumi.decodeOptionalInput(
        map['realtimeLogConfigArn'],
        pulumi.decodeString,
      ),
      responseHeadersPolicyId: pulumi.decodeOptionalInput(
        map['responseHeadersPolicyId'],
        pulumi.decodeString,
      ),
      targetOriginId: pulumi.decodeInput(
        map['targetOriginId'],
        pulumi.decodeString,
      ),
      trustedKeyGroups: pulumi.decodeOptionalObjectInput(
        map['trustedKeyGroups'],
        MultitenantDistributionCacheBehaviorTrustedKeyGroups.fromMap,
      ),
      viewerProtocolPolicy: pulumi.decodeInput(
        map['viewerProtocolPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
