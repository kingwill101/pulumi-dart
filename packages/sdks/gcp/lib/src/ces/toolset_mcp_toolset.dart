// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'toolset_mcp_toolset_api_authentication.dart';
import 'toolset_mcp_toolset_service_directory_config.dart';
import 'toolset_mcp_toolset_tls_config.dart';
import 'toolset_mcp_toolset_tool_override.dart';

class const ToolsetMcpToolset({
  /// Authentication information required to access tools and execute a tool
  /// against the MCP server. For API key auth, the API key can only be sent in
  /// the request header; sending it via query parameters is not supported.
  /// Structure is documented below.
  final pulumi.Input<ToolsetMcpToolsetApiAuthentication?>? apiAuthentication,

  /// The custom headers to send in the request to the MCP server. The values
  /// must be in the format `$context.variables.&lt;name_of_variable&gt;` and can be
  /// set in the session variables. See
  /// https://docs.cloud.google.com/customer-engagement-ai/conversational-agents/ps/tool/open-api#openapi-injection
  /// for more details.
  final pulumi.Input<Map<String, String>?>? customHeaders,

  /// The address of the MCP server, for example, "https://example.com/mcp/". If
  /// the server is built with the MCP SDK, the url should be suffixed with
  /// "/mcp/". Only Streamable HTTP transport based servers are supported. See
  /// https://modelcontextprotocol.io/specification/2025-03-26/basic/transports#streamable-http
  /// for more details.
  required final pulumi.Input<String> serverAddress,

  /// Service Directory configuration for VPC-SC, used to resolve service names
  /// within a perimeter.
  /// Structure is documented below.
  final pulumi.Input<ToolsetMcpToolsetServiceDirectoryConfig?>?
  serviceDirectoryConfig,

  /// The TLS configuration. Includes the custom server certificates that the
  /// client should trust.
  /// Structure is documented below.
  final pulumi.Input<ToolsetMcpToolsetTlsConfig?>? tlsConfig,

  /// A list of tool overrides for the toolset.
  /// Structure is documented below.
  final pulumi.Input<List<ToolsetMcpToolsetToolOverride>?>? toolOverrides,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiAuthentication':
          ?pulumi.Input.mapOptionalInputValue<
            ToolsetMcpToolsetApiAuthentication,
            Map<String, dynamic>
          >(apiAuthentication, (value) => value.toMap()),
      'customHeaders': ?customHeaders,
      'serverAddress': serverAddress,
      'serviceDirectoryConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ToolsetMcpToolsetServiceDirectoryConfig,
            Map<String, dynamic>
          >(serviceDirectoryConfig, (value) => value.toMap()),
      'tlsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ToolsetMcpToolsetTlsConfig,
            Map<String, dynamic>
          >(tlsConfig, (value) => value.toMap()),
      'toolOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<ToolsetMcpToolsetToolOverride>,
            List<Map<String, dynamic>>
          >(
            toolOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  ToolsetMcpToolsetToolOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiAuthentication: pulumi.decodeOptionalObjectInput(
        map['apiAuthentication'],
        ToolsetMcpToolsetApiAuthentication.fromMap,
      ),
      customHeaders: pulumi.decodeOptionalInput(
        map['customHeaders'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      serverAddress: pulumi.decodeInput(
        map['serverAddress'],
        pulumi.decodeString,
      ),
      serviceDirectoryConfig: pulumi.decodeOptionalObjectInput(
        map['serviceDirectoryConfig'],
        ToolsetMcpToolsetServiceDirectoryConfig.fromMap,
      ),
      tlsConfig: pulumi.decodeOptionalObjectInput(
        map['tlsConfig'],
        ToolsetMcpToolsetTlsConfig.fromMap,
      ),
      toolOverrides: pulumi.decodeOptionalInput(
        map['toolOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          ToolsetMcpToolsetToolOverride.fromMap,
        ),
      ),
    );
  }
}
