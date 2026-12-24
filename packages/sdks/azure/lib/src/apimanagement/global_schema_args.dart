// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_global_schema_global_schema_args_doc}
/// The set of arguments for GlobalSchema.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_global_schema_global_schema_args_doc}
class const GlobalSchemaArgs({
  /// The Name of the API Management Service where the API exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> apiManagementName,

  /// The description of the schema.
  final pulumi.Input<String?>? description,

  /// The Name of the Resource Group in which the API Management Service exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A unique identifier for this Schema. Changing this forces a new resource to be created.
  required final pulumi.Input<String> schemaId,

  /// The content type of the Schema. Possible values are `xml` and `json`.
  required final pulumi.Input<String> type,

  /// The string defining the document representing the Schema.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementName': apiManagementName,
      'description': ?description,
      'resourceGroupName': resourceGroupName,
      'schemaId': schemaId,
      'type': type,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementName: pulumi.decodeInput(
        map['apiManagementName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      schemaId: pulumi.decodeInput(map['schemaId'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
