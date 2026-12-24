// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getCache.
class const GetCacheResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Runtime connection string to cache
  final String? connectionString,

  /// Cache description
  final String? description,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// Original uri of entity in external system cache points to
  final String? resourceId,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Location identifier to use cache from (should be either 'default' or valid Azure region identifier)
  final String? useFromLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'connectionString': ?connectionString,
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'resourceId': ?resourceId,
      'type': ?type,
      'useFromLocation': ?useFromLocation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      connectionString: pulumi.decodeOptional(
        map['connectionString'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceId: pulumi.decodeOptional(map['resourceId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      useFromLocation: pulumi.decodeOptional(
        map['useFromLocation'],
        pulumi.decodeString,
      ),
    );
  }
}
