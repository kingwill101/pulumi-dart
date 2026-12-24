// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_vmworkload_protection_policy.dart';
import 'policy_vmworkload_settings.dart';

/// Input properties used for looking up and filtering PolicyVMWorkload resources.
class const PolicyVMWorkloadState({
  /// The name of the VM Workload Backup Policy. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// One or more `protectionPolicy` blocks as defined below.
  final pulumi.Input<List<PolicyVMWorkloadProtectionPolicy>?>?
  protectionPolicies,

  /// The name of the Recovery Services Vault to use. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? recoveryVaultName,

  /// The name of the resource group in which to create the VM Workload Backup Policy. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A `settings` block as defined below.
  final pulumi.Input<PolicyVMWorkloadSettings?>? settings,

  /// The VM Workload type for the Backup Policy. Possible values are `SQLDataBase` and `SAPHanaDatabase`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? workloadType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'protectionPolicies':
          ?pulumi.Input.mapOptionalInputValue<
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
      'recoveryVaultName': ?recoveryVaultName,
      'resourceGroupName': ?resourceGroupName,
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyVMWorkloadSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
      'workloadType': ?workloadType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      protectionPolicies: pulumi.decodeOptionalInput(
        map['protectionPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          PolicyVMWorkloadProtectionPolicy.fromMap,
        ),
      ),
      recoveryVaultName: pulumi.decodeOptionalInput(
        map['recoveryVaultName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        PolicyVMWorkloadSettings.fromMap,
      ),
      workloadType: pulumi.decodeOptionalInput(
        map['workloadType'],
        pulumi.decodeString,
      ),
    );
  }
}
