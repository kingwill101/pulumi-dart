// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getLinkedSubscription.
class const GetLinkedSubscriptionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The status of the remote management connection of the Azure Stack device.
  final String? deviceConnectionStatus,

  /// The identifier of the Azure Stack device for remote management.
  final String? deviceId,

  /// The connection state of the Azure Stack device.
  final String? deviceLinkState,

  /// The object identifier associated with the Azure Stack device connecting to Azure.
  final String? deviceObjectId,

  /// The entity tag used for optimistic concurrency when modifying the resource.
  final String? etag,

  /// ID of the resource.
  final String? id,

  /// The kind of the resource.
  final String? kind,

  /// The last remote management connection time for the Azure Stack device connected to the linked subscription resource.
  final String? lastConnectedTime,

  /// The identifier associated with the device subscription.
  final String? linkedSubscriptionId,

  /// Location of the resource.
  final String? location,

  /// Name of the resource.
  final String? name,

  /// The identifier associated with the device registration.
  final String? registrationResourceId,

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData,

  /// Custom tags for the resource.
  final Map<String, String>? tags,

  /// Type of Resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'deviceConnectionStatus': ?deviceConnectionStatus,
      'deviceId': ?deviceId,
      'deviceLinkState': ?deviceLinkState,
      'deviceObjectId': ?deviceObjectId,
      'etag': ?etag,
      'id': ?id,
      'kind': ?kind,
      'lastConnectedTime': ?lastConnectedTime,
      'linkedSubscriptionId': ?linkedSubscriptionId,
      'location': ?location,
      'name': ?name,
      'registrationResourceId': ?registrationResourceId,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      deviceConnectionStatus: pulumi.decodeOptional(
        map['deviceConnectionStatus'],
        pulumi.decodeString,
      ),
      deviceId: pulumi.decodeOptional(map['deviceId'], pulumi.decodeString),
      deviceLinkState: pulumi.decodeOptional(
        map['deviceLinkState'],
        pulumi.decodeString,
      ),
      deviceObjectId: pulumi.decodeOptional(
        map['deviceObjectId'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      lastConnectedTime: pulumi.decodeOptional(
        map['lastConnectedTime'],
        pulumi.decodeString,
      ),
      linkedSubscriptionId: pulumi.decodeOptional(
        map['linkedSubscriptionId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      registrationResourceId: pulumi.decodeOptional(
        map['registrationResourceId'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
