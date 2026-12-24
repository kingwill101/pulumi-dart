// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains endpoint information through which to interact with a blockchain node.
class const EndpointInfoResponse({
  /// The assigned URL for the node JSON-RPC API endpoint.
  required final pulumi.Input<String> jsonRpcApiEndpoint,

  /// The assigned URL for the node WebSockets API endpoint.
  required final pulumi.Input<String> websocketsApiEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jsonRpcApiEndpoint': jsonRpcApiEndpoint,
      'websocketsApiEndpoint': websocketsApiEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jsonRpcApiEndpoint: pulumi.decodeInput(
        map['jsonRpcApiEndpoint'],
        pulumi.decodeString,
      ),
      websocketsApiEndpoint: pulumi.decodeInput(
        map['websocketsApiEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
