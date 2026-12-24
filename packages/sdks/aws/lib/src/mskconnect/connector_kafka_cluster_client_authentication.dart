// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectorKafkaClusterClientAuthentication({
  /// Type of client authentication used to connect to the Apache Kafka cluster. Valid values: `IAM`, `NONE`. A value of `NONE` means that no client authentication is used. The default value is `NONE`.
  final pulumi.Input<String?>? authenticationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'authenticationType': ?authenticationType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationType: pulumi.decodeOptionalInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
    );
  }
}
