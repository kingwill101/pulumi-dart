// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetApplicationGatewaySslProfileSslPolicy({
  /// A List of accepted cipher suites.
  required final pulumi.Input<List<String>> cipherSuites,

  /// A list of SSL Protocols which are disabled on this Application Gateway.
  required final pulumi.Input<List<String>> disabledProtocols,

  /// The minimum TLS version.
  required final pulumi.Input<String> minProtocolVersion,

  /// The Name of the Policy.
  required final pulumi.Input<String> policyName,

  /// The Type of the Policy.
  required final pulumi.Input<String> policyType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cipherSuites': cipherSuites,
      'disabledProtocols': disabledProtocols,
      'minProtocolVersion': minProtocolVersion,
      'policyName': policyName,
      'policyType': policyType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cipherSuites: pulumi.decodeInput(
        map['cipherSuites'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      disabledProtocols: pulumi.decodeInput(
        map['disabledProtocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      minProtocolVersion: pulumi.decodeInput(
        map['minProtocolVersion'],
        pulumi.decodeString,
      ),
      policyName: pulumi.decodeInput(map['policyName'], pulumi.decodeString),
      policyType: pulumi.decodeInput(map['policyType'], pulumi.decodeString),
    );
  }
}
