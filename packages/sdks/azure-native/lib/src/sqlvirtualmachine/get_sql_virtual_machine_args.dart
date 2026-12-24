// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sqlvirtualmachine_get_sql_virtual_machine_args_doc}
/// Arguments for getSqlVirtualMachine.
/// {@endtemplate}
/// {@macro pulumi_sqlvirtualmachine_get_sql_virtual_machine_args_doc}
class const GetSqlVirtualMachineArgs({
  /// The child resources to include in the response.
  final pulumi.Input<String?>? expand,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the SQL virtual machine.
  required final pulumi.Input<String> sqlVirtualMachineName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expand': ?expand,
      'resourceGroupName': resourceGroupName,
      'sqlVirtualMachineName': sqlVirtualMachineName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sqlVirtualMachineName: pulumi.decodeInput(
        map['sqlVirtualMachineName'],
        pulumi.decodeString,
      ),
    );
  }
}
