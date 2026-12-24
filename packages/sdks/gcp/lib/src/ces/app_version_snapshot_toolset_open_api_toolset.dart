// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_version_snapshot_toolset_open_api_toolset_api_authentication.dart';
import 'app_version_snapshot_toolset_open_api_toolset_service_directory_config.dart';
import 'app_version_snapshot_toolset_open_api_toolset_tls_config.dart';

class const AppVersionSnapshotToolsetOpenApiToolset({
  /// (Output)
  /// Authentication information required for API calls.
  /// Structure is documented below.
  final pulumi.Input<
    List<AppVersionSnapshotToolsetOpenApiToolsetApiAuthentication>?
  >?
  apiAuthentications,

  /// (Output)
  /// If true, the agent will ignore unknown fields in the API response for all
  /// operations defined in the OpenAPI schema.
  final pulumi.Input<bool?>? ignoreUnknownFields,

  /// (Output)
  /// The OpenAPI schema of the toolset.
  final pulumi.Input<String?>? openApiSchema,

  /// (Output)
  /// Configuration for tools using Service Directory.
  /// Structure is documented below.
  final pulumi.Input<
    List<AppVersionSnapshotToolsetOpenApiToolsetServiceDirectoryConfig>?
  >?
  serviceDirectoryConfigs,

  /// (Output)
  /// The TLS configuration.
  /// Structure is documented below.
  final pulumi.Input<List<AppVersionSnapshotToolsetOpenApiToolsetTlsConfig>?>?
  tlsConfigs,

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
      'apiAuthentications':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotToolsetOpenApiToolsetApiAuthentication>,
            List<Map<String, dynamic>>
          >(
            apiAuthentications,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotToolsetOpenApiToolsetApiAuthentication,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ignoreUnknownFields': ?ignoreUnknownFields,
      'openApiSchema': ?openApiSchema,
      'serviceDirectoryConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotToolsetOpenApiToolsetServiceDirectoryConfig>,
            List<Map<String, dynamic>>
          >(
            serviceDirectoryConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotToolsetOpenApiToolsetServiceDirectoryConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tlsConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotToolsetOpenApiToolsetTlsConfig>,
            List<Map<String, dynamic>>
          >(
            tlsConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotToolsetOpenApiToolsetTlsConfig,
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
          AppVersionSnapshotToolsetOpenApiToolsetApiAuthentication.fromMap,
        ),
      ),
      ignoreUnknownFields: pulumi.decodeOptionalInput(
        map['ignoreUnknownFields'],
        pulumi.decodeBool,
      ),
      openApiSchema: pulumi.decodeOptionalInput(
        map['openApiSchema'],
        pulumi.decodeString,
      ),
      serviceDirectoryConfigs: pulumi.decodeOptionalInput(
        map['serviceDirectoryConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotToolsetOpenApiToolsetServiceDirectoryConfig.fromMap,
        ),
      ),
      tlsConfigs: pulumi.decodeOptionalInput(
        map['tlsConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotToolsetOpenApiToolsetTlsConfig.fromMap,
        ),
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
