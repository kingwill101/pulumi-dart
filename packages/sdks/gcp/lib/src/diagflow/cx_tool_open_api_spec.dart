// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cx_tool_open_api_spec_authentication.dart';
import 'cx_tool_open_api_spec_service_directory_config.dart';
import 'cx_tool_open_api_spec_tls_config.dart';

class const CxToolOpenApiSpec({
  /// Optional. Authentication information required by the API.
  /// Structure is documented below.
  final pulumi.Input<CxToolOpenApiSpecAuthentication?>? authentication,

  /// Optional. Service Directory configuration.
  /// Structure is documented below.
  final pulumi.Input<CxToolOpenApiSpecServiceDirectoryConfig?>?
  serviceDirectoryConfig,

  /// The OpenAPI schema specified as a text.
  /// This field is part of a union field `schema`: only one of `textSchema` may be set.
  required final pulumi.Input<String> textSchema,

  /// Optional. TLS configuration for the HTTPS verification.
  /// Structure is documented below.
  final pulumi.Input<CxToolOpenApiSpecTlsConfig?>? tlsConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            CxToolOpenApiSpecAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'serviceDirectoryConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CxToolOpenApiSpecServiceDirectoryConfig,
            Map<String, dynamic>
          >(serviceDirectoryConfig, (value) => value.toMap()),
      'textSchema': textSchema,
      'tlsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CxToolOpenApiSpecTlsConfig,
            Map<String, dynamic>
          >(tlsConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        CxToolOpenApiSpecAuthentication.fromMap,
      ),
      serviceDirectoryConfig: pulumi.decodeOptionalObjectInput(
        map['serviceDirectoryConfig'],
        CxToolOpenApiSpecServiceDirectoryConfig.fromMap,
      ),
      textSchema: pulumi.decodeInput(map['textSchema'], pulumi.decodeString),
      tlsConfig: pulumi.decodeOptionalObjectInput(
        map['tlsConfig'],
        CxToolOpenApiSpecTlsConfig.fromMap,
      ),
    );
  }
}
