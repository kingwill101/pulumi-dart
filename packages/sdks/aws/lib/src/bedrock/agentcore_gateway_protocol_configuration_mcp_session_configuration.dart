// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreGatewayProtocolConfigurationMcpSessionConfiguration({
  /// Integer value for session timeout in seconds. Must be between 900 and 28800.
  final pulumi.Input<int?>? sessionTimeoutInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sessionTimeoutInSeconds': ?sessionTimeoutInSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sessionTimeoutInSeconds: pulumi.decodeOptionalInput(
        map['sessionTimeoutInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
