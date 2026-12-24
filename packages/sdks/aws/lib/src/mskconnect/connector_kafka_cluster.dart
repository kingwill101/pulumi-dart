// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_kafka_cluster_apache_kafka_cluster.dart';

class const ConnectorKafkaCluster({
  /// Apache Kafka cluster to which the connector is connected. See `apacheKafkaCluster` Block for details.
  required final pulumi.Input<ConnectorKafkaClusterApacheKafkaCluster>
  apacheKafkaCluster,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apacheKafkaCluster':
          pulumi.Input.mapInputValue<
            ConnectorKafkaClusterApacheKafkaCluster,
            Map<String, dynamic>
          >(apacheKafkaCluster, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apacheKafkaCluster: pulumi.decodeObjectInput(
        map['apacheKafkaCluster'],
        ConnectorKafkaClusterApacheKafkaCluster.fromMap,
      ),
    );
  }
}
