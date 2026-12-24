// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_examples_example_gcs_source_response.dart';
import 'google_cloud_aiplatform_v1beta1_gcs_source_response.dart';
import 'google_cloud_aiplatform_v1beta1_presets_response.dart';

/// Example-based explainability that returns the nearest neighbors from the provided dataset.
class const GoogleCloudAiplatformV1beta1ExamplesResponse({
  /// The Cloud Storage input instances.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1ExamplesExampleGcsSourceResponse
  >
  exampleGcsSource,

  /// The Cloud Storage locations that contain the instances to be indexed for approximate nearest neighbor search.
  required final pulumi.Input<GoogleCloudAiplatformV1beta1GcsSourceResponse>
  gcsSource,

  /// The full configuration for the generated index, the semantics are the same as metadata and should match [NearestNeighborSearchConfig](https://cloud.google.com/vertex-ai/docs/explainable-ai/configuring-explanations-example-based#nearest-neighbor-search-config).
  required final pulumi.Input<dynamic> nearestNeighborSearchConfig,

  /// The number of neighbors to return when querying for examples.
  required final pulumi.Input<int> neighborCount,

  /// Simplified preset configuration, which automatically sets configuration values based on the desired query speed-precision trade-off and modality.
  required final pulumi.Input<GoogleCloudAiplatformV1beta1PresetsResponse>
  presets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exampleGcsSource':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1ExamplesExampleGcsSourceResponse,
            Map<String, dynamic>
          >(exampleGcsSource, (value) => value.toMap()),
      'gcsSource':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1GcsSourceResponse,
            Map<String, dynamic>
          >(gcsSource, (value) => value.toMap()),
      'nearestNeighborSearchConfig': nearestNeighborSearchConfig,
      'neighborCount': neighborCount,
      'presets':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1PresetsResponse,
            Map<String, dynamic>
          >(presets, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exampleGcsSource: pulumi.decodeObjectInput(
        map['exampleGcsSource'],
        GoogleCloudAiplatformV1beta1ExamplesExampleGcsSourceResponse.fromMap,
      ),
      gcsSource: pulumi.decodeObjectInput(
        map['gcsSource'],
        GoogleCloudAiplatformV1beta1GcsSourceResponse.fromMap,
      ),
      nearestNeighborSearchConfig: pulumi.decodeInput(
        map['nearestNeighborSearchConfig'],
        (value) => value,
      ),
      neighborCount: pulumi.decodeInput(map['neighborCount'], pulumi.decodeInt),
      presets: pulumi.decodeObjectInput(
        map['presets'],
        GoogleCloudAiplatformV1beta1PresetsResponse.fromMap,
      ),
    );
  }
}
