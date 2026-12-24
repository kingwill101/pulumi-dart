// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location.dart';

/// {@template pulumi_networkcloud_metrics_configuration_args_doc}
/// The set of arguments for MetricsConfiguration.
/// {@endtemplate}
/// {@macro pulumi_networkcloud_metrics_configuration_args_doc}
class const MetricsConfigurationArgs({
  /// The name of the cluster.
  required final pulumi.Input<String> clusterName,

  /// The interval in minutes by which metrics will be collected.
  required final pulumi.Input<double> collectionInterval,

  /// The list of metric names that have been chosen to be enabled in addition to the core set of enabled metrics.
  final pulumi.Input<List<String>?>? enabledMetrics,

  /// The extended location of the cluster associated with the resource.
  required final pulumi.Input<ExtendedLocation> extendedLocation,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the metrics configuration for the cluster.
  final pulumi.Input<String?>? metricsConfigurationName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'collectionInterval': collectionInterval,
      'enabledMetrics': ?enabledMetrics,
      'extendedLocation':
          pulumi.Input.mapInputValue<ExtendedLocation, Map<String, dynamic>>(
            extendedLocation,
            (value) => value.toMap(),
          ),
      'location': ?location,
      'metricsConfigurationName': ?metricsConfigurationName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      collectionInterval: pulumi.decodeInput(
        map['collectionInterval'],
        pulumi.decodeNumber,
      ),
      enabledMetrics: pulumi.decodeOptionalInput(
        map['enabledMetrics'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      extendedLocation: pulumi.decodeObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      metricsConfigurationName: pulumi.decodeOptionalInput(
        map['metricsConfigurationName'],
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
    );
  }
}
