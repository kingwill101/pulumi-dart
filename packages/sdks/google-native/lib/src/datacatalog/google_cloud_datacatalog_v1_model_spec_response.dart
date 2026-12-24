// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_vertex_model_spec_response.dart';

/// Specification that applies to a model. Valid only for entries with the `MODEL` type.
class const GoogleCloudDatacatalogV1ModelSpecResponse({
  /// Specification for vertex model resources.
  required final pulumi.Input<GoogleCloudDatacatalogV1VertexModelSpecResponse>
  vertexModelSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'vertexModelSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudDatacatalogV1VertexModelSpecResponse,
            Map<String, dynamic>
          >(vertexModelSpec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vertexModelSpec: pulumi.decodeObjectInput(
        map['vertexModelSpec'],
        GoogleCloudDatacatalogV1VertexModelSpecResponse.fromMap,
      ),
    );
  }
}
