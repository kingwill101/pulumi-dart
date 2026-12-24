// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_endpoint_connection_migrate_projects_controller_migrate_project_response.dart';
import 'project_summary_response.dart';

/// Properties of a migrate project.
class const MigrateProjectPropertiesMigrateProjectsControllerMigrateProjectResponse({
  /// Last summary refresh time.
  required final pulumi.Input<String> lastSummaryRefreshedTime,

  /// Gets the private endpoint connections.
  required final pulumi.Input<
    List<
      PrivateEndpointConnectionMigrateProjectsControllerMigrateProjectResponse
    >
  >
  privateEndpointConnections,

  /// Gets or sets the state of public network access.
  final pulumi.Input<String?>? publicNetworkAccess,

  /// Refresh summary state.
  required final pulumi.Input<String> refreshSummaryState,

  /// Register tools inside project.
  required final pulumi.Input<List<String>> registeredTools,

  /// Service endpoint.
  final pulumi.Input<String?>? serviceEndpoint,

  /// Project summary.
  required final pulumi.Input<Map<String, ProjectSummaryResponse>> summary,

  /// Utility storage account id.
  final pulumi.Input<String?>? utilityStorageAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastSummaryRefreshedTime': lastSummaryRefreshedTime,
      'privateEndpointConnections':
          pulumi.Input.mapInputValue<
            List<
              PrivateEndpointConnectionMigrateProjectsControllerMigrateProjectResponse
            >,
            List<Map<String, dynamic>>
          >(
            privateEndpointConnections,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateEndpointConnectionMigrateProjectsControllerMigrateProjectResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'publicNetworkAccess': ?publicNetworkAccess,
      'refreshSummaryState': refreshSummaryState,
      'registeredTools': registeredTools,
      'serviceEndpoint': ?serviceEndpoint,
      'summary':
          pulumi.Input.mapInputValue<
            Map<String, ProjectSummaryResponse>,
            Map<String, Map<String, dynamic>>
          >(
            summary,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ProjectSummaryResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'utilityStorageAccountId': ?utilityStorageAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastSummaryRefreshedTime: pulumi.decodeInput(
        map['lastSummaryRefreshedTime'],
        pulumi.decodeString,
      ),
      privateEndpointConnections: pulumi.decodeInput(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointConnectionMigrateProjectsControllerMigrateProjectResponse
              .fromMap,
        ),
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      refreshSummaryState: pulumi.decodeInput(
        map['refreshSummaryState'],
        pulumi.decodeString,
      ),
      registeredTools: pulumi.decodeInput(
        map['registeredTools'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serviceEndpoint: pulumi.decodeOptionalInput(
        map['serviceEndpoint'],
        pulumi.decodeString,
      ),
      summary: pulumi.decodeInput(
        map['summary'],
        (value) =>
            pulumi.decodeObjectMap(value, ProjectSummaryResponse.fromMap),
      ),
      utilityStorageAccountId: pulumi.decodeOptionalInput(
        map['utilityStorageAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
