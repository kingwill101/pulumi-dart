// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'powershell72_module_module_link.dart';

/// {@template pulumi_automation_powershell72_module_powershell72_module_args_doc}
/// The set of arguments for Powershell72Module.
/// {@endtemplate}
/// {@macro pulumi_automation_powershell72_module_powershell72_module_args_doc}
class const Powershell72ModuleArgs({
  /// The ID of Automation Account to manage this Watcher. Changing this forces a new Watcher to be created.
  required final pulumi.Input<String> automationAccountId,

  /// A `moduleLink` block as defined below.
  required final pulumi.Input<Powershell72ModuleModuleLink> moduleLink,

  /// Specifies the name of the Module. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountId': automationAccountId,
      'moduleLink':
          pulumi.Input.mapInputValue<
            Powershell72ModuleModuleLink,
            Map<String, dynamic>
          >(moduleLink, (value) => value.toMap()),
      'name': ?name,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountId: pulumi.decodeInput(
        map['automationAccountId'],
        pulumi.decodeString,
      ),
      moduleLink: pulumi.decodeObjectInput(
        map['moduleLink'],
        Powershell72ModuleModuleLink.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
