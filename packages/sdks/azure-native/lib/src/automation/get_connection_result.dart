// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_type_association_property_response.dart';
import 'system_data_response.dart';

/// Result data returned by getConnection.
class const GetConnectionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gets or sets the connectionType of the connection.
  final ConnectionTypeAssociationPropertyResponse? connectionType,

  /// Gets the creation time.
  final String? creationTime,

  /// Gets or sets the description.
  final String? description,

  /// Gets the field definition values of the connection.
  final Map<String, String>? fieldDefinitionValues,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Gets the last modified time.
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
      'connectionType': ?connectionType?.toMap(),
      'creationTime': ?creationTime,
      'description': ?description,
      'fieldDefinitionValues': ?fieldDefinitionValues,
      'id': ?id,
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
      connectionType: pulumi.decodeNullableObject(
        map['connectionType'],
        ConnectionTypeAssociationPropertyResponse.fromMap,
      ),
      creationTime: pulumi.decodeOptional(
        map['creationTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      fieldDefinitionValues: pulumi.decodeOptional(
        map['fieldDefinitionValues'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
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
