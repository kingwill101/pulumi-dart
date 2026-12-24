// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_redirect_action_response_compute_v1.dart';
import 'http_route_action_response_compute_v1.dart';

/// A path-matching rule for a URL. If matched, will use the specified BackendService to handle the traffic arriving at this URL.
class const PathRuleResponseComputeV1({
  /// The list of path patterns to match. Each must start with / and the only place a * is allowed is at the end following a /. The string fed to the path matcher does not include any text after the first ? or #, and those chars are not allowed here.
  required final pulumi.Input<List<String>> paths,

  /// In response to a matching path, the load balancer performs advanced routing actions, such as URL rewrites and header transformations, before forwarding the request to the selected backend. If routeAction specifies any weightedBackendServices, service must not be set. Conversely if service is set, routeAction cannot contain any weightedBackendServices. Only one of routeAction or urlRedirect must be set. URL maps for classic Application Load Balancers only support the urlRewrite action within a path rule's routeAction.
  required final pulumi.Input<HttpRouteActionResponseComputeV1> routeAction,

  /// The full or partial URL of the backend service resource to which traffic is directed if this rule is matched. If routeAction is also specified, advanced routing actions, such as URL rewrites, take effect before sending the request to the backend. However, if service is specified, routeAction cannot contain any weightedBackendServices. Conversely, if routeAction specifies any weightedBackendServices, service must not be specified. Only one of urlRedirect, service or routeAction.weightedBackendService must be set.
  required final pulumi.Input<String> service,

  /// When a path pattern is matched, the request is redirected to a URL specified by urlRedirect. If urlRedirect is specified, service or routeAction must not be set. Not supported when the URL map is bound to a target gRPC proxy.
  required final pulumi.Input<HttpRedirectActionResponseComputeV1> urlRedirect,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'paths': paths,
      'routeAction':
          pulumi.Input.mapInputValue<
            HttpRouteActionResponseComputeV1,
            Map<String, dynamic>
          >(routeAction, (value) => value.toMap()),
      'service': service,
      'urlRedirect':
          pulumi.Input.mapInputValue<
            HttpRedirectActionResponseComputeV1,
            Map<String, dynamic>
          >(urlRedirect, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      paths: pulumi.decodeInput(
        map['paths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      routeAction: pulumi.decodeObjectInput(
        map['routeAction'],
        HttpRouteActionResponseComputeV1.fromMap,
      ),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
      urlRedirect: pulumi.decodeObjectInput(
        map['urlRedirect'],
        HttpRedirectActionResponseComputeV1.fromMap,
      ),
    );
  }
}
