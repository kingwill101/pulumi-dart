// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_authority_config_response.dart';

/// Result data returned by getCertificateIssuanceConfig.
class const GetCertificateIssuanceConfigResult({
  /// The CA that issues the workload certificate. It includes the CA address, type, authentication to CA service, etc.
  final CertificateAuthorityConfigResponse? certificateAuthorityConfig,

  /// The creation timestamp of a CertificateIssuanceConfig.
  final String? createTime,

  /// One or more paragraphs of text description of a CertificateIssuanceConfig.
  final String? description,

  /// The key algorithm to use when generating the private key.
  final String? keyAlgorithm,

  /// Set of labels associated with a CertificateIssuanceConfig.
  final Map<String, String>? labels,

  /// Workload certificate lifetime requested.
  final String? lifetime,

  /// A user-defined name of the certificate issuance config. CertificateIssuanceConfig names must be unique globally and match pattern `projects/*/locations/*/certificateIssuanceConfigs/*`.
  final String? name,

  /// Specifies the percentage of elapsed time of the certificate lifetime to wait before renewing the certificate. Must be a number between 1-99, inclusive.
  final int? rotationWindowPercentage,

  /// The last update timestamp of a CertificateIssuanceConfig.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateAuthorityConfig': ?certificateAuthorityConfig?.toMap(),
      'createTime': ?createTime,
      'description': ?description,
      'keyAlgorithm': ?keyAlgorithm,
      'labels': ?labels,
      'lifetime': ?lifetime,
      'name': ?name,
      'rotationWindowPercentage': ?rotationWindowPercentage,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateAuthorityConfig: pulumi.decodeNullableObject(
        map['certificateAuthorityConfig'],
        CertificateAuthorityConfigResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      keyAlgorithm: pulumi.decodeOptional(
        map['keyAlgorithm'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      lifetime: pulumi.decodeOptional(map['lifetime'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      rotationWindowPercentage: pulumi.decodeOptional(
        map['rotationWindowPercentage'],
        pulumi.decodeInt,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
