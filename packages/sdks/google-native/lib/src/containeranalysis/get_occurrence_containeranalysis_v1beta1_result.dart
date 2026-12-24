// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'details_response.dart';
import 'document_occurrence_response_containeranalysis_v1beta1.dart';
import 'envelope_response_containeranalysis_v1beta1.dart';
import 'file_occurrence_response_containeranalysis_v1beta1.dart';
import 'grafeas_v1beta1_build_details_response.dart';
import 'grafeas_v1beta1_deployment_details_response.dart';
import 'grafeas_v1beta1_discovery_details_response.dart';
import 'grafeas_v1beta1_image_details_response.dart';
import 'grafeas_v1beta1_intoto_details_response.dart';
import 'grafeas_v1beta1_package_details_response.dart';
import 'grafeas_v1beta1_vulnerability_details_response.dart';
import 'package_info_occurrence_response_containeranalysis_v1beta1.dart';
import 'relationship_occurrence_response_containeranalysis_v1beta1.dart';
import 'resource_response_containeranalysis_v1beta1.dart';
import 'sbomreference_occurrence_response_containeranalysis_v1beta1.dart';

/// Result data returned by getOccurrence.
class const GetOccurrenceContaineranalysisV1beta1Result({
  /// Describes an attestation of an artifact.
  final DetailsResponse? attestation,

  /// Describes a verifiable build.
  final GrafeasV1beta1BuildDetailsResponse? build,

  /// The time this occurrence was created.
  final String? createTime,

  /// Describes the deployment of an artifact on a runtime.
  final GrafeasV1beta1DeploymentDetailsResponse? deployment,

  /// Describes how this resource derives from the basis in the associated note.
  final GrafeasV1beta1ImageDetailsResponse? derivedImage,

  /// Describes when a resource was discovered.
  final GrafeasV1beta1DiscoveryDetailsResponse? discovered,

  /// https://github.com/secure-systems-lab/dsse
  final EnvelopeResponseContaineranalysisV1beta1? envelope,

  /// Describes the installation of a package on the linked resource.
  final GrafeasV1beta1PackageDetailsResponse? installation,

  /// Describes a specific in-toto link.
  final GrafeasV1beta1IntotoDetailsResponse? intoto,

  /// This explicitly denotes which of the occurrence details are specified. This field can be used as a filter in list requests.
  final String? kind,

  /// The name of the occurrence in the form of `projects/[PROJECT_ID]/occurrences/[OCCURRENCE_ID]`.
  final String? name,

  /// Immutable. The analysis note associated with this occurrence, in the form of `projects/[PROVIDER_ID]/notes/[NOTE_ID]`. This field can be used as a filter in list requests.
  final String? noteName,

  /// A description of actions that can be taken to remedy the note.
  final String? remediation,

  /// Immutable. The resource for which the occurrence applies.
  final ResourceResponseContaineranalysisV1beta1? resource,

  /// Describes a specific software bill of materials document.
  final DocumentOccurrenceResponseContaineranalysisV1beta1? sbom,

  /// Describes a specific SBOM reference occurrences.
  final SBOMReferenceOccurrenceResponseContaineranalysisV1beta1? sbomReference,

  /// Describes a specific SPDX File.
  final FileOccurrenceResponseContaineranalysisV1beta1? spdxFile,

  /// Describes a specific SPDX Package.
  final PackageInfoOccurrenceResponseContaineranalysisV1beta1? spdxPackage,

  /// Describes a specific SPDX Relationship.
  final RelationshipOccurrenceResponseContaineranalysisV1beta1?
  spdxRelationship,

  /// The time this occurrence was last updated.
  final String? updateTime,

  /// Describes a security vulnerability.
  final GrafeasV1beta1VulnerabilityDetailsResponse? vulnerability,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attestation': ?attestation?.toMap(),
      'build': ?build?.toMap(),
      'createTime': ?createTime,
      'deployment': ?deployment?.toMap(),
      'derivedImage': ?derivedImage?.toMap(),
      'discovered': ?discovered?.toMap(),
      'envelope': ?envelope?.toMap(),
      'installation': ?installation?.toMap(),
      'intoto': ?intoto?.toMap(),
      'kind': ?kind,
      'name': ?name,
      'noteName': ?noteName,
      'remediation': ?remediation,
      'resource': ?resource?.toMap(),
      'sbom': ?sbom?.toMap(),
      'sbomReference': ?sbomReference?.toMap(),
      'spdxFile': ?spdxFile?.toMap(),
      'spdxPackage': ?spdxPackage?.toMap(),
      'spdxRelationship': ?spdxRelationship?.toMap(),
      'updateTime': ?updateTime,
      'vulnerability': ?vulnerability?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attestation: pulumi.decodeNullableObject(
        map['attestation'],
        DetailsResponse.fromMap,
      ),
      build: pulumi.decodeNullableObject(
        map['build'],
        GrafeasV1beta1BuildDetailsResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deployment: pulumi.decodeNullableObject(
        map['deployment'],
        GrafeasV1beta1DeploymentDetailsResponse.fromMap,
      ),
      derivedImage: pulumi.decodeNullableObject(
        map['derivedImage'],
        GrafeasV1beta1ImageDetailsResponse.fromMap,
      ),
      discovered: pulumi.decodeNullableObject(
        map['discovered'],
        GrafeasV1beta1DiscoveryDetailsResponse.fromMap,
      ),
      envelope: pulumi.decodeNullableObject(
        map['envelope'],
        EnvelopeResponseContaineranalysisV1beta1.fromMap,
      ),
      installation: pulumi.decodeNullableObject(
        map['installation'],
        GrafeasV1beta1PackageDetailsResponse.fromMap,
      ),
      intoto: pulumi.decodeNullableObject(
        map['intoto'],
        GrafeasV1beta1IntotoDetailsResponse.fromMap,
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
        ResourceResponseContaineranalysisV1beta1.fromMap,
      ),
      sbom: pulumi.decodeNullableObject(
        map['sbom'],
        DocumentOccurrenceResponseContaineranalysisV1beta1.fromMap,
      ),
      sbomReference: pulumi.decodeNullableObject(
        map['sbomReference'],
        SBOMReferenceOccurrenceResponseContaineranalysisV1beta1.fromMap,
      ),
      spdxFile: pulumi.decodeNullableObject(
        map['spdxFile'],
        FileOccurrenceResponseContaineranalysisV1beta1.fromMap,
      ),
      spdxPackage: pulumi.decodeNullableObject(
        map['spdxPackage'],
        PackageInfoOccurrenceResponseContaineranalysisV1beta1.fromMap,
      ),
      spdxRelationship: pulumi.decodeNullableObject(
        map['spdxRelationship'],
        RelationshipOccurrenceResponseContaineranalysisV1beta1.fromMap,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      vulnerability: pulumi.decodeNullableObject(
        map['vulnerability'],
        GrafeasV1beta1VulnerabilityDetailsResponse.fromMap,
      ),
    );
  }
}
