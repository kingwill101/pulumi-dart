// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'per_instance_config_preserved_state_disk.dart';
import 'per_instance_config_preserved_state_external_ip.dart';
import 'per_instance_config_preserved_state_internal_ip.dart';

class const PerInstanceConfigPreservedState({
  /// Stateful disks for the instance.
  /// Structure is documented below.
  final pulumi.Input<List<PerInstanceConfigPreservedStateDisk>?>? disks,

  /// Preserved external IPs defined for this instance. This map is keyed with the name of the network interface.
  /// Structure is documented below.
  final pulumi.Input<List<PerInstanceConfigPreservedStateExternalIp>?>?
  externalIps,

  /// Preserved internal IPs defined for this instance. This map is keyed with the name of the network interface.
  /// Structure is documented below.
  final pulumi.Input<List<PerInstanceConfigPreservedStateInternalIp>?>?
  internalIps,

  /// Preserved metadata defined for this instance. This is a list of key-&gt;value pairs.
  final pulumi.Input<Map<String, String>?>? metadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disks':
          ?pulumi.Input.mapOptionalInputValue<
            List<PerInstanceConfigPreservedStateDisk>,
            List<Map<String, dynamic>>
          >(
            disks,
            (value) =>
                pulumi.Input.encodeList<
                  PerInstanceConfigPreservedStateDisk,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'externalIps':
          ?pulumi.Input.mapOptionalInputValue<
            List<PerInstanceConfigPreservedStateExternalIp>,
            List<Map<String, dynamic>>
          >(
            externalIps,
            (value) =>
                pulumi.Input.encodeList<
                  PerInstanceConfigPreservedStateExternalIp,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'internalIps':
          ?pulumi.Input.mapOptionalInputValue<
            List<PerInstanceConfigPreservedStateInternalIp>,
            List<Map<String, dynamic>>
          >(
            internalIps,
            (value) =>
                pulumi.Input.encodeList<
                  PerInstanceConfigPreservedStateInternalIp,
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
          PerInstanceConfigPreservedStateDisk.fromMap,
        ),
      ),
      externalIps: pulumi.decodeOptionalInput(
        map['externalIps'],
        (value) => pulumi.decodeObjectList(
          value,
          PerInstanceConfigPreservedStateExternalIp.fromMap,
        ),
      ),
      internalIps: pulumi.decodeOptionalInput(
        map['internalIps'],
        (value) => pulumi.decodeObjectList(
          value,
          PerInstanceConfigPreservedStateInternalIp.fromMap,
        ),
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
