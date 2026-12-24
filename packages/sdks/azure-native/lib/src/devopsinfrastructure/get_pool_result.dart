import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_dev_ops_organization_profile_response.dart';
import 'git_hub_organization_profile_response.dart';
import 'managed_service_identity_response.dart';
import 'stateful_response.dart';
import 'stateless_agent_profile_response.dart';
import 'system_data_response.dart';
import 'vmss_fabric_profile_response.dart';

/// Result data returned by getPool.
class const GetPoolResult({
  /// Defines how the machine will be handled once it executed a job.
  final dynamic agentProfile,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The resource id of the DevCenter Project the pool belongs to.
  final String? devCenterProjectResourceId,

  /// Defines the type of fabric the agent will run on.
  final VmssFabricProfileResponse? fabricProfile,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The managed service identities assigned to this resource.
  final ManagedServiceIdentityResponse? identity,

  /// The geo-location where the resource lives
  final String? location,

  /// Defines how many resources can there be created at any given time.
  final int? maximumConcurrency,

  /// The name of the resource
  final String? name,

  /// Defines the organization in which the pool will be used.
  final dynamic organizationProfile,

  /// The status of the current operation.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [agentProfile].
  GetPoolResultAgentProfileUnion? get agentProfileValue => pulumi
      .decodeOptional(agentProfile, GetPoolResultAgentProfileUnion.fromValue);

  /// Typed view of [organizationProfile].
  GetPoolResultOrganizationProfileUnion? get organizationProfileValue =>
      pulumi.decodeOptional(
        organizationProfile,
        GetPoolResultOrganizationProfileUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentProfile': ?agentProfile,
      'azureApiVersion': ?azureApiVersion,
      'devCenterProjectResourceId': ?devCenterProjectResourceId,
      'fabricProfile': ?fabricProfile?.toMap(),
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'maximumConcurrency': ?maximumConcurrency,
      'name': ?name,
      'organizationProfile': ?organizationProfile,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentProfile: pulumi.decodeOptional(
        map['agentProfile'],
        (value) => value,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      devCenterProjectResourceId: pulumi.decodeOptional(
        map['devCenterProjectResourceId'],
        pulumi.decodeString,
      ),
      fabricProfile: pulumi.decodeNullableObject(
        map['fabricProfile'],
        VmssFabricProfileResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      maximumConcurrency: pulumi.decodeOptional(
        map['maximumConcurrency'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      organizationProfile: pulumi.decodeOptional(
        map['organizationProfile'],
        (value) => value,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'kind' wire property.
sealed class GetPoolResultAgentProfileUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetPoolResultAgentProfileUnion item => item,
    StatefulResponse item => GetPoolResultAgentProfileUnionAsStatefulResponse(
      item,
    ),
    StatelessAgentProfileResponse item =>
      GetPoolResultAgentProfileUnionAsStatelessAgentProfileResponse(item),
    Map map => pulumi.decodeObject(map, GetPoolResultAgentProfileUnion.fromMap),
    _ => throw FormatException('Invalid GetPoolResultAgentProfileUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['kind']) {
    'Stateful' => GetPoolResultAgentProfileUnionAsStatefulResponse(
      StatefulResponse.fromMap(map),
    ),
    'Stateless' =>
      GetPoolResultAgentProfileUnionAsStatelessAgentProfileResponse(
        StatelessAgentProfileResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetPoolResultAgentProfileUnion discriminator',
    ),
  };
}

final class const GetPoolResultAgentProfileUnionAsStatefulResponse(
  final StatefulResponse value,
) extends GetPoolResultAgentProfileUnion {
  @override
  Map<String, dynamic> toMap() => {'kind': 'Stateful', ...value.toMap()};
}

final class const GetPoolResultAgentProfileUnionAsStatelessAgentProfileResponse(
  final StatelessAgentProfileResponse value,
) extends GetPoolResultAgentProfileUnion {
  @override
  Map<String, dynamic> toMap() => {'kind': 'Stateless', ...value.toMap()};
}

/// Typed variants selected by the 'kind' wire property.
sealed class GetPoolResultOrganizationProfileUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetPoolResultOrganizationProfileUnion item => item,
    AzureDevOpsOrganizationProfileResponse item =>
      GetPoolResultOrganizationProfileUnionAsAzureDevOpsOrganizationProfileResponse(
        item,
      ),
    GitHubOrganizationProfileResponse item =>
      GetPoolResultOrganizationProfileUnionAsGitHubOrganizationProfileResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetPoolResultOrganizationProfileUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetPoolResultOrganizationProfileUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['kind']) {
    'AzureDevOps' =>
      GetPoolResultOrganizationProfileUnionAsAzureDevOpsOrganizationProfileResponse(
        AzureDevOpsOrganizationProfileResponse.fromMap(map),
      ),
    'GitHub' =>
      GetPoolResultOrganizationProfileUnionAsGitHubOrganizationProfileResponse(
        GitHubOrganizationProfileResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetPoolResultOrganizationProfileUnion discriminator',
    ),
  };
}

final class const GetPoolResultOrganizationProfileUnionAsAzureDevOpsOrganizationProfileResponse(
  final AzureDevOpsOrganizationProfileResponse value,
) extends GetPoolResultOrganizationProfileUnion {
  @override
  Map<String, dynamic> toMap() => {'kind': 'AzureDevOps', ...value.toMap()};
}

final class const GetPoolResultOrganizationProfileUnionAsGitHubOrganizationProfileResponse(
  final GitHubOrganizationProfileResponse value,
) extends GetPoolResultOrganizationProfileUnion {
  @override
  Map<String, dynamic> toMap() => {'kind': 'GitHub', ...value.toMap()};
}
