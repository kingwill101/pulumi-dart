// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// OCI repo configuration for a single cluster
class const ConfigManagementOciConfigGkehubV1alpha({
  /// The Google Cloud Service Account Email used for auth when secret_type is gcpServiceAccount.
  final pulumi.Input<String?>? gcpServiceAccountEmail,

  /// The absolute path of the directory that contains the local resources. Default: the root directory of the image.
  final pulumi.Input<String?>? policyDir,

  /// Type of secret configured for access to the Git repo.
  final pulumi.Input<String?>? secretType,

  /// The OCI image repository URL for the package to sync from. e.g. `LOCATION-docker.pkg.dev/PROJECT_ID/REPOSITORY_NAME/PACKAGE_NAME`.
  final pulumi.Input<String?>? syncRepo,

  /// Period in seconds between consecutive syncs. Default: 15.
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
