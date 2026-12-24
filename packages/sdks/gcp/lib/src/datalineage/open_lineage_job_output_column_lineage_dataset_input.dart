// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'open_lineage_job_output_column_lineage_dataset_input_transformation.dart';

class const OpenLineageJobOutputColumnLineageDatasetInput({
  /// Source field name.
  required final pulumi.Input<String> field,

  /// Name of the source dataset.
  required final pulumi.Input<String> name,

  /// Namespace of the source dataset.
  required final pulumi.Input<String> namespace,

  /// Transformations applied to fields from this input.
  /// Structure is documented below.
  final pulumi.Input<
    List<OpenLineageJobOutputColumnLineageDatasetInputTransformation>?
  >?
  transformations_,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'field': field,
      'name': name,
      'namespace': namespace,
      'transformations':
          ?pulumi.Input.mapOptionalInputValue<
            List<OpenLineageJobOutputColumnLineageDatasetInputTransformation>,
            List<Map<String, dynamic>>
          >(
            transformations_,
            (value) =>
                pulumi.Input.encodeList<
                  OpenLineageJobOutputColumnLineageDatasetInputTransformation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      field: pulumi.decodeInput(map['field'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      namespace: pulumi.decodeInput(map['namespace'], pulumi.decodeString),
      transformations_: pulumi.decodeOptionalInput(
        map['transformations'],
        (value) => pulumi.decodeObjectList(
          value,
          OpenLineageJobOutputColumnLineageDatasetInputTransformation.fromMap,
        ),
      ),
    );
  }
}
