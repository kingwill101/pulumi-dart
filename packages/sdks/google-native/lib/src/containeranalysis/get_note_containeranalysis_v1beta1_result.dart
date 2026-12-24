// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authority_response.dart';
import 'basis_response_containeranalysis_v1beta1.dart';
import 'build_response.dart';
import 'deployable_response_containeranalysis_v1beta1.dart';
import 'discovery_response_containeranalysis_v1beta1.dart';
import 'document_note_response_containeranalysis_v1beta1.dart';
import 'file_note_response_containeranalysis_v1beta1.dart';
import 'in_toto_response.dart';
import 'package_info_note_response_containeranalysis_v1beta1.dart';
import 'package_response_containeranalysis_v1beta1.dart';
import 'related_url_response_containeranalysis_v1beta1.dart';
import 'relationship_note_response_containeranalysis_v1beta1.dart';
import 'sbomreference_note_response_containeranalysis_v1beta1.dart';
import 'vulnerability_assessment_note_response_containeranalysis_v1beta1.dart';
import 'vulnerability_response.dart';

/// Result data returned by getNote.
class const GetNoteContaineranalysisV1beta1Result({
  /// A note describing an attestation role.
  final AuthorityResponse? attestationAuthority,

  /// A note describing a base image.
  final BasisResponseContaineranalysisV1beta1? baseImage,

  /// A note describing build provenance for a verifiable build.
  final BuildResponse? build,

  /// The time this note was created. This field can be used as a filter in list requests.
  final String? createTime,

  /// A note describing something that can be deployed.
  final DeployableResponseContaineranalysisV1beta1? deployable,

  /// A note describing the initial analysis of a resource.
  final DiscoveryResponseContaineranalysisV1beta1? discovery,

  /// Time of expiration for this note. Empty if note does not expire.
  final String? expirationTime,

  /// A note describing an in-toto link.
  final InTotoResponse? intoto,

  /// The type of analysis. This field can be used as a filter in list requests.
  final String? kind,

  /// A detailed description of this note.
  final String? longDescription,

  /// The name of the note in the form of `projects/[PROVIDER_ID]/notes/[NOTE_ID]`.
  final String? name,

  /// A note describing a package hosted by various package managers.
  final PackageResponseContaineranalysisV1beta1? package,

  /// Other notes related to this note.
  final List<String>? relatedNoteNames,

  /// URLs associated with this note.
  final List<RelatedUrlResponseContaineranalysisV1beta1>? relatedUrl,

  /// A note describing a software bill of materials.
  final DocumentNoteResponseContaineranalysisV1beta1? sbom,

  /// A note describing an SBOM reference.
  final SBOMReferenceNoteResponseContaineranalysisV1beta1? sbomReference,

  /// A one sentence description of this note.
  final String? shortDescription,

  /// A note describing an SPDX File.
  final FileNoteResponseContaineranalysisV1beta1? spdxFile,

  /// A note describing an SPDX Package.
  final PackageInfoNoteResponseContaineranalysisV1beta1? spdxPackage,

  /// A note describing an SPDX File.
  final RelationshipNoteResponseContaineranalysisV1beta1? spdxRelationship,

  /// The time this note was last updated. This field can be used as a filter in list requests.
  final String? updateTime,

  /// A note describing a package vulnerability.
  final VulnerabilityResponse? vulnerability,

  /// A note describing a vulnerability assessment.
  final VulnerabilityAssessmentNoteResponseContaineranalysisV1beta1?
  vulnerabilityAssessment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attestationAuthority': ?attestationAuthority?.toMap(),
      'baseImage': ?baseImage?.toMap(),
      'build': ?build?.toMap(),
      'createTime': ?createTime,
      'deployable': ?deployable?.toMap(),
      'discovery': ?discovery?.toMap(),
      'expirationTime': ?expirationTime,
      'intoto': ?intoto?.toMap(),
      'kind': ?kind,
      'longDescription': ?longDescription,
      'name': ?name,
      'package': ?package?.toMap(),
      'relatedNoteNames': ?relatedNoteNames,
      'relatedUrl': ?switch (relatedUrl) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            RelatedUrlResponseContaineranalysisV1beta1,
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
      'vulnerability': ?vulnerability?.toMap(),
      'vulnerabilityAssessment': ?vulnerabilityAssessment?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attestationAuthority: pulumi.decodeNullableObject(
        map['attestationAuthority'],
        AuthorityResponse.fromMap,
      ),
      baseImage: pulumi.decodeNullableObject(
        map['baseImage'],
        BasisResponseContaineranalysisV1beta1.fromMap,
      ),
      build: pulumi.decodeNullableObject(map['build'], BuildResponse.fromMap),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deployable: pulumi.decodeNullableObject(
        map['deployable'],
        DeployableResponseContaineranalysisV1beta1.fromMap,
      ),
      discovery: pulumi.decodeNullableObject(
        map['discovery'],
        DiscoveryResponseContaineranalysisV1beta1.fromMap,
      ),
      expirationTime: pulumi.decodeOptional(
        map['expirationTime'],
        pulumi.decodeString,
      ),
      intoto: pulumi.decodeNullableObject(
        map['intoto'],
        InTotoResponse.fromMap,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      longDescription: pulumi.decodeOptional(
        map['longDescription'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      package: pulumi.decodeNullableObject(
        map['package'],
        PackageResponseContaineranalysisV1beta1.fromMap,
      ),
      relatedNoteNames: pulumi.decodeOptional(
        map['relatedNoteNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      relatedUrl: pulumi.decodeOptional(
        map['relatedUrl'],
        (value) => pulumi.decodeObjectList(
          value,
          RelatedUrlResponseContaineranalysisV1beta1.fromMap,
        ),
      ),
      sbom: pulumi.decodeNullableObject(
        map['sbom'],
        DocumentNoteResponseContaineranalysisV1beta1.fromMap,
      ),
      sbomReference: pulumi.decodeNullableObject(
        map['sbomReference'],
        SBOMReferenceNoteResponseContaineranalysisV1beta1.fromMap,
      ),
      shortDescription: pulumi.decodeOptional(
        map['shortDescription'],
        pulumi.decodeString,
      ),
      spdxFile: pulumi.decodeNullableObject(
        map['spdxFile'],
        FileNoteResponseContaineranalysisV1beta1.fromMap,
      ),
      spdxPackage: pulumi.decodeNullableObject(
        map['spdxPackage'],
        PackageInfoNoteResponseContaineranalysisV1beta1.fromMap,
      ),
      spdxRelationship: pulumi.decodeNullableObject(
        map['spdxRelationship'],
        RelationshipNoteResponseContaineranalysisV1beta1.fromMap,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      vulnerability: pulumi.decodeNullableObject(
        map['vulnerability'],
        VulnerabilityResponse.fromMap,
      ),
      vulnerabilityAssessment: pulumi.decodeNullableObject(
        map['vulnerabilityAssessment'],
        VulnerabilityAssessmentNoteResponseContaineranalysisV1beta1.fromMap,
      ),
    );
  }
}
