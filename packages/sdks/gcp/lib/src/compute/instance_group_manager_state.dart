// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_group_manager_all_instances_config.dart';
import 'instance_group_manager_auto_healing_policies.dart';
import 'instance_group_manager_instance_lifecycle_policy.dart';
import 'instance_group_manager_named_port.dart';
import 'instance_group_manager_params.dart';
import 'instance_group_manager_resource_policies.dart';
import 'instance_group_manager_standby_policy.dart';
import 'instance_group_manager_stateful_disk.dart';
import 'instance_group_manager_stateful_external_ip.dart';
import 'instance_group_manager_stateful_internal_ip.dart';
import 'instance_group_manager_status.dart';
import 'instance_group_manager_target_size_policy.dart';
import 'instance_group_manager_update_policy.dart';
import 'instance_group_manager_version.dart';

/// Input properties used for looking up and filtering InstanceGroupManager resources.
class const InstanceGroupManagerState({
  /// Properties to set on all instances in the group. After setting
  /// allInstancesConfig on the group, you must update the group's instances to
  /// apply the configuration.
  final pulumi.Input<InstanceGroupManagerAllInstancesConfig?>?
  allInstancesConfig,

  /// The autohealing policies for this managed instance
  /// group. You can specify only one value. Structure is documented below. For more information, see the [official documentation](https://cloud.google.com/compute/docs/instance-groups/creating-groups-of-managed-instances#monitoring_groups).
  final pulumi.Input<InstanceGroupManagerAutoHealingPolicies?>?
  autoHealingPolicies,

  /// The base instance name to use for
  /// instances in this group. The value must be a valid
  /// [RFC1035](https://www.ietf.org/rfc/rfc1035.txt) name. Supported characters
  /// are lowercase letters, numbers, and hyphens (-). Instances are named by
  /// appending a hyphen and a random four-character string to the base instance
  /// name.
  final pulumi.Input<String?>? baseInstanceName,

  /// Creation timestamp in RFC3339 text format.
  final pulumi.Input<String?>? creationTimestamp,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed. If graceful shutdown is configured, the MIG waits for all instances to shut down gracefully before deletion.
  /// When set to "FORCE", deleting the resource is allowed, and graceful shutdown is skipped for instance deletion even if it's configured for the instances.
  ///
  /// - - -
  final pulumi.Input<String?>? deletionPolicy,

  /// An optional textual description of the instance
  /// group manager.
  final pulumi.Input<String?>? description,

  /// The fingerprint of the instance group manager.
  final pulumi.Input<String?>? fingerprint,

  /// The full URL of the instance group created by the manager.
  final pulumi.Input<String?>? instanceGroup,

  /// The unique identifier number for the resource. This identifier is defined by the server.
  final pulumi.Input<int?>? instanceGroupManagerId,

  /// The instance lifecycle policy for this managed instance group. Structure is documented below.
  final pulumi.Input<InstanceGroupManagerInstanceLifecyclePolicy?>?
  instanceLifecyclePolicy,

  /// Pagination behavior of the `listManagedInstances` API
  /// method for this managed instance group. Valid values are: `PAGELESS`, `PAGINATED`.
  /// If `PAGELESS` (default), Pagination is disabled for the group's `listManagedInstances` API method.
  /// `maxResults` and `pageToken` query parameters are ignored and all instances are returned in a single
  /// response. If `PAGINATED`, pagination is enabled, `maxResults` and `pageToken` query parameters are
  /// respected.
  final pulumi.Input<String?>? listManagedInstancesResults,

  /// The name of the instance group manager. Must be 1-63
  /// characters long and comply with
  /// [RFC1035](https://www.ietf.org/rfc/rfc1035.txt). Supported characters
  /// include lowercase letters, numbers, and hyphens.
  final pulumi.Input<String?>? name,

  /// The named port configuration. See the section below
  /// for details on configuration.
  final pulumi.Input<List<InstanceGroupManagerNamedPort>?>? namedPorts,
  final pulumi.Input<String?>? operation,

  /// ) Input only additional params for instance group manager creation. Structure is documented below. For more information, see [API](https://cloud.google.com/compute/docs/reference/rest/beta/instanceGroupManagers/insert).
  final pulumi.Input<InstanceGroupManagerParams?>? params,

  /// The ID of the project in which the resource belongs. If it
  /// is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Resource policies for this managed instance group. Structure is documented below.
  final pulumi.Input<InstanceGroupManagerResourcePolicies?>? resourcePolicies,

  /// The URL of the created resource.
  final pulumi.Input<String?>? selfLink,

  /// ) The service account to be used as credentials for all operations performed by the managed instance group on instances. The service account needs all permissions required to create and delete instances. By default, the service account {projectNumber}@cloudservices.gserviceaccount.com is used.
  final pulumi.Input<String?>? serviceAccount,

  /// The standby policy for stopped and suspended instances. Structure is documented below. For more information, see the [official documentation](https://cloud.google.com/compute/docs/instance-groups/suspended-and-stopped-vms-in-mig).
  final pulumi.Input<InstanceGroupManagerStandbyPolicy?>? standbyPolicy,

  /// Disks created on the instances that will be preserved on instance delete, update, etc. Structure is documented below. For more information see the [official documentation](https://cloud.google.com/compute/docs/instance-groups/configuring-stateful-disks-in-migs).
  final pulumi.Input<List<InstanceGroupManagerStatefulDisk>?>? statefulDisks,

  /// External network IPs assigned to the instances that will be preserved on instance delete, update, etc. This map is keyed with the network interface name. Structure is documented below.
  final pulumi.Input<List<InstanceGroupManagerStatefulExternalIp>?>?
  statefulExternalIps,

  /// Internal network IPs assigned to the instances that will be preserved on instance delete, update, etc. This map is keyed with the network interface name. Structure is documented below.
  final pulumi.Input<List<InstanceGroupManagerStatefulInternalIp>?>?
  statefulInternalIps,

  /// The status of this managed instance group.
  final pulumi.Input<List<InstanceGroupManagerStatus>?>? statuses,

  /// The full URL of all target pools to which new
  /// instances in the group are added. Updating the target pools attribute does
  /// not affect existing instances.
  final pulumi.Input<List<String>?>? targetPools,

  /// The target number of running instances for this managed
  /// instance group. This value will fight with autoscaler settings when set, and generally shouldn't be set
  /// when using one. If a value is required, such as to specify a creation-time target size for the MIG,
  /// `lifecycle.ignore_changes` can be used to prevent Terraform from modifying the value. Defaults to `0`.
  final pulumi.Input<int?>? targetSize,

  /// The policy that specifies how the MIG creates its VMs to achieve the target size. Structure is documented below.
  final pulumi.Input<List<InstanceGroupManagerTargetSizePolicy>?>?
  targetSizePolicies,

  /// The target number of stopped instances for this managed instance group.
  final pulumi.Input<int?>? targetStoppedSize,

  /// The target number of suspended instances for this managed instance group.
  final pulumi.Input<int?>? targetSuspendedSize,

  /// The update policy for this managed instance group. Structure is documented below. For more information, see the [official documentation](https://cloud.google.com/compute/docs/instance-groups/updating-managed-instance-groups) and [API](https://cloud.google.com/compute/docs/reference/rest/v1/instanceGroupManagers/patch).
  final pulumi.Input<InstanceGroupManagerUpdatePolicy?>? updatePolicy,

  /// Application versions managed by this instance group. Each
  /// version deals with a specific instance template, allowing canary release scenarios.
  /// Structure is documented below.
  final pulumi.Input<List<InstanceGroupManagerVersion>?>? versions,

  /// Whether to wait for all instances to be created/updated before
  /// returning. Note that if this is set to true and the operation does not succeed, this provider will
  /// continue trying until it times out.
  final pulumi.Input<bool?>? waitForInstances,

  /// When used with `waitForInstances` it specifies the status to wait for.
  /// When `STABLE` is specified this resource will wait until the instances are stable before returning. When `UPDATED` is
  /// set, it will wait for the version target to be reached and any per instance configs to be effective as well as all
  /// instances to be stable before returning. The possible values are `STABLE` and `UPDATED`
  final pulumi.Input<String?>? waitForInstancesStatus,

  /// The zone that instances in this group should be created
  /// in.
  ///
  /// - - -
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allInstancesConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceGroupManagerAllInstancesConfig,
            Map<String, dynamic>
          >(allInstancesConfig, (value) => value.toMap()),
      'autoHealingPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceGroupManagerAutoHealingPolicies,
            Map<String, dynamic>
          >(autoHealingPolicies, (value) => value.toMap()),
      'baseInstanceName': ?baseInstanceName,
      'creationTimestamp': ?creationTimestamp,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'fingerprint': ?fingerprint,
      'instanceGroup': ?instanceGroup,
      'instanceGroupManagerId': ?instanceGroupManagerId,
      'instanceLifecyclePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceGroupManagerInstanceLifecyclePolicy,
            Map<String, dynamic>
          >(instanceLifecyclePolicy, (value) => value.toMap()),
      'listManagedInstancesResults': ?listManagedInstancesResults,
      'name': ?name,
      'namedPorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceGroupManagerNamedPort>,
            List<Map<String, dynamic>>
          >(
            namedPorts,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceGroupManagerNamedPort,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'operation': ?operation,
      'params':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceGroupManagerParams,
            Map<String, dynamic>
          >(params, (value) => value.toMap()),
      'project': ?project,
      'resourcePolicies':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceGroupManagerResourcePolicies,
            Map<String, dynamic>
          >(resourcePolicies, (value) => value.toMap()),
      'selfLink': ?selfLink,
      'serviceAccount': ?serviceAccount,
      'standbyPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceGroupManagerStandbyPolicy,
            Map<String, dynamic>
          >(standbyPolicy, (value) => value.toMap()),
      'statefulDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceGroupManagerStatefulDisk>,
            List<Map<String, dynamic>>
          >(
            statefulDisks,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceGroupManagerStatefulDisk,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'statefulExternalIps':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceGroupManagerStatefulExternalIp>,
            List<Map<String, dynamic>>
          >(
            statefulExternalIps,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceGroupManagerStatefulExternalIp,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'statefulInternalIps':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceGroupManagerStatefulInternalIp>,
            List<Map<String, dynamic>>
          >(
            statefulInternalIps,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceGroupManagerStatefulInternalIp,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'statuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceGroupManagerStatus>,
            List<Map<String, dynamic>>
          >(
            statuses,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceGroupManagerStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetPools': ?targetPools,
      'targetSize': ?targetSize,
      'targetSizePolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceGroupManagerTargetSizePolicy>,
            List<Map<String, dynamic>>
          >(
            targetSizePolicies,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceGroupManagerTargetSizePolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetStoppedSize': ?targetStoppedSize,
      'targetSuspendedSize': ?targetSuspendedSize,
      'updatePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceGroupManagerUpdatePolicy,
            Map<String, dynamic>
          >(updatePolicy, (value) => value.toMap()),
      'versions':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceGroupManagerVersion>,
            List<Map<String, dynamic>>
          >(
            versions,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceGroupManagerVersion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'waitForInstances': ?waitForInstances,
      'waitForInstancesStatus': ?waitForInstancesStatus,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allInstancesConfig: pulumi.decodeOptionalObjectInput(
        map['allInstancesConfig'],
        InstanceGroupManagerAllInstancesConfig.fromMap,
      ),
      autoHealingPolicies: pulumi.decodeOptionalObjectInput(
        map['autoHealingPolicies'],
        InstanceGroupManagerAutoHealingPolicies.fromMap,
      ),
      baseInstanceName: pulumi.decodeOptionalInput(
        map['baseInstanceName'],
        pulumi.decodeString,
      ),
      creationTimestamp: pulumi.decodeOptionalInput(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      fingerprint: pulumi.decodeOptionalInput(
        map['fingerprint'],
        pulumi.decodeString,
      ),
      instanceGroup: pulumi.decodeOptionalInput(
        map['instanceGroup'],
        pulumi.decodeString,
      ),
      instanceGroupManagerId: pulumi.decodeOptionalInput(
        map['instanceGroupManagerId'],
        pulumi.decodeInt,
      ),
      instanceLifecyclePolicy: pulumi.decodeOptionalObjectInput(
        map['instanceLifecyclePolicy'],
        InstanceGroupManagerInstanceLifecyclePolicy.fromMap,
      ),
      listManagedInstancesResults: pulumi.decodeOptionalInput(
        map['listManagedInstancesResults'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namedPorts: pulumi.decodeOptionalInput(
        map['namedPorts'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceGroupManagerNamedPort.fromMap,
        ),
      ),
      operation: pulumi.decodeOptionalInput(
        map['operation'],
        pulumi.decodeString,
      ),
      params: pulumi.decodeOptionalObjectInput(
        map['params'],
        InstanceGroupManagerParams.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      resourcePolicies: pulumi.decodeOptionalObjectInput(
        map['resourcePolicies'],
        InstanceGroupManagerResourcePolicies.fromMap,
      ),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
      serviceAccount: pulumi.decodeOptionalInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      standbyPolicy: pulumi.decodeOptionalObjectInput(
        map['standbyPolicy'],
        InstanceGroupManagerStandbyPolicy.fromMap,
      ),
      statefulDisks: pulumi.decodeOptionalInput(
        map['statefulDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceGroupManagerStatefulDisk.fromMap,
        ),
      ),
      statefulExternalIps: pulumi.decodeOptionalInput(
        map['statefulExternalIps'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceGroupManagerStatefulExternalIp.fromMap,
        ),
      ),
      statefulInternalIps: pulumi.decodeOptionalInput(
        map['statefulInternalIps'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceGroupManagerStatefulInternalIp.fromMap,
        ),
      ),
      statuses: pulumi.decodeOptionalInput(
        map['statuses'],
        (value) =>
            pulumi.decodeObjectList(value, InstanceGroupManagerStatus.fromMap),
      ),
      targetPools: pulumi.decodeOptionalInput(
        map['targetPools'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetSize: pulumi.decodeOptionalInput(
        map['targetSize'],
        pulumi.decodeInt,
      ),
      targetSizePolicies: pulumi.decodeOptionalInput(
        map['targetSizePolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceGroupManagerTargetSizePolicy.fromMap,
        ),
      ),
      targetStoppedSize: pulumi.decodeOptionalInput(
        map['targetStoppedSize'],
        pulumi.decodeInt,
      ),
      targetSuspendedSize: pulumi.decodeOptionalInput(
        map['targetSuspendedSize'],
        pulumi.decodeInt,
      ),
      updatePolicy: pulumi.decodeOptionalObjectInput(
        map['updatePolicy'],
        InstanceGroupManagerUpdatePolicy.fromMap,
      ),
      versions: pulumi.decodeOptionalInput(
        map['versions'],
        (value) =>
            pulumi.decodeObjectList(value, InstanceGroupManagerVersion.fromMap),
      ),
      waitForInstances: pulumi.decodeOptionalInput(
        map['waitForInstances'],
        pulumi.decodeBool,
      ),
      waitForInstancesStatus: pulumi.decodeOptionalInput(
        map['waitForInstancesStatus'],
        pulumi.decodeString,
      ),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
