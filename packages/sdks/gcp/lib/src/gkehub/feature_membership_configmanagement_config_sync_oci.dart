// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FeatureMembershipConfigmanagementConfigSyncOci({
  /// The GCP Service Account Email used for auth when secretType is gcpserviceaccount.
  final pulumi.Input<String?>? gcpServiceAccountEmail,

  /// The absolute path of the directory that contains the local resources. Default: the root directory of the image.
  final pulumi.Input<String?>? policyDir,

  /// Type of secret configured for access to the OCI Image. Must be one of gcenode, gcpserviceaccount or none.
  final pulumi.Input<String?>? secretType,

  /// The OCI image repository URL for the package to sync from. e.g. LOCATION-docker.pkg.dev/PROJECT_ID/REPOSITORY_NAME/PACKAGE_NAME.
  final pulumi.Input<String?>? syncRepo,

  /// Period in seconds(int64 format) between consecutive syncs. Default: 15.
  final pulumi.Input<String?>? syncWaitSecs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gcpServiceAccountEmail': ?gcpServiceAccountEmail,
      'policyDir': ?policyDir,
      'secretType': ?secretType,
      'syncRepo': ?syncRepo,
      'syncWaitSecs': ?syncWaitSecs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gcpServiceAccountEmail: pulumi.decodeOptionalInput(
        map['gcpServiceAccountEmail'],
        pulumi.decodeString,
      ),
      policyDir: pulumi.decodeOptionalInput(
        map['policyDir'],
        pulumi.decodeString,
      ),
      secretType: pulumi.decodeOptionalInput(
        map['secretType'],
        pulumi.decodeString,
      ),
      syncRepo: pulumi.decodeOptionalInput(
        map['syncRepo'],
        pulumi.decodeString,
      ),
      syncWaitSecs: pulumi.decodeOptionalInput(
        map['syncWaitSecs'],
        pulumi.decodeString,
      ),
    );
  }
}
