// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Cloud Storage bucket profile.
class const GcsProfileResponseDatastreamV1alpha1({
  /// The full project and resource path for Cloud Storage bucket including the name.
  required final pulumi.Input<String> bucketName,

  /// The root path inside the Cloud Storage bucket.
  required final pulumi.Input<String> rootPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bucketName': bucketName, 'rootPath': rootPath};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
      rootPath: pulumi.decodeInput(map['rootPath'], pulumi.decodeString),
    );
  }
}
