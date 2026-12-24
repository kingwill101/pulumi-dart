// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_api_schema_api_schema_args_doc}
/// The set of arguments for ApiSchema.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_api_schema_api_schema_args_doc}
class const ApiSchemaArgs({
  /// The Name of the API Management Service where the API exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> apiManagementName,

  /// The name of the API within the API Management Service where this API Schema should be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> apiName,

  /// Types definitions. Used for Swagger/OpenAPI v2/v3 schemas only.
  final pulumi.Input<String?>? components,

  /// The content type of the API Schema.
  required final pulumi.Input<String> contentType,

  /// Types definitions. Used for Swagger/OpenAPI v1 schemas only.
  final pulumi.Input<String?>? definitions,

  /// The Name of the Resource Group in which the API Management Service exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A unique identifier for this API Schema. Changing this forces a new resource to be created.
  required final pulumi.Input<String> schemaId,

  /// The JSON escaped string defining the document representing the Schema.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementName': apiManagementName,
      'apiName': apiName,
      'components': ?components,
      'contentType': contentType,
      'definitions': ?definitions,
      'resourceGroupName': resourceGroupName,
      'schemaId': schemaId,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementName: pulumi.decodeInput(
        map['apiManagementName'],
        pulumi.decodeString,
      ),
      apiName: pulumi.decodeInput(map['apiName'], pulumi.decodeString),
      components: pulumi.decodeOptionalInput(
        map['components'],
        pulumi.decodeString,
      ),
      contentType: pulumi.decodeInput(map['contentType'], pulumi.decodeString),
      definitions: pulumi.decodeOptionalInput(
        map['definitions'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      schemaId: pulumi.decodeInput(map['schemaId'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
