// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tool_open_api_tool_api_authentication.dart';
import 'tool_open_api_tool_service_directory_config.dart';
import 'tool_open_api_tool_tls_config.dart';

class const ToolOpenApiTool({
  /// (Output)
  /// Authentication information required for calling the remote agent.
  /// Structure is documented below.
  final pulumi.Input<List<ToolOpenApiToolApiAuthentication>?>?
  apiAuthentications,

  /// (Output)
  /// The description of the system tool.
  final pulumi.Input<String?>? description,

  /// (Output)
  /// If true, the agent will ignore unknown fields in the API response.
  final pulumi.Input<bool?>? ignoreUnknownFields,

  /// (Output)
  /// The name of the system tool.
  final pulumi.Input<String?>? name,

  /// (Output)
  /// The OpenAPI schema in JSON or YAML format.
  final pulumi.Input<String?>? openApiSchema,

  /// (Output)
  /// Configuration for tools using Service Directory.
  /// Structure is documented below.
  final pulumi.Input<List<ToolOpenApiToolServiceDirectoryConfig>?>?
  serviceDirectoryConfigs,

  /// (Output)
  /// The TLS configuration.
  /// Structure is documented below.
  final pulumi.Input<List<ToolOpenApiToolTlsConfig>?>? tlsConfigs,

  /// (Output)
  /// The URL where this interface is available. Must be a valid absolute
  /// HTTPS URL in production.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiAuthentications':
          ?pulumi.Input.mapOptionalInputValue<
            List<ToolOpenApiToolApiAuthentication>,
            List<Map<String, dynamic>>
          >(
            apiAuthentications,
            (value) =>
                pulumi.Input.encodeList<
                  ToolOpenApiToolApiAuthentication,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'ignoreUnknownFields': ?ignoreUnknownFields,
      'name': ?name,
      'openApiSchema': ?openApiSchema,
      'serviceDirectoryConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ToolOpenApiToolServiceDirectoryConfig>,
            List<Map<String, dynamic>>
          >(
            serviceDirectoryConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ToolOpenApiToolServiceDirectoryConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tlsConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ToolOpenApiToolTlsConfig>,
            List<Map<String, dynamic>>
          >(
            tlsConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ToolOpenApiToolTlsConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiAuthentications: pulumi.decodeOptionalInput(
        map['apiAuthentications'],
        (value) => pulumi.decodeObjectList(
          value,
          ToolOpenApiToolApiAuthentication.fromMap,
        ),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      ignoreUnknownFields: pulumi.decodeOptionalInput(
        map['ignoreUnknownFields'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      openApiSchema: pulumi.decodeOptionalInput(
        map['openApiSchema'],
        pulumi.decodeString,
      ),
      serviceDirectoryConfigs: pulumi.decodeOptionalInput(
        map['serviceDirectoryConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          ToolOpenApiToolServiceDirectoryConfig.fromMap,
        ),
      ),
      tlsConfigs: pulumi.decodeOptionalInput(
        map['tlsConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, ToolOpenApiToolTlsConfig.fromMap),
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
