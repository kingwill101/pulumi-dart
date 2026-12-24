// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration settings of the storage of the tokens if blob storage is used.
class const BlobStorageTokenStoreResponse({
  /// The name of the app setting containing the SAS URL of the blob storage containing the tokens.
  final pulumi.Input<String?>? sasUrlSettingName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sasUrlSettingName': ?sasUrlSettingName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sasUrlSettingName: pulumi.decodeOptionalInput(
        map['sasUrlSettingName'],
        pulumi.decodeString,
      ),
    );
  }
}
