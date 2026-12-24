// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_capacity.dart';
import 'connector_kafka_cluster.dart';
import 'connector_kafka_cluster_client_authentication.dart';
import 'connector_kafka_cluster_encryption_in_transit.dart';
import 'connector_log_delivery.dart';
import 'connector_plugin.dart';
import 'connector_worker_configuration.dart';

/// Input properties used for looking up and filtering Connector resources.
class const ConnectorState({
  /// ARN of the connector.
  final pulumi.Input<String?>? arn,

  /// Information about the capacity allocated to the connector. See `capacity` Block for details.
  final pulumi.Input<ConnectorCapacity?>? capacity,

  /// Map of keys to values that represent the configuration for the connector.
  final pulumi.Input<Map<String, String>?>? connectorConfiguration,

  /// Summary description of the connector.
  final pulumi.Input<String?>? description,

  /// Apache Kafka cluster to connect to. See `kafkaCluster` Block for details.
  final pulumi.Input<ConnectorKafkaCluster?>? kafkaCluster,

  /// Details of the client authentication used by the Apache Kafka cluster. See `kafkaClusterClientAuthentication` Block for details.
  final pulumi.Input<ConnectorKafkaClusterClientAuthentication?>?
  kafkaClusterClientAuthentication,

  /// Details of encryption in transit to the Apache Kafka cluster. See `kafkaClusterEncryptionInTransit` Block for details.
  final pulumi.Input<ConnectorKafkaClusterEncryptionInTransit?>?
  kafkaClusterEncryptionInTransit,

  /// Version of Kafka Connect. It has to be compatible with both the Apache Kafka cluster's version and the plugins.
  final pulumi.Input<String?>? kafkaconnectVersion,

  /// Details about log delivery. See `logDelivery` Block for details.
  final pulumi.Input<ConnectorLogDelivery?>? logDelivery,

  /// Name of the connector.
  final pulumi.Input<String?>? name,

  /// Plugins to use for the connector. See `plugin` Block for details.
  final pulumi.Input<List<ConnectorPlugin>?>? plugins,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the IAM role used by the connector to access the Amazon Web Services resources that it needs. The types of resources depends on the logic of the connector. For example, a connector that has Amazon S3 as a destination must have permissions that allow it to write to the S3 destination bucket.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? serviceExecutionRoleArn,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Current version of the connector.
  final pulumi.Input<String?>? version,

  /// Worker configuration to use with the connector. See `workerConfiguration` Block for details.
  final pulumi.Input<ConnectorWorkerConfiguration?>? workerConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'capacity':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorCapacity,
            Map<String, dynamic>
          >(capacity, (value) => value.toMap()),
      'connectorConfiguration': ?connectorConfiguration,
      'description': ?description,
      'kafkaCluster':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorKafkaCluster,
            Map<String, dynamic>
          >(kafkaCluster, (value) => value.toMap()),
      'kafkaClusterClientAuthentication':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorKafkaClusterClientAuthentication,
            Map<String, dynamic>
          >(kafkaClusterClientAuthentication, (value) => value.toMap()),
      'kafkaClusterEncryptionInTransit':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorKafkaClusterEncryptionInTransit,
            Map<String, dynamic>
          >(kafkaClusterEncryptionInTransit, (value) => value.toMap()),
      'kafkaconnectVersion': ?kafkaconnectVersion,
      'logDelivery':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorLogDelivery,
            Map<String, dynamic>
          >(logDelivery, (value) => value.toMap()),
      'name': ?name,
      'plugins':
          ?pulumi.Input.mapOptionalInputValue<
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
      'serviceExecutionRoleArn': ?serviceExecutionRoleArn,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'version': ?version,
      'workerConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorWorkerConfiguration,
            Map<String, dynamic>
          >(workerConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      capacity: pulumi.decodeOptionalObjectInput(
        map['capacity'],
        ConnectorCapacity.fromMap,
      ),
      connectorConfiguration: pulumi.decodeOptionalInput(
        map['connectorConfiguration'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      kafkaCluster: pulumi.decodeOptionalObjectInput(
        map['kafkaCluster'],
        ConnectorKafkaCluster.fromMap,
      ),
      kafkaClusterClientAuthentication: pulumi.decodeOptionalObjectInput(
        map['kafkaClusterClientAuthentication'],
        ConnectorKafkaClusterClientAuthentication.fromMap,
      ),
      kafkaClusterEncryptionInTransit: pulumi.decodeOptionalObjectInput(
        map['kafkaClusterEncryptionInTransit'],
        ConnectorKafkaClusterEncryptionInTransit.fromMap,
      ),
      kafkaconnectVersion: pulumi.decodeOptionalInput(
        map['kafkaconnectVersion'],
        pulumi.decodeString,
      ),
      logDelivery: pulumi.decodeOptionalObjectInput(
        map['logDelivery'],
        ConnectorLogDelivery.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      plugins: pulumi.decodeOptionalInput(
        map['plugins'],
        (value) => pulumi.decodeObjectList(value, ConnectorPlugin.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceExecutionRoleArn: pulumi.decodeOptionalInput(
        map['serviceExecutionRoleArn'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
      workerConfiguration: pulumi.decodeOptionalObjectInput(
        map['workerConfiguration'],
        ConnectorWorkerConfiguration.fromMap,
      ),
    );
  }
}
