import 'package:pulumi/pulumi.dart' as pulumi;

import 'grpc_route_networkservices_v1beta1_args.dart';
import 'grpc_route_route_rule_response_networkservices_v1beta1.dart';

/// Creates a new GrpcRoute in a given project and location.
class GrpcRouteNetworkservicesV1beta1 extends pulumi.CustomResource {
  /// The timestamp when the resource was created.
  late final pulumi.Output<String> createTime;

  /// Optional. A free-text description of the resource. Max length 1024 characters.
  late final pulumi.Output<String> description;

  /// Optional. Gateways defines a list of gateways this GrpcRoute is attached to, as one of the routing rules to route the requests served by the gateway. Each gateway reference should match the pattern: `projects/*/locations/global/gateways/`
  late final pulumi.Output<List<String>> gateways;

  /// Required. Short name of the GrpcRoute resource to be created.
  late final pulumi.Output<String> grpcRouteId;

  /// Service hostnames with an optional port for which this route describes traffic. Format: [:] Hostname is the fully qualified domain name of a network host. This matches the RFC 1123 definition of a hostname with 2 notable exceptions: - IPs are not allowed. - A hostname may be prefixed with a wildcard label (`*.`). The wildcard label must appear by itself as the first label. Hostname can be "precise" which is a domain name without the terminating dot of a network host (e.g. `foo.example.com`) or "wildcard", which is a domain name prefixed with a single wildcard label (e.g. `*.example.com`). Note that as per RFC1035 and RFC1123, a label must consist of lower case alphanumeric characters or '-', and must start and end with an alphanumeric character. No other punctuation is allowed. The routes associated with a Mesh or Gateway must have unique hostnames. If you attempt to attach multiple routes with conflicting hostnames, the configuration will be rejected. For example, while it is acceptable for routes for the hostnames `*.foo.bar.com` and `*.bar.com` to be associated with the same route, it is not possible to associate two routes both with `*.bar.com` or both with `bar.com`. If a port is specified, then gRPC clients must use the channel URI with the port to match this rule (i.e. "xds:///service:123"), otherwise they must supply the URI without a port (i.e. "xds:///service").
  late final pulumi.Output<List<String>> hostnames;

  /// Optional. Set of label tags associated with the GrpcRoute resource.
  late final pulumi.Output<Map<String, String>> labels;
  late final pulumi.Output<String> location;

  /// Optional. Meshes defines a list of meshes this GrpcRoute is attached to, as one of the routing rules to route the requests served by the mesh. Each mesh reference should match the pattern: `projects/*/locations/global/meshes/`
  late final pulumi.Output<List<String>> meshes;

  /// Name of the GrpcRoute resource. It matches pattern `projects/*/locations/global/grpcRoutes/`
  late final pulumi.Output<String> name;
  late final pulumi.Output<String> project;

  /// A list of detailed rules defining how to route traffic. Within a single GrpcRoute, the GrpcRoute.RouteAction associated with the first matching GrpcRoute.RouteRule will be executed. At least one rule must be supplied.
  late final pulumi.Output<
    List<GrpcRouteRouteRuleResponseNetworkservicesV1beta1>
  >
  rules;

  /// Server-defined URL of this resource
  late final pulumi.Output<String> selfLink;

  /// The timestamp when the resource was updated.
  late final pulumi.Output<String> updateTime;

  /// Creates a new [GrpcRouteNetworkservicesV1beta1].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [GrpcRouteNetworkservicesV1beta1]. {@macro pulumi_networkservices_v1beta1_grpc_route_networkservices_v1beta1_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  GrpcRouteNetworkservicesV1beta1(
    String name, {
    GrpcRouteNetworkservicesV1beta1Args? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:networkservices/v1beta1:GrpcRoute',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: ['grpcRouteId', 'location', 'project'],
         ).merge(options),
       ) {
    createTime = registerOutput<String>('createTime');
    description = registerOutput<String>('description');
    gateways = registerOutput<List<String>>(
      'gateways',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    grpcRouteId = registerOutput<String>('grpcRouteId');
    hostnames = registerOutput<List<String>>(
      'hostnames',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    location = registerOutput<String>('location');
    meshes = registerOutput<List<String>>(
      'meshes',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    this.name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    rules =
        registerOutput<List<GrpcRouteRouteRuleResponseNetworkservicesV1beta1>>(
          'rules',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeObjectList(
              value,
              GrpcRouteRouteRuleResponseNetworkservicesV1beta1.fromMap,
            ),
          ),
        );
    selfLink = registerOutput<String>('selfLink');
    updateTime = registerOutput<String>('updateTime');
  }

  /// Creates a typed reference to an existing [GrpcRouteNetworkservicesV1beta1] resource.
  GrpcRouteNetworkservicesV1beta1.reference(String urn)
    : super(
        'google-native:networkservices/v1beta1:GrpcRoute',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    createTime = registerOutput<String>('createTime');
    description = registerOutput<String>('description');
    gateways = registerOutput<List<String>>(
      'gateways',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    grpcRouteId = registerOutput<String>('grpcRouteId');
    hostnames = registerOutput<List<String>>(
      'hostnames',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    location = registerOutput<String>('location');
    meshes = registerOutput<List<String>>(
      'meshes',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    rules =
        registerOutput<List<GrpcRouteRouteRuleResponseNetworkservicesV1beta1>>(
          'rules',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeObjectList(
              value,
              GrpcRouteRouteRuleResponseNetworkservicesV1beta1.fromMap,
            ),
          ),
        );
    selfLink = registerOutput<String>('selfLink');
    updateTime = registerOutput<String>('updateTime');
  }
}
