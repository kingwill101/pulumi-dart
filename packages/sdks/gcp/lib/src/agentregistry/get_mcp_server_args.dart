// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_agentregistry_get_mcp_server_get_mcp_server_args_doc}
/// Arguments for getMcpServer.
/// {@endtemplate}
/// {@macro pulumi_agentregistry_get_mcp_server_get_mcp_server_args_doc}
class const GetMcpServerArgs({
  /// A filter string that identifies a unique MCP server. This or `mcpServerId` must be set.
  final pulumi.Input<String?>? filter,

  /// The location of the resource.
  ///
  /// - - -
  required final pulumi.Input<String> location,

  /// The unique identifier for the MCP Server. This or `filter` must be set.
  final pulumi.Input<String?>? mcpServerId,

  /// The project in which the resource belongs. If it
  /// is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': ?filter,
      'location': location,
      'mcpServerId': ?mcpServerId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      mcpServerId: pulumi.decodeOptionalInput(
        map['mcpServerId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
