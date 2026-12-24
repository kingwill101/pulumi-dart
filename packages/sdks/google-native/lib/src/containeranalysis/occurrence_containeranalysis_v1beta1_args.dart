// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'details.dart';
import 'document_occurrence_containeranalysis_v1beta1.dart';
import 'envelope_containeranalysis_v1beta1.dart';
import 'file_occurrence_containeranalysis_v1beta1.dart';
import 'grafeas_v1beta1_build_details.dart';
import 'grafeas_v1beta1_deployment_details.dart';
import 'grafeas_v1beta1_discovery_details.dart';
import 'grafeas_v1beta1_image_details.dart';
import 'grafeas_v1beta1_intoto_details.dart';
import 'grafeas_v1beta1_package_details.dart';
import 'grafeas_v1beta1_vulnerability_details.dart';
import 'package_info_occurrence_containeranalysis_v1beta1.dart';
import 'relationship_occurrence_containeranalysis_v1beta1.dart';
import 'resource_containeranalysis_v1beta1.dart';
import 'sbomreference_occurrence_containeranalysis_v1beta1.dart';

/// {@template pulumi_containeranalysis_v1beta1_occurrence_containeranalysis_v1beta1_args_doc}
/// The set of arguments for Occurrence.
/// {@endtemplate}
/// {@macro pulumi_containeranalysis_v1beta1_occurrence_containeranalysis_v1beta1_args_doc}
class const OccurrenceContaineranalysisV1beta1Args({
  /// Describes an attestation of an artifact.
  final pulumi.Input<Details?>? attestation,

  /// Describes a verifiable build.
  final pulumi.Input<GrafeasV1beta1BuildDetails?>? build,

  /// Describes the deployment of an artifact on a runtime.
  final pulumi.Input<GrafeasV1beta1DeploymentDetails?>? deployment,

  /// Describes how this resource derives from the basis in the associated note.
  final pulumi.Input<GrafeasV1beta1ImageDetails?>? derivedImage,

  /// Describes when a resource was discovered.
  final pulumi.Input<GrafeasV1beta1DiscoveryDetails?>? discovered,

  /// https://github.com/secure-systems-lab/dsse
  final pulumi.Input<EnvelopeContaineranalysisV1beta1?>? envelope,

  /// Describes the installation of a package on the linked resource.
  final pulumi.Input<GrafeasV1beta1PackageDetails?>? installation,

  /// Describes a specific in-toto link.
  final pulumi.Input<GrafeasV1beta1IntotoDetails?>? intoto,

  /// Immutable. The analysis note associated with this occurrence, in the form of `projects/[PROVIDER_ID]/notes/[NOTE_ID]`. This field can be used as a filter in list requests.
  required final pulumi.Input<String> noteName,
  final pulumi.Input<String?>? project,

  /// A description of actions that can be taken to remedy the note.
  final pulumi.Input<String?>? remediation,

  /// Immutable. The resource for which the occurrence applies.
  required final pulumi.Input<ResourceContaineranalysisV1beta1> resource,

  /// Describes a specific software bill of materials document.
  final pulumi.Input<DocumentOccurrenceContaineranalysisV1beta1?>? sbom,

  /// Describes a specific SBOM reference occurrences.
  final pulumi.Input<SBOMReferenceOccurrenceContaineranalysisV1beta1?>?
  sbomReference,

  /// Describes a specific SPDX File.
  final pulumi.Input<FileOccurrenceContaineranalysisV1beta1?>? spdxFile,

  /// Describes a specific SPDX Package.
  final pulumi.Input<PackageInfoOccurrenceContaineranalysisV1beta1?>?
  spdxPackage,

  /// Describes a specific SPDX Relationship.
  final pulumi.Input<RelationshipOccurrenceContaineranalysisV1beta1?>?
  spdxRelationship,

  /// Describes a security vulnerability.
  final pulumi.Input<GrafeasV1beta1VulnerabilityDetails?>? vulnerability,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attestation':
          ?pulumi.Input.mapOptionalInputValue<Details, Map<String, dynamic>>(
            attestation,
            (value) => value.toMap(),
          ),
      'build':
          ?pulumi.Input.mapOptionalInputValue<
            GrafeasV1beta1BuildDetails,
            Map<String, dynamic>
          >(build, (value) => value.toMap()),
      'deployment':
          ?pulumi.Input.mapOptionalInputValue<
            GrafeasV1beta1DeploymentDetails,
            Map<String, dynamic>
          >(deployment, (value) => value.toMap()),
      'derivedImage':
          ?pulumi.Input.mapOptionalInputValue<
            GrafeasV1beta1ImageDetails,
            Map<String, dynamic>
          >(derivedImage, (value) => value.toMap()),
      'discovered':
          ?pulumi.Input.mapOptionalInputValue<
            GrafeasV1beta1DiscoveryDetails,
            Map<String, dynamic>
          >(discovered, (value) => value.toMap()),
      'envelope':
          ?pulumi.Input.mapOptionalInputValue<
            EnvelopeContaineranalysisV1beta1,
            Map<String, dynamic>
          >(envelope, (value) => value.toMap()),
      'installation':
          ?pulumi.Input.mapOptionalInputValue<
            GrafeasV1beta1PackageDetails,
            Map<String, dynamic>
          >(installation, (value) => value.toMap()),
      'intoto':
          ?pulumi.Input.mapOptionalInputValue<
            GrafeasV1beta1IntotoDetails,
            Map<String, dynamic>
          >(intoto, (value) => value.toMap()),
      'noteName': noteName,
      'project': ?project,
      'remediation': ?remediation,
      'resource':
          pulumi.Input.mapInputValue<
            ResourceContaineranalysisV1beta1,
            Map<String, dynamic>
          >(resource, (value) => value.toMap()),
      'sbom':
          ?pulumi.Input.mapOptionalInputValue<
            DocumentOccurrenceContaineranalysisV1beta1,
            Map<String, dynamic>
          >(sbom, (value) => value.toMap()),
      'sbomReference':
          ?pulumi.Input.mapOptionalInputValue<
            SBOMReferenceOccurrenceContaineranalysisV1beta1,
            Map<String, dynamic>
          >(sbomReference, (value) => value.toMap()),
      'spdxFile':
          ?pulumi.Input.mapOptionalInputValue<
            FileOccurrenceContaineranalysisV1beta1,
            Map<String, dynamic>
          >(spdxFile, (value) => value.toMap()),
      'spdxPackage':
          ?pulumi.Input.mapOptionalInputValue<
            PackageInfoOccurrenceContaineranalysisV1beta1,
            Map<String, dynamic>
          >(spdxPackage, (value) => value.toMap()),
      'spdxRelationship':
          ?pulumi.Input.mapOptionalInputValue<
            RelationshipOccurrenceContaineranalysisV1beta1,
            Map<String, dynamic>
          >(spdxRelationship, (value) => value.toMap()),
      'vulnerability':
          ?pulumi.Input.mapOptionalInputValue<
            GrafeasV1beta1VulnerabilityDetails,
            Map<String, dynamic>
          >(vulnerability, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attestation: pulumi.decodeOptionalObjectInput(
        map['attestation'],
        Details.fromMap,
      ),
      build: pulumi.decodeOptionalObjectInput(
        map['build'],
        GrafeasV1beta1BuildDetails.fromMap,
      ),
      deployment: pulumi.decodeOptionalObjectInput(
        map['deployment'],
        GrafeasV1beta1DeploymentDetails.fromMap,
      ),
      derivedImage: pulumi.decodeOptionalObjectInput(
        map['derivedImage'],
        GrafeasV1beta1ImageDetails.fromMap,
      ),
      discovered: pulumi.decodeOptionalObjectInput(
        map['discovered'],
        GrafeasV1beta1DiscoveryDetails.fromMap,
      ),
      envelope: pulumi.decodeOptionalObjectInput(
        map['envelope'],
        EnvelopeContaineranalysisV1beta1.fromMap,
      ),
      installation: pulumi.decodeOptionalObjectInput(
        map['installation'],
        GrafeasV1beta1PackageDetails.fromMap,
      ),
      intoto: pulumi.decodeOptionalObjectInput(
        map['intoto'],
        GrafeasV1beta1IntotoDetails.fromMap,
      ),
      noteName: pulumi.decodeInput(map['noteName'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      remediation: pulumi.decodeOptionalInput(
        map['remediation'],
        pulumi.decodeString,
      ),
      resource: pulumi.decodeObjectInput(
        map['resource'],
        ResourceContaineranalysisV1beta1.fromMap,
      ),
      sbom: pulumi.decodeOptionalObjectInput(
        map['sbom'],
        DocumentOccurrenceContaineranalysisV1beta1.fromMap,
      ),
      sbomReference: pulumi.decodeOptionalObjectInput(
        map['sbomReference'],
        SBOMReferenceOccurrenceContaineranalysisV1beta1.fromMap,
      ),
      spdxFile: pulumi.decodeOptionalObjectInput(
        map['spdxFile'],
        FileOccurrenceContaineranalysisV1beta1.fromMap,
      ),
      spdxPackage: pulumi.decodeOptionalObjectInput(
        map['spdxPackage'],
        PackageInfoOccurrenceContaineranalysisV1beta1.fromMap,
      ),
      spdxRelationship: pulumi.decodeOptionalObjectInput(
        map['spdxRelationship'],
        RelationshipOccurrenceContaineranalysisV1beta1.fromMap,
      ),
      vulnerability: pulumi.decodeOptionalObjectInput(
        map['vulnerability'],
        GrafeasV1beta1VulnerabilityDetails.fromMap,
      ),
    );
  }
}
