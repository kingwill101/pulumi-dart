// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stage_status_response.dart';

/// ExecutionV2 Status
class const ExecutionV2StatusResponse({
  /// target resource statuses
  final pulumi.Input<List<StageStatusResponse>?>? stageHistory,

  /// Deployment status
  final pulumi.Input<int?>? status,

  /// status details
  final pulumi.Input<String?>? statusMessage,

  /// The lastModified timestamp of the Status
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'stageHistory':
          ?pulumi.Input.mapOptionalInputValue<
            List<StageStatusResponse>,
            List<Map<String, dynamic>>
          >(
            stageHistory,
            (value) =>
                pulumi.Input.encodeList<
                  StageStatusResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'status': ?status,
      'statusMessage': ?statusMessage,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      stageHistory: pulumi.decodeOptionalInput(
        map['stageHistory'],
        (value) => pulumi.decodeObjectList(value, StageStatusResponse.fromMap),
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeInt),
      statusMessage: pulumi.decodeOptionalInput(
        map['statusMessage'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
