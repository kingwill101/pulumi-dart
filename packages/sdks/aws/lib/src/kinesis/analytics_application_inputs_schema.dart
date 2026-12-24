// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analytics_application_inputs_schema_record_column.dart';
import 'analytics_application_inputs_schema_record_format.dart';

class const AnalyticsApplicationInputsSchema({
  required final pulumi.Input<
    List<AnalyticsApplicationInputsSchemaRecordColumn>
  >
  recordColumns,
  final pulumi.Input<String?>? recordEncoding,
  required final pulumi.Input<AnalyticsApplicationInputsSchemaRecordFormat>
  recordFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'recordColumns':
          pulumi.Input.mapInputValue<
            List<AnalyticsApplicationInputsSchemaRecordColumn>,
            List<Map<String, dynamic>>
          >(
            recordColumns,
            (value) =>
                pulumi.Input.encodeList<
                  AnalyticsApplicationInputsSchemaRecordColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'recordEncoding': ?recordEncoding,
      'recordFormat':
          pulumi.Input.mapInputValue<
            AnalyticsApplicationInputsSchemaRecordFormat,
            Map<String, dynamic>
          >(recordFormat, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      recordColumns: pulumi.decodeInput(
        map['recordColumns'],
        (value) => pulumi.decodeObjectList(
          value,
          AnalyticsApplicationInputsSchemaRecordColumn.fromMap,
        ),
      ),
      recordEncoding: pulumi.decodeOptionalInput(
        map['recordEncoding'],
        pulumi.decodeString,
      ),
      recordFormat: pulumi.decodeObjectInput(
        map['recordFormat'],
        AnalyticsApplicationInputsSchemaRecordFormat.fromMap,
      ),
    );
  }
}
