// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccountStorage({
  /// The client ID of the managed identity associated with the storage resource.
  ///
  /// &gt; **Note:** Not all `kind` support a `storage` block. For example the `kind` `OpenAI` does not support it.
  final pulumi.Input<String?>? identityClientId,

  /// Full resource id of a Microsoft.Storage resource.
  required final pulumi.Input<String> storageAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityClientId': ?identityClientId,
      'storageAccountId': storageAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityClientId: pulumi.decodeOptionalInput(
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
