// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'model_primary_container_additional_model_data_source_s3_data_source.dart';

class const ModelPrimaryContainerAdditionalModelDataSource({
  /// Custom name for the additional model data source object. It will be stored in `/opt/ml/additional-model-data-sources/&lt;channel_name&gt;/`.
  required final pulumi.Input<String> channelName,

  /// S3 location of model data to deploy. See S3 Data Source.
  required final pulumi.Input<
    List<ModelPrimaryContainerAdditionalModelDataSourceS3DataSource>
  >
  s3DataSources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channelName': channelName,
      's3DataSources':
          pulumi.Input.mapInputValue<
            List<ModelPrimaryContainerAdditionalModelDataSourceS3DataSource>,
            List<Map<String, dynamic>>
          >(
            s3DataSources,
            (value) =>
                pulumi.Input.encodeList<
                  ModelPrimaryContainerAdditionalModelDataSourceS3DataSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channelName: pulumi.decodeInput(map['channelName'], pulumi.decodeString),
      s3DataSources: pulumi.decodeInput(
        map['s3DataSources'],
        (value) => pulumi.decodeObjectList(
          value,
          ModelPrimaryContainerAdditionalModelDataSourceS3DataSource.fromMap,
        ),
      ),
    );
  }
}
