// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_type_registration_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getResourceTypeRegistration.
class GetResourceTypeRegistrationResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;

  /// Resource type registration kind. This Metadata is also used by portal/tooling/etc to render different UX experiences for resources of the same type.
  final String? kind;

  /// The name of the resource
  final String? name;
  final ResourceTypeRegistrationPropertiesResponse? properties;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Creates a new [GetResourceTypeRegistrationResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [kind] Resource type registration kind. This Metadata is also used by portal/tooling/etc to render different UX experiences for resources of the same type.
  /// [name] The name of the resource
  /// [properties] Optional.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  new({
    this.azureApiVersion,
    this.id,
    String? kind,
    this.name,
    this.properties,
    this.systemData,
    this.type,
  }) : kind = kind ?? 'Managed';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'kind': ?kind,
      'name': ?name,
      'properties': ?properties?.toMap(),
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
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        ResourceTypeRegistrationPropertiesResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
