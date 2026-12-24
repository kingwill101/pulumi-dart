// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tls_certificate_paths_response.dart';

/// [Deprecated] gRPC channel credentials to access the SDS server. gRPC channel credentials to access the SDS server.
class const ChannelCredentialsResponse({
  /// The call credentials to access the SDS server.
  required final pulumi.Input<TlsCertificatePathsResponse> certificates,

  /// The channel credentials to access the SDS server. This field can be set to one of the following: CERTIFICATES: Use TLS certificates to access the SDS server. GCE_VM: Use local GCE VM credentials to access the SDS server.
  required final pulumi.Input<String> channelCredentialType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificates':
          pulumi.Input.mapInputValue<
            TlsCertificatePathsResponse,
            Map<String, dynamic>
          >(certificates, (value) => value.toMap()),
      'channelCredentialType': channelCredentialType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificates: pulumi.decodeObjectInput(
        map['certificates'],
        TlsCertificatePathsResponse.fromMap,
      ),
      channelCredentialType: pulumi.decodeInput(
        map['channelCredentialType'],
        pulumi.decodeString,
      ),
    );
  }
}
