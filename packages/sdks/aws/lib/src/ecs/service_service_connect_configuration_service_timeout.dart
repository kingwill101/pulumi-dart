// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceServiceConnectConfigurationServiceTimeout({
  /// Amount of time in seconds a connection will stay active while idle. A value of 0 can be set to disable idleTimeout.
  final pulumi.Input<int?>? idleTimeoutSeconds,

  /// Amount of time in seconds for the upstream to respond with a complete response per request. A value of 0 can be set to disable perRequestTimeout. Can only be set when appProtocol isn't TCP.
  final pulumi.Input<int?>? perRequestTimeoutSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'idleTimeoutSeconds': ?idleTimeoutSeconds,
      'perRequestTimeoutSeconds': ?perRequestTimeoutSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      idleTimeoutSeconds: pulumi.decodeOptionalInput(
        map['idleTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      perRequestTimeoutSeconds: pulumi.decodeOptionalInput(
        map['perRequestTimeoutSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
