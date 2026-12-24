// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerregistry_replication_args_doc}
/// The set of arguments for Replication.
/// {@endtemplate}
/// {@macro pulumi_containerregistry_replication_args_doc}
class ReplicationArgs {
  /// The location of the resource. This cannot be changed after the resource is created.
  final pulumi.Input<String?>? location;

  /// Specifies whether the replication's regional endpoint is enabled. Requests will not be routed to a replication whose regional endpoint is disabled, however its data will continue to be synced with other replications.
  final pulumi.Input<bool?>? regionEndpointEnabled;

  /// The name of the container registry.
  final pulumi.Input<String> registryName;

  /// The name of the replication.
  final pulumi.Input<String?>? replicationName;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// The tags of the resource.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Whether or not zone redundancy is enabled for this container registry replication
  final pulumi.Input<dynamic>? zoneRedundancy;

  /// Creates a new [ReplicationArgs].
  /// [location] The location of the resource. This cannot be changed after the resource is created.
  /// [regionEndpointEnabled] Specifies whether the replication's regional endpoint is enabled. Requests will not be routed to a replication whose regional endpoint is disabled, however its data will continue to be synced with other replications.
  /// [registryName] The name of the container registry.
  /// [replicationName] The name of the replication.
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [tags] The tags of the resource.
  /// [zoneRedundancy] Whether or not zone redundancy is enabled for this container registry replication
  new({
    this.location,
    pulumi.Input<bool?>? regionEndpointEnabled,
    required this.registryName,
    this.replicationName,
    required this.resourceGroupName,
    this.tags,
    pulumi.Input<dynamic>? zoneRedundancy,
  }) : regionEndpointEnabled =
           regionEndpointEnabled ?? pulumi.Input.fromValue(true),
       zoneRedundancy = zoneRedundancy ?? pulumi.Input.fromValue('Disabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'regionEndpointEnabled': ?regionEndpointEnabled,
      'registryName': registryName,
      'replicationName': ?replicationName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'zoneRedundancy': ?zoneRedundancy,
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
        pulumi.decodeBool,
      ),
      registryName: pulumi.decodeInput(
        map['registryName'],
        pulumi.decodeString,
      ),
      replicationName: pulumi.decodeOptionalInput(
        map['replicationName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zoneRedundancy: pulumi.decodeOptionalInput(
        map['zoneRedundancy'],
        (value) => value,
      ),
    );
  }
}
