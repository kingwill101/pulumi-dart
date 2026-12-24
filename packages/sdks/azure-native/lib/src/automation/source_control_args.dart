// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'source_control_security_token_properties.dart';

/// {@template pulumi_automation_source_control_args_doc}
/// The set of arguments for SourceControl.
/// {@endtemplate}
/// {@macro pulumi_automation_source_control_args_doc}
class const SourceControlArgs({
  /// The auto async of the source control. Default is false.
  final pulumi.Input<bool?>? autoSync,

  /// The name of the automation account.
  required final pulumi.Input<String> automationAccountName,

  /// The repo branch of the source control. Include branch as empty string for VsoTfvc.
  final pulumi.Input<String?>? branch,

  /// The user description of the source control.
  final pulumi.Input<String?>? description,

  /// The folder path of the source control. Path must be relative.
  final pulumi.Input<String?>? folderPath,

  /// The auto publish of the source control. Default is true.
  final pulumi.Input<bool?>? publishRunbook,

  /// The repo url of the source control.
  final pulumi.Input<String?>? repoUrl,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The authorization token for the repo of the source control.
  final pulumi.Input<SourceControlSecurityTokenProperties?>? securityToken,

  /// The name of source control.
  final pulumi.Input<String?>? sourceControlName,

  /// The source type. Must be one of VsoGit, VsoTfvc, GitHub, case sensitive.
  final pulumi.Input<dynamic>? sourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoSync': ?autoSync,
      'automationAccountName': automationAccountName,
      'branch': ?branch,
      'description': ?description,
      'folderPath': ?folderPath,
      'publishRunbook': ?publishRunbook,
      'repoUrl': ?repoUrl,
      'resourceGroupName': resourceGroupName,
      'securityToken':
          ?pulumi.Input.mapOptionalInputValue<
            SourceControlSecurityTokenProperties,
            Map<String, dynamic>
          >(securityToken, (value) => value.toMap()),
      'sourceControlName': ?sourceControlName,
      'sourceType': ?sourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoSync: pulumi.decodeOptionalInput(map['autoSync'], pulumi.decodeBool),
      automationAccountName: pulumi.decodeInput(
        map['automationAccountName'],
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
      publishRunbook: pulumi.decodeOptionalInput(
        map['publishRunbook'],
        pulumi.decodeBool,
      ),
      repoUrl: pulumi.decodeOptionalInput(map['repoUrl'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      securityToken: pulumi.decodeOptionalObjectInput(
        map['securityToken'],
        SourceControlSecurityTokenProperties.fromMap,
      ),
      sourceControlName: pulumi.decodeOptionalInput(
        map['sourceControlName'],
        pulumi.decodeString,
      ),
      sourceType: pulumi.decodeOptionalInput(
        map['sourceType'],
        (value) => value,
      ),
    );
  }
}
