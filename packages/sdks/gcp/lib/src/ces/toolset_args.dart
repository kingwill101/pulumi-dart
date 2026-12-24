// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'toolset_connector_toolset.dart';
import 'toolset_mcp_toolset.dart';
import 'toolset_open_api_toolset.dart';
import 'toolset_tool_fake_config.dart';

/// {@template pulumi_ces_toolset_toolset_args_doc}
/// The set of arguments for Toolset.
/// {@endtemplate}
/// {@macro pulumi_ces_toolset_toolset_args_doc}
class const ToolsetArgs({
  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> app,

  /// A toolset that generates tools from an Integration Connectors Connection.
  /// Structure is documented below.
  final pulumi.Input<ToolsetConnectorToolset?>? connectorToolset,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The description of the toolset.
  final pulumi.Input<String?>? description,

  /// The display name of the toolset. Must be unique within the same app.
  final pulumi.Input<String?>? displayName,

  /// Possible values:
  /// SYNCHRONOUS
  /// ASYNCHRONOUS
  final pulumi.Input<String?>? executionType,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// A toolset that contains a list of tools that are offered by the MCP
  /// server.
  /// Structure is documented below.
  final pulumi.Input<ToolsetMcpToolset?>? mcpToolset,

  /// A toolset that contains a list of tools that are defined by an OpenAPI
  /// schema.
  /// Structure is documented below.
  final pulumi.Input<ToolsetOpenApiToolset?>? openApiToolset,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The timeout for the toolset execution. If not set, the default timeout is
  /// 30 seconds for `SYNCHRONOUS` toolsets and 60 seconds for `ASYNCHRONOUS`
  /// toolsets.
  final pulumi.Input<String?>? timeout,

  /// Configuration for tools behavior in fake mode.
  /// Structure is documented below.
  final pulumi.Input<ToolsetToolFakeConfig?>? toolFakeConfig,

  /// The ID to use for the toolset, which will become the final component of
  /// the toolset's resource name. If not provided, a unique ID will be
  /// automatically assigned for the toolset.
  required final pulumi.Input<String> toolsetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'app': app,
      'connectorToolset':
          ?pulumi.Input.mapOptionalInputValue<
            ToolsetConnectorToolset,
            Map<String, dynamic>
          >(connectorToolset, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
      'executionType': ?executionType,
      'location': location,
      'mcpToolset':
          ?pulumi.Input.mapOptionalInputValue<
            ToolsetMcpToolset,
            Map<String, dynamic>
          >(mcpToolset, (value) => value.toMap()),
      'openApiToolset':
          ?pulumi.Input.mapOptionalInputValue<
            ToolsetOpenApiToolset,
            Map<String, dynamic>
          >(openApiToolset, (value) => value.toMap()),
      'project': ?project,
      'timeout': ?timeout,
      'toolFakeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ToolsetToolFakeConfig,
            Map<String, dynamic>
          >(toolFakeConfig, (value) => value.toMap()),
      'toolsetId': toolsetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      app: pulumi.decodeInput(map['app'], pulumi.decodeString),
      connectorToolset: pulumi.decodeOptionalObjectInput(
        map['connectorToolset'],
        ToolsetConnectorToolset.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      executionType: pulumi.decodeOptionalInput(
        map['executionType'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      mcpToolset: pulumi.decodeOptionalObjectInput(
        map['mcpToolset'],
        ToolsetMcpToolset.fromMap,
      ),
      openApiToolset: pulumi.decodeOptionalObjectInput(
        map['openApiToolset'],
        ToolsetOpenApiToolset.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeString),
      toolFakeConfig: pulumi.decodeOptionalObjectInput(
        map['toolFakeConfig'],
        ToolsetToolFakeConfig.fromMap,
      ),
      toolsetId: pulumi.decodeInput(map['toolsetId'], pulumi.decodeString),
    );
  }
}
