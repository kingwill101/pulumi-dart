// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_spec_entity_response.dart';
import 'scmetadata_entity_response.dart';

/// Details of region record
class const RegionRecordResponse({
  /// Id of the cluster
  final pulumi.Input<String?>? id,

  /// Kind of the cluster
  final pulumi.Input<String?>? kind,

  /// Metadata of the record
  final pulumi.Input<SCMetadataEntityResponse?>? metadata,

  /// Specification of the region
  final pulumi.Input<RegionSpecEntityResponse?>? spec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'kind': ?kind,
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            SCMetadataEntityResponse,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
      'spec':
          ?pulumi.Input.mapOptionalInputValue<
            RegionSpecEntityResponse,
            Map<String, dynamic>
          >(spec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        SCMetadataEntityResponse.fromMap,
      ),
      spec: pulumi.decodeOptionalObjectInput(
        map['spec'],
        RegionSpecEntityResponse.fromMap,
      ),
    );
  }
}
