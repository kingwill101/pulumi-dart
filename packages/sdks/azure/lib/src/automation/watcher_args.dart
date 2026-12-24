// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_automation_watcher_watcher_args_doc}
/// The set of arguments for Watcher.
/// {@endtemplate}
/// {@macro pulumi_automation_watcher_watcher_args_doc}
class const WatcherArgs({
  /// The ID of Automation Account to manage this Watcher. Changing this forces a new Watcher to be created.
  required final pulumi.Input<String> automationAccountId,

  /// A description of this Automation Watcher.
  final pulumi.Input<String?>? description,

  /// A string of etag assigned to this Automation Watcher.
  final pulumi.Input<String?>? etag,

  /// Specify the frequency at which the watcher is invoked.
  required final pulumi.Input<int> executionFrequencyInSeconds,

  /// The Azure Region where the Automation Watcher should exist. Changing this forces a new Automation Watcher to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this Automation Watcher. Changing this forces a new Automation Watcher to be created.
  final pulumi.Input<String?>? name,

  /// Specify the name of an existing runbook this watcher is attached to. Changing this forces a new Automation to be created.
  required final pulumi.Input<String> scriptName,

  /// Specifies a list of key-vaule parameters. Changing this forces a new Automation watcher to be created.
  final pulumi.Input<Map<String, String>?>? scriptParameters,

  /// Specify the name of the Hybrid work group the watcher will run on.
  required final pulumi.Input<String> scriptRunOn,

  /// A mapping of tags which should be assigned to the Automation Watcher.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountId': automationAccountId,
      'description': ?description,
      'etag': ?etag,
      'executionFrequencyInSeconds': executionFrequencyInSeconds,
      'location': ?location,
      'name': ?name,
      'scriptName': scriptName,
      'scriptParameters': ?scriptParameters,
      'scriptRunOn': scriptRunOn,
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
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      executionFrequencyInSeconds: pulumi.decodeInput(
        map['executionFrequencyInSeconds'],
        pulumi.decodeInt,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      scriptName: pulumi.decodeInput(map['scriptName'], pulumi.decodeString),
      scriptParameters: pulumi.decodeOptionalInput(
        map['scriptParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      scriptRunOn: pulumi.decodeInput(map['scriptRunOn'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
