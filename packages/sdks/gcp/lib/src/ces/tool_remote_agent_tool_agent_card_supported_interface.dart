// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ToolRemoteAgentToolAgentCardSupportedInterface({
  /// (Output)
  /// The protocol binding supported at this URL. The core ones officially
  /// supported are JSONRPC, GRPC and HTTP+JSON.
  final pulumi.Input<String?>? protocolBinding,

  /// (Output)
  /// The version of the A2A protocol this interface exposes.
  /// Examples: "0.3", "1.0"
  final pulumi.Input<String?>? protocolVersion,

  /// (Output)
  /// Tenant ID to be used in the request when calling the agent.
  final pulumi.Input<String?>? tenant,

  /// (Output)
  /// The URL where this interface is available. Must be a valid absolute
  /// HTTPS URL in production.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'protocolBinding': ?protocolBinding,
      'protocolVersion': ?protocolVersion,
      'tenant': ?tenant,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      protocolBinding: pulumi.decodeOptionalInput(
        map['protocolBinding'],
        pulumi.decodeString,
      ),
      protocolVersion: pulumi.decodeOptionalInput(
        map['protocolVersion'],
        pulumi.decodeString,
      ),
      tenant: pulumi.decodeOptionalInput(map['tenant'], pulumi.decodeString),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
