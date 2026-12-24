// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'note_attestation_authority.dart';
import 'note_related_url.dart';

/// Input properties used for looking up and filtering Note resources.
class const NoteState({
  /// Note kind that represents a logical attestation "role" or "authority".
  /// For example, an organization might have one AttestationAuthority for
  /// "QA" and one for "build". This Note is intended to act strictly as a
  /// grouping mechanism for the attached Occurrences (Attestations). This
  /// grouping mechanism also provides a security boundary, since IAM ACLs
  /// gate the ability for a principle to attach an Occurrence to a given
  /// Note. It also provides a single point of lookup to find all attached
  /// Attestation Occurrences, even if they don't all live in the same
  /// project.
  /// Structure is documented below.
  final pulumi.Input<NoteAttestationAuthority?>? attestationAuthority,

  /// The time this note was created.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Time of expiration for this note. Leave empty if note does not expire.
  final pulumi.Input<String?>? expirationTime,

  /// The type of analysis this note describes
  final pulumi.Input<String?>? kind,

  /// A detailed description of the note
  final pulumi.Input<String?>? longDescription,

  /// The name of the note.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Names of other notes related to this note.
  final pulumi.Input<List<String>?>? relatedNoteNames,

  /// URLs associated with this note and related metadata.
  /// Structure is documented below.
  final pulumi.Input<List<NoteRelatedUrl>?>? relatedUrls,

  /// A one sentence description of the note.
  final pulumi.Input<String?>? shortDescription,

  /// The time this note was last updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attestationAuthority':
          ?pulumi.Input.mapOptionalInputValue<
            NoteAttestationAuthority,
            Map<String, dynamic>
          >(attestationAuthority, (value) => value.toMap()),
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'expirationTime': ?expirationTime,
      'kind': ?kind,
      'longDescription': ?longDescription,
      'name': ?name,
      'project': ?project,
      'relatedNoteNames': ?relatedNoteNames,
      'relatedUrls':
          ?pulumi.Input.mapOptionalInputValue<
            List<NoteRelatedUrl>,
            List<Map<String, dynamic>>
          >(
            relatedUrls,
            (value) =>
                pulumi.Input.encodeList<NoteRelatedUrl, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'shortDescription': ?shortDescription,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attestationAuthority: pulumi.decodeOptionalObjectInput(
        map['attestationAuthority'],
        NoteAttestationAuthority.fromMap,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      expirationTime: pulumi.decodeOptionalInput(
        map['expirationTime'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      longDescription: pulumi.decodeOptionalInput(
        map['longDescription'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      relatedNoteNames: pulumi.decodeOptionalInput(
        map['relatedNoteNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      relatedUrls: pulumi.decodeOptionalInput(
        map['relatedUrls'],
        (value) => pulumi.decodeObjectList(value, NoteRelatedUrl.fromMap),
      ),
      shortDescription: pulumi.decodeOptionalInput(
        map['shortDescription'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
