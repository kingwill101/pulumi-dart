// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getSourceControl.
class const GetSourceControlResult({
  /// The auto sync of the source control. Default is false.
  final bool? autoSync,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The repo branch of the source control. Include branch as empty string for VsoTfvc.
  final String? branch,

  /// The creation time.
  final String? creationTime,

  /// The description.
  final String? description,

  /// The folder path of the source control.
  final String? folderPath,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The last modified time.
  final String? lastModifiedTime,

  /// The name of the resource
  final String? name,

  /// The auto publish of the source control. Default is true.
  final bool? publishRunbook,

  /// The repo url of the source control.
  final String? repoUrl,

  /// The source type. Must be one of VsoGit, VsoTfvc, GitHub.
  final String? sourceType,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoSync': ?autoSync,
      'azureApiVersion': ?azureApiVersion,
      'branch': ?branch,
      'creationTime': ?creationTime,
      'description': ?description,
      'folderPath': ?folderPath,
      'id': ?id,
      'lastModifiedTime': ?lastModifiedTime,
      'name': ?name,
      'publishRunbook': ?publishRunbook,
      'repoUrl': ?repoUrl,
      'sourceType': ?sourceType,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoSync: pulumi.decodeOptional(map['autoSync'], pulumi.decodeBool),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      branch: pulumi.decodeOptional(map['branch'], pulumi.decodeString),
      creationTime: pulumi.decodeOptional(
        map['creationTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      folderPath: pulumi.decodeOptional(map['folderPath'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastModifiedTime: pulumi.decodeOptional(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      publishRunbook: pulumi.decodeOptional(
        map['publishRunbook'],
        pulumi.decodeBool,
      ),
      repoUrl: pulumi.decodeOptional(map['repoUrl'], pulumi.decodeString),
      sourceType: pulumi.decodeOptional(map['sourceType'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
