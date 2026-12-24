// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_status_scheduling_response_compute_beta.dart';
import 'upcoming_maintenance_response_compute_beta.dart';

/// Contains output only fields. Use this sub-message for actual values set on Instance attributes as compared to the value requested by the user (intent) in their instance CRUD calls.
class const ResourceStatusResponseComputeBeta({
  /// An opaque ID of the host on which the VM is running.
  required final pulumi.Input<String> physicalHost,
  required final pulumi.Input<ResourceStatusSchedulingResponseComputeBeta>
  scheduling,
  required final pulumi.Input<UpcomingMaintenanceResponseComputeBeta>
  upcomingMaintenance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'physicalHost': physicalHost,
      'scheduling':
          pulumi.Input.mapInputValue<
            ResourceStatusSchedulingResponseComputeBeta,
            Map<String, dynamic>
          >(scheduling, (value) => value.toMap()),
      'upcomingMaintenance':
          pulumi.Input.mapInputValue<
            UpcomingMaintenanceResponseComputeBeta,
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
      scheduling: pulumi.decodeObjectInput(
        map['scheduling'],
        ResourceStatusSchedulingResponseComputeBeta.fromMap,
      ),
      upcomingMaintenance: pulumi.decodeObjectInput(
        map['upcomingMaintenance'],
        UpcomingMaintenanceResponseComputeBeta.fromMap,
      ),
    );
  }
}
