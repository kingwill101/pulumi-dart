// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiReasoningEngineSpecDeploymentSpecKeepAliveProbeHttpGet({
  /// Required. Specifies the path of the HTTP GET request (e.g., `"/is_busy"`).
  required final pulumi.Input<String> path,

  /// Optional. Specifies the port number on the container to which the request is sent.
  final pulumi.Input<int?>? port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'path': path, 'port': ?port};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
    );
  }
}
