// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_per_instance_config_preserved_state_disk.dart';
import 'region_per_instance_config_preserved_state_external_ip.dart';
import 'region_per_instance_config_preserved_state_internal_ip.dart';

class const RegionPerInstanceConfigPreservedState({
  /// Stateful disks for the instance.
  /// Structure is documented below.
  final pulumi.Input<List<RegionPerInstanceConfigPreservedStateDisk>?>? disks,

  /// Preserved external IPs defined for this instance. This map is keyed with the name of the network interface.
  /// Structure is documented below.
  final pulumi.Input<List<RegionPerInstanceConfigPreservedStateExternalIp>?>?
  externalIps,

  /// Preserved internal IPs defined for this instance. This map is keyed with the name of the network interface.
  /// Structure is documented below.
  final pulumi.Input<List<RegionPerInstanceConfigPreservedStateInternalIp>?>?
  internalIps,

  /// Preserved metadata defined for this instance. This is a list of key-&gt;value pairs.
  final pulumi.Input<Map<String, String>?>? metadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disks':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegionPerInstanceConfigPreservedStateDisk>,
            List<Map<String, dynamic>>
          >(
            disks,
            (value) =>
                pulumi.Input.encodeList<
                  RegionPerInstanceConfigPreservedStateDisk,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'externalIps':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegionPerInstanceConfigPreservedStateExternalIp>,
            List<Map<String, dynamic>>
          >(
            externalIps,
            (value) =>
                pulumi.Input.encodeList<
                  RegionPerInstanceConfigPreservedStateExternalIp,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'internalIps':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegionPerInstanceConfigPreservedStateInternalIp>,
            List<Map<String, dynamic>>
          >(
            internalIps,
            (value) =>
                pulumi.Input.encodeList<
                  RegionPerInstanceConfigPreservedStateInternalIp,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'metadata': ?metadata,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disks: pulumi.decodeOptionalInput(
        map['disks'],
        (value) => pulumi.decodeObjectList(
          value,
          RegionPerInstanceConfigPreservedStateDisk.fromMap,
        ),
      ),
      externalIps: pulumi.decodeOptionalInput(
        map['externalIps'],
        (value) => pulumi.decodeObjectList(
          value,
          RegionPerInstanceConfigPreservedStateExternalIp.fromMap,
        ),
      ),
      internalIps: pulumi.decodeOptionalInput(
        map['internalIps'],
        (value) => pulumi.decodeObjectList(
          value,
          RegionPerInstanceConfigPreservedStateInternalIp.fromMap,
        ),
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
