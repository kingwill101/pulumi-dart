// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_log_format_parameters.dart';
import 'managed_service_identity.dart';
import 'retention_policy_parameters.dart';
import 'traffic_analytics_properties.dart';

/// {@template pulumi_network_flow_log_args_doc}
/// The set of arguments for FlowLog.
/// {@endtemplate}
/// {@macro pulumi_network_flow_log_args_doc}
class const FlowLogArgs({
  /// Flag to enable/disable flow logging.
  final pulumi.Input<bool?>? enabled,

  /// Optional field to filter network traffic logs based on SrcIP, SrcPort, DstIP, DstPort, Protocol, Encryption, Direction and Action. If not specified, all network traffic will be logged.
  final pulumi.Input<String?>? enabledFilteringCriteria,

  /// Parameters that define the configuration of traffic analytics.
  final pulumi.Input<TrafficAnalyticsProperties?>? flowAnalyticsConfiguration,

  /// The name of the flow log.
  final pulumi.Input<String?>? flowLogName,

  /// Parameters that define the flow log format.
  final pulumi.Input<FlowLogFormatParameters?>? format,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// FlowLog resource Managed Identity
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The name of the network watcher.
  required final pulumi.Input<String> networkWatcherName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Parameters that define the retention policy for flow log.
  final pulumi.Input<RetentionPolicyParameters?>? retentionPolicy,

  /// ID of the storage account which is used to store the flow log.
  required final pulumi.Input<String> storageId,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// ID of network security group to which flow log will be applied.
  required final pulumi.Input<String> targetResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'enabledFilteringCriteria': ?enabledFilteringCriteria,
      'flowAnalyticsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            TrafficAnalyticsProperties,
            Map<String, dynamic>
          >(flowAnalyticsConfiguration, (value) => value.toMap()),
      'flowLogName': ?flowLogName,
      'format':
          ?pulumi.Input.mapOptionalInputValue<
            FlowLogFormatParameters,
            Map<String, dynamic>
          >(format, (value) => value.toMap()),
      'id': ?id,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'networkWatcherName': networkWatcherName,
      'resourceGroupName': resourceGroupName,
      'retentionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            RetentionPolicyParameters,
            Map<String, dynamic>
          >(retentionPolicy, (value) => value.toMap()),
      'storageId': storageId,
      'tags': ?tags,
      'targetResourceId': targetResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      enabledFilteringCriteria: pulumi.decodeOptionalInput(
        map['enabledFilteringCriteria'],
        pulumi.decodeString,
      ),
      flowAnalyticsConfiguration: pulumi.decodeOptionalObjectInput(
        map['flowAnalyticsConfiguration'],
        TrafficAnalyticsProperties.fromMap,
      ),
      flowLogName: pulumi.decodeOptionalInput(
        map['flowLogName'],
        pulumi.decodeString,
      ),
      format: pulumi.decodeOptionalObjectInput(
        map['format'],
        FlowLogFormatParameters.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkWatcherName: pulumi.decodeInput(
        map['networkWatcherName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      retentionPolicy: pulumi.decodeOptionalObjectInput(
        map['retentionPolicy'],
        RetentionPolicyParameters.fromMap,
      ),
      storageId: pulumi.decodeInput(map['storageId'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetResourceId: pulumi.decodeInput(
        map['targetResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
