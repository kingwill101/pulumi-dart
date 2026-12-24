// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'utilization_report_time_frame_vmmigration_v1alpha1.dart';
import 'vm_utilization_info_vmmigration_v1alpha1.dart';

/// {@template pulumi_vmmigration_v1alpha1_utilization_report_vmmigration_v1alpha1_args_doc}
/// The set of arguments for UtilizationReport.
/// {@endtemplate}
/// {@macro pulumi_vmmigration_v1alpha1_utilization_report_vmmigration_v1alpha1_args_doc}
class const UtilizationReportVmmigrationV1alpha1Args({
  /// The report display name, as assigned by the user.
  final pulumi.Input<String?>? displayName,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,

  /// A request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. The server will guarantee that for at least 60 minutes since the first request. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported (00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,
  required final pulumi.Input<String> sourceId,

  /// Time frame of the report.
  final pulumi.Input<UtilizationReportTimeFrameVmmigrationV1alpha1?>? timeFrame,

  /// Required. The ID to use for the report, which will become the final component of the reports's resource name. This value maximum length is 63 characters, and valid characters are /a-z-/. It must start with an english letter and must not end with a hyphen.
  required final pulumi.Input<String> utilizationReportId,

  /// List of utilization information per VM. When sent as part of the request, the "vm_id" field is used in order to specify which VMs to include in the report. In that case all other fields are ignored.
  final pulumi.Input<List<VmUtilizationInfoVmmigrationV1alpha1>?>? vms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'location': ?location,
      'project': ?project,
      'requestId': ?requestId,
      'sourceId': sourceId,
      'timeFrame':
          ?pulumi.Input.mapOptionalInputValue<
            UtilizationReportTimeFrameVmmigrationV1alpha1,
            String
          >(timeFrame, (value) => value.wireValue),
      'utilizationReportId': utilizationReportId,
      'vms':
          ?pulumi.Input.mapOptionalInputValue<
            List<VmUtilizationInfoVmmigrationV1alpha1>,
            List<Map<String, dynamic>>
          >(
            vms,
            (value) =>
                pulumi.Input.encodeList<
                  VmUtilizationInfoVmmigrationV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      sourceId: pulumi.decodeInput(map['sourceId'], pulumi.decodeString),
      timeFrame: pulumi.decodeEnumOptionalInput(
        map['timeFrame'],
        UtilizationReportTimeFrameVmmigrationV1alpha1.fromValue,
      ),
      utilizationReportId: pulumi.decodeInput(
        map['utilizationReportId'],
        pulumi.decodeString,
      ),
      vms: pulumi.decodeOptionalInput(
        map['vms'],
        (value) => pulumi.decodeObjectList(
          value,
          VmUtilizationInfoVmmigrationV1alpha1.fromMap,
        ),
      ),
    );
  }
}
