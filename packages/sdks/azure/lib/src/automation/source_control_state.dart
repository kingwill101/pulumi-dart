// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'source_control_security.dart';

/// Input properties used for looking up and filtering SourceControl resources.
class const SourceControlState({
  /// Whether auto async the Source Control.
  final pulumi.Input<bool?>? automaticSync,

  /// The ID of Automation Account to manage this Source Control. Changing this forces a new Automation Source Control to be created.
  final pulumi.Input<String?>? automationAccountId,

  /// Specify the repo branch of the Source Control. Empty value is valid only for `VsoTfvc`.
  final pulumi.Input<String?>? branch,

  /// A short description of the Source Control.
  final pulumi.Input<String?>? description,

  /// The folder path of the source control. This Path must be relative.
  final pulumi.Input<String?>? folderPath,

  /// The name which should be used for this Automation Source Control. Changing this forces a new Automation Source Control to be created.
  final pulumi.Input<String?>? name,

  /// Whether auto publish the Source Control. Defaults to `true`.
  final pulumi.Input<bool?>? publishRunbookEnabled,

  /// The Repository URL of the source control.
  final pulumi.Input<String?>? repositoryUrl,

  /// A `security` block as defined below.
  final pulumi.Input<SourceControlSecurity?>? security,

  /// The source type of Source Control, possible vaules are `VsoGit`, `VsoTfvc` and `GitHub`, and the value is case sensitive.
  final pulumi.Input<String?>? sourceControlType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticSync': ?automaticSync,
      'automationAccountId': ?automationAccountId,
      'branch': ?branch,
      'description': ?description,
      'folderPath': ?folderPath,
      'name': ?name,
      'publishRunbookEnabled': ?publishRunbookEnabled,
      'repositoryUrl': ?repositoryUrl,
      'security':
          ?pulumi.Input.mapOptionalInputValue<
            SourceControlSecurity,
            Map<String, dynamic>
          >(security, (value) => value.toMap()),
      'sourceControlType': ?sourceControlType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticSync: pulumi.decodeOptionalInput(
        map['automaticSync'],
        pulumi.decodeBool,
      ),
      automationAccountId: pulumi.decodeOptionalInput(
        map['automationAccountId'],
        pulumi.decodeString,
      ),
      branch: pulumi.decodeOptionalInput(map['branch'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      folderPath: pulumi.decodeOptionalInput(
        map['folderPath'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      publishRunbookEnabled: pulumi.decodeOptionalInput(
        map['publishRunbookEnabled'],
        pulumi.decodeBool,
      ),
      repositoryUrl: pulumi.decodeOptionalInput(
        map['repositoryUrl'],
        pulumi.decodeString,
      ),
      security: pulumi.decodeOptionalObjectInput(
        map['security'],
        SourceControlSecurity.fromMap,
      ),
      sourceControlType: pulumi.decodeOptionalInput(
        map['sourceControlType'],
        pulumi.decodeString,
      ),
    );
  }
}
