// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'content_link.dart';
import 'runbook_draft.dart';

/// {@template pulumi_automation_runbook_args_doc}
/// The set of arguments for Runbook.
/// {@endtemplate}
/// {@macro pulumi_automation_runbook_args_doc}
class const RunbookArgs({
  /// The name of the automation account.
  required final pulumi.Input<String> automationAccountName,

  /// Gets or sets the description of the runbook.
  final pulumi.Input<String?>? description,

  /// Gets or sets the draft runbook properties.
  final pulumi.Input<RunbookDraft?>? draft,

  /// Gets or sets the location of the resource.
  final pulumi.Input<String?>? location,

  /// Gets or sets the activity-level tracing options of the runbook.
  final pulumi.Input<int?>? logActivityTrace,

  /// Gets or sets progress log option.
  final pulumi.Input<bool?>? logProgress,

  /// Gets or sets verbose log option.
  final pulumi.Input<bool?>? logVerbose,

  /// Gets or sets the name of the resource.
  final pulumi.Input<String?>? name,

  /// Gets or sets the published runbook content link.
  final pulumi.Input<ContentLink?>? publishContentLink,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The runbook name.
  final pulumi.Input<String?>? runbookName,

  /// Gets or sets the type of the runbook.
  required final pulumi.Input<dynamic> runbookType,

  /// Environment of the runbook.
  final pulumi.Input<String?>? runtimeEnvironment,

  /// Gets or sets the tags attached to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': automationAccountName,
      'description': ?description,
      'draft':
          ?pulumi.Input.mapOptionalInputValue<
            RunbookDraft,
            Map<String, dynamic>
          >(draft, (value) => value.toMap()),
      'location': ?location,
      'logActivityTrace': ?logActivityTrace,
      'logProgress': ?logProgress,
      'logVerbose': ?logVerbose,
      'name': ?name,
      'publishContentLink':
          ?pulumi.Input.mapOptionalInputValue<
            ContentLink,
            Map<String, dynamic>
          >(publishContentLink, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'runbookName': ?runbookName,
      'runbookType': runbookType,
      'runtimeEnvironment': ?runtimeEnvironment,
      'tags': ?tags,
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
      draft: pulumi.decodeOptionalObjectInput(
        map['draft'],
        RunbookDraft.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      logActivityTrace: pulumi.decodeOptionalInput(
        map['logActivityTrace'],
        pulumi.decodeInt,
      ),
      logProgress: pulumi.decodeOptionalInput(
        map['logProgress'],
        pulumi.decodeBool,
      ),
      logVerbose: pulumi.decodeOptionalInput(
        map['logVerbose'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      publishContentLink: pulumi.decodeOptionalObjectInput(
        map['publishContentLink'],
        ContentLink.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      runbookName: pulumi.decodeOptionalInput(
        map['runbookName'],
        pulumi.decodeString,
      ),
      runbookType: pulumi.decodeInput(map['runbookType'], (value) => value),
      runtimeEnvironment: pulumi.decodeOptionalInput(
        map['runtimeEnvironment'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
