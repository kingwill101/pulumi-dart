// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cx_tool_version_tool_connector_spec.dart';
import 'cx_tool_version_tool_data_store_spec.dart';
import 'cx_tool_version_tool_function_spec.dart';
import 'cx_tool_version_tool_open_api_spec.dart';

class const CxToolVersionTool({
  /// (Optional, Beta)
  /// Integration connectors tool specification.
  /// This field is part of a union field `specification`: Only one of `openApiSpec`, `dataStoreSpec`, `functionSpec`, or `connectorSpec` may be set.
  /// Structure is documented below.
  final pulumi.Input<CxToolVersionToolConnectorSpec?>? connectorSpec,

  /// Data store search tool specification.
  /// This field is part of a union field `specification`: Only one of `openApiSpec`, `dataStoreSpec`, or `functionSpec` may be set.
  /// Structure is documented below.
  final pulumi.Input<CxToolVersionToolDataStoreSpec?>? dataStoreSpec,

  /// High level description of the Tool and its usage.
  required final pulumi.Input<String> description,

  /// The human-readable name of the tool, unique within the agent.
  required final pulumi.Input<String> displayName,

  /// Client side executed function specification.
  /// This field is part of a union field `specification`: Only one of `openApiSpec`, `dataStoreSpec`, or `functionSpec` may be set.
  /// Structure is documented below.
  final pulumi.Input<CxToolVersionToolFunctionSpec?>? functionSpec,

  /// (Output)
  /// The unique identifier of the Tool.
  /// Format: projects/&lt;Project ID&gt;/locations/&lt;Location ID&gt;/agents/&lt;Agent ID&gt;/tools/&lt;Tool ID&gt;.
  final pulumi.Input<String?>? name,

  /// OpenAPI specification of the Tool.
  /// This field is part of a union field `specification`: Only one of `openApiSpec`, `dataStoreSpec`, or `functionSpec` may be set.
  /// Structure is documented below.
  final pulumi.Input<CxToolVersionToolOpenApiSpec?>? openApiSpec,

  /// (Output)
  /// The tool type.
  final pulumi.Input<String?>? toolType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectorSpec':
          ?pulumi.Input.mapOptionalInputValue<
            CxToolVersionToolConnectorSpec,
            Map<String, dynamic>
          >(connectorSpec, (value) => value.toMap()),
      'dataStoreSpec':
          ?pulumi.Input.mapOptionalInputValue<
            CxToolVersionToolDataStoreSpec,
            Map<String, dynamic>
          >(dataStoreSpec, (value) => value.toMap()),
      'description': description,
      'displayName': displayName,
      'functionSpec':
          ?pulumi.Input.mapOptionalInputValue<
            CxToolVersionToolFunctionSpec,
            Map<String, dynamic>
          >(functionSpec, (value) => value.toMap()),
      'name': ?name,
      'openApiSpec':
          ?pulumi.Input.mapOptionalInputValue<
            CxToolVersionToolOpenApiSpec,
            Map<String, dynamic>
          >(openApiSpec, (value) => value.toMap()),
      'toolType': ?toolType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectorSpec: pulumi.decodeOptionalObjectInput(
        map['connectorSpec'],
        CxToolVersionToolConnectorSpec.fromMap,
      ),
      dataStoreSpec: pulumi.decodeOptionalObjectInput(
        map['dataStoreSpec'],
        CxToolVersionToolDataStoreSpec.fromMap,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      functionSpec: pulumi.decodeOptionalObjectInput(
        map['functionSpec'],
        CxToolVersionToolFunctionSpec.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      openApiSpec: pulumi.decodeOptionalObjectInput(
        map['openApiSpec'],
        CxToolVersionToolOpenApiSpec.fromMap,
      ),
      toolType: pulumi.decodeOptionalInput(
        map['toolType'],
        pulumi.decodeString,
      ),
    );
  }
}
