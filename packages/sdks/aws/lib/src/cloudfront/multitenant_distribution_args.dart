// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'multitenant_distribution_active_trusted_key_group.dart';
import 'multitenant_distribution_cache_behavior.dart';
import 'multitenant_distribution_custom_error_response.dart';
import 'multitenant_distribution_default_cache_behavior.dart';
import 'multitenant_distribution_origin.dart';
import 'multitenant_distribution_origin_group.dart';
import 'multitenant_distribution_restrictions.dart';
import 'multitenant_distribution_tenant_config.dart';
import 'multitenant_distribution_timeouts.dart';
import 'multitenant_distribution_viewer_certificate.dart';

/// {@template pulumi_cloudfront_multitenant_distribution_multitenant_distribution_args_doc}
/// The set of arguments for MultitenantDistribution.
/// {@endtemplate}
/// {@macro pulumi_cloudfront_multitenant_distribution_multitenant_distribution_args_doc}
class const MultitenantDistributionArgs({
  /// List of key groups that CloudFront can use to validate signed URLs or signed cookies. See Active Trusted Key Groups below.
  final pulumi.Input<List<MultitenantDistributionActiveTrustedKeyGroup>?>?
  activeTrustedKeyGroups,

  /// Ordered list of cache behaviors resource for this distribution. See Cache Behavior below.
  final pulumi.Input<List<MultitenantDistributionCacheBehavior>?>?
  cacheBehaviors,

  /// Any comments you want to include about the distribution.
  required final pulumi.Input<String> comment,

  /// One or more custom error response elements. See Custom Error Response below.
  final pulumi.Input<List<MultitenantDistributionCustomErrorResponse>?>?
  customErrorResponses,

  /// Default cache behavior for this distribution. See Default Cache Behavior below.
  required final pulumi.Input<MultitenantDistributionDefaultCacheBehavior>
  defaultCacheBehavior,

  /// Object that you want CloudFront to return when an end user requests the root URL.
  final pulumi.Input<String?>? defaultRootObject,

  /// Whether the distribution is enabled to accept end user requests for content.
  required final pulumi.Input<bool> enabled,

  /// Maximum HTTP version to support on the distribution. Allowed values are `http1.1`, `http2`, `http2and3`, and `http3`. Default: `http2`.
  final pulumi.Input<String?>? httpVersion,

  /// One or more originGroup for this distribution (multiples allowed). See Origin Group below.
  final pulumi.Input<List<MultitenantDistributionOriginGroup>?>? originGroups,

  /// One or more origins for this distribution (multiples allowed). See Origin below.
  final pulumi.Input<List<MultitenantDistributionOrigin>?>? origins,

  /// Restriction configuration for this distribution. See Restrictions below.
  final pulumi.Input<MultitenantDistributionRestrictions?>? restrictions,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Tenant configuration that contains parameter definitions for multi-tenant distributions. See Tenant Config below.
  required final pulumi.Input<MultitenantDistributionTenantConfig> tenantConfig,
  final pulumi.Input<MultitenantDistributionTimeouts?>? timeouts,

  /// SSL configuration for this distribution. See Viewer Certificate below.
  required final pulumi.Input<MultitenantDistributionViewerCertificate>
  viewerCertificate,

  /// Unique identifier that specifies the AWS WAF v2 web ACL to associate with this distribution.
  final pulumi.Input<String?>? webAclId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeTrustedKeyGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<MultitenantDistributionActiveTrustedKeyGroup>,
            List<Map<String, dynamic>>
          >(
            activeTrustedKeyGroups,
            (value) =>
                pulumi.Input.encodeList<
                  MultitenantDistributionActiveTrustedKeyGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cacheBehaviors':
          ?pulumi.Input.mapOptionalInputValue<
            List<MultitenantDistributionCacheBehavior>,
            List<Map<String, dynamic>>
          >(
            cacheBehaviors,
            (value) =>
                pulumi.Input.encodeList<
                  MultitenantDistributionCacheBehavior,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'comment': comment,
      'customErrorResponses':
          ?pulumi.Input.mapOptionalInputValue<
            List<MultitenantDistributionCustomErrorResponse>,
            List<Map<String, dynamic>>
          >(
            customErrorResponses,
            (value) =>
                pulumi.Input.encodeList<
                  MultitenantDistributionCustomErrorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultCacheBehavior':
          pulumi.Input.mapInputValue<
            MultitenantDistributionDefaultCacheBehavior,
            Map<String, dynamic>
          >(defaultCacheBehavior, (value) => value.toMap()),
      'defaultRootObject': ?defaultRootObject,
      'enabled': enabled,
      'httpVersion': ?httpVersion,
      'originGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<MultitenantDistributionOriginGroup>,
            List<Map<String, dynamic>>
          >(
            originGroups,
            (value) =>
                pulumi.Input.encodeList<
                  MultitenantDistributionOriginGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'origins':
          ?pulumi.Input.mapOptionalInputValue<
            List<MultitenantDistributionOrigin>,
            List<Map<String, dynamic>>
          >(
            origins,
            (value) =>
                pulumi.Input.encodeList<
                  MultitenantDistributionOrigin,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'restrictions':
          ?pulumi.Input.mapOptionalInputValue<
            MultitenantDistributionRestrictions,
            Map<String, dynamic>
          >(restrictions, (value) => value.toMap()),
      'tags': ?tags,
      'tenantConfig':
          pulumi.Input.mapInputValue<
            MultitenantDistributionTenantConfig,
            Map<String, dynamic>
          >(tenantConfig, (value) => value.toMap()),
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            MultitenantDistributionTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'viewerCertificate':
          pulumi.Input.mapInputValue<
            MultitenantDistributionViewerCertificate,
            Map<String, dynamic>
          >(viewerCertificate, (value) => value.toMap()),
      'webAclId': ?webAclId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeTrustedKeyGroups: pulumi.decodeOptionalInput(
        map['activeTrustedKeyGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          MultitenantDistributionActiveTrustedKeyGroup.fromMap,
        ),
      ),
      cacheBehaviors: pulumi.decodeOptionalInput(
        map['cacheBehaviors'],
        (value) => pulumi.decodeObjectList(
          value,
          MultitenantDistributionCacheBehavior.fromMap,
        ),
      ),
      comment: pulumi.decodeInput(map['comment'], pulumi.decodeString),
      customErrorResponses: pulumi.decodeOptionalInput(
        map['customErrorResponses'],
        (value) => pulumi.decodeObjectList(
          value,
          MultitenantDistributionCustomErrorResponse.fromMap,
        ),
      ),
      defaultCacheBehavior: pulumi.decodeObjectInput(
        map['defaultCacheBehavior'],
        MultitenantDistributionDefaultCacheBehavior.fromMap,
      ),
      defaultRootObject: pulumi.decodeOptionalInput(
        map['defaultRootObject'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      httpVersion: pulumi.decodeOptionalInput(
        map['httpVersion'],
        pulumi.decodeString,
      ),
      originGroups: pulumi.decodeOptionalInput(
        map['originGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          MultitenantDistributionOriginGroup.fromMap,
        ),
      ),
      origins: pulumi.decodeOptionalInput(
        map['origins'],
        (value) => pulumi.decodeObjectList(
          value,
          MultitenantDistributionOrigin.fromMap,
        ),
      ),
      restrictions: pulumi.decodeOptionalObjectInput(
        map['restrictions'],
        MultitenantDistributionRestrictions.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantConfig: pulumi.decodeObjectInput(
        map['tenantConfig'],
        MultitenantDistributionTenantConfig.fromMap,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        MultitenantDistributionTimeouts.fromMap,
      ),
      viewerCertificate: pulumi.decodeObjectInput(
        map['viewerCertificate'],
        MultitenantDistributionViewerCertificate.fromMap,
      ),
      webAclId: pulumi.decodeOptionalInput(
        map['webAclId'],
        pulumi.decodeString,
      ),
    );
  }
}
