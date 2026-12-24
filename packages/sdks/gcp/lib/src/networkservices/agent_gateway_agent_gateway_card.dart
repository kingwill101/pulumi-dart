// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentGatewayAgentGatewayCard({
  /// (Output)
  /// mTLS Endpoint associated with this AgentGateway.
  final pulumi.Input<String?>? mtlsEndpoint,

  /// (Output)
  /// Root Certificates for Agents to validate this AgentGateway.
  final pulumi.Input<List<String>?>? rootCertificates,

  /// (Output)
  /// Service Account used by Service Extensions to operate.
  final pulumi.Input<String?>? serviceExtensionsServiceAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mtlsEndpoint': ?mtlsEndpoint,
      'rootCertificates': ?rootCertificates,
      'serviceExtensionsServiceAccount': ?serviceExtensionsServiceAccount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mtlsEndpoint: pulumi.decodeOptionalInput(
        map['mtlsEndpoint'],
        pulumi.decodeString,
      ),
      rootCertificates: pulumi.decodeOptionalInput(
        map['rootCertificates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serviceExtensionsServiceAccount: pulumi.decodeOptionalInput(
        map['serviceExtensionsServiceAccount'],
        pulumi.decodeString,
      ),
    );
  }
}
