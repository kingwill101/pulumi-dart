// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_automation_get_python2_package_args_doc}
/// Arguments for getPython2Package.
/// {@endtemplate}
/// {@macro pulumi_automation_get_python2_package_args_doc}
class const GetPython2PackageArgs({
  /// The name of the automation account.
  required final pulumi.Input<String> automationAccountName,

  /// The python package name.
  required final pulumi.Input<String> packageName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': automationAccountName,
      'packageName': packageName,
      'resourceGroupName': resourceGroupName,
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
    );
  }
}
