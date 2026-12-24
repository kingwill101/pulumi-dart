// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'local_timestamp.dart';

/// {@template pulumi_timeseriesinsights_event_hub_event_source_args_doc}
/// The set of arguments for EventHubEventSource.
/// {@endtemplate}
/// {@macro pulumi_timeseriesinsights_event_hub_event_source_args_doc}
class const EventHubEventSourceArgs({
  /// The name of the event hub's consumer group that holds the partitions from which events will be read.
  required final pulumi.Input<String> consumerGroupName,

  /// The name of the Time Series Insights environment associated with the specified resource group.
  required final pulumi.Input<String> environmentName,

  /// The name of the event hub.
  required final pulumi.Input<String> eventHubName,

  /// Name of the event source.
  final pulumi.Input<String?>? eventSourceName,

  /// The resource id of the event source in Azure Resource Manager.
  required final pulumi.Input<String> eventSourceResourceId,

  /// The name of the SAS key that grants the Time Series Insights service access to the event hub. The shared access policies for this key must grant 'Listen' permissions to the event hub.
  required final pulumi.Input<String> keyName,

  /// The kind of the event source.
  /// Expected value is 'Microsoft.EventHub'.
  required final pulumi.Input<String> kind,

  /// An object that represents the local timestamp property. It contains the format of local timestamp that needs to be used and the corresponding timezone offset information. If a value isn't specified for localTimestamp, or if null, then the local timestamp will not be ingressed with the events.
  final pulumi.Input<LocalTimestamp?>? localTimestamp,

  /// The location of the resource.
  final pulumi.Input<String?>? location,

  /// Name of an Azure Resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the service bus that contains the event hub.
  required final pulumi.Input<String> serviceBusNamespace,

  /// The value of the shared access key that grants the Time Series Insights service read access to the event hub. This property is not shown in event source responses.
  required final pulumi.Input<String> sharedAccessKey,

  /// Key-value pairs of additional properties for the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// ISO8601 UTC datetime with seconds precision (milliseconds are optional), specifying the date and time that will be the starting point for Events to be consumed.
  final pulumi.Input<String?>? time,

  /// The event property that will be used as the event source's timestamp. If a value isn't specified for timestampPropertyName, or if null or empty-string is specified, the event creation time will be used.
  final pulumi.Input<String?>? timestampPropertyName,

  /// The type of the ingressStartAt, It can be "EarliestAvailable", "EventSourceCreationTime", "CustomEnqueuedTime".
  final pulumi.Input<dynamic>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerGroupName': consumerGroupName,
      'environmentName': environmentName,
      'eventHubName': eventHubName,
      'eventSourceName': ?eventSourceName,
      'eventSourceResourceId': eventSourceResourceId,
      'keyName': keyName,
      'kind': kind,
      'localTimestamp':
          ?pulumi.Input.mapOptionalInputValue<
            LocalTimestamp,
            Map<String, dynamic>
          >(localTimestamp, (value) => value.toMap()),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'serviceBusNamespace': serviceBusNamespace,
      'sharedAccessKey': sharedAccessKey,
      'tags': ?tags,
      'time': ?time,
      'timestampPropertyName': ?timestampPropertyName,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumerGroupName: pulumi.decodeInput(
        map['consumerGroupName'],
        pulumi.decodeString,
      ),
      environmentName: pulumi.decodeInput(
        map['environmentName'],
        pulumi.decodeString,
      ),
      eventHubName: pulumi.decodeInput(
        map['eventHubName'],
        pulumi.decodeString,
      ),
      eventSourceName: pulumi.decodeOptionalInput(
        map['eventSourceName'],
        pulumi.decodeString,
      ),
      eventSourceResourceId: pulumi.decodeInput(
        map['eventSourceResourceId'],
        pulumi.decodeString,
      ),
      keyName: pulumi.decodeInput(map['keyName'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      localTimestamp: pulumi.decodeOptionalObjectInput(
        map['localTimestamp'],
        LocalTimestamp.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceBusNamespace: pulumi.decodeInput(
        map['serviceBusNamespace'],
        pulumi.decodeString,
      ),
      sharedAccessKey: pulumi.decodeInput(
        map['sharedAccessKey'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      time: pulumi.decodeOptionalInput(map['time'], pulumi.decodeString),
      timestampPropertyName: pulumi.decodeOptionalInput(
        map['timestampPropertyName'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
    );
  }
}
