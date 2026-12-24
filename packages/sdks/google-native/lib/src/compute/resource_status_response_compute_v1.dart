// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'upcoming_maintenance_response_compute_v1.dart';

/// Contains output only fields. Use this sub-message for actual values set on Instance attributes as compared to the value requested by the user (intent) in their instance CRUD calls.
class const ResourceStatusResponseComputeV1({
  /// An opaque ID of the host on which the VM is running.
  required final pulumi.Input<String> physicalHost,
  required final pulumi.Input<UpcomingMaintenanceResponseComputeV1>
  upcomingMaintenance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'physicalHost': physicalHost,
      'upcomingMaintenance':
          pulumi.Input.mapInputValue<
            UpcomingMaintenanceResponseComputeV1,
            Map<String, dynamic>
          >(upcomingMaintenance, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      physicalHost: pulumi.decodeInput(
        map['physicalHost'],
        pulumi.decodeString,
      ),
      upcomingMaintenance: pulumi.decodeObjectInput(
        map['upcomingMaintenance'],
        UpcomingMaintenanceResponseComputeV1.fromMap,
      ),
    );
  }
}
