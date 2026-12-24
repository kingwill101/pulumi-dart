// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BrokerInstance({
  /// URL of the [ActiveMQ Web Console](http://activemq.apache.org/web-console.html) or the [RabbitMQ Management UI](https://www.rabbitmq.com/management.html#external-monitoring) depending on `engineType`.
  final pulumi.Input<String?>? consoleUrl,

  /// Broker's wire-level protocol endpoints, referenceable e.g., as `instances.0.endpoints.0`.
  final pulumi.Input<List<String>?>? endpoints,

  /// IP Address of the broker.
  final pulumi.Input<String?>? ipAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consoleUrl': ?consoleUrl,
      'endpoints': ?endpoints,
      'ipAddress': ?ipAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consoleUrl: pulumi.decodeOptionalInput(
        map['consoleUrl'],
        pulumi.decodeString,
      ),
      endpoints: pulumi.decodeOptionalInput(
        map['endpoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
