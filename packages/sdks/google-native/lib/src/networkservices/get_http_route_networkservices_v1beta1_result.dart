// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_route_route_rule_response_networkservices_v1beta1.dart';

/// Result data returned by getHttpRoute.
class const GetHttpRouteNetworkservicesV1beta1Result({
  /// The timestamp when the resource was created.
  final String? createTime,

  /// Optional. A free-text description of the resource. Max length 1024 characters.
  final String? description,

  /// Optional. Gateways defines a list of gateways this HttpRoute is attached to, as one of the routing rules to route the requests served by the gateway. Each gateway reference should match the pattern: `projects/*/locations/global/gateways/`
  final List<String>? gateways,

  /// Hostnames define a set of hosts that should match against the HTTP host header to select a HttpRoute to process the request. Hostname is the fully qualified domain name of a network host, as defined by RFC 1123 with the exception that: - IPs are not allowed. - A hostname may be prefixed with a wildcard label (`*.`). The wildcard label must appear by itself as the first label. Hostname can be "precise" which is a domain name without the terminating dot of a network host (e.g. `foo.example.com`) or "wildcard", which is a domain name prefixed with a single wildcard label (e.g. `*.example.com`). Note that as per RFC1035 and RFC1123, a label must consist of lower case alphanumeric characters or '-', and must start and end with an alphanumeric character. No other punctuation is allowed. The routes associated with a Mesh or Gateways must have unique hostnames. If you attempt to attach multiple routes with conflicting hostnames, the configuration will be rejected. For example, while it is acceptable for routes for the hostnames `*.foo.bar.com` and `*.bar.com` to be associated with the same Mesh (or Gateways under the same scope), it is not possible to associate two routes both with `*.bar.com` or both with `bar.com`.
  final List<String>? hostnames,

  /// Optional. Set of label tags associated with the HttpRoute resource.
  final Map<String, String>? labels,

  /// Optional. Meshes defines a list of meshes this HttpRoute is attached to, as one of the routing rules to route the requests served by the mesh. Each mesh reference should match the pattern: `projects/*/locations/global/meshes/` The attached Mesh should be of a type SIDECAR
  final List<String>? meshes,

  /// Name of the HttpRoute resource. It matches pattern `projects/*/locations/global/httpRoutes/http_route_name&gt;`.
  final String? name,

  /// Rules that define how traffic is routed and handled. Rules will be matched sequentially based on the RouteMatch specified for the rule.
  final List<HttpRouteRouteRuleResponseNetworkservicesV1beta1>? rules,

  /// Server-defined URL of this resource
  final String? selfLink,

  /// The timestamp when the resource was updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'gateways': ?gateways,
      'hostnames': ?hostnames,
      'labels': ?labels,
      'meshes': ?meshes,
      'name': ?name,
      'rules': ?switch (rules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            HttpRouteRouteRuleResponseNetworkservicesV1beta1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'selfLink': ?selfLink,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      gateways: pulumi.decodeOptional(
        map['gateways'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hostnames: pulumi.decodeOptional(
        map['hostnames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      meshes: pulumi.decodeOptional(
        map['meshes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      rules: pulumi.decodeOptional(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          HttpRouteRouteRuleResponseNetworkservicesV1beta1.fromMap,
        ),
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
