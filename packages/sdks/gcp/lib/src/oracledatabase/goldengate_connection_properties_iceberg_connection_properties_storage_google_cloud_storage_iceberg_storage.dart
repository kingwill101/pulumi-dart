// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoldengateConnectionPropertiesIcebergConnectionPropertiesStorageGoogleCloudStorageIcebergStorage({
  /// The bucket of Google Cloud Storage.
  required final pulumi.Input<String> bucket,

  /// The project ID of Google Cloud Storage.
  required final pulumi.Input<String> projectId,

  /// The service account key file of Google Cloud Storage.
  final pulumi.Input<String?>? serviceAccountKeyFile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'projectId': projectId,
      'serviceAccountKeyFile': ?serviceAccountKeyFile,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      projectId: pulumi.decodeInput(map['projectId'], pulumi.decodeString),
      serviceAccountKeyFile: pulumi.decodeOptionalInput(
        map['serviceAccountKeyFile'],
        pulumi.decodeString,
      ),
    );
  }
}
