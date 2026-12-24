// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mutual_tls_response.dart';

/// [Deprecated] Configuration for the peer authentication method. Configuration for the peer authentication method.
class const PeerAuthenticationMethodResponse({
  /// Set if mTLS is used for peer authentication.
  required final pulumi.Input<MutualTlsResponse> mtls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mtls':
          pulumi.Input.mapInputValue<MutualTlsResponse, Map<String, dynamic>>(
            mtls,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mtls: pulumi.decodeObjectInput(map['mtls'], MutualTlsResponse.fromMap),
    );
  }
}
