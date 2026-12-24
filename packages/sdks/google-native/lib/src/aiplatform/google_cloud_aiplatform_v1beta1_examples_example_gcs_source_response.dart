// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_gcs_source_response.dart';

/// The Cloud Storage input instances.
class const GoogleCloudAiplatformV1beta1ExamplesExampleGcsSourceResponse({
  /// The format in which instances are given, if not specified, assume it's JSONL format. Currently only JSONL format is supported.
  required final pulumi.Input<String> dataFormat,

  /// The Cloud Storage location for the input instances.
  required final pulumi.Input<GoogleCloudAiplatformV1beta1GcsSourceResponse>
  gcsSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataFormat': dataFormat,
      'gcsSource':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1GcsSourceResponse,
            Map<String, dynamic>
          >(gcsSource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataFormat: pulumi.decodeInput(map['dataFormat'], pulumi.decodeString),
      gcsSource: pulumi.decodeObjectInput(
        map['gcsSource'],
        GoogleCloudAiplatformV1beta1GcsSourceResponse.fromMap,
      ),
    );
  }
}
