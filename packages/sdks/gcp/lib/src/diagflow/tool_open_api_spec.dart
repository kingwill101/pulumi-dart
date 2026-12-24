// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tool_open_api_spec_authentication.dart';
import 'tool_open_api_spec_service_directory_config.dart';
import 'tool_open_api_spec_tls_config.dart';

class const ToolOpenApiSpec({
  /// Optional. Authentication information required by the API.
  /// Structure is documented below.
  final pulumi.Input<ToolOpenApiSpecAuthentication?>? authentication,

  /// Optional. Service Directory configuration.
  /// Structure is documented below.
  final pulumi.Input<ToolOpenApiSpecServiceDirectoryConfig?>?
  serviceDirectoryConfig,

  /// Required. The OpenAPI schema specified as a text.
  /// Note: Plays a role in linking the OpenAPI spec with the tool. The `info.title` field in the OpenAPI schema must match the `toolKey` of the tool, otherwise the API will overwrite `info.title` with `toolKey`.
  required final pulumi.Input<String> textSchema,

  /// Optional. TLS configuration for the HTTPS verification.
  /// Structure is documented below.
  final pulumi.Input<ToolOpenApiSpecTlsConfig?>? tlsConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            ToolOpenApiSpecAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'serviceDirectoryConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ToolOpenApiSpecServiceDirectoryConfig,
            Map<String, dynamic>
          >(serviceDirectoryConfig, (value) => value.toMap()),
      'textSchema': textSchema,
      'tlsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ToolOpenApiSpecTlsConfig,
            Map<String, dynamic>
          >(tlsConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        ToolOpenApiSpecAuthentication.fromMap,
      ),
      serviceDirectoryConfig: pulumi.decodeOptionalObjectInput(
        map['serviceDirectoryConfig'],
        ToolOpenApiSpecServiceDirectoryConfig.fromMap,
      ),
      textSchema: pulumi.decodeInput(map['textSchema'], pulumi.decodeString),
      tlsConfig: pulumi.decodeOptionalObjectInput(
        map['tlsConfig'],
        ToolOpenApiSpecTlsConfig.fromMap,
      ),
    );
  }
}
