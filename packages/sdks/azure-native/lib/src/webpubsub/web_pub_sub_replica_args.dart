// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_sku.dart';

/// {@template pulumi_webpubsub_web_pub_sub_replica_args_doc}
/// The set of arguments for WebPubSubReplica.
/// {@endtemplate}
/// {@macro pulumi_webpubsub_web_pub_sub_replica_args_doc}
class WebPubSubReplicaArgs {
  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location;

  /// Enable or disable the regional endpoint. Default to "Enabled".
  /// When it's Disabled, new connections will not be routed to this endpoint, however existing connections will not be affected.
  final pulumi.Input<String?>? regionEndpointEnabled;

  /// The name of the replica.
  final pulumi.Input<String?>? replicaName;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// The name of the resource.
  final pulumi.Input<String> resourceName;

  /// Stop or start the resource.  Default to "false".
  /// When it's true, the data plane of the resource is shutdown.
  /// When it's false, the data plane of the resource is started.
  final pulumi.Input<String?>? resourceStopped;

  /// The billing information of the resource.
  final pulumi.Input<ResourceSku?>? sku;

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Creates a new [WebPubSubReplicaArgs].
  /// [location] The geo-location where the resource lives
  /// [regionEndpointEnabled] Enable or disable the regional endpoint. Default to "Enabled".
  /// [replicaName] The name of the replica.
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [resourceName] The name of the resource.
  /// [resourceStopped] Stop or start the resource.  Default to "false".
  /// [sku] The billing information of the resource.
  /// [tags] Resource tags.
  new({
    this.location,
    pulumi.Input<String?>? regionEndpointEnabled,
    this.replicaName,
    required this.resourceGroupName,
    required this.resourceName,
    pulumi.Input<String?>? resourceStopped,
    this.sku,
    this.tags,
  }) : regionEndpointEnabled =
           regionEndpointEnabled ?? pulumi.Input.fromValue('Enabled'),
       resourceStopped = resourceStopped ?? pulumi.Input.fromValue('false');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'regionEndpointEnabled': ?regionEndpointEnabled,
      'replicaName': ?replicaName,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
      'resourceStopped': ?resourceStopped,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceSku,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      regionEndpointEnabled: pulumi.decodeOptionalInput(
        map['regionEndpointEnabled'],
        pulumi.decodeString,
      ),
      replicaName: pulumi.decodeOptionalInput(
        map['replicaName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      resourceStopped: pulumi.decodeOptionalInput(
        map['resourceStopped'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], ResourceSku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
