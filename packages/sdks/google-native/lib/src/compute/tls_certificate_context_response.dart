// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sds_config_response.dart';
import 'tls_certificate_paths_response.dart';

/// [Deprecated] Defines the mechanism to obtain the client or server certificate. Defines the mechanism to obtain the client or server certificate.
class const TlsCertificateContextResponse({
  /// Specifies the certificate and private key paths. This field is applicable only if tlsCertificateSource is set to USE_PATH.
  required final pulumi.Input<TlsCertificatePathsResponse> certificatePaths,

  /// Defines how TLS certificates are obtained.
  required final pulumi.Input<String> certificateSource,

  /// Specifies the config to retrieve certificates through SDS. This field is applicable only if tlsCertificateSource is set to USE_SDS.
  required final pulumi.Input<SdsConfigResponse> sdsConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificatePaths':
          pulumi.Input.mapInputValue<
            TlsCertificatePathsResponse,
            Map<String, dynamic>
          >(certificatePaths, (value) => value.toMap()),
      'certificateSource': certificateSource,
      'sdsConfig':
          pulumi.Input.mapInputValue<SdsConfigResponse, Map<String, dynamic>>(
            sdsConfig,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificatePaths: pulumi.decodeObjectInput(
        map['certificatePaths'],
        TlsCertificatePathsResponse.fromMap,
      ),
      certificateSource: pulumi.decodeInput(
        map['certificateSource'],
        pulumi.decodeString,
      ),
      sdsConfig: pulumi.decodeObjectInput(
        map['sdsConfig'],
        SdsConfigResponse.fromMap,
      ),
    );
  }
}
