// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccountDataStore({
  /// The ID of the Storage Account that should be linked to this Azure Maps Account.
  final pulumi.Input<String?>? storageAccountId,

  /// The name given to the linked Storage Account.
  required final pulumi.Input<String> uniqueName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'storageAccountId': ?storageAccountId,
      'uniqueName': uniqueName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      storageAccountId: pulumi.decodeOptionalInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      uniqueName: pulumi.decodeInput(map['uniqueName'], pulumi.decodeString),
    );
  }
}
