// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_kafka_cluster_apache_kafka_cluster_vpc.dart';

class const ConnectorKafkaClusterApacheKafkaCluster({
  /// Bootstrap servers of the cluster.
  required final pulumi.Input<String> bootstrapServers,

  /// Details of an Amazon VPC which has network connectivity to the Apache Kafka cluster. See `vpc` Block for details.
  required final pulumi.Input<ConnectorKafkaClusterApacheKafkaClusterVpc> vpc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bootstrapServers': bootstrapServers,
      'vpc':
          pulumi.Input.mapInputValue<
            ConnectorKafkaClusterApacheKafkaClusterVpc,
            Map<String, dynamic>
          >(vpc, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bootstrapServers: pulumi.decodeInput(
        map['bootstrapServers'],
        pulumi.decodeString,
      ),
      vpc: pulumi.decodeObjectInput(
        map['vpc'],
        ConnectorKafkaClusterApacheKafkaClusterVpc.fromMap,
      ),
    );
  }
}
