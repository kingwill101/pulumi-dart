// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_collection_rule_destinations_azure_monitor_metrics.dart';
import 'data_collection_rule_destinations_event_hub.dart';
import 'data_collection_rule_destinations_event_hub_direct.dart';
import 'data_collection_rule_destinations_log_analytic.dart';
import 'data_collection_rule_destinations_monitor_account.dart';
import 'data_collection_rule_destinations_storage_blob.dart';
import 'data_collection_rule_destinations_storage_blob_direct.dart';
import 'data_collection_rule_destinations_storage_table_direct.dart';

class const DataCollectionRuleDestinations({
  /// A `azureMonitorMetrics` block as defined above.
  final pulumi.Input<DataCollectionRuleDestinationsAzureMonitorMetrics?>?
  azureMonitorMetrics,

  /// One or more `eventHub` blocks as defined below.
  final pulumi.Input<DataCollectionRuleDestinationsEventHub?>? eventHub,

  /// One or more `eventHub` blocks as defined below.
  final pulumi.Input<DataCollectionRuleDestinationsEventHubDirect?>?
  eventHubDirect,

  /// One or more `logAnalytics` blocks as defined below.
  final pulumi.Input<List<DataCollectionRuleDestinationsLogAnalytic>?>?
  logAnalytics,

  /// One or more `monitorAccount` blocks as defined below.
  final pulumi.Input<List<DataCollectionRuleDestinationsMonitorAccount>?>?
  monitorAccounts,

  /// One or more `storageBlobDirect` blocks as defined below.
  final pulumi.Input<List<DataCollectionRuleDestinationsStorageBlobDirect>?>?
  storageBlobDirects,

  /// One or more `storageBlob` blocks as defined below.
  final pulumi.Input<List<DataCollectionRuleDestinationsStorageBlob>?>?
  storageBlobs,

  /// One or more `storageTableDirect` blocks as defined below.
  ///
  /// &gt; **Note:** `eventHubDirect`, `storageBlobDirect`, and `storageTableDirect` are only available for rules of kind `AgentDirectToStore`.
  ///
  /// &gt; **Note:** At least one of `azureMonitorMetrics`, `eventHub`, `eventHubDirect`, `logAnalytics`, `monitorAccount`, `storageBlob`, `storageBlobDirect`,and `storageTableDirect` blocks must be specified.
  final pulumi.Input<List<DataCollectionRuleDestinationsStorageTableDirect>?>?
  storageTableDirects,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureMonitorMetrics':
          ?pulumi.Input.mapOptionalInputValue<
            DataCollectionRuleDestinationsAzureMonitorMetrics,
            Map<String, dynamic>
          >(azureMonitorMetrics, (value) => value.toMap()),
      'eventHub':
          ?pulumi.Input.mapOptionalInputValue<
            DataCollectionRuleDestinationsEventHub,
            Map<String, dynamic>
          >(eventHub, (value) => value.toMap()),
      'eventHubDirect':
          ?pulumi.Input.mapOptionalInputValue<
            DataCollectionRuleDestinationsEventHubDirect,
            Map<String, dynamic>
          >(eventHubDirect, (value) => value.toMap()),
      'logAnalytics':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataCollectionRuleDestinationsLogAnalytic>,
            List<Map<String, dynamic>>
          >(
            logAnalytics,
            (value) =>
                pulumi.Input.encodeList<
                  DataCollectionRuleDestinationsLogAnalytic,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'monitorAccounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataCollectionRuleDestinationsMonitorAccount>,
            List<Map<String, dynamic>>
          >(
            monitorAccounts,
            (value) =>
                pulumi.Input.encodeList<
                  DataCollectionRuleDestinationsMonitorAccount,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storageBlobDirects':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataCollectionRuleDestinationsStorageBlobDirect>,
            List<Map<String, dynamic>>
          >(
            storageBlobDirects,
            (value) =>
                pulumi.Input.encodeList<
                  DataCollectionRuleDestinationsStorageBlobDirect,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storageBlobs':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataCollectionRuleDestinationsStorageBlob>,
            List<Map<String, dynamic>>
          >(
            storageBlobs,
            (value) =>
                pulumi.Input.encodeList<
                  DataCollectionRuleDestinationsStorageBlob,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storageTableDirects':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataCollectionRuleDestinationsStorageTableDirect>,
            List<Map<String, dynamic>>
          >(
            storageTableDirects,
            (value) =>
                pulumi.Input.encodeList<
                  DataCollectionRuleDestinationsStorageTableDirect,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureMonitorMetrics: pulumi.decodeOptionalObjectInput(
        map['azureMonitorMetrics'],
        DataCollectionRuleDestinationsAzureMonitorMetrics.fromMap,
      ),
      eventHub: pulumi.decodeOptionalObjectInput(
        map['eventHub'],
        DataCollectionRuleDestinationsEventHub.fromMap,
      ),
      eventHubDirect: pulumi.decodeOptionalObjectInput(
        map['eventHubDirect'],
        DataCollectionRuleDestinationsEventHubDirect.fromMap,
      ),
      logAnalytics: pulumi.decodeOptionalInput(
        map['logAnalytics'],
        (value) => pulumi.decodeObjectList(
          value,
          DataCollectionRuleDestinationsLogAnalytic.fromMap,
        ),
      ),
      monitorAccounts: pulumi.decodeOptionalInput(
        map['monitorAccounts'],
        (value) => pulumi.decodeObjectList(
          value,
          DataCollectionRuleDestinationsMonitorAccount.fromMap,
        ),
      ),
      storageBlobDirects: pulumi.decodeOptionalInput(
        map['storageBlobDirects'],
        (value) => pulumi.decodeObjectList(
          value,
          DataCollectionRuleDestinationsStorageBlobDirect.fromMap,
        ),
      ),
      storageBlobs: pulumi.decodeOptionalInput(
        map['storageBlobs'],
        (value) => pulumi.decodeObjectList(
          value,
          DataCollectionRuleDestinationsStorageBlob.fromMap,
        ),
      ),
      storageTableDirects: pulumi.decodeOptionalInput(
        map['storageTableDirects'],
        (value) => pulumi.decodeObjectList(
          value,
          DataCollectionRuleDestinationsStorageTableDirect.fromMap,
        ),
      ),
    );
  }
}
