// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'additional_workspaces_properties_response.dart';
import 'recommendation_configuration_properties_response.dart';
import 'system_data_response.dart';
import 'user_defined_resources_properties_response.dart';

/// Result data returned by getIotSecuritySolution.
class GetIotSecuritySolutionResult {
  /// List of additional workspaces
  final List<AdditionalWorkspacesPropertiesResponse>? additionalWorkspaces;

  /// List of resources that were automatically discovered as relevant to the security solution.
  final List<String>? autoDiscoveredResources;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Disabled data sources. Disabling these data sources compromises the system.
  final List<String>? disabledDataSources;

  /// Resource display name.
  final String? displayName;

  /// List of additional options for exporting to workspace data.
  final List<String>? export;

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;

  /// IoT Hub resource IDs
  final List<String>? iotHubs;

  /// The geo-location where the resource lives
  final String? location;

  /// The name of the resource
  final String? name;

  /// List of the configuration status for each recommendation type.
  final List<RecommendationConfigurationPropertiesResponse>?
  recommendationsConfiguration;

  /// Status of the IoT Security solution.
  final String? status;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Unmasked IP address logging status
  final String? unmaskedIpLoggingStatus;

  /// Properties of the IoT Security solution's user defined resources.
  final UserDefinedResourcesPropertiesResponse? userDefinedResources;

  /// Workspace resource ID
  final String? workspace;

  /// Creates a new [GetIotSecuritySolutionResult].
  /// [additionalWorkspaces] List of additional workspaces
  /// [autoDiscoveredResources] List of resources that were automatically discovered as relevant to the security solution.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [disabledDataSources] Disabled data sources. Disabling these data sources compromises the system.
  /// [displayName] Resource display name.
  /// [export] List of additional options for exporting to workspace data.
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [iotHubs] IoT Hub resource IDs
  /// [location] The geo-location where the resource lives
  /// [name] The name of the resource
  /// [recommendationsConfiguration] List of the configuration status for each recommendation type.
  /// [status] Status of the IoT Security solution.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] Resource tags.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  /// [unmaskedIpLoggingStatus] Unmasked IP address logging status
  /// [userDefinedResources] Properties of the IoT Security solution's user defined resources.
  /// [workspace] Workspace resource ID
  new({
    this.additionalWorkspaces,
    this.autoDiscoveredResources,
    this.azureApiVersion,
    this.disabledDataSources,
    this.displayName,
    this.export,
    this.id,
    this.iotHubs,
    this.location,
    this.name,
    this.recommendationsConfiguration,
    String? status,
    this.systemData,
    this.tags,
    this.type,
    String? unmaskedIpLoggingStatus,
    this.userDefinedResources,
    this.workspace,
  }) : status = status ?? 'Enabled',
       unmaskedIpLoggingStatus = unmaskedIpLoggingStatus ?? 'Disabled';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalWorkspaces': ?switch (additionalWorkspaces) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            AdditionalWorkspacesPropertiesResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'autoDiscoveredResources': ?autoDiscoveredResources,
      'azureApiVersion': ?azureApiVersion,
      'disabledDataSources': ?disabledDataSources,
      'displayName': ?displayName,
      'export': ?export,
      'id': ?id,
      'iotHubs': ?iotHubs,
      'location': ?location,
      'name': ?name,
      'recommendationsConfiguration': ?switch (recommendationsConfiguration) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            RecommendationConfigurationPropertiesResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'status': ?status,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'unmaskedIpLoggingStatus': ?unmaskedIpLoggingStatus,
      'userDefinedResources': ?userDefinedResources?.toMap(),
      'workspace': ?workspace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalWorkspaces: pulumi.decodeOptional(
        map['additionalWorkspaces'],
        (value) => pulumi.decodeObjectList(
          value,
          AdditionalWorkspacesPropertiesResponse.fromMap,
        ),
      ),
      autoDiscoveredResources: pulumi.decodeOptional(
        map['autoDiscoveredResources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      disabledDataSources: pulumi.decodeOptional(
        map['disabledDataSources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      export: pulumi.decodeOptional(
        map['export'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      iotHubs: pulumi.decodeOptional(
        map['iotHubs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      recommendationsConfiguration: pulumi.decodeOptional(
        map['recommendationsConfiguration'],
        (value) => pulumi.decodeObjectList(
          value,
          RecommendationConfigurationPropertiesResponse.fromMap,
        ),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      unmaskedIpLoggingStatus: pulumi.decodeOptional(
        map['unmaskedIpLoggingStatus'],
        pulumi.decodeString,
      ),
      userDefinedResources: pulumi.decodeNullableObject(
        map['userDefinedResources'],
        UserDefinedResourcesPropertiesResponse.fromMap,
      ),
      workspace: pulumi.decodeOptional(map['workspace'], pulumi.decodeString),
    );
  }
}
