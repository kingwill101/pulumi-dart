// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kusto_script_script_args_doc}
/// The set of arguments for Script.
/// {@endtemplate}
/// {@macro pulumi_kusto_script_script_args_doc}
class const ScriptArgs({
  /// Flag that indicates whether to continue if one of the command fails.
  final pulumi.Input<bool?>? continueOnErrorsEnabled,

  /// The ID of the Kusto Database. Changing this forces a new Kusto Script to be created.
  required final pulumi.Input<String> databaseId,

  /// A unique string. If changed the script will be applied again.
  final pulumi.Input<String?>? forceAnUpdateWhenValueChanged,

  /// The name which should be used for this Kusto Script. Changing this forces a new Kusto Script to be created.
  final pulumi.Input<String?>? name,

  /// Whether the script caller’s permissions remain in effect after the script has finished running? Possible values are `RemovePermissionOnScriptCompletion` and `RetainPermissionOnScriptCompletion`.
  final pulumi.Input<String?>? principalPermissionsAction,

  /// The SAS token used to access the script. Must be provided when using scriptUrl property. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? sasToken,

  /// The script content. This property should be used when the script is provide inline and not through file in a SA. Must not be used together with `url` and `sasToken` properties. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? scriptContent,

  /// The type of script commands. Possible values are `Database` or `Cluster`. Defaults to `Database`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? scriptLevel,

  /// The url to the KQL script blob file. Must not be used together with scriptContent property. Please reference [this documentation](https://docs.microsoft.com/azure/data-explorer/database-script) that describes the commands that are allowed in the script.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'continueOnErrorsEnabled': ?continueOnErrorsEnabled,
      'databaseId': databaseId,
      'forceAnUpdateWhenValueChanged': ?forceAnUpdateWhenValueChanged,
      'name': ?name,
      'principalPermissionsAction': ?principalPermissionsAction,
      'sasToken': ?sasToken,
      'scriptContent': ?scriptContent,
      'scriptLevel': ?scriptLevel,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      continueOnErrorsEnabled: pulumi.decodeOptionalInput(
        map['continueOnErrorsEnabled'],
        pulumi.decodeBool,
      ),
      databaseId: pulumi.decodeInput(map['databaseId'], pulumi.decodeString),
      forceAnUpdateWhenValueChanged: pulumi.decodeOptionalInput(
        map['forceAnUpdateWhenValueChanged'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      principalPermissionsAction: pulumi.decodeOptionalInput(
        map['principalPermissionsAction'],
        pulumi.decodeString,
      ),
      sasToken: pulumi.decodeOptionalInput(
        map['sasToken'],
        pulumi.decodeString,
      ),
      scriptContent: pulumi.decodeOptionalInput(
        map['scriptContent'],
        pulumi.decodeString,
      ),
      scriptLevel: pulumi.decodeOptionalInput(
        map['scriptLevel'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
