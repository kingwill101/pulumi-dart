// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_extension_constraints_response.dart';
import 'certificate_identity_constraints_response.dart';
import 'x509_parameters_response.dart';

/// Result data returned by getCertificateTemplate.
class const GetCertificateTemplateResult({
  /// The time at which this CertificateTemplate was created.
  final String? createTime,

  /// Optional. A human-readable description of scenarios this template is intended for.
  final String? description,

  /// Optional. Describes constraints on identities that may be appear in Certificates issued using this template. If this is omitted, then this template will not add restrictions on a certificate's identity.
  final CertificateIdentityConstraintsResponse? identityConstraints,

  /// Optional. Labels with user-defined metadata.
  final Map<String, String>? labels,

  /// Optional. The maximum lifetime allowed for issued Certificates that use this template. If the issuing CaPool's IssuancePolicy specifies a maximum_lifetime the minimum of the two durations will be the maximum lifetime for issued Certificates. Note that if the issuing CertificateAuthority expires before a Certificate's requested maximum_lifetime, the effective lifetime will be explicitly truncated to match it.
  final String? maximumLifetime,

  /// The resource name for this CertificateTemplate in the format `projects/*/locations/*/certificateTemplates/*`.
  final String? name,

  /// Optional. Describes the set of X.509 extensions that may appear in a Certificate issued using this CertificateTemplate. If a certificate request sets extensions that don't appear in the passthrough_extensions, those extensions will be dropped. If the issuing CaPool's IssuancePolicy defines baseline_values that don't appear here, the certificate issuance request will fail. If this is omitted, then this template will not add restrictions on a certificate's X.509 extensions. These constraints do not apply to X.509 extensions set in this CertificateTemplate's predefined_values.
  final CertificateExtensionConstraintsResponse? passthroughExtensions,

  /// Optional. A set of X.509 values that will be applied to all issued certificates that use this template. If the certificate request includes conflicting values for the same properties, they will be overwritten by the values defined here. If the issuing CaPool's IssuancePolicy defines conflicting baseline_values for the same properties, the certificate issuance request will fail.
  final X509ParametersResponse? predefinedValues,

  /// The time at which this CertificateTemplate was updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'identityConstraints': ?identityConstraints?.toMap(),
      'labels': ?labels,
      'maximumLifetime': ?maximumLifetime,
      'name': ?name,
      'passthroughExtensions': ?passthroughExtensions?.toMap(),
      'predefinedValues': ?predefinedValues?.toMap(),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      identityConstraints: pulumi.decodeNullableObject(
        map['identityConstraints'],
        CertificateIdentityConstraintsResponse.fromMap,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      maximumLifetime: pulumi.decodeOptional(
        map['maximumLifetime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      passthroughExtensions: pulumi.decodeNullableObject(
        map['passthroughExtensions'],
        CertificateExtensionConstraintsResponse.fromMap,
      ),
      predefinedValues: pulumi.decodeNullableObject(
        map['predefinedValues'],
        X509ParametersResponse.fromMap,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
