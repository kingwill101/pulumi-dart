// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_dev_ops_pool_azure_devops_organization.dart';
import 'managed_dev_ops_pool_identity.dart';
import 'managed_dev_ops_pool_stateful_agent.dart';
import 'managed_dev_ops_pool_stateless_agent.dart';
import 'managed_dev_ops_pool_virtual_machine_scale_set_fabric.dart';

/// {@template pulumi_devcenter_managed_dev_ops_pool_managed_dev_ops_pool_args_doc}
/// The set of arguments for ManagedDevOpsPool.
/// {@endtemplate}
/// {@macro pulumi_devcenter_managed_dev_ops_pool_managed_dev_ops_pool_args_doc}
class const ManagedDevOpsPoolArgs({
  /// An `azureDevopsOrganization` block as defined below.
  required final pulumi.Input<ManagedDevOpsPoolAzureDevopsOrganization>
  azureDevopsOrganization,

  /// The ID of the Dev Center project.
  required final pulumi.Input<String> devCenterProjectId,

  /// An `identity` block as defined below.
  final pulumi.Input<ManagedDevOpsPoolIdentity?>? identity,

  /// The Azure Region where the Managed DevOps Pool should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Defines how many resources can there be created at any given time. Possible values range between `1` and `10000`.
  required final pulumi.Input<int> maximumConcurrency,

  /// The name which should be used for this Managed DevOps Pool. The name must be between 3 and 44 characters, can only include alphanumeric characters, periods (`.`) and hyphens (`-`), must start with an alphanumeric character and cannot end with a period (`.`). Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the Managed DevOps Pool should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A `statefulAgent` block as defined below.
  final pulumi.Input<ManagedDevOpsPoolStatefulAgent?>? statefulAgent,

  /// A `statelessAgent` block as defined below.
  ///
  /// &gt; **Note:** Exactly one of `statefulAgent` or `statelessAgent` must be specified.
  final pulumi.Input<ManagedDevOpsPoolStatelessAgent?>? statelessAgent,

  /// A mapping of tags which should be assigned to the Managed DevOps Pool.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A `virtualMachineScaleSetFabric` block as defined below.
  required final pulumi.Input<ManagedDevOpsPoolVirtualMachineScaleSetFabric>
  virtualMachineScaleSetFabric,

  /// Specifies the work folder for every agent in the pool.
  final pulumi.Input<String?>? workFolder,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureDevopsOrganization':
          pulumi.Input.mapInputValue<
            ManagedDevOpsPoolAzureDevopsOrganization,
            Map<String, dynamic>
          >(azureDevopsOrganization, (value) => value.toMap()),
      'devCenterProjectId': devCenterProjectId,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedDevOpsPoolIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'maximumConcurrency': maximumConcurrency,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'statefulAgent':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedDevOpsPoolStatefulAgent,
            Map<String, dynamic>
          >(statefulAgent, (value) => value.toMap()),
      'statelessAgent':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedDevOpsPoolStatelessAgent,
            Map<String, dynamic>
          >(statelessAgent, (value) => value.toMap()),
      'tags': ?tags,
      'virtualMachineScaleSetFabric':
          pulumi.Input.mapInputValue<
            ManagedDevOpsPoolVirtualMachineScaleSetFabric,
            Map<String, dynamic>
          >(virtualMachineScaleSetFabric, (value) => value.toMap()),
      'workFolder': ?workFolder,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureDevopsOrganization: pulumi.decodeObjectInput(
        map['azureDevopsOrganization'],
        ManagedDevOpsPoolAzureDevopsOrganization.fromMap,
      ),
      devCenterProjectId: pulumi.decodeInput(
        map['devCenterProjectId'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedDevOpsPoolIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maximumConcurrency: pulumi.decodeInput(
        map['maximumConcurrency'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      statefulAgent: pulumi.decodeOptionalObjectInput(
        map['statefulAgent'],
        ManagedDevOpsPoolStatefulAgent.fromMap,
      ),
      statelessAgent: pulumi.decodeOptionalObjectInput(
        map['statelessAgent'],
        ManagedDevOpsPoolStatelessAgent.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualMachineScaleSetFabric: pulumi.decodeObjectInput(
        map['virtualMachineScaleSetFabric'],
        ManagedDevOpsPoolVirtualMachineScaleSetFabric.fromMap,
      ),
      workFolder: pulumi.decodeOptionalInput(
        map['workFolder'],
        pulumi.decodeString,
      ),
    );
  }
}
