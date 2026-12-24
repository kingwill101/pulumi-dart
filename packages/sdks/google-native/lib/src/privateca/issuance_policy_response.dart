// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'allowed_key_type_response.dart';
import 'certificate_extension_constraints_response.dart';
import 'certificate_identity_constraints_response.dart';
import 'issuance_modes_response.dart';
import 'x509_parameters_response.dart';

/// Defines controls over all certificate issuance within a CaPool.
class const IssuancePolicyResponse({
  /// Optional. If specified, then only methods allowed in the IssuanceModes may be used to issue Certificates.
  required final pulumi.Input<IssuanceModesResponse> allowedIssuanceModes,

  /// Optional. If any AllowedKeyType is specified, then the certificate request's public key must match one of the key types listed here. Otherwise, any key may be used.
  required final pulumi.Input<List<AllowedKeyTypeResponse>> allowedKeyTypes,

  /// Optional. A set of X.509 values that will be applied to all certificates issued through this CaPool. If a certificate request includes conflicting values for the same properties, they will be overwritten by the values defined here. If a certificate request uses a CertificateTemplate that defines conflicting predefined_values for the same properties, the certificate issuance request will fail.
  required final pulumi.Input<X509ParametersResponse> baselineValues,

  /// Optional. Describes constraints on identities that may appear in Certificates issued through this CaPool. If this is omitted, then this CaPool will not add restrictions on a certificate's identity.
  required final pulumi.Input<CertificateIdentityConstraintsResponse>
  identityConstraints,

  /// Optional. The maximum lifetime allowed for issued Certificates. Note that if the issuing CertificateAuthority expires before a Certificate's requested maximum_lifetime, the effective lifetime will be explicitly truncated to match it.
  required final pulumi.Input<String> maximumLifetime,

  /// Optional. Describes the set of X.509 extensions that may appear in a Certificate issued through this CaPool. If a certificate request sets extensions that don't appear in the passthrough_extensions, those extensions will be dropped. If a certificate request uses a CertificateTemplate with predefined_values that don't appear here, the certificate issuance request will fail. If this is omitted, then this CaPool will not add restrictions on a certificate's X.509 extensions. These constraints do not apply to X.509 extensions set in this CaPool's baseline_values.
  required final pulumi.Input<CertificateExtensionConstraintsResponse>
  passthroughExtensions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedIssuanceModes':
          pulumi.Input.mapInputValue<
            IssuanceModesResponse,
            Map<String, dynamic>
          >(allowedIssuanceModes, (value) => value.toMap()),
      'allowedKeyTypes':
          pulumi.Input.mapInputValue<
            List<AllowedKeyTypeResponse>,
            List<Map<String, dynamic>>
          >(
            allowedKeyTypes,
            (value) =>
                pulumi.Input.encodeList<
                  AllowedKeyTypeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'baselineValues':
          pulumi.Input.mapInputValue<
            X509ParametersResponse,
            Map<String, dynamic>
          >(baselineValues, (value) => value.toMap()),
      'identityConstraints':
          pulumi.Input.mapInputValue<
            CertificateIdentityConstraintsResponse,
            Map<String, dynamic>
          >(identityConstraints, (value) => value.toMap()),
      'maximumLifetime': maximumLifetime,
      'passthroughExtensions':
          pulumi.Input.mapInputValue<
            CertificateExtensionConstraintsResponse,
            Map<String, dynamic>
          >(passthroughExtensions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedIssuanceModes: pulumi.decodeObjectInput(
        map['allowedIssuanceModes'],
        IssuanceModesResponse.fromMap,
      ),
      allowedKeyTypes: pulumi.decodeInput(
        map['allowedKeyTypes'],
        (value) =>
            pulumi.decodeObjectList(value, AllowedKeyTypeResponse.fromMap),
      ),
      baselineValues: pulumi.decodeObjectInput(
        map['baselineValues'],
        X509ParametersResponse.fromMap,
      ),
      identityConstraints: pulumi.decodeObjectInput(
        map['identityConstraints'],
        CertificateIdentityConstraintsResponse.fromMap,
      ),
      maximumLifetime: pulumi.decodeInput(
        map['maximumLifetime'],
        pulumi.decodeString,
      ),
      passthroughExtensions: pulumi.decodeObjectInput(
        map['passthroughExtensions'],
        CertificateExtensionConstraintsResponse.fromMap,
      ),
    );
  }
}
