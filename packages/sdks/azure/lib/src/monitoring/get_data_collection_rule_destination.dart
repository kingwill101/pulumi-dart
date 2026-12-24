// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_data_collection_rule_destination_azure_monitor_metric.dart';
import 'get_data_collection_rule_destination_event_hub.dart';
import 'get_data_collection_rule_destination_event_hub_direct.dart';
import 'get_data_collection_rule_destination_log_analytic.dart';
import 'get_data_collection_rule_destination_monitor_account.dart';
import 'get_data_collection_rule_destination_storage_blob.dart';
import 'get_data_collection_rule_destination_storage_blob_direct.dart';
import 'get_data_collection_rule_destination_storage_table_direct.dart';

class const GetDataCollectionRuleDestination({
  /// A `azureMonitorMetrics` block as defined above.
  required final pulumi.Input<
    List<GetDataCollectionRuleDestinationAzureMonitorMetric>
  >
  azureMonitorMetrics,

  /// One or more `eventHub` blocks as defined below.
  final pulumi.Input<GetDataCollectionRuleDestinationEventHub?>? eventHub,

  /// One or more `eventHubDirect` blocks as defined below.
  final pulumi.Input<GetDataCollectionRuleDestinationEventHubDirect?>?
  eventHubDirect,

  /// One or more `logAnalytics` blocks as defined below.
  required final pulumi.Input<List<GetDataCollectionRuleDestinationLogAnalytic>>
  logAnalytics,

  /// One or more `monitorAccount` blocks as defined below.
  required final pulumi.Input<
    List<GetDataCollectionRuleDestinationMonitorAccount>
  >
  monitorAccounts,

  /// One or more `storageBlobDirect` blocks as defined below.
  required final pulumi.Input<
    List<GetDataCollectionRuleDestinationStorageBlobDirect>
  >
  storageBlobDirects,

  /// One or more `storageBlob` blocks as defined below.
  required final pulumi.Input<List<GetDataCollectionRuleDestinationStorageBlob>>
  storageBlobs,

  /// One or more `storageTableDirect` blocks as defined below.
  required final pulumi.Input<
    List<GetDataCollectionRuleDestinationStorageTableDirect>
  >
  storageTableDirects,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureMonitorMetrics':
          pulumi.Input.mapInputValue<
            List<GetDataCollectionRuleDestinationAzureMonitorMetric>,
            List<Map<String, dynamic>>
          >(
            azureMonitorMetrics,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataCollectionRuleDestinationAzureMonitorMetric,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'eventHub':
          ?pulumi.Input.mapOptionalInputValue<
            GetDataCollectionRuleDestinationEventHub,
            Map<String, dynamic>
          >(eventHub, (value) => value.toMap()),
      'eventHubDirect':
          ?pulumi.Input.mapOptionalInputValue<
            GetDataCollectionRuleDestinationEventHubDirect,
            Map<String, dynamic>
          >(eventHubDirect, (value) => value.toMap()),
      'logAnalytics':
          pulumi.Input.mapInputValue<
            List<GetDataCollectionRuleDestinationLogAnalytic>,
            List<Map<String, dynamic>>
          >(
            logAnalytics,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataCollectionRuleDestinationLogAnalytic,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'monitorAccounts':
          pulumi.Input.mapInputValue<
            List<GetDataCollectionRuleDestinationMonitorAccount>,
            List<Map<String, dynamic>>
          >(
            monitorAccounts,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataCollectionRuleDestinationMonitorAccount,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storageBlobDirects':
          pulumi.Input.mapInputValue<
            List<GetDataCollectionRuleDestinationStorageBlobDirect>,
            List<Map<String, dynamic>>
          >(
            storageBlobDirects,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataCollectionRuleDestinationStorageBlobDirect,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storageBlobs':
          pulumi.Input.mapInputValue<
            List<GetDataCollectionRuleDestinationStorageBlob>,
            List<Map<String, dynamic>>
          >(
            storageBlobs,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataCollectionRuleDestinationStorageBlob,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storageTableDirects':
          pulumi.Input.mapInputValue<
            List<GetDataCollectionRuleDestinationStorageTableDirect>,
            List<Map<String, dynamic>>
          >(
            storageTableDirects,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataCollectionRuleDestinationStorageTableDirect,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureMonitorMetrics: pulumi.decodeInput(
        map['azureMonitorMetrics'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataCollectionRuleDestinationAzureMonitorMetric.fromMap,
        ),
      ),
      eventHub: pulumi.decodeOptionalObjectInput(
        map['eventHub'],
        GetDataCollectionRuleDestinationEventHub.fromMap,
      ),
      eventHubDirect: pulumi.decodeOptionalObjectInput(
        map['eventHubDirect'],
        GetDataCollectionRuleDestinationEventHubDirect.fromMap,
      ),
      logAnalytics: pulumi.decodeInput(
        map['logAnalytics'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataCollectionRuleDestinationLogAnalytic.fromMap,
        ),
      ),
      monitorAccounts: pulumi.decodeInput(
        map['monitorAccounts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataCollectionRuleDestinationMonitorAccount.fromMap,
        ),
      ),
      storageBlobDirects: pulumi.decodeInput(
        map['storageBlobDirects'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataCollectionRuleDestinationStorageBlobDirect.fromMap,
        ),
      ),
      storageBlobs: pulumi.decodeInput(
        map['storageBlobs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataCollectionRuleDestinationStorageBlob.fromMap,
        ),
      ),
      storageTableDirects: pulumi.decodeInput(
        map['storageTableDirects'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataCollectionRuleDestinationStorageTableDirect.fromMap,
        ),
      ),
    );
  }
}
