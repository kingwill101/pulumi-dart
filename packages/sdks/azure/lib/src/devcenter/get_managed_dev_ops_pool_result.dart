// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_managed_dev_ops_pool_azure_devops_organization.dart';
import 'get_managed_dev_ops_pool_identity.dart';
import 'get_managed_dev_ops_pool_stateful_agent.dart';
import 'get_managed_dev_ops_pool_stateless_agent.dart';
import 'get_managed_dev_ops_pool_virtual_machine_scale_set_fabric.dart';

/// Result data returned by getManagedDevOpsPool.
class const GetManagedDevOpsPoolResult({
  /// An `azureDevopsOrganization` block as defined below.
  final List<GetManagedDevOpsPoolAzureDevopsOrganization>?
  azureDevopsOrganizations,

  /// The ID of the Dev Center project.
  final String? devCenterProjectId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// An `identity` block as defined below.
  final List<GetManagedDevOpsPoolIdentity>? identities,

  /// The Azure Region where the Managed DevOps Pool exists.
  final String? location,

  /// The maximum number of agents that can be created.
  final int? maximumConcurrency,
  final String? name,
  final String? resourceGroupName,

  /// A `statefulAgent` block as defined below.
  final List<GetManagedDevOpsPoolStatefulAgent>? statefulAgents,

  /// A `statelessAgent` block as defined below.
  final List<GetManagedDevOpsPoolStatelessAgent>? statelessAgents,

  /// A mapping of tags assigned to the Managed DevOps Pool.
  final Map<String, String>? tags,

  /// A `virtualMachineScaleSetFabric` block as defined below.
  final List<GetManagedDevOpsPoolVirtualMachineScaleSetFabric>?
  virtualMachineScaleSetFabrics,

  /// The work folder for every agent in the pool.
  final String? workFolder,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureDevopsOrganizations': ?switch (azureDevopsOrganizations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetManagedDevOpsPoolAzureDevopsOrganization,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'devCenterProjectId': ?devCenterProjectId,
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetManagedDevOpsPoolIdentity,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'maximumConcurrency': ?maximumConcurrency,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'statefulAgents': ?switch (statefulAgents) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetManagedDevOpsPoolStatefulAgent,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'statelessAgents': ?switch (statelessAgents) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetManagedDevOpsPoolStatelessAgent,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tags': ?tags,
      'virtualMachineScaleSetFabrics': ?switch (virtualMachineScaleSetFabrics) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetManagedDevOpsPoolVirtualMachineScaleSetFabric,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'workFolder': ?workFolder,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureDevopsOrganizations: pulumi.decodeOptional(
        map['azureDevopsOrganizations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedDevOpsPoolAzureDevopsOrganization.fromMap,
        ),
      ),
      devCenterProjectId: pulumi.decodeOptional(
        map['devCenterProjectId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedDevOpsPoolIdentity.fromMap,
        ),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      maximumConcurrency: pulumi.decodeOptional(
        map['maximumConcurrency'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      statefulAgents: pulumi.decodeOptional(
        map['statefulAgents'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedDevOpsPoolStatefulAgent.fromMap,
        ),
      ),
      statelessAgents: pulumi.decodeOptional(
        map['statelessAgents'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedDevOpsPoolStatelessAgent.fromMap,
        ),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualMachineScaleSetFabrics: pulumi.decodeOptional(
        map['virtualMachineScaleSetFabrics'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedDevOpsPoolVirtualMachineScaleSetFabric.fromMap,
        ),
      ),
      workFolder: pulumi.decodeOptional(map['workFolder'], pulumi.decodeString),
    );
  }
}
