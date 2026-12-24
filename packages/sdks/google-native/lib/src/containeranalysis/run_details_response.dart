// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'build_metadata_response.dart';
import 'provenance_builder_response.dart';
import 'resource_descriptor_response.dart';

class const RunDetailsResponse({
  required final pulumi.Input<ProvenanceBuilderResponse> builder,
  required final pulumi.Input<List<ResourceDescriptorResponse>> byproducts,
  required final pulumi.Input<BuildMetadataResponse> metadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'builder':
          pulumi.Input.mapInputValue<
            ProvenanceBuilderResponse,
            Map<String, dynamic>
          >(builder, (value) => value.toMap()),
      'byproducts':
          pulumi.Input.mapInputValue<
            List<ResourceDescriptorResponse>,
            List<Map<String, dynamic>>
          >(
            byproducts,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceDescriptorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'metadata':
          pulumi.Input.mapInputValue<
            BuildMetadataResponse,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      builder: pulumi.decodeObjectInput(
        map['builder'],
        ProvenanceBuilderResponse.fromMap,
      ),
      byproducts: pulumi.decodeInput(
        map['byproducts'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceDescriptorResponse.fromMap),
      ),
      metadata: pulumi.decodeObjectInput(
        map['metadata'],
        BuildMetadataResponse.fromMap,
      ),
    );
  }
}
