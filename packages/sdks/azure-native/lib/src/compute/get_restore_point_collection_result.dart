// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'restore_point_collection_source_properties_response.dart';
import 'restore_point_response.dart';
import 'system_data_response.dart';

/// Result data returned by getRestorePointCollection.
class const GetRestorePointCollectionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The provisioning state of the restore point collection.
  final String? provisioningState,

  /// The unique id of the restore point collection.
  final String? restorePointCollectionId,

  /// A list containing all restore points created under this restore point collection.
  final List<RestorePointResponse>? restorePoints,

  /// The properties of the source resource that this restore point collection is created from.
  final RestorePointCollectionSourcePropertiesResponse? source,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'restorePointCollectionId': ?restorePointCollectionId,
      'restorePoints': ?switch (restorePoints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<RestorePointResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'source': ?source?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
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
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      restorePointCollectionId: pulumi.decodeOptional(
        map['restorePointCollectionId'],
        pulumi.decodeString,
      ),
      restorePoints: pulumi.decodeOptional(
        map['restorePoints'],
        (value) => pulumi.decodeObjectList(value, RestorePointResponse.fromMap),
      ),
      source: pulumi.decodeNullableObject(
        map['source'],
        RestorePointCollectionSourcePropertiesResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
