// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metadata_entity_response.dart';

/// Record of the user
class const UserRecordResponse({
  /// Auth type of the user
  final pulumi.Input<String?>? authType,

  /// Email of the user
  final pulumi.Input<String?>? email,

  /// Name of the user
  final pulumi.Input<String?>? fullName,

  /// Id of the user
  final pulumi.Input<String?>? id,

  /// Type of account
  final pulumi.Input<String?>? kind,

  /// Metadata of the record
  final pulumi.Input<MetadataEntityResponse?>? metadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authType': ?authType,
      'email': ?email,
      'fullName': ?fullName,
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
      authType: pulumi.decodeOptionalInput(
        map['authType'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      fullName: pulumi.decodeOptionalInput(
        map['fullName'],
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
