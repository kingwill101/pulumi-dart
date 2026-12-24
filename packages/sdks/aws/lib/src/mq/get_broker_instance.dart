// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBrokerInstance({
  /// URL of the ActiveMQ Web Console or the RabbitMQ Management UI depending on `engineType`.
  required final pulumi.Input<String> consoleUrl,

  /// Broker's wire-level protocol endpoints.
  required final pulumi.Input<List<String>> endpoints,

  /// IP Address of the broker.
  required final pulumi.Input<String> ipAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consoleUrl': consoleUrl,
      'endpoints': endpoints,
      'ipAddress': ipAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consoleUrl: pulumi.decodeInput(map['consoleUrl'], pulumi.decodeString),
      endpoints: pulumi.decodeInput(
        map['endpoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
    );
  }
}
