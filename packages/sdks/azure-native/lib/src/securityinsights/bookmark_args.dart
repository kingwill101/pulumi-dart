// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'incident_info.dart';
import 'user_info.dart';

/// {@template pulumi_securityinsights_bookmark_args_doc}
/// The set of arguments for Bookmark.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_bookmark_args_doc}
class const BookmarkArgs({
  /// Bookmark ID
  final pulumi.Input<String?>? bookmarkId,

  /// The time the bookmark was created
  final pulumi.Input<String?>? created,

  /// Describes a user that created the bookmark
  final pulumi.Input<UserInfo?>? createdBy,

  /// The display name of the bookmark
  required final pulumi.Input<String> displayName,

  /// The bookmark event time
  final pulumi.Input<String?>? eventTime,

  /// Describes an incident that relates to bookmark
  final pulumi.Input<IncidentInfo?>? incidentInfo,

  /// List of labels relevant to this bookmark
  final pulumi.Input<List<String>?>? labels,

  /// The notes of the bookmark
  final pulumi.Input<String?>? notes,

  /// The query of the bookmark.
  required final pulumi.Input<String> query,

  /// The end time for the query
  final pulumi.Input<String?>? queryEndTime,

  /// The query result of the bookmark.
  final pulumi.Input<String?>? queryResult,

  /// The start time for the query
  final pulumi.Input<String?>? queryStartTime,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The last time the bookmark was updated
  final pulumi.Input<String?>? updated,

  /// Describes a user that updated the bookmark
  final pulumi.Input<UserInfo?>? updatedBy,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bookmarkId': ?bookmarkId,
      'created': ?created,
      'createdBy':
          ?pulumi.Input.mapOptionalInputValue<UserInfo, Map<String, dynamic>>(
            createdBy,
            (value) => value.toMap(),
          ),
      'displayName': displayName,
      'eventTime': ?eventTime,
      'incidentInfo':
          ?pulumi.Input.mapOptionalInputValue<
            IncidentInfo,
            Map<String, dynamic>
          >(incidentInfo, (value) => value.toMap()),
      'labels': ?labels,
      'notes': ?notes,
      'query': query,
      'queryEndTime': ?queryEndTime,
      'queryResult': ?queryResult,
      'queryStartTime': ?queryStartTime,
      'resourceGroupName': resourceGroupName,
      'updated': ?updated,
      'updatedBy':
          ?pulumi.Input.mapOptionalInputValue<UserInfo, Map<String, dynamic>>(
            updatedBy,
            (value) => value.toMap(),
          ),
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bookmarkId: pulumi.decodeOptionalInput(
        map['bookmarkId'],
        pulumi.decodeString,
      ),
      created: pulumi.decodeOptionalInput(map['created'], pulumi.decodeString),
      createdBy: pulumi.decodeOptionalObjectInput(
        map['createdBy'],
        UserInfo.fromMap,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      eventTime: pulumi.decodeOptionalInput(
        map['eventTime'],
        pulumi.decodeString,
      ),
      incidentInfo: pulumi.decodeOptionalObjectInput(
        map['incidentInfo'],
        IncidentInfo.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notes: pulumi.decodeOptionalInput(map['notes'], pulumi.decodeString),
      query: pulumi.decodeInput(map['query'], pulumi.decodeString),
      queryEndTime: pulumi.decodeOptionalInput(
        map['queryEndTime'],
        pulumi.decodeString,
      ),
      queryResult: pulumi.decodeOptionalInput(
        map['queryResult'],
        pulumi.decodeString,
      ),
      queryStartTime: pulumi.decodeOptionalInput(
        map['queryStartTime'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      updated: pulumi.decodeOptionalInput(map['updated'], pulumi.decodeString),
      updatedBy: pulumi.decodeOptionalObjectInput(
        map['updatedBy'],
        UserInfo.fromMap,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
