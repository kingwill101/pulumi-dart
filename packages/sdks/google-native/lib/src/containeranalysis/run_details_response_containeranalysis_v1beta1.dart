// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'build_metadata_response_containeranalysis_v1beta1.dart';
import 'provenance_builder_response_containeranalysis_v1beta1.dart';
import 'resource_descriptor_response_containeranalysis_v1beta1.dart';

class const RunDetailsResponseContaineranalysisV1beta1({
  required final pulumi.Input<ProvenanceBuilderResponseContaineranalysisV1beta1>
  builder,
  required final pulumi.Input<
    List<ResourceDescriptorResponseContaineranalysisV1beta1>
  >
  byproducts,
  required final pulumi.Input<BuildMetadataResponseContaineranalysisV1beta1>
  metadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'builder':
          pulumi.Input.mapInputValue<
            ProvenanceBuilderResponseContaineranalysisV1beta1,
            Map<String, dynamic>
          >(builder, (value) => value.toMap()),
      'byproducts':
          pulumi.Input.mapInputValue<
            List<ResourceDescriptorResponseContaineranalysisV1beta1>,
            List<Map<String, dynamic>>
          >(
            byproducts,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceDescriptorResponseContaineranalysisV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'metadata':
          pulumi.Input.mapInputValue<
            BuildMetadataResponseContaineranalysisV1beta1,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      builder: pulumi.decodeObjectInput(
        map['builder'],
        ProvenanceBuilderResponseContaineranalysisV1beta1.fromMap,
      ),
      byproducts: pulumi.decodeInput(
        map['byproducts'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceDescriptorResponseContaineranalysisV1beta1.fromMap,
        ),
      ),
      metadata: pulumi.decodeObjectInput(
        map['metadata'],
        BuildMetadataResponseContaineranalysisV1beta1.fromMap,
      ),
    );
  }
}
