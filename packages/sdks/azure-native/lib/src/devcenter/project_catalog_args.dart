// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'git_catalog.dart';

/// {@template pulumi_devcenter_project_catalog_args_doc}
/// The set of arguments for ProjectCatalog.
/// {@endtemplate}
/// {@macro pulumi_devcenter_project_catalog_args_doc}
class const ProjectCatalogArgs({
  /// Properties for an Azure DevOps catalog type.
  final pulumi.Input<GitCatalog?>? adoGit,

  /// The name of the Catalog.
  final pulumi.Input<String?>? catalogName,

  /// Properties for a GitHub catalog type.
  final pulumi.Input<GitCatalog?>? gitHub,

  /// The name of the project.
  required final pulumi.Input<String> projectName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Indicates the type of sync that is configured for the catalog.
  final pulumi.Input<dynamic>? syncType,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adoGit':
          ?pulumi.Input.mapOptionalInputValue<GitCatalog, Map<String, dynamic>>(
            adoGit,
            (value) => value.toMap(),
          ),
      'catalogName': ?catalogName,
      'gitHub':
          ?pulumi.Input.mapOptionalInputValue<GitCatalog, Map<String, dynamic>>(
            gitHub,
            (value) => value.toMap(),
          ),
      'projectName': projectName,
      'resourceGroupName': resourceGroupName,
      'syncType': ?syncType,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adoGit: pulumi.decodeOptionalObjectInput(
        map['adoGit'],
        GitCatalog.fromMap,
      ),
      catalogName: pulumi.decodeOptionalInput(
        map['catalogName'],
        pulumi.decodeString,
      ),
      gitHub: pulumi.decodeOptionalObjectInput(
        map['gitHub'],
        GitCatalog.fromMap,
      ),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      syncType: pulumi.decodeOptionalInput(map['syncType'], (value) => value),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
