// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_automation_get_package_args_doc}
/// Arguments for getPackage.
/// {@endtemplate}
/// {@macro pulumi_automation_get_package_args_doc}
class const GetPackageArgs({
  /// The name of the automation account.
  required final pulumi.Input<String> automationAccountName,

  /// The Package name.
  required final pulumi.Input<String> packageName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Runtime Environment.
  required final pulumi.Input<String> runtimeEnvironmentName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': automationAccountName,
      'packageName': packageName,
      'resourceGroupName': resourceGroupName,
      'runtimeEnvironmentName': runtimeEnvironmentName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountName: pulumi.decodeInput(
        map['automationAccountName'],
        pulumi.decodeString,
      ),
      packageName: pulumi.decodeInput(map['packageName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      runtimeEnvironmentName: pulumi.decodeInput(
        map['runtimeEnvironmentName'],
        pulumi.decodeString,
      ),
    );
  }
}
