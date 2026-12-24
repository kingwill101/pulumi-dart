// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'destinations_spec_azure_monitor_metrics.dart';
import 'event_hub_destination.dart';
import 'event_hub_direct_destination.dart';
import 'log_analytics_destination.dart';
import 'monitoring_account_destination.dart';
import 'storage_blob_destination.dart';
import 'storage_table_destination.dart';

/// The specification of destinations.
class const DataCollectionRuleDestinations({
  /// Azure Monitor Metrics destination.
  final pulumi.Input<DestinationsSpecAzureMonitorMetrics?>? azureMonitorMetrics,

  /// List of Event Hubs destinations.
  final pulumi.Input<List<EventHubDestination>?>? eventHubs,

  /// List of Event Hubs Direct destinations.
  final pulumi.Input<List<EventHubDirectDestination>?>? eventHubsDirect,

  /// List of Log Analytics destinations.
  final pulumi.Input<List<LogAnalyticsDestination>?>? logAnalytics,

  /// List of monitoring account destinations.
  final pulumi.Input<List<MonitoringAccountDestination>?>? monitoringAccounts,

  /// List of storage accounts destinations.
  final pulumi.Input<List<StorageBlobDestination>?>? storageAccounts,

  /// List of Storage Blob Direct destinations. To be used only for sending data directly to store from the agent.
  final pulumi.Input<List<StorageBlobDestination>?>? storageBlobsDirect,

  /// List of Storage Table Direct destinations.
  final pulumi.Input<List<StorageTableDestination>?>? storageTablesDirect,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureMonitorMetrics':
          ?pulumi.Input.mapOptionalInputValue<
            DestinationsSpecAzureMonitorMetrics,
            Map<String, dynamic>
          >(azureMonitorMetrics, (value) => value.toMap()),
      'eventHubs':
          ?pulumi.Input.mapOptionalInputValue<
            List<EventHubDestination>,
            List<Map<String, dynamic>>
          >(
            eventHubs,
            (value) =>
                pulumi.Input.encodeList<
                  EventHubDestination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'eventHubsDirect':
          ?pulumi.Input.mapOptionalInputValue<
            List<EventHubDirectDestination>,
            List<Map<String, dynamic>>
          >(
            eventHubsDirect,
            (value) =>
                pulumi.Input.encodeList<
                  EventHubDirectDestination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'logAnalytics':
          ?pulumi.Input.mapOptionalInputValue<
            List<LogAnalyticsDestination>,
            List<Map<String, dynamic>>
          >(
            logAnalytics,
            (value) =>
                pulumi.Input.encodeList<
                  LogAnalyticsDestination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'monitoringAccounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<MonitoringAccountDestination>,
            List<Map<String, dynamic>>
          >(
            monitoringAccounts,
            (value) =>
                pulumi.Input.encodeList<
                  MonitoringAccountDestination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storageAccounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<StorageBlobDestination>,
            List<Map<String, dynamic>>
          >(
            storageAccounts,
            (value) =>
                pulumi.Input.encodeList<
                  StorageBlobDestination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storageBlobsDirect':
          ?pulumi.Input.mapOptionalInputValue<
            List<StorageBlobDestination>,
            List<Map<String, dynamic>>
          >(
            storageBlobsDirect,
            (value) =>
                pulumi.Input.encodeList<
                  StorageBlobDestination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storageTablesDirect':
          ?pulumi.Input.mapOptionalInputValue<
            List<StorageTableDestination>,
            List<Map<String, dynamic>>
          >(
            storageTablesDirect,
            (value) =>
                pulumi.Input.encodeList<
                  StorageTableDestination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureMonitorMetrics: pulumi.decodeOptionalObjectInput(
        map['azureMonitorMetrics'],
        DestinationsSpecAzureMonitorMetrics.fromMap,
      ),
      eventHubs: pulumi.decodeOptionalInput(
        map['eventHubs'],
        (value) => pulumi.decodeObjectList(value, EventHubDestination.fromMap),
      ),
      eventHubsDirect: pulumi.decodeOptionalInput(
        map['eventHubsDirect'],
        (value) =>
            pulumi.decodeObjectList(value, EventHubDirectDestination.fromMap),
      ),
      logAnalytics: pulumi.decodeOptionalInput(
        map['logAnalytics'],
        (value) =>
            pulumi.decodeObjectList(value, LogAnalyticsDestination.fromMap),
      ),
      monitoringAccounts: pulumi.decodeOptionalInput(
        map['monitoringAccounts'],
        (value) => pulumi.decodeObjectList(
          value,
          MonitoringAccountDestination.fromMap,
        ),
      ),
      storageAccounts: pulumi.decodeOptionalInput(
        map['storageAccounts'],
        (value) =>
            pulumi.decodeObjectList(value, StorageBlobDestination.fromMap),
      ),
      storageBlobsDirect: pulumi.decodeOptionalInput(
        map['storageBlobsDirect'],
        (value) =>
            pulumi.decodeObjectList(value, StorageBlobDestination.fromMap),
      ),
      storageTablesDirect: pulumi.decodeOptionalInput(
        map['storageTablesDirect'],
        (value) =>
            pulumi.decodeObjectList(value, StorageTableDestination.fromMap),
      ),
    );
  }
}
