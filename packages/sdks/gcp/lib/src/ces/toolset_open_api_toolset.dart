// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'toolset_open_api_toolset_api_authentication.dart';
import 'toolset_open_api_toolset_service_directory_config.dart';
import 'toolset_open_api_toolset_tls_config.dart';

class const ToolsetOpenApiToolset({
  /// Authentication information required for API calls.
  /// Structure is documented below.
  final pulumi.Input<ToolsetOpenApiToolsetApiAuthentication?>?
  apiAuthentication,

  /// If true, the agent will ignore unknown fields in the API response for all
  /// operations defined in the OpenAPI schema.
  final pulumi.Input<bool?>? ignoreUnknownFields,

  /// The OpenAPI schema of the toolset.
  required final pulumi.Input<String> openApiSchema,

  /// Configuration for tools using Service Directory.
  /// Structure is documented below.
  final pulumi.Input<ToolsetOpenApiToolsetServiceDirectoryConfig?>?
  serviceDirectoryConfig,

  /// The TLS configuration.
  /// Structure is documented below.
  final pulumi.Input<ToolsetOpenApiToolsetTlsConfig?>? tlsConfig,

  /// (Output)
  /// The server URL of the Open API schema.
  /// This field is only set in toolsets in the environment dependencies
  /// during the export process if the schema contains a server url.
  /// During the import process, if this url is present in the environment dependencies
  /// and the schema has the $env_var placeholder,
  /// it will replace the placeholder in the schema.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiAuthentication':
          ?pulumi.Input.mapOptionalInputValue<
            ToolsetOpenApiToolsetApiAuthentication,
            Map<String, dynamic>
          >(apiAuthentication, (value) => value.toMap()),
      'ignoreUnknownFields': ?ignoreUnknownFields,
      'openApiSchema': openApiSchema,
      'serviceDirectoryConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ToolsetOpenApiToolsetServiceDirectoryConfig,
            Map<String, dynamic>
          >(serviceDirectoryConfig, (value) => value.toMap()),
      'tlsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ToolsetOpenApiToolsetTlsConfig,
            Map<String, dynamic>
          >(tlsConfig, (value) => value.toMap()),
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiAuthentication: pulumi.decodeOptionalObjectInput(
        map['apiAuthentication'],
        ToolsetOpenApiToolsetApiAuthentication.fromMap,
      ),
      ignoreUnknownFields: pulumi.decodeOptionalInput(
        map['ignoreUnknownFields'],
        pulumi.decodeBool,
      ),
      openApiSchema: pulumi.decodeInput(
        map['openApiSchema'],
        pulumi.decodeString,
      ),
      serviceDirectoryConfig: pulumi.decodeOptionalObjectInput(
        map['serviceDirectoryConfig'],
        ToolsetOpenApiToolsetServiceDirectoryConfig.fromMap,
      ),
      tlsConfig: pulumi.decodeOptionalObjectInput(
        map['tlsConfig'],
        ToolsetOpenApiToolsetTlsConfig.fromMap,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
