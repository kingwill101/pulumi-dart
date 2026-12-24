// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_list_local_user_keys_args_doc}
/// Arguments for listLocalUserKeys.
/// {@endtemplate}
/// {@macro pulumi_storage_list_local_user_keys_args_doc}
class const ListLocalUserKeysArgs({
  /// The name of the storage account within the specified resource group. Storage account names must be between 3 and 24 characters in length and use numbers and lower-case letters only.
  required final pulumi.Input<String> accountName,

  /// The name of the resource group within the user's subscription. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of local user. The username must contain lowercase letters and numbers only. It must be unique only within the storage account.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'resourceGroupName': resourceGroupName,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
