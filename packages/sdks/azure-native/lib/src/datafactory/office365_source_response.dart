// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A copy activity source for an Office 365 service.
class const Office365SourceResponse({
  /// The groups containing all the users. Type: array of strings (or Expression with resultType array of strings).
  final pulumi.Input<dynamic>? allowedGroups,

  /// The Column to apply the &lt;paramref name="StartTime"/&gt; and &lt;paramref name="EndTime"/&gt;. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? dateFilterColumn,

  /// If true, disable data store metrics collection. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? disableMetricsCollection,

  /// End time of the requested range for this dataset. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? endTime,

  /// The maximum concurrent connection count for the source data store. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? maxConcurrentConnections,

  /// The columns to be read out from the Office 365 table. Type: array of objects (or Expression with resultType array of objects). itemType: OutputColumn. Example: [ { "name": "Id" }, { "name": "CreatedDateTime" } ]
  final pulumi.Input<dynamic>? outputColumns,

  /// Source retry count. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? sourceRetryCount,

  /// Source retry wait. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? sourceRetryWait,

  /// Start time of the requested range for this dataset. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? startTime,

  /// Copy source type.
  /// Expected value is 'Office365Source'.
  required final pulumi.Input<String> type,

  /// The user scope uri. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? userScopeFilterUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedGroups': ?allowedGroups,
      'dateFilterColumn': ?dateFilterColumn,
      'disableMetricsCollection': ?disableMetricsCollection,
      'endTime': ?endTime,
      'maxConcurrentConnections': ?maxConcurrentConnections,
      'outputColumns': ?outputColumns,
      'sourceRetryCount': ?sourceRetryCount,
      'sourceRetryWait': ?sourceRetryWait,
      'startTime': ?startTime,
      'type': type,
      'userScopeFilterUri': ?userScopeFilterUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedGroups: pulumi.decodeOptionalInput(
        map['allowedGroups'],
        (value) => value,
      ),
      dateFilterColumn: pulumi.decodeOptionalInput(
        map['dateFilterColumn'],
        (value) => value,
      ),
      disableMetricsCollection: pulumi.decodeOptionalInput(
        map['disableMetricsCollection'],
        (value) => value,
      ),
      endTime: pulumi.decodeOptionalInput(map['endTime'], (value) => value),
      maxConcurrentConnections: pulumi.decodeOptionalInput(
        map['maxConcurrentConnections'],
        (value) => value,
      ),
      outputColumns: pulumi.decodeOptionalInput(
        map['outputColumns'],
        (value) => value,
      ),
      sourceRetryCount: pulumi.decodeOptionalInput(
        map['sourceRetryCount'],
        (value) => value,
      ),
      sourceRetryWait: pulumi.decodeOptionalInput(
        map['sourceRetryWait'],
        (value) => value,
      ),
      startTime: pulumi.decodeOptionalInput(map['startTime'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userScopeFilterUri: pulumi.decodeOptionalInput(
        map['userScopeFilterUri'],
        (value) => value,
      ),
    );
  }
}
