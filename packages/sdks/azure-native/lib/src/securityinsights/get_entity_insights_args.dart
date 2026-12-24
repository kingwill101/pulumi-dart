// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securityinsights_get_entity_insights_args_doc}
/// Arguments for getEntityInsights.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_get_entity_insights_args_doc}
class const GetEntityInsightsArgs({
  /// Indicates if query time range should be extended with default time range of the query. Default value is false
  final pulumi.Input<bool?>? addDefaultExtendedTimeRange,

  /// The end timeline date, so the results returned are before this date.
  required final pulumi.Input<String> endTime,

  /// entity ID
  required final pulumi.Input<String> entityId,

  /// List of Insights Query Id. If empty, default value is all insights of this entity
  final pulumi.Input<List<String>?>? insightQueryIds,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The start timeline date, so the results returned are after this date.
  required final pulumi.Input<String> startTime,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addDefaultExtendedTimeRange': ?addDefaultExtendedTimeRange,
      'endTime': endTime,
      'entityId': entityId,
      'insightQueryIds': ?insightQueryIds,
      'resourceGroupName': resourceGroupName,
      'startTime': startTime,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addDefaultExtendedTimeRange: pulumi.decodeOptionalInput(
        map['addDefaultExtendedTimeRange'],
        pulumi.decodeBool,
      ),
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      entityId: pulumi.decodeInput(map['entityId'], pulumi.decodeString),
      insightQueryIds: pulumi.decodeOptionalInput(
        map['insightQueryIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
