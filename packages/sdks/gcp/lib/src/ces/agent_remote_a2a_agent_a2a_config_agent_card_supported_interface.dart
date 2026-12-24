// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentRemoteA2aAgentA2aConfigAgentCardSupportedInterface({
  /// The protocol binding supported at this URL. The core ones officially
  /// supported are JSONRPC, GRPC and HTTP+JSON.
  required final pulumi.Input<String> protocolBinding,

  /// The version of the A2A protocol this interface exposes.
  /// Examples: "0.3", "1.0"
  required final pulumi.Input<String> protocolVersion,

  /// Tenant ID to be used in the request when calling the agent.
  final pulumi.Input<String?>? tenant,

  /// The URL where this interface is available. Must be a valid absolute HTTPS
  /// URL in production.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'protocolBinding': protocolBinding,
      'protocolVersion': protocolVersion,
      'tenant': ?tenant,
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      protocolBinding: pulumi.decodeInput(
        map['protocolBinding'],
        pulumi.decodeString,
      ),
      protocolVersion: pulumi.decodeInput(
        map['protocolVersion'],
        pulumi.decodeString,
      ),
      tenant: pulumi.decodeOptionalInput(map['tenant'], pulumi.decodeString),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
