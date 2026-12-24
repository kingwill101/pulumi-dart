// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_vertex_model_spec.dart';

/// Specification that applies to a model. Valid only for entries with the `MODEL` type.
class const GoogleCloudDatacatalogV1ModelSpec({
  /// Specification for vertex model resources.
  final pulumi.Input<GoogleCloudDatacatalogV1VertexModelSpec?>? vertexModelSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'vertexModelSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatacatalogV1VertexModelSpec,
            Map<String, dynamic>
          >(vertexModelSpec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vertexModelSpec: pulumi.decodeOptionalObjectInput(
        map['vertexModelSpec'],
        GoogleCloudDatacatalogV1VertexModelSpec.fromMap,
      ),
    );
  }
}
