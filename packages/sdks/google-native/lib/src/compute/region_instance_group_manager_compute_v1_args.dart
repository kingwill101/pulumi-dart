// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'distribution_policy_compute_v1.dart';
import 'instance_group_manager_auto_healing_policy_compute_v1.dart';
import 'instance_group_manager_instance_lifecycle_policy_compute_v1.dart';
import 'instance_group_manager_update_policy_compute_v1.dart';
import 'instance_group_manager_version_compute_v1.dart';
import 'named_port_compute_v1.dart';
import 'region_instance_group_manager_list_managed_instances_results_compute_v1.dart';
import 'stateful_policy_compute_v1.dart';

/// {@template pulumi_compute_v1_region_instance_group_manager_compute_v1_args_doc}
/// The set of arguments for RegionInstanceGroupManager.
/// {@endtemplate}
/// {@macro pulumi_compute_v1_region_instance_group_manager_compute_v1_args_doc}
class const RegionInstanceGroupManagerComputeV1Args({
  /// The autohealing policy for this managed instance group. You can specify only one value.
  final pulumi.Input<List<InstanceGroupManagerAutoHealingPolicyComputeV1>?>?
  autoHealingPolicies,

  /// The base instance name to use for instances in this group. The value must be 1-58 characters long. Instances are named by appending a hyphen and a random four-character string to the base instance name. The base instance name must comply with RFC1035.
  final pulumi.Input<String?>? baseInstanceName,

  /// An optional description of this resource.
  final pulumi.Input<String?>? description,

  /// Policy specifying the intended distribution of managed instances across zones in a regional managed instance group.
  final pulumi.Input<DistributionPolicyComputeV1?>? distributionPolicy,

  /// The repair policy for this managed instance group.
  final pulumi.Input<InstanceGroupManagerInstanceLifecyclePolicyComputeV1?>?
  instanceLifecyclePolicy,

  /// The URL of the instance template that is specified for this managed instance group. The group uses this template to create all new instances in the managed instance group. The templates for existing instances in the group do not change unless you run recreateInstances, run applyUpdatesToInstances, or set the group's updatePolicy.type to PROACTIVE.
  final pulumi.Input<String?>? instanceTemplate,

  /// Pagination behavior of the listManagedInstances API method for this managed instance group.
  final pulumi.Input<
    RegionInstanceGroupManagerListManagedInstancesResultsComputeV1?
  >?
  listManagedInstancesResults,

  /// The name of the managed instance group. The name must be 1-63 characters long, and comply with RFC1035.
  final pulumi.Input<String?>? name,

  /// Named ports configured for the Instance Groups complementary to this Instance Group Manager.
  final pulumi.Input<List<NamedPortComputeV1>?>? namedPorts,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> region,

  /// An optional request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported ( 00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,

  /// Stateful configuration for this Instanced Group Manager
  final pulumi.Input<StatefulPolicyComputeV1?>? statefulPolicy,

  /// The URLs for all TargetPool resources to which instances in the instanceGroup field are added. The target pools automatically apply to all of the instances in the managed instance group.
  final pulumi.Input<List<String>?>? targetPools,

  /// The target number of running instances for this managed instance group. You can reduce this number by using the instanceGroupManager deleteInstances or abandonInstances methods. Resizing the group also changes this number.
  final pulumi.Input<int?>? targetSize,

  /// The update policy for this managed instance group.
  final pulumi.Input<InstanceGroupManagerUpdatePolicyComputeV1?>? updatePolicy,

  /// Specifies the instance templates used by this managed instance group to create instances. Each version is defined by an instanceTemplate and a name. Every version can appear at most once per instance group. This field overrides the top-level instanceTemplate field. Read more about the relationships between these fields. Exactly one version must leave the targetSize field unset. That version will be applied to all remaining instances. For more information, read about canary updates.
  final pulumi.Input<List<InstanceGroupManagerVersionComputeV1>?>? versions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoHealingPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceGroupManagerAutoHealingPolicyComputeV1>,
            List<Map<String, dynamic>>
          >(
            autoHealingPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceGroupManagerAutoHealingPolicyComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'baseInstanceName': ?baseInstanceName,
      'description': ?description,
      'distributionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            DistributionPolicyComputeV1,
            Map<String, dynamic>
          >(distributionPolicy, (value) => value.toMap()),
      'instanceLifecyclePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceGroupManagerInstanceLifecyclePolicyComputeV1,
            Map<String, dynamic>
          >(instanceLifecyclePolicy, (value) => value.toMap()),
      'instanceTemplate': ?instanceTemplate,
      'listManagedInstancesResults':
          ?pulumi.Input.mapOptionalInputValue<
            RegionInstanceGroupManagerListManagedInstancesResultsComputeV1,
            String
          >(listManagedInstancesResults, (value) => value.wireValue),
      'name': ?name,
      'namedPorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<NamedPortComputeV1>,
            List<Map<String, dynamic>>
          >(
            namedPorts,
            (value) =>
                pulumi.Input.encodeList<
                  NamedPortComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'project': ?project,
      'region': region,
      'requestId': ?requestId,
      'statefulPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            StatefulPolicyComputeV1,
            Map<String, dynamic>
          >(statefulPolicy, (value) => value.toMap()),
      'targetPools': ?targetPools,
      'targetSize': ?targetSize,
      'updatePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceGroupManagerUpdatePolicyComputeV1,
            Map<String, dynamic>
          >(updatePolicy, (value) => value.toMap()),
      'versions':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceGroupManagerVersionComputeV1>,
            List<Map<String, dynamic>>
          >(
            versions,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceGroupManagerVersionComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoHealingPolicies: pulumi.decodeOptionalInput(
        map['autoHealingPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceGroupManagerAutoHealingPolicyComputeV1.fromMap,
        ),
      ),
      baseInstanceName: pulumi.decodeOptionalInput(
        map['baseInstanceName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      distributionPolicy: pulumi.decodeOptionalObjectInput(
        map['distributionPolicy'],
        DistributionPolicyComputeV1.fromMap,
      ),
      instanceLifecyclePolicy: pulumi.decodeOptionalObjectInput(
        map['instanceLifecyclePolicy'],
        InstanceGroupManagerInstanceLifecyclePolicyComputeV1.fromMap,
      ),
      instanceTemplate: pulumi.decodeOptionalInput(
        map['instanceTemplate'],
        pulumi.decodeString,
      ),
      listManagedInstancesResults: pulumi.decodeEnumOptionalInput(
        map['listManagedInstancesResults'],
        RegionInstanceGroupManagerListManagedInstancesResultsComputeV1
            .fromValue,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namedPorts: pulumi.decodeOptionalInput(
        map['namedPorts'],
        (value) => pulumi.decodeObjectList(value, NamedPortComputeV1.fromMap),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      statefulPolicy: pulumi.decodeOptionalObjectInput(
        map['statefulPolicy'],
        StatefulPolicyComputeV1.fromMap,
      ),
      targetPools: pulumi.decodeOptionalInput(
        map['targetPools'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetSize: pulumi.decodeOptionalInput(
        map['targetSize'],
        pulumi.decodeInt,
      ),
      updatePolicy: pulumi.decodeOptionalObjectInput(
        map['updatePolicy'],
        InstanceGroupManagerUpdatePolicyComputeV1.fromMap,
      ),
      versions: pulumi.decodeOptionalInput(
        map['versions'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceGroupManagerVersionComputeV1.fromMap,
        ),
      ),
    );
  }
}
