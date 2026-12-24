// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_edge_dynamic_schema_args_doc}
/// The set of arguments for DynamicSchema.
/// {@endtemplate}
/// {@macro pulumi_edge_dynamic_schema_args_doc}
class const DynamicSchemaArgs({
  /// The name of the DynamicSchema
  final pulumi.Input<String?>? dynamicSchemaName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Schema
  required final pulumi.Input<String> schemaName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dynamicSchemaName': ?dynamicSchemaName,
      'resourceGroupName': resourceGroupName,
      'schemaName': schemaName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dynamicSchemaName: pulumi.decodeOptionalInput(
        map['dynamicSchemaName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      schemaName: pulumi.decodeInput(map['schemaName'], pulumi.decodeString),
    );
  }
}
