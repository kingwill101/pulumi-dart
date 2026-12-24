// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Application Gateway Ssl policy.
class const ApplicationGatewaySslPolicyResponse({
  /// Ssl cipher suites to be enabled in the specified order to application gateway.
  final pulumi.Input<List<String>?>? cipherSuites,

  /// Ssl protocols to be disabled on application gateway.
  final pulumi.Input<List<String>?>? disabledSslProtocols,

  /// Minimum version of Ssl protocol to be supported on application gateway.
  final pulumi.Input<String?>? minProtocolVersion,

  /// Name of Ssl predefined policy.
  final pulumi.Input<String?>? policyName,

  /// Type of Ssl Policy.
  final pulumi.Input<String?>? policyType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cipherSuites': ?cipherSuites,
      'disabledSslProtocols': ?disabledSslProtocols,
      'minProtocolVersion': ?minProtocolVersion,
      'policyName': ?policyName,
      'policyType': ?policyType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cipherSuites: pulumi.decodeOptionalInput(
        map['cipherSuites'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      disabledSslProtocols: pulumi.decodeOptionalInput(
        map['disabledSslProtocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      minProtocolVersion: pulumi.decodeOptionalInput(
        map['minProtocolVersion'],
        pulumi.decodeString,
      ),
      policyName: pulumi.decodeOptionalInput(
        map['policyName'],
        pulumi.decodeString,
      ),
      policyType: pulumi.decodeOptionalInput(
        map['policyType'],
        pulumi.decodeString,
      ),
    );
  }
}
