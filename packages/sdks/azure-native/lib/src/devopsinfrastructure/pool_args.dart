import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_dev_ops_organization_profile.dart';
import 'git_hub_organization_profile.dart';
import 'managed_service_identity.dart';
import 'stateful.dart';
import 'stateless_agent_profile.dart';
import 'vmss_fabric_profile.dart';

/// {@template pulumi_devopsinfrastructure_pool_args_doc}
/// The set of arguments for Pool.
/// {@endtemplate}
/// {@macro pulumi_devopsinfrastructure_pool_args_doc}
class const PoolArgs({
  /// Defines how the machine will be handled once it executed a job.
  required final pulumi.Input<dynamic> agentProfile,

  /// The resource id of the DevCenter Project the pool belongs to.
  required final pulumi.Input<String> devCenterProjectResourceId,

  /// Defines the type of fabric the agent will run on.
  required final pulumi.Input<VmssFabricProfile> fabricProfile,

  /// The managed service identities assigned to this resource.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Defines how many resources can there be created at any given time.
  required final pulumi.Input<int> maximumConcurrency,

  /// Defines the organization in which the pool will be used.
  required final pulumi.Input<dynamic> organizationProfile,

  /// Name of the pool. It needs to be globally unique.
  final pulumi.Input<String?>? poolName,

  /// The status of the current operation.
  final pulumi.Input<dynamic>? provisioningState,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  /// Typed view of [agentProfile].
  pulumi.Output<PoolArgsAgentProfileUnion> get agentProfileValue =>
      pulumi.decodeUnionInput<PoolArgsAgentProfileUnion>(
        agentProfile,
        PoolArgsAgentProfileUnion.fromValue,
      );

  /// Typed view of [organizationProfile].
  pulumi.Output<PoolArgsOrganizationProfileUnion>
  get organizationProfileValue =>
      pulumi.decodeUnionInput<PoolArgsOrganizationProfileUnion>(
        organizationProfile,
        PoolArgsOrganizationProfileUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentProfile': agentProfile,
      'devCenterProjectResourceId': devCenterProjectResourceId,
      'fabricProfile':
          pulumi.Input.mapInputValue<VmssFabricProfile, Map<String, dynamic>>(
            fabricProfile,
            (value) => value.toMap(),
          ),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'maximumConcurrency': maximumConcurrency,
      'organizationProfile': organizationProfile,
      'poolName': ?poolName,
      'provisioningState': ?provisioningState,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentProfile: pulumi.decodeInput(map['agentProfile'], (value) => value),
      devCenterProjectResourceId: pulumi.decodeInput(
        map['devCenterProjectResourceId'],
        pulumi.decodeString,
      ),
      fabricProfile: pulumi.decodeObjectInput(
        map['fabricProfile'],
        VmssFabricProfile.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maximumConcurrency: pulumi.decodeInput(
        map['maximumConcurrency'],
        pulumi.decodeInt,
      ),
      organizationProfile: pulumi.decodeInput(
        map['organizationProfile'],
        (value) => value,
      ),
      poolName: pulumi.decodeOptionalInput(
        map['poolName'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

/// Typed variants selected by the 'kind' wire property.
sealed class PoolArgsAgentProfileUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    PoolArgsAgentProfileUnion item => item,
    Stateful item => PoolArgsAgentProfileUnionAsStateful(item),
    StatelessAgentProfile item =>
      PoolArgsAgentProfileUnionAsStatelessAgentProfile(item),
    Map map => pulumi.decodeObject(map, PoolArgsAgentProfileUnion.fromMap),
    _ => throw FormatException('Invalid PoolArgsAgentProfileUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['kind']) {
    'Stateful' => PoolArgsAgentProfileUnionAsStateful(Stateful.fromMap(map)),
    'Stateless' => PoolArgsAgentProfileUnionAsStatelessAgentProfile(
      StatelessAgentProfile.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown PoolArgsAgentProfileUnion discriminator',
    ),
  };
}

final class const PoolArgsAgentProfileUnionAsStateful(final Stateful value)
    extends PoolArgsAgentProfileUnion {
  @override
  Map<String, dynamic> toMap() => {'kind': 'Stateful', ...value.toMap()};
}

final class const PoolArgsAgentProfileUnionAsStatelessAgentProfile(
  final StatelessAgentProfile value,
) extends PoolArgsAgentProfileUnion {
  @override
  Map<String, dynamic> toMap() => {'kind': 'Stateless', ...value.toMap()};
}

/// Typed variants selected by the 'kind' wire property.
sealed class PoolArgsOrganizationProfileUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    PoolArgsOrganizationProfileUnion item => item,
    AzureDevOpsOrganizationProfile item =>
      PoolArgsOrganizationProfileUnionAsAzureDevOpsOrganizationProfile(item),
    GitHubOrganizationProfile item =>
      PoolArgsOrganizationProfileUnionAsGitHubOrganizationProfile(item),
    Map map => pulumi.decodeObject(
      map,
      PoolArgsOrganizationProfileUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid PoolArgsOrganizationProfileUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['kind']) {
    'AzureDevOps' =>
      PoolArgsOrganizationProfileUnionAsAzureDevOpsOrganizationProfile(
        AzureDevOpsOrganizationProfile.fromMap(map),
      ),
    'GitHub' => PoolArgsOrganizationProfileUnionAsGitHubOrganizationProfile(
      GitHubOrganizationProfile.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown PoolArgsOrganizationProfileUnion discriminator',
    ),
  };
}

final class const PoolArgsOrganizationProfileUnionAsAzureDevOpsOrganizationProfile(
  final AzureDevOpsOrganizationProfile value,
) extends PoolArgsOrganizationProfileUnion {
  @override
  Map<String, dynamic> toMap() => {'kind': 'AzureDevOps', ...value.toMap()};
}

final class const PoolArgsOrganizationProfileUnionAsGitHubOrganizationProfile(
  final GitHubOrganizationProfile value,
) extends PoolArgsOrganizationProfileUnion {
  @override
  Map<String, dynamic> toMap() => {'kind': 'GitHub', ...value.toMap()};
}
