// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_avs_workload_network_port_mirroring_args_doc}
/// The set of arguments for WorkloadNetworkPortMirroring.
/// {@endtemplate}
/// {@macro pulumi_avs_workload_network_port_mirroring_args_doc}
class const WorkloadNetworkPortMirroringArgs({
  /// Destination VM Group.
  final pulumi.Input<String?>? destination,

  /// Direction of port mirroring profile.
  final pulumi.Input<dynamic>? direction,

  /// Display name of the port mirroring profile.
  final pulumi.Input<String?>? displayName,

  /// ID of the NSX port mirroring profile.
  final pulumi.Input<String?>? portMirroringId,

  /// Name of the private cloud
  required final pulumi.Input<String> privateCloudName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// NSX revision number.
  final pulumi.Input<double?>? revision,

  /// Source VM Group.
  final pulumi.Input<String?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination': ?destination,
      'direction': ?direction,
      'displayName': ?displayName,
      'portMirroringId': ?portMirroringId,
      'privateCloudName': privateCloudName,
      'resourceGroupName': resourceGroupName,
      'revision': ?revision,
      'source': ?source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeOptionalInput(
        map['destination'],
        pulumi.decodeString,
      ),
      direction: pulumi.decodeOptionalInput(map['direction'], (value) => value),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      portMirroringId: pulumi.decodeOptionalInput(
        map['portMirroringId'],
        pulumi.decodeString,
      ),
      privateCloudName: pulumi.decodeInput(
        map['privateCloudName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      revision: pulumi.decodeOptionalInput(
        map['revision'],
        pulumi.decodeNumber,
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
    );
  }
}
