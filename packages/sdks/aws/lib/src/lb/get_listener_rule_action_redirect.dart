// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetListenerRuleActionRedirect({
  /// The hostname.
  required final pulumi.Input<String> host,

  /// The absolute path, starting with `/`.
  required final pulumi.Input<String> path,

  /// The port.
  required final pulumi.Input<String> port,

  /// The protocol.
  required final pulumi.Input<String> protocol,

  /// The query parameters.
  required final pulumi.Input<String> query,

  /// The HTTP redirect code.
  required final pulumi.Input<String> statusCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'host': host,
      'path': path,
      'port': port,
      'protocol': protocol,
      'query': query,
      'statusCode': statusCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeString),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      query: pulumi.decodeInput(map['query'], pulumi.decodeString),
      statusCode: pulumi.decodeInput(map['statusCode'], pulumi.decodeString),
    );
  }
}
