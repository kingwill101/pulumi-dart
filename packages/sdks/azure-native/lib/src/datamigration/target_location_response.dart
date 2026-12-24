// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Target Location details for optional copy of backups
class const TargetLocationResponse({
  /// Storage Account Key.
  final pulumi.Input<String?>? accountKey,

  /// Resource Id of the storage account copying backups.
  final pulumi.Input<String?>? storageAccountResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountKey': ?accountKey,
      'storageAccountResourceId': ?storageAccountResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountKey: pulumi.decodeOptionalInput(
        map['accountKey'],
        pulumi.decodeString,
      ),
      storageAccountResourceId: pulumi.decodeOptionalInput(
        map['storageAccountResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
