// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAccountStorage({
  /// The client ID of the managed identity associated with the storage resource.
  required final pulumi.Input<String> identityClientId,

  /// The ID of the Storage Account resource associated with this Cognitive Services Account.
  required final pulumi.Input<String> storageAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityClientId': identityClientId,
      'storageAccountId': storageAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityClientId: pulumi.decodeInput(
        map['identityClientId'],
        pulumi.decodeString,
      ),
      storageAccountId: pulumi.decodeInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
