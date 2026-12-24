// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipeSourceParametersManagedStreamingKafkaParametersCredentials({
  /// ARN of the Secrets Manager secret containing the credentials.
  final pulumi.Input<String?>? clientCertificateTlsAuth,

  /// ARN of the Secrets Manager secret containing the credentials.
  final pulumi.Input<String?>? saslScram512Auth,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientCertificateTlsAuth': ?clientCertificateTlsAuth,
      'saslScram512Auth': ?saslScram512Auth,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientCertificateTlsAuth: pulumi.decodeOptionalInput(
        map['clientCertificateTlsAuth'],
        pulumi.decodeString,
      ),
      saslScram512Auth: pulumi.decodeOptionalInput(
        map['saslScram512Auth'],
        pulumi.decodeString,
      ),
    );
  }
}
