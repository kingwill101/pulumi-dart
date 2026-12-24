// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPagesProjectsResultCanonicalDeploymentSourceConfig({
  /// Whether to enable automatic deployments when pushing to the source repository.
  /// When disabled, no deployments (production or preview) will be triggered automatically.
  required final pulumi.Input<bool> deploymentsEnabled,

  /// The owner of the repository.
  required final pulumi.Input<String> owner,

  /// The owner ID of the repository.
  required final pulumi.Input<String> ownerId,

  /// A list of paths that should be excluded from triggering a preview deployment. Wildcard syntax (`*`) is supported.
  required final pulumi.Input<List<String>> pathExcludes,

  /// A list of paths that should be watched to trigger a preview deployment. Wildcard syntax (`*`) is supported.
  required final pulumi.Input<List<String>> pathIncludes,

  /// Whether to enable PR comments.
  required final pulumi.Input<bool> prCommentsEnabled,

  /// A list of branches that should not trigger a preview deployment. Wildcard syntax (`*`) is supported. Must be used with `previewDeploymentSetting` set to `custom`.
  required final pulumi.Input<List<String>> previewBranchExcludes,

  /// A list of branches that should trigger a preview deployment. Wildcard syntax (`*`) is supported. Must be used with `previewDeploymentSetting` set to `custom`.
  required final pulumi.Input<List<String>> previewBranchIncludes,

  /// Controls whether commits to preview branches trigger a preview deployment.
  /// Available values: "all", "none", "custom".
  required final pulumi.Input<String> previewDeploymentSetting,

  /// The production branch of the repository.
  required final pulumi.Input<String> productionBranch,

  /// Whether to trigger a production deployment on commits to the production branch.
  required final pulumi.Input<bool> productionDeploymentsEnabled,

  /// The ID of the repository.
  required final pulumi.Input<String> repoId,

  /// The name of the repository.
  required final pulumi.Input<String> repoName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentsEnabled': deploymentsEnabled,
      'owner': owner,
      'ownerId': ownerId,
      'pathExcludes': pathExcludes,
      'pathIncludes': pathIncludes,
      'prCommentsEnabled': prCommentsEnabled,
      'previewBranchExcludes': previewBranchExcludes,
      'previewBranchIncludes': previewBranchIncludes,
      'previewDeploymentSetting': previewDeploymentSetting,
      'productionBranch': productionBranch,
      'productionDeploymentsEnabled': productionDeploymentsEnabled,
      'repoId': repoId,
      'repoName': repoName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentsEnabled: pulumi.decodeInput(
        map['deploymentsEnabled'],
        pulumi.decodeBool,
      ),
      owner: pulumi.decodeInput(map['owner'], pulumi.decodeString),
      ownerId: pulumi.decodeInput(map['ownerId'], pulumi.decodeString),
      pathExcludes: pulumi.decodeInput(
        map['pathExcludes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      pathIncludes: pulumi.decodeInput(
        map['pathIncludes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      prCommentsEnabled: pulumi.decodeInput(
        map['prCommentsEnabled'],
        pulumi.decodeBool,
      ),
      previewBranchExcludes: pulumi.decodeInput(
        map['previewBranchExcludes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      previewBranchIncludes: pulumi.decodeInput(
        map['previewBranchIncludes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      previewDeploymentSetting: pulumi.decodeInput(
        map['previewDeploymentSetting'],
        pulumi.decodeString,
      ),
      productionBranch: pulumi.decodeInput(
        map['productionBranch'],
        pulumi.decodeString,
      ),
      productionDeploymentsEnabled: pulumi.decodeInput(
        map['productionDeploymentsEnabled'],
        pulumi.decodeBool,
      ),
      repoId: pulumi.decodeInput(map['repoId'], pulumi.decodeString),
      repoName: pulumi.decodeInput(map['repoName'], pulumi.decodeString),
    );
  }
}
