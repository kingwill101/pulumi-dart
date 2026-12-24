// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'attestation.dart';
import 'build_details.dart';
import 'compliance_occurrence_containeranalysis_v1alpha1.dart';
import 'deployment_type.dart';
import 'derived.dart';
import 'discovered.dart';
import 'document_occurrence.dart';
import 'dsseattestation_occurrence_containeranalysis_v1alpha1.dart';
import 'envelope_containeranalysis_v1alpha1.dart';
import 'file_occurrence.dart';
import 'installation.dart';
import 'package_info_occurrence.dart';
import 'relationship_occurrence.dart';
import 'resource_type.dart';
import 'sbomreference_occurrence_containeranalysis_v1alpha1.dart';
import 'upgrade_occurrence_containeranalysis_v1alpha1.dart';
import 'vulnerability_details.dart';

/// {@template pulumi_containeranalysis_v1alpha1_occurrence_containeranalysis_v1alpha1_args_doc}
/// The set of arguments for Occurrence.
/// {@endtemplate}
/// {@macro pulumi_containeranalysis_v1alpha1_occurrence_containeranalysis_v1alpha1_args_doc}
class const OccurrenceContaineranalysisV1alpha1Args({
  /// Describes an attestation of an artifact.
  final pulumi.Input<Attestation?>? attestation,

  /// Build details for a verifiable build.
  final pulumi.Input<BuildDetails?>? buildDetails,

  /// Describes whether or not a resource passes compliance checks.
  final pulumi.Input<ComplianceOccurrenceContaineranalysisV1alpha1?>?
  compliance,

  /// Describes the deployment of an artifact on a runtime.
  final pulumi.Input<DeploymentType?>? deployment,

  /// Describes how this resource derives from the basis in the associated note.
  final pulumi.Input<Derived?>? derivedImage,

  /// Describes the initial scan status for this resource.
  final pulumi.Input<Discovered?>? discovered,

  /// This represents a DSSE attestation occurrence
  final pulumi.Input<DSSEAttestationOccurrenceContaineranalysisV1alpha1?>?
  dsseAttestation,

  /// https://github.com/secure-systems-lab/dsse
  final pulumi.Input<EnvelopeContaineranalysisV1alpha1?>? envelope,

  /// Describes the installation of a package on the linked resource.
  final pulumi.Input<Installation?>? installation,

  /// The name of the project. Should be of the form "projects/{project_id}". @Deprecated
  final pulumi.Input<String?>? name,

  /// An analysis note associated with this image, in the form "providers/{provider_id}/notes/{NOTE_ID}" This field can be used as a filter in list requests.
  final pulumi.Input<String?>? noteName,
  final pulumi.Input<String?>? project,

  /// A description of actions that can be taken to remedy the `Note`
  final pulumi.Input<String?>? remediation,

  /// The resource for which the `Occurrence` applies.
  final pulumi.Input<ResourceType?>? resource,

  /// The unique URL of the image or the container for which the `Occurrence` applies. For example, https://gcr.io/project/image@sha256:foo This field can be used as a filter in list requests.
  final pulumi.Input<String?>? resourceUrl,

  /// Describes a specific software bill of materials document.
  final pulumi.Input<DocumentOccurrence?>? sbom,

  /// This represents an SBOM reference occurrence
  final pulumi.Input<SBOMReferenceOccurrenceContaineranalysisV1alpha1?>?
  sbomReference,

  /// Describes a specific SPDX File.
  final pulumi.Input<FileOccurrence?>? spdxFile,

  /// Describes a specific SPDX Package.
  final pulumi.Input<PackageInfoOccurrence?>? spdxPackage,

  /// Describes a specific relationship between SPDX elements.
  final pulumi.Input<RelationshipOccurrence?>? spdxRelationship,

  /// Describes an upgrade.
  final pulumi.Input<UpgradeOccurrenceContaineranalysisV1alpha1?>? upgrade,

  /// Details of a security vulnerability note.
  final pulumi.Input<VulnerabilityDetails?>? vulnerabilityDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attestation':
          ?pulumi.Input.mapOptionalInputValue<
            Attestation,
            Map<String, dynamic>
          >(attestation, (value) => value.toMap()),
      'buildDetails':
          ?pulumi.Input.mapOptionalInputValue<
            BuildDetails,
            Map<String, dynamic>
          >(buildDetails, (value) => value.toMap()),
      'compliance':
          ?pulumi.Input.mapOptionalInputValue<
            ComplianceOccurrenceContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(compliance, (value) => value.toMap()),
      'deployment':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentType,
            Map<String, dynamic>
          >(deployment, (value) => value.toMap()),
      'derivedImage':
          ?pulumi.Input.mapOptionalInputValue<Derived, Map<String, dynamic>>(
            derivedImage,
            (value) => value.toMap(),
          ),
      'discovered':
          ?pulumi.Input.mapOptionalInputValue<Discovered, Map<String, dynamic>>(
            discovered,
            (value) => value.toMap(),
          ),
      'dsseAttestation':
          ?pulumi.Input.mapOptionalInputValue<
            DSSEAttestationOccurrenceContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(dsseAttestation, (value) => value.toMap()),
      'envelope':
          ?pulumi.Input.mapOptionalInputValue<
            EnvelopeContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(envelope, (value) => value.toMap()),
      'installation':
          ?pulumi.Input.mapOptionalInputValue<
            Installation,
            Map<String, dynamic>
          >(installation, (value) => value.toMap()),
      'name': ?name,
      'noteName': ?noteName,
      'project': ?project,
      'remediation': ?remediation,
      'resource':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceType,
            Map<String, dynamic>
          >(resource, (value) => value.toMap()),
      'resourceUrl': ?resourceUrl,
      'sbom':
          ?pulumi.Input.mapOptionalInputValue<
            DocumentOccurrence,
            Map<String, dynamic>
          >(sbom, (value) => value.toMap()),
      'sbomReference':
          ?pulumi.Input.mapOptionalInputValue<
            SBOMReferenceOccurrenceContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(sbomReference, (value) => value.toMap()),
      'spdxFile':
          ?pulumi.Input.mapOptionalInputValue<
            FileOccurrence,
            Map<String, dynamic>
          >(spdxFile, (value) => value.toMap()),
      'spdxPackage':
          ?pulumi.Input.mapOptionalInputValue<
            PackageInfoOccurrence,
            Map<String, dynamic>
          >(spdxPackage, (value) => value.toMap()),
      'spdxRelationship':
          ?pulumi.Input.mapOptionalInputValue<
            RelationshipOccurrence,
            Map<String, dynamic>
          >(spdxRelationship, (value) => value.toMap()),
      'upgrade':
          ?pulumi.Input.mapOptionalInputValue<
            UpgradeOccurrenceContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(upgrade, (value) => value.toMap()),
      'vulnerabilityDetails':
          ?pulumi.Input.mapOptionalInputValue<
            VulnerabilityDetails,
            Map<String, dynamic>
          >(vulnerabilityDetails, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attestation: pulumi.decodeOptionalObjectInput(
        map['attestation'],
        Attestation.fromMap,
      ),
      buildDetails: pulumi.decodeOptionalObjectInput(
        map['buildDetails'],
        BuildDetails.fromMap,
      ),
      compliance: pulumi.decodeOptionalObjectInput(
        map['compliance'],
        ComplianceOccurrenceContaineranalysisV1alpha1.fromMap,
      ),
      deployment: pulumi.decodeOptionalObjectInput(
        map['deployment'],
        DeploymentType.fromMap,
      ),
      derivedImage: pulumi.decodeOptionalObjectInput(
        map['derivedImage'],
        Derived.fromMap,
      ),
      discovered: pulumi.decodeOptionalObjectInput(
        map['discovered'],
        Discovered.fromMap,
      ),
      dsseAttestation: pulumi.decodeOptionalObjectInput(
        map['dsseAttestation'],
        DSSEAttestationOccurrenceContaineranalysisV1alpha1.fromMap,
      ),
      envelope: pulumi.decodeOptionalObjectInput(
        map['envelope'],
        EnvelopeContaineranalysisV1alpha1.fromMap,
      ),
      installation: pulumi.decodeOptionalObjectInput(
        map['installation'],
        Installation.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      noteName: pulumi.decodeOptionalInput(
        map['noteName'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      remediation: pulumi.decodeOptionalInput(
        map['remediation'],
        pulumi.decodeString,
      ),
      resource: pulumi.decodeOptionalObjectInput(
        map['resource'],
        ResourceType.fromMap,
      ),
      resourceUrl: pulumi.decodeOptionalInput(
        map['resourceUrl'],
        pulumi.decodeString,
      ),
      sbom: pulumi.decodeOptionalObjectInput(
        map['sbom'],
        DocumentOccurrence.fromMap,
      ),
      sbomReference: pulumi.decodeOptionalObjectInput(
        map['sbomReference'],
        SBOMReferenceOccurrenceContaineranalysisV1alpha1.fromMap,
      ),
      spdxFile: pulumi.decodeOptionalObjectInput(
        map['spdxFile'],
        FileOccurrence.fromMap,
      ),
      spdxPackage: pulumi.decodeOptionalObjectInput(
        map['spdxPackage'],
        PackageInfoOccurrence.fromMap,
      ),
      spdxRelationship: pulumi.decodeOptionalObjectInput(
        map['spdxRelationship'],
        RelationshipOccurrence.fromMap,
      ),
      upgrade: pulumi.decodeOptionalObjectInput(
        map['upgrade'],
        UpgradeOccurrenceContaineranalysisV1alpha1.fromMap,
      ),
      vulnerabilityDetails: pulumi.decodeOptionalObjectInput(
        map['vulnerabilityDetails'],
        VulnerabilityDetails.fromMap,
      ),
    );
  }
}
