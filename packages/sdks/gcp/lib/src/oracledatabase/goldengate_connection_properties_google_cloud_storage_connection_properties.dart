// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoldengateConnectionPropertiesGoogleCloudStorageConnectionProperties({
  /// The service account key Cloud Storage file containing the
  /// credentials required to use Google Cloud Storage.
  final pulumi.Input<String?>? serviceAccountKeyFile,

  /// The technology type.
  final pulumi.Input<String?>? technologyType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'serviceAccountKeyFile': ?serviceAccountKeyFile,
      'technologyType': ?technologyType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceAccountKeyFile: pulumi.decodeOptionalInput(
        map['serviceAccountKeyFile'],
        pulumi.decodeString,
      ),
      technologyType: pulumi.decodeOptionalInput(
        map['technologyType'],
        pulumi.decodeString,
      ),
    );
  }
}
