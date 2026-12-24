// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'attestation_note.dart';
import 'build_note.dart';
import 'compliance_note.dart';
import 'deployment_note.dart';
import 'discovery_note.dart';
import 'dsseattestation_note.dart';
import 'image_note.dart';
import 'package_note.dart';
import 'related_url.dart';
import 'sbomreference_note.dart';
import 'upgrade_note.dart';
import 'vulnerability_assessment_note.dart';
import 'vulnerability_note.dart';

/// {@template pulumi_containeranalysis_v1_note_args_doc}
/// The set of arguments for Note.
/// {@endtemplate}
/// {@macro pulumi_containeranalysis_v1_note_args_doc}
class const NoteArgs({
  /// A note describing an attestation role.
  final pulumi.Input<AttestationNote?>? attestation,

  /// A note describing build provenance for a verifiable build.
  final pulumi.Input<BuildNote?>? build,

  /// A note describing a compliance check.
  final pulumi.Input<ComplianceNote?>? compliance,

  /// A note describing something that can be deployed.
  final pulumi.Input<DeploymentNote?>? deployment,

  /// A note describing the initial analysis of a resource.
  final pulumi.Input<DiscoveryNote?>? discovery,

  /// A note describing a dsse attestation note.
  final pulumi.Input<DSSEAttestationNote?>? dsseAttestation,

  /// Time of expiration for this note. Empty if note does not expire.
  final pulumi.Input<String?>? expirationTime,

  /// A note describing a base image.
  final pulumi.Input<ImageNote?>? image,

  /// A detailed description of this note.
  final pulumi.Input<String?>? longDescription,

  /// Required. The ID to use for this note.
  required final pulumi.Input<String> noteId,

  /// A note describing a package hosted by various package managers.
  final pulumi.Input<PackageNote?>? package,
  final pulumi.Input<String?>? project,

  /// Other notes related to this note.
  final pulumi.Input<List<String>?>? relatedNoteNames,

  /// URLs associated with this note.
  final pulumi.Input<List<RelatedUrl>?>? relatedUrl,

  /// A note describing an SBOM reference.
  final pulumi.Input<SBOMReferenceNote?>? sbomReference,

  /// A one sentence description of this note.
  final pulumi.Input<String?>? shortDescription,

  /// A note describing available package upgrades.
  final pulumi.Input<UpgradeNote?>? upgrade,

  /// A note describing a package vulnerability.
  final pulumi.Input<VulnerabilityNote?>? vulnerability,

  /// A note describing a vulnerability assessment.
  final pulumi.Input<VulnerabilityAssessmentNote?>? vulnerabilityAssessment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attestation':
          ?pulumi.Input.mapOptionalInputValue<
            AttestationNote,
            Map<String, dynamic>
          >(attestation, (value) => value.toMap()),
      'build':
          ?pulumi.Input.mapOptionalInputValue<BuildNote, Map<String, dynamic>>(
            build,
            (value) => value.toMap(),
          ),
      'compliance':
          ?pulumi.Input.mapOptionalInputValue<
            ComplianceNote,
            Map<String, dynamic>
          >(compliance, (value) => value.toMap()),
      'deployment':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentNote,
            Map<String, dynamic>
          >(deployment, (value) => value.toMap()),
      'discovery':
          ?pulumi.Input.mapOptionalInputValue<
            DiscoveryNote,
            Map<String, dynamic>
          >(discovery, (value) => value.toMap()),
      'dsseAttestation':
          ?pulumi.Input.mapOptionalInputValue<
            DSSEAttestationNote,
            Map<String, dynamic>
          >(dsseAttestation, (value) => value.toMap()),
      'expirationTime': ?expirationTime,
      'image':
          ?pulumi.Input.mapOptionalInputValue<ImageNote, Map<String, dynamic>>(
            image,
            (value) => value.toMap(),
          ),
      'longDescription': ?longDescription,
      'noteId': noteId,
      'package':
          ?pulumi.Input.mapOptionalInputValue<
            PackageNote,
            Map<String, dynamic>
          >(package, (value) => value.toMap()),
      'project': ?project,
      'relatedNoteNames': ?relatedNoteNames,
      'relatedUrl':
          ?pulumi.Input.mapOptionalInputValue<
            List<RelatedUrl>,
            List<Map<String, dynamic>>
          >(
            relatedUrl,
            (value) =>
                pulumi.Input.encodeList<RelatedUrl, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'sbomReference':
          ?pulumi.Input.mapOptionalInputValue<
            SBOMReferenceNote,
            Map<String, dynamic>
          >(sbomReference, (value) => value.toMap()),
      'shortDescription': ?shortDescription,
      'upgrade':
          ?pulumi.Input.mapOptionalInputValue<
            UpgradeNote,
            Map<String, dynamic>
          >(upgrade, (value) => value.toMap()),
      'vulnerability':
          ?pulumi.Input.mapOptionalInputValue<
            VulnerabilityNote,
            Map<String, dynamic>
          >(vulnerability, (value) => value.toMap()),
      'vulnerabilityAssessment':
          ?pulumi.Input.mapOptionalInputValue<
            VulnerabilityAssessmentNote,
            Map<String, dynamic>
          >(vulnerabilityAssessment, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attestation: pulumi.decodeOptionalObjectInput(
        map['attestation'],
        AttestationNote.fromMap,
      ),
      build: pulumi.decodeOptionalObjectInput(map['build'], BuildNote.fromMap),
      compliance: pulumi.decodeOptionalObjectInput(
        map['compliance'],
        ComplianceNote.fromMap,
      ),
      deployment: pulumi.decodeOptionalObjectInput(
        map['deployment'],
        DeploymentNote.fromMap,
      ),
      discovery: pulumi.decodeOptionalObjectInput(
        map['discovery'],
        DiscoveryNote.fromMap,
      ),
      dsseAttestation: pulumi.decodeOptionalObjectInput(
        map['dsseAttestation'],
        DSSEAttestationNote.fromMap,
      ),
      expirationTime: pulumi.decodeOptionalInput(
        map['expirationTime'],
        pulumi.decodeString,
      ),
      image: pulumi.decodeOptionalObjectInput(map['image'], ImageNote.fromMap),
      longDescription: pulumi.decodeOptionalInput(
        map['longDescription'],
        pulumi.decodeString,
      ),
      noteId: pulumi.decodeInput(map['noteId'], pulumi.decodeString),
      package: pulumi.decodeOptionalObjectInput(
        map['package'],
        PackageNote.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      relatedNoteNames: pulumi.decodeOptionalInput(
        map['relatedNoteNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      relatedUrl: pulumi.decodeOptionalInput(
        map['relatedUrl'],
        (value) => pulumi.decodeObjectList(value, RelatedUrl.fromMap),
      ),
      sbomReference: pulumi.decodeOptionalObjectInput(
        map['sbomReference'],
        SBOMReferenceNote.fromMap,
      ),
      shortDescription: pulumi.decodeOptionalInput(
        map['shortDescription'],
        pulumi.decodeString,
      ),
      upgrade: pulumi.decodeOptionalObjectInput(
        map['upgrade'],
        UpgradeNote.fromMap,
      ),
      vulnerability: pulumi.decodeOptionalObjectInput(
        map['vulnerability'],
        VulnerabilityNote.fromMap,
      ),
      vulnerabilityAssessment: pulumi.decodeOptionalObjectInput(
        map['vulnerabilityAssessment'],
        VulnerabilityAssessmentNote.fromMap,
      ),
    );
  }
}
