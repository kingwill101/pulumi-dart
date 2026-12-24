// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_bigquery_v2_get_table_args_doc}
/// Arguments for getTable.
/// {@endtemplate}
/// {@macro pulumi_bigquery_v2_get_table_args_doc}
class const GetTableArgs({
  required final pulumi.Input<String> datasetId,
  final pulumi.Input<String?>? project,
  final pulumi.Input<String?>? selectedFields,
  required final pulumi.Input<String> tableId,
  final pulumi.Input<String?>? view,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetId': datasetId,
      'project': ?project,
      'selectedFields': ?selectedFields,
      'tableId': tableId,
      'view': ?view,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetId: pulumi.decodeInput(map['datasetId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      selectedFields: pulumi.decodeOptionalInput(
        map['selectedFields'],
        pulumi.decodeString,
      ),
      tableId: pulumi.decodeInput(map['tableId'], pulumi.decodeString),
      view: pulumi.decodeOptionalInput(map['view'], pulumi.decodeString),
    );
  }
}
