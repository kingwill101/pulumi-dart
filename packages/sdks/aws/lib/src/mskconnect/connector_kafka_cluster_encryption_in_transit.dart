// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectorKafkaClusterEncryptionInTransit({
  /// Type of encryption in transit to the Apache Kafka cluster. Valid values: `PLAINTEXT`, `TLS`. The default values is `PLAINTEXT`.
  final pulumi.Input<String?>? encryptionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'encryptionType': ?encryptionType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionType: pulumi.decodeOptionalInput(
        map['encryptionType'],
        pulumi.decodeString,
      ),
    );
  }
}
