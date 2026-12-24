// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_authority_config.dart';
import 'certificate_issuance_config_key_algorithm.dart';

/// {@template pulumi_certificatemanager_v1_certificate_issuance_config_args_doc}
/// The set of arguments for CertificateIssuanceConfig.
/// {@endtemplate}
/// {@macro pulumi_certificatemanager_v1_certificate_issuance_config_args_doc}
class const CertificateIssuanceConfigArgs({
  /// The CA that issues the workload certificate. It includes the CA address, type, authentication to CA service, etc.
  required final pulumi.Input<CertificateAuthorityConfig>
  certificateAuthorityConfig,

  /// Required. A user-provided name of the certificate config.
  required final pulumi.Input<String> certificateIssuanceConfigId,

  /// One or more paragraphs of text description of a CertificateIssuanceConfig.
  final pulumi.Input<String?>? description,

  /// The key algorithm to use when generating the private key.
  required final pulumi.Input<CertificateIssuanceConfigKeyAlgorithm>
  keyAlgorithm,

  /// Set of labels associated with a CertificateIssuanceConfig.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Workload certificate lifetime requested.
  required final pulumi.Input<String> lifetime,
  final pulumi.Input<String?>? location,

  /// A user-defined name of the certificate issuance config. CertificateIssuanceConfig names must be unique globally and match pattern `projects/*/locations/*/certificateIssuanceConfigs/*`.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Specifies the percentage of elapsed time of the certificate lifetime to wait before renewing the certificate. Must be a number between 1-99, inclusive.
  required final pulumi.Input<int> rotationWindowPercentage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateAuthorityConfig':
          pulumi.Input.mapInputValue<
            CertificateAuthorityConfig,
            Map<String, dynamic>
          >(certificateAuthorityConfig, (value) => value.toMap()),
      'certificateIssuanceConfigId': certificateIssuanceConfigId,
      'description': ?description,
      'keyAlgorithm':
          pulumi.Input.mapInputValue<
            CertificateIssuanceConfigKeyAlgorithm,
            String
          >(keyAlgorithm, (value) => value.wireValue),
      'labels': ?labels,
      'lifetime': lifetime,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'rotationWindowPercentage': rotationWindowPercentage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateAuthorityConfig: pulumi.decodeObjectInput(
        map['certificateAuthorityConfig'],
        CertificateAuthorityConfig.fromMap,
      ),
      certificateIssuanceConfigId: pulumi.decodeInput(
        map['certificateIssuanceConfigId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      keyAlgorithm: pulumi.decodeEnumInput(
        map['keyAlgorithm'],
        CertificateIssuanceConfigKeyAlgorithm.fromValue,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      lifetime: pulumi.decodeInput(map['lifetime'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      rotationWindowPercentage: pulumi.decodeInput(
        map['rotationWindowPercentage'],
        pulumi.decodeInt,
      ),
    );
  }
}
