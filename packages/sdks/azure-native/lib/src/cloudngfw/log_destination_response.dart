// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_hub_response.dart';
import 'monitor_log_response.dart';
import 'storage_account_response.dart';

/// Log Destination
class const LogDestinationResponse({
  /// Event Hub configurations
  final pulumi.Input<EventHubResponse?>? eventHubConfigurations,

  /// Monitor Log configurations
  final pulumi.Input<MonitorLogResponse?>? monitorConfigurations,

  /// Storage account configurations
  final pulumi.Input<StorageAccountResponse?>? storageConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventHubConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            EventHubResponse,
            Map<String, dynamic>
          >(eventHubConfigurations, (value) => value.toMap()),
      'monitorConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            MonitorLogResponse,
            Map<String, dynamic>
          >(monitorConfigurations, (value) => value.toMap()),
      'storageConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            StorageAccountResponse,
            Map<String, dynamic>
          >(storageConfigurations, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventHubConfigurations: pulumi.decodeOptionalObjectInput(
        map['eventHubConfigurations'],
        EventHubResponse.fromMap,
      ),
      monitorConfigurations: pulumi.decodeOptionalObjectInput(
        map['monitorConfigurations'],
        MonitorLogResponse.fromMap,
      ),
      storageConfigurations: pulumi.decodeOptionalObjectInput(
        map['storageConfigurations'],
        StorageAccountResponse.fromMap,
      ),
    );
  }
}
