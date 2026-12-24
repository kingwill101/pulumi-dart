// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'urlmap_path_matcher_path_rule_route_action_cache_policy.dart';
import 'urlmap_path_matcher_path_rule_route_action_cors_policy.dart';
import 'urlmap_path_matcher_path_rule_route_action_dynamic_compression_policy.dart';
import 'urlmap_path_matcher_path_rule_route_action_fault_injection_policy.dart';
import 'urlmap_path_matcher_path_rule_route_action_image_optimization_policy.dart';
import 'urlmap_path_matcher_path_rule_route_action_max_stream_duration.dart';
import 'urlmap_path_matcher_path_rule_route_action_request_mirror_policy.dart';
import 'urlmap_path_matcher_path_rule_route_action_retry_policy.dart';
import 'urlmap_path_matcher_path_rule_route_action_timeout.dart';
import 'urlmap_path_matcher_path_rule_route_action_url_rewrite.dart';
import 'urlmap_path_matcher_path_rule_route_action_weighted_backend_service.dart';

class const URLMapPathMatcherPathRuleRouteAction({
  /// Specifies the cache policy configuration for matched traffic. Available
  /// only for Global EXTERNAL_MANAGED load balancer schemes. At least one
  /// property must be specified. This policy cannot be specified if any target
  /// backend has Identity-Aware Proxy enabled.
  /// Structure is documented below.
  final pulumi.Input<URLMapPathMatcherPathRuleRouteActionCachePolicy?>?
  cachePolicy,

  /// The specification for allowing client side cross-origin requests. Please see W3C
  /// Recommendation for Cross Origin Resource Sharing
  /// Structure is documented below.
  final pulumi.Input<URLMapPathMatcherPathRuleRouteActionCorsPolicy?>?
  corsPolicy,

  /// (Optional, Beta)
  /// Dynamic compression policy for this URL Map's route. Available only for
  /// Global EXTERNAL_MANAGED load balancer schemes.
  /// Structure is documented below.
  final pulumi.Input<
    URLMapPathMatcherPathRuleRouteActionDynamicCompressionPolicy?
  >?
  dynamicCompressionPolicy,

  /// The specification for fault injection introduced into traffic to test the
  /// resiliency of clients to backend service failure. As part of fault injection,
  /// when clients send requests to a backend service, delays can be introduced by
  /// Loadbalancer on a percentage of requests before sending those request to the
  /// backend service. Similarly requests from clients can be aborted by the
  /// Loadbalancer for a percentage of requests. timeout and retryPolicy will be
  /// ignored by clients that are configured with a fault_injection_policy.
  /// Structure is documented below.
  final pulumi.Input<URLMapPathMatcherPathRuleRouteActionFaultInjectionPolicy?>?
  faultInjectionPolicy,

  /// Specifies the policy for optimizing images returned in the HTTP response.
  /// Structure is documented below.
  final pulumi.Input<
    URLMapPathMatcherPathRuleRouteActionImageOptimizationPolicy?
  >?
  imageOptimizationPolicy,

  /// Specifies the maximum duration (timeout) for streams on the selected route.
  /// Unlike the `Timeout` field where the timeout duration starts from the time the request
  /// has been fully processed (known as end-of-stream), the duration in this field
  /// is computed from the beginning of the stream until the response has been processed,
  /// including all retries. A stream that does not complete in this duration is closed.
  /// Structure is documented below.
  final pulumi.Input<URLMapPathMatcherPathRuleRouteActionMaxStreamDuration?>?
  maxStreamDuration,

  /// Specifies the policy on how requests intended for the route's backends are
  /// shadowed to a separate mirrored backend service. Loadbalancer does not wait for
  /// responses from the shadow service. Prior to sending traffic to the shadow
  /// service, the host / authority header is suffixed with -shadow.
  /// Structure is documented below.
  final pulumi.Input<URLMapPathMatcherPathRuleRouteActionRequestMirrorPolicy?>?
  requestMirrorPolicy,

  /// Specifies the retry policy associated with this route.
  /// Structure is documented below.
  final pulumi.Input<URLMapPathMatcherPathRuleRouteActionRetryPolicy?>?
  retryPolicy,

  /// Specifies the timeout for the selected route. Timeout is computed from the time
  /// the request is has been fully processed (i.e. end-of-stream) up until the
  /// response has been completely processed. Timeout includes all retries. If not
  /// specified, the default value is 15 seconds.
  /// Structure is documented below.
  final pulumi.Input<URLMapPathMatcherPathRuleRouteActionTimeout?>? timeout,

  /// The spec to modify the URL of the request, prior to forwarding the request to
  /// the matched service
  /// Structure is documented below.
  final pulumi.Input<URLMapPathMatcherPathRuleRouteActionUrlRewrite?>?
  urlRewrite,

  /// A list of weighted backend services to send traffic to when a route match
  /// occurs. The weights determine the fraction of traffic that flows to their
  /// corresponding backend service. If all traffic needs to go to a single backend
  /// service, there must be one  weightedBackendService with weight set to a non 0
  /// number. Once a backendService is identified and before forwarding the request to
  /// the backend service, advanced routing actions like Url rewrites and header
  /// transformations are applied depending on additional settings specified in this
  /// HttpRouteAction.
  /// Structure is documented below.
  final pulumi.Input<
    List<URLMapPathMatcherPathRuleRouteActionWeightedBackendService>?
  >?
  weightedBackendServices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cachePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            URLMapPathMatcherPathRuleRouteActionCachePolicy,
            Map<String, dynamic>
          >(cachePolicy, (value) => value.toMap()),
      'corsPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            URLMapPathMatcherPathRuleRouteActionCorsPolicy,
            Map<String, dynamic>
          >(corsPolicy, (value) => value.toMap()),
      'dynamicCompressionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            URLMapPathMatcherPathRuleRouteActionDynamicCompressionPolicy,
            Map<String, dynamic>
          >(dynamicCompressionPolicy, (value) => value.toMap()),
      'faultInjectionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            URLMapPathMatcherPathRuleRouteActionFaultInjectionPolicy,
            Map<String, dynamic>
          >(faultInjectionPolicy, (value) => value.toMap()),
      'imageOptimizationPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            URLMapPathMatcherPathRuleRouteActionImageOptimizationPolicy,
            Map<String, dynamic>
          >(imageOptimizationPolicy, (value) => value.toMap()),
      'maxStreamDuration':
          ?pulumi.Input.mapOptionalInputValue<
            URLMapPathMatcherPathRuleRouteActionMaxStreamDuration,
            Map<String, dynamic>
          >(maxStreamDuration, (value) => value.toMap()),
      'requestMirrorPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            URLMapPathMatcherPathRuleRouteActionRequestMirrorPolicy,
            Map<String, dynamic>
          >(requestMirrorPolicy, (value) => value.toMap()),
      'retryPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            URLMapPathMatcherPathRuleRouteActionRetryPolicy,
            Map<String, dynamic>
          >(retryPolicy, (value) => value.toMap()),
      'timeout':
          ?pulumi.Input.mapOptionalInputValue<
            URLMapPathMatcherPathRuleRouteActionTimeout,
            Map<String, dynamic>
          >(timeout, (value) => value.toMap()),
      'urlRewrite':
          ?pulumi.Input.mapOptionalInputValue<
            URLMapPathMatcherPathRuleRouteActionUrlRewrite,
            Map<String, dynamic>
          >(urlRewrite, (value) => value.toMap()),
      'weightedBackendServices':
          ?pulumi.Input.mapOptionalInputValue<
            List<URLMapPathMatcherPathRuleRouteActionWeightedBackendService>,
            List<Map<String, dynamic>>
          >(
            weightedBackendServices,
            (value) =>
                pulumi.Input.encodeList<
                  URLMapPathMatcherPathRuleRouteActionWeightedBackendService,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cachePolicy: pulumi.decodeOptionalObjectInput(
        map['cachePolicy'],
        URLMapPathMatcherPathRuleRouteActionCachePolicy.fromMap,
      ),
      corsPolicy: pulumi.decodeOptionalObjectInput(
        map['corsPolicy'],
        URLMapPathMatcherPathRuleRouteActionCorsPolicy.fromMap,
      ),
      dynamicCompressionPolicy: pulumi.decodeOptionalObjectInput(
        map['dynamicCompressionPolicy'],
        URLMapPathMatcherPathRuleRouteActionDynamicCompressionPolicy.fromMap,
      ),
      faultInjectionPolicy: pulumi.decodeOptionalObjectInput(
        map['faultInjectionPolicy'],
        URLMapPathMatcherPathRuleRouteActionFaultInjectionPolicy.fromMap,
      ),
      imageOptimizationPolicy: pulumi.decodeOptionalObjectInput(
        map['imageOptimizationPolicy'],
        URLMapPathMatcherPathRuleRouteActionImageOptimizationPolicy.fromMap,
      ),
      maxStreamDuration: pulumi.decodeOptionalObjectInput(
        map['maxStreamDuration'],
        URLMapPathMatcherPathRuleRouteActionMaxStreamDuration.fromMap,
      ),
      requestMirrorPolicy: pulumi.decodeOptionalObjectInput(
        map['requestMirrorPolicy'],
        URLMapPathMatcherPathRuleRouteActionRequestMirrorPolicy.fromMap,
      ),
      retryPolicy: pulumi.decodeOptionalObjectInput(
        map['retryPolicy'],
        URLMapPathMatcherPathRuleRouteActionRetryPolicy.fromMap,
      ),
      timeout: pulumi.decodeOptionalObjectInput(
        map['timeout'],
        URLMapPathMatcherPathRuleRouteActionTimeout.fromMap,
      ),
      urlRewrite: pulumi.decodeOptionalObjectInput(
        map['urlRewrite'],
        URLMapPathMatcherPathRuleRouteActionUrlRewrite.fromMap,
      ),
      weightedBackendServices: pulumi.decodeOptionalInput(
        map['weightedBackendServices'],
        (value) => pulumi.decodeObjectList(
          value,
          URLMapPathMatcherPathRuleRouteActionWeightedBackendService.fromMap,
        ),
      ),
    );
  }
}
