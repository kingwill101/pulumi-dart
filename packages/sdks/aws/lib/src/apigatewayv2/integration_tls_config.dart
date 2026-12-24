// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IntegrationTlsConfig({
  /// If you specify a server name, API Gateway uses it to verify the hostname on the integration's certificate. The server name is also included in the TLS handshake to support Server Name Indication (SNI) or virtual hosting.
  final pulumi.Input<String?>? serverNameToVerify,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'serverNameToVerify': ?serverNameToVerify};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serverNameToVerify: pulumi.decodeOptionalInput(
        map['serverNameToVerify'],
        pulumi.decodeString,
      ),
    );
  }
}
