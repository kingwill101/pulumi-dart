import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_protocols_args.dart';
import 'project_protocols_state.dart';

class ProjectProtocols extends pulumi.CustomResource {
  /// Whether the GraphQL API is enabled. Unlike `rest`, this applies to requests made with an API key too. Left unset, the protocol is not managed; removing the attribute from the configuration enables it again.
  late final pulumi.Output<bool?> graphql;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// Whether the REST API is enabled. Left unset, the protocol is not managed; removing the attribute from the configuration enables it again.
  late final pulumi.Output<bool?> rest;

  /// Whether Realtime over WebSocket is enabled. Left unset, the protocol is not managed; removing the attribute from the configuration enables it again.
  late final pulumi.Output<bool?> websocket;

  /// Creates a new [ProjectProtocols].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ProjectProtocols]. {@macro pulumi_index_project_protocols_project_protocols_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ProjectProtocols(
    String name, {
    ProjectProtocolsArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/projectProtocols:ProjectProtocols',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.2',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    graphql = registerOutput<bool?>('graphql');
    projectId = registerOutput<String>('projectId');
    rest = registerOutput<bool?>('rest');
    websocket = registerOutput<bool?>('websocket');
  }

  /// Gets an existing [ProjectProtocols] resource's state with the given [name] and [id].
  static ProjectProtocols get(
    String name,
    pulumi.Input<String> id, {
    ProjectProtocolsState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return ProjectProtocols._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  ProjectProtocols._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/projectProtocols:ProjectProtocols',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    graphql = registerOutput<bool?>('graphql');
    projectId = registerOutput<String>('projectId');
    rest = registerOutput<bool?>('rest');
    websocket = registerOutput<bool?>('websocket');
  }

  /// Creates a typed reference to an existing [ProjectProtocols] resource.
  ProjectProtocols.reference(String urn)
    : super(
        'appwrite:index/projectProtocols:ProjectProtocols',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    graphql = registerOutput<bool?>('graphql');
    projectId = registerOutput<String>('projectId');
    rest = registerOutput<bool?>('rest');
    websocket = registerOutput<bool?>('websocket');
  }
}
