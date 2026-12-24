// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_vertex_model_source_info_source_type.dart';

/// Detail description of the source information of a Vertex model.
class const GoogleCloudDatacatalogV1VertexModelSourceInfo({
  /// If this Model is copy of another Model. If true then source_type pertains to the original.
  final pulumi.Input<bool?>? copy,

  /// Type of the model source.
  final pulumi.Input<GoogleCloudDatacatalogV1VertexModelSourceInfoSourceType?>?
  sourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'copy': ?copy,
      'sourceType':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatacatalogV1VertexModelSourceInfoSourceType,
            String
          >(sourceType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      copy: pulumi.decodeOptionalInput(map['copy'], pulumi.decodeBool),
      sourceType: pulumi.decodeEnumOptionalInput(
        map['sourceType'],
        GoogleCloudDatacatalogV1VertexModelSourceInfoSourceType.fromValue,
      ),
    );
  }
}
