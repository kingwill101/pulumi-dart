// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'credentials.dart';

/// {@template pulumi_purview_kafka_configuration_args_doc}
/// The set of arguments for KafkaConfiguration.
/// {@endtemplate}
/// {@macro pulumi_purview_kafka_configuration_args_doc}
class KafkaConfigurationArgs {
  /// The name of the account.
  final pulumi.Input<String> accountName;

  /// Consumer group for hook event hub.
  final pulumi.Input<String?>? consumerGroup;

  /// Credentials to access the event streaming service attached to the purview account.
  final pulumi.Input<Credentials?>? credentials;

  /// Optional partition Id for notification event hub. If not set, all partitions will be leveraged.
  final pulumi.Input<String?>? eventHubPartitionId;

  /// A type definition that refers the id to an Azure Resource Manager resource.
  final pulumi.Input<String?>? eventHubResourceId;

  /// The event hub type.
  final pulumi.Input<dynamic>? eventHubType;

  /// The state of the event streaming service
  final pulumi.Input<dynamic>? eventStreamingState;

  /// The event streaming service type
  final pulumi.Input<dynamic>? eventStreamingType;

  /// Name of kafka configuration.
  final pulumi.Input<String?>? kafkaConfigurationName;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// Creates a new [KafkaConfigurationArgs].
  /// [accountName] The name of the account.
  /// [consumerGroup] Consumer group for hook event hub.
  /// [credentials] Credentials to access the event streaming service attached to the purview account.
  /// [eventHubPartitionId] Optional partition Id for notification event hub. If not set, all partitions will be leveraged.
  /// [eventHubResourceId] A type definition that refers the id to an Azure Resource Manager resource.
  /// [eventHubType] The event hub type.
  /// [eventStreamingState] The state of the event streaming service
  /// [eventStreamingType] The event streaming service type
  /// [kafkaConfigurationName] Name of kafka configuration.
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  new({
    required this.accountName,
    this.consumerGroup,
    this.credentials,
    this.eventHubPartitionId,
    this.eventHubResourceId,
    this.eventHubType,
    pulumi.Input<dynamic>? eventStreamingState,
    pulumi.Input<dynamic>? eventStreamingType,
    this.kafkaConfigurationName,
    required this.resourceGroupName,
  }) : eventStreamingState =
           eventStreamingState ?? pulumi.Input.fromValue('Enabled'),
       eventStreamingType =
           eventStreamingType ?? pulumi.Input.fromValue('None');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'consumerGroup': ?consumerGroup,
      'credentials':
          ?pulumi.Input.mapOptionalInputValue<
            Credentials,
            Map<String, dynamic>
          >(credentials, (value) => value.toMap()),
      'eventHubPartitionId': ?eventHubPartitionId,
      'eventHubResourceId': ?eventHubResourceId,
      'eventHubType': ?eventHubType,
      'eventStreamingState': ?eventStreamingState,
      'eventStreamingType': ?eventStreamingType,
      'kafkaConfigurationName': ?kafkaConfigurationName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      consumerGroup: pulumi.decodeOptionalInput(
        map['consumerGroup'],
        pulumi.decodeString,
      ),
      credentials: pulumi.decodeOptionalObjectInput(
        map['credentials'],
        Credentials.fromMap,
      ),
      eventHubPartitionId: pulumi.decodeOptionalInput(
        map['eventHubPartitionId'],
        pulumi.decodeString,
      ),
      eventHubResourceId: pulumi.decodeOptionalInput(
        map['eventHubResourceId'],
        pulumi.decodeString,
      ),
      eventHubType: pulumi.decodeOptionalInput(
        map['eventHubType'],
        (value) => value,
      ),
      eventStreamingState: pulumi.decodeOptionalInput(
        map['eventStreamingState'],
        (value) => value,
      ),
      eventStreamingType: pulumi.decodeOptionalInput(
        map['eventStreamingType'],
        (value) => value,
      ),
      kafkaConfigurationName: pulumi.decodeOptionalInput(
        map['kafkaConfigurationName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
