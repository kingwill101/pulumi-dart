import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreGatewayProtocolConfigurationMcpStreamingConfiguration({
  /// Whether to enable response streaming for the gateway.
  final pulumi.Input<bool?>? enableResponseStreaming,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableResponseStreaming': ?enableResponseStreaming,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableResponseStreaming: pulumi.decodeOptionalInput(
        map['enableResponseStreaming'],
        pulumi.decodeBool,
      ),
    );
  }
}
