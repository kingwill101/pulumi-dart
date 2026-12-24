// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The storage profile of the user settings.
class const StorageProfileResponse({
  /// Size of file share
  final pulumi.Input<int?>? diskSizeInGB,

  /// Name of the mounted file share. 63 characters or less, lowercase alphabet, numbers, and -
  final pulumi.Input<String?>? fileShareName,

  /// Full resource ID of storage account.
  final pulumi.Input<String?>? storageAccountResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskSizeInGB': ?diskSizeInGB,
      'fileShareName': ?fileShareName,
      'storageAccountResourceId': ?storageAccountResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskSizeInGB: pulumi.decodeOptionalInput(
        map['diskSizeInGB'],
        pulumi.decodeInt,
      ),
      fileShareName: pulumi.decodeOptionalInput(
        map['fileShareName'],
        pulumi.decodeString,
      ),
      storageAccountResourceId: pulumi.decodeOptionalInput(
        map['storageAccountResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
