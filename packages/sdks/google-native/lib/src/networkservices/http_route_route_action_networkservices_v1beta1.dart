// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_route_cors_policy_networkservices_v1beta1.dart';
import 'http_route_destination_networkservices_v1beta1.dart';
import 'http_route_fault_injection_policy_networkservices_v1beta1.dart';
import 'http_route_header_modifier_networkservices_v1beta1.dart';
import 'http_route_redirect_networkservices_v1beta1.dart';
import 'http_route_request_mirror_policy_networkservices_v1beta1.dart';
import 'http_route_retry_policy_networkservices_v1beta1.dart';
import 'http_route_stateful_session_affinity_policy_networkservices_v1beta1.dart';
import 'http_route_urlrewrite_networkservices_v1beta1.dart';

/// The specifications for routing traffic and applying associated policies.
class const HttpRouteRouteActionNetworkservicesV1beta1({
  /// The specification for allowing client side cross-origin requests.
  final pulumi.Input<HttpRouteCorsPolicyNetworkservicesV1beta1?>? corsPolicy,

  /// The destination to which traffic should be forwarded.
  final pulumi.Input<List<HttpRouteDestinationNetworkservicesV1beta1>?>?
  destinations,

  /// The specification for fault injection introduced into traffic to test the resiliency of clients to backend service failure. As part of fault injection, when clients send requests to a backend service, delays can be introduced on a percentage of requests before sending those requests to the backend service. Similarly requests from clients can be aborted for a percentage of requests. timeout and retry_policy will be ignored by clients that are configured with a fault_injection_policy
  final pulumi.Input<HttpRouteFaultInjectionPolicyNetworkservicesV1beta1?>?
  faultInjectionPolicy,

  /// If set, the request is directed as configured by this field.
  final pulumi.Input<HttpRouteRedirectNetworkservicesV1beta1?>? redirect,

  /// The specification for modifying the headers of a matching request prior to delivery of the request to the destination. If HeaderModifiers are set on both the Destination and the RouteAction, they will be merged. Conflicts between the two will not be resolved on the configuration.
  final pulumi.Input<HttpRouteHeaderModifierNetworkservicesV1beta1?>?
  requestHeaderModifier,

  /// Specifies the policy on how requests intended for the routes destination are shadowed to a separate mirrored destination. Proxy will not wait for the shadow destination to respond before returning the response. Prior to sending traffic to the shadow service, the host/authority header is suffixed with -shadow.
  final pulumi.Input<HttpRouteRequestMirrorPolicyNetworkservicesV1beta1?>?
  requestMirrorPolicy,

  /// The specification for modifying the headers of a response prior to sending the response back to the client. If HeaderModifiers are set on both the Destination and the RouteAction, they will be merged. Conflicts between the two will not be resolved on the configuration.
  final pulumi.Input<HttpRouteHeaderModifierNetworkservicesV1beta1?>?
  responseHeaderModifier,

  /// Specifies the retry policy associated with this route.
  final pulumi.Input<HttpRouteRetryPolicyNetworkservicesV1beta1?>? retryPolicy,

  /// Optional. Specifies cookie-based stateful session affinity.
  final pulumi.Input<
    HttpRouteStatefulSessionAffinityPolicyNetworkservicesV1beta1?
  >?
  statefulSessionAffinity,

  /// Specifies the timeout for selected route. Timeout is computed from the time the request has been fully processed (i.e. end of stream) up until the response has been completely processed. Timeout includes all retries.
  final pulumi.Input<String?>? timeout,

  /// The specification for rewrite URL before forwarding requests to the destination.
  final pulumi.Input<HttpRouteURLRewriteNetworkservicesV1beta1?>? urlRewrite,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'corsPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            HttpRouteCorsPolicyNetworkservicesV1beta1,
            Map<String, dynamic>
          >(corsPolicy, (value) => value.toMap()),
      'destinations':
          ?pulumi.Input.mapOptionalInputValue<
            List<HttpRouteDestinationNetworkservicesV1beta1>,
            List<Map<String, dynamic>>
          >(
            destinations,
            (value) =>
                pulumi.Input.encodeList<
                  HttpRouteDestinationNetworkservicesV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'faultInjectionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            HttpRouteFaultInjectionPolicyNetworkservicesV1beta1,
            Map<String, dynamic>
          >(faultInjectionPolicy, (value) => value.toMap()),
      'redirect':
          ?pulumi.Input.mapOptionalInputValue<
            HttpRouteRedirectNetworkservicesV1beta1,
            Map<String, dynamic>
          >(redirect, (value) => value.toMap()),
      'requestHeaderModifier':
          ?pulumi.Input.mapOptionalInputValue<
            HttpRouteHeaderModifierNetworkservicesV1beta1,
            Map<String, dynamic>
          >(requestHeaderModifier, (value) => value.toMap()),
      'requestMirrorPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            HttpRouteRequestMirrorPolicyNetworkservicesV1beta1,
            Map<String, dynamic>
          >(requestMirrorPolicy, (value) => value.toMap()),
      'responseHeaderModifier':
          ?pulumi.Input.mapOptionalInputValue<
            HttpRouteHeaderModifierNetworkservicesV1beta1,
            Map<String, dynamic>
          >(responseHeaderModifier, (value) => value.toMap()),
      'retryPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            HttpRouteRetryPolicyNetworkservicesV1beta1,
            Map<String, dynamic>
          >(retryPolicy, (value) => value.toMap()),
      'statefulSessionAffinity':
          ?pulumi.Input.mapOptionalInputValue<
            HttpRouteStatefulSessionAffinityPolicyNetworkservicesV1beta1,
            Map<String, dynamic>
          >(statefulSessionAffinity, (value) => value.toMap()),
      'timeout': ?timeout,
      'urlRewrite':
          ?pulumi.Input.mapOptionalInputValue<
            HttpRouteURLRewriteNetworkservicesV1beta1,
            Map<String, dynamic>
          >(urlRewrite, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      corsPolicy: pulumi.decodeOptionalObjectInput(
        map['corsPolicy'],
        HttpRouteCorsPolicyNetworkservicesV1beta1.fromMap,
      ),
      destinations: pulumi.decodeOptionalInput(
        map['destinations'],
        (value) => pulumi.decodeObjectList(
          value,
          HttpRouteDestinationNetworkservicesV1beta1.fromMap,
        ),
      ),
      faultInjectionPolicy: pulumi.decodeOptionalObjectInput(
        map['faultInjectionPolicy'],
        HttpRouteFaultInjectionPolicyNetworkservicesV1beta1.fromMap,
      ),
      redirect: pulumi.decodeOptionalObjectInput(
        map['redirect'],
        HttpRouteRedirectNetworkservicesV1beta1.fromMap,
      ),
      requestHeaderModifier: pulumi.decodeOptionalObjectInput(
        map['requestHeaderModifier'],
        HttpRouteHeaderModifierNetworkservicesV1beta1.fromMap,
      ),
      requestMirrorPolicy: pulumi.decodeOptionalObjectInput(
        map['requestMirrorPolicy'],
        HttpRouteRequestMirrorPolicyNetworkservicesV1beta1.fromMap,
      ),
      responseHeaderModifier: pulumi.decodeOptionalObjectInput(
        map['responseHeaderModifier'],
        HttpRouteHeaderModifierNetworkservicesV1beta1.fromMap,
      ),
      retryPolicy: pulumi.decodeOptionalObjectInput(
        map['retryPolicy'],
        HttpRouteRetryPolicyNetworkservicesV1beta1.fromMap,
      ),
      statefulSessionAffinity: pulumi.decodeOptionalObjectInput(
        map['statefulSessionAffinity'],
        HttpRouteStatefulSessionAffinityPolicyNetworkservicesV1beta1.fromMap,
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeString),
      urlRewrite: pulumi.decodeOptionalObjectInput(
        map['urlRewrite'],
        HttpRouteURLRewriteNetworkservicesV1beta1.fromMap,
      ),
    );
  }
}
