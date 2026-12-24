// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_drained_machine_response.dart';
import 'bare_metal_draining_machine_response.dart';

/// Represents the status of node machines that are undergoing drain operations.
class const BareMetalMachineDrainStatusResponse({
  /// The list of drained machines.
  required final pulumi.Input<List<BareMetalDrainedMachineResponse>>
  drainedMachines,

  /// The list of draning machines.
  required final pulumi.Input<List<BareMetalDrainingMachineResponse>>
  drainingMachines,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'drainedMachines':
          pulumi.Input.mapInputValue<
            List<BareMetalDrainedMachineResponse>,
            List<Map<String, dynamic>>
          >(
            drainedMachines,
            (value) =>
                pulumi.Input.encodeList<
                  BareMetalDrainedMachineResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'drainingMachines':
          pulumi.Input.mapInputValue<
            List<BareMetalDrainingMachineResponse>,
            List<Map<String, dynamic>>
          >(
            drainingMachines,
            (value) =>
                pulumi.Input.encodeList<
                  BareMetalDrainingMachineResponse,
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
          BareMetalDrainedMachineResponse.fromMap,
        ),
      ),
      drainingMachines: pulumi.decodeInput(
        map['drainingMachines'],
        (value) => pulumi.decodeObjectList(
          value,
          BareMetalDrainingMachineResponse.fromMap,
        ),
      ),
    );
  }
}
