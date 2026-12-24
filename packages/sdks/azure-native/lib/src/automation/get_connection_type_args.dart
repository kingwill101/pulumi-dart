// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_automation_get_connection_type_args_doc}
/// Arguments for getConnectionType.
/// {@endtemplate}
/// {@macro pulumi_automation_get_connection_type_args_doc}
class const GetConnectionTypeArgs({
  /// The name of the automation account.
  required final pulumi.Input<String> automationAccountName,

  /// The name of connection type.
  required final pulumi.Input<String> connectionTypeName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': automationAccountName,
      'connectionTypeName': connectionTypeName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountName: pulumi.decodeInput(
        map['automationAccountName'],
        pulumi.decodeString,
      ),
      connectionTypeName: pulumi.decodeInput(
        map['connectionTypeName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
