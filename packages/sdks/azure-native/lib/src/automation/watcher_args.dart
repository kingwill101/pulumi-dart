// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_automation_watcher_args_doc}
/// The set of arguments for Watcher.
/// {@endtemplate}
/// {@macro pulumi_automation_watcher_args_doc}
class const WatcherArgs({
  /// The name of the automation account.
  required final pulumi.Input<String> automationAccountName,

  /// Gets or sets the description.
  final pulumi.Input<String?>? description,

  /// Gets or sets the frequency at which the watcher is invoked.
  final pulumi.Input<double?>? executionFrequencyInSeconds,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Gets or sets the name of the script the watcher is attached to, i.e. the name of an existing runbook.
  final pulumi.Input<String?>? scriptName,

  /// Gets or sets the parameters of the script.
  final pulumi.Input<Map<String, String>?>? scriptParameters,

  /// Gets or sets the name of the hybrid worker group the watcher will run on.
  final pulumi.Input<String?>? scriptRunOn,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The watcher name.
  final pulumi.Input<String?>? watcherName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': automationAccountName,
      'description': ?description,
      'executionFrequencyInSeconds': ?executionFrequencyInSeconds,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'scriptName': ?scriptName,
      'scriptParameters': ?scriptParameters,
      'scriptRunOn': ?scriptRunOn,
      'tags': ?tags,
      'watcherName': ?watcherName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountName: pulumi.decodeInput(
        map['automationAccountName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      executionFrequencyInSeconds: pulumi.decodeOptionalInput(
        map['executionFrequencyInSeconds'],
        pulumi.decodeNumber,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scriptName: pulumi.decodeOptionalInput(
        map['scriptName'],
        pulumi.decodeString,
      ),
      scriptParameters: pulumi.decodeOptionalInput(
        map['scriptParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      scriptRunOn: pulumi.decodeOptionalInput(
        map['scriptRunOn'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      watcherName: pulumi.decodeOptionalInput(
        map['watcherName'],
        pulumi.decodeString,
      ),
    );
  }
}
