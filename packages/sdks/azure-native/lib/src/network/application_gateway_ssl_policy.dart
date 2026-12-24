// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Application Gateway Ssl policy.
class const ApplicationGatewaySslPolicy({
  /// Ssl cipher suites to be enabled in the specified order to application gateway.
  final pulumi.Input<List<dynamic>?>? cipherSuites,

  /// Ssl protocols to be disabled on application gateway.
  final pulumi.Input<List<dynamic>?>? disabledSslProtocols,

  /// Minimum version of Ssl protocol to be supported on application gateway.
  final pulumi.Input<dynamic>? minProtocolVersion,

  /// Name of Ssl predefined policy.
  final pulumi.Input<dynamic>? policyName,

  /// Type of Ssl Policy.
  final pulumi.Input<dynamic>? policyType,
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
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      disabledSslProtocols: pulumi.decodeOptionalInput(
        map['disabledSslProtocols'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      minProtocolVersion: pulumi.decodeOptionalInput(
        map['minProtocolVersion'],
        (value) => value,
      ),
      policyName: pulumi.decodeOptionalInput(
        map['policyName'],
        (value) => value,
      ),
      policyType: pulumi.decodeOptionalInput(
        map['policyType'],
        (value) => value,
      ),
    );
  }
}
