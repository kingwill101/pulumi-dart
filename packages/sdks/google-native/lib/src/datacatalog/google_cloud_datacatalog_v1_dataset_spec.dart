// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_vertex_dataset_spec.dart';

/// Specification that applies to a dataset. Valid only for entries with the `DATASET` type.
class const GoogleCloudDatacatalogV1DatasetSpec({
  /// Vertex AI Dataset specific fields
  final pulumi.Input<GoogleCloudDatacatalogV1VertexDatasetSpec?>?
  vertexDatasetSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'vertexDatasetSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatacatalogV1VertexDatasetSpec,
            Map<String, dynamic>
          >(vertexDatasetSpec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vertexDatasetSpec: pulumi.decodeOptionalObjectInput(
        map['vertexDatasetSpec'],
        GoogleCloudDatacatalogV1VertexDatasetSpec.fromMap,
      ),
    );
  }
}
