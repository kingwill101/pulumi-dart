// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ApiSchema resources.
class const ApiSchemaState({
  /// The Name of the API Management Service where the API exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? apiManagementName,

  /// The name of the API within the API Management Service where this API Schema should be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? apiName,

  /// Types definitions. Used for Swagger/OpenAPI v2/v3 schemas only.
  final pulumi.Input<String?>? components,

  /// The content type of the API Schema.
  final pulumi.Input<String?>? contentType,

  /// Types definitions. Used for Swagger/OpenAPI v1 schemas only.
  final pulumi.Input<String?>? definitions,

  /// The Name of the Resource Group in which the API Management Service exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A unique identifier for this API Schema. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? schemaId,

  /// The JSON escaped string defining the document representing the Schema.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementName': ?apiManagementName,
      'apiName': ?apiName,
      'components': ?components,
      'contentType': ?contentType,
      'definitions': ?definitions,
      'resourceGroupName': ?resourceGroupName,
      'schemaId': ?schemaId,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementName: pulumi.decodeOptionalInput(
        map['apiManagementName'],
        pulumi.decodeString,
      ),
      apiName: pulumi.decodeOptionalInput(map['apiName'], pulumi.decodeString),
      components: pulumi.decodeOptionalInput(
        map['components'],
        pulumi.decodeString,
      ),
      contentType: pulumi.decodeOptionalInput(
        map['contentType'],
        pulumi.decodeString,
      ),
      definitions: pulumi.decodeOptionalInput(
        map['definitions'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      schemaId: pulumi.decodeOptionalInput(
        map['schemaId'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
