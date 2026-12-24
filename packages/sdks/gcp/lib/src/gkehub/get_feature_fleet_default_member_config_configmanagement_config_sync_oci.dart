// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFeatureFleetDefaultMemberConfigConfigmanagementConfigSyncOci({
  /// The Google Cloud Service Account Email used for auth when secretType is gcpServiceAccount
  required final pulumi.Input<String> gcpServiceAccountEmail,

  /// The absolute path of the directory that contains the local resources. Default: the root directory of the image
  required final pulumi.Input<String> policyDir,

  /// Type of secret configured for access to the Git repo
  required final pulumi.Input<String> secretType,

  /// The OCI image repository URL for the package to sync from
  required final pulumi.Input<String> syncRepo,

  /// Period in seconds between consecutive syncs. Default: 15
  required final pulumi.Input<String> syncWaitSecs,

  /// Version of Config Sync installed
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gcpServiceAccountEmail': gcpServiceAccountEmail,
      'policyDir': policyDir,
      'secretType': secretType,
      'syncRepo': syncRepo,
      'syncWaitSecs': syncWaitSecs,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gcpServiceAccountEmail: pulumi.decodeInput(
        map['gcpServiceAccountEmail'],
        pulumi.decodeString,
      ),
      policyDir: pulumi.decodeInput(map['policyDir'], pulumi.decodeString),
      secretType: pulumi.decodeInput(map['secretType'], pulumi.decodeString),
      syncRepo: pulumi.decodeInput(map['syncRepo'], pulumi.decodeString),
      syncWaitSecs: pulumi.decodeInput(
        map['syncWaitSecs'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
