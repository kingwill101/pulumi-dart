// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BlockchainNodesConnectionInfoEndpointInfo({
  /// (Output)
  /// The assigned URL for the node JSON-RPC API endpoint.
  final pulumi.Input<String?>? jsonRpcApiEndpoint,

  /// (Output)
  /// The assigned URL for the node WebSockets API endpoint.
  final pulumi.Input<String?>? websocketsApiEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jsonRpcApiEndpoint': ?jsonRpcApiEndpoint,
      'websocketsApiEndpoint': ?websocketsApiEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jsonRpcApiEndpoint: pulumi.decodeOptionalInput(
        map['jsonRpcApiEndpoint'],
        pulumi.decodeString,
      ),
      websocketsApiEndpoint: pulumi.decodeOptionalInput(
        map['websocketsApiEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
