// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pipeline_streams_result_schema_field.dart';

class const GetPipelineStreamsResultSchema({
  required final pulumi.Input<List<GetPipelineStreamsResultSchemaField>> fields,
  required final pulumi.Input<bool> inferred,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fields':
          pulumi.Input.mapInputValue<
            List<GetPipelineStreamsResultSchemaField>,
            List<Map<String, dynamic>>
          >(
            fields,
            (value) =>
                pulumi.Input.encodeList<
                  GetPipelineStreamsResultSchemaField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'inferred': inferred,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fields: pulumi.decodeInput(
        map['fields'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPipelineStreamsResultSchemaField.fromMap,
        ),
      ),
      inferred: pulumi.decodeInput(map['inferred'], pulumi.decodeBool),
    );
  }
}
