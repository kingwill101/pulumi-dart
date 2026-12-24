// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authority.dart';
import 'basis_containeranalysis_v1beta1.dart';
import 'build.dart';
import 'deployable_containeranalysis_v1beta1.dart';
import 'discovery_containeranalysis_v1beta1.dart';
import 'document_note_containeranalysis_v1beta1.dart';
import 'file_note_containeranalysis_v1beta1.dart';
import 'in_toto.dart';
import 'package_containeranalysis_v1beta1.dart';
import 'package_info_note_containeranalysis_v1beta1.dart';
import 'related_url_containeranalysis_v1beta1.dart';
import 'relationship_note_containeranalysis_v1beta1.dart';
import 'sbomreference_note_containeranalysis_v1beta1.dart';
import 'vulnerability.dart';
import 'vulnerability_assessment_note_containeranalysis_v1beta1.dart';

/// {@template pulumi_containeranalysis_v1beta1_note_containeranalysis_v1beta1_args_doc}
/// The set of arguments for Note.
/// {@endtemplate}
/// {@macro pulumi_containeranalysis_v1beta1_note_containeranalysis_v1beta1_args_doc}
class const NoteContaineranalysisV1beta1Args({
  /// A note describing an attestation role.
  final pulumi.Input<Authority?>? attestationAuthority,

  /// A note describing a base image.
  final pulumi.Input<BasisContaineranalysisV1beta1?>? baseImage,

  /// A note describing build provenance for a verifiable build.
  final pulumi.Input<Build?>? build,

  /// A note describing something that can be deployed.
  final pulumi.Input<DeployableContaineranalysisV1beta1?>? deployable,

  /// A note describing the initial analysis of a resource.
  final pulumi.Input<DiscoveryContaineranalysisV1beta1?>? discovery,

  /// Time of expiration for this note. Empty if note does not expire.
  final pulumi.Input<String?>? expirationTime,

  /// A note describing an in-toto link.
  final pulumi.Input<InToto?>? intoto,

  /// A detailed description of this note.
  final pulumi.Input<String?>? longDescription,

  /// Required. The ID to use for this note.
  required final pulumi.Input<String> noteId,

  /// A note describing a package hosted by various package managers.
  final pulumi.Input<PackageContaineranalysisV1beta1?>? package,
  final pulumi.Input<String?>? project,

  /// Other notes related to this note.
  final pulumi.Input<List<String>?>? relatedNoteNames,

  /// URLs associated with this note.
  final pulumi.Input<List<RelatedUrlContaineranalysisV1beta1>?>? relatedUrl,

  /// A note describing a software bill of materials.
  final pulumi.Input<DocumentNoteContaineranalysisV1beta1?>? sbom,

  /// A note describing an SBOM reference.
  final pulumi.Input<SBOMReferenceNoteContaineranalysisV1beta1?>? sbomReference,

  /// A one sentence description of this note.
  final pulumi.Input<String?>? shortDescription,

  /// A note describing an SPDX File.
  final pulumi.Input<FileNoteContaineranalysisV1beta1?>? spdxFile,

  /// A note describing an SPDX Package.
  final pulumi.Input<PackageInfoNoteContaineranalysisV1beta1?>? spdxPackage,

  /// A note describing an SPDX File.
  final pulumi.Input<RelationshipNoteContaineranalysisV1beta1?>?
  spdxRelationship,

  /// A note describing a package vulnerability.
  final pulumi.Input<Vulnerability?>? vulnerability,

  /// A note describing a vulnerability assessment.
  final pulumi.Input<VulnerabilityAssessmentNoteContaineranalysisV1beta1?>?
  vulnerabilityAssessment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attestationAuthority':
          ?pulumi.Input.mapOptionalInputValue<Authority, Map<String, dynamic>>(
            attestationAuthority,
            (value) => value.toMap(),
          ),
      'baseImage':
          ?pulumi.Input.mapOptionalInputValue<
            BasisContaineranalysisV1beta1,
            Map<String, dynamic>
          >(baseImage, (value) => value.toMap()),
      'build': ?pulumi.Input.mapOptionalInputValue<Build, Map<String, dynamic>>(
        build,
        (value) => value.toMap(),
      ),
      'deployable':
          ?pulumi.Input.mapOptionalInputValue<
            DeployableContaineranalysisV1beta1,
            Map<String, dynamic>
          >(deployable, (value) => value.toMap()),
      'discovery':
          ?pulumi.Input.mapOptionalInputValue<
            DiscoveryContaineranalysisV1beta1,
            Map<String, dynamic>
          >(discovery, (value) => value.toMap()),
      'expirationTime': ?expirationTime,
      'intoto':
          ?pulumi.Input.mapOptionalInputValue<InToto, Map<String, dynamic>>(
            intoto,
            (value) => value.toMap(),
          ),
      'longDescription': ?longDescription,
      'noteId': noteId,
      'package':
          ?pulumi.Input.mapOptionalInputValue<
            PackageContaineranalysisV1beta1,
            Map<String, dynamic>
          >(package, (value) => value.toMap()),
      'project': ?project,
      'relatedNoteNames': ?relatedNoteNames,
      'relatedUrl':
          ?pulumi.Input.mapOptionalInputValue<
            List<RelatedUrlContaineranalysisV1beta1>,
            List<Map<String, dynamic>>
          >(
            relatedUrl,
            (value) =>
                pulumi.Input.encodeList<
                  RelatedUrlContaineranalysisV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sbom':
          ?pulumi.Input.mapOptionalInputValue<
            DocumentNoteContaineranalysisV1beta1,
            Map<String, dynamic>
          >(sbom, (value) => value.toMap()),
      'sbomReference':
          ?pulumi.Input.mapOptionalInputValue<
            SBOMReferenceNoteContaineranalysisV1beta1,
            Map<String, dynamic>
          >(sbomReference, (value) => value.toMap()),
      'shortDescription': ?shortDescription,
      'spdxFile':
          ?pulumi.Input.mapOptionalInputValue<
            FileNoteContaineranalysisV1beta1,
            Map<String, dynamic>
          >(spdxFile, (value) => value.toMap()),
      'spdxPackage':
          ?pulumi.Input.mapOptionalInputValue<
            PackageInfoNoteContaineranalysisV1beta1,
            Map<String, dynamic>
          >(spdxPackage, (value) => value.toMap()),
      'spdxRelationship':
          ?pulumi.Input.mapOptionalInputValue<
            RelationshipNoteContaineranalysisV1beta1,
            Map<String, dynamic>
          >(spdxRelationship, (value) => value.toMap()),
      'vulnerability':
          ?pulumi.Input.mapOptionalInputValue<
            Vulnerability,
            Map<String, dynamic>
          >(vulnerability, (value) => value.toMap()),
      'vulnerabilityAssessment':
          ?pulumi.Input.mapOptionalInputValue<
            VulnerabilityAssessmentNoteContaineranalysisV1beta1,
            Map<String, dynamic>
          >(vulnerabilityAssessment, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attestationAuthority: pulumi.decodeOptionalObjectInput(
        map['attestationAuthority'],
        Authority.fromMap,
      ),
      baseImage: pulumi.decodeOptionalObjectInput(
        map['baseImage'],
        BasisContaineranalysisV1beta1.fromMap,
      ),
      build: pulumi.decodeOptionalObjectInput(map['build'], Build.fromMap),
      deployable: pulumi.decodeOptionalObjectInput(
        map['deployable'],
        DeployableContaineranalysisV1beta1.fromMap,
      ),
      discovery: pulumi.decodeOptionalObjectInput(
        map['discovery'],
        DiscoveryContaineranalysisV1beta1.fromMap,
      ),
      expirationTime: pulumi.decodeOptionalInput(
        map['expirationTime'],
        pulumi.decodeString,
      ),
      intoto: pulumi.decodeOptionalObjectInput(map['intoto'], InToto.fromMap),
      longDescription: pulumi.decodeOptionalInput(
        map['longDescription'],
        pulumi.decodeString,
      ),
      noteId: pulumi.decodeInput(map['noteId'], pulumi.decodeString),
      package: pulumi.decodeOptionalObjectInput(
        map['package'],
        PackageContaineranalysisV1beta1.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      relatedNoteNames: pulumi.decodeOptionalInput(
        map['relatedNoteNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      relatedUrl: pulumi.decodeOptionalInput(
        map['relatedUrl'],
        (value) => pulumi.decodeObjectList(
          value,
          RelatedUrlContaineranalysisV1beta1.fromMap,
        ),
      ),
      sbom: pulumi.decodeOptionalObjectInput(
        map['sbom'],
        DocumentNoteContaineranalysisV1beta1.fromMap,
      ),
      sbomReference: pulumi.decodeOptionalObjectInput(
        map['sbomReference'],
        SBOMReferenceNoteContaineranalysisV1beta1.fromMap,
      ),
      shortDescription: pulumi.decodeOptionalInput(
        map['shortDescription'],
        pulumi.decodeString,
      ),
      spdxFile: pulumi.decodeOptionalObjectInput(
        map['spdxFile'],
        FileNoteContaineranalysisV1beta1.fromMap,
      ),
      spdxPackage: pulumi.decodeOptionalObjectInput(
        map['spdxPackage'],
        PackageInfoNoteContaineranalysisV1beta1.fromMap,
      ),
      spdxRelationship: pulumi.decodeOptionalObjectInput(
        map['spdxRelationship'],
        RelationshipNoteContaineranalysisV1beta1.fromMap,
      ),
      vulnerability: pulumi.decodeOptionalObjectInput(
        map['vulnerability'],
        Vulnerability.fromMap,
      ),
      vulnerabilityAssessment: pulumi.decodeOptionalObjectInput(
        map['vulnerabilityAssessment'],
        VulnerabilityAssessmentNoteContaineranalysisV1beta1.fromMap,
      ),
    );
  }
}
