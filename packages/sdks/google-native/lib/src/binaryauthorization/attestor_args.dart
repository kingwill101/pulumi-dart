// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_owned_grafeas_note.dart';

/// {@template pulumi_binaryauthorization_v1_attestor_args_doc}
/// The set of arguments for Attestor.
/// {@endtemplate}
/// {@macro pulumi_binaryauthorization_v1_attestor_args_doc}
class const AttestorArgs({
  /// Required. The attestors ID.
  required final pulumi.Input<String> attestorId,

  /// Optional. A descriptive comment. This field may be updated. The field may be displayed in chooser dialogs.
  final pulumi.Input<String?>? description,

  /// Optional. A checksum, returned by the server, that can be sent on update requests to ensure the attestor has an up-to-date value before attempting to update it. See https://google.aip.dev/154.
  final pulumi.Input<String?>? etag,

  /// The resource name, in the format: `projects/*/attestors/*`. This field may not be updated.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// This specifies how an attestation will be read, and how it will be used during policy enforcement.
  final pulumi.Input<UserOwnedGrafeasNote?>? userOwnedGrafeasNote,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attestorId': attestorId,
      'description': ?description,
      'etag': ?etag,
      'name': ?name,
      'project': ?project,
      'userOwnedGrafeasNote':
          ?pulumi.Input.mapOptionalInputValue<
            UserOwnedGrafeasNote,
            Map<String, dynamic>
          >(userOwnedGrafeasNote, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attestorId: pulumi.decodeInput(map['attestorId'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      userOwnedGrafeasNote: pulumi.decodeOptionalObjectInput(
        map['userOwnedGrafeasNote'],
        UserOwnedGrafeasNote.fromMap,
      ),
    );
  }
}
