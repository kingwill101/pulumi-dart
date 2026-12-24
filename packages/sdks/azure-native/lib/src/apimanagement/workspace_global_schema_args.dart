// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_workspace_global_schema_args_doc}
/// The set of arguments for WorkspaceGlobalSchema.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_workspace_global_schema_args_doc}
class const WorkspaceGlobalSchemaArgs({
  /// Free-form schema entity description.
  final pulumi.Input<String?>? description,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Schema id identifier. Must be unique in the current API Management service instance.
  final pulumi.Input<String?>? schemaId,

  /// Schema Type. Immutable.
  required final pulumi.Input<dynamic> schemaType,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,

  /// Json-encoded string for non json-based schema.
  final pulumi.Input<dynamic>? value,

  /// Workspace identifier. Must be unique in the current API Management service instance.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'resourceGroupName': resourceGroupName,
      'schemaId': ?schemaId,
      'schemaType': schemaType,
      'serviceName': serviceName,
      'value': ?value,
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      schemaId: pulumi.decodeOptionalInput(
        map['schemaId'],
        pulumi.decodeString,
      ),
      schemaType: pulumi.decodeInput(map['schemaType'], (value) => value),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], (value) => value),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
