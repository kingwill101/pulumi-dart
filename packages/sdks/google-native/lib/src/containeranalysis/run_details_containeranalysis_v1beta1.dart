// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'build_metadata_containeranalysis_v1beta1.dart';
import 'provenance_builder_containeranalysis_v1beta1.dart';
import 'resource_descriptor_containeranalysis_v1beta1.dart';

class const RunDetailsContaineranalysisV1beta1({
  final pulumi.Input<ProvenanceBuilderContaineranalysisV1beta1?>? builder,
  final pulumi.Input<List<ResourceDescriptorContaineranalysisV1beta1>?>?
  byproducts,
  final pulumi.Input<BuildMetadataContaineranalysisV1beta1?>? metadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'builder':
          ?pulumi.Input.mapOptionalInputValue<
            ProvenanceBuilderContaineranalysisV1beta1,
            Map<String, dynamic>
          >(builder, (value) => value.toMap()),
      'byproducts':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceDescriptorContaineranalysisV1beta1>,
            List<Map<String, dynamic>>
          >(
            byproducts,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceDescriptorContaineranalysisV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            BuildMetadataContaineranalysisV1beta1,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      builder: pulumi.decodeOptionalObjectInput(
        map['builder'],
        ProvenanceBuilderContaineranalysisV1beta1.fromMap,
      ),
      byproducts: pulumi.decodeOptionalInput(
        map['byproducts'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceDescriptorContaineranalysisV1beta1.fromMap,
        ),
      ),
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        BuildMetadataContaineranalysisV1beta1.fromMap,
      ),
    );
  }
}
