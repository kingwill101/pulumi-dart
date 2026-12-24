// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataset_property_key_response.dart';
import 'extended_location_response.dart';
import 'system_data_response.dart';

/// Result data returned by getDataset.
class const GetDatasetResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Detailed description of the Dataset.
  final String? description,

  /// Edge location of the resource.
  final ExtendedLocationResponse? extendedLocation,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// List of keys that can be used for joining on enrich.
  final Map<String, DatasetPropertyKeyResponse>? keys,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Path to the payload in the message. Enrich will add only the payload to the enriched message, other fields will not be kept except for in the indexes.
  final String? payload,

  /// The status of the last operation.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Path to an RFC3339 timestamp in the message. If no path is provided, the ingestion time of the record is used for time-based joins.
  final String? timestamp,

  /// Time to live for individual records.
  final String? ttl,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'extendedLocation': ?extendedLocation?.toMap(),
      'id': ?id,
      'keys': ?switch (keys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            DatasetPropertyKeyResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'name': ?name,
      'payload': ?payload,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'timestamp': ?timestamp,
      'ttl': ?ttl,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keys: pulumi.decodeOptional(
        map['keys'],
        (value) =>
            pulumi.decodeObjectMap(value, DatasetPropertyKeyResponse.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      payload: pulumi.decodeOptional(map['payload'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timestamp: pulumi.decodeOptional(map['timestamp'], pulumi.decodeString),
      ttl: pulumi.decodeOptional(map['ttl'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
