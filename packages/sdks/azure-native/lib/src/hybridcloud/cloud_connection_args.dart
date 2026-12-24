// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_reference.dart';

/// {@template pulumi_hybridcloud_cloud_connection_args_doc}
/// The set of arguments for CloudConnection.
/// {@endtemplate}
/// {@macro pulumi_hybridcloud_cloud_connection_args_doc}
class const CloudConnectionArgs({
  /// The name of the cloud connection resource
  final pulumi.Input<String?>? cloudConnectionName,

  /// The cloud connector which discovered the remote resource.
  final pulumi.Input<ResourceReference?>? cloudConnector,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Identifier for the remote cloud resource
  final pulumi.Input<String?>? remoteResourceId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Shared key of the cloud connection.
  final pulumi.Input<String?>? sharedKey,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The virtualHub to which the cloud connection belongs.
  final pulumi.Input<ResourceReference?>? virtualHub,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudConnectionName': ?cloudConnectionName,
      'cloudConnector':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceReference,
            Map<String, dynamic>
          >(cloudConnector, (value) => value.toMap()),
      'location': ?location,
      'remoteResourceId': ?remoteResourceId,
      'resourceGroupName': resourceGroupName,
      'sharedKey': ?sharedKey,
      'tags': ?tags,
      'virtualHub':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceReference,
            Map<String, dynamic>
          >(virtualHub, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudConnectionName: pulumi.decodeOptionalInput(
        map['cloudConnectionName'],
        pulumi.decodeString,
      ),
      cloudConnector: pulumi.decodeOptionalObjectInput(
        map['cloudConnector'],
        ResourceReference.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      remoteResourceId: pulumi.decodeOptionalInput(
        map['remoteResourceId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sharedKey: pulumi.decodeOptionalInput(
        map['sharedKey'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualHub: pulumi.decodeOptionalObjectInput(
        map['virtualHub'],
        ResourceReference.fromMap,
      ),
    );
  }
}
