// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workstation_config_host_gce_instance_boost_config_accelerator.dart';
import 'workstation_config_host_gce_instance_boost_config_reservation_affinity.dart';

class const WorkstationConfigHostGceInstanceBoostConfig({
  /// An accelerator card attached to the boost instance.
  /// Structure is documented below.
  final pulumi.Input<
    List<WorkstationConfigHostGceInstanceBoostConfigAccelerator>?
  >?
  accelerators,

  /// Size of the boot disk in GB. The minimum boot disk size is `30` GB. Defaults to `50` GB.
  final pulumi.Input<int?>? bootDiskSizeGb,

  /// (Optional, Beta)
  /// Indicates if this boost config is eligible for automatic failover when the service cannot provision the default VM type. Defaults to false.
  final pulumi.Input<bool?>? enableAutomaticFailover,

  /// Whether to enable nested virtualization on the Compute Engine VMs backing boosted Workstations.
  /// See https://cloud.google.com/workstations/docs/reference/rest/v1/projects.locations.workstationClusters.workstationConfigs#GceInstance.FIELDS.enable_nested_virtualization
  final pulumi.Input<bool?>? enableNestedVirtualization,

  /// The id to be used for the boost config.
  required final pulumi.Input<String> id,

  /// The type of machine that boosted VM instances will use—for example, e2-standard-4. For more information about machine types that Cloud Workstations supports, see the list of available machine types https://cloud.google.com/workstations/docs/available-machine-types. Defaults to e2-standard-4.
  final pulumi.Input<String?>? machineType,

  /// Number of instances to pool for faster workstation boosting.
  final pulumi.Input<int?>? poolSize,

  /// (Optional, Beta)
  /// Reservation affinity to setup a GCE instance.
  /// Structure is documented below.
  final pulumi.Input<
    WorkstationConfigHostGceInstanceBoostConfigReservationAffinity?
  >?
  reservationAffinity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accelerators':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkstationConfigHostGceInstanceBoostConfigAccelerator>,
            List<Map<String, dynamic>>
          >(
            accelerators,
            (value) =>
                pulumi.Input.encodeList<
                  WorkstationConfigHostGceInstanceBoostConfigAccelerator,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bootDiskSizeGb': ?bootDiskSizeGb,
      'enableAutomaticFailover': ?enableAutomaticFailover,
      'enableNestedVirtualization': ?enableNestedVirtualization,
      'id': id,
      'machineType': ?machineType,
      'poolSize': ?poolSize,
      'reservationAffinity':
          ?pulumi.Input.mapOptionalInputValue<
            WorkstationConfigHostGceInstanceBoostConfigReservationAffinity,
            Map<String, dynamic>
          >(reservationAffinity, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accelerators: pulumi.decodeOptionalInput(
        map['accelerators'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkstationConfigHostGceInstanceBoostConfigAccelerator.fromMap,
        ),
      ),
      bootDiskSizeGb: pulumi.decodeOptionalInput(
        map['bootDiskSizeGb'],
        pulumi.decodeInt,
      ),
      enableAutomaticFailover: pulumi.decodeOptionalInput(
        map['enableAutomaticFailover'],
        pulumi.decodeBool,
      ),
      enableNestedVirtualization: pulumi.decodeOptionalInput(
        map['enableNestedVirtualization'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      machineType: pulumi.decodeOptionalInput(
        map['machineType'],
        pulumi.decodeString,
      ),
      poolSize: pulumi.decodeOptionalInput(map['poolSize'], pulumi.decodeInt),
      reservationAffinity: pulumi.decodeOptionalObjectInput(
        map['reservationAffinity'],
        WorkstationConfigHostGceInstanceBoostConfigReservationAffinity.fromMap,
      ),
    );
  }
}
