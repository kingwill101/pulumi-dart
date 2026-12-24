import 'package:pulumi/pulumi.dart' as pulumi;

import 'federation_metastore_v1alpha_args.dart';

/// Creates a metastore federation in a project and location.
class FederationMetastoreV1alpha extends pulumi.CustomResource {
  /// A map from BackendMetastore rank to BackendMetastores from which the federation service serves metadata at query time. The map key represents the order in which BackendMetastores should be evaluated to resolve database names at query time and should be greater than or equal to zero. A BackendMetastore with a lower number will be evaluated before a BackendMetastore with a higher number.
  late final pulumi.Output<Map<String, String>> backendMetastores;

  /// The time when the metastore federation was created.
  late final pulumi.Output<String> createTime;

  /// The federation endpoint.
  late final pulumi.Output<String> endpointUri;

  /// Required. The ID of the metastore federation, which is used as the final component of the metastore federation's name.This value must be between 2 and 63 characters long inclusive, begin with a letter, end with a letter or number, and consist of alpha-numeric ASCII characters or hyphens.
  late final pulumi.Output<String> federationId;

  /// User-defined labels for the metastore federation.
  late final pulumi.Output<Map<String, String>> labels;
  late final pulumi.Output<String> location;

  /// Immutable. The relative resource name of the federation, of the form: projects/{project_number}/locations/{location_id}/federations/{federation_id}`.
  late final pulumi.Output<String> name;
  late final pulumi.Output<String> project;

  /// Optional. A request ID. Specify a unique request ID to allow the server to ignore the request if it has completed. The server will ignore subsequent requests that provide a duplicate request ID for at least 60 minutes after the first request.For example, if an initial request times out, followed by another request with the same request ID, the server ignores the second request to prevent the creation of duplicate commitments.The request ID must be a valid UUID (https://en.wikipedia.org/wiki/Universally_unique_identifier#Format) A zero UUID (00000000-0000-0000-0000-000000000000) is not supported.
  late final pulumi.Output<String?> requestId;

  /// The current state of the federation.
  late final pulumi.Output<String> state;

  /// Additional information about the current state of the metastore federation, if available.
  late final pulumi.Output<String> stateMessage;

  /// The globally unique resource identifier of the metastore federation.
  late final pulumi.Output<String> uid;

  /// The time when the metastore federation was last updated.
  late final pulumi.Output<String> updateTime;

  /// Immutable. The Apache Hive metastore version of the federation. All backend metastore versions must be compatible with the federation version.
  late final pulumi.Output<String> version;

  /// Creates a new [FederationMetastoreV1alpha].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [FederationMetastoreV1alpha]. {@macro pulumi_metastore_v1alpha_federation_metastore_v1alpha_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  FederationMetastoreV1alpha(
    String name, {
    FederationMetastoreV1alphaArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:metastore/v1alpha:Federation',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: ['federationId', 'location', 'project'],
         ).merge(options),
       ) {
    backendMetastores = registerOutput<Map<String, String>>(
      'backendMetastores',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    createTime = registerOutput<String>('createTime');
    endpointUri = registerOutput<String>('endpointUri');
    federationId = registerOutput<String>('federationId');
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    location = registerOutput<String>('location');
    this.name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    requestId = registerOutput<String?>('requestId');
    state = registerOutput<String>('state');
    stateMessage = registerOutput<String>('stateMessage');
    uid = registerOutput<String>('uid');
    updateTime = registerOutput<String>('updateTime');
    version = registerOutput<String>('version');
  }

  /// Creates a typed reference to an existing [FederationMetastoreV1alpha] resource.
  FederationMetastoreV1alpha.reference(String urn)
    : super(
        'google-native:metastore/v1alpha:Federation',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    backendMetastores = registerOutput<Map<String, String>>(
      'backendMetastores',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    createTime = registerOutput<String>('createTime');
    endpointUri = registerOutput<String>('endpointUri');
    federationId = registerOutput<String>('federationId');
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    location = registerOutput<String>('location');
    name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    requestId = registerOutput<String?>('requestId');
    state = registerOutput<String>('state');
    stateMessage = registerOutput<String>('stateMessage');
    uid = registerOutput<String>('uid');
    updateTime = registerOutput<String>('updateTime');
    version = registerOutput<String>('version');
  }
}
