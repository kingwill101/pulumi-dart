// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'build_metadata_response_containeranalysis_v1alpha1.dart';
import 'provenance_builder_response_containeranalysis_v1alpha1.dart';
import 'resource_descriptor_response_containeranalysis_v1alpha1.dart';

class const RunDetailsResponseContaineranalysisV1alpha1({
  required final pulumi.Input<
    ProvenanceBuilderResponseContaineranalysisV1alpha1
  >
  builder,
  required final pulumi.Input<
    List<ResourceDescriptorResponseContaineranalysisV1alpha1>
  >
  byproducts,
  required final pulumi.Input<BuildMetadataResponseContaineranalysisV1alpha1>
  metadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'builder':
          pulumi.Input.mapInputValue<
            ProvenanceBuilderResponseContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(builder, (value) => value.toMap()),
      'byproducts':
          pulumi.Input.mapInputValue<
            List<ResourceDescriptorResponseContaineranalysisV1alpha1>,
            List<Map<String, dynamic>>
          >(
            byproducts,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceDescriptorResponseContaineranalysisV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'metadata':
          pulumi.Input.mapInputValue<
            BuildMetadataResponseContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      builder: pulumi.decodeObjectInput(
        map['builder'],
        ProvenanceBuilderResponseContaineranalysisV1alpha1.fromMap,
      ),
      byproducts: pulumi.decodeInput(
        map['byproducts'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceDescriptorResponseContaineranalysisV1alpha1.fromMap,
        ),
      ),
      metadata: pulumi.decodeObjectInput(
        map['metadata'],
        BuildMetadataResponseContaineranalysisV1alpha1.fromMap,
      ),
    );
  }
}
