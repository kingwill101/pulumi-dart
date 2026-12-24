// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_vertex_dataset_spec_response.dart';

/// Specification that applies to a dataset. Valid only for entries with the `DATASET` type.
class const GoogleCloudDatacatalogV1DatasetSpecResponse({
  /// Vertex AI Dataset specific fields
  required final pulumi.Input<GoogleCloudDatacatalogV1VertexDatasetSpecResponse>
  vertexDatasetSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'vertexDatasetSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudDatacatalogV1VertexDatasetSpecResponse,
            Map<String, dynamic>
          >(vertexDatasetSpec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vertexDatasetSpec: pulumi.decodeObjectInput(
        map['vertexDatasetSpec'],
        GoogleCloudDatacatalogV1VertexDatasetSpecResponse.fromMap,
      ),
    );
  }
}
