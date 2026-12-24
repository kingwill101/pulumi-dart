// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'default_cluster_config_gkehub_v1alpha.dart';

/// {@template pulumi_gkehub_v1alpha_fleet_gkehub_v1alpha_args_doc}
/// The set of arguments for Fleet.
/// {@endtemplate}
/// {@macro pulumi_gkehub_v1alpha_fleet_gkehub_v1alpha_args_doc}
class const FleetGkehubV1alphaArgs({
  /// Optional. The default cluster configurations to apply across the fleet.
  final pulumi.Input<DefaultClusterConfigGkehubV1alpha?>? defaultClusterConfig,

  /// Optional. A user-assigned display name of the Fleet. When present, it must be between 4 to 30 characters. Allowed characters are: lowercase and uppercase letters, numbers, hyphen, single-quote, double-quote, space, and exclamation point. Example: `Production Fleet`
  final pulumi.Input<String?>? displayName,

  /// Optional. Labels for this Fleet.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultClusterConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultClusterConfigGkehubV1alpha,
            Map<String, dynamic>
          >(defaultClusterConfig, (value) => value.toMap()),
      'displayName': ?displayName,
      'labels': ?labels,
      'location': ?location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultClusterConfig: pulumi.decodeOptionalObjectInput(
        map['defaultClusterConfig'],
        DefaultClusterConfigGkehubV1alpha.fromMap,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
