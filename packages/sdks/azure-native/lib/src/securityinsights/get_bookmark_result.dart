// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'incident_info_response.dart';
import 'system_data_response.dart';
import 'user_info_response.dart';

/// Result data returned by getBookmark.
class const GetBookmarkResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The time the bookmark was created
  final String? created,

  /// Describes a user that created the bookmark
  final UserInfoResponse? createdBy,

  /// The display name of the bookmark
  final String? displayName,

  /// Etag of the azure resource
  final String? etag,

  /// The bookmark event time
  final String? eventTime,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Describes an incident that relates to bookmark
  final IncidentInfoResponse? incidentInfo,

  /// List of labels relevant to this bookmark
  final List<String>? labels,

  /// The name of the resource
  final String? name,

  /// The notes of the bookmark
  final String? notes,

  /// The query of the bookmark.
  final String? query,

  /// The end time for the query
  final String? queryEndTime,

  /// The query result of the bookmark.
  final String? queryResult,

  /// The start time for the query
  final String? queryStartTime,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The last time the bookmark was updated
  final String? updated,

  /// Describes a user that updated the bookmark
  final UserInfoResponse? updatedBy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'created': ?created,
      'createdBy': ?createdBy?.toMap(),
      'displayName': ?displayName,
      'etag': ?etag,
      'eventTime': ?eventTime,
      'id': ?id,
      'incidentInfo': ?incidentInfo?.toMap(),
      'labels': ?labels,
      'name': ?name,
      'notes': ?notes,
      'query': ?query,
      'queryEndTime': ?queryEndTime,
      'queryResult': ?queryResult,
      'queryStartTime': ?queryStartTime,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'updated': ?updated,
      'updatedBy': ?updatedBy?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      created: pulumi.decodeOptional(map['created'], pulumi.decodeString),
      createdBy: pulumi.decodeNullableObject(
        map['createdBy'],
        UserInfoResponse.fromMap,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      eventTime: pulumi.decodeOptional(map['eventTime'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      incidentInfo: pulumi.decodeNullableObject(
        map['incidentInfo'],
        IncidentInfoResponse.fromMap,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notes: pulumi.decodeOptional(map['notes'], pulumi.decodeString),
      query: pulumi.decodeOptional(map['query'], pulumi.decodeString),
      queryEndTime: pulumi.decodeOptional(
        map['queryEndTime'],
        pulumi.decodeString,
      ),
      queryResult: pulumi.decodeOptional(
        map['queryResult'],
        pulumi.decodeString,
      ),
      queryStartTime: pulumi.decodeOptional(
        map['queryStartTime'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updated: pulumi.decodeOptional(map['updated'], pulumi.decodeString),
      updatedBy: pulumi.decodeNullableObject(
        map['updatedBy'],
        UserInfoResponse.fromMap,
      ),
    );
  }
}
