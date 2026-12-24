import 'package:pulumi/pulumi.dart' as pulumi;

import 'mesh_networkservices_v1beta1_args.dart';

/// Creates a new Mesh in a given project and location.
class MeshNetworkservicesV1beta1 extends pulumi.CustomResource {
  /// The timestamp when the resource was created.
  late final pulumi.Output<String> createTime;

  /// Optional. A free-text description of the resource. Max length 1024 characters.
  late final pulumi.Output<String> description;

  /// Optional. If set to a valid TCP port (1-65535), instructs the SIDECAR proxy to listen on the specified port of localhost (127.0.0.1) address. The SIDECAR proxy will expect all traffic to be redirected to this port regardless of its actual ip:port destination. If unset, a port '15001' is used as the interception port. This is applicable only for sidecar proxy deployments.
  late final pulumi.Output<int> interceptionPort;

  /// Optional. Set of label tags associated with the Mesh resource.
  late final pulumi.Output<Map<String, String>> labels;
  late final pulumi.Output<String> location;

  /// Required. Short name of the Mesh resource to be created.
  late final pulumi.Output<String> meshId;

  /// Name of the Mesh resource. It matches pattern `projects/*/locations/global/meshes/`.
  late final pulumi.Output<String> name;
  late final pulumi.Output<String> project;

  /// Server-defined URL of this resource
  late final pulumi.Output<String> selfLink;

  /// The timestamp when the resource was updated.
  late final pulumi.Output<String> updateTime;

  /// Creates a new [MeshNetworkservicesV1beta1].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [MeshNetworkservicesV1beta1]. {@macro pulumi_networkservices_v1beta1_mesh_networkservices_v1beta1_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  MeshNetworkservicesV1beta1(
    String name, {
    MeshNetworkservicesV1beta1Args? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:networkservices/v1beta1:Mesh',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: ['location', 'meshId', 'project'],
         ).merge(options),
       ) {
    createTime = registerOutput<String>('createTime');
    description = registerOutput<String>('description');
    interceptionPort = registerOutput<int>('interceptionPort');
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    location = registerOutput<String>('location');
    meshId = registerOutput<String>('meshId');
    this.name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    selfLink = registerOutput<String>('selfLink');
    updateTime = registerOutput<String>('updateTime');
  }

  /// Creates a typed reference to an existing [MeshNetworkservicesV1beta1] resource.
  MeshNetworkservicesV1beta1.reference(String urn)
    : super(
        'google-native:networkservices/v1beta1:Mesh',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    createTime = registerOutput<String>('createTime');
    description = registerOutput<String>('description');
    interceptionPort = registerOutput<int>('interceptionPort');
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    location = registerOutput<String>('location');
    meshId = registerOutput<String>('meshId');
    name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    selfLink = registerOutput<String>('selfLink');
    updateTime = registerOutput<String>('updateTime');
  }
}
