// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'attestation_authority_response.dart';
import 'basis_response.dart';
import 'build_type_response.dart';
import 'compliance_note_response_containeranalysis_v1alpha1.dart';
import 'deployable_response.dart';
import 'discovery_response.dart';
import 'document_note_response.dart';
import 'dsseattestation_note_response_containeranalysis_v1alpha1.dart';
import 'file_note_response.dart';
import 'package_info_note_response.dart';
import 'package_response.dart';
import 'related_url_response_containeranalysis_v1alpha1.dart';
import 'relationship_note_response.dart';
import 'sbomreference_note_response_containeranalysis_v1alpha1.dart';
import 'upgrade_note_response_containeranalysis_v1alpha1.dart';
import 'vulnerability_assessment_note_response_containeranalysis_v1alpha1.dart';
import 'vulnerability_type_response.dart';

/// Result data returned by getNote.
class const GetNoteContaineranalysisV1alpha1Result({
  /// A note describing an attestation role.
  final AttestationAuthorityResponse? attestationAuthority,

  /// A note describing a base image.
  final BasisResponse? baseImage,

  /// Build provenance type for a verifiable build.
  final BuildTypeResponse? buildType,

  /// A note describing a compliance check.
  final ComplianceNoteResponseContaineranalysisV1alpha1? compliance,

  /// The time this note was created. This field can be used as a filter in list requests.
  final String? createTime,

  /// A note describing something that can be deployed.
  final DeployableResponse? deployable,

  /// A note describing a provider/analysis type.
  final DiscoveryResponse? discovery,

  /// A note describing a dsse attestation note.
  final DSSEAttestationNoteResponseContaineranalysisV1alpha1? dsseAttestation,

  /// Time of expiration for this note, null if note does not expire.
  final String? expirationTime,

  /// This explicitly denotes which kind of note is specified. This field can be used as a filter in list requests.
  final String? kind,

  /// A detailed description of this `Note`.
  final String? longDescription,

  /// The name of the note in the form "projects/{provider_project_id}/notes/{NOTE_ID}"
  final String? name,

  /// A note describing a package hosted by various package managers.
  final PackageResponse? package,

  /// URLs associated with this note
  final List<RelatedUrlResponseContaineranalysisV1alpha1>? relatedUrl,

  /// A note describing a software bill of materials.
  final DocumentNoteResponse? sbom,

  /// A note describing a reference to an SBOM.
  final SBOMReferenceNoteResponseContaineranalysisV1alpha1? sbomReference,

  /// A one sentence description of this `Note`.
  final String? shortDescription,

  /// A note describing an SPDX File.
  final FileNoteResponse? spdxFile,

  /// A note describing an SPDX Package.
  final PackageInfoNoteResponse? spdxPackage,

  /// A note describing a relationship between SPDX elements.
  final RelationshipNoteResponse? spdxRelationship,

  /// The time this note was last updated. This field can be used as a filter in list requests.
  final String? updateTime,

  /// A note describing an upgrade.
  final UpgradeNoteResponseContaineranalysisV1alpha1? upgrade,

  /// A note describing a vulnerability assessment.
  final VulnerabilityAssessmentNoteResponseContaineranalysisV1alpha1?
  vulnerabilityAssessment,

  /// A package vulnerability type of note.
  final VulnerabilityTypeResponse? vulnerabilityType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attestationAuthority': ?attestationAuthority?.toMap(),
      'baseImage': ?baseImage?.toMap(),
      'buildType': ?buildType?.toMap(),
      'compliance': ?compliance?.toMap(),
      'createTime': ?createTime,
      'deployable': ?deployable?.toMap(),
      'discovery': ?discovery?.toMap(),
      'dsseAttestation': ?dsseAttestation?.toMap(),
      'expirationTime': ?expirationTime,
      'kind': ?kind,
      'longDescription': ?longDescription,
      'name': ?name,
      'package': ?package?.toMap(),
      'relatedUrl': ?switch (relatedUrl) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            RelatedUrlResponseContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sbom': ?sbom?.toMap(),
      'sbomReference': ?sbomReference?.toMap(),
      'shortDescription': ?shortDescription,
      'spdxFile': ?spdxFile?.toMap(),
      'spdxPackage': ?spdxPackage?.toMap(),
      'spdxRelationship': ?spdxRelationship?.toMap(),
      'updateTime': ?updateTime,
      'upgrade': ?upgrade?.toMap(),
      'vulnerabilityAssessment': ?vulnerabilityAssessment?.toMap(),
      'vulnerabilityType': ?vulnerabilityType?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attestationAuthority: pulumi.decodeNullableObject(
        map['attestationAuthority'],
        AttestationAuthorityResponse.fromMap,
      ),
      baseImage: pulumi.decodeNullableObject(
        map['baseImage'],
        BasisResponse.fromMap,
      ),
      buildType: pulumi.decodeNullableObject(
        map['buildType'],
        BuildTypeResponse.fromMap,
      ),
      compliance: pulumi.decodeNullableObject(
        map['compliance'],
        ComplianceNoteResponseContaineranalysisV1alpha1.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deployable: pulumi.decodeNullableObject(
        map['deployable'],
        DeployableResponse.fromMap,
      ),
      discovery: pulumi.decodeNullableObject(
        map['discovery'],
        DiscoveryResponse.fromMap,
      ),
      dsseAttestation: pulumi.decodeNullableObject(
        map['dsseAttestation'],
        DSSEAttestationNoteResponseContaineranalysisV1alpha1.fromMap,
      ),
      expirationTime: pulumi.decodeOptional(
        map['expirationTime'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      longDescription: pulumi.decodeOptional(
        map['longDescription'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      package: pulumi.decodeNullableObject(
        map['package'],
        PackageResponse.fromMap,
      ),
      relatedUrl: pulumi.decodeOptional(
        map['relatedUrl'],
        (value) => pulumi.decodeObjectList(
          value,
          RelatedUrlResponseContaineranalysisV1alpha1.fromMap,
        ),
      ),
      sbom: pulumi.decodeNullableObject(
        map['sbom'],
        DocumentNoteResponse.fromMap,
      ),
      sbomReference: pulumi.decodeNullableObject(
        map['sbomReference'],
        SBOMReferenceNoteResponseContaineranalysisV1alpha1.fromMap,
      ),
      shortDescription: pulumi.decodeOptional(
        map['shortDescription'],
        pulumi.decodeString,
      ),
      spdxFile: pulumi.decodeNullableObject(
        map['spdxFile'],
        FileNoteResponse.fromMap,
      ),
      spdxPackage: pulumi.decodeNullableObject(
        map['spdxPackage'],
        PackageInfoNoteResponse.fromMap,
      ),
      spdxRelationship: pulumi.decodeNullableObject(
        map['spdxRelationship'],
        RelationshipNoteResponse.fromMap,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      upgrade: pulumi.decodeNullableObject(
        map['upgrade'],
        UpgradeNoteResponseContaineranalysisV1alpha1.fromMap,
      ),
      vulnerabilityAssessment: pulumi.decodeNullableObject(
        map['vulnerabilityAssessment'],
        VulnerabilityAssessmentNoteResponseContaineranalysisV1alpha1.fromMap,
      ),
      vulnerabilityType: pulumi.decodeNullableObject(
        map['vulnerabilityType'],
        VulnerabilityTypeResponse.fromMap,
      ),
    );
  }
}
