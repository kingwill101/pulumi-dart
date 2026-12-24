// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'distribution_ordered_cache_behavior_forwarded_values.dart';
import 'distribution_ordered_cache_behavior_function_association.dart';
import 'distribution_ordered_cache_behavior_grpc_config.dart';
import 'distribution_ordered_cache_behavior_lambda_function_association.dart';

class const DistributionOrderedCacheBehavior({
  /// Controls which HTTP methods CloudFront processes and forwards to your Amazon S3 bucket or your custom origin.
  required final pulumi.Input<List<String>> allowedMethods,

  /// Unique identifier of the cache policy that is attached to the cache behavior. If configuring the `defaultCacheBehavior` either `cachePolicyId` or `forwardedValues` must be set.
  final pulumi.Input<String?>? cachePolicyId,

  /// Controls whether CloudFront caches the response to requests using the specified HTTP methods.
  required final pulumi.Input<List<String>> cachedMethods,

  /// Whether you want CloudFront to automatically compress content for web requests that include `Accept-Encoding: gzip` in the request header (default: `false`).
  final pulumi.Input<bool?>? compress,

  /// Default amount of time (in seconds) that an object is in a CloudFront cache before CloudFront forwards another request in the absence of an `Cache-Control max-age` or `Expires` header. The TTL defined in Cache Policy overrides this configuration.
  final pulumi.Input<int?>? defaultTtl,

  /// Field level encryption configuration ID.
  final pulumi.Input<String?>? fieldLevelEncryptionId,

  /// The forwarded values configuration that specifies how CloudFront handles query strings, cookies and headers (maximum one).
  final pulumi.Input<DistributionOrderedCacheBehaviorForwardedValues?>?
  forwardedValues,

  /// A config block that triggers a CloudFront function with specific actions (maximum 2).
  final pulumi.Input<
    List<DistributionOrderedCacheBehaviorFunctionAssociation>?
  >?
  functionAssociations,

  /// A config block that sets the gRPC config.
  final pulumi.Input<DistributionOrderedCacheBehaviorGrpcConfig?>? grpcConfig,

  /// A config block that triggers a lambda function with specific actions (maximum 4).
  final pulumi.Input<
    List<DistributionOrderedCacheBehaviorLambdaFunctionAssociation>?
  >?
  lambdaFunctionAssociations,

  /// Maximum amount of time (in seconds) that an object is in a CloudFront cache before CloudFront forwards another request to your origin to determine whether the object has been updated. Only effective in the presence of `Cache-Control max-age`, `Cache-Control s-maxage`, and `Expires` headers. The TTL defined in Cache Policy overrides this configuration.
  final pulumi.Input<int?>? maxTtl,

  /// Minimum amount of time that you want objects to stay in CloudFront caches before CloudFront queries your origin to see whether the object has been updated. Defaults to 0 seconds. The TTL defined in Cache Policy overrides this configuration.
  final pulumi.Input<int?>? minTtl,

  /// Unique identifier of the origin request policy that is attached to the behavior.
  final pulumi.Input<String?>? originRequestPolicyId,

  /// Pattern (for example, `images/*.jpg`) that specifies which requests you want this cache behavior to apply to.
  required final pulumi.Input<String> pathPattern,

  /// ARN of the real-time log configuration that is attached to this cache behavior.
  final pulumi.Input<String?>? realtimeLogConfigArn,

  /// Identifier for a response headers policy.
  final pulumi.Input<String?>? responseHeadersPolicyId,

  /// Indicates whether you want to distribute media files in Microsoft Smooth Streaming format using the origin that is associated with this cache behavior.
  final pulumi.Input<bool?>? smoothStreaming,

  /// Value of ID for the origin that you want CloudFront to route requests to when a request matches the path pattern either for a cache behavior or for the default cache behavior.
  required final pulumi.Input<String> targetOriginId,

  /// List of nested attributes for active trusted key groups, if the distribution is set up to serve private content with signed URLs.
  final pulumi.Input<List<String>?>? trustedKeyGroups,

  /// List of nested attributes for active trusted signers, if the distribution is set up to serve private content with signed URLs.
  final pulumi.Input<List<String>?>? trustedSigners,

  /// Use this element to specify the protocol that users can use to access the files in the origin specified by TargetOriginId when a request matches the path pattern in PathPattern. One of `allow-all`, `https-only`, or `redirect-to-https`.
  required final pulumi.Input<String> viewerProtocolPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedMethods': allowedMethods,
      'cachePolicyId': ?cachePolicyId,
      'cachedMethods': cachedMethods,
      'compress': ?compress,
      'defaultTtl': ?defaultTtl,
      'fieldLevelEncryptionId': ?fieldLevelEncryptionId,
      'forwardedValues':
          ?pulumi.Input.mapOptionalInputValue<
            DistributionOrderedCacheBehaviorForwardedValues,
            Map<String, dynamic>
          >(forwardedValues, (value) => value.toMap()),
      'functionAssociations':
          ?pulumi.Input.mapOptionalInputValue<
            List<DistributionOrderedCacheBehaviorFunctionAssociation>,
            List<Map<String, dynamic>>
          >(
            functionAssociations,
            (value) =>
                pulumi.Input.encodeList<
                  DistributionOrderedCacheBehaviorFunctionAssociation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'grpcConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DistributionOrderedCacheBehaviorGrpcConfig,
            Map<String, dynamic>
          >(grpcConfig, (value) => value.toMap()),
      'lambdaFunctionAssociations':
          ?pulumi.Input.mapOptionalInputValue<
            List<DistributionOrderedCacheBehaviorLambdaFunctionAssociation>,
            List<Map<String, dynamic>>
          >(
            lambdaFunctionAssociations,
            (value) =>
                pulumi.Input.encodeList<
                  DistributionOrderedCacheBehaviorLambdaFunctionAssociation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maxTtl': ?maxTtl,
      'minTtl': ?minTtl,
      'originRequestPolicyId': ?originRequestPolicyId,
      'pathPattern': pathPattern,
      'realtimeLogConfigArn': ?realtimeLogConfigArn,
      'responseHeadersPolicyId': ?responseHeadersPolicyId,
      'smoothStreaming': ?smoothStreaming,
      'targetOriginId': targetOriginId,
      'trustedKeyGroups': ?trustedKeyGroups,
      'trustedSigners': ?trustedSigners,
      'viewerProtocolPolicy': viewerProtocolPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedMethods: pulumi.decodeInput(
        map['allowedMethods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cachePolicyId: pulumi.decodeOptionalInput(
        map['cachePolicyId'],
        pulumi.decodeString,
      ),
      cachedMethods: pulumi.decodeInput(
        map['cachedMethods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      compress: pulumi.decodeOptionalInput(map['compress'], pulumi.decodeBool),
      defaultTtl: pulumi.decodeOptionalInput(
        map['defaultTtl'],
        pulumi.decodeInt,
      ),
      fieldLevelEncryptionId: pulumi.decodeOptionalInput(
        map['fieldLevelEncryptionId'],
        pulumi.decodeString,
      ),
      forwardedValues: pulumi.decodeOptionalObjectInput(
        map['forwardedValues'],
        DistributionOrderedCacheBehaviorForwardedValues.fromMap,
      ),
      functionAssociations: pulumi.decodeOptionalInput(
        map['functionAssociations'],
        (value) => pulumi.decodeObjectList(
          value,
          DistributionOrderedCacheBehaviorFunctionAssociation.fromMap,
        ),
      ),
      grpcConfig: pulumi.decodeOptionalObjectInput(
        map['grpcConfig'],
        DistributionOrderedCacheBehaviorGrpcConfig.fromMap,
      ),
      lambdaFunctionAssociations: pulumi.decodeOptionalInput(
        map['lambdaFunctionAssociations'],
        (value) => pulumi.decodeObjectList(
          value,
          DistributionOrderedCacheBehaviorLambdaFunctionAssociation.fromMap,
        ),
      ),
      maxTtl: pulumi.decodeOptionalInput(map['maxTtl'], pulumi.decodeInt),
      minTtl: pulumi.decodeOptionalInput(map['minTtl'], pulumi.decodeInt),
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
      smoothStreaming: pulumi.decodeOptionalInput(
        map['smoothStreaming'],
        pulumi.decodeBool,
      ),
      targetOriginId: pulumi.decodeInput(
        map['targetOriginId'],
        pulumi.decodeString,
      ),
      trustedKeyGroups: pulumi.decodeOptionalInput(
        map['trustedKeyGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      trustedSigners: pulumi.decodeOptionalInput(
        map['trustedSigners'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      viewerProtocolPolicy: pulumi.decodeInput(
        map['viewerProtocolPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
