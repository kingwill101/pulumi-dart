// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'source_control_security.dart';

/// {@template pulumi_automation_source_control_source_control_args_doc}
/// The set of arguments for SourceControl.
/// {@endtemplate}
/// {@macro pulumi_automation_source_control_source_control_args_doc}
class const SourceControlArgs({
  /// Whether auto async the Source Control.
  final pulumi.Input<bool?>? automaticSync,

  /// The ID of Automation Account to manage this Source Control. Changing this forces a new Automation Source Control to be created.
  required final pulumi.Input<String> automationAccountId,

  /// Specify the repo branch of the Source Control. Empty value is valid only for `VsoTfvc`.
  final pulumi.Input<String?>? branch,

  /// A short description of the Source Control.
  final pulumi.Input<String?>? description,

  /// The folder path of the source control. This Path must be relative.
  required final pulumi.Input<String> folderPath,

  /// The name which should be used for this Automation Source Control. Changing this forces a new Automation Source Control to be created.
  final pulumi.Input<String?>? name,

  /// Whether auto publish the Source Control. Defaults to `true`.
  final pulumi.Input<bool?>? publishRunbookEnabled,

  /// The Repository URL of the source control.
  required final pulumi.Input<String> repositoryUrl,

  /// A `security` block as defined below.
  required final pulumi.Input<SourceControlSecurity> security,

  /// The source type of Source Control, possible vaules are `VsoGit`, `VsoTfvc` and `GitHub`, and the value is case sensitive.
  required final pulumi.Input<String> sourceControlType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticSync': ?automaticSync,
      'automationAccountId': automationAccountId,
      'branch': ?branch,
      'description': ?description,
      'folderPath': folderPath,
      'name': ?name,
      'publishRunbookEnabled': ?publishRunbookEnabled,
      'repositoryUrl': repositoryUrl,
      'security':
          pulumi.Input.mapInputValue<
            SourceControlSecurity,
            Map<String, dynamic>
          >(security, (value) => value.toMap()),
      'sourceControlType': sourceControlType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticSync: pulumi.decodeOptionalInput(
        map['automaticSync'],
        pulumi.decodeBool,
      ),
      automationAccountId: pulumi.decodeInput(
        map['automationAccountId'],
        pulumi.decodeString,
      ),
      branch: pulumi.decodeOptionalInput(map['branch'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      folderPath: pulumi.decodeInput(map['folderPath'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      publishRunbookEnabled: pulumi.decodeOptionalInput(
        map['publishRunbookEnabled'],
        pulumi.decodeBool,
      ),
      repositoryUrl: pulumi.decodeInput(
        map['repositoryUrl'],
        pulumi.decodeString,
      ),
      security: pulumi.decodeObjectInput(
        map['security'],
        SourceControlSecurity.fromMap,
      ),
      sourceControlType: pulumi.decodeInput(
        map['sourceControlType'],
        pulumi.decodeString,
      ),
    );
  }
}
