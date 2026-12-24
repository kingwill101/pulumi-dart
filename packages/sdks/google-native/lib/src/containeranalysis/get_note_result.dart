// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'attestation_note_response.dart';
import 'build_note_response.dart';
import 'compliance_note_response.dart';
import 'deployment_note_response.dart';
import 'discovery_note_response.dart';
import 'dsseattestation_note_response.dart';
import 'image_note_response.dart';
import 'package_note_response.dart';
import 'related_url_response.dart';
import 'sbomreference_note_response.dart';
import 'upgrade_note_response.dart';
import 'vulnerability_assessment_note_response.dart';
import 'vulnerability_note_response.dart';

/// Result data returned by getNote.
class const GetNoteResult({
  /// A note describing an attestation role.
  final AttestationNoteResponse? attestation,

  /// A note describing build provenance for a verifiable build.
  final BuildNoteResponse? build,

  /// A note describing a compliance check.
  final ComplianceNoteResponse? compliance,

  /// The time this note was created. This field can be used as a filter in list requests.
  final String? createTime,

  /// A note describing something that can be deployed.
  final DeploymentNoteResponse? deployment,

  /// A note describing the initial analysis of a resource.
  final DiscoveryNoteResponse? discovery,

  /// A note describing a dsse attestation note.
  final DSSEAttestationNoteResponse? dsseAttestation,

  /// Time of expiration for this note. Empty if note does not expire.
  final String? expirationTime,

  /// A note describing a base image.
  final ImageNoteResponse? image,

  /// The type of analysis. This field can be used as a filter in list requests.
  final String? kind,

  /// A detailed description of this note.
  final String? longDescription,

  /// The name of the note in the form of `projects/[PROVIDER_ID]/notes/[NOTE_ID]`.
  final String? name,

  /// A note describing a package hosted by various package managers.
  final PackageNoteResponse? package,

  /// Other notes related to this note.
  final List<String>? relatedNoteNames,

  /// URLs associated with this note.
  final List<RelatedUrlResponse>? relatedUrl,

  /// A note describing an SBOM reference.
  final SBOMReferenceNoteResponse? sbomReference,

  /// A one sentence description of this note.
  final String? shortDescription,

  /// The time this note was last updated. This field can be used as a filter in list requests.
  final String? updateTime,

  /// A note describing available package upgrades.
  final UpgradeNoteResponse? upgrade,

  /// A note describing a package vulnerability.
  final VulnerabilityNoteResponse? vulnerability,

  /// A note describing a vulnerability assessment.
  final VulnerabilityAssessmentNoteResponse? vulnerabilityAssessment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attestation': ?attestation?.toMap(),
      'build': ?build?.toMap(),
      'compliance': ?compliance?.toMap(),
      'createTime': ?createTime,
      'deployment': ?deployment?.toMap(),
      'discovery': ?discovery?.toMap(),
      'dsseAttestation': ?dsseAttestation?.toMap(),
      'expirationTime': ?expirationTime,
      'image': ?image?.toMap(),
      'kind': ?kind,
      'longDescription': ?longDescription,
      'name': ?name,
      'package': ?package?.toMap(),
      'relatedNoteNames': ?relatedNoteNames,
      'relatedUrl': ?switch (relatedUrl) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<RelatedUrlResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'sbomReference': ?sbomReference?.toMap(),
      'shortDescription': ?shortDescription,
      'updateTime': ?updateTime,
      'upgrade': ?upgrade?.toMap(),
      'vulnerability': ?vulnerability?.toMap(),
      'vulnerabilityAssessment': ?vulnerabilityAssessment?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attestation: pulumi.decodeNullableObject(
        map['attestation'],
        AttestationNoteResponse.fromMap,
      ),
      build: pulumi.decodeNullableObject(
        map['build'],
        BuildNoteResponse.fromMap,
      ),
      compliance: pulumi.decodeNullableObject(
        map['compliance'],
        ComplianceNoteResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deployment: pulumi.decodeNullableObject(
        map['deployment'],
        DeploymentNoteResponse.fromMap,
      ),
      discovery: pulumi.decodeNullableObject(
        map['discovery'],
        DiscoveryNoteResponse.fromMap,
      ),
      dsseAttestation: pulumi.decodeNullableObject(
        map['dsseAttestation'],
        DSSEAttestationNoteResponse.fromMap,
      ),
      expirationTime: pulumi.decodeOptional(
        map['expirationTime'],
        pulumi.decodeString,
      ),
      image: pulumi.decodeNullableObject(
        map['image'],
        ImageNoteResponse.fromMap,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      longDescription: pulumi.decodeOptional(
        map['longDescription'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      package: pulumi.decodeNullableObject(
        map['package'],
        PackageNoteResponse.fromMap,
      ),
      relatedNoteNames: pulumi.decodeOptional(
        map['relatedNoteNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      relatedUrl: pulumi.decodeOptional(
        map['relatedUrl'],
        (value) => pulumi.decodeObjectList(value, RelatedUrlResponse.fromMap),
      ),
      sbomReference: pulumi.decodeNullableObject(
        map['sbomReference'],
        SBOMReferenceNoteResponse.fromMap,
      ),
      shortDescription: pulumi.decodeOptional(
        map['shortDescription'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      upgrade: pulumi.decodeNullableObject(
        map['upgrade'],
        UpgradeNoteResponse.fromMap,
      ),
      vulnerability: pulumi.decodeNullableObject(
        map['vulnerability'],
        VulnerabilityNoteResponse.fromMap,
      ),
      vulnerabilityAssessment: pulumi.decodeNullableObject(
        map['vulnerabilityAssessment'],
        VulnerabilityAssessmentNoteResponse.fromMap,
      ),
    );
  }
}
