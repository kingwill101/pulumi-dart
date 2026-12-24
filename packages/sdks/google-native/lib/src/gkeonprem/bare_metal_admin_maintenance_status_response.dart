// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_admin_machine_drain_status_response.dart';

/// BareMetalAdminMaintenanceStatus represents the maintenance status for bare metal Admin cluster CR's nodes.
class const BareMetalAdminMaintenanceStatusResponse({
  /// Represents the status of draining and drained machine nodes. This is used to show the progress of cluster upgrade.
  required final pulumi.Input<BareMetalAdminMachineDrainStatusResponse>
  machineDrainStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'machineDrainStatus':
          pulumi.Input.mapInputValue<
            BareMetalAdminMachineDrainStatusResponse,
            Map<String, dynamic>
          >(machineDrainStatus, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      machineDrainStatus: pulumi.decodeObjectInput(
        map['machineDrainStatus'],
        BareMetalAdminMachineDrainStatusResponse.fromMap,
      ),
    );
  }
}
