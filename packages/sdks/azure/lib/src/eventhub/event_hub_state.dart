// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_hub_capture_description.dart';
import 'event_hub_retention_description.dart';

/// Input properties used for looking up and filtering EventHub resources.
class const EventHubState({
  /// A `captureDescription` block as defined below.
  final pulumi.Input<EventHubCaptureDescription?>? captureDescription,

  /// Specifies the number of days to retain the events for this Event Hub.
  ///
  /// &gt; **Note:** When using a dedicated Event Hubs cluster, maximum value of `messageRetention` is 90 days. When using a shared parent EventHub Namespace, maximum value is 7 days; or 1 day when using a Basic SKU for the shared parent EventHub Namespace.
  final pulumi.Input<int?>? messageRetention,

  /// Specifies the name of the EventHub resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the ID of the EventHub Namespace.
  final pulumi.Input<String?>? namespaceId,
  final pulumi.Input<String?>? namespaceName,

  /// Specifies the current number of shards on the Event Hub.
  ///
  /// &gt; **Note:** When using a shared parent EventHub Namespace, `partitionCount` cannot be changed unless the Eventhub Namespace SKU is `Premium`. When using a dedicated Event Hubs cluster, this restriction doesn't apply. In either case though, the `partitionCount` cannot be decreased.
  ///
  /// &gt; **Note:** When using a dedicated Event Hubs cluster, maximum value of `partitionCount` is 1024. When using a shared parent EventHub Namespace, maximum value is 32.
  final pulumi.Input<int?>? partitionCount,

  /// The identifiers for partitions created for Event Hubs.
  final pulumi.Input<List<String>?>? partitionIds,
  final pulumi.Input<String?>? resourceGroupName,

  /// A `retentionDescription` block as defined below.
  final pulumi.Input<EventHubRetentionDescription?>? retentionDescription,

  /// Specifies the status of the Event Hub resource. Possible values are `Active`, `Disabled` and `SendDisabled`. Defaults to `Active`.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'captureDescription':
          ?pulumi.Input.mapOptionalInputValue<
            EventHubCaptureDescription,
            Map<String, dynamic>
          >(captureDescription, (value) => value.toMap()),
      'messageRetention': ?messageRetention,
      'name': ?name,
      'namespaceId': ?namespaceId,
      'namespaceName': ?namespaceName,
      'partitionCount': ?partitionCount,
      'partitionIds': ?partitionIds,
      'resourceGroupName': ?resourceGroupName,
      'retentionDescription':
          ?pulumi.Input.mapOptionalInputValue<
            EventHubRetentionDescription,
            Map<String, dynamic>
          >(retentionDescription, (value) => value.toMap()),
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      captureDescription: pulumi.decodeOptionalObjectInput(
        map['captureDescription'],
        EventHubCaptureDescription.fromMap,
      ),
      messageRetention: pulumi.decodeOptionalInput(
        map['messageRetention'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namespaceId: pulumi.decodeOptionalInput(
        map['namespaceId'],
        pulumi.decodeString,
      ),
      namespaceName: pulumi.decodeOptionalInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      partitionCount: pulumi.decodeOptionalInput(
        map['partitionCount'],
        pulumi.decodeInt,
      ),
      partitionIds: pulumi.decodeOptionalInput(
        map['partitionIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      retentionDescription: pulumi.decodeOptionalObjectInput(
        map['retentionDescription'],
        EventHubRetentionDescription.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
