// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tls_route_route_rule.dart';

/// {@template pulumi_networkservices_v1_tls_route_args_doc}
/// The set of arguments for TlsRoute.
/// {@endtemplate}
/// {@macro pulumi_networkservices_v1_tls_route_args_doc}
class const TlsRouteArgs({
  /// Optional. A free-text description of the resource. Max length 1024 characters.
  final pulumi.Input<String?>? description,

  /// Optional. Gateways defines a list of gateways this TlsRoute is attached to, as one of the routing rules to route the requests served by the gateway. Each gateway reference should match the pattern: `projects/*/locations/global/gateways/`
  final pulumi.Input<List<String>?>? gateways,

  /// Optional. Set of label tags associated with the TlsRoute resource.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// Optional. Meshes defines a list of meshes this TlsRoute is attached to, as one of the routing rules to route the requests served by the mesh. Each mesh reference should match the pattern: `projects/*/locations/global/meshes/` The attached Mesh should be of a type SIDECAR
  final pulumi.Input<List<String>?>? meshes,

  /// Name of the TlsRoute resource. It matches pattern `projects/*/locations/global/tlsRoutes/tls_route_name&gt;`.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Rules that define how traffic is routed and handled. At least one RouteRule must be supplied. If there are multiple rules then the action taken will be the first rule to match.
  required final pulumi.Input<List<TlsRouteRouteRule>> rules,

  /// Required. Short name of the TlsRoute resource to be created.
  required final pulumi.Input<String> tlsRouteId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'gateways': ?gateways,
      'labels': ?labels,
      'location': ?location,
      'meshes': ?meshes,
      'name': ?name,
      'project': ?project,
      'rules':
          pulumi.Input.mapInputValue<
            List<TlsRouteRouteRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  TlsRouteRouteRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tlsRouteId': tlsRouteId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      gateways: pulumi.decodeOptionalInput(
        map['gateways'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      meshes: pulumi.decodeOptionalInput(
        map['meshes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, TlsRouteRouteRule.fromMap),
      ),
      tlsRouteId: pulumi.decodeInput(map['tlsRouteId'], pulumi.decodeString),
    );
  }
}
