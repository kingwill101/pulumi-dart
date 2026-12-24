// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securitycenter_v1_get_folder_big_query_export_args_doc}
/// Arguments for getFolderBigQueryExport.
/// {@endtemplate}
/// {@macro pulumi_securitycenter_v1_get_folder_big_query_export_args_doc}
class const GetFolderBigQueryExportArgs({
  required final pulumi.Input<String> bigQueryExportId,
  required final pulumi.Input<String> folderId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigQueryExportId': bigQueryExportId,
      'folderId': folderId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigQueryExportId: pulumi.decodeInput(
        map['bigQueryExportId'],
        pulumi.decodeString,
      ),
      folderId: pulumi.decodeInput(map['folderId'], pulumi.decodeString),
    );
  }
}
