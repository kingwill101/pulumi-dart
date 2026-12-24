// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UDPHealthCheckResponse({
  /// The UDP port number to which the health check prober sends packets. Valid values are 1 through 65535.
  required final pulumi.Input<int> port,

  /// Not supported.
  required final pulumi.Input<String> portName,

  /// Raw data of request to send in payload of UDP packet. It is an error if this is empty. The request data can only be ASCII.
  required final pulumi.Input<String> request,

  /// The bytes to match against the beginning of the response data. It is an error if this is empty. The response data can only be ASCII.
  required final pulumi.Input<String> response,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'port': port,
      'portName': portName,
      'request': request,
      'response': response,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      portName: pulumi.decodeInput(map['portName'], pulumi.decodeString),
      request: pulumi.decodeInput(map['request'], pulumi.decodeString),
      response: pulumi.decodeInput(map['response'], pulumi.decodeString),
    );
  }
}
