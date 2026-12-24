// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devtestlab_artifact_source_args_doc}
/// The set of arguments for ArtifactSource.
/// {@endtemplate}
/// {@macro pulumi_devtestlab_artifact_source_args_doc}
class const ArtifactSourceArgs({
  /// The folder containing Azure Resource Manager templates.
  final pulumi.Input<String?>? armTemplateFolderPath,

  /// The artifact source's branch reference.
  final pulumi.Input<String?>? branchRef,

  /// The artifact source's display name.
  final pulumi.Input<String?>? displayName,

  /// The folder containing artifacts.
  final pulumi.Input<String?>? folderPath,

  /// The name of the lab.
  required final pulumi.Input<String> labName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the artifact source.
  final pulumi.Input<String?>? name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The security token to authenticate to the artifact source.
  final pulumi.Input<String?>? securityToken,

  /// The artifact source's type.
  final pulumi.Input<dynamic>? sourceType,

  /// Indicates if the artifact source is enabled (values: Enabled, Disabled).
  final pulumi.Input<dynamic>? status,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The artifact source's URI.
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'armTemplateFolderPath': ?armTemplateFolderPath,
      'branchRef': ?branchRef,
      'displayName': ?displayName,
      'folderPath': ?folderPath,
      'labName': labName,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'securityToken': ?securityToken,
      'sourceType': ?sourceType,
      'status': ?status,
      'tags': ?tags,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      armTemplateFolderPath: pulumi.decodeOptionalInput(
        map['armTemplateFolderPath'],
        pulumi.decodeString,
      ),
      branchRef: pulumi.decodeOptionalInput(
        map['branchRef'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      folderPath: pulumi.decodeOptionalInput(
        map['folderPath'],
        pulumi.decodeString,
      ),
      labName: pulumi.decodeInput(map['labName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      securityToken: pulumi.decodeOptionalInput(
        map['securityToken'],
        pulumi.decodeString,
      ),
      sourceType: pulumi.decodeOptionalInput(
        map['sourceType'],
        (value) => value,
      ),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
