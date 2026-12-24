// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metadata_entity_response.dart';

/// Record of the service account
class const ServiceAccountRecordResponse({
  /// Description of the service account
  final pulumi.Input<String?>? description,

  /// Name of the service account
  final pulumi.Input<String?>? displayName,

  /// Id of the service account
  final pulumi.Input<String?>? id,

  /// Type of account
  final pulumi.Input<String?>? kind,

  /// Metadata of the record
  final pulumi.Input<MetadataEntityResponse?>? metadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'id': ?id,
      'kind': ?kind,
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            MetadataEntityResponse,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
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
    );
  }
}
