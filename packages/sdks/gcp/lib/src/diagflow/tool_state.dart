// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tool_connector_spec.dart';
import 'tool_function_spec.dart';
import 'tool_open_api_spec.dart';

/// Input properties used for looking up and filtering Tool resources.
class const ToolState({
  /// Optional. Confirmation requirement for the actions. Each key is an action name in the `actionSchemas`.
  /// If an action's confirmation requirement is not specified (either the key is not present, or its value is `CONFIRMATION_REQUIREMENT_UNSPECIFIED`), a default value will be populated depending on the action's method type: GET actions default to `NOT_REQUIRED`, and other actions default to `REQUIRED`.
  /// Valid values are `REQUIRED` and `NOT_REQUIRED`.
  final pulumi.Input<Map<String, String>?>? actionConfirmationRequirement,

  /// Integration connectors tool specification.
  /// This field is part of a union field `specification`: Only one of `openApiSpec`, `functionSpec`, or `connectorSpec` may be set.
  /// Structure is documented below.
  final pulumi.Input<ToolConnectorSpec?>? connectorSpec,

  /// Output only. Creation time of this tool.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Optional. Human readable description of the tool.
  final pulumi.Input<String?>? description,

  /// Optional. The human-readable name of the tool, unique within the project and location.
  final pulumi.Input<String?>? displayName,

  /// Client side executed function specification.
  /// This field is part of a union field `specification`: Only one of `openApiSpec`, `functionSpec`, or `connectorSpec` may be set.
  /// Structure is documented below.
  final pulumi.Input<ToolFunctionSpec?>? functionSpec,

  /// The location of the tool.
  final pulumi.Input<String?>? location,

  /// The resource name of the tool. Format: `projects/&lt;Project ID&gt;/locations/&lt;Location ID&gt;/tools/&lt;Tool ID&gt;`.
  final pulumi.Input<String?>? name,

  /// OpenAPI specification of the Tool.
  /// This field is part of a union field `specification`: Only one of `openApiSpec`, `functionSpec`, or `connectorSpec` may be set.
  /// Structure is documented below.
  final pulumi.Input<ToolOpenApiSpec?>? openApiSpec,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Output only. A read only boolean field reflecting Zone Isolation status of the tool.
  final pulumi.Input<bool?>? satisfiesPzi,

  /// Output only. A read only boolean field reflecting Zone Separation status of the tool.
  final pulumi.Input<bool?>? satisfiesPzs,

  /// Optional. The ID to use for the tool, which will become the final component of the tool's resource name.
  /// The tool ID must be compliant with the regression formula `[a-zA-Z][a-zA-Z0-9_-]*` with the characters length in range of [3,64].
  /// If the field is not provided, an Id will be auto-generated.
  final pulumi.Input<String?>? toolId,

  /// Required. A human readable short name of the tool, which should be unique within the project. It should only contain letters, numbers, and underscores, and it will be used by LLM to identify the tool.
  final pulumi.Input<String?>? toolKey,

  /// Output only. Update time of this tool.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionConfirmationRequirement': ?actionConfirmationRequirement,
      'connectorSpec':
          ?pulumi.Input.mapOptionalInputValue<
            ToolConnectorSpec,
            Map<String, dynamic>
          >(connectorSpec, (value) => value.toMap()),
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
      'functionSpec':
          ?pulumi.Input.mapOptionalInputValue<
            ToolFunctionSpec,
            Map<String, dynamic>
          >(functionSpec, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'openApiSpec':
          ?pulumi.Input.mapOptionalInputValue<
            ToolOpenApiSpec,
            Map<String, dynamic>
          >(openApiSpec, (value) => value.toMap()),
      'project': ?project,
      'satisfiesPzi': ?satisfiesPzi,
      'satisfiesPzs': ?satisfiesPzs,
      'toolId': ?toolId,
      'toolKey': ?toolKey,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionConfirmationRequirement: pulumi.decodeOptionalInput(
        map['actionConfirmationRequirement'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      connectorSpec: pulumi.decodeOptionalObjectInput(
        map['connectorSpec'],
        ToolConnectorSpec.fromMap,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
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
      functionSpec: pulumi.decodeOptionalObjectInput(
        map['functionSpec'],
        ToolFunctionSpec.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      openApiSpec: pulumi.decodeOptionalObjectInput(
        map['openApiSpec'],
        ToolOpenApiSpec.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      satisfiesPzi: pulumi.decodeOptionalInput(
        map['satisfiesPzi'],
        pulumi.decodeBool,
      ),
      satisfiesPzs: pulumi.decodeOptionalInput(
        map['satisfiesPzs'],
        pulumi.decodeBool,
      ),
      toolId: pulumi.decodeOptionalInput(map['toolId'], pulumi.decodeString),
      toolKey: pulumi.decodeOptionalInput(map['toolKey'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
