// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'local_timestamp_response.dart';

/// Result data returned by getIoTHubEventSource.
class const GetIoTHubEventSourceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The name of the iot hub's consumer group that holds the partitions from which events will be read.
  final String? consumerGroupName,

  /// The time the resource was created.
  final String? creationTime,

  /// The resource id of the event source in Azure Resource Manager.
  final String? eventSourceResourceId,

  /// Resource Id
  final String? id,

  /// The name of the iot hub.
  final String? iotHubName,

  /// The name of the Shared Access Policy key that grants the Time Series Insights service access to the iot hub. This shared access policy key must grant 'service connect' permissions to the iot hub.
  final String? keyName,

  /// The kind of the event source.
  /// Expected value is 'Microsoft.IoTHub'.
  final String? kind,

  /// An object that represents the local timestamp property. It contains the format of local timestamp that needs to be used and the corresponding timezone offset information. If a value isn't specified for localTimestamp, or if null, then the local timestamp will not be ingressed with the events.
  final LocalTimestampResponse? localTimestamp,

  /// Resource location
  final String? location,

  /// Resource name
  final String? name,

  /// Provisioning state of the resource.
  final String? provisioningState,

  /// Resource tags
  final Map<String, String>? tags,

  /// ISO8601 UTC datetime with seconds precision (milliseconds are optional), specifying the date and time that will be the starting point for Events to be consumed.
  final String? time,

  /// The event property that will be used as the event source's timestamp. If a value isn't specified for timestampPropertyName, or if null or empty-string is specified, the event creation time will be used.
  final String? timestampPropertyName,

  /// Resource type
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'consumerGroupName': ?consumerGroupName,
      'creationTime': ?creationTime,
      'eventSourceResourceId': ?eventSourceResourceId,
      'id': ?id,
      'iotHubName': ?iotHubName,
      'keyName': ?keyName,
      'kind': ?kind,
      'localTimestamp': ?localTimestamp?.toMap(),
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'tags': ?tags,
      'time': ?time,
      'timestampPropertyName': ?timestampPropertyName,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      consumerGroupName: pulumi.decodeOptional(
        map['consumerGroupName'],
        pulumi.decodeString,
      ),
      creationTime: pulumi.decodeOptional(
        map['creationTime'],
        pulumi.decodeString,
      ),
      eventSourceResourceId: pulumi.decodeOptional(
        map['eventSourceResourceId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      iotHubName: pulumi.decodeOptional(map['iotHubName'], pulumi.decodeString),
      keyName: pulumi.decodeOptional(map['keyName'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      localTimestamp: pulumi.decodeNullableObject(
        map['localTimestamp'],
        LocalTimestampResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      time: pulumi.decodeOptional(map['time'], pulumi.decodeString),
      timestampPropertyName: pulumi.decodeOptional(
        map['timestampPropertyName'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
