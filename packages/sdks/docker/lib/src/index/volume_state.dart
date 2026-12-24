// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_cluster.dart';
import 'volume_label.dart';

/// Input properties used for looking up and filtering Volume resources.
class const VolumeState({
  /// Cluster-specific options for volume creation. Only works if the Docker daemon is running in swarm mode and is the swarm manager.
  final pulumi.Input<VolumeCluster?>? cluster,

  /// Driver type for the volume. Defaults to `local`.
  final pulumi.Input<String?>? driver,

  /// Options specific to the driver.
  final pulumi.Input<Map<String, String>?>? driverOpts,

  /// User-defined key/value metadata
  final pulumi.Input<List<VolumeLabel>?>? labels,

  /// The mountpoint of the volume.
  final pulumi.Input<String?>? mountpoint,

  /// The name of the Docker volume (will be generated if not provided).
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cluster':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeCluster,
            Map<String, dynamic>
          >(cluster, (value) => value.toMap()),
      'driver': ?driver,
      'driverOpts': ?driverOpts,
      'labels':
          ?pulumi.Input.mapOptionalInputValue<
            List<VolumeLabel>,
            List<Map<String, dynamic>>
          >(
            labels,
            (value) =>
                pulumi.Input.encodeList<VolumeLabel, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'mountpoint': ?mountpoint,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cluster: pulumi.decodeOptionalObjectInput(
        map['cluster'],
        VolumeCluster.fromMap,
      ),
      driver: pulumi.decodeOptionalInput(map['driver'], pulumi.decodeString),
      driverOpts: pulumi.decodeOptionalInput(
        map['driverOpts'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeObjectList(value, VolumeLabel.fromMap),
      ),
      mountpoint: pulumi.decodeOptionalInput(
        map['mountpoint'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
