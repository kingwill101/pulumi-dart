// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_automation_runtime_environment_args_doc}
/// The set of arguments for RuntimeEnvironment.
/// {@endtemplate}
/// {@macro pulumi_automation_runtime_environment_args_doc}
class const RuntimeEnvironmentArgs({
  /// The name of the automation account.
  required final pulumi.Input<String> automationAccountName,

  /// List of Default packages for Environment
  final pulumi.Input<Map<String, String>?>? defaultPackages,

  /// Gets or sets the description.
  final pulumi.Input<String?>? description,

  /// Language of Runtime Environment
  final pulumi.Input<String?>? language,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Runtime Environment.
  final pulumi.Input<String?>? runtimeEnvironmentName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Version of Language
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': automationAccountName,
      'defaultPackages': ?defaultPackages,
      'description': ?description,
      'language': ?language,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'runtimeEnvironmentName': ?runtimeEnvironmentName,
      'tags': ?tags,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountName: pulumi.decodeInput(
        map['automationAccountName'],
        pulumi.decodeString,
      ),
      defaultPackages: pulumi.decodeOptionalInput(
        map['defaultPackages'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      language: pulumi.decodeOptionalInput(
        map['language'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      runtimeEnvironmentName: pulumi.decodeOptionalInput(
        map['runtimeEnvironmentName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
