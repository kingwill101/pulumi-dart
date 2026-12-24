// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Execution using the default Cloud Build pool.
class const DefaultPoolResponse({
  /// Optional. Cloud Storage location where execution outputs should be stored. This can either be a bucket ("gs://my-bucket") or a path within a bucket ("gs://my-bucket/my-dir"). If unspecified, a default bucket located in the same region will be used.
  required final pulumi.Input<String> artifactStorage,

  /// Optional. Google service account to use for execution. If unspecified, the project execution service account (-compute@developer.gserviceaccount.com) will be used.
  required final pulumi.Input<String> serviceAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactStorage': artifactStorage,
      'serviceAccount': serviceAccount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactStorage: pulumi.decodeInput(
        map['artifactStorage'],
        pulumi.decodeString,
      ),
      serviceAccount: pulumi.decodeInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
    );
  }
}
