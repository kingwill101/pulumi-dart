// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analyst_agent_persona_mcp_data_source_request_header.dart';

class const AnalystAgentPersonaMcpDataSource({
  /// Input only. The API key of the MCP server.
  final pulumi.Input<String?>? apiKey,

  /// The HTTP header when the API key is passed in a request header
  /// (e.g. 'x-api-key', 'api-key', 'X-Auth-Token').
  final pulumi.Input<String?>? apiKeyHeader,

  /// The API key parameter name.
  final pulumi.Input<String?>? apiKeyName,

  /// The client ID for authentication.
  final pulumi.Input<String?>? clientId,

  /// Input only. The client secret for authentication.
  final pulumi.Input<String?>? clientSecret,

  /// The description of the MCP agent.
  required final pulumi.Input<String> description,

  /// The display name of the persona, shown to users.
  required final pulumi.Input<String> displayName,

  /// Whether this external data source is enabled for the current analysis.
  required final pulumi.Input<bool> enabled,

  /// The URL to use for retrieving the OAuth token.
  final pulumi.Input<String?>? oauthTokenUrl,

  /// The custom prompt for the MCP agent.
  final pulumi.Input<String?>? prompt,

  /// Additional HTTP headers sent on every request to the MCP server, for
  /// example a static header required by an API gateway. Headers managed by the
  /// agent take precedence and cannot be set here. When empty, no additional
  /// headers are sent.
  final pulumi.Input<List<AnalystAgentPersonaMcpDataSourceRequestHeader>?>?
  requestHeaders,

  /// The URL of the MCP server.
  required final pulumi.Input<String> serverUrl,

  /// The HTTP header name used to pass the agent session ID in MCP server
  /// requests (defaults to 'X-Session-Id' when unset). Must be a valid HTTP
  /// header field name (RFC 9110 token).
  final pulumi.Input<String?>? sessionIdHeader,

  /// The HTTP header name used to pass the agent task ID in MCP server
  /// requests (defaults to 'X-Task-Id' when unset). Must be a valid HTTP
  /// header field name (RFC 9110 token).
  final pulumi.Input<String?>? taskIdHeader,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey': ?apiKey,
      'apiKeyHeader': ?apiKeyHeader,
      'apiKeyName': ?apiKeyName,
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'description': description,
      'displayName': displayName,
      'enabled': enabled,
      'oauthTokenUrl': ?oauthTokenUrl,
      'prompt': ?prompt,
      'requestHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<AnalystAgentPersonaMcpDataSourceRequestHeader>,
            List<Map<String, dynamic>>
          >(
            requestHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  AnalystAgentPersonaMcpDataSourceRequestHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serverUrl': serverUrl,
      'sessionIdHeader': ?sessionIdHeader,
      'taskIdHeader': ?taskIdHeader,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeOptionalInput(map['apiKey'], pulumi.decodeString),
      apiKeyHeader: pulumi.decodeOptionalInput(
        map['apiKeyHeader'],
        pulumi.decodeString,
      ),
      apiKeyName: pulumi.decodeOptionalInput(
        map['apiKeyName'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      oauthTokenUrl: pulumi.decodeOptionalInput(
        map['oauthTokenUrl'],
        pulumi.decodeString,
      ),
      prompt: pulumi.decodeOptionalInput(map['prompt'], pulumi.decodeString),
      requestHeaders: pulumi.decodeOptionalInput(
        map['requestHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          AnalystAgentPersonaMcpDataSourceRequestHeader.fromMap,
        ),
      ),
      serverUrl: pulumi.decodeInput(map['serverUrl'], pulumi.decodeString),
      sessionIdHeader: pulumi.decodeOptionalInput(
        map['sessionIdHeader'],
        pulumi.decodeString,
      ),
      taskIdHeader: pulumi.decodeOptionalInput(
        map['taskIdHeader'],
        pulumi.decodeString,
      ),
    );
  }
}
