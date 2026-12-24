// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sds_config_response.dart';

/// [Deprecated] Defines the mechanism to obtain the Certificate Authority certificate to validate the client/server certificate. validate the client/server certificate.
class const TlsValidationContextResponse({
  /// The path to the file holding the CA certificate to validate the client or server certificate.
  required final pulumi.Input<String> certificatePath,

  /// Specifies the config to retrieve certificates through SDS. This field is applicable only if tlsCertificateSource is set to USE_SDS.
  required final pulumi.Input<SdsConfigResponse> sdsConfig,

  /// Defines how TLS certificates are obtained.
  required final pulumi.Input<String> validationSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificatePath': certificatePath,
      'sdsConfig':
          pulumi.Input.mapInputValue<SdsConfigResponse, Map<String, dynamic>>(
            sdsConfig,
            (value) => value.toMap(),
          ),
      'validationSource': validationSource,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificatePath: pulumi.decodeInput(
        map['certificatePath'],
        pulumi.decodeString,
      ),
      sdsConfig: pulumi.decodeObjectInput(
        map['sdsConfig'],
        SdsConfigResponse.fromMap,
      ),
      validationSource: pulumi.decodeInput(
        map['validationSource'],
        pulumi.decodeString,
      ),
    );
  }
}
