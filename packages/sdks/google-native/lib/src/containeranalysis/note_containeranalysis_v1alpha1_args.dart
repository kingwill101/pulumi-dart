// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'attestation_authority.dart';
import 'basis.dart';
import 'build_type.dart';
import 'compliance_note_containeranalysis_v1alpha1.dart';
import 'deployable.dart';
import 'discovery.dart';
import 'document_note.dart';
import 'dsseattestation_note_containeranalysis_v1alpha1.dart';
import 'file_note.dart';
import 'package.dart';
import 'package_info_note.dart';
import 'related_url_containeranalysis_v1alpha1.dart';
import 'relationship_note.dart';
import 'sbomreference_note_containeranalysis_v1alpha1.dart';
import 'upgrade_note_containeranalysis_v1alpha1.dart';
import 'vulnerability_assessment_note_containeranalysis_v1alpha1.dart';
import 'vulnerability_type.dart';

/// {@template pulumi_containeranalysis_v1alpha1_note_containeranalysis_v1alpha1_args_doc}
/// The set of arguments for Note.
/// {@endtemplate}
/// {@macro pulumi_containeranalysis_v1alpha1_note_containeranalysis_v1alpha1_args_doc}
class const NoteContaineranalysisV1alpha1Args({
  /// A note describing an attestation role.
  final pulumi.Input<AttestationAuthority?>? attestationAuthority,

  /// A note describing a base image.
  final pulumi.Input<Basis?>? baseImage,

  /// Build provenance type for a verifiable build.
  final pulumi.Input<BuildType?>? buildType,

  /// A note describing a compliance check.
  final pulumi.Input<ComplianceNoteContaineranalysisV1alpha1?>? compliance,

  /// A note describing something that can be deployed.
  final pulumi.Input<Deployable?>? deployable,

  /// A note describing a provider/analysis type.
  final pulumi.Input<Discovery?>? discovery,

  /// A note describing a dsse attestation note.
  final pulumi.Input<DSSEAttestationNoteContaineranalysisV1alpha1?>?
  dsseAttestation,

  /// Time of expiration for this note, null if note does not expire.
  final pulumi.Input<String?>? expirationTime,

  /// A detailed description of this `Note`.
  final pulumi.Input<String?>? longDescription,

  /// The name of the note in the form "projects/{provider_project_id}/notes/{NOTE_ID}"
  final pulumi.Input<String?>? name,

  /// The ID to use for this note.
  final pulumi.Input<String?>? noteId,

  /// A note describing a package hosted by various package managers.
  final pulumi.Input<Package?>? package,
  final pulumi.Input<String?>? project,

  /// URLs associated with this note
  final pulumi.Input<List<RelatedUrlContaineranalysisV1alpha1>?>? relatedUrl,

  /// A note describing a software bill of materials.
  final pulumi.Input<DocumentNote?>? sbom,

  /// A note describing a reference to an SBOM.
  final pulumi.Input<SBOMReferenceNoteContaineranalysisV1alpha1?>?
  sbomReference,

  /// A one sentence description of this `Note`.
  final pulumi.Input<String?>? shortDescription,

  /// A note describing an SPDX File.
  final pulumi.Input<FileNote?>? spdxFile,

  /// A note describing an SPDX Package.
  final pulumi.Input<PackageInfoNote?>? spdxPackage,

  /// A note describing a relationship between SPDX elements.
  final pulumi.Input<RelationshipNote?>? spdxRelationship,

  /// A note describing an upgrade.
  final pulumi.Input<UpgradeNoteContaineranalysisV1alpha1?>? upgrade,

  /// A note describing a vulnerability assessment.
  final pulumi.Input<VulnerabilityAssessmentNoteContaineranalysisV1alpha1?>?
  vulnerabilityAssessment,

  /// A package vulnerability type of note.
  final pulumi.Input<VulnerabilityType?>? vulnerabilityType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attestationAuthority':
          ?pulumi.Input.mapOptionalInputValue<
            AttestationAuthority,
            Map<String, dynamic>
          >(attestationAuthority, (value) => value.toMap()),
      'baseImage':
          ?pulumi.Input.mapOptionalInputValue<Basis, Map<String, dynamic>>(
            baseImage,
            (value) => value.toMap(),
          ),
      'buildType':
          ?pulumi.Input.mapOptionalInputValue<BuildType, Map<String, dynamic>>(
            buildType,
            (value) => value.toMap(),
          ),
      'compliance':
          ?pulumi.Input.mapOptionalInputValue<
            ComplianceNoteContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(compliance, (value) => value.toMap()),
      'deployable':
          ?pulumi.Input.mapOptionalInputValue<Deployable, Map<String, dynamic>>(
            deployable,
            (value) => value.toMap(),
          ),
      'discovery':
          ?pulumi.Input.mapOptionalInputValue<Discovery, Map<String, dynamic>>(
            discovery,
            (value) => value.toMap(),
          ),
      'dsseAttestation':
          ?pulumi.Input.mapOptionalInputValue<
            DSSEAttestationNoteContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(dsseAttestation, (value) => value.toMap()),
      'expirationTime': ?expirationTime,
      'longDescription': ?longDescription,
      'name': ?name,
      'noteId': ?noteId,
      'package':
          ?pulumi.Input.mapOptionalInputValue<Package, Map<String, dynamic>>(
            package,
            (value) => value.toMap(),
          ),
      'project': ?project,
      'relatedUrl':
          ?pulumi.Input.mapOptionalInputValue<
            List<RelatedUrlContaineranalysisV1alpha1>,
            List<Map<String, dynamic>>
          >(
            relatedUrl,
            (value) =>
                pulumi.Input.encodeList<
                  RelatedUrlContaineranalysisV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sbom':
          ?pulumi.Input.mapOptionalInputValue<
            DocumentNote,
            Map<String, dynamic>
          >(sbom, (value) => value.toMap()),
      'sbomReference':
          ?pulumi.Input.mapOptionalInputValue<
            SBOMReferenceNoteContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(sbomReference, (value) => value.toMap()),
      'shortDescription': ?shortDescription,
      'spdxFile':
          ?pulumi.Input.mapOptionalInputValue<FileNote, Map<String, dynamic>>(
            spdxFile,
            (value) => value.toMap(),
          ),
      'spdxPackage':
          ?pulumi.Input.mapOptionalInputValue<
            PackageInfoNote,
            Map<String, dynamic>
          >(spdxPackage, (value) => value.toMap()),
      'spdxRelationship':
          ?pulumi.Input.mapOptionalInputValue<
            RelationshipNote,
            Map<String, dynamic>
          >(spdxRelationship, (value) => value.toMap()),
      'upgrade':
          ?pulumi.Input.mapOptionalInputValue<
            UpgradeNoteContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(upgrade, (value) => value.toMap()),
      'vulnerabilityAssessment':
          ?pulumi.Input.mapOptionalInputValue<
            VulnerabilityAssessmentNoteContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(vulnerabilityAssessment, (value) => value.toMap()),
      'vulnerabilityType':
          ?pulumi.Input.mapOptionalInputValue<
            VulnerabilityType,
            Map<String, dynamic>
          >(vulnerabilityType, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attestationAuthority: pulumi.decodeOptionalObjectInput(
        map['attestationAuthority'],
        AttestationAuthority.fromMap,
      ),
      baseImage: pulumi.decodeOptionalObjectInput(
        map['baseImage'],
        Basis.fromMap,
      ),
      buildType: pulumi.decodeOptionalObjectInput(
        map['buildType'],
        BuildType.fromMap,
      ),
      compliance: pulumi.decodeOptionalObjectInput(
        map['compliance'],
        ComplianceNoteContaineranalysisV1alpha1.fromMap,
      ),
      deployable: pulumi.decodeOptionalObjectInput(
        map['deployable'],
        Deployable.fromMap,
      ),
      discovery: pulumi.decodeOptionalObjectInput(
        map['discovery'],
        Discovery.fromMap,
      ),
      dsseAttestation: pulumi.decodeOptionalObjectInput(
        map['dsseAttestation'],
        DSSEAttestationNoteContaineranalysisV1alpha1.fromMap,
      ),
      expirationTime: pulumi.decodeOptionalInput(
        map['expirationTime'],
        pulumi.decodeString,
      ),
      longDescription: pulumi.decodeOptionalInput(
        map['longDescription'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      noteId: pulumi.decodeOptionalInput(map['noteId'], pulumi.decodeString),
      package: pulumi.decodeOptionalObjectInput(
        map['package'],
        Package.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      relatedUrl: pulumi.decodeOptionalInput(
        map['relatedUrl'],
        (value) => pulumi.decodeObjectList(
          value,
          RelatedUrlContaineranalysisV1alpha1.fromMap,
        ),
      ),
      sbom: pulumi.decodeOptionalObjectInput(map['sbom'], DocumentNote.fromMap),
      sbomReference: pulumi.decodeOptionalObjectInput(
        map['sbomReference'],
        SBOMReferenceNoteContaineranalysisV1alpha1.fromMap,
      ),
      shortDescription: pulumi.decodeOptionalInput(
        map['shortDescription'],
        pulumi.decodeString,
      ),
      spdxFile: pulumi.decodeOptionalObjectInput(
        map['spdxFile'],
        FileNote.fromMap,
      ),
      spdxPackage: pulumi.decodeOptionalObjectInput(
        map['spdxPackage'],
        PackageInfoNote.fromMap,
      ),
      spdxRelationship: pulumi.decodeOptionalObjectInput(
        map['spdxRelationship'],
        RelationshipNote.fromMap,
      ),
      upgrade: pulumi.decodeOptionalObjectInput(
        map['upgrade'],
        UpgradeNoteContaineranalysisV1alpha1.fromMap,
      ),
      vulnerabilityAssessment: pulumi.decodeOptionalObjectInput(
        map['vulnerabilityAssessment'],
        VulnerabilityAssessmentNoteContaineranalysisV1alpha1.fromMap,
      ),
      vulnerabilityType: pulumi.decodeOptionalObjectInput(
        map['vulnerabilityType'],
        VulnerabilityType.fromMap,
      ),
    );
  }
}
