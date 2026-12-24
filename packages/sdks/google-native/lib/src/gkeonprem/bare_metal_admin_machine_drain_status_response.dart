// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_admin_drained_machine_response.dart';
import 'bare_metal_admin_draining_machine_response.dart';

/// BareMetalAdminMachineDrainStatus represents the status of bare metal node machines that are undergoing drain operations.
class const BareMetalAdminMachineDrainStatusResponse({
  /// The list of drained machines.
  required final pulumi.Input<List<BareMetalAdminDrainedMachineResponse>>
  drainedMachines,

  /// The list of draning machines.
  required final pulumi.Input<List<BareMetalAdminDrainingMachineResponse>>
  drainingMachines,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'drainedMachines':
          pulumi.Input.mapInputValue<
            List<BareMetalAdminDrainedMachineResponse>,
            List<Map<String, dynamic>>
          >(
            drainedMachines,
            (value) =>
                pulumi.Input.encodeList<
                  BareMetalAdminDrainedMachineResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'drainingMachines':
          pulumi.Input.mapInputValue<
            List<BareMetalAdminDrainingMachineResponse>,
            List<Map<String, dynamic>>
          >(
            drainingMachines,
            (value) =>
                pulumi.Input.encodeList<
                  BareMetalAdminDrainingMachineResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      drainedMachines: pulumi.decodeInput(
        map['drainedMachines'],
        (value) => pulumi.decodeObjectList(
          value,
          BareMetalAdminDrainedMachineResponse.fromMap,
        ),
      ),
      drainingMachines: pulumi.decodeInput(
        map['drainingMachines'],
        (value) => pulumi.decodeObjectList(
          value,
          BareMetalAdminDrainingMachineResponse.fromMap,
        ),
      ),
    );
  }
}
