// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'action_gateway_endpoint_insights.dart';
import 'action_gateway_endpoint_version.dart';

/// Input properties used for looking up and filtering ActionGatewayEndpoint resources.
class const ActionGatewayEndpointState({
  /// When the endpoint was created.
  final pulumi.Input<String?>? createdAt,

  /// Insights consent, which applies to every version of the endpoint. See Insights below.
  final pulumi.Input<ActionGatewayEndpointInsights?>? insights,

  /// Whether this is the default endpoint that a generic `/mcp` request resolves to for your user.
  final pulumi.Input<bool?>? isDefault,

  /// The MCP URL that follows the endpoint's current head version. Its host can change when a new head version moves the endpoint to a VPC in another region, so do not treat it as a stable hostname.
  final pulumi.Input<String?>? mcpUrl,

  /// The name of the endpoint, unique among your team's active endpoints. It must contain 1 to 64 characters from `[A-Za-z0-9._-]`. Changing the name renames the endpoint in place.
  final pulumi.Input<String?>? name,

  /// When the endpoint was last modified.
  final pulumi.Input<String?>? updatedAt,

  /// The version the configuration describes. See Version below. Changing it publishes a new head version.
  final pulumi.Input<ActionGatewayEndpointVersion?>? version,

  /// The MCP URL pinned to the current head version. It is stable only while Terraform owns the head.
  final pulumi.Input<String?>? versionMcpUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'insights':
          ?pulumi.Input.mapOptionalInputValue<
            ActionGatewayEndpointInsights,
            Map<String, dynamic>
          >(insights, (value) => value.toMap()),
      'isDefault': ?isDefault,
      'mcpUrl': ?mcpUrl,
      'name': ?name,
      'updatedAt': ?updatedAt,
      'version':
          ?pulumi.Input.mapOptionalInputValue<
            ActionGatewayEndpointVersion,
            Map<String, dynamic>
          >(version, (value) => value.toMap()),
      'versionMcpUrl': ?versionMcpUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      insights: pulumi.decodeOptionalObjectInput(
        map['insights'],
        ActionGatewayEndpointInsights.fromMap,
      ),
      isDefault: pulumi.decodeOptionalInput(
        map['isDefault'],
        pulumi.decodeBool,
      ),
      mcpUrl: pulumi.decodeOptionalInput(map['mcpUrl'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalObjectInput(
        map['version'],
        ActionGatewayEndpointVersion.fromMap,
      ),
      versionMcpUrl: pulumi.decodeOptionalInput(
        map['versionMcpUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
