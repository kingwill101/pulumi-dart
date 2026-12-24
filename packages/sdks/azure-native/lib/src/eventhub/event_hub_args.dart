// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'capture_description.dart';
import 'entity_status.dart';
import 'retention_description.dart';

/// {@template pulumi_eventhub_event_hub_args_doc}
/// The set of arguments for EventHub.
/// {@endtemplate}
/// {@macro pulumi_eventhub_event_hub_args_doc}
class const EventHubArgs({
  /// Properties of capture description
  final pulumi.Input<CaptureDescription?>? captureDescription,

  /// The Event Hub name
  final pulumi.Input<String?>? eventHubName,

  /// Number of days to retain the events for this Event Hub, value should be 1 to 7 days
  final pulumi.Input<double?>? messageRetentionInDays,

  /// The Namespace name
  required final pulumi.Input<String> namespaceName,

  /// Number of partitions created for the Event Hub, allowed values are from 1 to 32 partitions.
  final pulumi.Input<double?>? partitionCount,

  /// Name of the resource group within the azure subscription.
  required final pulumi.Input<String> resourceGroupName,

  /// Event Hub retention settings
  final pulumi.Input<RetentionDescription?>? retentionDescription,

  /// Enumerates the possible values for the status of the Event Hub.
  final pulumi.Input<EntityStatus?>? status,

  /// Gets and Sets Metadata of User.
  final pulumi.Input<String?>? userMetadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'captureDescription':
          ?pulumi.Input.mapOptionalInputValue<
            CaptureDescription,
            Map<String, dynamic>
          >(captureDescription, (value) => value.toMap()),
      'eventHubName': ?eventHubName,
      'messageRetentionInDays': ?messageRetentionInDays,
      'namespaceName': namespaceName,
      'partitionCount': ?partitionCount,
      'resourceGroupName': resourceGroupName,
      'retentionDescription':
          ?pulumi.Input.mapOptionalInputValue<
            RetentionDescription,
            Map<String, dynamic>
          >(retentionDescription, (value) => value.toMap()),
      'status': ?pulumi.Input.mapOptionalInputValue<EntityStatus, String>(
        status,
        (value) => value.wireValue,
      ),
      'userMetadata': ?userMetadata,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      captureDescription: pulumi.decodeOptionalObjectInput(
        map['captureDescription'],
        CaptureDescription.fromMap,
      ),
      eventHubName: pulumi.decodeOptionalInput(
        map['eventHubName'],
        pulumi.decodeString,
      ),
      messageRetentionInDays: pulumi.decodeOptionalInput(
        map['messageRetentionInDays'],
        pulumi.decodeNumber,
      ),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      partitionCount: pulumi.decodeOptionalInput(
        map['partitionCount'],
        pulumi.decodeNumber,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      retentionDescription: pulumi.decodeOptionalObjectInput(
        map['retentionDescription'],
        RetentionDescription.fromMap,
      ),
      status: pulumi.decodeEnumOptionalInput(
        map['status'],
        EntityStatus.fromValue,
      ),
      userMetadata: pulumi.decodeOptionalInput(
        map['userMetadata'],
        pulumi.decodeString,
      ),
    );
  }
}
