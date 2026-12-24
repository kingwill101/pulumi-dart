// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'server_tls_policy_mtls_policy_client_validation_ca.dart';

class const ServerTlsPolicyMtlsPolicy({
  /// Required if the policy is to be used with Traffic Director. For external HTTPS load balancers it must be empty.
  /// Defines the mechanism to obtain the Certificate Authority certificate to validate the client certificate.
  /// Structure is documented below.
  final pulumi.Input<List<ServerTlsPolicyMtlsPolicyClientValidationCa>?>?
  clientValidationCas,

  /// When the client presents an invalid certificate or no certificate to the load balancer, the clientValidationMode specifies how the client connection is handled.
  /// Required if the policy is to be used with the external HTTPS load balancing. For Traffic Director it must be empty.
  /// Possible values are: `CLIENT_VALIDATION_MODE_UNSPECIFIED`, `ALLOW_INVALID_OR_MISSING_CLIENT_CERT`, `REJECT_INVALID`, `ALLOW_VALIDATION_RELAXATIONS`.
  final pulumi.Input<String?>? clientValidationMode,

  /// List of validation relaxations to apply when validating client certificates.
  /// Must be non-empty when clientValidationMode is set to ALLOW_VALIDATION_RELAXATIONS,
  /// and must be empty for all other clientValidationMode values.
  /// Each value may be one of: `ALLOW_MISSING_EKU`, `ALLOW_SHA1_HASHING`, `ALLOW_EXPIRED_LEAF_CERTIFICATE`.
  final pulumi.Input<List<String>?>? clientValidationRelaxations,

  /// Reference to the TrustConfig from certificatemanager.googleapis.com namespace.
  /// If specified, the chain validation will be performed against certificates configured in the given TrustConfig.
  /// Allowed only if the policy is to be used with external HTTPS load balancers.
  final pulumi.Input<String?>? clientValidationTrustConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientValidationCas':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServerTlsPolicyMtlsPolicyClientValidationCa>,
            List<Map<String, dynamic>>
          >(
            clientValidationCas,
            (value) =>
                pulumi.Input.encodeList<
                  ServerTlsPolicyMtlsPolicyClientValidationCa,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'clientValidationMode': ?clientValidationMode,
      'clientValidationRelaxations': ?clientValidationRelaxations,
      'clientValidationTrustConfig': ?clientValidationTrustConfig,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientValidationCas: pulumi.decodeOptionalInput(
        map['clientValidationCas'],
        (value) => pulumi.decodeObjectList(
          value,
          ServerTlsPolicyMtlsPolicyClientValidationCa.fromMap,
        ),
      ),
      clientValidationMode: pulumi.decodeOptionalInput(
        map['clientValidationMode'],
        pulumi.decodeString,
      ),
      clientValidationRelaxations: pulumi.decodeOptionalInput(
        map['clientValidationRelaxations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clientValidationTrustConfig: pulumi.decodeOptionalInput(
        map['clientValidationTrustConfig'],
        pulumi.decodeString,
      ),
    );
  }
}
