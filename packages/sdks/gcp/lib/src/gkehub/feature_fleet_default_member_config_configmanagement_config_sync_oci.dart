// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FeatureFleetDefaultMemberConfigConfigmanagementConfigSyncOci({
  /// The Google Cloud Service Account Email used for auth when secretType is gcpServiceAccount
  final pulumi.Input<String?>? gcpServiceAccountEmail,

  /// The absolute path of the directory that contains the local resources. Default: the root directory of the image
  final pulumi.Input<String?>? policyDir,

  /// Type of secret configured for access to the Git repo
  required final pulumi.Input<String> secretType,

  /// The OCI image repository URL for the package to sync from
  final pulumi.Input<String?>? syncRepo,

  /// Period in seconds between consecutive syncs. Default: 15
  final pulumi.Input<String?>? syncWaitSecs,

  /// (Optional, Deprecated)
  /// Version of Config Sync installed
  ///
  /// &gt; **Warning:** The `configmanagement.config_sync.oci.version` field is deprecated and will be removed in a future major release. Please use `configmanagement.version` field to specify the version of Config Sync installed instead.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gcpServiceAccountEmail': ?gcpServiceAccountEmail,
      'policyDir': ?policyDir,
      'secretType': secretType,
      'syncRepo': ?syncRepo,
      'syncWaitSecs': ?syncWaitSecs,
      'version': ?version,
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
      secretType: pulumi.decodeInput(map['secretType'], pulumi.decodeString),
      syncRepo: pulumi.decodeOptionalInput(
        map['syncRepo'],
        pulumi.decodeString,
      ),
      syncWaitSecs: pulumi.decodeOptionalInput(
        map['syncWaitSecs'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
