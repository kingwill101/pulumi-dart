// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'status_response_vmmigration_v1alpha1.dart';
import 'vm_utilization_info_response_vmmigration_v1alpha1.dart';

/// Result data returned by getUtilizationReport.
class const GetUtilizationReportVmmigrationV1alpha1Result({
  /// The time the report was created (this refers to the time of the request, not the time the report creation completed).
  final String? createTime,

  /// The report display name, as assigned by the user.
  final String? displayName,

  /// Provides details on the state of the report in case of an error.
  final StatusResponseVmmigrationV1alpha1? error,

  /// The point in time when the time frame ends. Notice that the time frame is counted backwards. For instance if the "frame_end_time" value is 2021/01/20 and the time frame is WEEK then the report covers the week between 2021/01/20 and 2021/01/14.
  final String? frameEndTime,

  /// The report unique name.
  final String? name,

  /// Current state of the report.
  final String? state,

  /// The time the state was last set.
  final String? stateTime,

  /// Time frame of the report.
  final String? timeFrame,

  /// Total number of VMs included in the report.
  final int? vmCount,

  /// List of utilization information per VM. When sent as part of the request, the "vm_id" field is used in order to specify which VMs to include in the report. In that case all other fields are ignored.
  final List<VmUtilizationInfoResponseVmmigrationV1alpha1>? vms,

  /// Total number of VMs included in the report.
  final int? vmsCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'displayName': ?displayName,
      'error': ?error?.toMap(),
      'frameEndTime': ?frameEndTime,
      'name': ?name,
      'state': ?state,
      'stateTime': ?stateTime,
      'timeFrame': ?timeFrame,
      'vmCount': ?vmCount,
      'vms': ?switch (vms) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            VmUtilizationInfoResponseVmmigrationV1alpha1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'vmsCount': ?vmsCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      error: pulumi.decodeNullableObject(
        map['error'],
        StatusResponseVmmigrationV1alpha1.fromMap,
      ),
      frameEndTime: pulumi.decodeOptional(
        map['frameEndTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      stateTime: pulumi.decodeOptional(map['stateTime'], pulumi.decodeString),
      timeFrame: pulumi.decodeOptional(map['timeFrame'], pulumi.decodeString),
      vmCount: pulumi.decodeOptional(map['vmCount'], pulumi.decodeInt),
      vms: pulumi.decodeOptional(
        map['vms'],
        (value) => pulumi.decodeObjectList(
          value,
          VmUtilizationInfoResponseVmmigrationV1alpha1.fromMap,
        ),
      ),
      vmsCount: pulumi.decodeOptional(map['vmsCount'], pulumi.decodeInt),
    );
  }
}
