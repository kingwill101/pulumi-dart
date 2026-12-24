// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RelayAuthentication({
  /// No authentication is required to connect to the SMTP server.
  final pulumi.Input<Map<String, dynamic>?>? noAuthentication,

  /// ARN of the Secrets Manager secret containing the SMTP credentials.
  final pulumi.Input<String?>? secretArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'noAuthentication': ?noAuthentication,
      'secretArn': ?secretArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      noAuthentication: pulumi.decodeOptionalInput(
        map['noAuthentication'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      secretArn: pulumi.decodeOptionalInput(
        map['secretArn'],
        pulumi.decodeString,
      ),
    );
  }
}
