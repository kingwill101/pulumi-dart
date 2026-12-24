// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ListingBigqueryDatasetSelectedResource({
  /// Format: For routine: projects/{projectId}/datasets/{datasetId}/routines/{routineId} Example:"projects/test_project/datasets/test_dataset/routines/test_routine"
  ///
  /// &lt;a name="nestedBigqueryDatasetEffectiveReplicas"&gt;&lt;/a&gt;The `effectiveReplicas` block contains:
  final pulumi.Input<String?>? routine,

  /// Format: For table: projects/{projectId}/datasets/{datasetId}/tables/{tableId} Example:"projects/test_project/datasets/test_dataset/tables/test_table"
  final pulumi.Input<String?>? table,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'routine': ?routine, 'table': ?table};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      routine: pulumi.decodeOptionalInput(map['routine'], pulumi.decodeString),
      table: pulumi.decodeOptionalInput(map['table'], pulumi.decodeString),
    );
  }
}
