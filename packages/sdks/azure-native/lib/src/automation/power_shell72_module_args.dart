// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'content_link.dart';

/// {@template pulumi_automation_power_shell72_module_args_doc}
/// The set of arguments for PowerShell72Module.
/// {@endtemplate}
/// {@macro pulumi_automation_power_shell72_module_args_doc}
class const PowerShell72ModuleArgs({
  /// The name of the automation account.
  required final pulumi.Input<String> automationAccountName,

  /// Sets the hash.
  required final pulumi.Input<ContentLink> contentLink,

  /// Sets the location of the resource.
  final pulumi.Input<String?>? location,

  /// The name of module.
  final pulumi.Input<String?>? moduleName,

  /// Sets name of the resource.
  final pulumi.Input<String?>? name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Sets the tags attached to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': automationAccountName,
      'contentLink':
          pulumi.Input.mapInputValue<ContentLink, Map<String, dynamic>>(
            contentLink,
            (value) => value.toMap(),
          ),
      'location': ?location,
      'moduleName': ?moduleName,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountName: pulumi.decodeInput(
        map['automationAccountName'],
        pulumi.decodeString,
      ),
      contentLink: pulumi.decodeObjectInput(
        map['contentLink'],
        ContentLink.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      moduleName: pulumi.decodeOptionalInput(
        map['moduleName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
