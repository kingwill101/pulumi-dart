// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'open_lineage_job_output_column_lineage_field_input.dart';

class const OpenLineageJobOutputColumnLineageField({
  /// Input fields contributing to this output field.
  /// Structure is documented below.
  required final pulumi.Input<List<OpenLineageJobOutputColumnLineageFieldInput>>
  inputs,

  /// Output field name.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputs':
          pulumi.Input.mapInputValue<
            List<OpenLineageJobOutputColumnLineageFieldInput>,
            List<Map<String, dynamic>>
          >(
            inputs,
            (value) =>
                pulumi.Input.encodeList<
                  OpenLineageJobOutputColumnLineageFieldInput,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputs: pulumi.decodeInput(
        map['inputs'],
        (value) => pulumi.decodeObjectList(
          value,
          OpenLineageJobOutputColumnLineageFieldInput.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
