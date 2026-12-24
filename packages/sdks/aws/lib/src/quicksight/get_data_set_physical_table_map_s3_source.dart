// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_data_set_physical_table_map_s3_source_input_column.dart';
import 'get_data_set_physical_table_map_s3_source_upload_setting.dart';

class const GetDataSetPhysicalTableMapS3Source({
  required final pulumi.Input<String> dataSourceArn,
  required final pulumi.Input<
    List<GetDataSetPhysicalTableMapS3SourceInputColumn>
  >
  inputColumns,
  required final pulumi.Input<
    List<GetDataSetPhysicalTableMapS3SourceUploadSetting>
  >
  uploadSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataSourceArn': dataSourceArn,
      'inputColumns':
          pulumi.Input.mapInputValue<
            List<GetDataSetPhysicalTableMapS3SourceInputColumn>,
            List<Map<String, dynamic>>
          >(
            inputColumns,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataSetPhysicalTableMapS3SourceInputColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'uploadSettings':
          pulumi.Input.mapInputValue<
            List<GetDataSetPhysicalTableMapS3SourceUploadSetting>,
            List<Map<String, dynamic>>
          >(
            uploadSettings,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataSetPhysicalTableMapS3SourceUploadSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
          GetDataSetPhysicalTableMapS3SourceInputColumn.fromMap,
        ),
      ),
      uploadSettings: pulumi.decodeInput(
        map['uploadSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataSetPhysicalTableMapS3SourceUploadSetting.fromMap,
        ),
      ),
    );
  }
}
