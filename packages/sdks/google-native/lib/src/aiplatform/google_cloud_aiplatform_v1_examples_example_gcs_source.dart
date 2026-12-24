// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1_examples_example_gcs_source_data_format.dart';
import 'google_cloud_aiplatform_v1_gcs_source.dart';

/// The Cloud Storage input instances.
class const GoogleCloudAiplatformV1ExamplesExampleGcsSource({
  /// The format in which instances are given, if not specified, assume it's JSONL format. Currently only JSONL format is supported.
  final pulumi.Input<
    GoogleCloudAiplatformV1ExamplesExampleGcsSourceDataFormat?
  >?
  dataFormat,

  /// The Cloud Storage location for the input instances.
  final pulumi.Input<GoogleCloudAiplatformV1GcsSource?>? gcsSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataFormat':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1ExamplesExampleGcsSourceDataFormat,
            String
          >(dataFormat, (value) => value.wireValue),
      'gcsSource':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1GcsSource,
            Map<String, dynamic>
          >(gcsSource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataFormat: pulumi.decodeEnumOptionalInput(
        map['dataFormat'],
        GoogleCloudAiplatformV1ExamplesExampleGcsSourceDataFormat.fromValue,
      ),
      gcsSource: pulumi.decodeOptionalObjectInput(
        map['gcsSource'],
        GoogleCloudAiplatformV1GcsSource.fromMap,
      ),
    );
  }
}
