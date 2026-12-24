// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PagesProjectCanonicalDeploymentSourceConfig({
  /// Whether to enable automatic deployments when pushing to the source repository.
  /// When disabled, no deployments (production or preview) will be triggered automatically.
  final pulumi.Input<bool?>? deploymentsEnabled,

  /// The owner of the repository.
  final pulumi.Input<String?>? owner,

  /// The owner ID of the repository.
  final pulumi.Input<String?>? ownerId,

  /// A list of paths that should be excluded from triggering a preview deployment. Wildcard syntax (`*`) is supported.
  final pulumi.Input<List<String>?>? pathExcludes,

  /// A list of paths that should be watched to trigger a preview deployment. Wildcard syntax (`*`) is supported.
  final pulumi.Input<List<String>?>? pathIncludes,

  /// Whether to enable PR comments.
  final pulumi.Input<bool?>? prCommentsEnabled,

  /// A list of branches that should not trigger a preview deployment. Wildcard syntax (`*`) is supported. Must be used with `previewDeploymentSetting` set to `custom`.
  final pulumi.Input<List<String>?>? previewBranchExcludes,

  /// A list of branches that should trigger a preview deployment. Wildcard syntax (`*`) is supported. Must be used with `previewDeploymentSetting` set to `custom`.
  final pulumi.Input<List<String>?>? previewBranchIncludes,

  /// Controls whether commits to preview branches trigger a preview deployment.
  /// Available values: "all", "none", "custom".
  final pulumi.Input<String?>? previewDeploymentSetting,

  /// The production branch of the repository.
  final pulumi.Input<String?>? productionBranch,

  /// Whether to trigger a production deployment on commits to the production branch.
  final pulumi.Input<bool?>? productionDeploymentsEnabled,

  /// The ID of the repository.
  final pulumi.Input<String?>? repoId,

  /// The name of the repository.
  final pulumi.Input<String?>? repoName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentsEnabled': ?deploymentsEnabled,
      'owner': ?owner,
      'ownerId': ?ownerId,
      'pathExcludes': ?pathExcludes,
      'pathIncludes': ?pathIncludes,
      'prCommentsEnabled': ?prCommentsEnabled,
      'previewBranchExcludes': ?previewBranchExcludes,
      'previewBranchIncludes': ?previewBranchIncludes,
      'previewDeploymentSetting': ?previewDeploymentSetting,
      'productionBranch': ?productionBranch,
      'productionDeploymentsEnabled': ?productionDeploymentsEnabled,
      'repoId': ?repoId,
      'repoName': ?repoName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentsEnabled: pulumi.decodeOptionalInput(
        map['deploymentsEnabled'],
        pulumi.decodeBool,
      ),
      owner: pulumi.decodeOptionalInput(map['owner'], pulumi.decodeString),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeString),
      pathExcludes: pulumi.decodeOptionalInput(
        map['pathExcludes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      pathIncludes: pulumi.decodeOptionalInput(
        map['pathIncludes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      prCommentsEnabled: pulumi.decodeOptionalInput(
        map['prCommentsEnabled'],
        pulumi.decodeBool,
      ),
      previewBranchExcludes: pulumi.decodeOptionalInput(
        map['previewBranchExcludes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      previewBranchIncludes: pulumi.decodeOptionalInput(
        map['previewBranchIncludes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      previewDeploymentSetting: pulumi.decodeOptionalInput(
        map['previewDeploymentSetting'],
        pulumi.decodeString,
      ),
      productionBranch: pulumi.decodeOptionalInput(
        map['productionBranch'],
        pulumi.decodeString,
      ),
      productionDeploymentsEnabled: pulumi.decodeOptionalInput(
        map['productionDeploymentsEnabled'],
        pulumi.decodeBool,
      ),
      repoId: pulumi.decodeOptionalInput(map['repoId'], pulumi.decodeString),
      repoName: pulumi.decodeOptionalInput(
        map['repoName'],
        pulumi.decodeString,
      ),
    );
  }
}
