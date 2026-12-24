// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_automation_runtime_environment_runtime_environment_args_doc}
/// The set of arguments for RuntimeEnvironment.
/// {@endtemplate}
/// {@macro pulumi_automation_runtime_environment_runtime_environment_args_doc}
class const RuntimeEnvironmentArgs({
  /// The ID of the automation account in which the Automation Runtime Environment is created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> automationAccountId,

  /// A description of the Automation Runtime Environment.
  final pulumi.Input<String?>? description,

  /// The location where the Automation Runtime Environment is created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name for the Automation Runtime Environment. Changing this forces a new Automation Runtime Environment to be created.
  final pulumi.Input<String?>? name,

  /// A mapping of default packages to be installed in the Automation Runtime Environment. The default packages can only be used with PowerShell runtime environments. Removing packages will force a new Automation Runtime Environment, adding new packages will update the existing Automation Runtime Environment.
  final pulumi.Input<Map<String, String>?>? runtimeDefaultPackages,

  /// The programming language used by the Automation Runtime Environment. Possible values are `Python` and `PowerShell`. Changing this forces a new Automation Runtime Environment to be created.
  required final pulumi.Input<String> runtimeLanguage,

  /// The version of the runtime environment. Changing this forces a new Automation Runtime Environment to be created.
  required final pulumi.Input<String> runtimeVersion,

  /// A mapping of tags which should be assigned to the Automation Runtime Environment.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountId': automationAccountId,
      'description': ?description,
      'location': ?location,
      'name': ?name,
      'runtimeDefaultPackages': ?runtimeDefaultPackages,
      'runtimeLanguage': runtimeLanguage,
      'runtimeVersion': runtimeVersion,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountId: pulumi.decodeInput(
        map['automationAccountId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      runtimeDefaultPackages: pulumi.decodeOptionalInput(
        map['runtimeDefaultPackages'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      runtimeLanguage: pulumi.decodeInput(
        map['runtimeLanguage'],
        pulumi.decodeString,
      ),
      runtimeVersion: pulumi.decodeInput(
        map['runtimeVersion'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
