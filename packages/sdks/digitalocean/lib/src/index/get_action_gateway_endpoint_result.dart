// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_action_gateway_endpoint_insight.dart';
import 'get_action_gateway_endpoint_version.dart';

/// Result data returned by getActionGatewayEndpoint.
class const GetActionGatewayEndpointResult({
  final String? actorId,

  /// When the endpoint was created.
  final String? createdAt,
  final String? id,
  final List<GetActionGatewayEndpointInsight>? insights,

  /// Whether this is the default endpoint that a generic `/mcp` request resolves to for your user.
  final bool? isDefault,

  /// The MCP URL that follows the endpoint's current head version.
  final String? mcpUrl,
  final String? name,

  /// When the endpoint was last modified.
  final String? updatedAt,

  /// The MCP URL pinned to the current head version.
  final String? versionMcpUrl,

  /// The head version the endpoint resolves to, with `actorId`, `tools`, `pinnedTools`, `policy`, `config`, `network`, `id`, `versionNumber`, and `promotedFromVersionNumber` as described on the `digitalocean.ActionGatewayEndpoint` resource page. An endpoint with no live version exports no `version` block.
  final List<GetActionGatewayEndpointVersion>? versions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actorId': ?actorId,
      'createdAt': ?createdAt,
      'id': ?id,
      'insights': ?switch (insights) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetActionGatewayEndpointInsight,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'isDefault': ?isDefault,
      'mcpUrl': ?mcpUrl,
      'name': ?name,
      'updatedAt': ?updatedAt,
      'versionMcpUrl': ?versionMcpUrl,
      'versions': ?switch (versions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetActionGatewayEndpointVersion,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actorId: pulumi.decodeOptional(map['actorId'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      insights: pulumi.decodeOptional(
        map['insights'],
        (value) => pulumi.decodeObjectList(
          value,
          GetActionGatewayEndpointInsight.fromMap,
        ),
      ),
      isDefault: pulumi.decodeOptional(map['isDefault'], pulumi.decodeBool),
      mcpUrl: pulumi.decodeOptional(map['mcpUrl'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      versionMcpUrl: pulumi.decodeOptional(
        map['versionMcpUrl'],
        pulumi.decodeString,
      ),
      versions: pulumi.decodeOptional(
        map['versions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetActionGatewayEndpointVersion.fromMap,
        ),
      ),
    );
  }
}
