// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'build_metadata.dart';
import 'provenance_builder.dart';
import 'resource_descriptor.dart';

class const RunDetails({
  final pulumi.Input<ProvenanceBuilder?>? builder,
  final pulumi.Input<List<ResourceDescriptor>?>? byproducts,
  final pulumi.Input<BuildMetadata?>? metadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'builder':
          ?pulumi.Input.mapOptionalInputValue<
            ProvenanceBuilder,
            Map<String, dynamic>
          >(builder, (value) => value.toMap()),
      'byproducts':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceDescriptor>,
            List<Map<String, dynamic>>
          >(
            byproducts,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceDescriptor,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            BuildMetadata,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      builder: pulumi.decodeOptionalObjectInput(
        map['builder'],
        ProvenanceBuilder.fromMap,
      ),
      byproducts: pulumi.decodeOptionalInput(
        map['byproducts'],
        (value) => pulumi.decodeObjectList(value, ResourceDescriptor.fromMap),
      ),
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        BuildMetadata.fromMap,
      ),
    );
  }
}
