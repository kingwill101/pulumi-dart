// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_mcp_server_interface.dart';
import 'get_mcp_server_tool.dart';

/// Result data returned by getMcpServer.
class const GetMcpServerResult({
  /// Attributes of the Agent.
  final Map<String, String>? attributes,

  /// Create time.
  final String? createTime,

  /// The description of the MCP Server.
  final String? description,

  /// The display name of the MCP Server.
  final String? displayName,
  final String? filter,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The connection details for the MCP Server.
  final List<GetMcpServerInterface>? interfaces,
  final String? location,
  final String? mcpServerId,
  final String? project,

  /// A list of tools available with the MCP Server.
  final List<GetMcpServerTool>? tools,

  /// Update time.
  final String? updateTime,

  /// The URN of the MCP Server.
  final String? urn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes': ?attributes,
      'createTime': ?createTime,
      'description': ?description,
      'displayName': ?displayName,
      'filter': ?filter,
      'id': ?id,
      'interfaces': ?switch (interfaces) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetMcpServerInterface, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'location': ?location,
      'mcpServerId': ?mcpServerId,
      'project': ?project,
      'tools': ?switch (tools) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetMcpServerTool, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'updateTime': ?updateTime,
      'urn': ?urn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeOptional(
        map['attributes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      interfaces: pulumi.decodeOptional(
        map['interfaces'],
        (value) =>
            pulumi.decodeObjectList(value, GetMcpServerInterface.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      mcpServerId: pulumi.decodeOptional(
        map['mcpServerId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      tools: pulumi.decodeOptional(
        map['tools'],
        (value) => pulumi.decodeObjectList(value, GetMcpServerTool.fromMap),
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      urn: pulumi.decodeOptional(map['urn'], pulumi.decodeString),
    );
  }
}
