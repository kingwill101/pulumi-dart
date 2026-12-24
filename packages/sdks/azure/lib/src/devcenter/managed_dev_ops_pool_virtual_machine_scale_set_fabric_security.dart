// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_dev_ops_pool_virtual_machine_scale_set_fabric_security_key_vault_management.dart';

class const ManagedDevOpsPoolVirtualMachineScaleSetFabricSecurity({
  /// Specifies whether the agent should run in interactive mode. Defaults to `false`.
  final pulumi.Input<bool?>? interactiveLogonEnabled,

  /// A `keyVaultManagement` block as defined below.
  final pulumi.Input<
    ManagedDevOpsPoolVirtualMachineScaleSetFabricSecurityKeyVaultManagement?
  >?
  keyVaultManagement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'interactiveLogonEnabled': ?interactiveLogonEnabled,
      'keyVaultManagement':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedDevOpsPoolVirtualMachineScaleSetFabricSecurityKeyVaultManagement,
            Map<String, dynamic>
          >(keyVaultManagement, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      interactiveLogonEnabled: pulumi.decodeOptionalInput(
        map['interactiveLogonEnabled'],
        pulumi.decodeBool,
      ),
      keyVaultManagement: pulumi.decodeOptionalObjectInput(
        map['keyVaultManagement'],
        ManagedDevOpsPoolVirtualMachineScaleSetFabricSecurityKeyVaultManagement
            .fromMap,
      ),
    );
  }
}
