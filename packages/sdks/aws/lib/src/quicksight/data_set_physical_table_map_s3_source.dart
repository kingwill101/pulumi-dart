// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_set_physical_table_map_s3_source_input_column.dart';
import 'data_set_physical_table_map_s3_source_upload_settings.dart';

class const DataSetPhysicalTableMapS3Source({
  /// ARN of the data source.
  required final pulumi.Input<String> dataSourceArn,

  /// Column schema of the table. See `inputColumns` Block below.
  required final pulumi.Input<List<DataSetPhysicalTableMapS3SourceInputColumn>>
  inputColumns,

  /// Information about the format for the S3 source file or files. See `uploadSettings` Block below.
  required final pulumi.Input<DataSetPhysicalTableMapS3SourceUploadSettings>
  uploadSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataSourceArn': dataSourceArn,
      'inputColumns':
          pulumi.Input.mapInputValue<
            List<DataSetPhysicalTableMapS3SourceInputColumn>,
            List<Map<String, dynamic>>
          >(
            inputColumns,
            (value) =>
                pulumi.Input.encodeList<
                  DataSetPhysicalTableMapS3SourceInputColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'uploadSettings':
          pulumi.Input.mapInputValue<
            DataSetPhysicalTableMapS3SourceUploadSettings,
            Map<String, dynamic>
          >(uploadSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataSourceArn: pulumi.decodeInput(
        map['dataSourceArn'],
        pulumi.decodeString,
      ),
      inputColumns: pulumi.decodeInput(
        map['inputColumns'],
        (value) => pulumi.decodeObjectList(
          value,
          DataSetPhysicalTableMapS3SourceInputColumn.fromMap,
        ),
      ),
      uploadSettings: pulumi.decodeObjectInput(
        map['uploadSettings'],
        DataSetPhysicalTableMapS3SourceUploadSettings.fromMap,
      ),
    );
  }
}
