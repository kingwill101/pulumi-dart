// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EventSourceMappingSelfManagedEventSource({
  /// Map of endpoints for the self managed source. For Kafka self-managed sources, the key should be `KAFKA_BOOTSTRAP_SERVERS` and the value should be a string with a comma separated list of broker endpoints.
  required final pulumi.Input<Map<String, String>> endpoints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'endpoints': endpoints};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoints: pulumi.decodeInput(
        map['endpoints'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
