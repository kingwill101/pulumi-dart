// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metadata_entity_response.dart';

/// Record of the invitation
class const InvitationRecordResponse({
  /// Accepted date time of the invitation
  final pulumi.Input<String?>? acceptedAt,

  /// Auth type of the user
  final pulumi.Input<String?>? authType,

  /// Email of the user
  final pulumi.Input<String?>? email,

  /// Expiration date time of the invitation
  final pulumi.Input<String?>? expiresAt,

  /// Id of the invitation
  final pulumi.Input<String?>? id,

  /// Type of account
  final pulumi.Input<String?>? kind,

  /// Metadata of the record
  final pulumi.Input<MetadataEntityResponse?>? metadata,

  /// Status of the invitation
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptedAt': ?acceptedAt,
      'authType': ?authType,
      'email': ?email,
      'expiresAt': ?expiresAt,
      'id': ?id,
      'kind': ?kind,
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            MetadataEntityResponse,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptedAt: pulumi.decodeOptionalInput(
        map['acceptedAt'],
        pulumi.decodeString,
      ),
      authType: pulumi.decodeOptionalInput(
        map['authType'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      expiresAt: pulumi.decodeOptionalInput(
        map['expiresAt'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        MetadataEntityResponse.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
