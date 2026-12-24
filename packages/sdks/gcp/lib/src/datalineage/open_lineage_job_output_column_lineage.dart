// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'open_lineage_job_output_column_lineage_dataset_input.dart';
import 'open_lineage_job_output_column_lineage_field.dart';

class const OpenLineageJobOutputColumnLineage({
  /// Input fields participating in output dataset lineage.
  /// Structure is documented below.
  final pulumi.Input<List<OpenLineageJobOutputColumnLineageDatasetInput>?>?
  datasetInputs,

  /// Field-level lineage mappings.
  /// Structure is documented below.
  required final pulumi.Input<List<OpenLineageJobOutputColumnLineageField>>
  fields,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetInputs':
          ?pulumi.Input.mapOptionalInputValue<
            List<OpenLineageJobOutputColumnLineageDatasetInput>,
            List<Map<String, dynamic>>
          >(
            datasetInputs,
            (value) =>
                pulumi.Input.encodeList<
                  OpenLineageJobOutputColumnLineageDatasetInput,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fields':
          pulumi.Input.mapInputValue<
            List<OpenLineageJobOutputColumnLineageField>,
            List<Map<String, dynamic>>
          >(
            fields,
            (value) =>
                pulumi.Input.encodeList<
                  OpenLineageJobOutputColumnLineageField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetInputs: pulumi.decodeOptionalInput(
        map['datasetInputs'],
        (value) => pulumi.decodeObjectList(
          value,
          OpenLineageJobOutputColumnLineageDatasetInput.fromMap,
        ),
      ),
      fields: pulumi.decodeInput(
        map['fields'],
        (value) => pulumi.decodeObjectList(
          value,
          OpenLineageJobOutputColumnLineageField.fromMap,
        ),
      ),
    );
  }
}
