// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipeSourceParametersActivemqBrokerParametersCredentials({
  /// ARN of the Secrets Manager secret containing the credentials.
  required final pulumi.Input<String> basicAuth,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'basicAuth': basicAuth};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basicAuth: pulumi.decodeInput(map['basicAuth'], pulumi.decodeString),
    );
  }
}
