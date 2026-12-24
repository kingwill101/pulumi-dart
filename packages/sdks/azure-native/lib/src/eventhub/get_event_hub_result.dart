// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'capture_description_response.dart';
import 'retention_description_response.dart';
import 'system_data_response.dart';

/// Result data returned by getEventHub.
class const GetEventHubResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Properties of capture description
  final CaptureDescriptionResponse? captureDescription,

  /// Exact time the Event Hub was created.
  final String? createdAt,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// Number of days to retain the events for this Event Hub, value should be 1 to 7 days
  final double? messageRetentionInDays,

  /// The name of the resource
  final String? name,

  /// Number of partitions created for the Event Hub, allowed values are from 1 to 32 partitions.
  final double? partitionCount,

  /// Current number of shards on the Event Hub.
  final List<String>? partitionIds,

  /// Event Hub retention settings
  final RetentionDescriptionResponse? retentionDescription,

  /// Enumerates the possible values for the status of the Event Hub.
  final String? status,

  /// The system meta data relating to this resource.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.EventHub/Namespaces" or "Microsoft.EventHub/Namespaces/EventHubs"
  final String? type,

  /// The exact time the message was updated.
  final String? updatedAt,

  /// Gets and Sets Metadata of User.
  final String? userMetadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'captureDescription': ?captureDescription?.toMap(),
      'createdAt': ?createdAt,
      'id': ?id,
      'location': ?location,
      'messageRetentionInDays': ?messageRetentionInDays,
      'name': ?name,
      'partitionCount': ?partitionCount,
      'partitionIds': ?partitionIds,
      'retentionDescription': ?retentionDescription?.toMap(),
      'status': ?status,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'updatedAt': ?updatedAt,
      'userMetadata': ?userMetadata,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      captureDescription: pulumi.decodeNullableObject(
        map['captureDescription'],
        CaptureDescriptionResponse.fromMap,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      messageRetentionInDays: pulumi.decodeOptional(
        map['messageRetentionInDays'],
        pulumi.decodeNumber,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      partitionCount: pulumi.decodeOptional(
        map['partitionCount'],
        pulumi.decodeNumber,
      ),
      partitionIds: pulumi.decodeOptional(
        map['partitionIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      retentionDescription: pulumi.decodeNullableObject(
        map['retentionDescription'],
        RetentionDescriptionResponse.fromMap,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      userMetadata: pulumi.decodeOptional(
        map['userMetadata'],
        pulumi.decodeString,
      ),
    );
  }
}
