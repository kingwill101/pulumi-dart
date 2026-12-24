// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_vmmigration_v1alpha1_get_utilization_report_vmmigration_v1alpha1_args_doc}
/// Arguments for getUtilizationReport.
/// {@endtemplate}
/// {@macro pulumi_vmmigration_v1alpha1_get_utilization_report_vmmigration_v1alpha1_args_doc}
class const GetUtilizationReportVmmigrationV1alpha1Args({
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> sourceId,
  required final pulumi.Input<String> utilizationReportId,
  final pulumi.Input<String?>? view,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'project': ?project,
      'sourceId': sourceId,
      'utilizationReportId': utilizationReportId,
      'view': ?view,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      sourceId: pulumi.decodeInput(map['sourceId'], pulumi.decodeString),
      utilizationReportId: pulumi.decodeInput(
        map['utilizationReportId'],
        pulumi.decodeString,
      ),
      view: pulumi.decodeOptionalInput(map['view'], pulumi.decodeString),
    );
  }
}
