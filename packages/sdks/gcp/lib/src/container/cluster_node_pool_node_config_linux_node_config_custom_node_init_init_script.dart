// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterNodePoolNodeConfigLinuxNodeConfigCustomNodeInitInitScript({
  /// The Google Cloud Secret Manager secret version URI for storing the init script. Format: `projects/PROJECT_ID/secrets/SECRET_NAME/versions/VERSION`. The service account on the nodepool must have access to the secret version. Conflicts with `gcsUri`.
  final pulumi.Input<String?>? gcpSecretManagerSecretUri,

  /// The generation of the init script in Google Cloud Storage. If `gcsUri` is used, `gcsGeneration` is required.
  final pulumi.Input<int?>? gcsGeneration,

  /// The Google Cloud Storage URI for storing the init script. Format: `gs://BUCKET_NAME/OBJECT_NAME`. The service account on the nodepool must have read access to the object. Conflicts with `gcpSecretManagerSecretUri`. If `gcsUri` is used, `gcsGeneration` is required.
  final pulumi.Input<String?>? gcsUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gcpSecretManagerSecretUri': ?gcpSecretManagerSecretUri,
      'gcsGeneration': ?gcsGeneration,
      'gcsUri': ?gcsUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gcpSecretManagerSecretUri: pulumi.decodeOptionalInput(
        map['gcpSecretManagerSecretUri'],
        pulumi.decodeString,
      ),
      gcsGeneration: pulumi.decodeOptionalInput(
        map['gcsGeneration'],
        pulumi.decodeInt,
      ),
      gcsUri: pulumi.decodeOptionalInput(map['gcsUri'], pulumi.decodeString),
    );
  }
}
