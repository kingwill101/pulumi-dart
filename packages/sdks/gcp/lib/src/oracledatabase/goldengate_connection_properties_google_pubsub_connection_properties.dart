// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoldengateConnectionPropertiesGooglePubsubConnectionProperties({
  /// The content of the service account key file containing the
  /// credentials required to use Google Pub/Sub.
  final pulumi.Input<String?>? serviceAccountKeyFile,

  /// The technology type of GooglePubsubConnection.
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
