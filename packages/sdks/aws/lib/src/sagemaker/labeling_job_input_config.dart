// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'labeling_job_input_config_data_attributes.dart';
import 'labeling_job_input_config_data_source.dart';

class const LabelingJobInputConfig({
  /// Attributes of the data. Fields are documented below.
  final pulumi.Input<LabelingJobInputConfigDataAttributes?>? dataAttributes,

  /// Location of the input data.. Fields are documented below.
  required final pulumi.Input<LabelingJobInputConfigDataSource> dataSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            LabelingJobInputConfigDataAttributes,
            Map<String, dynamic>
          >(dataAttributes, (value) => value.toMap()),
      'dataSource':
          pulumi.Input.mapInputValue<
            LabelingJobInputConfigDataSource,
            Map<String, dynamic>
          >(dataSource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataAttributes: pulumi.decodeOptionalObjectInput(
        map['dataAttributes'],
        LabelingJobInputConfigDataAttributes.fromMap,
      ),
      dataSource: pulumi.decodeObjectInput(
        map['dataSource'],
        LabelingJobInputConfigDataSource.fromMap,
      ),
    );
  }
}
