// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AnalystAgentPersonaArtifactsConfigDocumentGenerationOptionsDocumentExampleResourceBigqueryResource({
  /// Points to a bigquery dataset to use.
  /// Expected Format:
  /// projects/{project_id_or_number}/datasets/{dataset_id}
  final pulumi.Input<String?>? bigqueryDataset,

  /// Points to a bigquery table to use.
  /// Expected Format:
  /// projects/{project_id_or_number}/datasets/{dataset_id}/tables/{table_id}
  final pulumi.Input<String?>? bigqueryTable,

  /// A map of column names to column descriptions for the bigquery_table.
  ///
  /// &lt;a name="nestedArtifactExamplesResourceF1Resource"&gt;&lt;/a&gt;The `f1Resource` block supports:
  final pulumi.Input<Map<String, String>?>? columnDescriptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigqueryDataset': ?bigqueryDataset,
      'bigqueryTable': ?bigqueryTable,
      'columnDescriptions': ?columnDescriptions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigqueryDataset: pulumi.decodeOptionalInput(
        map['bigqueryDataset'],
        pulumi.decodeString,
      ),
      bigqueryTable: pulumi.decodeOptionalInput(
        map['bigqueryTable'],
        pulumi.decodeString,
      ),
      columnDescriptions: pulumi.decodeOptionalInput(
        map['columnDescriptions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
