// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'module_module_link.dart';

/// {@template pulumi_automation_module_module_args_doc}
/// The set of arguments for Module.
/// {@endtemplate}
/// {@macro pulumi_automation_module_module_args_doc}
class const ModuleArgs({
  /// The name of the automation account in which the Module is created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> automationAccountName,

  /// A `moduleLink` block as defined below.
  required final pulumi.Input<ModuleModuleLink> moduleLink,

  /// Specifies the name of the Module. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the resource group in which the Module is created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': automationAccountName,
      'moduleLink':
          pulumi.Input.mapInputValue<ModuleModuleLink, Map<String, dynamic>>(
            moduleLink,
            (value) => value.toMap(),
          ),
      'name': ?name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountName: pulumi.decodeInput(
        map['automationAccountName'],
        pulumi.decodeString,
      ),
      moduleLink: pulumi.decodeObjectInput(
        map['moduleLink'],
        ModuleModuleLink.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
