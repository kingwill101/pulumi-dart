// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'field_definition_response.dart';
import 'system_data_response.dart';

/// Result data returned by getConnectionType.
class const GetConnectionTypeResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gets the creation time.
  final String? creationTime,

  /// Gets or sets the description.
  final String? description,

  /// Gets the field definitions of the connection type.
  final Map<String, FieldDefinitionResponse>? fieldDefinitions,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Gets or sets a Boolean value to indicate if the connection type is global.
  final bool? isGlobal,

  /// Gets or sets the last modified time.
  final String? lastModifiedTime,

  /// The name of the resource
  final String? name,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'creationTime': ?creationTime,
      'description': ?description,
      'fieldDefinitions': ?switch (fieldDefinitions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            FieldDefinitionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'isGlobal': ?isGlobal,
      'lastModifiedTime': ?lastModifiedTime,
      'name': ?name,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      creationTime: pulumi.decodeOptional(
        map['creationTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      fieldDefinitions: pulumi.decodeOptional(
        map['fieldDefinitions'],
        (value) =>
            pulumi.decodeObjectMap(value, FieldDefinitionResponse.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isGlobal: pulumi.decodeOptional(map['isGlobal'], pulumi.decodeBool),
      lastModifiedTime: pulumi.decodeOptional(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
