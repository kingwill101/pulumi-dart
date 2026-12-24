// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_machinelearningservices_list_featureset_version_features_args_doc}
/// Arguments for listFeaturesetVersionFeatures.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_list_featureset_version_features_args_doc}
class const ListFeaturesetVersionFeaturesArgs({
  /// Featureset name. This is case-sensitive.
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Continuation token for pagination.
  final pulumi.Input<String?>? skip,

  /// Comma-separated list of tag names (and optionally values). Example: tag1,tag2=value2
  final pulumi.Input<String?>? tags,

  /// Featureset Version identifier. This is case-sensitive.
  required final pulumi.Input<String> version,

  /// Name of Azure Machine Learning workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
      'skip': ?skip,
      'tags': ?tags,
      'version': version,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skip: pulumi.decodeOptionalInput(map['skip'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(map['tags'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
