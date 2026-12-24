// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkcloud_get_console_args_doc}
/// Arguments for getConsole.
/// {@endtemplate}
/// {@macro pulumi_networkcloud_get_console_args_doc}
class const GetConsoleArgs({
  /// The name of the virtual machine console.
  required final pulumi.Input<String> consoleName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the virtual machine.
  required final pulumi.Input<String> virtualMachineName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consoleName': consoleName,
      'resourceGroupName': resourceGroupName,
      'virtualMachineName': virtualMachineName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consoleName: pulumi.decodeInput(map['consoleName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      virtualMachineName: pulumi.decodeInput(
        map['virtualMachineName'],
        pulumi.decodeString,
      ),
    );
  }
}
