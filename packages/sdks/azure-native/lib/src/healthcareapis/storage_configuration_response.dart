// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration of connected storage
class const StorageConfigurationResponse({
  /// The filesystem name of connected storage account.
  final pulumi.Input<String?>? fileSystemName,

  /// The resource id of connected storage account.
  final pulumi.Input<String?>? storageResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileSystemName': ?fileSystemName,
      'storageResourceId': ?storageResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileSystemName: pulumi.decodeOptionalInput(
        map['fileSystemName'],
        pulumi.decodeString,
      ),
      storageResourceId: pulumi.decodeOptionalInput(
        map['storageResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
