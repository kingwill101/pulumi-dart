// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'attestation_response.dart';
import 'build_details_response.dart';
import 'compliance_occurrence_response_containeranalysis_v1alpha1.dart';
import 'deployment_response.dart';
import 'derived_response.dart';
import 'discovered_response.dart';
import 'document_occurrence_response.dart';
import 'dsseattestation_occurrence_response_containeranalysis_v1alpha1.dart';
import 'envelope_response_containeranalysis_v1alpha1.dart';
import 'file_occurrence_response.dart';
import 'installation_response.dart';
import 'package_info_occurrence_response.dart';
import 'relationship_occurrence_response.dart';
import 'resource_response.dart';
import 'sbomreference_occurrence_response_containeranalysis_v1alpha1.dart';
import 'upgrade_occurrence_response_containeranalysis_v1alpha1.dart';
import 'vulnerability_details_response.dart';

/// Result data returned by getOccurrence.
class const GetOccurrenceContaineranalysisV1alpha1Result({
  /// Describes an attestation of an artifact.
  final AttestationResponse? attestation,

  /// Build details for a verifiable build.
  final BuildDetailsResponse? buildDetails,

  /// Describes whether or not a resource passes compliance checks.
  final ComplianceOccurrenceResponseContaineranalysisV1alpha1? compliance,

  /// The time this `Occurrence` was created.
  final String? createTime,

  /// Describes the deployment of an artifact on a runtime.
  final DeploymentResponse? deployment,

  /// Describes how this resource derives from the basis in the associated note.
  final DerivedResponse? derivedImage,

  /// Describes the initial scan status for this resource.
  final DiscoveredResponse? discovered,

  /// This represents a DSSE attestation occurrence
  final DSSEAttestationOccurrenceResponseContaineranalysisV1alpha1?
  dsseAttestation,

  /// https://github.com/secure-systems-lab/dsse
  final EnvelopeResponseContaineranalysisV1alpha1? envelope,

  /// Describes the installation of a package on the linked resource.
  final InstallationResponse? installation,

  /// This explicitly denotes which of the `Occurrence` details are specified. This field can be used as a filter in list requests.
  final String? kind,

  /// The name of the `Occurrence` in the form "projects/{project_id}/occurrences/{OCCURRENCE_ID}"
  final String? name,

  /// An analysis note associated with this image, in the form "providers/{provider_id}/notes/{NOTE_ID}" This field can be used as a filter in list requests.
  final String? noteName,

  /// A description of actions that can be taken to remedy the `Note`
  final String? remediation,

  /// The resource for which the `Occurrence` applies.
  final ResourceResponse? resource,

  /// The unique URL of the image or the container for which the `Occurrence` applies. For example, https://gcr.io/project/image@sha256:foo This field can be used as a filter in list requests.
  final String? resourceUrl,

  /// Describes a specific software bill of materials document.
  final DocumentOccurrenceResponse? sbom,

  /// This represents an SBOM reference occurrence
  final SBOMReferenceOccurrenceResponseContaineranalysisV1alpha1? sbomReference,

  /// Describes a specific SPDX File.
  final FileOccurrenceResponse? spdxFile,

  /// Describes a specific SPDX Package.
  final PackageInfoOccurrenceResponse? spdxPackage,

  /// Describes a specific relationship between SPDX elements.
  final RelationshipOccurrenceResponse? spdxRelationship,

  /// The time this `Occurrence` was last updated.
  final String? updateTime,

  /// Describes an upgrade.
  final UpgradeOccurrenceResponseContaineranalysisV1alpha1? upgrade,

  /// Details of a security vulnerability note.
  final VulnerabilityDetailsResponse? vulnerabilityDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attestation': ?attestation?.toMap(),
      'buildDetails': ?buildDetails?.toMap(),
      'compliance': ?compliance?.toMap(),
      'createTime': ?createTime,
      'deployment': ?deployment?.toMap(),
      'derivedImage': ?derivedImage?.toMap(),
      'discovered': ?discovered?.toMap(),
      'dsseAttestation': ?dsseAttestation?.toMap(),
      'envelope': ?envelope?.toMap(),
      'installation': ?installation?.toMap(),
      'kind': ?kind,
      'name': ?name,
      'noteName': ?noteName,
      'remediation': ?remediation,
      'resource': ?resource?.toMap(),
      'resourceUrl': ?resourceUrl,
      'sbom': ?sbom?.toMap(),
      'sbomReference': ?sbomReference?.toMap(),
      'spdxFile': ?spdxFile?.toMap(),
      'spdxPackage': ?spdxPackage?.toMap(),
      'spdxRelationship': ?spdxRelationship?.toMap(),
      'updateTime': ?updateTime,
      'upgrade': ?upgrade?.toMap(),
      'vulnerabilityDetails': ?vulnerabilityDetails?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attestation: pulumi.decodeNullableObject(
        map['attestation'],
        AttestationResponse.fromMap,
      ),
      buildDetails: pulumi.decodeNullableObject(
        map['buildDetails'],
        BuildDetailsResponse.fromMap,
      ),
      compliance: pulumi.decodeNullableObject(
        map['compliance'],
        ComplianceOccurrenceResponseContaineranalysisV1alpha1.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deployment: pulumi.decodeNullableObject(
        map['deployment'],
        DeploymentResponse.fromMap,
      ),
      derivedImage: pulumi.decodeNullableObject(
        map['derivedImage'],
        DerivedResponse.fromMap,
      ),
      discovered: pulumi.decodeNullableObject(
        map['discovered'],
        DiscoveredResponse.fromMap,
      ),
      dsseAttestation: pulumi.decodeNullableObject(
        map['dsseAttestation'],
        DSSEAttestationOccurrenceResponseContaineranalysisV1alpha1.fromMap,
      ),
      envelope: pulumi.decodeNullableObject(
        map['envelope'],
        EnvelopeResponseContaineranalysisV1alpha1.fromMap,
      ),
      installation: pulumi.decodeNullableObject(
        map['installation'],
        InstallationResponse.fromMap,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      noteName: pulumi.decodeOptional(map['noteName'], pulumi.decodeString),
      remediation: pulumi.decodeOptional(
        map['remediation'],
        pulumi.decodeString,
      ),
      resource: pulumi.decodeNullableObject(
        map['resource'],
        ResourceResponse.fromMap,
      ),
      resourceUrl: pulumi.decodeOptional(
        map['resourceUrl'],
        pulumi.decodeString,
      ),
      sbom: pulumi.decodeNullableObject(
        map['sbom'],
        DocumentOccurrenceResponse.fromMap,
      ),
      sbomReference: pulumi.decodeNullableObject(
        map['sbomReference'],
        SBOMReferenceOccurrenceResponseContaineranalysisV1alpha1.fromMap,
      ),
      spdxFile: pulumi.decodeNullableObject(
        map['spdxFile'],
        FileOccurrenceResponse.fromMap,
      ),
      spdxPackage: pulumi.decodeNullableObject(
        map['spdxPackage'],
        PackageInfoOccurrenceResponse.fromMap,
      ),
      spdxRelationship: pulumi.decodeNullableObject(
        map['spdxRelationship'],
        RelationshipOccurrenceResponse.fromMap,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      upgrade: pulumi.decodeNullableObject(
        map['upgrade'],
        UpgradeOccurrenceResponseContaineranalysisV1alpha1.fromMap,
      ),
      vulnerabilityDetails: pulumi.decodeNullableObject(
        map['vulnerabilityDetails'],
        VulnerabilityDetailsResponse.fromMap,
      ),
    );
  }
}
