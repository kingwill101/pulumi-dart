// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'build_metadata_containeranalysis_v1alpha1.dart';
import 'provenance_builder_containeranalysis_v1alpha1.dart';
import 'resource_descriptor_containeranalysis_v1alpha1.dart';

class const RunDetailsContaineranalysisV1alpha1({
  final pulumi.Input<ProvenanceBuilderContaineranalysisV1alpha1?>? builder,
  final pulumi.Input<List<ResourceDescriptorContaineranalysisV1alpha1>?>?
  byproducts,
  final pulumi.Input<BuildMetadataContaineranalysisV1alpha1?>? metadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'builder':
          ?pulumi.Input.mapOptionalInputValue<
            ProvenanceBuilderContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(builder, (value) => value.toMap()),
      'byproducts':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceDescriptorContaineranalysisV1alpha1>,
            List<Map<String, dynamic>>
          >(
            byproducts,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceDescriptorContaineranalysisV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            BuildMetadataContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      builder: pulumi.decodeOptionalObjectInput(
        map['builder'],
        ProvenanceBuilderContaineranalysisV1alpha1.fromMap,
      ),
      byproducts: pulumi.decodeOptionalInput(
        map['byproducts'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceDescriptorContaineranalysisV1alpha1.fromMap,
        ),
      ),
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        BuildMetadataContaineranalysisV1alpha1.fromMap,
      ),
    );
  }
}
