import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_project_protocols_project_protocols_args_doc}
/// The set of arguments for ProjectProtocols.
/// {@endtemplate}
/// {@macro pulumi_index_project_protocols_project_protocols_args_doc}
class const ProjectProtocolsArgs({
  /// Whether the GraphQL API is enabled. Unlike `rest`, this applies to requests made with an API key too. Left unset, the protocol is not managed; removing the attribute from the configuration enables it again.
  final pulumi.Input<bool?>? graphql,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// Whether the REST API is enabled. Left unset, the protocol is not managed; removing the attribute from the configuration enables it again.
  final pulumi.Input<bool?>? rest,

  /// Whether Realtime over WebSocket is enabled. Left unset, the protocol is not managed; removing the attribute from the configuration enables it again.
  final pulumi.Input<bool?>? websocket,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'graphql': ?graphql,
      'projectId': ?projectId,
      'rest': ?rest,
      'websocket': ?websocket,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      graphql: pulumi.decodeOptionalInput(map['graphql'], pulumi.decodeBool),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      rest: pulumi.decodeOptionalInput(map['rest'], pulumi.decodeBool),
      websocket: pulumi.decodeOptionalInput(
        map['websocket'],
        pulumi.decodeBool,
      ),
    );
  }
}
