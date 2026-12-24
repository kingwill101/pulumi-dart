// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreGatewayInterceptorConfigurationInputConfiguration({
  /// Whether to pass request headers to the interceptor.
  required final pulumi.Input<bool> passRequestHeaders,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'passRequestHeaders': passRequestHeaders};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      passRequestHeaders: pulumi.decodeInput(
        map['passRequestHeaders'],
        pulumi.decodeBool,
      ),
    );
  }
}
