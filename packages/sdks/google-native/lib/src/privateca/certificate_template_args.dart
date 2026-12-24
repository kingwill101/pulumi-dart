// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_extension_constraints.dart';
import 'certificate_identity_constraints.dart';
import 'x509_parameters.dart';

/// {@template pulumi_privateca_v1_certificate_template_args_doc}
/// The set of arguments for CertificateTemplate.
/// {@endtemplate}
/// {@macro pulumi_privateca_v1_certificate_template_args_doc}
class const CertificateTemplateArgs({
  /// Required. It must be unique within a location and match the regular expression `[a-zA-Z0-9_-]{1,63}`
  required final pulumi.Input<String> certificateTemplateId,

  /// Optional. A human-readable description of scenarios this template is intended for.
  final pulumi.Input<String?>? description,

  /// Optional. Describes constraints on identities that may be appear in Certificates issued using this template. If this is omitted, then this template will not add restrictions on a certificate's identity.
  final pulumi.Input<CertificateIdentityConstraints?>? identityConstraints,

  /// Optional. Labels with user-defined metadata.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// Optional. The maximum lifetime allowed for issued Certificates that use this template. If the issuing CaPool's IssuancePolicy specifies a maximum_lifetime the minimum of the two durations will be the maximum lifetime for issued Certificates. Note that if the issuing CertificateAuthority expires before a Certificate's requested maximum_lifetime, the effective lifetime will be explicitly truncated to match it.
  final pulumi.Input<String?>? maximumLifetime,

  /// Optional. Describes the set of X.509 extensions that may appear in a Certificate issued using this CertificateTemplate. If a certificate request sets extensions that don't appear in the passthrough_extensions, those extensions will be dropped. If the issuing CaPool's IssuancePolicy defines baseline_values that don't appear here, the certificate issuance request will fail. If this is omitted, then this template will not add restrictions on a certificate's X.509 extensions. These constraints do not apply to X.509 extensions set in this CertificateTemplate's predefined_values.
  final pulumi.Input<CertificateExtensionConstraints?>? passthroughExtensions,

  /// Optional. A set of X.509 values that will be applied to all issued certificates that use this template. If the certificate request includes conflicting values for the same properties, they will be overwritten by the values defined here. If the issuing CaPool's IssuancePolicy defines conflicting baseline_values for the same properties, the certificate issuance request will fail.
  final pulumi.Input<X509Parameters?>? predefinedValues,
  final pulumi.Input<String?>? project,

  /// Optional. An ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. The server will guarantee that for at least 60 minutes since the first request. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported (00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateTemplateId': certificateTemplateId,
      'description': ?description,
      'identityConstraints':
          ?pulumi.Input.mapOptionalInputValue<
            CertificateIdentityConstraints,
            Map<String, dynamic>
          >(identityConstraints, (value) => value.toMap()),
      'labels': ?labels,
      'location': ?location,
      'maximumLifetime': ?maximumLifetime,
      'passthroughExtensions':
          ?pulumi.Input.mapOptionalInputValue<
            CertificateExtensionConstraints,
            Map<String, dynamic>
          >(passthroughExtensions, (value) => value.toMap()),
      'predefinedValues':
          ?pulumi.Input.mapOptionalInputValue<
            X509Parameters,
            Map<String, dynamic>
          >(predefinedValues, (value) => value.toMap()),
      'project': ?project,
      'requestId': ?requestId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateTemplateId: pulumi.decodeInput(
        map['certificateTemplateId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      identityConstraints: pulumi.decodeOptionalObjectInput(
        map['identityConstraints'],
        CertificateIdentityConstraints.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maximumLifetime: pulumi.decodeOptionalInput(
        map['maximumLifetime'],
        pulumi.decodeString,
      ),
      passthroughExtensions: pulumi.decodeOptionalObjectInput(
        map['passthroughExtensions'],
        CertificateExtensionConstraints.fromMap,
      ),
      predefinedValues: pulumi.decodeOptionalObjectInput(
        map['predefinedValues'],
        X509Parameters.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
    );
  }
}
