// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_machinelearningservices_list_featureset_version_materialization_jobs_args_doc}
/// Arguments for listFeaturesetVersionMaterializationJobs.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_list_featureset_version_materialization_jobs_args_doc}
class const ListFeaturesetVersionMaterializationJobsArgs({
  /// End time of the feature window to filter materialization jobs.
  final pulumi.Input<String?>? featureWindowEnd,

  /// Start time of the feature window to filter materialization jobs.
  final pulumi.Input<String?>? featureWindowStart,

  /// Comma-separated list of tag names (and optionally values). Example: tag1,tag2=value2
  final pulumi.Input<String?>? filters,

  /// Container name. This is case-sensitive.
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Continuation token for pagination.
  final pulumi.Input<String?>? skip,

  /// Version identifier. This is case-sensitive.
  required final pulumi.Input<String> version,

  /// Name of Azure Machine Learning workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'featureWindowEnd': ?featureWindowEnd,
      'featureWindowStart': ?featureWindowStart,
      'filters': ?filters,
      'name': name,
      'resourceGroupName': resourceGroupName,
      'skip': ?skip,
      'version': version,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      featureWindowEnd: pulumi.decodeOptionalInput(
        map['featureWindowEnd'],
        pulumi.decodeString,
      ),
      featureWindowStart: pulumi.decodeOptionalInput(
        map['featureWindowStart'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeOptionalInput(map['filters'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skip: pulumi.decodeOptionalInput(map['skip'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
