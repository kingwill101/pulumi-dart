import 'package:pulumi/pulumi.dart' as pulumi;

import 'tcp_route_networkservices_v1beta1_args.dart';
import 'tcp_route_route_rule_response_networkservices_v1beta1.dart';

/// Creates a new TcpRoute in a given project and location.
class TcpRouteNetworkservicesV1beta1 extends pulumi.CustomResource {
  /// The timestamp when the resource was created.
  late final pulumi.Output<String> createTime;

  /// Optional. A free-text description of the resource. Max length 1024 characters.
  late final pulumi.Output<String> description;

  /// Optional. Gateways defines a list of gateways this TcpRoute is attached to, as one of the routing rules to route the requests served by the gateway. Each gateway reference should match the pattern: `projects/*/locations/global/gateways/`
  late final pulumi.Output<List<String>> gateways;

  /// Optional. Set of label tags associated with the TcpRoute resource.
  late final pulumi.Output<Map<String, String>> labels;
  late final pulumi.Output<String> location;

  /// Optional. Meshes defines a list of meshes this TcpRoute is attached to, as one of the routing rules to route the requests served by the mesh. Each mesh reference should match the pattern: `projects/*/locations/global/meshes/` The attached Mesh should be of a type SIDECAR
  late final pulumi.Output<List<String>> meshes;

  /// Name of the TcpRoute resource. It matches pattern `projects/*/locations/global/tcpRoutes/tcp_route_name&gt;`.
  late final pulumi.Output<String> name;
  late final pulumi.Output<String> project;

  /// Rules that define how traffic is routed and handled. At least one RouteRule must be supplied. If there are multiple rules then the action taken will be the first rule to match.
  late final pulumi.Output<
    List<TcpRouteRouteRuleResponseNetworkservicesV1beta1>
  >
  rules;

  /// Server-defined URL of this resource
  late final pulumi.Output<String> selfLink;

  /// Required. Short name of the TcpRoute resource to be created.
  late final pulumi.Output<String> tcpRouteId;

  /// The timestamp when the resource was updated.
  late final pulumi.Output<String> updateTime;

  /// Creates a new [TcpRouteNetworkservicesV1beta1].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [TcpRouteNetworkservicesV1beta1]. {@macro pulumi_networkservices_v1beta1_tcp_route_networkservices_v1beta1_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  TcpRouteNetworkservicesV1beta1(
    String name, {
    TcpRouteNetworkservicesV1beta1Args? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:networkservices/v1beta1:TcpRoute',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: ['location', 'project', 'tcpRouteId'],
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
        registerOutput<List<TcpRouteRouteRuleResponseNetworkservicesV1beta1>>(
          'rules',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeObjectList(
              value,
              TcpRouteRouteRuleResponseNetworkservicesV1beta1.fromMap,
            ),
          ),
        );
    selfLink = registerOutput<String>('selfLink');
    tcpRouteId = registerOutput<String>('tcpRouteId');
    updateTime = registerOutput<String>('updateTime');
  }

  /// Creates a typed reference to an existing [TcpRouteNetworkservicesV1beta1] resource.
  TcpRouteNetworkservicesV1beta1.reference(String urn)
    : super(
        'google-native:networkservices/v1beta1:TcpRoute',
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
        registerOutput<List<TcpRouteRouteRuleResponseNetworkservicesV1beta1>>(
          'rules',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeObjectList(
              value,
              TcpRouteRouteRuleResponseNetworkservicesV1beta1.fromMap,
            ),
          ),
        );
    selfLink = registerOutput<String>('selfLink');
    tcpRouteId = registerOutput<String>('tcpRouteId');
    updateTime = registerOutput<String>('updateTime');
  }
}
