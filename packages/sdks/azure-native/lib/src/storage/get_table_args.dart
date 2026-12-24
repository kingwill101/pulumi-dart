// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_get_table_args_doc}
/// Arguments for getTable.
/// {@endtemplate}
/// {@macro pulumi_storage_get_table_args_doc}
class const GetTableArgs({
  /// The name of the storage account within the specified resource group. Storage account names must be between 3 and 24 characters in length and use numbers and lower-case letters only.
  required final pulumi.Input<String> accountName,

  /// The name of the resource group within the user's subscription. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// A table name must be unique within a storage account and must be between 3 and 63 characters.The name must comprise of only alphanumeric characters and it cannot begin with a numeric character.
  required final pulumi.Input<String> tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'resourceGroupName': resourceGroupName,
      'tableName': tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
    );
  }
}
