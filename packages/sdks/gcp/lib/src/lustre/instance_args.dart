// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_access_rules_options.dart';
import 'instance_dynamic_tier_options.dart';
import 'instance_maintenance_policy.dart';

/// {@template pulumi_lustre_instance_instance_args_doc}
/// The set of arguments for Instance.
/// {@endtemplate}
/// {@macro pulumi_lustre_instance_instance_args_doc}
class const InstanceArgs({
  /// IP-based access rules for the Managed Lustre instance. These options
  /// define the root user squash configuration.
  /// Structure is documented below.
  final pulumi.Input<InstanceAccessRulesOptions?>? accessRulesOptions,

  /// The storage capacity of the instance in gibibytes (GiB). Allowed values
  /// are from `9000` to `7632000`, depending on the `perUnitStorageThroughput`.
  /// See [Performance tiers and maximum storage
  /// capacities](https://cloud.google.com/managed-lustre/docs/create-instance#performance-tiers)
  /// for specific minimums, maximums, and step sizes for each performance tier.
  required final pulumi.Input<String> capacityGib,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// A user-readable description of the instance.
  final pulumi.Input<String?>? description,

  /// Dynamic tier options for a Managed Lustre instance.
  /// Structure is documented below.
  final pulumi.Input<InstanceDynamicTierOptions?>? dynamicTierOptions,

  /// The filesystem name for this instance. This name is used by client-side
  /// tools, including when mounting the instance. Must be eight characters or
  /// less and can only contain letters and numbers.
  required final pulumi.Input<String> filesystem,

  /// Indicates whether you want to enable support for GKE clients. By default,
  /// GKE clients are not supported.
  final pulumi.Input<bool?>? gkeSupportEnabled,

  /// The name of the Managed Lustre instance.
  /// * Must contain only lowercase letters, numbers, and hyphens.
  /// * Must start with a letter.
  /// * Must be between 1-63 characters.
  /// * Must end with a number or a letter.
  required final pulumi.Input<String> instanceId,

  /// The Cloud KMS key name to use for data encryption.
  /// If not set, the instance will use Google-managed encryption keys.
  /// If set, the instance will use customer-managed encryption keys.
  /// The key must be in the same region as the instance.
  /// The key format is:
  /// projects/{project}/locations/{location}/keyRings/{key_ring}/cryptoKeys/{key}
  final pulumi.Input<String?>? kmsKey,

  /// Labels as key value pairs.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// Defines a maintenance policy for a resource.
  /// Structure is documented below.
  final pulumi.Input<InstanceMaintenancePolicy?>? maintenancePolicy,

  /// The full name of the VPC network to which the instance is connected.
  /// Must be in the format
  /// `projects/{project_id}/global/networks/{network_name}`.
  required final pulumi.Input<String> network,

  /// The throughput of the instance in MBps per TiB. Valid values are 125, 250,
  /// 500, 1000.
  /// See [Performance tiers and maximum storage
  /// capacities](https://cloud.google.com/managed-lustre/docs/create-instance#performance-tiers)
  /// for more information.
  /// If the instance is using the Dynamic tier, this field must not be set or
  /// must be set to zero.
  final pulumi.Input<String?>? perUnitStorageThroughput,

  /// The placement policy name for the instance in the format of
  /// projects/{project}/locations/{location}/resourcePolicies/{resource_policy}
  final pulumi.Input<String?>? placementPolicy,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The version to upgrade this instance to. Set this to the value reported in
  /// `availableVersion`, or to `latest` to move to the newest version available
  /// at the time of the upgrade.
  /// This field cannot be set when the instance is created; new instances are
  /// always provisioned from the current release. It also cannot be changed in
  /// the same operation as `capacityGib` or `maintenancePolicy`, and the
  /// instance must be ACTIVE and outside of the hour preceding a scheduled
  /// maintenance window.
  /// The API clears this field once the upgrade finishes, so it always reads
  /// back as empty on an idle instance.
  final pulumi.Input<String?>? targetVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessRulesOptions':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceAccessRulesOptions,
            Map<String, dynamic>
          >(accessRulesOptions, (value) => value.toMap()),
      'capacityGib': capacityGib,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'dynamicTierOptions':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceDynamicTierOptions,
            Map<String, dynamic>
          >(dynamicTierOptions, (value) => value.toMap()),
      'filesystem': filesystem,
      'gkeSupportEnabled': ?gkeSupportEnabled,
      'instanceId': instanceId,
      'kmsKey': ?kmsKey,
      'labels': ?labels,
      'location': location,
      'maintenancePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceMaintenancePolicy,
            Map<String, dynamic>
          >(maintenancePolicy, (value) => value.toMap()),
      'network': network,
      'perUnitStorageThroughput': ?perUnitStorageThroughput,
      'placementPolicy': ?placementPolicy,
      'project': ?project,
      'targetVersion': ?targetVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessRulesOptions: pulumi.decodeOptionalObjectInput(
        map['accessRulesOptions'],
        InstanceAccessRulesOptions.fromMap,
      ),
      capacityGib: pulumi.decodeInput(map['capacityGib'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      dynamicTierOptions: pulumi.decodeOptionalObjectInput(
        map['dynamicTierOptions'],
        InstanceDynamicTierOptions.fromMap,
      ),
      filesystem: pulumi.decodeInput(map['filesystem'], pulumi.decodeString),
      gkeSupportEnabled: pulumi.decodeOptionalInput(
        map['gkeSupportEnabled'],
        pulumi.decodeBool,
      ),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      kmsKey: pulumi.decodeOptionalInput(map['kmsKey'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      maintenancePolicy: pulumi.decodeOptionalObjectInput(
        map['maintenancePolicy'],
        InstanceMaintenancePolicy.fromMap,
      ),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      perUnitStorageThroughput: pulumi.decodeOptionalInput(
        map['perUnitStorageThroughput'],
        pulumi.decodeString,
      ),
      placementPolicy: pulumi.decodeOptionalInput(
        map['placementPolicy'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      targetVersion: pulumi.decodeOptionalInput(
        map['targetVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
