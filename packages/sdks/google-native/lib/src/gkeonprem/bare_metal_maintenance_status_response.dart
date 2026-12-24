// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_machine_drain_status_response.dart';

/// Represents the maintenance status of the bare metal user cluster.
class const BareMetalMaintenanceStatusResponse({
  /// The maintenance status of node machines.
  required final pulumi.Input<BareMetalMachineDrainStatusResponse>
  machineDrainStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'machineDrainStatus':
          pulumi.Input.mapInputValue<
            BareMetalMachineDrainStatusResponse,
            Map<String, dynamic>
          >(machineDrainStatus, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      machineDrainStatus: pulumi.decodeObjectInput(
        map['machineDrainStatus'],
        BareMetalMachineDrainStatusResponse.fromMap,
      ),
    );
  }
}
