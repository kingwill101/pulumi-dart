// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_owned_grafeas_note_response.dart';

/// Result data returned by getAttestor.
class const GetAttestorResult({
  /// Optional. A descriptive comment. This field may be updated. The field may be displayed in chooser dialogs.
  final String? description,

  /// Optional. A checksum, returned by the server, that can be sent on update requests to ensure the attestor has an up-to-date value before attempting to update it. See https://google.aip.dev/154.
  final String? etag,

  /// The resource name, in the format: `projects/*/attestors/*`. This field may not be updated.
  final String? name,

  /// Time when the attestor was last updated.
  final String? updateTime,

  /// This specifies how an attestation will be read, and how it will be used during policy enforcement.
  final UserOwnedGrafeasNoteResponse? userOwnedGrafeasNote,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'etag': ?etag,
      'name': ?name,
      'updateTime': ?updateTime,
      'userOwnedGrafeasNote': ?userOwnedGrafeasNote?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      userOwnedGrafeasNote: pulumi.decodeNullableObject(
        map['userOwnedGrafeasNote'],
        UserOwnedGrafeasNoteResponse.fromMap,
      ),
    );
  }
}
