// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'attestation_occurrence_response.dart';
import 'build_occurrence_response.dart';
import 'compliance_occurrence_response.dart';
import 'deployment_occurrence_response.dart';
import 'discovery_occurrence_response.dart';
import 'dsseattestation_occurrence_response.dart';
import 'envelope_response.dart';
import 'image_occurrence_response.dart';
import 'package_occurrence_response.dart';
import 'sbomreference_occurrence_response.dart';
import 'upgrade_occurrence_response.dart';
import 'vulnerability_occurrence_response.dart';

/// Result data returned by getOccurrence.
class const GetOccurrenceResult({
  /// Describes an attestation of an artifact.
  final AttestationOccurrenceResponse? attestation,

  /// Describes a verifiable build.
  final BuildOccurrenceResponse? build,

  /// Describes a compliance violation on a linked resource.
  final ComplianceOccurrenceResponse? compliance,

  /// The time this occurrence was created.
  final String? createTime,

  /// Describes the deployment of an artifact on a runtime.
  final DeploymentOccurrenceResponse? deployment,

  /// Describes when a resource was discovered.
  final DiscoveryOccurrenceResponse? discovery,

  /// Describes an attestation of an artifact using dsse.
  final DSSEAttestationOccurrenceResponse? dsseAttestation,

  /// https://github.com/secure-systems-lab/dsse
  final EnvelopeResponse? envelope,

  /// Describes how this resource derives from the basis in the associated note.
  final ImageOccurrenceResponse? image,

  /// This explicitly denotes which of the occurrence details are specified. This field can be used as a filter in list requests.
  final String? kind,

  /// The name of the occurrence in the form of `projects/[PROJECT_ID]/occurrences/[OCCURRENCE_ID]`.
  final String? name,

  /// Immutable. The analysis note associated with this occurrence, in the form of `projects/[PROVIDER_ID]/notes/[NOTE_ID]`. This field can be used as a filter in list requests.
  final String? noteName,

  /// Describes the installation of a package on the linked resource.
  final PackageOccurrenceResponse? package,

  /// A description of actions that can be taken to remedy the note.
  final String? remediation,

  /// Immutable. A URI that represents the resource for which the occurrence applies. For example, `https://gcr.io/project/image@sha256:123abc` for a Docker image.
  final String? resourceUri,

  /// Describes a specific SBOM reference occurrences.
  final SBOMReferenceOccurrenceResponse? sbomReference,

  /// The time this occurrence was last updated.
  final String? updateTime,

  /// Describes an available package upgrade on the linked resource.
  final UpgradeOccurrenceResponse? upgrade,

  /// Describes a security vulnerability.
  final VulnerabilityOccurrenceResponse? vulnerability,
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
      'envelope': ?envelope?.toMap(),
      'image': ?image?.toMap(),
      'kind': ?kind,
      'name': ?name,
      'noteName': ?noteName,
      'package': ?package?.toMap(),
      'remediation': ?remediation,
      'resourceUri': ?resourceUri,
      'sbomReference': ?sbomReference?.toMap(),
      'updateTime': ?updateTime,
      'upgrade': ?upgrade?.toMap(),
      'vulnerability': ?vulnerability?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attestation: pulumi.decodeNullableObject(
        map['attestation'],
        AttestationOccurrenceResponse.fromMap,
      ),
      build: pulumi.decodeNullableObject(
        map['build'],
        BuildOccurrenceResponse.fromMap,
      ),
      compliance: pulumi.decodeNullableObject(
        map['compliance'],
        ComplianceOccurrenceResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deployment: pulumi.decodeNullableObject(
        map['deployment'],
        DeploymentOccurrenceResponse.fromMap,
      ),
      discovery: pulumi.decodeNullableObject(
        map['discovery'],
        DiscoveryOccurrenceResponse.fromMap,
      ),
      dsseAttestation: pulumi.decodeNullableObject(
        map['dsseAttestation'],
        DSSEAttestationOccurrenceResponse.fromMap,
      ),
      envelope: pulumi.decodeNullableObject(
        map['envelope'],
        EnvelopeResponse.fromMap,
      ),
      image: pulumi.decodeNullableObject(
        map['image'],
        ImageOccurrenceResponse.fromMap,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      noteName: pulumi.decodeOptional(map['noteName'], pulumi.decodeString),
      package: pulumi.decodeNullableObject(
        map['package'],
        PackageOccurrenceResponse.fromMap,
      ),
      remediation: pulumi.decodeOptional(
        map['remediation'],
        pulumi.decodeString,
      ),
      resourceUri: pulumi.decodeOptional(
        map['resourceUri'],
        pulumi.decodeString,
      ),
      sbomReference: pulumi.decodeNullableObject(
        map['sbomReference'],
        SBOMReferenceOccurrenceResponse.fromMap,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      upgrade: pulumi.decodeNullableObject(
        map['upgrade'],
        UpgradeOccurrenceResponse.fromMap,
      ),
      vulnerability: pulumi.decodeNullableObject(
        map['vulnerability'],
        VulnerabilityOccurrenceResponse.fromMap,
      ),
    );
  }
}
