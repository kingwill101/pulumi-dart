// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securitycenter_v1_get_project_big_query_export_args_doc}
/// Arguments for getProjectBigQueryExport.
/// {@endtemplate}
/// {@macro pulumi_securitycenter_v1_get_project_big_query_export_args_doc}
class const GetProjectBigQueryExportArgs({
  required final pulumi.Input<String> bigQueryExportId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigQueryExportId': bigQueryExportId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigQueryExportId: pulumi.decodeInput(
        map['bigQueryExportId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
