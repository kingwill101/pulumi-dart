// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'labeling_job_input_config_data_source_s3_data_source.dart';
import 'labeling_job_input_config_data_source_sns_data_source.dart';

class const LabelingJobInputConfigDataSource({
  /// S3 location of the input data objects.. Fields are documented below.
  final pulumi.Input<LabelingJobInputConfigDataSourceS3DataSource?>?
  s3DataSource,

  /// SNS data source used for streaming labeling jobs. Fields are documented below.
  final pulumi.Input<LabelingJobInputConfigDataSourceSnsDataSource?>?
  snsDataSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3DataSource':
          ?pulumi.Input.mapOptionalInputValue<
            LabelingJobInputConfigDataSourceS3DataSource,
            Map<String, dynamic>
          >(s3DataSource, (value) => value.toMap()),
      'snsDataSource':
          ?pulumi.Input.mapOptionalInputValue<
            LabelingJobInputConfigDataSourceSnsDataSource,
            Map<String, dynamic>
          >(snsDataSource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3DataSource: pulumi.decodeOptionalObjectInput(
        map['s3DataSource'],
        LabelingJobInputConfigDataSourceS3DataSource.fromMap,
      ),
      snsDataSource: pulumi.decodeOptionalObjectInput(
        map['snsDataSource'],
        LabelingJobInputConfigDataSourceSnsDataSource.fromMap,
      ),
    );
  }
}
