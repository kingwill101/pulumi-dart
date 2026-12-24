// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Service Account Token for BrokerAuthentication
class const BrokerAuthenticatorMethodSatResponse({
  /// List of allowed audience.
  required final pulumi.Input<List<String>> audiences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'audiences': audiences};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audiences: pulumi.decodeInput(
        map['audiences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
