// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_capacity.dart';
import 'connector_kafka_cluster.dart';
import 'connector_kafka_cluster_client_authentication.dart';
import 'connector_kafka_cluster_encryption_in_transit.dart';
import 'connector_log_delivery.dart';
import 'connector_plugin.dart';
import 'connector_worker_configuration.dart';

/// {@template pulumi_mskconnect_connector_connector_args_doc}
/// The set of arguments for Connector.
/// {@endtemplate}
/// {@macro pulumi_mskconnect_connector_connector_args_doc}
class const ConnectorArgs({
  /// Information about the capacity allocated to the connector. See `capacity` Block for details.
  required final pulumi.Input<ConnectorCapacity> capacity,

  /// Map of keys to values that represent the configuration for the connector.
  required final pulumi.Input<Map<String, String>> connectorConfiguration,

  /// Summary description of the connector.
  final pulumi.Input<String?>? description,

  /// Apache Kafka cluster to connect to. See `kafkaCluster` Block for details.
  required final pulumi.Input<ConnectorKafkaCluster> kafkaCluster,

  /// Details of the client authentication used by the Apache Kafka cluster. See `kafkaClusterClientAuthentication` Block for details.
  required final pulumi.Input<ConnectorKafkaClusterClientAuthentication>
  kafkaClusterClientAuthentication,

  /// Details of encryption in transit to the Apache Kafka cluster. See `kafkaClusterEncryptionInTransit` Block for details.
  required final pulumi.Input<ConnectorKafkaClusterEncryptionInTransit>
  kafkaClusterEncryptionInTransit,

  /// Version of Kafka Connect. It has to be compatible with both the Apache Kafka cluster's version and the plugins.
  required final pulumi.Input<String> kafkaconnectVersion,

  /// Details about log delivery. See `logDelivery` Block for details.
  final pulumi.Input<ConnectorLogDelivery?>? logDelivery,

  /// Name of the connector.
  final pulumi.Input<String?>? name,

  /// Plugins to use for the connector. See `plugin` Block for details.
  required final pulumi.Input<List<ConnectorPlugin>> plugins,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the IAM role used by the connector to access the Amazon Web Services resources that it needs. The types of resources depends on the logic of the connector. For example, a connector that has Amazon S3 as a destination must have permissions that allow it to write to the S3 destination bucket.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> serviceExecutionRoleArn,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Worker configuration to use with the connector. See `workerConfiguration` Block for details.
  final pulumi.Input<ConnectorWorkerConfiguration?>? workerConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity':
          pulumi.Input.mapInputValue<ConnectorCapacity, Map<String, dynamic>>(
            capacity,
            (value) => value.toMap(),
          ),
      'connectorConfiguration': connectorConfiguration,
      'description': ?description,
      'kafkaCluster':
          pulumi.Input.mapInputValue<
            ConnectorKafkaCluster,
            Map<String, dynamic>
          >(kafkaCluster, (value) => value.toMap()),
      'kafkaClusterClientAuthentication':
          pulumi.Input.mapInputValue<
            ConnectorKafkaClusterClientAuthentication,
            Map<String, dynamic>
          >(kafkaClusterClientAuthentication, (value) => value.toMap()),
      'kafkaClusterEncryptionInTransit':
          pulumi.Input.mapInputValue<
            ConnectorKafkaClusterEncryptionInTransit,
            Map<String, dynamic>
          >(kafkaClusterEncryptionInTransit, (value) => value.toMap()),
      'kafkaconnectVersion': kafkaconnectVersion,
      'logDelivery':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorLogDelivery,
            Map<String, dynamic>
          >(logDelivery, (value) => value.toMap()),
      'name': ?name,
      'plugins':
          pulumi.Input.mapInputValue<
            List<ConnectorPlugin>,
            List<Map<String, dynamic>>
          >(
            plugins,
            (value) =>
                pulumi.Input.encodeList<ConnectorPlugin, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'region': ?region,
      'serviceExecutionRoleArn': serviceExecutionRoleArn,
      'tags': ?tags,
      'workerConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorWorkerConfiguration,
            Map<String, dynamic>
          >(workerConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeObjectInput(
        map['capacity'],
        ConnectorCapacity.fromMap,
      ),
      connectorConfiguration: pulumi.decodeInput(
        map['connectorConfiguration'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      kafkaCluster: pulumi.decodeObjectInput(
        map['kafkaCluster'],
        ConnectorKafkaCluster.fromMap,
      ),
      kafkaClusterClientAuthentication: pulumi.decodeObjectInput(
        map['kafkaClusterClientAuthentication'],
        ConnectorKafkaClusterClientAuthentication.fromMap,
      ),
      kafkaClusterEncryptionInTransit: pulumi.decodeObjectInput(
        map['kafkaClusterEncryptionInTransit'],
        ConnectorKafkaClusterEncryptionInTransit.fromMap,
      ),
      kafkaconnectVersion: pulumi.decodeInput(
        map['kafkaconnectVersion'],
        pulumi.decodeString,
      ),
      logDelivery: pulumi.decodeOptionalObjectInput(
        map['logDelivery'],
        ConnectorLogDelivery.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      plugins: pulumi.decodeInput(
        map['plugins'],
        (value) => pulumi.decodeObjectList(value, ConnectorPlugin.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceExecutionRoleArn: pulumi.decodeInput(
        map['serviceExecutionRoleArn'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workerConfiguration: pulumi.decodeOptionalObjectInput(
        map['workerConfiguration'],
        ConnectorWorkerConfiguration.fromMap,
      ),
    );
  }
}
