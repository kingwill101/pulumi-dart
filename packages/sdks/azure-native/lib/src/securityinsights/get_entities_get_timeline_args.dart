// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securityinsights_get_entities_get_timeline_args_doc}
/// Arguments for getEntitiesGetTimeline.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_get_entities_get_timeline_args_doc}
class const GetEntitiesGetTimelineArgs({
  /// The end timeline date, so the results returned are before this date.
  required final pulumi.Input<String> endTime,

  /// entity ID
  required final pulumi.Input<String> entityId,

  /// Array of timeline Item kinds.
  final pulumi.Input<List<dynamic>?>? kinds,

  /// The number of bucket for timeline queries aggregation.
  final pulumi.Input<int?>? numberOfBucket,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The start timeline date, so the results returned are after this date.
  required final pulumi.Input<String> startTime,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': endTime,
      'entityId': entityId,
      'kinds': ?kinds,
      'numberOfBucket': ?numberOfBucket,
      'resourceGroupName': resourceGroupName,
      'startTime': startTime,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      entityId: pulumi.decodeInput(map['entityId'], pulumi.decodeString),
      kinds: pulumi.decodeOptionalInput(
        map['kinds'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      numberOfBucket: pulumi.decodeOptionalInput(
        map['numberOfBucket'],
        pulumi.decodeInt,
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
