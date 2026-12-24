// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Git repo configuration for a single cluster.
class const ConfigManagementGitConfigResponseGkehubV1alpha({
  /// The Google Cloud Service Account Email used for auth when secret_type is gcpServiceAccount.
  required final pulumi.Input<String> gcpServiceAccountEmail,

  /// URL for the HTTPS proxy to be used when communicating with the Git repo.
  required final pulumi.Input<String> httpsProxy,

  /// The path within the Git repository that represents the top level of the repo to sync. Default: the root directory of the repository.
  required final pulumi.Input<String> policyDir,

  /// Type of secret configured for access to the Git repo. Must be one of ssh, cookiefile, gcenode, token, gcpserviceaccount or none. The validation of this is case-sensitive. Required.
  required final pulumi.Input<String> secretType,

  /// The branch of the repository to sync from. Default: master.
  required final pulumi.Input<String> syncBranch,

  /// The URL of the Git repository to use as the source of truth.
  required final pulumi.Input<String> syncRepo,

  /// Git revision (tag or hash) to check out. Default HEAD.
  required final pulumi.Input<String> syncRev,

  /// Period in seconds between consecutive syncs. Default: 15.
  required final pulumi.Input<String> syncWaitSecs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gcpServiceAccountEmail': gcpServiceAccountEmail,
      'httpsProxy': httpsProxy,
      'policyDir': policyDir,
      'secretType': secretType,
      'syncBranch': syncBranch,
      'syncRepo': syncRepo,
      'syncRev': syncRev,
      'syncWaitSecs': syncWaitSecs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gcpServiceAccountEmail: pulumi.decodeInput(
        map['gcpServiceAccountEmail'],
        pulumi.decodeString,
      ),
      httpsProxy: pulumi.decodeInput(map['httpsProxy'], pulumi.decodeString),
      policyDir: pulumi.decodeInput(map['policyDir'], pulumi.decodeString),
      secretType: pulumi.decodeInput(map['secretType'], pulumi.decodeString),
      syncBranch: pulumi.decodeInput(map['syncBranch'], pulumi.decodeString),
      syncRepo: pulumi.decodeInput(map['syncRepo'], pulumi.decodeString),
      syncRev: pulumi.decodeInput(map['syncRev'], pulumi.decodeString),
      syncWaitSecs: pulumi.decodeInput(
        map['syncWaitSecs'],
        pulumi.decodeString,
      ),
    );
  }
}
