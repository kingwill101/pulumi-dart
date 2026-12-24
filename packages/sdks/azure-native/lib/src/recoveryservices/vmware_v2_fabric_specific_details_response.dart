// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'process_server_details_response.dart';

/// VMwareV2 fabric specific details.
class const VMwareV2FabricSpecificDetailsResponse({
  /// Gets the class type. Overridden in derived classes.
  /// Expected value is 'VMwareV2'.
  required final pulumi.Input<String> instanceType,

  /// The Migration solution ARM Id.
  required final pulumi.Input<String> migrationSolutionId,

  /// The ARM Id of the physical site.
  required final pulumi.Input<String> physicalSiteId,

  /// The list of process servers.
  required final pulumi.Input<List<ProcessServerDetailsResponse>>
  processServers,

  /// The service container Id.
  required final pulumi.Input<String> serviceContainerId,

  /// The service endpoint.
  required final pulumi.Input<String> serviceEndpoint,

  /// The service resource Id.
  required final pulumi.Input<String> serviceResourceId,

  /// The ARM Id of the VMware site.
  required final pulumi.Input<String> vmwareSiteId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceType': instanceType,
      'migrationSolutionId': migrationSolutionId,
      'physicalSiteId': physicalSiteId,
      'processServers':
          pulumi.Input.mapInputValue<
            List<ProcessServerDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            processServers,
            (value) =>
                pulumi.Input.encodeList<
                  ProcessServerDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceContainerId': serviceContainerId,
      'serviceEndpoint': serviceEndpoint,
      'serviceResourceId': serviceResourceId,
      'vmwareSiteId': vmwareSiteId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      migrationSolutionId: pulumi.decodeInput(
        map['migrationSolutionId'],
        pulumi.decodeString,
      ),
      physicalSiteId: pulumi.decodeInput(
        map['physicalSiteId'],
        pulumi.decodeString,
      ),
      processServers: pulumi.decodeInput(
        map['processServers'],
        (value) => pulumi.decodeObjectList(
          value,
          ProcessServerDetailsResponse.fromMap,
        ),
      ),
      serviceContainerId: pulumi.decodeInput(
        map['serviceContainerId'],
        pulumi.decodeString,
      ),
      serviceEndpoint: pulumi.decodeInput(
        map['serviceEndpoint'],
        pulumi.decodeString,
      ),
      serviceResourceId: pulumi.decodeInput(
        map['serviceResourceId'],
        pulumi.decodeString,
      ),
      vmwareSiteId: pulumi.decodeInput(
        map['vmwareSiteId'],
        pulumi.decodeString,
      ),
    );
  }
}
