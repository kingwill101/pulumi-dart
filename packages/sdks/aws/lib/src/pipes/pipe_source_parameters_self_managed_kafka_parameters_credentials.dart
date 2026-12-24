// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipeSourceParametersSelfManagedKafkaParametersCredentials({
  /// ARN of the Secrets Manager secret containing the credentials.
  final pulumi.Input<String?>? basicAuth,

  /// ARN of the Secrets Manager secret containing the credentials.
  final pulumi.Input<String?>? clientCertificateTlsAuth,

  /// ARN of the Secrets Manager secret containing the credentials.
  final pulumi.Input<String?>? saslScram256Auth,

  /// ARN of the Secrets Manager secret containing the credentials.
  final pulumi.Input<String?>? saslScram512Auth,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basicAuth': ?basicAuth,
      'clientCertificateTlsAuth': ?clientCertificateTlsAuth,
      'saslScram256Auth': ?saslScram256Auth,
      'saslScram512Auth': ?saslScram512Auth,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basicAuth: pulumi.decodeOptionalInput(
        map['basicAuth'],
        pulumi.decodeString,
      ),
      clientCertificateTlsAuth: pulumi.decodeOptionalInput(
        map['clientCertificateTlsAuth'],
        pulumi.decodeString,
      ),
      saslScram256Auth: pulumi.decodeOptionalInput(
        map['saslScram256Auth'],
        pulumi.decodeString,
      ),
      saslScram512Auth: pulumi.decodeOptionalInput(
        map['saslScram512Auth'],
        pulumi.decodeString,
      ),
    );
  }
}
