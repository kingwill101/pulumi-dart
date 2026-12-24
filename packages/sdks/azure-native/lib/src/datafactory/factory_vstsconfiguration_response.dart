// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Factory's VSTS repo information.
class const FactoryVSTSConfigurationResponse({
  /// Account name.
  required final pulumi.Input<String> accountName,

  /// Collaboration branch.
  required final pulumi.Input<String> collaborationBranch,

  /// Disable manual publish operation in ADF studio to favor automated publish.
  final pulumi.Input<bool?>? disablePublish,

  /// Last commit id.
  final pulumi.Input<String?>? lastCommitId,

  /// VSTS project name.
  required final pulumi.Input<String> projectName,

  /// Repository name.
  required final pulumi.Input<String> repositoryName,

  /// Root folder.
  required final pulumi.Input<String> rootFolder,

  /// VSTS tenant id.
  final pulumi.Input<String?>? tenantId,

  /// Type of repo configuration.
  /// Expected value is 'FactoryVSTSConfiguration'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'collaborationBranch': collaborationBranch,
      'disablePublish': ?disablePublish,
      'lastCommitId': ?lastCommitId,
      'projectName': projectName,
      'repositoryName': repositoryName,
      'rootFolder': rootFolder,
      'tenantId': ?tenantId,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      collaborationBranch: pulumi.decodeInput(
        map['collaborationBranch'],
        pulumi.decodeString,
      ),
      disablePublish: pulumi.decodeOptionalInput(
        map['disablePublish'],
        pulumi.decodeBool,
      ),
      lastCommitId: pulumi.decodeOptionalInput(
        map['lastCommitId'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      repositoryName: pulumi.decodeInput(
        map['repositoryName'],
        pulumi.decodeString,
      ),
      rootFolder: pulumi.decodeInput(map['rootFolder'], pulumi.decodeString),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
