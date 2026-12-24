// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'attestation_occurrence.dart';
import 'build_occurrence.dart';
import 'compliance_occurrence.dart';
import 'deployment_occurrence.dart';
import 'discovery_occurrence.dart';
import 'dsseattestation_occurrence.dart';
import 'envelope.dart';
import 'image_occurrence.dart';
import 'package_occurrence.dart';
import 'sbomreference_occurrence.dart';
import 'upgrade_occurrence.dart';
import 'vulnerability_occurrence.dart';

/// {@template pulumi_containeranalysis_v1_occurrence_args_doc}
/// The set of arguments for Occurrence.
/// {@endtemplate}
/// {@macro pulumi_containeranalysis_v1_occurrence_args_doc}
class const OccurrenceArgs({
  /// Describes an attestation of an artifact.
  final pulumi.Input<AttestationOccurrence?>? attestation,

  /// Describes a verifiable build.
  final pulumi.Input<BuildOccurrence?>? build,

  /// Describes a compliance violation on a linked resource.
  final pulumi.Input<ComplianceOccurrence?>? compliance,

  /// Describes the deployment of an artifact on a runtime.
  final pulumi.Input<DeploymentOccurrence?>? deployment,

  /// Describes when a resource was discovered.
  final pulumi.Input<DiscoveryOccurrence?>? discovery,

  /// Describes an attestation of an artifact using dsse.
  final pulumi.Input<DSSEAttestationOccurrence?>? dsseAttestation,

  /// https://github.com/secure-systems-lab/dsse
  final pulumi.Input<Envelope?>? envelope,

  /// Describes how this resource derives from the basis in the associated note.
  final pulumi.Input<ImageOccurrence?>? image,

  /// Immutable. The analysis note associated with this occurrence, in the form of `projects/[PROVIDER_ID]/notes/[NOTE_ID]`. This field can be used as a filter in list requests.
  required final pulumi.Input<String> noteName,

  /// Describes the installation of a package on the linked resource.
  final pulumi.Input<PackageOccurrence?>? package,
  final pulumi.Input<String?>? project,

  /// A description of actions that can be taken to remedy the note.
  final pulumi.Input<String?>? remediation,

  /// Immutable. A URI that represents the resource for which the occurrence applies. For example, `https://gcr.io/project/image@sha256:123abc` for a Docker image.
  required final pulumi.Input<String> resourceUri,

  /// Describes a specific SBOM reference occurrences.
  final pulumi.Input<SBOMReferenceOccurrence?>? sbomReference,

  /// Describes an available package upgrade on the linked resource.
  final pulumi.Input<UpgradeOccurrence?>? upgrade,

  /// Describes a security vulnerability.
  final pulumi.Input<VulnerabilityOccurrence?>? vulnerability,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attestation':
          ?pulumi.Input.mapOptionalInputValue<
            AttestationOccurrence,
            Map<String, dynamic>
          >(attestation, (value) => value.toMap()),
      'build':
          ?pulumi.Input.mapOptionalInputValue<
            BuildOccurrence,
            Map<String, dynamic>
          >(build, (value) => value.toMap()),
      'compliance':
          ?pulumi.Input.mapOptionalInputValue<
            ComplianceOccurrence,
            Map<String, dynamic>
          >(compliance, (value) => value.toMap()),
      'deployment':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentOccurrence,
            Map<String, dynamic>
          >(deployment, (value) => value.toMap()),
      'discovery':
          ?pulumi.Input.mapOptionalInputValue<
            DiscoveryOccurrence,
            Map<String, dynamic>
          >(discovery, (value) => value.toMap()),
      'dsseAttestation':
          ?pulumi.Input.mapOptionalInputValue<
            DSSEAttestationOccurrence,
            Map<String, dynamic>
          >(dsseAttestation, (value) => value.toMap()),
      'envelope':
          ?pulumi.Input.mapOptionalInputValue<Envelope, Map<String, dynamic>>(
            envelope,
            (value) => value.toMap(),
          ),
      'image':
          ?pulumi.Input.mapOptionalInputValue<
            ImageOccurrence,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'noteName': noteName,
      'package':
          ?pulumi.Input.mapOptionalInputValue<
            PackageOccurrence,
            Map<String, dynamic>
          >(package, (value) => value.toMap()),
      'project': ?project,
      'remediation': ?remediation,
      'resourceUri': resourceUri,
      'sbomReference':
          ?pulumi.Input.mapOptionalInputValue<
            SBOMReferenceOccurrence,
            Map<String, dynamic>
          >(sbomReference, (value) => value.toMap()),
      'upgrade':
          ?pulumi.Input.mapOptionalInputValue<
            UpgradeOccurrence,
            Map<String, dynamic>
          >(upgrade, (value) => value.toMap()),
      'vulnerability':
          ?pulumi.Input.mapOptionalInputValue<
            VulnerabilityOccurrence,
            Map<String, dynamic>
          >(vulnerability, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attestation: pulumi.decodeOptionalObjectInput(
        map['attestation'],
        AttestationOccurrence.fromMap,
      ),
      build: pulumi.decodeOptionalObjectInput(
        map['build'],
        BuildOccurrence.fromMap,
      ),
      compliance: pulumi.decodeOptionalObjectInput(
        map['compliance'],
        ComplianceOccurrence.fromMap,
      ),
      deployment: pulumi.decodeOptionalObjectInput(
        map['deployment'],
        DeploymentOccurrence.fromMap,
      ),
      discovery: pulumi.decodeOptionalObjectInput(
        map['discovery'],
        DiscoveryOccurrence.fromMap,
      ),
      dsseAttestation: pulumi.decodeOptionalObjectInput(
        map['dsseAttestation'],
        DSSEAttestationOccurrence.fromMap,
      ),
      envelope: pulumi.decodeOptionalObjectInput(
        map['envelope'],
        Envelope.fromMap,
      ),
      image: pulumi.decodeOptionalObjectInput(
        map['image'],
        ImageOccurrence.fromMap,
      ),
      noteName: pulumi.decodeInput(map['noteName'], pulumi.decodeString),
      package: pulumi.decodeOptionalObjectInput(
        map['package'],
        PackageOccurrence.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      remediation: pulumi.decodeOptionalInput(
        map['remediation'],
        pulumi.decodeString,
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
      sbomReference: pulumi.decodeOptionalObjectInput(
        map['sbomReference'],
        SBOMReferenceOccurrence.fromMap,
      ),
      upgrade: pulumi.decodeOptionalObjectInput(
        map['upgrade'],
        UpgradeOccurrence.fromMap,
      ),
      vulnerability: pulumi.decodeOptionalObjectInput(
        map['vulnerability'],
        VulnerabilityOccurrence.fromMap,
      ),
    );
  }
}
