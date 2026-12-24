// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_managed_dev_ops_pool_virtual_machine_scale_set_fabric_security_key_vault_management.dart';

class const GetManagedDevOpsPoolVirtualMachineScaleSetFabricSecurity({
  /// Whether the agent runs in interactive mode.
  required final pulumi.Input<bool> interactiveLogonEnabled,

  /// A `keyVaultManagement` block as defined below.
  required final pulumi.Input<
    List<
      GetManagedDevOpsPoolVirtualMachineScaleSetFabricSecurityKeyVaultManagement
    >
  >
  keyVaultManagements,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'interactiveLogonEnabled': interactiveLogonEnabled,
      'keyVaultManagements':
          pulumi.Input.mapInputValue<
            List<
              GetManagedDevOpsPoolVirtualMachineScaleSetFabricSecurityKeyVaultManagement
            >,
            List<Map<String, dynamic>>
          >(
            keyVaultManagements,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedDevOpsPoolVirtualMachineScaleSetFabricSecurityKeyVaultManagement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      interactiveLogonEnabled: pulumi.decodeInput(
        map['interactiveLogonEnabled'],
        pulumi.decodeBool,
      ),
      keyVaultManagements: pulumi.decodeInput(
        map['keyVaultManagements'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedDevOpsPoolVirtualMachineScaleSetFabricSecurityKeyVaultManagement
              .fromMap,
        ),
      ),
    );
  }
}
