// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_route_cors_policy_response_networkservices_v1beta1.dart';
import 'http_route_destination_response_networkservices_v1beta1.dart';
import 'http_route_fault_injection_policy_response_networkservices_v1beta1.dart';
import 'http_route_header_modifier_response_networkservices_v1beta1.dart';
import 'http_route_redirect_response_networkservices_v1beta1.dart';
import 'http_route_request_mirror_policy_response_networkservices_v1beta1.dart';
import 'http_route_retry_policy_response_networkservices_v1beta1.dart';
import 'http_route_stateful_session_affinity_policy_response_networkservices_v1beta1.dart';
import 'http_route_urlrewrite_response_networkservices_v1beta1.dart';

/// The specifications for routing traffic and applying associated policies.
class const HttpRouteRouteActionResponseNetworkservicesV1beta1({
  /// The specification for allowing client side cross-origin requests.
  required final pulumi.Input<HttpRouteCorsPolicyResponseNetworkservicesV1beta1>
  corsPolicy,

  /// The destination to which traffic should be forwarded.
  required final pulumi.Input<
    List<HttpRouteDestinationResponseNetworkservicesV1beta1>
  >
  destinations,

  /// The specification for fault injection introduced into traffic to test the resiliency of clients to backend service failure. As part of fault injection, when clients send requests to a backend service, delays can be introduced on a percentage of requests before sending those requests to the backend service. Similarly requests from clients can be aborted for a percentage of requests. timeout and retry_policy will be ignored by clients that are configured with a fault_injection_policy
  required final pulumi.Input<
    HttpRouteFaultInjectionPolicyResponseNetworkservicesV1beta1
  >
  faultInjectionPolicy,

  /// If set, the request is directed as configured by this field.
  required final pulumi.Input<HttpRouteRedirectResponseNetworkservicesV1beta1>
  redirect,

  /// The specification for modifying the headers of a matching request prior to delivery of the request to the destination. If HeaderModifiers are set on both the Destination and the RouteAction, they will be merged. Conflicts between the two will not be resolved on the configuration.
  required final pulumi.Input<
    HttpRouteHeaderModifierResponseNetworkservicesV1beta1
  >
  requestHeaderModifier,

  /// Specifies the policy on how requests intended for the routes destination are shadowed to a separate mirrored destination. Proxy will not wait for the shadow destination to respond before returning the response. Prior to sending traffic to the shadow service, the host/authority header is suffixed with -shadow.
  required final pulumi.Input<
    HttpRouteRequestMirrorPolicyResponseNetworkservicesV1beta1
  >
  requestMirrorPolicy,

  /// The specification for modifying the headers of a response prior to sending the response back to the client. If HeaderModifiers are set on both the Destination and the RouteAction, they will be merged. Conflicts between the two will not be resolved on the configuration.
  required final pulumi.Input<
    HttpRouteHeaderModifierResponseNetworkservicesV1beta1
  >
  responseHeaderModifier,

  /// Specifies the retry policy associated with this route.
  required final pulumi.Input<
    HttpRouteRetryPolicyResponseNetworkservicesV1beta1
  >
  retryPolicy,

  /// Optional. Specifies cookie-based stateful session affinity.
  required final pulumi.Input<
    HttpRouteStatefulSessionAffinityPolicyResponseNetworkservicesV1beta1
  >
  statefulSessionAffinity,

  /// Specifies the timeout for selected route. Timeout is computed from the time the request has been fully processed (i.e. end of stream) up until the response has been completely processed. Timeout includes all retries.
  required final pulumi.Input<String> timeout,

  /// The specification for rewrite URL before forwarding requests to the destination.
  required final pulumi.Input<HttpRouteURLRewriteResponseNetworkservicesV1beta1>
  urlRewrite,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'corsPolicy':
          pulumi.Input.mapInputValue<
            HttpRouteCorsPolicyResponseNetworkservicesV1beta1,
            Map<String, dynamic>
          >(corsPolicy, (value) => value.toMap()),
      'destinations':
          pulumi.Input.mapInputValue<
            List<HttpRouteDestinationResponseNetworkservicesV1beta1>,
            List<Map<String, dynamic>>
          >(
            destinations,
            (value) =>
                pulumi.Input.encodeList<
                  HttpRouteDestinationResponseNetworkservicesV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'faultInjectionPolicy':
          pulumi.Input.mapInputValue<
            HttpRouteFaultInjectionPolicyResponseNetworkservicesV1beta1,
            Map<String, dynamic>
          >(faultInjectionPolicy, (value) => value.toMap()),
      'redirect':
          pulumi.Input.mapInputValue<
            HttpRouteRedirectResponseNetworkservicesV1beta1,
            Map<String, dynamic>
          >(redirect, (value) => value.toMap()),
      'requestHeaderModifier':
          pulumi.Input.mapInputValue<
            HttpRouteHeaderModifierResponseNetworkservicesV1beta1,
            Map<String, dynamic>
          >(requestHeaderModifier, (value) => value.toMap()),
      'requestMirrorPolicy':
          pulumi.Input.mapInputValue<
            HttpRouteRequestMirrorPolicyResponseNetworkservicesV1beta1,
            Map<String, dynamic>
          >(requestMirrorPolicy, (value) => value.toMap()),
      'responseHeaderModifier':
          pulumi.Input.mapInputValue<
            HttpRouteHeaderModifierResponseNetworkservicesV1beta1,
            Map<String, dynamic>
          >(responseHeaderModifier, (value) => value.toMap()),
      'retryPolicy':
          pulumi.Input.mapInputValue<
            HttpRouteRetryPolicyResponseNetworkservicesV1beta1,
            Map<String, dynamic>
          >(retryPolicy, (value) => value.toMap()),
      'statefulSessionAffinity':
          pulumi.Input.mapInputValue<
            HttpRouteStatefulSessionAffinityPolicyResponseNetworkservicesV1beta1,
            Map<String, dynamic>
          >(statefulSessionAffinity, (value) => value.toMap()),
      'timeout': timeout,
      'urlRewrite':
          pulumi.Input.mapInputValue<
            HttpRouteURLRewriteResponseNetworkservicesV1beta1,
            Map<String, dynamic>
          >(urlRewrite, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      corsPolicy: pulumi.decodeObjectInput(
        map['corsPolicy'],
        HttpRouteCorsPolicyResponseNetworkservicesV1beta1.fromMap,
      ),
      destinations: pulumi.decodeInput(
        map['destinations'],
        (value) => pulumi.decodeObjectList(
          value,
          HttpRouteDestinationResponseNetworkservicesV1beta1.fromMap,
        ),
      ),
      faultInjectionPolicy: pulumi.decodeObjectInput(
        map['faultInjectionPolicy'],
        HttpRouteFaultInjectionPolicyResponseNetworkservicesV1beta1.fromMap,
      ),
      redirect: pulumi.decodeObjectInput(
        map['redirect'],
        HttpRouteRedirectResponseNetworkservicesV1beta1.fromMap,
      ),
      requestHeaderModifier: pulumi.decodeObjectInput(
        map['requestHeaderModifier'],
        HttpRouteHeaderModifierResponseNetworkservicesV1beta1.fromMap,
      ),
      requestMirrorPolicy: pulumi.decodeObjectInput(
        map['requestMirrorPolicy'],
        HttpRouteRequestMirrorPolicyResponseNetworkservicesV1beta1.fromMap,
      ),
      responseHeaderModifier: pulumi.decodeObjectInput(
        map['responseHeaderModifier'],
        HttpRouteHeaderModifierResponseNetworkservicesV1beta1.fromMap,
      ),
      retryPolicy: pulumi.decodeObjectInput(
        map['retryPolicy'],
        HttpRouteRetryPolicyResponseNetworkservicesV1beta1.fromMap,
      ),
      statefulSessionAffinity: pulumi.decodeObjectInput(
        map['statefulSessionAffinity'],
        HttpRouteStatefulSessionAffinityPolicyResponseNetworkservicesV1beta1
            .fromMap,
      ),
      timeout: pulumi.decodeInput(map['timeout'], pulumi.decodeString),
      urlRewrite: pulumi.decodeObjectInput(
        map['urlRewrite'],
        HttpRouteURLRewriteResponseNetworkservicesV1beta1.fromMap,
      ),
    );
  }
}
