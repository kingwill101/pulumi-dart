// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_backend_bucket_cdn_policy_bypass_cache_on_request_header.dart';
import 'get_backend_bucket_cdn_policy_cache_key_policy.dart';
import 'get_backend_bucket_cdn_policy_negative_caching_policy.dart';

class const GetBackendBucketCdnPolicy({
  /// Bypass the cache when the specified request headers are matched - e.g. Pragma or Authorization headers. Up to 5 headers can be specified. The cache is bypassed for all cdnPolicy.cacheMode settings.
  required final pulumi.Input<
    List<GetBackendBucketCdnPolicyBypassCacheOnRequestHeader>
  >
  bypassCacheOnRequestHeaders,

  /// The CacheKeyPolicy for this CdnPolicy.
  required final pulumi.Input<List<GetBackendBucketCdnPolicyCacheKeyPolicy>>
  cacheKeyPolicies,

  /// Specifies the cache setting for all responses from this backend.
  /// The possible values are: USE_ORIGIN_HEADERS, FORCE_CACHE_ALL and CACHE_ALL_STATIC Possible values: ["USE_ORIGIN_HEADERS", "FORCE_CACHE_ALL", "CACHE_ALL_STATIC"]
  required final pulumi.Input<String> cacheMode,

  /// Specifies the maximum allowed TTL for cached content served by this origin. When the
  /// 'cache_mode' is set to "USE_ORIGIN_HEADERS", you must omit this field.
  required final pulumi.Input<int> clientTtl,

  /// Specifies the default TTL for cached content served by this origin for responses
  /// that do not have an existing valid TTL (max-age or s-max-age). When the 'cache_mode'
  /// is set to "USE_ORIGIN_HEADERS", you must omit this field.
  required final pulumi.Input<int> defaultTtl,

  /// Specifies the maximum allowed TTL for cached content served by this origin. When the
  /// 'cache_mode' is set to "USE_ORIGIN_HEADERS", you must omit this field.
  required final pulumi.Input<int> maxTtl,

  /// Negative caching allows per-status code TTLs to be set, in order to apply fine-grained caching for common errors or redirects.
  required final pulumi.Input<bool> negativeCaching,

  /// Sets a cache TTL for the specified HTTP status code. negativeCaching must be enabled to configure negativeCachingPolicy.
  /// Omitting the policy and leaving negativeCaching enabled will use Cloud CDN's default cache TTLs.
  required final pulumi.Input<
    List<GetBackendBucketCdnPolicyNegativeCachingPolicy>
  >
  negativeCachingPolicies,

  /// If true then Cloud CDN will combine multiple concurrent cache fill requests into a small number of requests to the origin.
  required final pulumi.Input<bool> requestCoalescing,

  /// Serve existing content from the cache (if available) when revalidating content with the origin, or when an error is encountered when refreshing the cache.
  required final pulumi.Input<int> serveWhileStale,

  /// Maximum number of seconds the response to a signed URL request will
  /// be considered fresh. After this time period,
  /// the response will be revalidated before being served.
  /// When serving responses to signed URL requests,
  /// Cloud CDN will internally behave as though
  /// all responses from this backend had a "Cache-Control: public,
  /// max-age=[TTL]" header, regardless of any existing Cache-Control
  /// header. The actual headers served in responses will not be altered.
  required final pulumi.Input<int> signedUrlCacheMaxAgeSec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bypassCacheOnRequestHeaders':
          pulumi.Input.mapInputValue<
            List<GetBackendBucketCdnPolicyBypassCacheOnRequestHeader>,
            List<Map<String, dynamic>>
          >(
            bypassCacheOnRequestHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  GetBackendBucketCdnPolicyBypassCacheOnRequestHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cacheKeyPolicies':
          pulumi.Input.mapInputValue<
            List<GetBackendBucketCdnPolicyCacheKeyPolicy>,
            List<Map<String, dynamic>>
          >(
            cacheKeyPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  GetBackendBucketCdnPolicyCacheKeyPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cacheMode': cacheMode,
      'clientTtl': clientTtl,
      'defaultTtl': defaultTtl,
      'maxTtl': maxTtl,
      'negativeCaching': negativeCaching,
      'negativeCachingPolicies':
          pulumi.Input.mapInputValue<
            List<GetBackendBucketCdnPolicyNegativeCachingPolicy>,
            List<Map<String, dynamic>>
          >(
            negativeCachingPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  GetBackendBucketCdnPolicyNegativeCachingPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestCoalescing': requestCoalescing,
      'serveWhileStale': serveWhileStale,
      'signedUrlCacheMaxAgeSec': signedUrlCacheMaxAgeSec,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bypassCacheOnRequestHeaders: pulumi.decodeInput(
        map['bypassCacheOnRequestHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBackendBucketCdnPolicyBypassCacheOnRequestHeader.fromMap,
        ),
      ),
      cacheKeyPolicies: pulumi.decodeInput(
        map['cacheKeyPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBackendBucketCdnPolicyCacheKeyPolicy.fromMap,
        ),
      ),
      cacheMode: pulumi.decodeInput(map['cacheMode'], pulumi.decodeString),
      clientTtl: pulumi.decodeInput(map['clientTtl'], pulumi.decodeInt),
      defaultTtl: pulumi.decodeInput(map['defaultTtl'], pulumi.decodeInt),
      maxTtl: pulumi.decodeInput(map['maxTtl'], pulumi.decodeInt),
      negativeCaching: pulumi.decodeInput(
        map['negativeCaching'],
        pulumi.decodeBool,
      ),
      negativeCachingPolicies: pulumi.decodeInput(
        map['negativeCachingPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBackendBucketCdnPolicyNegativeCachingPolicy.fromMap,
        ),
      ),
      requestCoalescing: pulumi.decodeInput(
        map['requestCoalescing'],
        pulumi.decodeBool,
      ),
      serveWhileStale: pulumi.decodeInput(
        map['serveWhileStale'],
        pulumi.decodeInt,
      ),
      signedUrlCacheMaxAgeSec: pulumi.decodeInput(
        map['signedUrlCacheMaxAgeSec'],
        pulumi.decodeInt,
      ),
    );
  }
}
