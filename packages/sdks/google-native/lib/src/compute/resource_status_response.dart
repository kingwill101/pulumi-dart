// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_status_last_instance_termination_details_response.dart';
import 'resource_status_scheduling_response.dart';
import 'resource_status_shutdown_details_response.dart';
import 'upcoming_maintenance_response.dart';

/// Contains output only fields. Use this sub-message for actual values set on Instance attributes as compared to the value requested by the user (intent) in their instance CRUD calls.
class const ResourceStatusResponse({
  /// Contains last termination details why the instance was terminated.
  required final pulumi.Input<
    ResourceStatusLastInstanceTerminationDetailsResponse
  >
  lastInstanceTerminationDetails,

  /// An opaque ID of the host on which the VM is running.
  required final pulumi.Input<String> physicalHost,
  required final pulumi.Input<ResourceStatusSchedulingResponse> scheduling,

  /// Represents the status of the service integration specs defined by the user in instance.serviceIntegrationSpecs.
  required final pulumi.Input<Map<String, String>> serviceIntegrationStatuses,

  /// Details about stopping state of instance
  required final pulumi.Input<ResourceStatusShutdownDetailsResponse>
  shutdownDetails,
  required final pulumi.Input<UpcomingMaintenanceResponse> upcomingMaintenance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastInstanceTerminationDetails':
          pulumi.Input.mapInputValue<
            ResourceStatusLastInstanceTerminationDetailsResponse,
            Map<String, dynamic>
          >(lastInstanceTerminationDetails, (value) => value.toMap()),
      'physicalHost': physicalHost,
      'scheduling':
          pulumi.Input.mapInputValue<
            ResourceStatusSchedulingResponse,
            Map<String, dynamic>
          >(scheduling, (value) => value.toMap()),
      'serviceIntegrationStatuses': serviceIntegrationStatuses,
      'shutdownDetails':
          pulumi.Input.mapInputValue<
            ResourceStatusShutdownDetailsResponse,
            Map<String, dynamic>
          >(shutdownDetails, (value) => value.toMap()),
      'upcomingMaintenance':
          pulumi.Input.mapInputValue<
            UpcomingMaintenanceResponse,
            Map<String, dynamic>
          >(upcomingMaintenance, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastInstanceTerminationDetails: pulumi.decodeObjectInput(
        map['lastInstanceTerminationDetails'],
        ResourceStatusLastInstanceTerminationDetailsResponse.fromMap,
      ),
      physicalHost: pulumi.decodeInput(
        map['physicalHost'],
        pulumi.decodeString,
      ),
      scheduling: pulumi.decodeObjectInput(
        map['scheduling'],
        ResourceStatusSchedulingResponse.fromMap,
      ),
      serviceIntegrationStatuses: pulumi.decodeInput(
        map['serviceIntegrationStatuses'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      shutdownDetails: pulumi.decodeObjectInput(
        map['shutdownDetails'],
        ResourceStatusShutdownDetailsResponse.fromMap,
      ),
      upcomingMaintenance: pulumi.decodeObjectInput(
        map['upcomingMaintenance'],
        UpcomingMaintenanceResponse.fromMap,
      ),
    );
  }
}
