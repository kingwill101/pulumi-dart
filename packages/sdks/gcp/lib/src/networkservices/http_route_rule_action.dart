// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_route_rule_action_cors_policy.dart';
import 'http_route_rule_action_destination.dart';
import 'http_route_rule_action_direct_response.dart';
import 'http_route_rule_action_fault_injection_policy.dart';
import 'http_route_rule_action_redirect.dart';
import 'http_route_rule_action_request_header_modifier.dart';
import 'http_route_rule_action_request_mirror_policy.dart';
import 'http_route_rule_action_response_header_modifier.dart';
import 'http_route_rule_action_retry_policy.dart';
import 'http_route_rule_action_url_rewrite.dart';

class const HttpRouteRuleAction({
  /// The specification for allowing client side cross-origin requests.
  /// Structure is documented below.
  final pulumi.Input<HttpRouteRuleActionCorsPolicy?>? corsPolicy,

  /// The destination to which traffic should be forwarded.
  /// Structure is documented below.
  final pulumi.Input<List<HttpRouteRuleActionDestination>?>? destinations,

  /// Static HTTP Response object to be returned regardless of the request.
  /// Structure is documented below.
  final pulumi.Input<HttpRouteRuleActionDirectResponse?>? directResponse,

  /// The specification for fault injection introduced into traffic to test the resiliency of clients to backend service failure.
  /// Structure is documented below.
  final pulumi.Input<HttpRouteRuleActionFaultInjectionPolicy?>?
  faultInjectionPolicy,

  /// Specifies the idle timeout for the selected route. The idle timeout is defined as the period in which there are no bytes sent or received on either the upstream or downstream connection. If not set, the default idle timeout is 1 hour. If set to 0s, the timeout will be disabled.
  /// A duration in seconds with up to nine fractional digits, ending with 's'. Example: "3.5s".
  final pulumi.Input<String?>? idleTimeout,

  /// If set, the request is directed as configured by this field.
  /// Structure is documented below.
  final pulumi.Input<HttpRouteRuleActionRedirect?>? redirect,

  /// The specification for modifying the headers of a matching request prior to delivery of the request to the destination.
  /// Structure is documented below.
  final pulumi.Input<HttpRouteRuleActionRequestHeaderModifier?>?
  requestHeaderModifier,

  /// Specifies the policy on how requests intended for the routes destination are shadowed to a separate mirrored destination.
  /// Structure is documented below.
  final pulumi.Input<HttpRouteRuleActionRequestMirrorPolicy?>?
  requestMirrorPolicy,

  /// The specification for modifying the headers of a response prior to sending the response back to the client.
  /// Structure is documented below.
  final pulumi.Input<HttpRouteRuleActionResponseHeaderModifier?>?
  responseHeaderModifier,

  /// Specifies the retry policy associated with this route.
  /// Structure is documented below.
  final pulumi.Input<HttpRouteRuleActionRetryPolicy?>? retryPolicy,

  /// Specifies the timeout for selected route.
  final pulumi.Input<String?>? timeout,

  /// The specification for rewrite URL before forwarding requests to the destination.
  /// Structure is documented below.
  final pulumi.Input<HttpRouteRuleActionUrlRewrite?>? urlRewrite,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'corsPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            HttpRouteRuleActionCorsPolicy,
            Map<String, dynamic>
          >(corsPolicy, (value) => value.toMap()),
      'destinations':
          ?pulumi.Input.mapOptionalInputValue<
            List<HttpRouteRuleActionDestination>,
            List<Map<String, dynamic>>
          >(
            destinations,
            (value) =>
                pulumi.Input.encodeList<
                  HttpRouteRuleActionDestination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'directResponse':
          ?pulumi.Input.mapOptionalInputValue<
            HttpRouteRuleActionDirectResponse,
            Map<String, dynamic>
          >(directResponse, (value) => value.toMap()),
      'faultInjectionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            HttpRouteRuleActionFaultInjectionPolicy,
            Map<String, dynamic>
          >(faultInjectionPolicy, (value) => value.toMap()),
      'idleTimeout': ?idleTimeout,
      'redirect':
          ?pulumi.Input.mapOptionalInputValue<
            HttpRouteRuleActionRedirect,
            Map<String, dynamic>
          >(redirect, (value) => value.toMap()),
      'requestHeaderModifier':
          ?pulumi.Input.mapOptionalInputValue<
            HttpRouteRuleActionRequestHeaderModifier,
            Map<String, dynamic>
          >(requestHeaderModifier, (value) => value.toMap()),
      'requestMirrorPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            HttpRouteRuleActionRequestMirrorPolicy,
            Map<String, dynamic>
          >(requestMirrorPolicy, (value) => value.toMap()),
      'responseHeaderModifier':
          ?pulumi.Input.mapOptionalInputValue<
            HttpRouteRuleActionResponseHeaderModifier,
            Map<String, dynamic>
          >(responseHeaderModifier, (value) => value.toMap()),
      'retryPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            HttpRouteRuleActionRetryPolicy,
            Map<String, dynamic>
          >(retryPolicy, (value) => value.toMap()),
      'timeout': ?timeout,
      'urlRewrite':
          ?pulumi.Input.mapOptionalInputValue<
            HttpRouteRuleActionUrlRewrite,
            Map<String, dynamic>
          >(urlRewrite, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      corsPolicy: pulumi.decodeOptionalObjectInput(
        map['corsPolicy'],
        HttpRouteRuleActionCorsPolicy.fromMap,
      ),
      destinations: pulumi.decodeOptionalInput(
        map['destinations'],
        (value) => pulumi.decodeObjectList(
          value,
          HttpRouteRuleActionDestination.fromMap,
        ),
      ),
      directResponse: pulumi.decodeOptionalObjectInput(
        map['directResponse'],
        HttpRouteRuleActionDirectResponse.fromMap,
      ),
      faultInjectionPolicy: pulumi.decodeOptionalObjectInput(
        map['faultInjectionPolicy'],
        HttpRouteRuleActionFaultInjectionPolicy.fromMap,
      ),
      idleTimeout: pulumi.decodeOptionalInput(
        map['idleTimeout'],
        pulumi.decodeString,
      ),
      redirect: pulumi.decodeOptionalObjectInput(
        map['redirect'],
        HttpRouteRuleActionRedirect.fromMap,
      ),
      requestHeaderModifier: pulumi.decodeOptionalObjectInput(
        map['requestHeaderModifier'],
        HttpRouteRuleActionRequestHeaderModifier.fromMap,
      ),
      requestMirrorPolicy: pulumi.decodeOptionalObjectInput(
        map['requestMirrorPolicy'],
        HttpRouteRuleActionRequestMirrorPolicy.fromMap,
      ),
      responseHeaderModifier: pulumi.decodeOptionalObjectInput(
        map['responseHeaderModifier'],
        HttpRouteRuleActionResponseHeaderModifier.fromMap,
      ),
      retryPolicy: pulumi.decodeOptionalObjectInput(
        map['retryPolicy'],
        HttpRouteRuleActionRetryPolicy.fromMap,
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeString),
      urlRewrite: pulumi.decodeOptionalObjectInput(
        map['urlRewrite'],
        HttpRouteRuleActionUrlRewrite.fromMap,
      ),
    );
  }
}
