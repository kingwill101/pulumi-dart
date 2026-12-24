// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mtls_response.dart';

/// Peer authentication settings for the Managed Environment
class const ManagedEnvironmentResponsePeerAuthentication({
  /// Mutual TLS authentication settings for the Managed Environment
  final pulumi.Input<MtlsResponse?>? mtls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mtls':
          ?pulumi.Input.mapOptionalInputValue<
            MtlsResponse,
            Map<String, dynamic>
          >(mtls, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mtls: pulumi.decodeOptionalObjectInput(map['mtls'], MtlsResponse.fromMap),
    );
  }
}
