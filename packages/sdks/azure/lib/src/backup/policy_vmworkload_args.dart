// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_vmworkload_protection_policy.dart';
import 'policy_vmworkload_settings.dart';

/// {@template pulumi_backup_policy_vmworkload_policy_vmworkload_args_doc}
/// The set of arguments for PolicyVMWorkload.
/// {@endtemplate}
/// {@macro pulumi_backup_policy_vmworkload_policy_vmworkload_args_doc}
class const PolicyVMWorkloadArgs({
  /// The name of the VM Workload Backup Policy. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// One or more `protectionPolicy` blocks as defined below.
  required final pulumi.Input<List<PolicyVMWorkloadProtectionPolicy>>
  protectionPolicies,

  /// The name of the Recovery Services Vault to use. Changing this forces a new resource to be created.
  required final pulumi.Input<String> recoveryVaultName,

  /// The name of the resource group in which to create the VM Workload Backup Policy. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A `settings` block as defined below.
  required final pulumi.Input<PolicyVMWorkloadSettings> settings,

  /// The VM Workload type for the Backup Policy. Possible values are `SQLDataBase` and `SAPHanaDatabase`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> workloadType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'protectionPolicies':
          pulumi.Input.mapInputValue<
            List<PolicyVMWorkloadProtectionPolicy>,
            List<Map<String, dynamic>>
          >(
            protectionPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyVMWorkloadProtectionPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'recoveryVaultName': recoveryVaultName,
      'resourceGroupName': resourceGroupName,
      'settings':
          pulumi.Input.mapInputValue<
            PolicyVMWorkloadSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
      'workloadType': workloadType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      protectionPolicies: pulumi.decodeInput(
        map['protectionPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          PolicyVMWorkloadProtectionPolicy.fromMap,
        ),
      ),
      recoveryVaultName: pulumi.decodeInput(
        map['recoveryVaultName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      settings: pulumi.decodeObjectInput(
        map['settings'],
        PolicyVMWorkloadSettings.fromMap,
      ),
      workloadType: pulumi.decodeInput(
        map['workloadType'],
        pulumi.decodeString,
      ),
    );
  }
}
