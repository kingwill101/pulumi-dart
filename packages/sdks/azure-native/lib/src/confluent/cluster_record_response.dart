// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_spec_entity_response.dart';
import 'cluster_status_entity_response.dart';
import 'metadata_entity_response.dart';

/// Details of cluster record
class const ClusterRecordResponse({
  /// Display name of the cluster
  final pulumi.Input<String?>? displayName,

  /// Id of the cluster
  final pulumi.Input<String?>? id,

  /// Type of cluster
  final pulumi.Input<String?>? kind,

  /// Metadata of the record
  final pulumi.Input<MetadataEntityResponse?>? metadata,

  /// Specification of the cluster
  final pulumi.Input<ClusterSpecEntityResponse?>? spec,

  /// Specification of the cluster
  final pulumi.Input<ClusterStatusEntityResponse?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'id': ?id,
      'kind': ?kind,
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            MetadataEntityResponse,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
      'spec':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterSpecEntityResponse,
            Map<String, dynamic>
          >(spec, (value) => value.toMap()),
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterStatusEntityResponse,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        MetadataEntityResponse.fromMap,
      ),
      spec: pulumi.decodeOptionalObjectInput(
        map['spec'],
        ClusterSpecEntityResponse.fromMap,
      ),
      status: pulumi.decodeOptionalObjectInput(
        map['status'],
        ClusterStatusEntityResponse.fromMap,
      ),
    );
  }
}
